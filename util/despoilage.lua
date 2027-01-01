local item_sounds = require("__base__.prototypes.item_sounds")
local despoilage = {}

---create recipes and item for despoilage and back
---@param item string name of an item
---@param technology string name of technology
function despoilage.create_recipe(item, technology)
  local f_tint = { 189 / 255, 251 / 255, 252 / 255, 0.7 }
  --create recipe of freezing
  local item_name = data.raw.item[item].localised_name or { "item-name." .. item } or item

  local item_data = data.raw.item[item]
  local icons = {}
  if item_data.icons then
    icons = table.deepcopy(item_data.icons)
  else
    icons = {
      {
        icon = item_data.icon,
      }
    }
  end
  table.insert(icons, {
    icon = "__base__/graphics/icons/signal/signal-thermometer-blue.png",
    scale = 0.4,
    shift = { 12, -12 }
  })


  local freezing = {
    name = item .. "-freezing",
    type = "recipe",
    enabled = lihop_debug,
    localised_name = { "recipe-name.freezing", item_name },
    localised_description = { "recipe-description.freezing" },
    categories = { "cryogenics" },
    icons = icons,
    --hidden_in_factoriopedia=true,
    subgroup = "gp-freezing",
    energy_required = 10,
    surface_conditions =
    {
      {
        property = "gravity",
        min = 0,
        max = 0
      }
    },
    ingredients =
    {
      { type = "item",  name = item,               amount = 1 },
      { type = "fluid", name = "gp-helium-liquid", amount = 50 },
    },
    results = {
      { type = "item", name = item .. "-freezing", amount = 1 }
    }
  }

  table.remove(icons)
  for _, layer in pairs(icons) do
    layer.tint = f_tint
  end
  
  --create item
  local freez_item = {
    type = "item",
    name = item .. "-freezing",
    localised_name = { "item-name.freezing", item_name },
    icons = icons,
    subgroup = "gp-freezing",
    inventory_move_sound = item_sounds.mechanical_inventory_move,
    pick_sound = item_sounds.mechanical_inventory_pickup,
    drop_sound = item_sounds.mechanical_inventory_move,
    stack_size = data.raw["item"][item].stack_size,
    weight = data.raw["item"][item].weight,
  }

  table.insert(icons, {
    icon = "__base__/graphics/icons/signal/signal-thermometer-red.png",
    scale = 0.4,
    shift = { 12, -12 }
  })

  --create recipe of de-freezing
  local defreezing = {
    name = item .. "-defreezing",
    type = "recipe",
    enabled = lihop_debug,
    localised_name = { "recipe-name.defreezing", item_name },
    categories = { "smelting" },
    icons = icons,
    --hidden_in_factoriopedia=true,
    subgroup = "gp-freezing",
    energy_required = 10,
    surface_conditions =
    {
      {
        property = "gravity",
        min = 0,
        max = 0
      }
    },
    ingredients =
    {
      { type = "item", name = item .. "-freezing", amount = 1 },
    },
    results = {
      { type = "item", name = item, amount = 1 }
    }
  }

  --add recipes to technologies
  table.insert(data.raw["technology"][technology].effects, {
    type = "unlock-recipe",
    recipe = item .. "-freezing"
  })
  table.insert(data.raw["technology"][technology].effects, {
    type = "unlock-recipe",
    recipe = item .. "-defreezing"
  })
  data:extend({ freez_item, freezing, defreezing })
  return { item = freez_item, freez = freezing, defreez = defreezing }
end

return despoilage
