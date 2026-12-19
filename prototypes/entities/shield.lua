-- Mur bouclier énergétique (invisible pour le joueur : non sélectionnable, non minable)
-- Les sprites viennent du script Blender (variante sans poteau).
 
local MOD_GFX = "__zzz-GalacticProtocol__/graphics/entity/shield-wall/"   -- <-- remplace MON_MOD par le nom de ton mod
 
-- Doit correspondre aux réglages du script Blender
local PX_PER_TILE = 128
local TILE_MARGIN = 1.6
local WALL_HEIGHT = 0.75
local CAMERA_ANGLE = 60
 
local SIZE  = math.floor(PX_PER_TILE * TILE_MARGIN)          -- taille du PNG (204 px)
local SCALE = 32 / PX_PER_TILE                               -- Factorio 2.0 : 32 px/tuile à scale 1
-- La caméra vise un point à WALL_HEIGHT*0.35 de haut : le centre de la tuile apparaît
-- sous le centre de l'image, donc on remonte le sprite.
local SHIFT_Y = -(WALL_HEIGHT * 0.35) * math.sin(math.rad(CAMERA_ANGLE))
 
local function sprite(mask)
  return {
    {
      filename = MOD_GFX .. string.format("shield-wall-nopylon-%02d.png", mask),
      priority = "extra-high",
      width = SIZE,
      height = SIZE,
      scale = SCALE,
      shift = {0, SHIFT_Y},
      draw_as_glow = true,   -- le bouclier brille, même de nuit
    }
  }
end
 
-- Masques : N=1, E=2, S=4, W=8
local pictures = {
  single              = sprite(0),    -- aucun voisin
  straight_vertical   = sprite(5),    -- N + S
  straight_horizontal = sprite(10),   -- E + W
  corner_right_down   = sprite(6),    -- E + S
  corner_left_down    = sprite(12),   -- W + S
  t_up                = sprite(11),   -- N + E + W
  ending_right        = sprite(2),    -- E seul
  ending_left         = sprite(8),    -- W seul
}
 
data:extend{
  {
    type = "wall",
    name = "space-shield-wall",
 
    icon = MOD_GFX .. "shield-wall-nopylon-00.png",
    icon_size = SIZE,
 
    -- Pas de "minable" => impossible à miner.
    -- Pas de selection_box + selectable_in_game=false => non sélectionnable.
    --selectable_in_game = false,
    selection_box = {{-0.5, -0.5}, {0.5, 0.5}},
    flags = {
      "placeable-neutral",
      "not-on-map",
      "not-blueprintable",
      "not-deconstructable",
      "not-repairable",
      "not-flammable",
      "not-upgradable",
      "not-in-kill-statistics",
      "hide-alt-info",
    },
    hidden = true,
    hidden_in_factoriopedia = true,
    allow_copy_paste = false,
    is_military_target = false,
 
    collision_box = {{-0.29, -0.29}, {0.29, 0.29}},
    -- collision_mask : défini dans data-final-fixes.lua (placement dans le vide)
 
   
    max_health = 1000000,
    healing_per_tick = 1000,
    resistances = {},
 
    -- Groupe unique : ne se raccorde ni aux murs vanilla ni aux portes
    visual_merge_group = 4242,
 
    pictures = pictures,
  },
}
 