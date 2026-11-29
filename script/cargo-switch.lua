local mod_gui = require("mod-gui")
-- Nom des éléments GUI
local BUTTON   = "orbit_hop_button"
local FRAME    = "orbit_hop_frame"
local DROPDOWN = "orbit_hop_dropdown"



---------------------------------------------------------------------
-- Utilitaires
---------------------------------------------------------------------

-- Renvoie la plateforme où se trouve le joueur si elle est en orbite, sinon nil
local function get_orbiting_platform(player)
    local character = player.character
    if not (character and character.valid) then return nil end

    local platform = character.surface.platform
    if not (platform and platform.valid) then return nil end
    if not (platform.hub and platform.hub.valid) then return nil end
    if not platform.space_location then return nil end -- en voyage, pas en orbite

    return platform
end

-- Liste les autres plateformes de la même force, en orbite autour de la même location
local function get_targets(platform,player)
    local targets = {}
    local location = platform.space_location.name

    for _, other in pairs(util.merge({player.force.platforms,game.forces["gp-ancient"].platforms})) do
        if other.valid
            and other.index ~= platform.index
            and other.hub and other.hub.valid
            and other.space_location
            and other.space_location.name == location then
            targets[#targets + 1] = other
        end
    end

    return targets
end

local function close_frame(player)
    local frame = player.gui.screen[FRAME]
    if frame then frame.destroy() end
end

---------------------------------------------------------------------
-- Bouton (visible seulement si le joueur est sur une plateforme en orbite)
---------------------------------------------------------------------

local function update_button(event)
    local player = game.get_player(event.player_index)
    local flow = mod_gui.get_button_flow(player)--local top = player.gui.top
    local platform = get_orbiting_platform(player)

    if platform then
        if not flow[BUTTON] then
            flow.add {
                type = "sprite-button",
                name = BUTTON,
                style = "slot_button",
                sprite = "virtual-signal/signal-orbit-hop",
                --caption = { "orbit-hop.button" },
                tooltip = { "orbit-hop.button-tooltip" },
                --style = "tip_notice_button" -- retirer cette ligne si le style n'existe pas chez toi
            }
        end
    else
        if flow[BUTTON] then flow[BUTTON].destroy() end
        close_frame(player)
    end
end

---------------------------------------------------------------------
-- Menu déroulant
---------------------------------------------------------------------

local function open_frame(player)
    close_frame(player)

    local platform = get_orbiting_platform(player)
    if not platform then return end

    local targets = get_targets(platform,player)

    local frame = player.gui.screen.add {
        type = "frame",
        name = FRAME,
        direction = "vertical",
        caption = { "orbit-hop.title", platform.space_location.name }
    }
    frame.auto_center = true

    if #targets == 0 then
        frame.add { type = "label", caption = { "orbit-hop.no-target" } }
        local close = frame.add { type = "button", name = "orbit_hop_close", caption = { "gui.close" } }
        return
    end

    local items = { { "orbit-hop.choose" } }
    local ids = {}
    for _, other in ipairs(targets) do
        items[#items + 1] = "[item=iron-plate]"..other.name
        ids[#ids + 1] = other.index
    end

    storage.orbit_hop[player.index] = ids

    frame.add {
        type = "drop-down",
        name = DROPDOWN,
        items = items,
        selected_index = 1
    }
    frame.add { type = "button", name = "orbit_hop_close", caption = { "gui.close" } }

    player.opened = frame
end

---------------------------------------------------------------------
-- Envoi du joueur dans un cargo pod
---------------------------------------------------------------------

local function launch_player(player, target_index)
    local platform = get_orbiting_platform(player)
    if not platform then return end

    -- Retrouver la plateforme cible et vérifier qu'elle est toujours en orbite au même endroit
    local target
    for _, other in pairs(util.merge({player.force.platforms,game.forces["gp-ancient"].platforms})) do
        if other.index == target_index then
            target = other
            break
        end
    end

    if not (target and target.valid and target.hub and target.hub.valid
            and target.space_location
            and target.space_location.name == platform.space_location.name) then
        player.print({ "orbit-hop.target-gone" })
        return
    end

    local pod = platform.hub.create_cargo_pod()
    if not pod then
        player.print({ "orbit-hop.no-pod" })
        return
    end
    player.leave_space_platform()
    pod.set_passenger(player)
    --storage.cargo_pod[pod.unit_number]=player.index
    pod.cargo_pod_destination = {
        type = defines.cargo_destination.station,
        station = target.hub
    }

    

    -- local force=game.forces["gp-ancient"]
    -- local platform=force.create_space_platform({planet="nauvis",starter_pack={name="space-platform-starter-pack"}})
    -- platform.apply_starter_pack(true)
    -- --platform.hub.operable=false
end

---------------------------------------------------------------------
-- Events
---------------------------------------------------------------------



local function on_gui_click(event)
    local element = event.element
    if not (element and element.valid) then return end
    local player = game.get_player(event.player_index)

    if element.name == BUTTON then
        if player.gui.screen[FRAME] then
            close_frame(player)
        else
            open_frame(player)
        end
    elseif element.name == "orbit_hop_close" then
        close_frame(player)
    end
end

local function on_gui_selection_state_changed(event)
    local element = event.element
    if not (element and element.valid and element.name == DROPDOWN) then return end

    local index = element.selected_index
    if index <= 1 then return end -- "Choisir..."

    local player = game.get_player(event.player_index)
    local ids = storage.orbit_hop[player.index]
    if not ids then return end
    close_frame(player)
    launch_player(player, ids[index - 1])
end

local function on_gui_closed(event)
    if event.element and event.element.valid and event.element.name == FRAME then
        event.element.destroy()
    end
end

-- Mise à jour du bouton
local function update_all()
    for _, player in pairs(game.connected_players) do
        update_button({ player_index = player.index })
    end
end

local cargo_switch = {}

function cargo_switch.update_all()
    update_all()
end

cargo_switch.events = {
    [defines.events.on_player_created] = update_button,
    [defines.events.on_player_changed_surface] = update_button,
    [defines.events.on_player_respawned] = update_button,
    [defines.events.on_gui_selection_state_changed] = on_gui_selection_state_changed,
    [defines.events.on_gui_click] = on_gui_click,
    [defines.events.on_gui_closed] = on_gui_closed,
    --[defines.events.on_cargo_pod_started_ascending]=on_cargo_pod_started_ascending
}

-- La plateforme arrive/quitte une orbite sans que le joueur bouge : on rafraîchit régulièrement
cargo_switch.on_nth_tick = {
    [60] = update_all,
}

return cargo_switch
