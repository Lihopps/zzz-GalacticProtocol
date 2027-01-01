-- Départ forcé sur Nauvis avec crash-site et cutscene du freeplay (Factorio 2.0)
local crash_site = require("crash-site") -- lualib de core

-- un clear() de nauvis dans ce délai après le crash-site le fait reconstruire
local FENETRE = 600 -- ticks (10 s)

local function clear_surfaces(force)
    local blacklist = { nauvis = true, ["gp-factory-star"] = true }
    for name, surface in pairs(game.surfaces) do
        if not blacklist[name] then
            if game.planets[name] then
                force.lock_space_location(name)
                surface.clear()
            end
        end
    end
end

local function freeplay(fonction, valeur)
    local api = remote.interfaces["freeplay"]
    if api and api[fonction] then
        return remote.call("freeplay", fonction, valeur)
    end
end

local function message_intro(player)
    if not remote.interfaces["freeplay"] then return end
    local texte = freeplay("get_custom_intro_message") or { "msg-intro" }
    if game.is_multiplayer() then
        player.print(texte)
    else
        game.show_message_dialog { text = texte }
    end
end

-- label créé par crash_site.create_cutscene
local function retirer_label(player)
    local label = player.gui.screen.skip_cutscene_label
    if label then label.destroy() end
end

-- clear() détruit aussi les personnages : on le recrée avec son équipement
local function rendre_personnage(player)
    if player.character then return end
    player.set_controller { type = defines.controllers.god }
    if not player.create_character() then return end
    for nom, nombre in pairs(freeplay("get_created_items") or {}) do
        if nombre > 0 then player.insert { name = nom, count = nombre } end
    end
end

local function demarrer(player, apres_clear)
    local surface = game.surfaces["nauvis"] or game.planets["nauvis"].create_surface()
    local force = player.force
    force.unlock_space_location("nauvis")
    surface.request_to_generate_chunks({ 0, 0 }, 7)
    surface.force_generate_chunk_requests()

    if player.controller_type == defines.controllers.cutscene then
        player.exit_cutscene()
    end
    player.driving = false
    retirer_label(player)

    local position = surface.find_non_colliding_position("character", { 0, 0 }, 64, 1) or { 0, 0 }
    if not player.teleport(position, surface) then
        log("Depart sur Nauvis : teleportation impossible")
        return
    end
    clear_surfaces(player.force)
    force.set_spawn_position(position, surface)
    if apres_clear then rendre_personnage(player) end

    -- crash-site et cutscene : une seule fois par partie
    if storage.crash_fait or not remote.interfaces["freeplay"] then
        message_intro(player)
        return
    end
    storage.crash_fait = true
    storage.crash_tick = storage.crash_tick or game.tick

    surface.daytime = 0.7
    crash_site.create_crash_site(surface, { -5, -6 },
        freeplay("get_ship_items") or { ["firearm-magazine"] = 8 },
        freeplay("get_debris_items") or { ["iron-plate"] = 8 },
        crash_site.default_ship_parts())
    force.chart(surface, { { -200, -200 }, { 200, 200 } })

    if game.is_multiplayer() or not player.character then
        message_intro(player)
    else
        player.character.destructible = false
        storage.cutscene = player.index
        crash_site.create_cutscene(player, { -5, -4 })
    end
end

local function on_player_created(event)
    demarrer(game.get_player(event.player_index))
end

local function on_surface_cleared(event)
    local surface = game.get_surface(event.surface_index)
    if surface.name ~= "nauvis" then return end
    if not storage.crash_tick or event.tick > storage.crash_tick + FENETRE then return end
    storage.crash_fait = false
    for _, player in pairs(game.players) do
        demarrer(player, true)
    end
end

local function on_cutscene_waypoint_reached(event)
    if storage.cutscene ~= event.player_index then return end
    if not crash_site.is_crash_site_cutscene(event) then return end
    local player = game.get_player(event.player_index)
    player.exit_cutscene()
    message_intro(player)
end

local function skip_scene(event)
    if storage.cutscene ~= event.player_index then return end
    local player = game.get_player(event.player_index)
    if player.controller_type == defines.controllers.cutscene then
        player.exit_cutscene()
    end
end

local function on_cutscene_cancelled(event)
    if storage.cutscene ~= event.player_index then return end
    storage.cutscene = nil
    local player = game.get_player(event.player_index)
    retirer_label(player)
    if player.character then player.character.destructible = true end
    player.zoom = 1.5
end

-- replace le label si la résolution ou l'échelle change
local function on_player_display_refresh(event)
    crash_site.on_player_display_refresh(event)
end

local free = {}

function free.on_init()
    if not remote.interfaces.freeplay then return end
    freeplay("set_disable_crashsite", true)
    freeplay("set_skip_intro", true)
end

free.events = {
    [defines.events.on_player_created] = on_player_created,
    [defines.events.on_surface_cleared] = on_surface_cleared,
    [defines.events.on_cutscene_waypoint_reached] = on_cutscene_waypoint_reached,
    [defines.events.on_cutscene_cancelled] = on_cutscene_cancelled,
    [defines.events.on_player_display_resolution_changed] = on_player_display_refresh,
    [defines.events.on_player_display_scale_changed] = on_player_display_refresh,
    ["crash-site-skip-cutscene"] = skip_scene,
}

return free
