local C = require("util.orbital_constant")

local function spiral_coordinates(x)
    if x == 0 then return 0, 0 end

    local r = math.ceil((math.sqrt(x + 1) - 1) / 2)
    local side = 2 * r
    local max = (2 * r + 1)^2 - 1
    local d = max - x

    local cx, cy

    if d < side then
        cx, cy = r - d, -r
    elseif d < 2 * side then
        cx, cy = -r, -r + (d - side)
    elseif d < 3 * side then
        cx, cy = -r + (d - 2 * side), r
    else
        cx, cy = r, r - (d - 3 * side)
    end
    return 2 * cy-1, 2 * cx-1
    --return 2 * cy + (cy >= 0 and 1 or -1),
          -- 2 * cx + (cx >= 0 and 1 or -1)
end

local function scan_surface(surface,radar)
    if not surface then return end
    storage.radar[surface.index]=storage.radar[surface.index] or 0
    if storage.radar[surface.index]=="max" then 
        return 
    end
    local x,y = spiral_coordinates(storage.radar[surface.index])
    local do_something=false
    if not surface.is_chunk_generated({x,y}) then
        surface.request_to_generate_chunks({x,y})
        --game.print("genrate :".. x..":"..y)
        do_something=true
    end
    if not radar.force.is_chunk_charted(surface, {x,y}) then
        --game.print("charted :".. x..":"..y)
        radar.force.chart(surface, {{  x * 32,  y * 32 },{  32 + x * 32,  32 + y * 32 }})
    end
    storage.radar[surface.index]=storage.radar[surface.index]+1
    if not do_something then
        scan_surface(surface,radar)
    end
    if surface.map_gen_settings then
        if surface.map_gen_settings.autoplace_controls then
            if surface.map_gen_settings.autoplace_controls["planet_size"] then
                local planet_size=surface.map_gen_settings.autoplace_controls["planet_size"].size
                if 32+math.abs(x)*32>planet_size+60 or 32+math.abs(y)*32>planet_size+60 or 32+x*32>15000 then
                    storage.radar[surface.index]="max"
                end
            end
        end
    end
end

local function find_surface(radar)
    local platform =radar.surface.platform
    if not platform then return end
    local space_loc=platform.space_location
    if not space_loc then return end
    if not space_loc.type=="planet" then return end
    local surface=game.surfaces[space_loc.name]
    return surface
end

local function on_sectors_scanned(event)
    local radar =event.entity
    if not radar or not radar.valid then return end
    local surface=find_surface(radar)
    scan_surface(surface,radar)
end

local radar={}

function radar.init()
    storage.radar=storage.radar or {}
end


radar.events={
    [prototypes.recipe[C.RECIPE_RADAR].on_crafted_event] = on_sectors_scanned
}


return radar