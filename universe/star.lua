local stg=require("util.stellar_object_graphics")
local asteroid_util = require("universe.asteroid_spawn")
local describe = require("util.planet_description")

local star = {}

---create a star for system
---@param name string : star name
---@param sun_size number : star temperature [400:1200] (for tint solar power etc) Calidus 800
---@param position table : {distance=number,orientation=number}
function star.generate(name, sun_size, position,gen)
    local etoile = {
        type = "space-location",
        name = "gpstar-" .. name,
        localised_name = "(Star) "..name,
        magnitude = 10 * sun_size / 800,
        order = "0",
        subgroup = "gpstar-" .. name,
        draw_orbit = false,
        gravity_pull = 20 * sun_size / 800,
        solar_power_in_space = sun_size,
        auto_save_on_first_trip = false,
        distance = position.distance,
        orientation = position.orientation,
        label_orientation = position.orientation,
        fly_condition = true,
        auto_save_on_first_trip=false,
        asteroid_spawn_influence = 0,
        asteroid_spawn_definitions =asteroid_util.make_asteroids_spawn("system_edge",gen,gp_asteroid_families),
        gp_custom_info={big=true,starfield=true},
        
   
        --field = { plasma = "fusion-plasma" }
    }

    
    etoile.custom_tooltip_fields=describe.generate_space({},etoile.asteroid_spawn_definitions)
    etoile=stg.star_graphics(gen,etoile,sun_size)
    --table.insert(gp_star_list,etoile.name)
    gp_star_list[etoile.name]=true
    return etoile
end


function star.transform(star_name)
    local dyson_base=table.deepcopy(data.raw["space-location"]["gpstar-"..star_name])
    data.raw["space-location"]["gpstar-"..star_name]=nil
    dyson_base.type="planet"
    dyson_base.fly_condition = false
    dyson_base.surface_properties= {
        gravity = 1,
        pressure = 10,
        ["magnetic-field"] = 100,
        ["robot-energy-usage"] = 1, --normalement ce calcul
        ["solar-power"] = dyson_base.solar_power_in_space,
        ["day-night-cycle"] = 0,
    }
    dyson_base.gp_flags_hazard ={"no_oxygen","sun"}
    dyson_base.map_gen_settings={
        autoplace_controls={},
        autoplace_settings={
            tile={
                settings={
                    ["gp-dyson-part"]={},
                    ["gp-empty-space-inner"]={}
                }
            }
        },
    }
    dyson_base.force_scale=400



    dyson_base.custom_tooltip_fields=dyson_base.custom_tooltip_fields or {}
    table.insert(dyson_base.custom_tooltip_fields, {
        name = { "star.hazard" },
        value = {"",{"hazard.no_oxygen"},{"hazard.sun"}}
    })
    table.insert(dyson_base.custom_tooltip_fields, {
        name = { "surface-property-name.dyson_site" },
        value = "[virtual-signal=signal-check]"
    })
    data:extend({dyson_base})
    gp_dyson_site=dyson_base.name
end


return star
