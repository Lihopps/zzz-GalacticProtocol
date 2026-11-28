local resource_autoplace = require("__core__/lualib/resource-autoplace")
local sounds = require("__base__/prototypes/entity/sounds")

resource_autoplace.initialize_patch_set("holmium-ore", true)

local stone_driving_sound =
{
  sound =
  {
    filename = "__base__/sound/driving/vehicle-surface-stone.ogg", volume = 0.8,
    advanced_volume_control = {fades = {fade_in = {curve_type = "cosine", from = {control = 0.5, volume_percentage = 0.0}, to = {1.5, 100.0 }}}}
  },
  fade_ticks = 6
}

local function resource(resource_parameters, autoplace_parameters)

  return
  {
    type = "resource",
    name = resource_parameters.name,
    icon = data.raw["item"][resource_parameters.name].icon,
    flags = {"placeable-neutral"},
    localised_name=resource_parameters.localised_name,
    order="a-b-"..resource_parameters.order,
    tree_removal_probability = 0.8,
    tree_removal_max_distance = 32 * 32,
    minable = resource_parameters.minable or
    {
      --mining_particle = resource_parameters.name .. "-particle",
      mining_time = resource_parameters.mining_time,
      result = resource_parameters.name
    },
    category = resource_parameters.category,
    subgroup = resource_parameters.subgroup,
    walking_sound = resource_parameters.walking_sound,
    driving_sound = resource_parameters.driving_sound,
    collision_mask = resource_parameters.collision_mask,
    collision_box = {{-0.1, -0.1}, {0.1, 0.1}},
    selection_box = {{-0.5, -0.5}, {0.5, 0.5}},
    autoplace = {probability_expression="0"},
    stage_counts = {15000, 9500, 5500, 2900, 1300, 400, 150, 80},
    stages =
    {
      sheet =
      {
        filename = "__zzz-GalacticProtocol__/graphics/entity/" .. resource_parameters.name .. "/" .. resource_parameters.name .. ".png",
        priority = "extra-high",
        size = 128,
        frame_count = 8,
        variation_count = 8,
        scale = 0.5
      }
    },
    map_color = resource_parameters.map_color,
    mining_visualisation_tint = resource_parameters.mining_visualisation_tint,
    factoriopedia_simulation = resource_parameters.factoriopedia_simulation
  }
end


data:extend({
  --   resource(
  --   {
  --     name = "holmium-ore",
  --     order = "f",
  --     map_color = {250/255,  164/255, 232/255},
  --     mining_time = 1,
  --     localised_name={"item-name.holmium-ore"},
  --     walking_sound = sounds.ore,
  --     driving_sound = stone_driving_sound,
  --     mining_visualisation_tint = {r = 250/255, g = 164/255, b = 232/255, a = 1.000}, -- rgb(250, 164, 232)
  --     --factoriopedia_simulation = simulations.factoriopedia_stone,
  --   },
  --   {
  --     base_density = 4,
  --     regular_rq_factor_multiplier = 1.0,
  --     starting_rq_factor_multiplier = 1.1,
  --     --probability_expression = 0,
  --   }
  -- ),
  resource(
    {
      name = "gp-titan-ore",
      order = "f",
      map_color = {22/255, 22/255, 22/255},
      mining_time = 1,
      localised_name={"item-name.gp-titan-ore"},
      walking_sound = sounds.ore,
      driving_sound = stone_driving_sound,
      mining_visualisation_tint ={r =0, g = 0, b = 0, a = 0.61}, -- rgb(242, 223, 58)
      --factoriopedia_simulation = simulations.factoriopedia_stone,
    },
    {
      base_density = 3,
      regular_rq_factor_multiplier = 0.8,
      starting_rq_factor_multiplier = 0.7,
      --probability_expression = 0,
    }
  ),
})

data.raw.resource["gp-titan-ore"].stage_counts= {5000, 3000, 1500, 1100, 7000, 200, 100, 50}
data.raw.resource["gp-titan-ore"].stages =
    {
      sheet =
      {
        filename = "__zzz-GalacticProtocol__/graphics/entity/titan-ore/titan-ore.png",
        priority = "extra-high",
        width = 40,
        height = 40,
        frame_count = 4,
        variation_count = 8,
        scale = 1
      }
    }
data.raw.resource["gp-titan-ore"].minable =
    {
      mining_particle = "stone-particle",
      mining_time = 5,
      result = "gp-titan-ore",
      fluid_amount = 20,
      required_fluid = "ammonia"
    }