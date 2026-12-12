local util_math = require("util.math")
local plan=require("util.plan")
local backers = require("base.backers")

local star_creator = require("universe.star")
local planet_creator=require("universe.planet")
local edge_creator=require("universe.edge")
local techno=require("prototypes.technologies.stellar_discovering")


--local planet_distance = { 10, 15, 20, 25, 30, 35, 40, 45 }

local system = {}


---generate system
---@param name any name o system
---@param system_data any position of star and connection to other system
function system.generate(galaxy,name, system_data)
    data:extend({{
        type = "item-subgroup",
        name = "gpstar-" .. name,
        group = "planets",
        order = name,
    }})

    local p_distance = table.deepcopy(planet_distance)
    local system_gen = mwc(util_math.hash(name))


    local planet_number = system_gen:random(settings.startup["gp-universe-min-planet"].value,settings.startup["gp-universe-max-planet"].value)
    local planet_distance=util_math.random_spaced_integers(planet_number, 10, 45, 3, system_gen)
    local sun_size = system_gen:random(400, 1200) -- Calidus 800

    local sys = {}
    local p_distance = table.deepcopy(planet_distance)
    for i = 1, planet_number do
        local p_name =util_math.find_name(system_gen,backers)-- backers[system_gen:random(1, #backers)]
        local i_distance = system_gen:random(1, #p_distance)
        local distance = p_distance[i_distance]
        local orientation = system_gen:random(8, 40)/100

        
        sys[p_name] = { position = util_math.polar_to_cartesian(distance,orientation), connection = {} }

        table.remove(p_distance, i_distance)
    end

    --creer les routes entre planet (mathmatiquement)
    sys = plan.triangulate(sys)

    -- on créé le soleil dans factorio
    local sun=star_creator.generate(name, sun_size, util_math.cartesian_to_polar(system_data.position),system_gen)
    data:extend({sun})
    techno.create_technology(sun)

    local sys_name_sorted=util_math.sorted_by_distance(sys)
    -- on créé chaque planet dans factorio
    for i=1,#sys_name_sorted do
        local p_name=sys_name_sorted[i]
        local p_data=sys[p_name]
 

        local object=planet_creator.generate(system_gen,sun,p_name,p_data)
        object.origin=system_data.position
        object.order=tostring(i)
        data:extend({object})
        techno.create_technology(object)
        
        for i=1,(object.moon_number or 0) do
            local moon_orientation=(sun.orientation+i*1/object.moon_number) % 1
            local moon_name = util_math.find_name(system_gen,backers)-- backers[system_gen:random(1, #backers)]
            local moon=planet_creator.create_moon(sun,object, moon_name,moon_orientation)
            moon.origin=util_math.planet_pos(sun,object)
            moon.order=object.order.."-"..tostring(i)
            data:extend({moon})
            techno.create_technology(moon)

            local connection=edge_creator.planet_to_planet("gpstar-" .. name, object.name, moon.name)
            connection.shape="line"
            connection.length=1500
            connection.order=moon.order.."-[connection]"
            data:extend({connection})
        end
    end

    --on créé chaque edge dans factorio
    local names = {}
    for name in pairs(sys) do names[#names + 1] = name end
    table.sort(names)

    for _, a in ipairs(names) do
        for _, b in ipairs(sys[a].connection) do
            if a < b then              -- chaque paire n'est traitée qu'une fois
                local edge=edge_creator.planet_to_planet("gpstar-" .. name,a, b)
                edge.origin=system_data.position
                --edge.order="z-"..edge.name
                edge.order=nil
                data:extend({edge})
                
            end
        end
    end


    
    
    --helpers.write_file("testddd.json",helpers.table_to_json(sys_name_sorted))
    
    --on créé la connection soleil , first planet dans factorio
    local edge=edge_creator.planet_to_planet("gpstar-" .. name,"gpstar-" .. name, sys_name_sorted[1])
    edge.origin=system_data.position
    --edge.order="z-"..edge.name
    edge.order=nil
    data:extend({edge})

    sys_name_sorted=util_math.sorted_by_distance(sys,true)
    --on créé les systems-edges, on les relies a la last planet
    for _,other_star in pairs(system_data.connection) do
        local system_edge=planet_creator.generate_system_edge(galaxy,name,system_data,other_star)
        system_edge.origin=system_data.position
        data:extend({system_edge})
        techno.create_technology(system_edge)

        edge=edge_creator.planet_to_planet("gpstar-" .. name,system_edge.name, sys_name_sorted[1],false,"edge")
        edge.origin=system_data.position
        --edge.order="z-"..edge.name
        edge.order=nil
        data:extend({edge})
    end

end

function system.repopulate_calidus(galaxy)
    local sys_name="Calidus"
    local last_system="aquilo"
    local first_planet="vulcanus"
    local system_gen = mwc(util_math.hash(sys_name))
    data:extend({{
        type = "item-subgroup",
        name = "gpstar-" .. sys_name,
        group = "planets",
        order = "0",
    }})


    --creation de Calidus + connection
    local sun=star_creator.generate(sys_name, 800, {distance=0,orientation=0},system_gen)
    data:extend({sun})
    techno.create_technology(sun)
    local sun_edge=edge_creator.planet_to_planet("gpstar-" .. sys_name,"gpstar-" .. sys_name, first_planet)
    sun_edge.order=nil
    data:extend({sun_edge})

    data.raw["planet"]["vulcanus"].subgroup="gpstar-" .. sys_name
    data.raw["planet"]["vulcanus"].order="1"

    data.raw["planet"]["nauvis"].subgroup="gpstar-" .. sys_name
    data.raw["planet"]["nauvis"].order="2"

    data.raw["planet"]["gleba"].subgroup="gpstar-" .. sys_name
    data.raw["planet"]["gleba"].order="3"

    data.raw["planet"]["fulgora"].subgroup="gpstar-" .. sys_name
    data.raw["planet"]["fulgora"].order="4"

    data.raw["planet"]["aquilo"].subgroup="gpstar-" .. sys_name
    data.raw["planet"]["aquilo"].order="5"

    data.raw["space-connection"]["nauvis-vulcanus"].order=nil
    data.raw["space-connection"]["nauvis-vulcanus"].subgroup="gpstar-" .. sys_name
    data.raw["space-connection"]["nauvis-gleba"].order=nil
    data.raw["space-connection"]["nauvis-gleba"].subgroup="gpstar-" .. sys_name
    data.raw["space-connection"]["nauvis-fulgora"].order=nil
    data.raw["space-connection"]["nauvis-fulgora"].subgroup="gpstar-" .. sys_name
    data.raw["space-connection"]["vulcanus-gleba"].order=nil
    data.raw["space-connection"]["vulcanus-gleba"].subgroup="gpstar-" .. sys_name
    data.raw["space-connection"]["gleba-fulgora"].order=nil
    data.raw["space-connection"]["gleba-fulgora"].subgroup="gpstar-" .. sys_name
    data.raw["space-connection"]["gleba-aquilo"].order=nil
    data.raw["space-connection"]["gleba-aquilo"].subgroup="gpstar-" .. sys_name
    data.raw["space-connection"]["fulgora-aquilo"].order=nil
    data.raw["space-connection"]["fulgora-aquilo"].subgroup="gpstar-" .. sys_name

    -- connection au autre system
    for _,other_star in pairs(galaxy["Calidus"].connection) do
        local system_edge=planet_creator.generate_system_edge(galaxy,sys_name,galaxy["Calidus"],other_star)
        --system_edge.origin=system_data.position
        data:extend({system_edge})
        techno.create_technology(system_edge)

        local edge=edge_creator.planet_to_planet("gpstar-" .. sys_name,system_edge.name, last_system,false,"edge")
        --edge.origin=system_data.position
        --edge.order=nil
        data:extend({edge})
    end
end

return system
