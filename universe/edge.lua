local util_math = require("util.math")
local asteroid_util = require("universe.asteroid_spawn")
local describe = require("util.planet_description")


local function integration(icons, proto,bool)
    local shift={-6,-6}
    if bool then
        shift={6,6}
    end
    if proto.icons then
        local layers = table.deepcopy(proto.icons)
        for _, layer in pairs(layers) do
            if layer.rings then
                layer.scale = 0.333 * (64 / (0.5 * layer.icon_size or 64))
            else
                layer.scale = 0.333 * (64 / (layer.icon_size or 64))
            end

            layer.shift = shift
            table.insert(icons, layer)
        end
    elseif proto.icon then
        table.insert(icons, {
            icon = proto.icon,
            icon_size = proto.icon_size,
            tint = proto.tint,
            shift = shift,
            scale = 0.333 * (64 / (proto.icon_size or 64))
        })
    end
    return icons
end

local edge = {}


---Space-connection entre deux planets/spaceloc
---@param name any star_name for group
---@param a any planet/spaceloc
---@param b any planet/spaceloc
---@param asteroid_belt any la route tranverse une asteroid belt ?
---@return table
function edge.planet_to_planet(name, a, b, asteroid_belt, type)
    local connection = {
        type = "space-connection",
        name = a .. "-" .. b,
        subgroup = name,
        from = a,
        to = b,
        order = "a",
        connection_type = type,
        asteroid_belt = asteroid_belt--ne sert a rien pour le moment
    }
    return connection
end

function edge.finalize_edge()
    local number = 0
    for name, prototype in pairs(data.raw["space-connection"]) do
        number = number + 1
        local gen = mwc(number) -- mwc(util_math.hash(name))
        local from = data.raw["space-location"][prototype.from] or data.raw["planet"][prototype.from]
        if not from then log(prototype.name .. " not :" .. prototype.from) end

        local to = data.raw["space-location"][prototype.to] or data.raw["planet"][prototype.to]
        if not to then log(prototype.name .. " not :" .. prototype.to) end
        if not prototype.order and not prototype.gp_not_ast then
            if tonumber(from.order)<tonumber(to.order) then
                prototype.order=from.order.."-"..to.order.."-connection"
            else
                prototype.order=to.order.."-"..from.order.."-connection"
            end
        end
        if (not prototype.icon) and (not prototype.icons) then
            local icons = {}

            icons = integration(icons, from,false)
            table.insert(icons, { icon = "__space-age__/graphics/icons/planet-route.png" })
            icons = integration(icons, to,true)
            
            prototype.icons = icons

        else
            log("edge icon already created : " .. prototype.name)
        end

        if not prototype.length then
            if prototype.connection_type then
                if prototype.connection_type == "edge" then
                    
                    prototype.length = 50000  --TODO 35 to 50 =50000   => 50-35 = 15 => 15=50000
                elseif prototype.connection_type == "interstellar" then
                    prototype.length = (gen:random(10, 30)) * 10000
                end
            else
                prototype.length = (gen:random(10, 25)) * 1000
            end
        end

        if not prototype.asteroid_spawn_definitions and not prototype.gp_not_ast then
            prototype.asteroid_spawn_definitions=asteroid_util.make_connection(from.asteroid_spawn_definitions, to.asteroid_spawn_definitions, gen,prototype)
            --prototype.asteroid_spawn_definitions = asteroid_util.spawn_definitions(gen, prototype, from, to)
        end
        

        prototype.custom_tooltip_fields=describe.generate_space(prototype.custom_tooltip_fields,prototype.asteroid_spawn_definitions)
   

        --pour aller plus vite en mode debug
        if lihop_debug then
            prototype.length = 1000
        end
    end
end

return edge
