local function plasma_sprite(x, y)
  local function make(file, extra)
    local s = {
      filename = "__zzz-GalacticProtocol__/graphics/entity/plasma-pipe/" .. file,
      priority = "extra-high",
      width = 128,
      height = 128,
      x = x,
      y = y,
      scale = 0.5,
    }
    for k, v in pairs(extra or {}) do s[k] = v end
    return s
  end
  return {
    layers = {
      make("plasma-pipe.png"),
      make("plasma-pipe-glow.png", { draw_as_glow = true }),
      make("plasma-pipe-shadow.png", { draw_as_shadow = true })
    }
  }
end

--- @param i integer
local function make_visualization(i)
  return
  {
    filename = "__base__/graphics/entity/pipe/visualization.png",
    priority = "extra-high",
    x = i * 64,
    size = 64,
    scale = 0.5,
    flags = {"icon"},
  }
end
--- @param i integer
local function make_disabled_visualization(i)
  return
  {
    filename = "__base__/graphics/entity/pipe/disabled-visualization.png",
    priority = "extra-high",
    x = i * 64,
    size = 64,
    scale = 0.5,
    flags = {"icon"},
  }
end

data:extend({
  {
    type = "pipe",
    name = "gp-plasma-pipe",
    icon = "__zzz-GalacticProtocol__/graphics/entity/plasma-pipe/plasma-pipe-icon.png",
    icon_size = 64,
    flags = { "placeable-neutral", "player-creation" },
    minable = { mining_time = 0.1, result = "gp-plasma-pipe" },
    max_health = 150,
    corpse = "pipe-remnants",
    dying_explosion = "pipe-explosion",
    icon_draw_specification = {scale = 0.5},
    --fast_replaceable_group = "plasma-pipe",
    resistances = {
      { type = "fire", percent = 100 },
      { type = "impact", percent = 40 },
    },
    collision_box = { { -0.29, -0.29 }, { 0.29, 0.29 } },
    selection_box = { { -0.5, -0.5 }, { 0.5, 0.5 } },
    surface_conditions={
      {
        property="gravity",
        max=0,
        min=0
      },
      {
        property="pressure",
        max=0,
        min=0
      },
      {
        property="magnetic-field",
        max=0,
        min=0
      }
    },
    fluid_box = {
      volume = 100,
      filter="fusion-plasma",
      pipe_connections = {
        { direction = defines.direction.north, position = { 0, 0 }, connection_category = {"fusion-reactor", "fusion-generator"},hide_connection_info = true, },
        { direction = defines.direction.east,  position = { 0, 0 }, connection_category = {"fusion-reactor", "fusion-generator"},hide_connection_info = true, },
        { direction = defines.direction.south, position = { 0, 0 }, connection_category = {"fusion-reactor", "fusion-generator"},hide_connection_info = true, },
        { direction = defines.direction.west,  position = { 0, 0 }, connection_category = {"fusion-reactor", "fusion-generator"},hide_connection_info = true, },
      },
      hide_connection_info = true,
    },
    circuit_connector = circuit_connector_definitions["pipe"],
    circuit_wire_max_distance = default_circuit_wire_max_distance,
    horizontal_window_bounding_box = {{-0.15, -0.1605}, {0.15, -0.0705}},
    vertical_window_bounding_box = {{-0.045, -0.2655}, {0.045, 0.0345}},

    pictures = {
      straight_vertical_single = plasma_sprite(0, 0),
      straight_vertical = plasma_sprite(128, 0),
      straight_horizontal = plasma_sprite(256, 0),
      straight_vertical_window = plasma_sprite(128, 0),
      straight_horizontal_window = plasma_sprite(256, 0),
      corner_up_right = plasma_sprite(384, 0),
      corner_up_left = plasma_sprite(512, 0),
      corner_down_right = plasma_sprite(0, 128),
      corner_down_left = plasma_sprite(128, 128),
      t_up = plasma_sprite(256, 128),
      t_down = plasma_sprite(384, 128),
      t_right = plasma_sprite(512, 128),
      t_left = plasma_sprite(0, 256),
      cross = plasma_sprite(128, 256),
      ending_up = plasma_sprite(256, 256),
      ending_down = plasma_sprite(384, 256),
      ending_right = plasma_sprite(512, 256),
      ending_left = plasma_sprite(0, 384),

      straight_vertical_single_visualization = make_visualization(0),
    straight_vertical_visualization = make_visualization(5),
    straight_vertical_window_visualization = make_visualization(5),
    straight_horizontal_window_visualization = make_visualization(10),
    straight_horizontal_visualization = make_visualization(10),
    corner_up_right_visualization = make_visualization(3),
    corner_up_left_visualization = make_visualization(9),
    corner_down_right_visualization = make_visualization(6),
    corner_down_left_visualization = make_visualization(12),
    t_up_visualization = make_visualization(11),
    t_down_visualization = make_visualization(14),
    t_right_visualization = make_visualization(7),
    t_left_visualization = make_visualization(13),
    cross_visualization = make_visualization(15),
    ending_up_visualization = make_visualization(1),
    ending_down_visualization = make_visualization(4),
    ending_right_visualization = make_visualization(2),
    ending_left_visualization = make_visualization(8),
    straight_vertical_single_disabled_visualization = make_disabled_visualization(0),
    straight_vertical_disabled_visualization = make_disabled_visualization(5),
    straight_vertical_window_disabled_visualization = make_disabled_visualization(5),
    straight_horizontal_window_disabled_visualization = make_disabled_visualization(10),
    straight_horizontal_disabled_visualization = make_disabled_visualization(10),
    corner_up_right_disabled_visualization = make_disabled_visualization(3),
    corner_up_left_disabled_visualization = make_disabled_visualization(9),
    corner_down_right_disabled_visualization = make_disabled_visualization(6),
    corner_down_left_disabled_visualization = make_disabled_visualization(12),
    t_up_disabled_visualization = make_disabled_visualization(11),
    t_down_disabled_visualization = make_disabled_visualization(14),
    t_right_disabled_visualization = make_disabled_visualization(7),
    t_left_disabled_visualization = make_disabled_visualization(13),
    cross_disabled_visualization = make_disabled_visualization(15),
    ending_up_disabled_visualization = make_disabled_visualization(1),
    ending_down_disabled_visualization = make_disabled_visualization(4),
    ending_right_disabled_visualization = make_disabled_visualization(2),
    ending_left_disabled_visualization = make_disabled_visualization(8),
    },
  },
})
