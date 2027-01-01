local C = require("util.orbital_constant")
local orbital_graphics = require("graphics.entity.orbital-canon.orbital_cannon_graphics")
local orbital_graphics_fire = require("graphics.entity.orbital-canon.fire.orbital_cannon_graphics")

-- Icônes empruntées à la vanilla (PLACEHOLDER)
--local TOOL_ICON = "__base__/graphics/icons/artillery-targeting-remote.png"

---------------------------------------------------------------------------
-- Recette de tir : 1 obus -> 1 produit factice, durée = animation
---------------------------------------------------------------------------
data:extend({
  { type = "recipe-category", name = C.CATEGORY },
  { type = "sound",           name = C.CANNON,  filename = "__zzz-GalacticProtocol__/graphics/entity/orbital-canon/fire/orbital-cannon-fire.ogg"}--"__space-age__/sound/entity/railgun-turret/railgun-turret-gunshot-5.ogg" }
})

for item, projectile in pairs(C.SHELL_PROJECTILES) do
  local icons={}
  table.insert(icons,{
    icon = "__zzz-GalacticProtocol__/graphics/icons/orbital-artillery-base.png",
  })

  if data.raw.ammo[item].pictures then 
    for _,layer in pairs(data.raw.ammo[item].pictures.layers or data.raw.ammo[item].pictures) do
      if not layer.draw_as_light then
        table.insert(icons,{
          icon=layer.filename,
          size=layer.size or 64,
          scale=layer.scale/2 or 1/2,
          shift={10,5}
        })
      end
    end
  elseif data.raw.ammo[item].icon then
    table.insert(icons,{
        icon= data.raw.ammo[item].icon,
        scale=data.raw.ammo[item].scale or 0.5,
        shift={10,5}
    })
  elseif data.raw.item[item].icon then
    table.insert(icons,{
        icon= data.raw.item[item].icon,
        scale=data.raw.item[item].scale or 0.5,
        shift={10,5}
    })
  end
  local proto=data.raw.item[item] or data.raw.ammo[item]
  proto={"?",{"item-name."..proto.name},item}
  data:extend({
    -- Produit factice : jamais visible, le script vide la sortie à chaque tir
    {
      type = "recipe",
      name = C.RECIPE .. item,
      categories = { C.CATEGORY },
      localised_name={"",{"recipe-name.orbital-artillery-shell"},"(",proto, ")"},
      localised_description={"recipe-description.orbital-artillery-shell",item},
      enabled = lihop_debug,
      raise_on_crafted = true,
      energy_required = C.FIRE_TIME,
      ingredients = { { type = "item", name = item, amount = 1 } },
      --results = { { type = "item", name = C.DUMMY, amount = 1 } },
      main_product = "",
      icons = icons,
      subgroup="space-platform",
      order= "h[orbital-artillery]-a[recipe]"..(item.order or "a"), 
      hide_from_player_crafting = true,
      allow_productivity = false,
      auto_recycle = false,
      overload_multiplier = 1
    },
  })
end

---------------------------------------------------------------------------
-- Le canon : un furnace
---------------------------------------------------------------------------
local base = data.raw["furnace"]["electric-furnace"]

local cannon = table.deepcopy(base)
cannon.name = C.CANNON
cannon.icon="__zzz-GalacticProtocol__/graphics/entity/orbital-canon/orbital-cannon-icon.png"
cannon.minable = { mining_time = 0.5, result = C.CANNON }
cannon.fast_replaceable_group = nil
cannon.next_upgrade = nil
cannon.crafting_categories = { C.CATEGORY }
cannon.crafting_speed = 1
cannon.source_inventory_size = 1 -- maximum pour un furnace
cannon.result_inventory_size = 1
cannon.energy_usage = "200MW"
cannon.collision_box = { { -2.2, -2.2 }, { 2.2, 2.2 } }
cannon.selection_box = { { -2.5, -2.5 }, { 2.5, 2.5 } }
cannon.module_slots = 0
cannon.allowed_effects = {}    
cannon.subgroup="space-platform"
cannon.order= "h[orbital-artillery]"                                         -- pas de productivité
cannon.surface_conditions = { { property = "gravity", min = 0, max = 0 } } -- orbite uniquement
if cannon.energy_source then cannon.energy_source.emissions_per_minute = {} end
cannon.graphics_set = {
  animation=orbital_graphics.animation,
  idle_animation=orbital_graphics.idle_animation,
  working_visualisations=orbital_graphics.working_visualisations
}
cannon.match_animation_speed_to_activity = true



local cannon_item = table.deepcopy(data.raw["item"]["electric-furnace"])
cannon_item.name = C.CANNON
cannon_item.place_result = C.CANNON
cannon_item.icon="__zzz-GalacticProtocol__/graphics/entity/orbital-canon/orbital-cannon-icon.png"
cannon_item.subgroup="space-platform"
cannon_item.order= "h[orbital-artillery]" 
local cannon_recipe = {
  type = "recipe",
  name = C.CANNON,
  enabled = lihop_debug, -- TODO : lier à une technologie
  ingredients = {        -- PLACEHOLDER
    { type = "item", name = "electric-furnace", amount = 1 },
    { type = "item", name = "artillery-turret", amount = 1 },
  },
  results = { { type = "item", name = C.CANNON, amount = 1 } },
}

data:extend({ cannon, cannon_item, cannon_recipe })

---------------------------------------------------------------------------
-- Outil de ciblage manuel (clic = ennemis, Shift+clic = zone)
---------------------------------------------------------------------------
data:extend({
  {
    type = "selection-tool",
    name = C.TOOL,
    icon = "__zzz-GalacticProtocol__/graphics/icons/orbital-targeting-remote.png",
    icon_size = 64,
    flags = { "only-in-cursor", "spawnable", "not-stackable" },
    subgroup = "spawnables",
    order = "b[turret]-d[artillery-turret]-c[remote]",
    stack_size = 1,
    select = {
      border_color = { r = 1, g = 0.2, b = 0.2 },
      cursor_box_type = "entity",
      mode = { "enemy", "any-entity" },
    },
    alt_select = {
      border_color = { r = 1, g = 0.7, b = 0.1 },
      cursor_box_type = "entity",
      mode = { "any-entity" },
    },
  },
  {
    type = "custom-input",
    name = C.INPUT,
    key_sequence = "ALT + T",
    action = "spawn-item",
    item_to_spawn = C.TOOL,
  },
  {
    type = "shortcut",
    name = C.TOOL,
    action = "spawn-item",
    item_to_spawn = C.TOOL,
    associated_control_input = C.INPUT,
    icon = "__zzz-GalacticProtocol__/graphics/icons/orbital-targeting-remote-x56.png",
    icon_size = 56,
    small_icon =  "__zzz-GalacticProtocol__/graphics/icons/orbital-targeting-remote-x24.png",
    small_icon_size = 24,
  },
})

local array={}
for _,dt in pairs(orbital_graphics_fire.working_visualisations) do
  table.insert(array,dt.animation)
end
data:extend({
  {
    type="animation",
    name="gp-orbital-fire",
    layers=array
  }
})