lihop_debug=false

gp_slider_value={1/6,1/4,1/3,1/2,3/4,1,1+1/3,1+1/2,2,3,4,6}
gp_gazeous_graphics=10
gp_gazeous_productivity={
    hight_low=0.25,
    low=0.5,
    normal=1,
    hight=2,
    hight_hight=3
}

gp_solid_graphics=10

gp_star_graphics=10
gp_star_list={}
gp_dyson_site=""
gp_freezing_blacklist={}
gp_radioactive_items={}--{"uranium-ore", "uranium-235","uranium-238","uranium-fuel-cell","nuclear-fuel"}
gp_radioactive_resources={}--{"uranium-ore"}
gp_uranium_item=nil--{ "uranium-ore", "uranium-235", "uranium-238", "uranium-fuel-cell" }

gp_validation={
    titanium=false,
    crystal=false,
    asteroid_belt=false,
    giant_gas=false
}
gp_puzzle={
    location={}
}

require("util.randomlua")
require("util.noise_expression_base")

require("prototypes.group")
require("prototypes.tile")
require("prototypes.technologies.technology")
require("prototypes.items")
require("prototypes.fluids")
require("prototypes.recipe")
require("prototypes.equipment")
require("prototypes.resource")
require("prototypes.entities.star-factory")
require("universe.dyson_sphere")
require("universe.space-station")
require("prototypes.entities.platform-silo")
require("prototypes.entities.plasma-tank")
require("prototypes.entities.plasma-pipe")
require("prototypes.entities.harvester")
require("prototypes.entities.ascenseur")
require("prototypes.entities.trees")
require("prototypes.entities.plasma-thruster")
require("prototypes.entities.orbital-canon")
require("prototypes.entities.orbital-radar")

--require("prototypes.entities.shield")








-- local test= table.deepcopy(data.raw.item["iron-plate"])
-- test.name="item-test"


-- test.spoil_ticks = 60 * 10
-- test.spoil_to_trigger_result = {
--   items_per_trigger = 1,
--   trigger = {
--     type = "direct",
--     action_delivery = {
--       type = "instant",
--       source_effects = {
--         { type = "script", effect_id = "mon-item-spoiled" }
--       }
--     }
--   }
-- }
-- data:extend({test})
-- --data.raw.planet["vulcanus"].hidden=true
-- local recipe = table.deepcopy(data.raw.recipe["iron-gear-wheel"])
-- recipe.name = "test-gear"
-- recipe.localised_name = "Test gear"
-- recipe.enabled = true
-- recipe.results = {
--   { type = "item", name = "item-test", amount = 1, independent_probability = 0.01 }
-- }

-- data:extend({recipe})

