local collector=require("util.collector")
local noise=require("util.noise_expression")
local noise2=require("util.noise_expression2")


local util_galaxy=require("universe.galaxy")
local edge_creator=require("universe.edge")
local surface=require("universe.surface")
local techno=require("prototypes.technologies.stellar_discovering")
local despoil=require("util.despoilage")

local seed=12
--list of uses name for object : populate a chaque création
gpobject_name={}
gp_noise_elevation_temp=noise.build_noise_expressions(seed,"gp_elev_temp")

noise2.gp_resource_autoplace_settings()
noise2.gp_enemy_base()


local custom_list={"tree","turret","unit-spawner","plant"}
gp_map_gen_collected=collector.collect_autoplace_by_distance(nil,custom_list)
--gp_map_gen_collected=collector.add(gp_map_gen_collected,"entity","holmium-ore",0,80)
gp_map_gen_collected=collector.add(gp_map_gen_collected,"entity","gp-titan-ore",0,80)
helpers.write_file("collected.json",helpers.table_to_json(gp_map_gen_collected))

gp_asteroid_families = require("universe.asteroid_spawn").collect_asteroids()

--suppresion de la starmap de base  TODO : geré les mods qui change la starmap
if data.raw["utility-sprites"] and data.raw["utility-sprites"]["default"] then
  data.raw["utility-sprites"]["default"]["starmap_star"].layers = {{
      type = "sprite",
      filename = "__core__/graphics/empty.png",
      priority = "extra-high-no-scale",
      size = 64,
      
    }}
end

-- reset vanilla recipe and vanilla tech to vanilla version 2.1.22
require("base.reset_to_vanilla")


-- stellar object discovering vanilla and modded
techno.rework()





--generate galaxy from seed
util_galaxy.generate_galaxy(seed)
edge_creator.finalize_edge()
surface.planet_size()


require("base.final-fixes")

for name,item in pairs(data.raw.item) do
  if not gp_freezing_blacklist[name] and item.spoil_ticks then
    despoil.create_recipe(name,"gp-freezing")
  end 
end

require("util.transfert")
require("util.gprotocole").set(seed)
--for debugin
if lihop_debug then
  require("util.debug")
end
