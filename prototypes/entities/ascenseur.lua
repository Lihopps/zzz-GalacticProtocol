local sounds  = require("__base__/prototypes/entity/sounds")

local parts   = 1
local payload = 1000 * kg
local speed   = 50


local function mul(t, k, m) if t[k] then t[k] = t[k] * m end end
local function div_min1(t, k, m) if t[k] then t[k] = math.max(1, math.floor(t[k] / m)) end end

---------------------------------------------------------------- nacelle (partie qui vole)
local pod = table.deepcopy(data.raw["rocket-silo-rocket"]["rocket-silo-rocket"])
pod.name = "gp-orbital-elevator-pod"
pod.rocket_sprite = {
  filename = "__base__/graphics/entity/cargo-pod/pod-static-detached.png",
  width = 78,
  height = 172,
  scale = 0.4,
  shift = { 0, -2 }
}
pod.flying_sound = nil
pod.shadow_slave_entity = nil
pod.rocket_flame_animation = nil
pod.rocket_flame_left_animation = nil
pod.rocket_flame_right_animation = nil
pod.rocket_fog_mask = nil
pod.rocket_glare_overlay_sprite = nil
pod.rocket_initial_offset = nil
pod.rocket_shadow_sprite = nil
pod.rocket_smoke_bottom1_animation = nil
pod.rocket_smoke_bottom2_animation = nil
pod.rocket_smoke_top1_animation = nil
pod.rocket_smoke_top2_animation = nil
pod.rocket_smoke_top3_animation = nil
mul(pod, "engine_starting_speed", speed)
mul(pod, "flying_speed", speed)
mul(pod, "flying_acceleration", speed*4)
mul(pod, "rising_speed", speed)

local elevator_sprite = {
  filename = "__zzz-GalacticProtocol__/graphics/entity/space-elevator/elevator_0002.png",
  width = 1920,
  height = 1966,
  scale = 0.25,
  shift = { 0, -2.5 }
}
local elevator_sprite_top = {
  type = "sprite",
  name = "gp-elevator-sprite",
  filename = "__zzz-GalacticProtocol__/graphics/entity/space-elevator/elevator_0002_top.png",
  width = 620,
  height = 474,
  scale = 0.25,
  shift = { 0, 0 }
}
local empty_anim = {
  filename = "__core__/graphics/empty.png", width = 1, height = 1
}
---------------------------------------------------------------- silo (l'ascenseur)
local silo = table.deepcopy(data.raw["rocket-silo"]["rocket-silo"])
silo.name = "gp-orbital-elevator"
silo.minable = { mining_time = 1, result = "gp-orbital-elevator" }
silo.placeable_by = { item = "gp-orbital-elevator", count = 1 }
silo.fast_replaceable_group = nil
silo.crafting_categories = { "gp-orbital-elevator-building" }
silo.fixed_recipe = "gp-orbital-elevator-part"
silo.rocket_entity = "gp-orbital-elevator-pod"
silo.collision_box = { { -6.20, -4.20 }, { 6.20, 4.20 } }
silo.selection_box = { { -6.5, -4.5 }, { 6.5, 4.5 } }
silo.rocket_parts_required = parts
silo.launch_to_space_platforms = true
silo.lift_weight = payload  
--mul(silo, "launch_wait_time", 0)
--mul(silo, "rocket_rising_delay", 0)
--div_min1(silo, "door_opening_speed", speed)
silo.rocket_rising_delay=1
silo.launch_wait_time=1
silo.door_opening_speed=100
silo.arm_01_back_animation = nil
silo.arm_02_right_animation = nil
silo.arm_03_front_animation = nil
silo.raise_rocket_sound = nil
silo.quick_alarm_sound = nil
silo.doors_sound = nil
silo.clamps_on_sound = nil
silo.clamps_off_sound = nil
silo.alarm_sound = nil
silo.can_launch_without_landing_pads = false
silo.surface_conditions =
{
  {
    property = "gravity",
    min = 5,
  }
}
silo.energy_source = --hight consumption
    {
      type = "electric",
      usage_priority = "primary-input",
      drain="500MW"
    }
silo.energy_usage = "100MW" --energy usage used when crafting the rocket
silo.lamp_energy_usage = "0kW" --lamp at night
silo.active_energy_usage = "1GW" --launch phase
silo.base_day_sprite = elevator_sprite
silo.base_front_sprite = elevator_sprite
silo.shadow_sprite = {
  filename = "__zzz-GalacticProtocol__/graphics/entity/space-elevator/elevator_shadow.png",
  width = 2673,
  height = 960,
  scale = 0.25,
  shift = { 2.94, -1 },
  draw_as_shadow = true,
}
silo.hole_sprite = nil
silo.hole_frozen = nil
silo.hole_light_sprite = nil
silo.rocket_shadow_overlay_sprite = nil
silo.rocket_glow_overlay_sprite = nil
silo.door_back_sprite = nil
silo.door_front_sprite = nil
silo.robot_door = nil
silo.satellite_animation =
{
  layers = {
    {
      filename = "__base__/graphics/entity/rocket-silo/steam-2.png",
      frame_count = 64,
      line_length = 8,
      width = 118,
      height = 164,
      animation_speed = 0.3,
      shift = { 4.5, -2.5 },
      tint = { 1, 1, 1 },
      scale = 0.7,
      allow_forced_downscale = true
    },
    {
      filename = "__base__/graphics/entity/rocket-silo/steam-2.png",
      frame_count = 64,
      line_length = 8,
      width = 118,
      height = 164,
      animation_speed = 0.3,
      shift = { -4.5, -2.5 },
      tint = { 1, 1, 1 },
      scale = 0.7,
      allow_forced_downscale = true
    }
  }
}
silo.red_lights_front_sprites = nil
silo.red_lights_back_sprites = nil
silo.graphics_set =
{
  working_visualisations =
  {
    { animation = empty_anim, name = "crafting" },

  }
}
silo.subgroup="space-interactors"
silo.order="a[rocket-silo]-b[orbital-elevator]"



data:extend({ pod, silo, elevator_sprite_top })

data:extend({
  { type = "recipe-category", name = "gp-orbital-elevator-building" },

  {
    type = "item",
    name = "gp-orbital-elevator-part",
    icon = "__zzz-GalacticProtocol__/graphics/icons/gp-orbital-elevator-part.png",
    icon_size = 64,
    subgroup = "space-interactors",
    order = "b[rocket-part]-a[orbital-elevator-part]",
    stack_size = 5
  },
  {
    type = "item",
    name = "gp-orbital-elevator",
    icon = "__zzz-GalacticProtocol__/graphics/icons/orbital-elevator.png",
    icon_size = 64,
    subgroup="space-interactors",
    order="a[rocket-silo]-b[orbital-elevator]",
    place_result = "gp-orbital-elevator",
    stack_size = 1,
    weight = 10000 * kg
  },
  {
    type = "recipe",
    name = "gp-orbital-elevator",
    categories = { "crafting" },
    enabled = lihop_debug,
    subgroup="space-interactors",
    order="a[rocket-silo]-b[orbital-elevator]",
    energy_required = 30,
    ingredients = {
      { type = "item", name = "steel-plate",        amount = 2 },
      { type = "item", name = "electronic-circuit", amount = 2 },
    },
    results = { { type = "item", name = "gp-orbital-elevator", amount = 1 } }
  },
  {
    type = "recipe",
    name = "gp-orbital-elevator-part",
    categories = { "gp-orbital-elevator-building" },
    enabled = lihop_debug,
    subgroup = "space-interactors",
    order = "b[rocket-part]-a[orbital-elevator-part]",
    hide_from_player_crafting = true,
    energy_required = 1 / speed, -- speed = settings.startup["oe-speed-multiplier"].value
    ingredients = {
      { type = "item", name = "steel-plate",        amount = 2 },
      { type = "item", name = "electronic-circuit", amount = 2 },
    },
    results = { { type = "item", name = "gp-orbital-elevator-part", amount = 1 } }
  },
})
