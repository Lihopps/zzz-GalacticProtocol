local util_math = require("util.math")
local belt = require("universe.belt")
--local asteroid_util = require("universe.asteroid")
local asteroid_util = require("universe.asteroid_spawn")
local surface = require("universe.surface")
local stg=require("util.stellar_object_graphics")
local describe = require("util.planet_description")

--local belt=require("prototypes.asteroids-belt")
--local planet_gen_settings=require("prototypes.planet_gen_settings")




local planetCreator = {}

local function make_gazeous_planet(planet_gen, star, p_name, p_data)
    local gp_gazeous_productivity_key={}
    for name,value in pairs(gp_gazeous_productivity) do table.insert(gp_gazeous_productivity_key,name) end
    local solar = util_math.make_curve_log(star.solar_power_in_space)
    local position = util_math.cartesian_to_polar(p_data.position)
    local planet = table.deepcopy(data.raw["space-location"]["solar-system-edge"])
    planet.icon=nil
    planet.icons=nil
    planet.starmap_icon=nil
    planet.starmap_icons=nil
    planet.platform_surface_render_parameters=nil
    

    planet.magnitude = planet_gen:random(2, 4)
    planet.gravity_pull = planet.magnitude * 10
    planet.name = p_name
    planet.localised_name = p_name
    planet.draw_orbit = true
    planet.distance = position.distance
    planet.orientation = position.orientation
    planet.label_orientation = position.orientation
    planet.auto_save_on_first_trip = false
    planet.solar_power_in_space = solar(position.distance)
    planet.moon_number = planet_gen:random(2, 4)
    planet.subgroup = star.name
    planet.asteroid_spawn_influence = 0
    planet.asteroid_spawn_definitions = asteroid_util.make_asteroids_spawn("gas_giant",planet_gen,gp_asteroid_families)
    planet.gp_custom_info={
        big=true,
        gazeous_field=gp_gazeous_productivity_key[planet_gen:random(1,#gp_gazeous_productivity_key)]
    }
    planet.custom_tooltip_fields={
        {
            name = {"star.gazeous_field"},
            value = {"star.gazeous_field_value",tostring(gp_gazeous_productivity[planet.gp_custom_info["gazeous_field"]])}
        }
    }
    planet=stg.gazeous_graphics(planet_gen,planet)
    planet.custom_tooltip_fields=describe.generate_space(planet.custom_tooltip_fields,planet.asteroid_spawn_definitions)
    gp_validation.giant_gas=true
    
    return planet
end



local function make_solid_planet(planet_gen, star, p_name, p_data)
    local position = util_math.cartesian_to_polar(p_data.position)
    local solar = util_math.make_curve_log(star.solar_power_in_space)
    local planet = table.deepcopy(data.raw["planet"]["nauvis"])
    planet.icon=nil
    planet.icons=nil
    planet.starmap_icon=nil
    planet.starmap_icons=nil
    planet.platform_surface_render_parameters.platform_backdrop=nil

    planet.name = p_name
    planet.localised_name = p_name
    planet.draw_orbit = true
    planet.magnitude = planet_gen:random(7, 20) / 10 --0.7 et 2  
    planet.distance = position.distance
    planet.orientation = position.orientation
    planet.label_orientation = position.orientation
    planet.auto_save_on_first_trip = false
    planet.solar_power_in_space = solar(position.distance)
    planet.surface_properties["solar-power"] = util_math.clamp(
        solar(position.distance) - planet_gen:random(10, solar(position.distance)), 1, solar(position.distance))
    planet.subgroup = star.name
    planet.moon_number = planet_gen:random(0, 2)
    planet.asteroid_spawn_influence = 0
    planet.asteroid_spawn_definitions = asteroid_util.make_asteroids_spawn("planet",planet_gen,gp_asteroid_families)
    planet.custom_tooltip_fields={}
    planet = surface.create_surface(planet_gen, planet, planet.surface_properties["solar-power"])

    -- generator.populate_map_gen_settings(planet, {
    --   pool = gp_planet_pool, gen_planet = planet_gen, used = used,
    --   star_luminosity = 1, body = "planet",
    --   required_resources = {},
    -- })

    planet.custom_tooltip_fields=#planet.custom_tooltip_fields>=1 and planet.custom_tooltip_fields or nil
    
    planet=stg.solid_graphics(planet_gen,planet)
    planet.localised_description=describe.generate(planet)
    planet.custom_tooltip_fields=describe.generate_space(planet.custom_tooltip_fields,planet.asteroid_spawn_definitions)
    if planet.name=="JaroslavPialek" then
        log("ici")
    end
    return planet
end


function planetCreator.create_moon(star, parent, p_name, orientation)
    local moon_gen = mwc(util_math.hash(p_name))
    local solar = parent.solar_power_in_space
    --local orientation=moon_gen:random()
    local moon = table.deepcopy(data.raw["planet"]["nauvis"])
    moon.icon=nil
    moon.icons=nil
    moon.starmap_icon=nil
    moon.starmap_icons=nil
    moon.platform_surface_render_parameters.platform_backdrop=nil

    moon.name = p_name
    moon.localised_name = {"",{"star.moon"},p_name}
    moon.draw_orbit = false
    moon.magnitude = parent.magnitude/2 + ((-1)^moon_gen:random(1,2))*(moon_gen:random()/5)
    moon.distance = moon.magnitude + parent.magnitude + 0.05
    moon.orientation = orientation
    moon.label_orientation = orientation
    moon.auto_save_on_first_trip = false
    moon.solar_power_in_space = solar
    moon.surface_properties["solar-power"] = util_math.clamp(solar - moon_gen:random(10, solar), 1, solar)
    moon.subgroup = star.name
    moon.asteroid_spawn_definitions = parent.asteroid_spawn_definitions
    moon.asteroid_spawn_influence = 0
    moon.parent_distance=parent.distance
    moon.is_moon=true
    moon.custom_tooltip_fields={}
    moon = surface.create_surface(moon_gen, moon, moon.surface_properties["solar-power"])

    moon.custom_tooltip_fields=#moon.custom_tooltip_fields>=1 and moon.custom_tooltip_fields or nil
    
    moon=stg.solid_graphics(moon_gen,moon)
    moon.localised_description=describe.generate(moon)
    moon.custom_tooltip_fields=describe.generate_space(moon.custom_tooltip_fields,moon.asteroid_spawn_definitions)
    return moon
end

function planetCreator.generate_system_edge(galaxy, name, system_data, other_star)
    local orientation = util_math.orientation_between(galaxy[name].position, galaxy[other_star].position)
    local system_gen = mwc(util_math.hash(name..other_star))
    local system_edge = {
        type = "space-location",
        name = "gpstar-" .. name .. "-system-edge-to-gpstar-" .. other_star .. "-system-edge",
        localised_name={"star.edge",name,other_star},
        icon = "__space-age__/graphics/icons/solar-system-edge.png",
        starmap_icon = "__space-age__/graphics/icons/starmap-solar-system-edge.png",
        starmap_icon_size = 512,
        order = "99",
        subgroup = "gpstar-" .. name,
        gravity_pull = -10,
        distance = 50,
        auto_save_on_first_trip=false,
        orientation = orientation,
        magnitude = 1.0,
        label_orientation = orientation,
        asteroid_spawn_influence = 0,
        asteroid_spawn_definitions =asteroid_util.make_asteroids_spawn("system_edge",system_gen,gp_asteroid_families)
    }
    system_edge.custom_tooltip_fields=describe.generate_space(system_edge.custom_tooltip_fields,system_edge.asteroid_spawn_definitions)
    return system_edge
end

function planetCreator.generate(system_gen, star, p_name, p_data)
    local planet_gen = mwc(util_math.hash(p_name))
    local randnumber = system_gen:random()
    if randnumber < 0.075 then
        return belt.generate_asteroid_belt(planet_gen, star, p_name, p_data)
    elseif randnumber < 0.15 then
        return make_gazeous_planet(planet_gen, star, p_name, p_data)
    else
        return make_solid_planet(planet_gen, star, p_name, p_data)
    end
end

function planetCreator.switch_vanilla_method(gen_switch,proto,planet_lib)
    if proto.hidden then return end
    
    --on supprime les connections au proto
    for name,connection in pairs(data.raw["space-connection"]) do
        if connection.from==proto.name or connection.to==proto.name then
            data.raw["space-connection"][name]=nil
        end
    end

    --on switch
    local source=data.raw.planet[util_math.get_random_name(gen_switch,proto)]
    proto.orbit=nil
    proto.distance=source.distance
    proto.orientation=source.orientation
    proto.subgroup=source.subgroup
    proto.order=source.order
    proto.origin=source.origin
    proto.label_orientation=source.label_orientation
    proto.auto_save_on_first_trip=false
    proto.solar_power_in_space = source.solar_power_in_space
    proto.surface_properties["solar-power"] = source.surface_properties["solar-power"]
    proto.asteroid_spawn_influence = 0
    if not proto.custom_tooltip_fields then proto.custom_tooltip_fields={} end
    proto.custom_tooltip_fields=#proto.custom_tooltip_fields>=1 and proto.custom_tooltip_fields or {}
    proto.custom_tooltip_fields=describe.generate_space(proto.custom_tooltip_fields,proto.asteroid_spawn_definitions)
    if source.is_moon then
        proto.localised_name={"",{"star.moon"},{"?",{"planet-name."..proto.name},{"space-location-name."..proto.name},proto.name}}
        proto.draw_orbit=false
        proto.parent_distance=source.parent_distance
    end

    --on gere les space connections
    for name,connection in pairs(data.raw["space-connection"]) do
        if connection.from==source.name then
            local con=table.deepcopy(connection)
            con.from=proto.name
            con.name=proto.name.."-"..con.to
            data:extend({con})
            data.raw["space-connection"][name]=nil
        end
        if connection.to==source.name then
            local con=table.deepcopy(connection)
            con.to=proto.name
            con.name=con.from.."-"..proto.name
            data:extend({con})
            data.raw["space-connection"][name]=nil
        end
    end

    --on supprime les lien a l'ancien
    data.raw["technology"]["planet-discovery-" .. source.name]=nil
    data.raw.planet[source.name]=nil
end


return planetCreator
