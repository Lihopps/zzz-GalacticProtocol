-- orbital_cannon_graphics.lua  (généré par make_spritesheet.py -- ne pas éditer à la main)
--
-- Animation de tir : 225 pas x 8 ticks = 1800 ticks = 30 s
-- => la recette doit durer 30 s (energy_required = 30) avec crafting_speed = 1.
-- Le tir (flash + recul) est au pas 221; le dernier pas ramène le canon au repos.
--
-- Utilisation dans le prototype du canon :
--   local G = require("orbital_cannon_graphics")   -- adapter le chemin
--   cannon.graphics_set = {
--     animation = G.animation,
--     idle_animation = G.idle_animation,
--     reset_animation_when_frozen = true,   -- à tester : repart du pas 1 à chaque tir
--   }
--   cannon.match_animation_speed_to_activity = true  -- l'animation suit la vitesse de craft
--
-- Chiffres issus de l'API : animation_speed est divisé par 2 par le jeu pour une
-- crafting machine (8 ticks/pas  =>  animation_speed = 2/8 = 0.25).

local ROOT = "__zzz-GalacticProtocol__/graphics/entity/orbital-canon/"

local frame_sequence = {
    1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 8, 9, 9, 10, 10, 11, 11, 12, 12, 13, 13, 14, 14, 15, 15,
    16, 16, 17, 17, 18, 18, 19, 19, 20, 20, 21, 21, 22, 22, 23, 23, 24, 24, 25, 25, 26, 26, 27, 27, 28, 28, 29, 29, 30, 30,
    31, 31, 32, 32, 33, 33, 34, 34, 35, 35, 36, 36, 37, 37, 38, 38, 39, 39, 40, 40, 41, 41, 42, 42, 43, 43, 44, 44, 45, 45,
    46, 46, 47, 47, 48, 48, 49, 49, 50, 50, 51, 51, 52, 52, 53, 53, 54, 54, 55, 55, 56, 56, 57, 57, 58, 58, 59, 59, 60, 60,
    61, 61, 62, 62, 63, 63, 64, 64, 65, 65, 66, 66, 67, 67, 68, 68, 69, 69, 70, 70, 71, 71, 72, 72, 73, 73, 74, 74, 75, 75,
    76, 76, 77, 77, 78, 78, 79, 79, 80, 80, 81, 81, 82, 82, 83, 83, 84, 84, 85, 85, 86, 86, 87, 87, 88, 88, 89, 89, 90, 90,
    91, 91, 92, 92, 93, 93, 94, 94, 95, 95, 96, 96, 97, 97, 98, 98, 99, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111,
    112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126
}

-- Pose de repos répétée : l'idle_animation doit avoir la même longueur que l'animation
local idle_frame_sequence = {
    1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
    1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
    1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
    1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
    1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
    1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
    1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
    1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
}

local function make(sequence)
  return {
    layers = {
      {
        filename = ROOT .. "cannon.png",
        width = 320, height = 320,
        frame_count = 126,
        line_length = 12,
        frame_sequence = sequence,
        animation_speed = 0.25,
        scale = 0.9,
        shift = { 0.0, -1.096 },
        priority = "high",
      },
      {
        filename = ROOT .. "cannon-shadow.png",
        width = 320, height = 320,
        frame_count = 126,
        line_length = 12,
        frame_sequence = sequence,
        animation_speed = 0.25,
        scale = 0.9,
        shift = { 0.0, -1.096 },
        draw_as_shadow = true,
        priority = "high",
      },
    },
  }
end

return {
  animation = make(frame_sequence),
  idle_animation = make(idle_frame_sequence),
}
