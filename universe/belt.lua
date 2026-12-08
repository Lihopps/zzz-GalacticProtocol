local util_math=require("util.math")
--local asteroid_util = require("__space-age__.prototypes.planet.asteroid-spawn-definitions")
local asteroid_util = require("universe.asteroid_spawn")
local describe = require("util.planet_description")

local asteroid_belt={}


function asteroid_belt.generate_asteroid_belt(planet_gen, star, p_name, p_data)
    local position = util_math.cartesian_to_polar(p_data.position)
    local solar=util_math.make_curve_log(star.solar_power_in_space)
    local icon=1--gen:random(1,gazeous_graphics)
    local belt=table.deepcopy(data.raw["space-location"]["solar-system-edge"])
    belt.icon="__zzz-GalacticProtocol__/graphics/starmap/belt/icon-"..icon..".png"
    belt.starmap_icon="__zzz-GalacticProtocol__/graphics/starmap/belt/icon-"..icon.."-starmap.png"
    belt.starmap_icon_size=512
    belt.icons=nil
    belt.magnitude=1
    belt.gravity_pull= 0
    belt.name=p_name
    belt.subgroup=star.name
    belt.localised_name="(Asteroid Belt) "..p_name
    belt.draw_orbit = false
    belt.distance=position.distance
    belt.orientation=position.orientation
    belt.auto_save_on_first_trip=false
    belt.is_belt=true
    belt.solar_power_in_space=solar(position.distance)
    belt.fly_condition=true
    belt.asteroid_spawn_influence=0
    --belt.asteroid_spawn_definitions=asteroid_util.spawn_definitions(asteroid_util.shattered_planet_trip, 0.9)
    belt.gp_custom_info={belt=true}
    belt.asteroid_spawn_definitions=asteroid_util.make_asteroids_spawn("asteroid_belt",planet_gen,gp_asteroid_families)
   
    table.insert(data.raw["utility-sprites"]["default"]["starmap_star"].layers, {
            filename = "__zzz-GalacticProtocol__/graphics/starmap/belt/starmap_asteroid_belt.png",
            width = 2460,
            height = 2460,
            scale = belt.distance/30, --1=30
            shift = util_math.polar_to_cartesian(star.distance*32,star.orientation),
        })
    belt.custom_tooltip_fields=describe.generate_space(belt.custom_tooltip_fields,belt.asteroid_spawn_definitions)
    gp_validation.asteroid_belt=true
    return belt
end

return asteroid_belt