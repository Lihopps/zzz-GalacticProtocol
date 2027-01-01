local plan=require("util.plan")
local backers=require("base.backers")

local util_math=require("util.math")
local system=require("universe.system")
local star=require("universe.star")
local planet_creator=require("universe.planet")
local edge_creator=require("universe.edge")
local describe = require("util.planet_description")
local int_mod = require("util.integrate_modded")

local base={
    vulcanus=true,
    nauvis=true,
    gleba=true,
    fulgora=true,
    aquilo=true,
}

local function switch_location(gen_switch,proto)
    if proto.type=="planet" then 
        planet_creator.switch_vanilla_method(gen_switch,proto,proto.orbit)
    else
        log("ici c'est pas une planet ".. proto.name)
    end
end

local galaxy={}

function galaxy.integrat_modded(seed)
    local gen_switch=mwc(seed+seed)
    --switch des planete et space-location
    --log(gp_mod_prototypes)
    for name,proto in pairs(gp_planet_added) do
        if not base[proto.name] then
            switch_location(gen_switch,data.raw[proto.type][proto.name])
        end
    end



    --add/change recipe for yson sphere part
    int_mod.create_catalyseur(gen_switch)
end

---Function to generate galaxy
---@param seed number 
function galaxy.generate_galaxy(seed)
    local galaxy_gen=mwc(seed)
    local number_system=galaxy_gen:random(settings.startup["gp-universe-min-system"].value,settings.startup["gp-universe-max-system"].value)
    local systems_position=plan.place_points(number_system,2*50,2*80,galaxy_gen,100)

    -- init avec le system existant
    local gal={
        ["Calidus"]={
            position={x=0,y=0},
            connection={}
        }
    }
    --ajoute tout les systems
    for i=2,#systems_position do
        local name=util_math.find_name(galaxy_gen,backers)--backers[galaxy_gen:random(1,#backers)]
        gal[name]={position=systems_position[i],connection={}}
    end

    --creer les routes interstellaire (mathmatiquement)
    gal=plan.triangulate(gal)   
    gal=plan.apply_density(gal,0.5,galaxy_gen)

    -- genere les systems
    for name,system_data in pairs(gal) do
        if name=="Calidus" then
            --rework base system
            system.repopulate_calidus(gal)
        else
            system.generate(gal,name,system_data)
        end
    end

    --genere les routes interstellaire (dans le jeu)
    local names = {}
    for name in pairs(gal) do names[#names + 1] = name end
    table.sort(names)

    data:extend({{
        type = "item-subgroup",
        name = "gpstar-stellar-edge",
        group = "planets",
        order = "zz99",
    }})

    for _, a in ipairs(names) do
        for _, b in ipairs(gal[a].connection) do
            if a < b then              -- chaque paire n'est traitée qu'une fois
                local a_name="gpstar-" .. a .. "-system-edge-to-gpstar-" .. b .. "-system-edge"
                local b_name="gpstar-" .. b .. "-system-edge-to-gpstar-" .. a .. "-system-edge"
                local edge=edge_creator.planet_to_planet("planet-connections",a_name, b_name,false,"interstellar")
                edge.shape="line"
                edge.subgroup="gpstar-stellar-edge"
                data:extend({edge})
            end
        end
    end


    --generate dyson site
    local dyson_site_name=names[galaxy_gen:random(1,#names)]
    star.transform(dyson_site_name)


    helpers.write_file("galaxy.json",helpers.table_to_json(gal))
end

return galaxy