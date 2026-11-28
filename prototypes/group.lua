data:extend({
  {
    type = "item-group",
    name = "planets",
    order = "da",
    icon = "__zzz-GalacticProtocol__/graphics/icons/galaxy.png",
    icon_size = 128,
  },
  {
    type = "item-group",
    name = "freezing",
    order = "la",
    icon = "__zzz-GalacticProtocol__/graphics/icons/freezing.png",
    icon_size = 128,
  },
  {
        type = "item-subgroup",
        name = "gp-freezing",
        group = "freezing",
        order = "a",
    },
    {
        type = "item-subgroup",
        name = "gp-item",
        group = "intermediate-products",
        order = "xa"
    },
  {
    type = "recipe-category",
    name = "gp-harvesting"
  },

 {
    type = "recipe-category",
    name = "star-factory-crafting"
  },
    {
    type = "equipment-category",
    name = "gp-respirator"
  },
  {
  type = "damage-type",
  name = "gp-hazard",
},
  {
    type = "fuel-category",
    name = "gp-atmos",
    fuel_value_type = {"description.food-energy-value"},
  },
 {
    type = "custom-input",
    name = "toggle-PLANET",
    key_sequence = "f",
    include_selected_prototype=true,
    consuming = "game-only",
    action = "lua"
  },
  {
    type = "custom-input",
    name = "toggle-platform-hub",
    key_sequence = "enter",
    linked_game_control="toggle-driving",
    consuming = "none",
    action = "lua"
  },
})
