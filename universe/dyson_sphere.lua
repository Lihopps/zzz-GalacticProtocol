local dyson = table.deepcopy(data.raw["assembling-machine"]["assembling-machine-1"])
dyson.name = "gp-dyson-factory"
dyson.crafting_categories = { "gp-dyson-factory-crafting" }
dyson.hidden = true
dyson.next_upgrade = nil
dyson.collision_box = { { -3.9, -3.9 }, { 3.9, 3.9 } }
dyson.selection_box = { { -4, -4 }, { 4, 4 } }
dyson.icon = "__zzz-GalacticProtocol__/graphics/icons/gp-star-factory.png"
dyson.icon_size = 64
dyson.hidden_in_factoriopedia = true
dyson.minable = nil --{ mining_time = 1, result = "gp-dyson-factory" }
dyson.crafting_speed = 1
dyson.resistances = nil
dyson.energy_source = {
  type = "heat",
  max_temperature = 1000000010,
  max_transfer = "1000000000J",
  specific_heat = "100000000J",
  min_working_temperature = 1000000000

}
dyson.heating_energy = "0W"
dyson.graphics_set = {
  states = {
    {
      name = "idle",
      duration = 1,
      next_active = "starting",
      next_inactive = "idle",
    },
    {
      duration = 24,
      name = "starting",
      next_active = "running-1",
      next_inactive = "idle"
    },
    {
      duration = 24,
      name = "running-1",
      next_active = "running-2",
      next_inactive = "idle"
    },
    {
      duration = 24,
      name = "running-2",
      next_active = "running-3",
      next_inactive = "idle"
    },
    {
      duration = 24,
      name = "running-3",
      next_active = "running-4",
      next_inactive = "idle"
    },
    {
      duration = 24,
      name = "running-4",
      next_active = "running-5",
      next_inactive = "idle"
    },
    {
      duration = 24,
      name = "running-5",
      next_active = "running-6",
      next_inactive = "idle"
    },
    {
      duration = 24,
      name = "running-6",
      next_active = "running-7",
      next_inactive = "idle"
    },
    {
      duration = 24,
      name = "running-7",
      next_active = "running-8",
      next_inactive = "idle"
    },
    {
      duration = 24,
      name = "running-8",
      next_active = "running-9",
      next_inactive = "idle"
    },
    {
      duration = 24,
      name = "running-9",
      next_active = "running-10",
      next_inactive = "idle"
    },
    {
      duration = 24,
      name = "running-10",
      next_active = "sending",
      next_inactive = "idle"
    },
    {
      duration = 30,
      name = "sending",
      next_active = "starting",
      next_inactive = "idle"
    }
  },
  animation = {
    filename = "__zzz-GalacticProtocol__/graphics/entity/dyson-sphere/space_collector_off.png",
    frame_count = 1,
    width = 640,
    height = 884,
    scale = 0.6, -- compense la réduction
    animation_speed = 1 / 24,
    shift = { 0, -4 },
  },
  working_visualisations = {
    {
      animation={
        filename = "__zzz-GalacticProtocol__/graphics/entity/dyson-sphere/space_collector_off.png",
        frame_count = 1,
        width = 640,
        height = 884,
        shift = { 0, 0 },
        scale=1
      },
      name = "idle",
      draw_in_states = { "idle" }
    },
    {
      animation = {
        filename = "__zzz-GalacticProtocol__/graphics/entity/dyson-sphere/1_mise_en_service_spritesheet.png",
        width = 640,
        height = 884,
        frame_count = 24,
        line_length = 6,
        scale = 0.6, -- compense la réduction
        animation_speed = 1 / 24,
        shift = { 0, -4 }
      },
      name = "starting",
      draw_in_states = { "starting" }
    },
    {
      animation = {
        filename = "__zzz-GalacticProtocol__/graphics/entity/dyson-sphere/2_chargement_spritesheet.png",
        width = 640,
        height = 884,
        frame_count = 24,
        line_length = 6,
        scale = 0.6, -- compense la réduction
        animation_speed = 1 / 24,
        shift = { 0, -4 }
      },
      name = "running",
      draw_in_states = { "running-1", "running-2", "running-3", "running-4", "running-5", "running-6", "running-7", "running-8","running-9","running-10" }
    },
    {
      animation = {
        filename = "__zzz-GalacticProtocol__/graphics/entity/dyson-sphere/3_rayon_spritesheet.png",
        width = 593,
        height = 819,
        frame_count = 30,
        line_length = 6,
        scale = 0.65, -- compense la réduction
        animation_speed = 1 / 30,
        shift = { 0, -4 }
      },
      name = "sending",
      draw_in_states = { "sending" }
    }
  }
}
data:extend({ dyson, {
  type = "recipe-category",
  name = "gp-dyson-factory-crafting"
}, {
  name = "gp-coord-1",
  type = "recipe",
  enabled = true,
  raise_on_crafted = true,
  hidden_in_factoriopedia=true,
  categories = { "gp-dyson-factory-crafting" },
  energy_required = 10,
  ingredients =
  {

  },
  results = {
    { type = "item", name = "gp-coord-1", amount = 1 },
  }
},
  {
    type = "item",
    name = "gp-coord-1",
    hidden = true,
    hidden_in_factoriopedia = true,
    icon = "__zzz-GalacticProtocol__/graphics/icons/starmap.png",
    spoil_ticks = 10,
    stack_size = 1
  },
  {
    type = "space-location",
    name = "gp-dyson-sphere-relay",
    icon = "__zzz-GalacticProtocol__/graphics/starmap/star/relay_icon.png",
    starmap_icon = "__zzz-GalacticProtocol__/graphics/starmap/star/relay.png",
    starmap_icon_size = 512,
    --order = "f[solar-system-edge]",
    --subgroup = "planets",
    gravity_pull = 0,
    draw_orbit = false,
    distance = 50,
    orientation = 0.5,
    magnitude = 1.0,
    label_orientation = 0.15,
  },
  {
    type = "space-location",
    name = "gp-final-destination",
    icon = "__space-age__/graphics/icons/solar-system-edge.png",
    starmap_icon = "__space-age__/graphics/icons/starmap-solar-system-edge.png",
    starmap_icon_size = 512,
    --order = "f[solar-system-edge]",
    --subgroup = "planets",
    --hidden=true,
    hidden_in_factoriopedia = true,
    gravity_pull = 0,
    distance = 1000,
    draw_orbit = false,
    orientation = 0,
    magnitude = 1.0,
    label_orientation = 0.15,
  },
  {
    type = "space-connection",
    name = "gp-dyson-to-relay",
    hidden = true,
    hidden_in_factoriopedia = true,
    shape = "line",
    from = "",
    to = "gp-dyson-sphere-relay",
    length = 100,
    gp_not_ast = true
  },
  {
    type = "space-connection",
    name = "gp-relay-final-destination",
    hidden = not lihop_debug,
    hidden_in_factoriopedia = not lihop_debug,
    shape = "line",
    from = "gp-dyson-sphere-relay",
    to = "gp-final-destination",
    length = 100,
    gp_not_ast = true
  },
})
vp_disable_planet_rotation("gp-dyson-sphere-relay")
gp_freezing_blacklist["gp-coord-1"]=true