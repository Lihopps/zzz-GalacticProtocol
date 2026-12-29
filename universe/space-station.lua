--[[
  Chaque étape est une noise expression NOMMÉE (préfixe octo_), sans variable
  locale. On peut donc afficher n'importe quelle étape en tuiles (voir DEBUG).
 
      (a <= b)   vaut 1 si vrai, 0 si faux
      min(p, q)  = "p ET q"
      max(p, q)  = "p OU q"
]]
 
-- Pour déboguer : mettre le nom d'une étape, ex. "octo_grand". nil = normal.
local DEBUG = nil
 
local function copy_to_station(entity_tile)
  local entity = table.deepcopy(entity_tile[1])
  local name=entity.name
  if entity_tile[2] then
    name=entity.name.."-"..entity_tile[2]
  end
  entity.name="gp-station-"..name
  entity.minable=nil
  entity.hidden=true
  entity.hidden_in_factoriopedia=true
  entity.subgroup=nil
  entity.order=nil
  entity.max_health=1000000
  entity.healing_per_tick=1000000
  entity.autoplace = {
  default_enabled = false,
  probability_expression = "1"
}
  if entity.type=="gate" and entity_tile[2]=="horizontal" then
    entity.vertical_animation=entity.horizontal_animation
    entity.vertical_rail_animation_left=entity.horizontal_rail_animation_left
    entity.vertical_rail_animation_right=entity.horizontal_rail_animation_right
    entity.vertical_rail_base=entity.horizontal_rail_base
  end

  data:extend({entity})
end
 
 
local make_tile_area = function(area, name)
  local result = {}
  local left_top = area[1]
  local right_bottom = area[2]
  for x = left_top[1], right_bottom[1] do
    for y = left_top[2], right_bottom[2] do
      table.insert(result, { position = { x, y }, tile = name })
    end
  end
  return result
end
 
local function setting(name)
  local settings = {
    ["octo-big-size"] = 100,
    ["octo-small-size"] = 40,
    ["octo-corridor-width"] = 5,
    ["octo-max-distance"] = 400,
    ["octo-small-chance"] = 50, -- en % : mettre 50 pour une chance sur deux
    ["octo-small-gap"] = 10,
    ["octo-big-gap"] = 60
  }
  return settings[name]
end
 
-- Constantes, calculées une fois en Lua puis écrites en dur dans les formules
local c = {}
c.GR     = math.floor(setting("octo-big-size") / 2)        -- rayon du grand
c.PR     = math.floor(setting("octo-small-size") / 2)      -- rayon du petit
c.DEMI   = math.min(math.floor(setting("octo-corridor-width") / 2),
                    math.max(0, math.floor(c.GR * 0.414) - 1)) -- demi-couloir
c.DDIAG  = c.DEMI * math.sqrt(2)                           -- idem, en biais
c.MUR    = c.DEMI + 1                                      -- rangée de mur
c.MDIAG  = c.DDIAG + 2    -- mur en biais : 2 diagonales, pour être sans trou
c.CENTRE = math.max(                                       -- décalage du petit
  math.ceil((c.GR + setting("octo-small-gap") + c.PR) / math.sqrt(2)),
  c.PR + c.DEMI + 3)
c.PAS    = math.max(2 * c.GR + 1 + setting("octo-big-gap"), -- pas de la grille
                    2 * (c.CENTRE + c.PR) + 5)
c.DMAX2  = setting("octo-max-distance") ^ 2                -- D au carré (Lua)
c.CHANCE = setting("octo-small-chance") * 1009 / 100
c.R2     = math.sqrt(2)
 

c.N = math.floor(setting("octo-max-distance") / c.PAS / math.sqrt(2))
c.L = 2 * c.N + 1



-- Crée l'expression "octo_<nom>" ; $XXX est remplacé par la constante
local function etape(nom, formule)
  formule = formule:gsub("%$([%u%d]+)", function(k)
    return "(" .. string.format(c[k] % 1 == 0 and "%.0f" or "%.10f", c[k]) .. ")"
  end)
  data:extend({ { type = "noise-expression", name = "octo_" .. nom, expression = formule } })
end
 
---- 1) Position ------------------------------------------------------------
etape("tx", "floor(x)")
etape("ty", "floor(y)")
-- numéro du noeud (grand octogone) le plus proche
etape("i", "floor(octo_tx / $PAS + 0.5)")
etape("j", "floor(octo_ty / $PAS + 0.5)")
-- distance au centre de ce noeud (abs replie les 4 quarts l'un sur l'autre)
etape("a", "abs(octo_tx - octo_i * $PAS)")
etape("b", "abs(octo_ty - octo_j * $PAS)")
 
---- 2) Formes --------------------------------------------------------------
-- octogone = carré dont on coupe les coins avec a + b
etape("grand", "min(octo_a <= $GR, octo_b <= $GR, octo_a + octo_b <= $GR * $R2)")
etape("da", "abs(octo_a - $CENTRE)")
etape("db", "abs(octo_b - $CENTRE)")
etape("petit", "min(octo_da <= $PR, octo_db <= $PR, octo_da + octo_db <= $PR * $R2)")
-- couloir en biais, murs compris
etape("diag", "min(abs(octo_a - octo_b) <= $MDIAG, octo_a <= $CENTRE, octo_b <= $CENTRE)")
 
---- 3) Hasard : ce petit octogone existe-t-il ? ----------------------------
etape("cible_i", "map_seed_small % $L - $N")
etape("cible_j", "floor(map_seed_small / $L) % $L - $N")
etape("cible_q", "floor(map_seed_small / ($L * $L)) % 4")
etape("cible_petit", "min(octo_i == octo_cible_i, octo_j == octo_cible_j, octo_quart == octo_cible_q)")
etape("unique", "1000*min(octo_cible_petit, ".. "octo_tx == octo_cible_i * $PAS + (2 * (octo_cible_q % 2) - 1) * $CENTRE, ".. "octo_ty == octo_cible_j * $PAS + (2 * floor(octo_cible_q / 2) - 1) * $CENTRE)")
etape("quart", "(octo_tx > octo_i * $PAS) + 2 * (octo_ty > octo_j * $PAS)")
etape("h0", "(octo_i * 127 + octo_j * 311 + octo_quart * 571 + map_seed_small % 997) % 1009")
etape("h1", "(octo_h0 * octo_h0 + 7 * octo_h0 + 3) % 1009")
etape("h2", "(octo_h1 * octo_h1 + 5 * octo_h1 + octo_quart * 83) % 1009")
etape("petit_existe", "max(octo_h2 < $CHANCE, octo_cible_petit)")
 
---- 4) Limite D : le centre du noeud doit être à moins de D ----------------
etape("noeud", "(octo_i * $PAS) * (octo_i * $PAS) + (octo_j * $PAS) * (octo_j * $PAS) <= $DMAX2")
etape("module", "min(octo_noeud, max(octo_grand, min(octo_petit_existe, max(octo_petit, octo_diag))))")
 
---- 5) Couloirs droits (murs compris), seulement si les DEUX extrémités existent ----------
etape("loin_x", "max(abs(floor(octo_tx / $PAS)), abs(floor(octo_tx / $PAS) + 1)) * $PAS")
etape("loin_y", "max(abs(floor(octo_ty / $PAS)), abs(floor(octo_ty / $PAS) + 1)) * $PAS")
etape("couloir_h", "min(octo_b <= $MUR, octo_loin_x * octo_loin_x + (octo_j * $PAS) * (octo_j * $PAS) <= $DMAX2)")
etape("couloir_v", "min(octo_a <= $MUR, (octo_i * $PAS) * (octo_i * $PAS) + octo_loin_y * octo_loin_y <= $DMAX2)")
etape("platform_mask", "max(octo_module, octo_couloir_h, octo_couloir_v)")
 
---- 6) Murs : dans l'octogone, mais la voisine vers l'extérieur n'y est plus
etape("grand_dedans", "min(octo_a + 1 <= $GR, octo_b + 1 <= $GR, octo_a + octo_b + 2 <= $GR * $R2)")
etape("petit_dedans", "min(octo_da + 1 <= $PR, octo_db + 1 <= $PR, octo_da + octo_db + 2 <= $PR * $R2)")
etape("bord_grand", "min(octo_noeud, octo_grand, 1 - octo_grand_dedans)")
etape("bord_petit", "min(octo_noeud, octo_petit_existe, octo_petit, 1 - octo_petit_dedans)")
etape("bord", "max(octo_bord_grand, octo_bord_petit)")
 
---- 7) Portes : SEULEMENT sur les couloirs entre grands octogones ----------
etape("porte_eo", "min(octo_bord_grand, octo_couloir_h, octo_b <= $DEMI, octo_a > octo_b)")
etape("porte_ns", "min(octo_bord_grand, octo_couloir_v, octo_a <= $DEMI, octo_b > octo_a)")
-- vers les petits : une simple ouverture, sans porte
etape("passage_diag", "min(octo_bord, octo_petit_existe, abs(octo_a - octo_b) <= $DDIAG, octo_a <= $CENTRE, octo_b <= $CENTRE)")
 
---- 7 bis) Murs le long des couloirs, hors des octogones -------------------
etape("dans_octogone", "min(octo_noeud, max(octo_grand, min(octo_petit_existe, octo_petit)))")
etape("mur_h", "min(octo_couloir_h, octo_b > $DEMI)")
etape("mur_v", "min(octo_couloir_v, octo_a > $DEMI)")
etape("mur_diag", "min(octo_noeud, octo_petit_existe, octo_diag, abs(octo_a - octo_b) > $DDIAG)")
etape("mur_couloir", "min(max(octo_mur_h, octo_mur_v, octo_mur_diag), 1 - octo_dans_octogone)")
 
-- Résultat : contour des octogones (sauf ouvertures) OU bord d'un couloir
etape("wall", "max(min(octo_bord, 1 - max(octo_porte_eo, octo_porte_ns, octo_passage_diag)), octo_mur_couloir)")
etape("gate_v", "octo_porte_eo")
etape("gate_h", "octo_porte_ns")
 
---- 8) Branchement sur les tuiles ------------------------------------------ 
data:extend{
  {
    type = "noise-expression",
    name = "gp-orbital-station-mask",
    expression = "if(" .. (DEBUG or "octo_platform_mask") .. ", 2, 0)"--"if(x>0,2,0)"
  }
}

local Y = 0.8  -- entre 0 et 1 : plus Y est grand, plus il y a de nids

data:extend{{
  type = "noise-expression",
  name = "gp_octo_spawner_biter",
  --expression = "if(min(octo_platform_mask, 1 - octo_wall, x * x + y * y > 80 * 80), " .. Y .. ", 0)"
  expression = "min(octo_platform_mask, 1 - octo_wall, x * x + y * y > 80 * 80, basis_noise{x = x, y = y, seed0 = map_seed, seed1 = 7, input_scale = 1/32, output_scale = 1} > " .. Y .. ")"
}}

data:extend{{
  type = "noise-expression",
  name = "gp_octo_spawner_spitter",
  --expression = "if(min(octo_platform_mask, 1 - octo_wall, x * x + y * y > 80 * 80), " .. Y .. ", 0)"
  expression = "min(octo_platform_mask, 1 - octo_wall, x * x + y * y > 80 * 80, basis_noise{x = x, y = y, seed0 = map_seed, seed1 = 145, input_scale = 1/32, output_scale = 1} > " .. Y .. ")"
}}
 
---- 9) Plateforme orbitale --------------------------------------------------
local station_entities={
  ["empty-space"]={data.raw.tile["empty-space"]},
  ["space-platform-foundation"]={data.raw.tile["space-platform-foundation"]},
  ["stone-wall"]={data.raw.wall["stone-wall"]},
  ["gate"]={data.raw.gate.gate},
  ["gateh"]={data.raw.gate.gate,"horizontal"}
}
 
for psname, entity in pairs(station_entities) do
    copy_to_station(entity)
end
 
data:extend({
  {
    type = "space-platform-starter-pack",
    name = "gp-orbital-station",
    create_electric_network = true,
    stack_size = 1,
    hidden = true,
    hidden_in_factoriopedia = true,
    icon = data.raw["space-platform-starter-pack"]["space-platform-starter-pack"].icon,
    trigger = {
      {
        type = "direct",
        action_delivery = {
          type = "instant",
          source_effects = {
            { type = "create-entity", entity_name = "space-platform-hub" }
          }
        }
      }
    },
    tiles = make_tile_area({ { -5, -5 }, { 4, 4 } }, "space-platform-foundation"),
    surface = "gp-orbital-station"
  },
  {
    type = "surface",
    name = "gp-orbital-station",
    icon = data.raw["space-platform-starter-pack"]["space-platform-starter-pack"].icon,
    hidden=true,
    hidden_in_factoriopedia=true,
    surface_properties = {
      gravity = 0,
      pressure = 0,
      ["magnetic-field"] = 0,
      ["day-night-cycle"] = 0
    }
  }
})
 