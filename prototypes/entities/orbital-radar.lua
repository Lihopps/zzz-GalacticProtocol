local C = require("util.orbital_constant")

local base = data.raw["assembling-machine"]["assembling-machine-1"]

local radar = table.deepcopy(base)
radar.name = C.RADAR
radar.minable = { mining_time = 2, result = C.RADAR }
radar.fast_replaceable_group = nil
radar.next_upgrade = nil
radar.energy_usage = "1000MW"
radar.crafting_speed = 1
radar.crafting_categories = { C.RADAR_CATEGORY }
radar.crafting_speed = 1
radar.fixed_recipe = C.RECIPE_RADAR
radar.collision_box = { { -3.2, -3.2 }, { 3.2, 3.2 } }
radar.selection_box = { { -3.5, -3.5 }, { 3.5, 3.5 } }
radar.module_slots = 0
radar.show_recipe_icon=false
radar.subgroup="space-platform"
radar.order= "g[orbital-radar]"  
radar.icon="__zzz-GalacticProtocol__/graphics/icons/radar-orbit.png"
radar.allowed_effects = {}                                                -- pas de productivité
radar.surface_conditions = { { property = "gravity", min = 0, max = 0 } } -- orbite uniquement
if radar.energy_source then radar.energy_source.emissions_per_minute = {} end
radar.graphics_set = {
  animation = {
    layers = {
      {
        filename = "__zzz-GalacticProtocol__/graphics/entity/orbital-radar/radar_sheet.png",
        priority = "high",
        width = 640,
        height = 640,
        frame_count = 32,
        line_length = 6,
        animation_speed = 0.33,
        scale = 0.5,
        shift = { 0.000, -1.057 },
      },
      {
        filename = "__zzz-GalacticProtocol__/graphics/entity/orbital-radar/radar_shadow_sheet.png",
        priority = "high",
        width = 640,
        height = 640,
        frame_count = 32,
        line_length = 6,
        animation_speed = 0.33,
        scale = 0.5,
        draw_as_shadow = true, -- calque d'ombre
        shift = { 1.184, 0.390 },
      }
    }
  }
}

local radar_item = table.deepcopy(data.raw["item"]["radar"])
radar_item.name = C.RADAR
radar_item.icon="__zzz-GalacticProtocol__/graphics/icons/radar-orbit.png"
radar_item.place_result = C.RADAR
radar_item.order = "b[turret]-e[orbital-artillery-radar]"
radar_item.subgroup="space-platform"
radar_item.order= "g[orbital-radar]"  

local radar_recipe = {
  type = "recipe",
  name = C.RADAR,
  subgroup="space-platform",
  order= "g[orbital-radar]",
  enabled = lihop_debug, -- TODO : lier à une technologie
  ingredients = {        -- PLACEHOLDER
    { type = "item", name = "electric-furnace", amount = 1 },
    { type = "item", name = "radar",            amount = 1 },
  },
  results = { { type = "item", name = C.RADAR, amount = 1 } },
}
data:extend({
  { type = "recipe-category", name = C.RADAR_CATEGORY },
  {
    type = "recipe",
    name = C.RECIPE_RADAR,
    categories = { C.RADAR_CATEGORY },
    enabled = lihop_debug,
    raise_on_crafted = true,
    energy_required = C.RADAR_TIME,
    main_product = "",
    icon = "__zzz-GalacticProtocol__/graphics/icons/orbital-scanning.png",
    hide_from_player_crafting = true,
    allow_productivity = false,
    hidden_in_factoriopedia=true,
    auto_recycle = false,
    overload_multiplier = 1
  },
})
data:extend({ radar, radar_item, radar_recipe })
