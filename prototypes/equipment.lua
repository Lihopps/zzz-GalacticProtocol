data:extend({
    {
    type = "generator-equipment",
    name = "gp-respirator-equipment",
    take_result="gp-respirator-equipment",
    sprite =
    {
      filename = "__zzz-GalacticProtocol__/graphics/equipment/gp-respirator-equipment.png",
      width = 256,
      height = 256,
      priority = "medium",
      scale = 0.5
    },
    shape =
    {
      width = 4,
      height = 4,
      type = "full"
    },
    energy_source =
    {
      type = "electric",
      usage_priority = "primary-output",
      output_flow_limit="0J",
      drain="0.5W"
    },
    burner={
        type="burner",
        fuel_inventory_size=1,
        auto_refuel=true,
        burner_usage="gp-atmos",
        burnt_inventory_size=1,
        fuel_categories={"gp-atmos"},
        initial_fuel_percent=0.1
    },
    power = "0.01W",
    categories = {"gp-respirator"}
  },
  {
    type = "battery-equipment",
    name = "gp-radiation-shield",
    take_result="gp-radiation-shield",
    sprite =
    {
      filename = "__zzz-GalacticProtocol__/graphics/equipment/gp-radiation-shield.png",
      width = 128,
      height = 64,
      priority = "medium",
      scale = 0.5
    },
    shape =
    {
      width = 3,
      height = 1,
      type = "full"
    },
    energy_source =
    {
      type = "electric",
      buffer_capacity = "35MJ",
      input_flow_limit = "3500kW",
      usage_priority = "secondary-input",
      drain="180kW"
    },
    categories = {"armor"}
  },
  {
    type = "burner-usage",
    name = "gp-atmos",
    empty_slot_sprite =
    {
      filename = "__zzz-GalacticProtocol__/graphics/icons/gp-atmos.png",
      priority = "extra-high-no-scale",
      size = 64,
      mipmap_count = 2,
      flags = {"gui-icon"},
    },
    empty_slot_caption = {"item-description.respirator"},
    empty_slot_description = {"item-description.respirator-description"},

    icon =
    {
      filename = "__zzz-GalacticProtocol__/graphics/icons/o2-alert.png",
      priority = "extra-high-no-scale",
      width = 64,
      height = 64,
      flags = {"icon"}
    },
    no_fuel_status = {"entity-status.no-respirator"},

    accepted_fuel_key = "description.accepted-respirator",
    burned_in_key = "respired-by", -- factoriopedia
  },
})