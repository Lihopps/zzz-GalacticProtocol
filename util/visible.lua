--Just a copy pas of VISIBLE PLANET for use in data-final-fixes stage (with one tweak for icons)
--https://mods.factorio.com/mod/visible-planets

local visible = {}

local sprite_goal_size = 512
function visible.create_planet_sprite_prototype(planet)
    local icons = planet.starmap_icons
    local icon_size = planet.starmap_icon_size
    local scale_override = 1.5; -- Default change nothing.
    if planet.gp_custom_info then 
        if planet.gp_custom_info.big then scale_override=scale_override*4 end
    end
    if  not icons then
        log("Skipping visible-planets for " .. planet.name .. "; Starmap icon missing.")
        return
    end
    -- Create SpritePrototype
    log("Adding visible-planets for " .. planet.name)
    local name = "visible-planets-" .. planet.name

    if not icons then
        local sprite_prototype = {
            type = "sprite",
            name = name,
            filename = icon,
            size = icon_size,
            scale = scale_override * (sprite_goal_size / icon_size), -- Scale down large sprites. Shouldn't reduce resolution.
            -- mipmap_count = 1,
            flags = { "linear-minification", "linear-magnification" }, -- Prevent pixels showing.
        }
        data:extend { sprite_prototype }
    else
        local sprite_prototype = {
            type = "sprite",
            name = name,
            layers={
                
            }
            
        }

        for i=1,#icons do
            local mult=1
            if icons[i].rings then mult=1.8 end
            table.insert(sprite_prototype.layers,{
               
                    filename = icons[i].icon,
                    size = icons[i].icon_size,
                    tint=icons[i].tint,
                    scale = mult*scale_override * (sprite_goal_size / icons[i].icon_size), -- Scale down large sprites. Shouldn't reduce resolution.
                    -- mipmap_count = 1,
                    flags = { "linear-minification", "linear-magnification" }, -- Prevent pixels showing.
              
            })
        end

        data:extend { sprite_prototype }
    end
end

return visible
