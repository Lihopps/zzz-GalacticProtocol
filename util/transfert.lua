require("prototypes.puzzle")
--- transfert from data stage to control stage

local hazard_surfaces={
  ["platform"] = {"no_oxygen", "cold"},
  ["aquilo"]={"cold"}
}

--- compil des edges pour discovering
local connections = {}
for name, proto in pairs(data.raw["space-connection"]) do
  if not connections[proto.from] then connections[proto.from] = {} end
  if not connections[proto.to] then connections[proto.to] = {} end

  connections[proto.from][proto.to] = proto.length
  connections[proto.to][proto.from] = proto.length
end

local space_location_info = {}
for name, proto in pairs(data.raw["space-location"]) do
  if proto.gp_custom_info then
    space_location_info[name] = proto.gp_custom_info
  end
end
for name, proto in pairs(data.raw["planet"]) do
  if proto.gp_custom_info then
    space_location_info[name] = proto.gp_custom_info
  end
  if proto.gp_flags_hazard then
    hazard_surfaces[name]=proto.gp_flags_hazard
  end
end

local star_recipe={}
for name,recipe in pairs(data.raw.recipe) do
  if recipe.gp_star_factory_recipe then
    local rec={ingredients={},products={}}
    for _,ingredient in pairs(recipe.ingredients) do
      rec.ingredients[ingredient.name]=ingredient.amount
    end
    for _,result in pairs(recipe.results) do
      rec.products[result.name]=result.amount
    end
    table.insert(star_recipe,rec)
  end
end
local star_ingredient={}
for _,recipe in pairs(star_recipe) do
  for name,count in pairs(recipe.ingredients) do
    star_ingredient[name]=true
    data.raw.item[name].send_to_orbit_mode="automated"
  end
end

local gp_data = {
  gp_gazeous_graphics = gp_gazeous_graphics,
  gp_gazeous_productivity = gp_gazeous_productivity,
  gp_solid_graphics = gp_solid_graphics,
  gp_star_graphics = gp_star_graphics,
  gp_star_list=gp_star_list,
  gp_dyson_site=gp_dyson_site,
  gp_uranium_item=gp_uranium_item,
  star_recipe=star_recipe,
  star_ingredient=star_ingredient,
  connections = connections,
  space_location_info = space_location_info
}
data:extend({
  {
    type = "mod-data",
    data = gp_data,
    name = "gp_data"
  }
})

data:extend{{
  type = "mod-data",
  name = "gp_hazards",
  data = {
    surfaces =hazard_surfaces,
    radioactive_items =gp_radioactive_items ,
    radioactive_resources = gp_radioactive_resources,
  }
}}

--de la plus petite value a la plus grande
local standard={
  vulcanus=16,
  nauvis=24,
}
local gp_coord={
  ["standard"]=helpers.encode_string(helpers.table_to_json(standard)),
  ["secret"]=""
}

data:extend({
  {
    type = "mod-data",
    data = gp_coord,
    name = "gp_coord"
  }
})

for _,name in pairs(gp_radioactive_items) do
  data.raw.item[name].custom_tooltip_fields=data.raw.item[name].custom_tooltip_fields or {}
  table.insert(data.raw.item[name].custom_tooltip_fields,{
    name={"hazard.radiation"},
    value="[virtual-signal=signal-radioactivity]"
  })

end
for _,name in pairs(gp_radioactive_resources) do
  data.raw.resource[name].custom_tooltip_fields=data.raw.resource[name].custom_tooltip_fields or {}
  table.insert(data.raw.resource[name].custom_tooltip_fields,{
    name={"hazard.radiation"},
    value="[virtual-signal=signal-radioactivity]"
  })
end

data:extend({
  {
    type = "mod-data",
    data = gp_puzzle,
    name = "gp_puzzle"
  }
})


---------------------------------------------------------------------------------------------------------------------
--on s'assure que tout est présent sinon on supprime toutes les simulations est on en mets une avec message d'erreur
---------------------------------------------------------------------------------------------------------------------
local function print_error(message)
  data.raw["utility-constants"]["default"].main_menu_simulations = {}
  require("menu-simulation.simulation-error").create_message_simulation(
  "gp-error",
  message,
  {x = 15, y = -5}
)
end

-- gp_validation={
--     titanium=false,
--     crystal=false,
--     asteroid_belt=false,
--     giant_gas=false
-- }

local str={{"gp-error.start-error"}}
local error=false
for name,value in pairs(gp_validation) do
  if value==false then
    error=true
    table.insert(str,{"gp-error."..name})
  end
end
if error then
  table.insert(str,{"gp-error.change-seed"})
  print_error(str)
end