
local shift = { 0.0,-1.3}-- -1.575 },
local function make(file, extra)
  local s = {
    filename = "__zzz-GalacticProtocol__/graphics/entity/tank/" .. file,
    priority = "extra-high",
    width = 512,
    height = 512,
    scale = 0.5,
    shift = shift
  }
  for k, v in pairs(extra or {}) do s[k] = v end
  return s
end

local function tank_sprite()
  return {
    layers = {
      make("plasma-tank.png"),
      make("plasma-tank-glow.png", { draw_as_glow = true }),
      make("plasma-tank-shadow.png", { draw_as_shadow = true })
    }
  }
end

data:extend({
  {
    type = "storage-tank",
    name = "gp-plasma-tank",
    icon = "__zzz-GalacticProtocol__/graphics/entity/tank/plasma-tank-icon.png",
    icon_size = 64,
    flags = { "placeable-neutral", "player-creation" },
    minable = { mining_time = 0.5, result = "gp-plasma-tank" },
    max_health = 600,
    corpse = "medium-remnants",
    dying_explosion = "medium-explosion",
    collision_box = { { -2.35, -2.35 }, { 2.35, 2.35 } },
    selection_box = { { -2.5, -2.5 }, { 2.5, 2.5 } },
    drawing_box_vertical_extension = 1.5,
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
      volume = 100000,
      filter = "fusion-plasma",
      pipe_connections = {
        { direction = defines.direction.north, position = { -1, -2.35 }, connection_category = {"fusion-reactor", "fusion-generator"} },
        { direction = defines.direction.north, position = { 1, -2.35 }, connection_category = {"fusion-reactor", "fusion-generator"} },
        { direction = defines.direction.east, position = { 2.35, -1 }, connection_category = {"fusion-reactor", "fusion-generator"} },
        { direction = defines.direction.east, position = { 2.35, 1 }, connection_category = {"fusion-reactor", "fusion-generator"} },
        { direction = defines.direction.south, position = { -1, 2.35 }, connection_category = {"fusion-reactor", "fusion-generator"} },
        { direction = defines.direction.south, position = { 1, 2.35 }, connection_category = {"fusion-reactor", "fusion-generator"} },
        { direction = defines.direction.west, position = { -2.35, -1 }, connection_category = {"fusion-reactor", "fusion-generator"} },
        { direction = defines.direction.west, position = { -2.35, 1 }, connection_category = {"fusion-reactor", "fusion-generator"} },
      },
    },

 -- petite fenêtre sur la face avant (l'abscisse est ignorée par le jeu : seule la plage verticale compte)
    window_bounding_box = { { -0.25, 0.9594 }, { 0.25, 1.2406 } },
    flow_length_in_ticks = 360,
    two_direction_only = false,

    pictures = {
      picture = {
        north = tank_sprite(),
        east = tank_sprite(),
        south = tank_sprite(),
        west = tank_sprite(),
      },
      window_background = {
        filename = "__zzz-GalacticProtocol__/graphics/entity/tank/plasma-tank-window-background.png",
        priority = "extra-high",
        width = 40,
        height = 26,
        scale = 0.5,
        shift = {0,0.27}
      },
      fluid_background = {
        filename = "__zzz-GalacticProtocol__/graphics/entity/tank/plasma-tank-fluid-background.png",
        priority = "extra-high",
        width = 32,
        height = 18,
        scale = 0.5,
        shift = {0,0.27}
      },
      -- flow_sprite = {
      --   filename = "__zzz-GalacticProtocol__/graphics/entity/tank/plasma-tank-flow.png",
      --   priority = "extra-high",
      --   width = 96,
      --   height = 18,
      --   scale = 0.5,
      --   shift = shift
      -- },
      -- gas_flow = {
      --   filename = "__zzz-GalacticProtocol__/graphics/entity/tank/plasma-tank-gas-flow.png",
      --   priority = "extra-high",
      --   line_length = 8,
      --   frame_count = 8,
      --   width = 32,
      --   height = 18,
      --   animation_speed = 0.25,
      --   scale = 0.5,
      -- },
    },
  },
})
