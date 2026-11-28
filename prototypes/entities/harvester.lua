require("__base__.prototypes.entity.pipecovers")
--This is a placeholder file, a rescaled version of the old miner graphic.
local hit_effects = require("__base__.prototypes.entity.hit-effects")
local sounds = require("__base__.prototypes.entity.sounds")
local util_math=require("util.math")


local animation_speed = 0.2
local idle_frames = 1
local engagement_frames = 24
local working_frames = 24
local desengagement_frames = 24
local scale = 0.5

local function engagement_animation()
  return {
    {
      filename = "__zzz-GalacticProtocol__/graphics/entity/harvester/harvester-engagement.png",
      priority = "high",
      width = 512,
      height = 384,
      frame_count = 24,
      line_length = 4,
      animation_speed = animation_speed,
      scale = scale,
    },
    {
      filename = "__zzz-GalacticProtocol__/graphics/entity/harvester/harvester-engagement-shadow.png",
      priority = "high",
      width = 512,
      height = 384,
      frame_count = 24,
      line_length = 4,
      draw_as_shadow = true,
      animation_speed = animation_speed,
      scale = scale,
    },
  }
end

local function desengagement_animation()
  return {
    {
      filename = "__zzz-GalacticProtocol__/graphics/entity/harvester/harvester-engagement.png",
      priority = "high",
      width = 512,
      height = 384,
      frame_count = 24,
      line_length = 4,
      animation_speed = animation_speed,
      run_mode = "backward",
      scale = scale,
      --shift = util.by_pixel(0, -15),
    },
    {
      filename = "__zzz-GalacticProtocol__/graphics/entity/harvester/harvester-engagement-shadow.png",
      priority = "high",
      width = 512,
      height = 384,
      frame_count = 24,
      line_length = 4,
      draw_as_shadow = true,
      animation_speed = animation_speed,
      run_mode = "backward",
      scale = scale,
      --shift = util.by_pixel(0, -15),
    },
  }
end

local function working_animation()
  return {
    {
      filename = "__zzz-GalacticProtocol__/graphics/entity/harvester/harvester-working.png",
      priority = "high",
      width = 512,
      height = 384,
      frame_count = 24,
      line_length = 4,
      animation_speed = animation_speed,
      run_mode = "backward",
      scale = scale,
      --shift = util.by_pixel(0, -15),
    },
    {
      filename = "__zzz-GalacticProtocol__/graphics/entity/harvester/harvester-working-shadow.png",
      priority = "high",
      width = 512,
      height = 384,
      frame_count = 24,
      line_length = 4,
      draw_as_shadow = true,
      animation_speed = animation_speed,
      run_mode = "backward",
      scale = scale,
      --shift = util.by_pixel(0, -15),
    },
  }
end

local function idle_animation()
  return {
    {
      filename = "__zzz-GalacticProtocol__/graphics/entity/harvester/harvester.png",
      priority = "high",
      width = 512,
      height = 384,
      frame_count = 1,
      line_length = 1,
      animation_speed = animation_speed,
      run_mode = "backward",
      scale = scale,
      --shift = util.by_pixel(0, -15),
    },
    {
      filename = "__zzz-GalacticProtocol__/graphics/entity/harvester/harvester-shadow.png",
      priority = "high",
      width = 512,
      height = 384,
      frame_count = 1,
      line_length = 1,
      draw_as_shadow = true,
      animation_speed = animation_speed,
      run_mode = "backward",
      scale = scale,
      --shift = util.by_pixel(0, -15),
    },
  }
end


local function states()
  return {
    {
      name = "idle",
      duration = idle_frames,
      next_active = "engagement",
      next_inactive = "idle",
    },
    {
      name = "engagement",
      duration = engagement_frames,
      next_active = "working",
      next_inactive = "desengagement",
    },
    {
      name = "working",
      duration = working_frames,
      next_active = "working",
      next_inactive = "desengagement",
    },
    {
      name = "desengagement",
      duration = desengagement_frames,
      next_active = "engagement",
      next_inactive = "idle",
    }
  }
end

local function pipe_connection(pipe_direction)
  return
  {
    filename = "__zzz-GalacticProtocol__/graphics/entity/harvester/harvester-pipe-" .. pipe_direction .. ".png",
    priority = "high",
    width = 512,
    height = 384,
    frame_count = 1,
    line_length = 1,
    scale = 0.5
  }
end

local function working_visualisations()
  return {
    {
      always_draw = true,
      draw_in_states = { "idle" },
      animation = { layers = idle_animation(), animation_speed = animation_speed }
    },
    {
      always_draw = true,
      draw_in_states = { "engagement" },
      animation = { layers = engagement_animation(), animation_speed = animation_speed },
      name = "engagement"
    },
    {
      always_draw = true,
      draw_in_states = { "desengagement" },
      animation = { layers = desengagement_animation(), animation_speed = animation_speed },
      name = "desengagement"
    },
    {
      always_draw = true,
      draw_in_states = { "working" },
      animation = { layers = working_animation(), animation_speed = animation_speed },
      name = "working"
    },
    {
      always_draw = true,
      draw_in_states = { "idle", "engagement", "working", "desengagement" },
      north_secondary_draw_order = -2,
      north_animation = pipe_connection("north"),
      east_animation = pipe_connection("east"),
      south_animation = pipe_connection("south"),
      west_animation = pipe_connection("west"),
      name = "pipe"
    },
  }
end

data:extend({

  {
    type = "recipe",
    name = "gp-harvester",
    enabled = lihop_debug,
    energy_required = 2,
    ingredients =
    {
      { type = "item", name = "oil-refinery", amount = 5 },
      --{ type = "item", name = "gp-titan-plate", amount = 50 },
      --{ type = "item", name = "gp-titan-rod", amount = 50 },
      --{ type = "item", name = "gp-electronic-circuit", amount = 100}

    },
    results = { { type = "item", name = "gp-harvester", amount = 1 } }
  },
  {
    type = "item",
    name = "gp-harvester",
    icon = "__zzz-GalacticProtocol__/graphics/entity/harvester/harvester-icon.png",
    icon_size = 64,
    subgroup = "extraction-machine",
    order = "a[items]-c[infinity-miner]",
    place_result = "gp-harvester",
    stack_size = 20,
    weight = 50 * kg
  },
  {
    type = "assembling-machine",
    name = "gp-harvester",
    icon = "__zzz-GalacticProtocol__/graphics/entity/harvester/harvester-icon.png",
    flags = { "placeable-neutral", "player-creation" },
    minable = { mining_time = 0.2, result = "gp-harvester" },
    max_health = 350,
    corpse = "big-remnants",
    dying_explosion = "big-explosion",
    --circuit_wire_max_distance = assembling_machine_circuit_wire_max_distance,
    --circuit_connector = circuit_connector_definitions["cryogenic-plant"],
    collision_box = { { -2.4, -2.4 }, { 2.4, 2.4 } },
    heating_energy = "100kW",
    selection_box = { { -2.5, -2.5 }, { 2.5, 2.5 } },
    damaged_trigger_effect = hit_effects.entity(),
    drawing_box_vertical_extension = 0.4,
    module_slots = 2,
    -- icons_positioning =
    -- {
    --   { inventory_index = defines.inventory.furnace_modules, shift = { 0, 0.95 }, max_icons_per_row = 4 }
    -- },
    surface_conditions =
    {
      {
        property = "pressure",
        min = 0,
        max = 0
      }
    },
    icon_draw_specification = { scale = 0.5, shift = { -1.6, 1 } },
    allowed_effects = { "consumption", "speed", "productivity", "pollution", "quality" },
    crafting_categories = { "gp-harvesting" },
    crafting_speed = 2,
    energy_source =
    {
      type = "electric",
      usage_priority = "secondary-input",
      emissions_per_minute = { pollution = 6 }
    },
    energy_usage = "1500kW",

    open_sound = sounds.metal_large_open,
    close_sound = sounds.metal_large_close,
    working_sound =
    {
      sound =
      {
        filename = "__space-age__/sound/entity/cryogenic-plant/cryogenic-plant.ogg", volume = 0.8
      },
      --idle_sound = { filename = "__base__/sound/idle1.ogg", volume = 0.3 },
      fade_in_ticks = 4,
      fade_out_ticks = 30,
      sound_accents =
      {
        { sound = { variations = sound_variations("__space-age__/sound/entity/cryogenic-plant/cp-smoke-mask-puff", 2, 0.35) }, frame = 11,  audible_distance_modifier = 0.8 },
        { sound = { variations = sound_variations("__space-age__/sound/entity/cryogenic-plant/cp-smoke-mask-puff", 2, 0.3) },  frame = 130, audible_distance_modifier = 0.8 },
        { sound = { filename = "__space-age__/sound/entity/cryogenic-plant/cp-anim3-bubbles-rise.ogg", volume = 0.9 },         frame = 14,  audible_distance_modifier = 0.3 },
        { sound = { filename = "__space-age__/sound/entity/cryogenic-plant/cp-anim3-bubbles-fall.ogg", volume = 0.7 },         frame = 62,  audible_distance_modifier = 0.3 },
        { sound = { filename = "__space-age__/sound/entity/cryogenic-plant/cp-anim3-bubbles-rise.ogg", volume = 0.9 },         frame = 110, audible_distance_modifier = 0.3 },
        { sound = { filename = "__space-age__/sound/entity/cryogenic-plant/cp-anim3-bubbles-fall.ogg", volume = 0.7 },         frame = 158, audible_distance_modifier = 0.3 },
        { sound = { filename = "__space-age__/sound/entity/cryogenic-plant/cp-anim5-gears.ogg", volume = 0.25 },               frame = 51,  audible_distance_modifier = 0.4 },
        { sound = { filename = "__space-age__/sound/entity/cryogenic-plant/cp-anim5-gears.ogg", volume = 0.2 },                frame = 151, audible_distance_modifier = 0.4 },
        { sound = { variations = sound_variations("__space-age__/sound/entity/cryogenic-plant/cp-anim6-open", 2, 0.6) },       frame = 3,   audible_distance_modifier = 0.4 },
        { sound = { filename = "__space-age__/sound/entity/cryogenic-plant/cp-anim6-close.ogg", volume = 0.7 },                frame = 33,  audible_distance_modifier = 0.4 },
        { sound = { filename = "__space-age__/sound/entity/cryogenic-plant/cp-anim6-slide-down.ogg", volume = 0.55 },          frame = 42,  audible_distance_modifier = 0.4 },
        { sound = { filename = "__space-age__/sound/entity/cryogenic-plant/cp-anim6-slide-up.ogg", volume = 0.6 },             frame = 126, audible_distance_modifier = 0.4 },
        { sound = { filename = "__space-age__/sound/entity/cryogenic-plant/cp-anim6-slide-stop.ogg", volume = 0.4 },           frame = 146, audible_distance_modifier = 0.4 },
      },
      max_sounds_per_type = 2
    },
    fluid_boxes =
    {
      {
        production_type = "output",
        pipe_covers = pipecoverspictures(),
        --always_draw_covers = true,
        volume = 100,
        pipe_connections = { { flow_direction = "output", direction = defines.direction.north, position = { -2, -2 } } }
      },
      {
        production_type = "output",
        --pipe_picture=pipe_picture,
        --render_layer="object-under",
        always_draw_covers = true, -- fighting against FluidBoxPrototype::always_draw_covers crazy default
        pipe_covers = pipecoverspictures(),
        volume = 100,
        pipe_connections = { { flow_direction = "output", direction = defines.direction.north, position = { 0, -2 } } }
      },
      {
        production_type = "output",
        pipe_covers = pipecoverspictures(),
        --pipe_picture=pipe_picture,
        always_draw_covers = true,
        volume = 100,
        --filter = "fusion-plasma",
        pipe_connections = { { flow_direction = "output", direction = defines.direction.north, position = { 2, -2 } } }
      }
    },
    fluid_boxes_off_when_no_fluid_recipe = false,
    graphics_set = {
      animation_progress = 0.25,
      working_visualisations = working_visualisations(),
      states = states(),
      -- idle_animation=pipe_picture,
      -- always_draw_idle_animation=true,
    },
  },
})



for name, value in pairs(gp_gazeous_productivity) do
  local icons = {
  {icon = "__zzz-GalacticProtocol__/graphics/icons/gazeous-field.png",scale=1},
  }
  if value<1 then
    table.insert(icons,{
      icon = "__zzz-GalacticProtocol__/graphics/icons/moins.png",
      scale = 0.5,
      shift = {15, -15},
      tint=util_math.map_color(value,0.25,1,{1,0,0},{1,1,1})
    })
  end
  if value>1 then
    table.insert(icons,{
      icon = "__zzz-GalacticProtocol__/graphics/icons/plus.png",
      scale = 0.5,
      shift = {20, -20},
      tint=util_math.map_color(value,1,3,{1,1,1},{0,1,0})
    })
  end
  local hide_facto=true
  if name=="normal" then hide_facto =false end

  data:extend({
    {
      type = "recipe",
      name = "gp-harvesting-" .. name,
      enabled = lihop_debug,
      localised_name={"", {"recipe-name.gp-harvesting"},{"recipe-name."..name}},
      energy_required = 4,
      subgroup="gp-item",
      order="b",
      hidden_in_factoriopedia=hide_facto,
      surface_conditions = { { property = "gravity", min = 0, max = 0 } },
      categories = { "gp-harvesting" },
      icons = icons,
      results = { 
        { type = "fluid", name = "gp-gazeous-field", amount = 100 * value },
       
      }
    },
  })

  table.insert(data.raw["technology"]["gp-gazeous-harvesting-2"].effects, {
    type = "unlock-recipe",
    recipe = "gp-harvesting-" .. name
  })
end
