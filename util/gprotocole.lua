
local util_math = require("util.math")


local function choose_planet(rng, gp_quest)
    local names = {}
    for name, _ in pairs(data.raw["planet"]) do
        names[#names + 1] = name
    end
    local name = names[rng:random(1, #names)]
    if gp_quest.planet[name] then
        return choose_planet(rng, gp_quest)
    else
        return name
    end
end
local function set_quest_1(rng, gp_quest)
    --[[
        le joueur trouve une épave avec la balise sur une planete au hasard
        dans la description l'enigme de où l'envoyer
        nom de la planete avec clé cesar ,n° clé = fuel value en GW
    ]]
    --selection de la planet de spawn de l'épave et de la clé
    local cesar = rng:random(1, 26)
    local spawn_planet = choose_planet(rng, gp_quest)
    gp_quest.planet[spawn_planet] = {
        type = "spawn-space-ship",
        entity = "gp-crash-site-spaceship",
        object = {
            {
                name = "gp-armor-beacon",
                count = 1
            }
        }
    }

    --selection de la planet avec la récompense + récompense
    local gift_planet = choose_planet(rng, gp_quest)
    local cesar_name = util_math.caesar_encrypt(gift_planet, cesar)
    gp_quest.object["gp-armor-beacon"] = {
        type = "spawn-laboratory",
        planet = gift_planet,
        object = {
            {
                name = "iron-plate",
                count = 100
            }
        }
    }
    gp_quest.planet[gift_planet] = {
        type = "spawn-laboratory",

    }

    --definition des objets de la quete
    data:extend({
        {
            type = "item",
            name = "gp-armor-beacon",
            localised_description = { "star.beacon-message-puissance", cesar_name },
            icon = "__base__/graphics/icons/satellite.png",
            hidden = true,
            hidden_in_factoriopedia = true,
            fuel_value = tostring(cesar * 1000).."MJ",
            fuel_categories={"chemical"},--{"nuclear"},
            stack_size = 1,
            weight = 1 * tons,
            send_to_orbit_mode = "automated"
        },
    })
end


local function on_surface_created(e)
    local surface=game.surfaces[e.surface_index]
    for name, surf_data in pairs(storage.mod_data_quest.planet) do
        if surface.name == name then
            if surf_data.type=="spawn-space-ship" then
                local size = surface.planet.prototype.map_gen_settings.autoplace_controls["planet_size"]
                local x = math.random(size.size)
                local y = math.random(size.size)
                --on spawn le labo
                local entity = surface.create_entity {
                    name = surf_data.entity,
                    position = { x, y },
                    force = "neutral"
                }
                for _, item in pairs(surf_data.object) do
                        entity.insert(item)
                    end
                if lihop_debug then
                    game.print("crash-site spawn at x=" .. x .. ";y=" .. y.." /on "..surface.name)
                end
            end
        end
    end
end

local function on_cargo_pod_finished_ascending(e)
    local pod = e.cargo_pod
    if not (pod and pod.valid) then return end
    if not e.launched_by_rocket then return end

    local inv = pod.get_inventory(defines.inventory.cargo_unit)
    if inv.is_empty() then return end
    for name, obj_data in pairs(storage.mod_data_quest.object) do
        local count = inv and inv.get_item_count(name) or 0
        if count > 0 then
            if obj_data.type == "spawn-laboratory" then
                local space_location_name = pod.surface.planet and pod.surface.planet.name or
                pod.surface.platform.space_location.name
                --on lance en orbit ou depuis la bonne planet
                if space_location_name == obj_data.planet then
                    local surface = game.planets[obj_data.planet].create_surface()
                    local size = game.planets[obj_data.planet].prototype.map_gen_settings.autoplace_controls["planet_size"]
                    local x = math.random(size.size)
                    local y = math.random(size.size)
                    --on spawn le labo
                    local labo = surface.create_entity {
                        name = "iron-chest",
                        position = { x, y },
                        force = pod.force
                    }
                    if lihop_debug then
                        game.print("labo spawn at x=" .. x .. ";y=" .. y)
                    end
                    for _, item in pairs(obj_data.object) do
                        labo.insert(item)
                    end
                    return
                end
            end
            game.print("nothing happened")
            break
        end
    end
end

local gprotocole = {}

function gprotocole.set(seed)
    local sounds = require("__base__.prototypes.entity.sounds")
    local gp_quest = { planet = {}, object = {} }
    local rng = mwc(seed)
    set_quest_1(rng, gp_quest)



    --transfert des elements vers control
    data:extend({
        {
            type = "mod-data",
            data = gp_quest,
            name = "gp_quest"
        }
    })


    --crash site
    data:extend(
        {
            {
                type = "container",
                name = "gp-crash-site-spaceship",
                icon = "__base__/graphics/icons/crash-site-spaceship.png",
                flags = {
                    "placeable-player",
                    "player-creation",
                    "not-rotatable",
                    "placeable-off-grid",
                    "not-blueprintable",
                    "not-deconstructable"
                },
                hidden = true,
                map_color = { r = 0, g = 0.365, b = 0.58, a = 1 },
                max_health = 600,
                alert_when_damaged = false,
                allow_copy_paste = false,
                default_status = "broken",
                open_sound = sounds.metal_large_open,
                close_sound = sounds.metal_large_close,
                resistances =
                {
                    { type = "fire", percent = 100 }
                },
                inventory_size = 5,
                inventory_type = "normal",
                minable =
                {
                    mining_time = 2.3
                },
                collision_box = { { -8.7, -3.3 }, { 6.9, 4.5 } },
                selection_box = { { -8.7, -3.3 }, { 6.9, 4.5 } },
                dying_explosion = "nuke-explosion",
                -- integration_patch_render_layer = "decals",
                -- integration_patch =
                -- {
                --     filename = "__zzz-GalacticProtocol__/graphics/entity/crash-site-spaceship/alien-spaceship-ground.png",
                --     priority = "very-low",
                --     width = 1330,
                --     height = 786,
                --     shift = util.by_pixel(-50, 61),
                --     dice_x = 4,
                --     dice_y = 3,
                --     scale = 0.5
                -- },

                picture =
                {
                    layers =
                    {
                        {
                            filename =
                            "__zzz-GalacticProtocol__/graphics/entity/crash-site-spaceship/alien-spaceship.png",
                            priority = "very-low",
                            width = 1228,
                            height = 790,
                            shift = util.by_pixel(-13, 34),
                            dice_x = 4,
                            dice_y = 3,
                            scale = 0.5
                        },
                        {
                            filename =
                            "__zzz-GalacticProtocol__/graphics/entity/crash-site-spaceship/alien-spaceship-shadow.png",
                            priority = "very-low",
                            width = 1340,
                            height = 842,
                            shift = util.by_pixel(-23, 50),
                            scale = 0.5,
                            dice_x = 5,
                            dice_y = 4,
                            draw_as_shadow = true
                        }
                    }
                }
            }, -- Spaceship
        })
end

function gprotocole.init()
    local force = game.create_force("gp-ancient")
    force.set_friend("player", false)
    game.forces["player"].set_friend("gp-ancient", false)
    --force.set_cease_fire("player",true)
end

gprotocole.events = {
    [defines.events.on_surface_created] = on_surface_created,
    [defines.events.on_cargo_pod_finished_ascending] = on_cargo_pod_finished_ascending,
}

return gprotocole
