-- orbital_cannon_graphics.lua  (généré par make_spritesheet.py -- ne pas éditer à la main)
--
-- Animation de 6 pas x 8 ticks = 48 ticks = 0.8 s, découpée en COUCHES :
--   * le socle (base + ombre) = UNE image haute définition (animation / idle_animation)
--   * chaque pièce mobile = un working_visualisation avec SA frame_sequence
--     (constant_speed = true : vitesse fixe, indépendante de la vitesse de la machine)
-- => la recette doit durer 0.8 s (energy_required = 0.8).
--
-- Utilisation dans le prototype du canon :
--   local G = require("orbital_cannon_graphics")
--   cannon.graphics_set = {
--     animation = G.animation,
--     idle_animation = G.idle_animation,
--     working_visualisations = G.working_visualisations,
--   }
--
-- CALIBRATION (à faire une fois en jeu) : lance un tir avec un chronomètre.
-- Si le cycle dure T secondes au lieu de 0.8, mets  CALIBRATION = T / 0.8  (>1 = plus rapide).
-- SPEED_DIVISOR = 1 : animation_speed = 1 <=> 1 image par tick (60 images/s). Mets 2 si le jeu
-- divise la vitesse par 2 pour les crafting machines (cycle deux fois trop long).

local ROOT = "__zzz-GalacticProtocol__/graphics/entity/orbital-canon/fire/"

-- REDIMENSIONNER LE CANON : change UNIQUEMENT SCALE. Les "shift" sont en tiles (ils ne suivent pas
-- scale) et chaque couche se redimensionne autour de son propre centre : il faut donc multiplier
-- tous les shift par le même facteur K pour que les couches restent alignées (c'est fait ci-dessous).
local BASE_SCALE = 0.25      -- échelle du rendu : 32 / pixels par tile (128 px/tile)
local SCALE = 0.45
local K = SCALE / BASE_SCALE
local y=0.7

local STEP_TICKS = 8
local SPEED_DIVISOR = 1
local CALIBRATION = 1.0
local ANIMATION_SPEED = (SPEED_DIVISOR / STEP_TICKS) * CALIBRATION

local seq_barrel = {
  1, 2, 3, 4, 5, 6
}

local seq_caps = {
  1, 2, 3, 4, 5, 5
}

local seq_leds = {
  1, 1, 2, 3, 4, 4
}

local seq_beacon = {
  2, 2, 2, 2, 2, 2
}

local seq_flash = {
  2, 3, 1, 1, 1, 1
}

-- Socle statique : 1 seule image (la même à l'arrêt et en marche)
local static_animation = {
  layers = {
    {
      filename = ROOT .. "base.png",
      width = 369, height = 440,
      frame_count = 1,
      line_length = 1,
      animation_speed = ANIMATION_SPEED,
      scale = SCALE,
      shift = { 0.01953 * K, -0.72102 * K },
      priority = "high",
    },
	{
      filename = ROOT .. "barrel.png",
      width = 351, height = 427,
      frame_count = 1,
      line_length = 1,
      frame_sequence = seq_barrel,
      animation_speed = ANIMATION_SPEED,
      scale = SCALE,
      shift = { -0.24609 * K, -1.53743 * K },
      priority = "high",
    },
	{
      filename = ROOT .. "loader.png",
      width = 22, height = 18,
      frame_count = 1,
      line_length = 1,
      animation_speed = ANIMATION_SPEED,
      scale = SCALE,
      shift = { 0.78125 * K, -0.12727 * K },
      priority = "high",
    },
    {
      filename = ROOT .. "shadow.png",
      width = 426, height = 303,
      frame_count = 1,
      line_length = 1,
      animation_speed = ANIMATION_SPEED,
      scale = SCALE,
      shift = { 0.25000 * K, 0.17351 * K },
      draw_as_shadow = true,
      priority = "high",
    },
  },
}

-- Pièces mobiles : dessinées même à l'arrêt (always_draw)
local working_visualisations = {
{ -- barrel
    always_draw = true,
    constant_speed = true,
    secondary_draw_order = 2,
    animation =
    {
      filename = ROOT .. "barrel.png",
      width = 351, height = 427,
      frame_count = 6,
      line_length = 6,
      frame_sequence = seq_barrel,
      animation_speed = ANIMATION_SPEED,
      scale = SCALE,
      shift = { -0.38281 * K, -1.71711 * K +1},
      priority = "high",
    },
  },
	{
	always_draw = true,
    constant_speed = true,
	secondary_draw_order = 1,
	animation={
      filename = ROOT .. "base.png",
      width = 369, height = 440,
      frame_count = 1,
      line_length = 1,
	  repeat_count=6,
      animation_speed = ANIMATION_SPEED,
      scale = SCALE,
      shift = { 0.01953 * K, -0.72102 * K +y},
      priority = "high",
    },
},
  
  { -- loader
    always_draw = true,
    constant_speed = true,
    secondary_draw_order = 2,
    animation =
    {
      filename = ROOT .. "loader.png",
      width = 22, height = 18,
      frame_count = 1,
      line_length = 1,
	  repeat_count=6,
      animation_speed = ANIMATION_SPEED,
      scale = SCALE,
      shift = { 0.78125 * K, -0.12727 * K+y },
      priority = "high",
    },
  },
  { -- caps
    always_draw = true,
    constant_speed = true,
    secondary_draw_order = 3,
    animation =
    {
      filename = ROOT .. "caps.png",
      width = 306, height = 255,
      frame_count = 5,
      line_length = 5,
      frame_sequence = seq_caps,
      animation_speed = ANIMATION_SPEED,
      scale = SCALE,
      shift = { 0.00000 * K, -0.49055 * K+y },
      draw_as_glow = true,
      blend_mode = "additive",
      priority = "high",
    },
  },
  { -- leds
    always_draw = true,
    constant_speed = true,
    secondary_draw_order = 4,
    animation =
    {
      filename = ROOT .. "leds.png",
      width = 45, height = 14,
      frame_count = 4,
      line_length = 4,
      frame_sequence = seq_leds,
      animation_speed = ANIMATION_SPEED,
      scale = SCALE,
      shift = { -0.02734 * K, 0.67742 * K +y},
      draw_as_glow = true,
      blend_mode = "additive",
      priority = "high",
    },
  },
  { -- beacon
    always_draw = true,
    constant_speed = true,
    secondary_draw_order = 5,
    animation =
    {
      filename = ROOT .. "beacon.png",
      width = 31, height = 24,
      frame_count = 2,
      line_length = 2,
      frame_sequence = seq_beacon,
      animation_speed = ANIMATION_SPEED,
      scale = SCALE,
      shift = { -1.16797 * K, -0.93196 * K +y},
      draw_as_glow = true,
      blend_mode = "additive",
      priority = "high",
    },
  },
  { -- flash
    always_draw = true,
    constant_speed = true,
    secondary_draw_order = 3,
    animation =
    {
      filename = ROOT .. "flash.png",
      width = 125, height = 146,
      frame_count = 3,
      line_length = 3,
      frame_sequence = seq_flash,
      animation_speed = ANIMATION_SPEED,
      scale = SCALE,
      shift = { -1.16016 * K, -2.78352 * K +y},
      draw_as_glow = true,
      blend_mode = "additive",
      priority = "high",
    },
  },
}

return {
  animation = static_animation,
  idle_animation = static_animation,
  working_visualisations = working_visualisations,
}
