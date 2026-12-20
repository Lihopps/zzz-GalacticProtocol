local C = require("util.orbital_constant")

local SHELL_ICON ="__base__/graphics/icons/artillery-shell.png"

local base = data.raw["assembling-machine"]["assembling-machine-1"]

local radar = table.deepcopy(base)
radar.name = C.RADAR
radar.minable = { mining_time = 2, result = C.RADAR }
radar.fast_replaceable_group = nil
radar.next_upgrade = nil
radar.energy_usage = "1000MW"
radar.crafting_speed=1
radar.crafting_categories = { C.RADAR_CATEGORY }
radar.crafting_speed = 1
radar.fixed_recipe=C.RECIPE_RADAR
radar.collision_box = {{-3.2, -3.2}, {3.2, 3.2}}
radar.selection_box = {{-3.5, -3.5}, {3.5, 3.5}}   
radar.module_slots = 0
radar.allowed_effects = {} -- pas de productivité
radar.surface_conditions = { { property = "gravity", min=0,max = 0 } } -- orbite uniquement
if radar.energy_source then radar.energy_source.emissions_per_minute = {} end

local radar_item = table.deepcopy(data.raw["item"]["radar"])
radar_item.name = C.RADAR
radar_item.place_result = C.RADAR
radar_item.order = "b[turret]-e[orbital-artillery-radar]"

local radar_recipe = {
  type = "recipe",
  name = C.RADAR,
  enabled = lihop_debug, -- TODO : lier à une technologie
  ingredients = { -- PLACEHOLDER
    { type = "item", name = "electric-furnace", amount = 1 },
    { type = "item", name = "radar", amount = 1 },
  },
  results = { { type = "item", name = C.RADAR, amount = 1 } },
}
data:extend({
  { type = "recipe-category", name = C.RADAR_CATEGORY },
  {
    type = "recipe",
    name = C.RECIPE_RADAR,
    categories = {C.RADAR_CATEGORY},
    enabled = lihop_debug,
    raise_on_crafted=true,
    energy_required = C.RADAR_TIME,
    --ingredients = { { type = "item", name = item, amount = 1 } },
    --results = { { type = "item", name = C.DUMMY, amount = 1 } },
    main_product = "",
    icon=SHELL_ICON,
    hide_from_player_crafting = true,
    allow_productivity = false,
    auto_recycle = false,
    overload_multiplier=1
  },
})
data:extend({ radar, radar_item, radar_recipe })