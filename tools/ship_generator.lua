--[[
================================================================================
 Générateur procédural de plateformes spatiales — Factorio 2.0 / Space Age
 Fichier unique : control.lua

 Commande console :   /generate_platform <seed>        (seed entière 0..4294967295)
 Interface remote  :  remote.call("procedural_platform", "generate", seed)
                      -> { blueprint = "<chaîne>", report = { text = "...", ... } }

 Sorties (dossier script-output) :
     platform_<seed>.txt          chaîne Blueprint native
     platform_<seed>_report.txt   rapport de diagnostic

 Règles de conception :
   * génération 100 % abstraite en mémoire (aucune surface, aucune entité créée) ;
   * aucun math.random : tout passe par game.create_random_generator(seed dérivée) ;
   * dimensions / collisions = données natives des prototypes uniquement ;
   * jamais de poteau électrique ;
   * un seul Blueprint, construit via LuaItemStack (set_blueprint_entities /
     set_blueprint_tiles / export_stack) dans un inventaire temporaire.
================================================================================
]]

-- ============================================================================
-- 1. CONFIGURATION  (tout ce qui est modifiable sans toucher à l'algorithme)
-- ============================================================================
local CONFIG = {
  command_name = "generate_platform",
  remote_interface = "procedural_platform",
  output_prefix = "platform_",

  -- Noms de tuiles de fondation autorisées (la seed en choisit une parmi celles qui existent).
  foundation_tiles = { "space-platform-foundation" },
  hub_entity = "space-platform-hub",

  -- Dimensions cibles (en tuiles) de la forme générale.
  size = { min_width = 24, max_width = 96, min_height = 24, max_height = 96 },
  max_extent = 160,          -- étendue maximale (largeur ET hauteur) de la grille de travail
  max_north = 190,           -- limite d'extension vers le nord depuis le centre du hub (moteur : 200)
  min_passage_width = 3,     -- largeur minimale exigée des passages (1 = pas de contrôle)

  density = { min = 0.20, max = 0.65 },     -- taux d'occupation visé (par la seed)
  decorations ={ min = 0, max = 20 },-- { min = 0, max = 80 },      -- quantité de décorations (nombre d'entités)

  -- Modules activables. "foundations" = false => uniquement la fondation de départ du hub.
  modules = {
    foundations = true, 
    buildings = true, 
    groups = true, 
    belts = true, 
    pipes = true,
    defenses = true, 
    cargo = true, 
    decorations = true, 
    lighting = true, 
    periphery = true,
    thrusters = true,   -- propulseurs posés au bord sud de la plateforme
    rooms = true,       -- salles délimitées par des murs, avec au moins une porte (gate)
  },

  -- Salles (rooms) : enceinte rectangulaire de murs (1 tuile) + intérieur meublé par les groupes.
  rooms = {
    wall_entity = "stone-wall",   -- mur utilisé pour l'enceinte (sinon : premier mur 1x1 du catalogue)
    gate_entity = "gate",         -- porte (sinon : première gate 1x1 du catalogue)
    min_rooms = 1, max_rooms = 8, -- nombre de salles (le nombre réel dépend de la taille de la plateforme)
    min_size = 8, max_size = 18,  -- dimensions EXTÉRIEURES (murs compris) d'une salle, en tuiles
    min_gates = 1, max_gates = 2, -- portes par salle (au moins 1 est garantie)
    attempts = 40,                -- tentatives de placement par salle
    -- Orientation d'une gate selon l'axe du mur où elle est insérée : "north"/"east"/"south"/"west".
    -- Hypothèse : mur vertical (côtés gauche/droite) -> gate "north" ; mur horizontal (haut/bas) -> "east".
    gate_dir_vertical_wall = "north",
    gate_dir_horizontal_wall = "east",
  },

  -- Liste blanche (si non vide : seuls ces prototypes) et liste noire (prioritaire).
  whitelist = {
    ["stone-wall"]=true,
    ["gate"]=true,
    ["thruster"]=true,
    ["gp-plasma-thruster"]=true,
    ["lamp"]=true,
    ["cargo-bay"]=true,
    ["solar-panel"]=true,
    ["fusion-reactor"]=true,
    ["fusion-generator"]=true,
    ["assembling-machine-3"]=true,
    ["foundry"]=true,
    ["oil-refinery"]=true,
    ["electromagnetic-plant"]=true,

  },          -- ex: { ["assembling-machine-2"] = true }
  blacklist = {            -- prototypes jamais sélectionnés (en plus de la logique de compatibilité)
    ["rocket-silo"] = true, 
    ["cargo-landing-pad"] = true, 
    ["offshore-pump"] = true,
    ["pumpjack"] = true,
    ["agricultural-tower"] = true, 
    ["lightning-rod"] = true,
    ["lightning-attractor"] = true, 
    ["electric-mining-drill"] = true,
    ["burner-mining-drill"] = true, 
    ["big-mining-drill"] = true, 
    ["landmine"] = true,
    ["gp-star-factory-proxy"]=true,
    ["gp-harvester"]=true
  },

  -- Types de prototypes -> familles (seules ces familles sont envisagées).
  family_types = {
    production = { "assembling-machine", "furnace", "lab" },
    storage    = { "container", "logistic-container", "storage-tank" },
    belt       = { "transport-belt" },
    pipe       = { "pipe" },
    defense    = { "ammo-turret", "electric-turret", "fluid-turret" },
    technical  = { "radar", "roboport", "solar-panel", "accumulator", "beacon", "reactor",
                   "generator", "boiler", "fusion-reactor", "fusion-generator" },
    cargo      = { "cargo-bay" },
    thruster   = { "thruster" },
    lighting   = { "lamp" },
    wall       = { "wall" },
    gate       = { "gate" },
    debris     = { "simple-entity-with-owner", "simple-entity-with-force" },
  },
  -- Forçage de famille par nom de prototype (propulseurs de mods dont le type n'est pas "thruster").
  name_to_family = { ["gp-plasma-thruster"] = "thruster" },
  empty_space_tile = "empty-space",   -- tuile du vide : ses couches de collision servent à évaluer les règles de tuiles
  max_entity_tiles = 12,   -- côté maximal (tuiles) d'une entité candidate
  vessel_bias = 1,--0.85,      -- probabilité de tirer un archétype "vaisseau / station" (sinon forme abstraite)

  -- Valeurs de propriétés de surface d'une plateforme utilisées pour évaluer les
  -- surface_conditions des prototypes. Une condition portant sur une propriété absente
  -- de cette table EXCLUT le prototype (principe de prudence).
  space_surface_properties = { gravity = 0, pressure = 0 },

  geometry = {
    bridge_min_width = 1, bridge_max_width = 4,
    hub_ring = 3,          -- largeur de la zone "hub/cargo" autour du hub
    zone_min = 3, zone_max = 14,
    edge_depth = 3,        -- profondeur de la bordure (périphérie)
  },
  groups = { min_entities = 2, max_entities = 24, anchor_attempts = 30 },
  networks = { max_belt_networks = 30, max_pipe_networks = 20, node_limit = 6000,
               max_path_len = 120, attempts = 10 },
  lighting = { max_lamps = 120 },

  -- Limites de tentatives (tout est borné).
  limits = {
    spot_attempts = 12, spot_radius = 4,
    placement_budget = 300000,   -- nombre maximal de tests de collision au total
    correction_rounds = 6, shape_attempts = 3, bridge_rounds = 8, hole_rounds = 6,
  },
}

-- ============================================================================
-- 2. UTILITAIRES
-- ============================================================================
local floor, ceil, max, min, abs, sqrt = math.floor, math.ceil, math.max, math.min, math.abs, math.sqrt
local TWO_PI = 6.283185307179586

local function clamp(v, a, b) if v < a then return a elseif v > b then return b end return v end
local function round(v) return floor(v + 0.5) end
local function lerp(a, b, t) return a + (b - a) * t end

local function sorted_keys(t)
  local ks = {}
  for k in pairs(t) do ks[#ks + 1] = k end
  table.sort(ks)
  return ks
end

local function list_to_set(l) local s = {} for _, v in ipairs(l) do s[v] = true end return s end

-- ============================================================================
-- 3. GÉNÉRATEUR ALÉATOIRE DÉTERMINISTE (game.create_random_generator)
-- ============================================================================
local Rng = {}

local function hash_string(s)
  local h = 5381
  for i = 1, #s do h = (h * 33 + s:byte(i)) % 4294967296 end
  return h
end

-- Graine dérivée : (seed, label, salt) -> uint32. Les produits restent < 2^53.
local function derive_seed(seed, label, salt)
  return (seed * 65599 + hash_string(label) * 31 + (salt or 0) * 7919) % 4294967296
end

local function wrap_rng(gen)
  local r = {}
  function r.int(a, b) if b <= a then return a end return gen(a, b) end
  function r.float() return gen() end
  function r.range(a, b) return a + (b - a) * gen() end
  function r.chance(p) return gen() < p end
  function r.pick(t) return t[r.int(1, #t)] end
  function r.shuffle(t)
    for i = #t, 2, -1 do local j = r.int(1, i); t[i], t[j] = t[j], t[i] end
    return t
  end
  -- Tirage pondéré : items = tableau, wf(item) -> poids >= 0.
  function r.weighted(items, wf)
    local total = 0
    local ws = {}
    for i, it in ipairs(items) do local w = max(0, wf(it)); ws[i] = w; total = total + w end
    if total <= 0 then return nil end
    local x = gen() * total
    for i, it in ipairs(items) do
      x = x - ws[i]
      if x < 0 then return it end
    end
    return items[#items]
  end
  return r
end

function Rng.new(seed, label, salt)
  return wrap_rng(game.create_random_generator(derive_seed(seed, label, salt)))
end

-- Bruit déterministe sans état (pour les contours organiques).
local function hash01(a, b, s)
  local h = (a * 7919 + b * 104729 + s * 15485863) % 1000003
  h = (h * h + 12345) % 1000003
  h = (h * h + 6789) % 1000003
  return h / 1000003
end

local function vnoise(x, y, scale, s)
  local fx, fy = x / scale, y / scale
  local ix, iy = floor(fx), floor(fy)
  local tx, ty = fx - ix, fy - iy
  tx = tx * tx * (3 - 2 * tx); ty = ty * ty * (3 - 2 * ty)
  local a = hash01(ix, iy, s); local b = hash01(ix + 1, iy, s)
  local c = hash01(ix, iy + 1, s); local d = hash01(ix + 1, iy + 1, s)
  return lerp(lerp(a, b, tx), lerp(c, d, tx), ty)
end

-- ============================================================================
-- 4. RAPPORT / DIAGNOSTIC
-- ============================================================================
local Report = {}
function Report.new(seed)
  return { seed = seed, warnings = {}, errors = {}, notes = {}, counters = {}, abandoned = {},
           validations = {}, info = {} }
end
function Report.bump(r, key, n) r.counters[key] = (r.counters[key] or 0) + (n or 1) end
function Report.warn(r, msg) Report.bump(r, "warnings_total"); if #r.warnings < 200 then r.warnings[#r.warnings + 1] = msg end end
function Report.err(r, msg) Report.bump(r, "errors_total"); if #r.errors < 200 then r.errors[#r.errors + 1] = msg end end
function Report.note(r, msg) if #r.notes < 200 then r.notes[#r.notes + 1] = msg end end
function Report.abandon(r, msg) Report.bump(r, "abandoned_total"); if #r.abandoned < 200 then r.abandoned[#r.abandoned + 1] = msg end end
function Report.validation(r, name, ok, detail)
  r.validations[#r.validations + 1] = string.format("[%s] %s%s", ok and "OK" or "ECHEC", name, detail and (" — " .. detail) or "")
end

-- ============================================================================
-- 5. GRILLE ABSTRAITE (coordonnées de tuile entières ; la tuile (x,y) couvre [x,x+1)x[y,y+1))
-- ============================================================================
local N4 = { { 0, -1 }, { 1, 0 }, { 0, 1 }, { -1, 0 } }

local function new_grid(E)
  local g = { E = E, x0 = -E, y0 = -E, x1 = E - 1, y1 = E - 1, w = 2 * E, h = 2 * E }
  g.n = g.w * g.h
  return g
end
local function gidx(g, x, y) return (y - g.y0) * g.w + (x - g.x0) + 1 end
local function gxy(g, i) local k = i - 1; return (k % g.w) + g.x0, floor(k / g.w) + g.y0 end
local function inb(g, x, y) return x >= g.x0 and x <= g.x1 and y >= g.y0 and y <= g.y1 end
local function layer(g, v) local t = {}; for i = 1, g.n do t[i] = v end; return t end

-- Primitives de dessin sur un masque (0/1)
local function put(g, m, x, y) if inb(g, x, y) then m[gidx(g, x, y)] = 1 end end
local function fill_rect(g, m, xa, ya, xb, yb)
  xa = max(xa, g.x0); ya = max(ya, g.y0); xb = min(xb, g.x1); yb = min(yb, g.y1)
  for y = ya, yb do local base = (y - g.y0) * g.w - g.x0 + 1; for x = xa, xb do m[base + x] = 1 end end
end
local function fill_ellipse(g, m, cx, cy, rx, ry)
  rx = max(rx, 0.5); ry = max(ry, 0.5)
  for y = floor(cy - ry), ceil(cy + ry) do
    for x = floor(cx - rx), ceil(cx + rx) do
      local dx, dy = (x + 0.5 - cx) / rx, (y + 0.5 - cy) / ry
      if dx * dx + dy * dy <= 1 then put(g, m, x, y) end
    end
  end
end
local function brush(g, m, x, y, r, rnd)
  if rnd then fill_ellipse(g, m, x + 0.5, y + 0.5, r + 0.5, r + 0.5) else fill_rect(g, m, x - r, y - r, x + r, y + r) end
end
local function draw_line(g, m, ax, ay, bx, by, r, rnd)
  local steps = max(abs(bx - ax), abs(by - ay))
  if steps == 0 then brush(g, m, ax, ay, r, rnd); return end
  for s = 0, steps do
    local t = s / steps
    brush(g, m, round(ax + (bx - ax) * t), round(ay + (by - ay) * t), r, rnd)
  end
end

-- Remplissage d'un polygone (test du centre de cellule, règle pair-impair). Points = coins en unités de tuile.
local function fill_poly(g, m, pts)
  local x0, y0, x1, y1 = math.huge, math.huge, -math.huge, -math.huge
  for _, p in ipairs(pts) do x0 = min(x0, p[1]); x1 = max(x1, p[1]); y0 = min(y0, p[2]); y1 = max(y1, p[2]) end
  for y = floor(y0), ceil(y1) do
    for x = floor(x0), ceil(x1) do
      local px, py = x + 0.5, y + 0.5
      local inside = false
      local j = #pts
      for i = 1, #pts do
        local xi, yi, xj, yj = pts[i][1], pts[i][2], pts[j][1], pts[j][2]
        if (yi > py) ~= (yj > py) and px < (xj - xi) * (py - yi) / (yj - yi) + xi then inside = not inside end
        j = i
      end
      if inside then put(g, m, x, y) end
    end
  end
end

-- Coordonnée "repliée" : tuile -> distance au plan de symétrie (>= 0), identique des deux côtés.
local function fold(v) if v >= 0 then return v end return -v - 1 end

-- Composantes connexes (4-voisinage)
local function components(g, m)
  local labels = layer(g, 0)
  local comps = {}
  for i = 1, g.n do
    if m[i] == 1 and labels[i] == 0 then
      local id = #comps + 1
      local list = { i }
      labels[i] = id
      local head = 1
      while head <= #list do
        local x, y = gxy(g, list[head]); head = head + 1
        for k = 1, 4 do
          local nx, ny = x + N4[k][1], y + N4[k][2]
          if inb(g, nx, ny) then
            local ni = gidx(g, nx, ny)
            if m[ni] == 1 and labels[ni] == 0 then labels[ni] = id; list[#list + 1] = ni end
          end
        end
      end
      comps[id] = list
    end
  end
  return labels, comps
end

-- Cellules vides non reliées (4-voisinage) à l'extérieur de la grille : trous interdits.
local function find_holes(g, m)
  local seen = layer(g, false)
  local q = {}
  local function try(x, y)
    local i = gidx(g, x, y)
    if m[i] == 0 and not seen[i] then seen[i] = true; q[#q + 1] = i end
  end
  for x = g.x0, g.x1 do try(x, g.y0); try(x, g.y1) end
  for y = g.y0, g.y1 do try(g.x0, y); try(g.x1, y) end
  local h = 1
  while h <= #q do
    local x, y = gxy(g, q[h]); h = h + 1
    for k = 1, 4 do
      local nx, ny = x + N4[k][1], y + N4[k][2]
      if inb(g, nx, ny) then try(nx, ny) end
    end
  end
  local holes = {}
  for i = 1, g.n do if m[i] == 0 and not seen[i] then holes[#holes + 1] = i end end
  return holes
end

local function fill_holes(g, m)
  local holes = find_holes(g, m)
  for _, i in ipairs(holes) do m[i] = 1 end
  return #holes
end

-- Distance (4-voisinage) au vide le plus proche : 1 = cellule de bord.
local function edge_distance(g, found)
  local d = layer(g, 0)
  local q = {}
  for i = 1, g.n do
    if found[i] == 1 then
      local x, y = gxy(g, i)
      local edge = false
      for k = 1, 4 do
        local nx, ny = x + N4[k][1], y + N4[k][2]
        if not inb(g, nx, ny) or found[gidx(g, nx, ny)] == 0 then edge = true; break end
      end
      if edge then d[i] = 1; q[#q + 1] = i end
    end
  end
  local h = 1
  while h <= #q do
    local c = q[h]; h = h + 1
    local x, y = gxy(g, c)
    for k = 1, 4 do
      local nx, ny = x + N4[k][1], y + N4[k][2]
      if inb(g, nx, ny) then
        local ni = gidx(g, nx, ny)
        if found[ni] == 1 and d[ni] == 0 then d[ni] = d[c] + 1; q[#q + 1] = ni end
      end
    end
  end
  return d
end

-- ============================================================================
-- 6. SYMÉTRIES (transformations discrètes sur tuiles et sur emprises)
-- ============================================================================
local CELL_OPS = {
  mirror_v = function(x, y) return -x - 1, y end,
  mirror_h = function(x, y) return x, -y - 1 end,
  rot180   = function(x, y) return -x - 1, -y - 1 end,
  rot90    = function(x, y) return -y - 1, x end,
  rot270   = function(x, y) return y, -x - 1 end,
}
-- Emprise (lx,ly,w,h) + direction (défs. 16 directions de Factorio 2.0) -> image.
local RECT_OPS = {
  mirror_v = function(lx, ly, w, h, d) return -lx - w, ly, w, h, (16 - d) % 16 end,
  mirror_h = function(lx, ly, w, h, d) return lx, -ly - h, w, h, (8 - d) % 16 end,
  rot180   = function(lx, ly, w, h, d) return -lx - w, -ly - h, w, h, (d + 8) % 16 end,
  rot90    = function(lx, ly, w, h, d) return -ly - h, lx, h, w, (d + 4) % 16 end,
  rot270   = function(lx, ly, w, h, d) return ly, -lx - w, h, w, (d + 12) % 16 end,
}
local SYMMETRY_SETS = {
  none = {}, axial_v = { "mirror_v" }, axial_h = { "mirror_h" },
  axial_both = { "mirror_v", "mirror_h", "rot180" },
  radial = { "rot90", "rot180", "rot270" },
  partial = { "mirror_v" },
}

local function symmetrize_mask(g, m, sym, band)
  local ops = SYMMETRY_SETS[sym]
  if not ops or #ops == 0 then return end
  local snapshot = {}
  for i = 1, g.n do snapshot[i] = m[i] end
  for i = 1, g.n do
    if snapshot[i] == 1 then
      local x, y = gxy(g, i)
      for _, opn in ipairs(ops) do
        if sym ~= "partial" or (band and y >= band[1] and y <= band[2]) then
          local nx, ny = CELL_OPS[opn](x, y)
          put(g, m, nx, ny)
        end
      end
    end
  end
end

-- ============================================================================
-- 7. CATALOGUE AUTOMATIQUE DES PROTOTYPES
-- ============================================================================
local Catalog = {}

local function safe_read(obj, key)
  local ok, v = pcall(function() return obj[key] end)
  if ok then return v, true end
  return nil, false
end

local function pt_xy(p)
  if p == nil then return nil end
  return p.x or p[1], p.y or p[2]
end

local function read_box(b)
  if not b then return nil end
  local lt, rb = b.left_top or b[1], b.right_bottom or b[2]
  if not lt or not rb then return nil end
  local x1, y1 = pt_xy(lt); local x2, y2 = pt_xy(rb)
  if not (x1 and y1 and x2 and y2) then return nil end
  return x1, y1, x2, y2
end

local function surface_ok(proto)
  local conds, readable = safe_read(proto, "surface_conditions")
  if not readable then return false, "surface_conditions illisibles" end
  if conds == nil then return true end
  for _, c in ipairs(conds) do
    local v = CONFIG.space_surface_properties[c.property]
    if v == nil then return false, "propriété de surface inconnue: " .. tostring(c.property) end
    if c.min and v < c.min then return false, "surface_conditions (min " .. c.property .. ")" end
    if c.max and v > c.max then return false, "surface_conditions (max " .. c.property .. ")" end
  end
  return true
end

local function direction_values()
  local d = defines.direction
  return { d.north, d.east, d.south, d.west }
end

-- CollisionMask (runtime) -> ensemble {couche=true}, ou nil si illisible.
local function mask_layers(mask)
  if mask == nil then return nil end
  local layers, ok = safe_read(mask, "layers")
  if not ok or layers == nil then return nil end
  local set = {}
  for k, v in pairs(layers) do if v then set[k] = true end end
  return set
end

local function intersects(a, b)
  for k in pairs(a) do if b[k] then return true end end
  return false
end

-- tile_buildability_rules (runtime) -> règles normalisées, ou nil si illisibles.
-- Sémantique (doc officielle) : "area" relative au centre de l'entité ; chaque tuile recouverte doit
-- entrer en collision avec required_tiles (si présent) et ne doit PAS entrer en collision avec colliding_tiles.
local function parse_rules(rules)
  local out = {}
  for _, r in ipairs(rules) do
    local x1, y1, x2, y2 = read_box(safe_read(r, "area"))
    if not x1 then return nil end
    local req, col = safe_read(r, "required_tiles"), safe_read(r, "colliding_tiles")
    local rq, cl
    if req ~= nil then rq = mask_layers(req); if rq == nil then return nil end end
    if col ~= nil then cl = mask_layers(col); if cl == nil then return nil end end
    out[#out + 1] = { x1 = x1, y1 = y1, x2 = x2, y2 = y2, req = rq, col = cl }
  end
  return out
end

-- Évalue un prototype d'entité. Retourne (entry) ou (nil, raison).
local function evaluate_entity(name, proto, family, cat)
  if CONFIG.blacklist[name] then return nil, "liste noire" end
  if next(CONFIG.whitelist) ~= nil and not CONFIG.whitelist[name] then return nil, "hors liste blanche" end

  local flags = safe_read(proto, "flags")
  if type(flags) ~= "table" and type(flags) ~= "userdata" then
    -- flags illisibles : on ne peut pas confirmer "player-creation"
    return nil, "flags illisibles"
  end
  local pc = safe_read(flags, "player-creation")
  if not pc then return nil, "pas de flag player-creation" end
  if safe_read(flags, "not-blueprintable") then return nil, "not-blueprintable" end
  if safe_read(proto, "hidden") then return nil, "caché" end

  local w, h = safe_read(proto, "tile_width"), safe_read(proto, "tile_height")
  if not (w and h and w >= 1 and h >= 1) then return nil, "dimensions illisibles" end
  if w > CONFIG.max_entity_tiles or h > CONFIG.max_entity_tiles then return nil, "trop grand" end

  local x1, y1, x2, y2 = read_box(safe_read(proto, "collision_box"))
  if not x1 then return nil, "collision_box illisible" end
  if x2 - x1 <= 0 or y2 - y1 <= 0 then return nil, "collision_box vide" end
  local eps = 1e-6
  if x1 < -w / 2 - eps or x2 > w / 2 + eps or y1 < -h / 2 - eps or y2 > h / 2 + eps then
    return nil, "collision_box hors emprise tuiles"
  end

  local items = safe_read(proto, "items_to_place_this")
  if not items or #items == 0 then return nil, "non constructible (aucun item)" end

  local ok, why = surface_ok(proto)
  if not ok then return nil, why end

  -- Règles de tuiles (propulseurs, cargo bays...) : évaluées sur la grille abstraite (voir rules_ok).
  local rules, rok = safe_read(proto, "tile_buildability_rules")
  local parsed
  if rok and rules ~= nil and #rules > 0 then
    if not (cat.empty_layers and next(cat.tile_layers) ~= nil) then
      return nil, "règles de tuiles: couches de collision des tuiles illisibles"
    end
    parsed = parse_rules(rules)
    if not parsed then return nil, "tile_buildability_rules illisibles" end
  end

  local sd = safe_read(proto, "supports_direction")
  if parsed then sd = false end   -- règles évaluées pour l'orientation native uniquement
  local entry = {
    name = name, type = proto.type, family = family, w = w, h = h,
    supports_direction = sd and true or false,
    dirs = sd and direction_values() or { defines.direction.north },
    box = { x1, y1, x2, y2 },
  }
  if parsed then
    entry.rules = parsed
    -- L'entité peut déborder sur le vide seulement si son masque de collision n'entre pas en collision
    -- avec la tuile du vide (donnée native). Les entités sans règles exigent toujours une fondation.
    local ml = mask_layers(safe_read(proto, "collision_mask"))
    entry.overhang_ok = (ml ~= nil) and not intersects(ml, cat.empty_layers)
  end
  return entry
end

function Catalog.build(report)
  local cat = { by_family = {}, by_name = {}, rejected = {}, tiles = {}, counts = {} }
  local type_to_family = {}
  for fam, types in pairs(CONFIG.family_types) do
    for _, t in ipairs(types) do type_to_family[t] = fam end
    cat.by_family[fam] = {}
  end

  -- Tuiles : analyse de prototypes.tile, fondations disponibles et couches de collision.
  cat.tile_layers = {}
  local tnames = {}
  for name in pairs(prototypes.tile) do tnames[#tnames + 1] = name end
  table.sort(tnames)
  cat.counts.tiles_total = #tnames
  for _, tn in ipairs(CONFIG.foundation_tiles) do
    local tp = prototypes.tile[tn]
    if tp then
      local cbp = safe_read(tp, "can_be_part_of_blueprint")
      if cbp == false then
        Report.warn(report, "tuile " .. tn .. " non utilisable dans un blueprint")
      else
        cat.tiles[#cat.tiles + 1] = tn
        local l = mask_layers(safe_read(tp, "collision_mask"))
        if l then cat.tile_layers[tn] = l end
      end
    end
  end
  local et = prototypes.tile[CONFIG.empty_space_tile]
  cat.empty_layers = et and mask_layers(safe_read(et, "collision_mask")) or nil
  if not cat.empty_layers then
    Report.warn(report, "tuile du vide '" .. CONFIG.empty_space_tile .. "' illisible : les entités à règles de tuiles (propulseurs) sont exclues")
  end

  local names = {}
  for name in pairs(prototypes.entity) do names[#names + 1] = name end
  table.sort(names)
  cat.counts.entities_total = #names

  for _, name in ipairs(names) do
    local proto = prototypes.entity[name]
    local fam = CONFIG.name_to_family[name] or type_to_family[proto.type]
    if fam and cat.by_family[fam] then
      local entry, why = evaluate_entity(name, proto, fam, cat)
      if entry then
        cat.by_name[name] = entry
        local l = cat.by_family[fam]; l[#l + 1] = entry
      else
        cat.rejected[why] = (cat.rejected[why] or 0) + 1
        if fam == "thruster" then Report.note(report, "propulseur rejeté : " .. name .. " (" .. why .. ")") end
      end
    end
  end

  -- Hub : analysé séparément (jamais dans les familles).
  local hp = prototypes.entity[CONFIG.hub_entity]
  if hp then
    local hw, hh = safe_read(hp, "tile_width"), safe_read(hp, "tile_height")
    local hflags = safe_read(hp, "flags")
    cat.hub = { name = CONFIG.hub_entity, w = hw, h = hh,
                blueprintable = not (hflags and safe_read(hflags, "not-blueprintable")) }
  end

  for fam, l in pairs(cat.by_family) do cat.counts["family_" .. fam] = #l end
  return cat
end

-- ============================================================================
-- 8. IDENTITÉ ARCHITECTURALE
-- ============================================================================
local FAMILIES_BUILD = { "production", "storage", "technical", "defense", "cargo" }

local function make_identity(seed, rng)
  local id = { seed = seed }
  local styles = { "geometric", "organic", "industrial", "hybrid" }
  id.primary = rng.pick(styles)
  id.secondary = nil
  if rng.chance(0.4) then
    repeat id.secondary = rng.pick(styles) until id.secondary ~= id.primary
  end
  local w = { geometric = 0.1, organic = 0.1, industrial = 0.1 }
  local function add(style, amount)
    if style == "hybrid" then w.geometric = w.geometric + amount / 3; w.organic = w.organic + amount / 3; w.industrial = w.industrial + amount / 3
    else w[style] = w[style] + amount end
  end
  add(id.primary, 0.7)
  if id.secondary then add(id.secondary, 0.4) end
  local tot = w.geometric + w.organic + w.industrial
  for k, v in pairs(w) do w[k] = v / tot end
  id.mix = w
  id.angular = w.geometric + w.industrial * 0.8
  id.round = rng.chance(w.organic + 0.1)

  -- Archétype de forme
  local arch = {
    compact = 1 + w.geometric, long = 0.5 + w.industrial * 1.5, branching = 0.5 + w.organic * 1.5,
    irregular = 0.5 + w.organic * 2, radial = 0.5 + w.geometric + w.organic * 0.5,
    asymmetric = 0.7 + w.organic, multi_extension = 0.8 + w.industrial,
    corridors = 0.4 + w.industrial * 1.5 + w.geometric * 0.5, widened = 0.5 + w.industrial,
  }
  local akeys = sorted_keys(arch)
  id.archetype = rng.weighted(akeys, function(k) return arch[k] end)

  -- Vaisseaux et stations : archétypes à structure fonctionnelle (proue, coque, ailes, moteurs, rayons...)
  id.vessel = nil
  if rng.chance(CONFIG.vessel_bias) then
    local vk = { "frigate", "cruiser", "station_spoked", "station_truss" }
    local vw = { frigate = 0.8 + w.organic * 0.6, cruiser = 0.8 + w.industrial, station_spoked = 0.6 + w.geometric * 1.5,
                 station_truss = 0.6 + w.industrial + w.geometric * 0.5 }
    id.archetype = rng.weighted(vk, function(k) return vw[k] end)
    id.vessel = id.archetype
  end

  -- Symétrie
  local sym = {
    none = 0.6 + w.organic * 2, partial = 0.8, axial_v = 0.5 + w.geometric * 2,
    axial_h = 0.2 + w.geometric, axial_both = 0.2 + w.geometric * 1.5, radial = 0.2 + w.geometric,
  }
  if id.archetype == "radial" then sym.radial = sym.radial + 2 end
  local skeys = sorted_keys(sym)
  id.symmetry = rng.weighted(skeys, function(k) return sym[k] end)
  if id.vessel == "frigate" or id.vessel == "cruiser" then id.symmetry = "axial_v"
  elseif id.vessel then id.symmetry = "axial_both" end

  -- Dimensions
  local S = CONFIG.size
  id.W = rng.int(S.min_width, S.max_width)
  id.H = rng.int(S.min_height, S.max_height)
  if id.archetype == "long" then
    if rng.chance(0.5) then id.W = rng.int(S.min_width, floor((S.min_width + S.max_width) / 2)); id.H = S.max_height
    else id.H = rng.int(S.min_height, floor((S.min_height + S.max_height) / 2)); id.W = S.max_width end
  end
  id.W = clamp(id.W, 16, CONFIG.max_extent)
  id.H = clamp(id.H, 16, min(CONFIG.max_extent, CONFIG.max_north * 2))

  id.complexity = rng.float()
  id.density = lerp(CONFIG.density.min, CONFIG.density.max, rng.float())
  id.group_ratio = rng.range(0.3, 0.85)
  id.deco_level = rng.float()
  id.transport_level = rng.float()
  id.void_chance = rng.range(0, 0.22)
  if id.vessel then id.group_ratio = rng.range(0.7, 0.95); id.void_chance = 0 end
  id.bridge_width = rng.int(CONFIG.geometry.bridge_min_width, CONFIG.geometry.bridge_max_width)

  -- Biais de familles (fréquence des types de bâtiments)
  id.fam_bias = {}
  for _, f in ipairs(FAMILIES_BUILD) do id.fam_bias[f] = rng.range(0.3, 2.0) end
  id.fam_bias.production = id.fam_bias.production * (1 + w.industrial)
  id.fam_bias.storage = id.fam_bias.storage * (1 + w.geometric * 0.5)
  id.fam_bias.technical = id.fam_bias.technical * (1 + w.organic * 0.8)

  id.net_style = rng.pick({ "orthogonal", "organic", "branched", "hybrid" })
  id.periphery_style = rng.pick({ "walls", "lamps", "mixed", "bare" })
  if id.vessel then id.periphery_style = rng.pick({ "walls", "mixed" }) end
  id.name = string.format("%s%s / %s / %s", id.primary, id.secondary and ("+" .. id.secondary) or "", id.archetype, id.symmetry)
  return id
end

-- ============================================================================
-- 9. GÉOMÉTRIE : FORMES GÉNÉRALES
-- ============================================================================
local SHAPES = {}

function SHAPES.compact(c)
  local g, m, rng, hw, hh = c.g, c.m, c.rng, c.hw, c.hh
  local rx, ry = max(6, floor(hw * rng.range(0.55, 0.95))), max(6, floor(hh * rng.range(0.55, 0.95)))
  if c.round then fill_ellipse(g, m, 0, 0, rx, ry) else fill_rect(g, m, -rx, -ry, rx - 1, ry - 1) end
  for _ = 1, rng.int(0, 3) do
    local a = rng.range(0, TWO_PI)
    brush(g, m, floor(math.cos(a) * rx), floor(math.sin(a) * ry), rng.int(3, max(4, floor(min(rx, ry) * 0.5))), c.round)
    c.stats.extensions = c.stats.extensions + 1
  end
end

function SHAPES.long(c)
  local g, m, rng, hw, hh = c.g, c.m, c.rng, c.hw, c.hh
  local vertical = rng.chance(0.5)
  local L = vertical and hh or hw
  local T = rng.int(4, max(5, floor((vertical and hw or hh) * 0.6)))
  local off = rng.int(-floor(L * 0.3), floor(L * 0.3))
  if vertical then fill_rect(g, m, -T, -L + off, T - 1, L + off - 1) else fill_rect(g, m, -L + off, -T, L + off - 1, T - 1) end
  for _ = 1, rng.int(0, 4) do
    local p = rng.int(-L + 4, L - 4)
    local r = rng.int(T, T + 6)
    local px, py = vertical and 0 or p, vertical and p or 0
    if c.round then fill_ellipse(g, m, px, py, r, r) else fill_rect(g, m, px - r, py - r, px + r - 1, py + r - 1) end
    c.stats.extensions = c.stats.extensions + 1
  end
end

function SHAPES.branching(c)
  local g, m, rng, hw, hh = c.g, c.m, c.rng, c.hw, c.hh
  local ref = max(1, min(hw, hh))
  local function branch(x, y, ang, len, r, depth)
    local ex = clamp(x + floor(math.cos(ang) * len * hw / ref), -hw, hw - 1)
    local ey = clamp(y + floor(math.sin(ang) * len * hh / ref), -hh, hh - 1)
    draw_line(g, m, x, y, ex, ey, r, c.round)
    c.stats.extensions = c.stats.extensions + 1
    if depth < 2 then
      for _ = 1, rng.int(1, 3) do
        local t = rng.range(0.3, 1)
        branch(floor(x + (ex - x) * t), floor(y + (ey - y) * t), ang + rng.range(-1.4, 1.4),
               len * rng.range(0.3, 0.7), max(1, r - 1), depth + 1)
      end
    end
  end
  local arms = rng.int(3, 7)
  local r0 = rng.int(1, 3)
  for k = 1, arms do branch(0, 0, TWO_PI * k / arms + rng.range(-0.4, 0.4), ref * rng.range(0.6, 1), r0 + rng.int(0, 1), 0) end
  fill_ellipse(g, m, 0, 0, rng.int(5, 9), rng.int(5, 9))
end

function SHAPES.irregular(c)
  local g, m, rng, hw, hh = c.g, c.m, c.rng, c.hw, c.hh
  local n = rng.int(5, 11)
  for _ = 1, n do
    local px, py = rng.int(-hw + 4, hw - 4), rng.int(-hh + 4, hh - 4)
    local r = rng.int(4, max(5, floor(min(hw, hh) * 0.35)))
    local rx, ry = r * rng.range(0.7, 1.4), r * rng.range(0.7, 1.4)
    if c.round or rng.chance(0.4) then fill_ellipse(g, m, px, py, rx, ry)
    else fill_rect(g, m, floor(px - rx), floor(py - ry), floor(px + rx), floor(py + ry)) end
  end
  c.stats.extensions = c.stats.extensions + n - 1
end

function SHAPES.radial(c)
  local g, m, rng, hw, hh = c.g, c.m, c.rng, c.hw, c.hh
  local arms = rng.int(3, 8)
  local r = rng.int(1, 4)
  local off = rng.range(0, TWO_PI)
  fill_ellipse(g, m, 0, 0, rng.int(6, 12), rng.int(6, 12))
  for k = 1, arms do
    local a = off + TWO_PI * k / arms
    local len = rng.range(0.5, 1.0)
    local ex = clamp(floor(math.cos(a) * hw * len), -hw, hw - 1)
    local ey = clamp(floor(math.sin(a) * hh * len), -hh, hh - 1)
    draw_line(g, m, 0, 0, ex, ey, r, c.round)
    if rng.chance(0.5) then fill_ellipse(g, m, ex, ey, rng.int(3, 7), rng.int(3, 7)) end
    c.stats.extensions = c.stats.extensions + 1
  end
end

function SHAPES.asymmetric(c)
  local g, m, rng, hw, hh = c.g, c.m, c.rng, c.hw, c.hh
  local rx, ry = rng.int(6, max(7, floor(hw * 0.4))), rng.int(6, max(7, floor(hh * 0.4)))
  if c.round then fill_ellipse(g, m, 0, 0, rx, ry) else fill_rect(g, m, -rx, -ry, rx - 1, ry - 1) end
  local a = rng.range(0, TWO_PI)
  draw_line(g, m, 0, 0, clamp(floor(math.cos(a) * hw * 0.9), -hw, hw - 1), clamp(floor(math.sin(a) * hh * 0.9), -hh, hh - 1), rng.int(3, 9), c.round)
  local b = a + rng.range(2.0, 4.0)
  draw_line(g, m, 0, 0, floor(math.cos(b) * hw * 0.3), floor(math.sin(b) * hh * 0.3), rng.int(1, 3), c.round)
  c.stats.extensions = c.stats.extensions + 2
end

function SHAPES.multi_extension(c)
  local g, m, rng, hw, hh = c.g, c.m, c.rng, c.hw, c.hh
  local rx, ry = rng.int(6, max(7, floor(hw * 0.3))), rng.int(6, max(7, floor(hh * 0.3)))
  if c.round then fill_ellipse(g, m, 0, 0, rx, ry) else fill_rect(g, m, -rx, -ry, rx - 1, ry - 1) end
  local n = rng.int(2, 5)
  for _ = 1, n do
    local a = rng.range(0, TWO_PI)
    local dist = rng.range(0.55, 0.95)
    local px, py = floor(math.cos(a) * hw * dist), floor(math.sin(a) * hh * dist)
    local sx, sy = rng.int(4, 11), rng.int(4, 11)
    if c.round then fill_ellipse(g, m, px, py, sx, sy) else fill_rect(g, m, px - sx, py - sy, px + sx - 1, py + sy - 1) end
  end
  c.stats.extensions = c.stats.extensions + n
  c.stats.islands = c.stats.islands + n  -- reliées ensuite par des passerelles
end

function SHAPES.corridors(c)
  local g, m, rng, hw, hh = c.g, c.m, c.rng, c.hw, c.hh
  local nx, ny = rng.int(2, 4), rng.int(2, 4)
  local cw, ch = floor(2 * hw / nx), floor(2 * hh / ny)
  local rooms = {}
  for iy = 0, ny - 1 do
    for ix = 0, nx - 1 do
      if (ix == 0 and iy == 0) or rng.chance(0.75) then
        local cx, cy = -hw + ix * cw + floor(cw / 2), -hh + iy * ch + floor(ch / 2)
        local rw, rh = max(3, floor(cw * rng.range(0.4, 0.8) / 2)), max(3, floor(ch * rng.range(0.4, 0.8) / 2))
        fill_rect(g, m, cx - rw, cy - rh, cx + rw - 1, cy + rh - 1)
        rooms[#rooms + 1] = { x = cx, y = cy }
      end
    end
  end
  local width = rng.int(1, 4)
  for i = 2, #rooms do  -- arbre couvrant : chaque salle est reliée à une salle précédente
    local j = rng.int(1, i - 1)
    local a, b = rooms[i], rooms[j]
    local r = floor(width / 2)
    if rng.chance(0.5) then
      draw_line(g, m, a.x, a.y, b.x, a.y, r, false); draw_line(g, m, b.x, a.y, b.x, b.y, r, false)
    else
      draw_line(g, m, a.x, a.y, a.x, b.y, r, false); draw_line(g, m, a.x, b.y, b.x, b.y, r, false)
    end
  end
  c.stats.extensions = c.stats.extensions + #rooms
end

function SHAPES.widened(c)
  local g, m, rng, hw, hh = c.g, c.m, c.rng, c.hw, c.hh
  local vertical = rng.chance(0.5)
  local L = vertical and hh or hw
  local t = rng.int(1, 3)
  if vertical then draw_line(g, m, 0, -L, 0, L - 1, t, false) else draw_line(g, m, -L, 0, L - 1, 0, t, false) end
  local pos = -L + rng.int(3, 8)
  local pods = 0
  while pos < L - 4 and pods < 12 do
    local sz = rng.int(4, max(5, floor((vertical and hw or hh) * 0.7)))
    local sy = rng.int(3, 9)
    if vertical then
      if c.round then fill_ellipse(g, m, 0, pos, sz, sy) else fill_rect(g, m, -sz, pos - sy, sz - 1, pos + sy - 1) end
    else
      if c.round then fill_ellipse(g, m, pos, 0, sy, sz) else fill_rect(g, m, pos - sy, -sz, pos + sy - 1, sz - 1) end
    end
    pods = pods + 1
    pos = pos + sy * 2 + rng.int(3, 14)
  end
  c.stats.extensions = c.stats.extensions + pods
end

-- ---------------------------------------------------------------------------
-- Vaisseaux et stations. Les formes sont dessinées sur un seul côté puis symétrisées ;
-- elles fournissent aussi des "régions" fonctionnelles (proue, moteurs, ailes solaires, modules...)
-- qui deviennent les zones architecturales.
-- ---------------------------------------------------------------------------
local function make_ship(c, small)
  local g, m, rng, id = c.g, c.m, c.rng, c.identity
  local E = g.E
  local mw, mh = CONFIG.size.min_width, CONFIG.size.min_height
  local Ltot = clamp(max(id.W, id.H), max(40, mh), 2 * E - 28)
  if small then Ltot = clamp(floor(Ltot * 0.75), max(36, mh), 2 * E - 28) end
  local hwid = clamp(round(min(id.W, id.H) * rng.range(0.14, 0.24)), 5, 16)
  if small then hwid = clamp(hwid, 5, 9) end
  local yt = -floor(Ltot * 0.55)
  local ys = yt + Ltot - 1
  local bowfrac, curve = rng.range(0.28, 0.40), rng.range(0.55, 1.1)
  local flare = rng.int(-1, 2)
  local function hullhw(y)
    if y < yt or y > ys then return nil end
    local u = (y - yt) / (ys - yt)
    if u < bowfrac then return max(1, round(hwid * (u / bowfrac) ^ curve)) end
    if u > 0.88 then return max(2, hwid + flare) end
    return hwid
  end
  for y = yt, ys do local h = hullhw(y); fill_rect(g, m, -h, y, h - 1, y) end

  -- ailes en flèche
  local nw = small and rng.int(0, 1) or rng.int(1, 2)
  if nw == 0 and 2 * hwid < mw then nw = 1 end
  for k = 1, nw do
    local wa = yt + floor(Ltot * rng.range(0.38, 0.5)) + (k - 1) * floor(Ltot * 0.2)
    local wb = wa + floor(Ltot * rng.range(0.14, 0.24))
    local span = rng.int(6, 18)
    if k == 1 and 2 * (hwid + span) < mw then span = ceil(mw / 2) - hwid + 1 end
    local sweep, chord = rng.int(0, 12), rng.int(3, 6)
    fill_poly(g, m, { { hwid - 2, wa }, { hwid - 2, wb }, { hwid + span, wb + sweep }, { hwid + span, wb + sweep - chord } })
    c.stats.extensions = c.stats.extensions + 1
  end

  -- nacelles moteurs au sud
  local engines = rng.int(1, 3)
  local ew = rng.int(3, 6)
  local room = max(0, E - 2 - ys)
  local th = c.thruster
  if th then
    -- nacelles exactement aussi larges que le propulseur, toutes avec le même bord sud (plat),
    -- pour que les règles de tuiles du propulseur puissent être satisfaites.
    local tw, thh = th.w, th.h
    local el = min(room, thh + rng.int(1, 5))
    local x0 = rng.int(0, 2)
    for _ = 1, engines do
      fill_rect(g, m, x0, ys - 1, x0 + tw - 1, ys + el)
      c.stats.extensions = c.stats.extensions + 1
      x0 = x0 + tw + rng.int(0, 2)
    end
    if tw % 2 == 0 and rng.chance(0.5) then  -- nacelle centrale (symétrique seulement si largeur paire)
      fill_rect(g, m, -tw / 2, ys - 1, tw / 2 - 1, ys + el)
      c.stats.extensions = c.stats.extensions + 1
    end
  else
    if rng.chance(0.55) then
      local hwe = max(2, floor(ew / 2) + 1)
      fill_rect(g, m, -hwe, ys - 1, hwe - 1, ys + min(room, rng.int(5, 12)))
      c.stats.extensions = c.stats.extensions + 1
    end
    for i = 1, engines do
      local xc = round(hwid * (0.35 + 0.6 * (i - 1) / max(1, engines)))
      local e2 = floor(ew / 2)
      fill_rect(g, m, max(0, xc - e2), ys - 1, xc + e2, ys + min(room, max(3, rng.int(5, 12) + rng.int(-2, 3))))
      c.stats.extensions = c.stats.extensions + 1
    end
  end

  local bow_end = yt + floor(Ltot * 0.27)
  local eng_start = ys - floor(Ltot * 0.16)
  c.vessel = {
    kind = small and "frigate" or "cruiser", conduit_v = true,
    regions = {
      { type = "bow", test = function(x, y) return y < bow_end end },
      { type = "engine", test = function(x, y) return y > eng_start end },
      { type = "solar", test = function(x, y) local h = hullhw(y); return h == nil or fold(x) >= h + 1 end },
      { type = "midship", test = function() return true end },
    },
  }
end
function SHAPES.frigate(c) make_ship(c, true) end
function SHAPES.cruiser(c) make_ship(c, false) end

function SHAPES.station_spoked(c)
  local g, m, rng, id = c.g, c.m, c.rng, c.identity
  local E = g.E
  local rx = clamp(floor(id.W / 2), 18, E - 14)
  local ry = clamp(floor(id.H / 2), 18, E - 14)
  local rc = rng.int(6, 9)
  local a = rng.int(1, 3)
  fill_rect(g, m, 0, 0, rc - 1, rc - 1)                     -- noyau
  fill_rect(g, m, 0, 0, rx, a - 1)                           -- rayon horizontal
  fill_rect(g, m, 0, 0, a - 1, ry)                           -- rayon vertical
  local rp = rng.int(4, 7)
  local rnd = c.round
  local pods = { { rx, 0 }, { 0, ry } }
  local ph = rng.int(3, 4)
  local sl = rng.int(8, 16)
  local diag = rng.chance(0.5)
  if diag then
    local d = floor(min(rx, ry) * 0.62)
    draw_line(g, m, 0, 0, d, d, a, false)
    pods[#pods + 1] = { d, d }
  end
  for _, p in ipairs(pods) do
    if rnd then fill_ellipse(g, m, p[1], p[2], rp, rp) else fill_rect(g, m, p[1] - rp, p[2] - rp, p[1] + rp - 1, p[2] + rp - 1) end
  end
  -- ailes solaires : dalles perpendiculaires aux rayons, collées aux modules d'extrémité
  local ylim, xlim = E - 3, E - 3
  local sy1 = min(ylim, rp - 1 + sl)
  fill_rect(g, m, rx - ph, rp - 1, rx + ph, sy1)             -- dalle verticale au bout du rayon horizontal
  local sx1 = min(xlim, rp - 1 + sl)
  fill_rect(g, m, rp - 1, ry - ph, sx1, ry + ph)             -- dalle horizontale au bout du rayon vertical
  c.stats.extensions = c.stats.extensions + #pods * 2

  local ptypes = rng.shuffle({ "industrial", "storage", "technical", "defense" })
  local regions = {
    { type = "solar", test = function(x, y)
        local fx, fy = fold(x), fold(y)
        return (fx >= rx - ph and fx <= rx + ph and fy >= rp and fy <= sy1) or (fy >= ry - ph and fy <= ry + ph and fx >= rp and fx <= sx1)
      end },
  }
  for k, p in ipairs(pods) do
    local px, py, t = p[1], p[2], ptypes[((k - 1) % #ptypes) + 1]
    regions[#regions + 1] = { type = t, test = function(x, y)
      local fx, fy = fold(x), fold(y)
      if rnd then return (fx - px) ^ 2 + (fy - py) ^ 2 <= (rp + 0.5) ^ 2 end
      return abs(fx - px) <= rp and abs(fy - py) <= rp
    end }
  end
  regions[#regions + 1] = { type = "spine", test = function() return true end }
  c.vessel = { kind = "station_spoked", conduit_v = true, conduit_h = true, regions = regions }
end

function SHAPES.station_truss(c)
  local g, m, rng, id = c.g, c.m, c.rng, c.identity
  local E = g.E
  local Lt = clamp(floor(max(id.W, id.H) / 2), 22, E - 10)
  local t = rng.int(1, 2)
  local rc = rng.int(6, 9)
  fill_rect(g, m, 0, 0, rc - 1, rc - 1)
  fill_rect(g, m, 0, 0, t - 1, Lt)                            -- poutre centrale
  local regions = {}
  local nb = rng.int(1, 3)
  local solar_tests, pod_defs = {}, {}
  local ph = rng.int(3, 5)
  for k = 1, nb do
    local yk = floor(Lt * k / (nb + 0.6))
    if yk >= rc + 3 then
      local Xk = rng.int(12, min(E - 8, 32))
      fill_rect(g, m, 0, yk, Xk, yk + 1)                      -- traverse
      local sl = rng.int(5, 10)
      local y0s, y1s = max(0, yk - sl), min(E - 3, yk + sl)
      fill_rect(g, m, Xk - ph, y0s, Xk + ph, y1s)             -- réseau de panneaux solaires
      solar_tests[#solar_tests + 1] = { Xk - ph, Xk + ph, y0s, y1s }
      c.stats.extensions = c.stats.extensions + 1
    end
  end
  -- modules pressurisés le long de la poutre
  local ptypes = rng.shuffle({ "industrial", "storage", "technical", "defense" })
  local y = rc + 2 + rng.int(0, 4)
  local k = 0
  while y < Lt - 6 and k < 6 do
    local pw, phh = rng.int(5, 9), rng.int(5, 9)
    fill_rect(g, m, 0, y, pw, y + phh - 1)
    pod_defs[#pod_defs + 1] = { t + 0, pw, y, y + phh - 1, ptypes[(k % #ptypes) + 1] }
    k = k + 1
    y = y + phh + rng.int(2, 6)
  end
  fill_ellipse(g, m, 0, Lt, rng.int(4, 7), rng.int(4, 7))     -- module d'extrémité
  c.stats.extensions = c.stats.extensions + #pod_defs + 1
  regions[1] = { type = "solar", test = function(x, yy)
    local fx, fy = fold(x), fold(yy)
    for _, s in ipairs(solar_tests) do if fx >= s[1] and fx <= s[2] and fy >= s[3] and fy <= s[4] then return true end end
    return false
  end }
  for _, pd in ipairs(pod_defs) do
    regions[#regions + 1] = { type = pd[5], test = function(x, yy)
      local fx, fy = fold(x), fold(yy)
      return fx >= pd[1] and fx <= pd[2] and fy >= pd[3] and fy <= pd[4]
    end }
  end
  regions[#regions + 1] = { type = "defense", test = function(x, yy) return fold(yy) >= Lt - 3 end }
  regions[#regions + 1] = { type = "spine", test = function() return true end }
  c.vessel = { kind = "station_truss", conduit_v = true, regions = regions }
end

-- Contours : lissage organique, érosion par bruit, encoches, excroissances.
local function boundary_cells(g, m)
  local list = {}
  for i = 1, g.n do
    if m[i] == 1 then
      local x, y = gxy(g, i)
      for k = 1, 4 do
        local nx, ny = x + N4[k][1], y + N4[k][2]
        if inb(g, nx, ny) and m[gidx(g, nx, ny)] == 0 then list[#list + 1] = { x, y, N4[k][1], N4[k][2] }; break end
      end
    end
  end
  return list
end

local function apply_contour(c, identity)
  local g, m, rng = c.g, c.m, c.rng
  local cx = identity.complexity
  local org = identity.mix.organic
  -- lissage (organique)
  if org > 0.3 then
    for _ = 1, rng.int(1, 2) do
      local copy = {}
      for i = 1, g.n do copy[i] = m[i] end
      for y = g.y0 + 1, g.y1 - 1 do
        for x = g.x0 + 1, g.x1 - 1 do
          local cnt = 0
          for dy = -1, 1 do for dx = -1, 1 do if (dx ~= 0 or dy ~= 0) and copy[gidx(g, x + dx, y + dy)] == 1 then cnt = cnt + 1 end end end
          local i = gidx(g, x, y)
          if cnt >= 6 then m[i] = 1 elseif cnt <= 2 then m[i] = 0 end
        end
      end
    end
  end
  -- érosion par bruit
  if cx > 0.25 and org > 0.2 then
    local ns = c.noise_seed
    for _, b in ipairs(boundary_cells(g, m)) do
      if vnoise(b[1], b[2], 5, ns) < cx * 0.45 then m[gidx(g, b[1], b[2])] = 0 end
    end
  end
  -- encoches rectangulaires
  local bc = boundary_cells(g, m)
  if #bc > 0 then
    for _ = 1, floor(cx * 6 * (0.4 + identity.angular)) do
      local b = bc[rng.int(1, #bc)]
      local L, hwid = rng.int(2, 8), rng.int(1, 3)
      for l = 0, L - 1 do
        for t = -hwid, hwid do
          local x = b[1] - b[3] * l + (-b[4]) * t
          local y = b[2] - b[4] * l + b[3] * t
          if inb(g, x, y) then m[gidx(g, x, y)] = 0 end
        end
      end
    end
    -- excroissances
    bc = boundary_cells(g, m)
    for _ = 1, floor(cx * 8) do
      if #bc == 0 then break end
      local b = bc[rng.int(1, #bc)]
      local L, hwid = rng.int(2, 8), rng.int(0, 2)
      for l = 1, L do
        for t = -hwid, hwid do
          put(g, m, b[1] + b[3] * l + (-b[4]) * t, b[2] + b[4] * l + b[3] * t)
        end
      end
      c.stats.extensions = c.stats.extensions + 1
    end
  end
end

-- Passerelles : relie chaque composante détachée au noyau (largeur choisie par la seed).
local function carve_path(g, m, rng, ax, ay, bx, by, bw, organic)
  local r = floor(bw / 2)
  local cx, cy = ax, ay
  local guard = 0
  local function stamp() fill_rect(g, m, cx - r, cy - r, cx - r + bw - 1, cy - r + bw - 1) end
  stamp()
  while (cx ~= bx or cy ~= by) and guard < 2000 do
    guard = guard + 1
    local dx, dy = bx - cx, by - cy
    local sx = dx > 0 and 1 or (dx < 0 and -1 or 0)
    local sy = dy > 0 and 1 or (dy < 0 and -1 or 0)
    local moveX
    if organic then
      if sx == 0 then moveX = false elseif sy == 0 then moveX = true else moveX = rng.float() < abs(dx) / (abs(dx) + abs(dy)) end
      if rng.chance(0.15) then  -- petit écart latéral
        if moveX and sy == 0 then cy = clamp(cy + rng.pick({ -1, 1 }), g.y0, g.y1)
        elseif not moveX and sx == 0 then cx = clamp(cx + rng.pick({ -1, 1 }), g.x0, g.x1) end
        stamp()
      end
    else
      -- géométrique : trajet orthogonal, on réduit d'abord l'écart le plus grand
      if sx == 0 then moveX = false elseif sy == 0 then moveX = true else moveX = (abs(dx) >= abs(dy)) end
    end
    if moveX then cx = cx + sx else cy = cy + sy end
    stamp()
  end
end

local function bridge_components(c, hub_idx, bridge_w, organic)
  local g, m, rng = c.g, c.m, c.rng
  local bridges = 0
  for _ = 1, CONFIG.limits.bridge_rounds do
    local labels, comps = components(g, m)
    if #comps <= 1 then return bridges end
    local main = labels[hub_idx]
    -- échantillon du noyau
    local msample = {}
    local mlist = comps[main]
    local stride = max(1, floor(#mlist / 700))
    for k = 1, #mlist, stride do msample[#msample + 1] = mlist[k] end
    for id, list in ipairs(comps) do
      if id ~= main then
        local best, bi, bj = math.huge, nil, nil
        local cs = max(1, floor(#list / 150))
        for k = 1, #list, cs do
          local x, y = gxy(g, list[k])
          for _, mi in ipairs(msample) do
            local x2, y2 = gxy(g, mi)
            local d = abs(x - x2) + abs(y - y2)
            if d < best then best, bi, bj = d, list[k], mi end
          end
        end
        if bi then
          local x, y = gxy(g, bi); local x2, y2 = gxy(g, bj)
          carve_path(g, m, rng, x, y, x2, y2, bridge_w, organic)
          bridges = bridges + 1
          for k = 1, #list, cs do msample[#msample + 1] = list[k] end
        end
      end
    end
  end
  return bridges
end

-- Épaissit les cellules appartenant à une bande plus fine que la largeur minimale.
local function thicken_narrow(g, m, minw)
  if minw <= 1 then return 0 end
  local hr, vr = layer(g, 0), layer(g, 0)
  for y = g.y0, g.y1 do
    local x = g.x0
    while x <= g.x1 do
      if m[gidx(g, x, y)] == 1 then
        local s = x
        while x <= g.x1 and m[gidx(g, x, y)] == 1 do x = x + 1 end
        for xx = s, x - 1 do hr[gidx(g, xx, y)] = x - s end
      else x = x + 1 end
    end
  end
  for x = g.x0, g.x1 do
    local y = g.y0
    while y <= g.y1 do
      if m[gidx(g, x, y)] == 1 then
        local s = y
        while y <= g.y1 and m[gidx(g, x, y)] == 1 do y = y + 1 end
        for yy = s, y - 1 do vr[gidx(g, x, yy)] = y - s end
      else y = y + 1 end
    end
  end
  local todo = {}
  for i = 1, g.n do
    if m[i] == 1 and (hr[i] < minw or vr[i] < minw) then todo[#todo + 1] = { i, hr[i] < minw, vr[i] < minw } end
  end
  for _, t in ipairs(todo) do
    local x, y = gxy(g, t[1])
    if t[2] then for d = 1, minw - 1 do put(g, m, x + d, y); put(g, m, x - d, y) end end
    if t[3] then for d = 1, minw - 1 do put(g, m, x, y + d); put(g, m, x, y - d) end end
  end
  return #todo
end

-- Génère le masque de fondation complet. Retourne found (0/1), stats.
local function build_foundation(S, hub_w, hub_h)
  local cfg, id, rep = CONFIG, S.identity, S.report
  local E = min(floor(cfg.max_extent / 2), cfg.max_north)
  local g = new_grid(E)
  S.g = g
  local hwh, hhh = hub_w / 2, hub_h / 2
  local core = { -hwh - 1, -hhh - 1, hwh, hhh }   -- 10x10 pour un hub 8x8 (fondation de départ native)
  local hub_idx = gidx(g, 0, 0)

  local m, lastc
  local stats = { extensions = 0, islands = 0, bridges = 0, holes_filled = 0, narrow_fixed = 0, attempts = 0 }

  for attempt = 1, cfg.limits.shape_attempts do
    stats.attempts = attempt
    stats.extensions, stats.islands, stats.bridges, stats.holes_filled, stats.narrow_fixed = 0, 0, 0, 0, 0
    local rng = Rng.new(S.seed, "shape", attempt)
    m = layer(g, 0)
    local c = { g = g, m = m, rng = rng, identity = id, hw = floor(id.W / 2), hh = floor(id.H / 2), round = id.round, stats = stats, thruster = S.thruster,
                noise_seed = derive_seed(S.seed, "noise", attempt) % 1000003 }
    c.hw = clamp(c.hw, 8, E); c.hh = clamp(c.hh, 8, E)

    lastc = c
    if cfg.modules.foundations then
      SHAPES[id.archetype](c)
      if not c.vessel then apply_contour(c, id) end
    end
    -- noyau obligatoire
    fill_rect(g, m, core[1], core[2], core[3], core[4])

    local band
    if id.symmetry == "partial" then
      local a = rng.int(-c.hh, 0); band = { a, a + rng.int(floor(c.hh * 0.5), c.hh * 2) }
    end
    local organic = id.mix.organic > id.angular * 0.7
    -- boucle de correction : symétrie -> passerelles -> trous -> épaisseur
    for _ = 1, cfg.limits.hole_rounds do
      symmetrize_mask(g, m, id.symmetry, band)
      fill_rect(g, m, core[1], core[2], core[3], core[4])
      local bw = max(id.bridge_width, cfg.min_passage_width)
      stats.bridges = stats.bridges + bridge_components(c, hub_idx, bw, organic)
      stats.holes_filled = stats.holes_filled + fill_holes(g, m)
      stats.narrow_fixed = stats.narrow_fixed + thicken_narrow(g, m, cfg.min_passage_width)
      stats.holes_filled = stats.holes_filled + fill_holes(g, m)
      local _, comps = components(g, m)
      if #comps == 1 and #find_holes(g, m) == 0 then break end
    end

    -- dimensions obtenues
    local x0, y0, x1, y1 = math.huge, math.huge, -math.huge, -math.huge
    local count = 0
    for i = 1, g.n do
      if m[i] == 1 then
        count = count + 1
        local x, y = gxy(g, i)
        if x < x0 then x0 = x end; if x > x1 then x1 = x end
        if y < y0 then y0 = y end; if y > y1 then y1 = y end
      end
    end
    stats.bbox = { x0, y0, x1, y1 }
    stats.width, stats.height, stats.count = x1 - x0 + 1, y1 - y0 + 1, count
    local ok_size = stats.width >= cfg.size.min_width and stats.height >= cfg.size.min_height
    if not cfg.modules.foundations then ok_size = true end
    if ok_size or attempt == cfg.limits.shape_attempts then
      if not ok_size then Report.warn(rep, "dimensions minimales non atteintes après " .. attempt .. " tentatives de forme") end
      break
    end
    Report.note(rep, "forme trop petite (" .. stats.width .. "x" .. stats.height .. "), nouvelle tentative déterministe")
  end
  S.found = m
  S.vessel = lastc and lastc.vessel or nil
  S.shape_stats = stats
end

-- ============================================================================
-- 10. ÉTAT DE PLACEMENT, COLLISIONS ABSTRAITES, SYMÉTRIE
-- ============================================================================
local function dims(entry, dir)
  if entry.supports_direction and (dir == defines.direction.east or dir == defines.direction.west) then
    return entry.h, entry.w
  end
  return entry.w, entry.h
end

-- Évalue les tile_buildability_rules natives d'une entité à l'emplacement (lx,ly,w,h) sur la grille abstraite.
-- Une tuile "fondation" porte les couches de collision de la tuile de fondation ; toute autre
-- cellule (y compris hors grille) porte celles de la tuile du vide.
local function rules_ok(S, entry, lx, ly, w, h)
  local rules = entry.rules
  if not rules then return true end
  local fl, el = S.tile_layers and S.tile_layers.foundation, S.tile_layers and S.tile_layers.empty
  if not (fl and el) then return false end
  local g = S.g
  local cx, cy = lx + w / 2, ly + h / 2
  local eps = 1e-6
  for _, r in ipairs(rules) do
    local xa, xb = floor(cx + r.x1 + eps), ceil(cx + r.x2 - eps) - 1
    local ya, yb = floor(cy + r.y1 + eps), ceil(cy + r.y2 - eps) - 1
    for y = ya, yb do
      for x = xa, xb do
        local layers = (inb(g, x, y) and S.found[gidx(g, x, y)] == 1) and fl or el
        if r.req and not intersects(layers, r.req) then return false end
        if r.col and intersects(layers, r.col) then return false end
      end
    end
  end
  return true
end

local function fits(S, lx, ly, w, h, zid, allow_resv, entry)
  local g = S.g
  S.fit_calls = S.fit_calls + 1
  if lx < g.x0 or ly < g.y0 or lx + w - 1 > g.x1 or ly + h - 1 > g.y1 then return false end
  local found, occ, zone, resv = S.found, S.occ, S.zone, S.resv
  local overhang = entry and entry.overhang_ok
  for y = ly, ly + h - 1 do
    local base = (y - g.y0) * g.w - g.x0 + 1
    for x = lx, lx + w - 1 do
      local i = base + x
      if (found[i] ~= 1 and not overhang) or occ[i] ~= 0 then return false end
      if zid and zone[i] ~= zid then return false end
      if resv[i] and not allow_resv then return false end
    end
  end
  if entry and entry.rules and not rules_ok(S, entry, lx, ly, w, h) then return false end
  return true
end

local function budget_left(S) return S.fit_calls < CONFIG.limits.placement_budget end

local function commit_entity(S, entry, lx, ly, dir, w, h, meta)
  local g = S.g
  local e = { id = #S.entities + 1, entry = entry, name = entry.name, family = entry.family,
              lx = lx, ly = ly, w = w, h = h, dir = dir, x = lx + w / 2, y = ly + h / 2,
              group = meta and meta.group, zone = meta and meta.zone, role = meta and meta.role }
  S.entities[e.id] = e
  for y = ly, ly + h - 1 do
    for x = lx, lx + w - 1 do S.occ[gidx(g, x, y)] = e.id end
  end
  if meta and meta.zone_obj and not meta.network then meta.zone_obj.used = meta.zone_obj.used + w * h end
  S.counts_by_family[entry.family] = (S.counts_by_family[entry.family] or 0) + 1
  return e
end

-- Images symétriques d'un ensemble de slots {entry,lx,ly,dir} (retourne nil si invalide).
local function transform_slots(slots, opn)
  local out = {}
  for k, s in ipairs(slots) do
    local w, h = dims(s.entry, s.dir)
    local fn = RECT_OPS[opn]
    local lx, ly, nw, nh, nd = fn(s.lx, s.ly, w, h, s.dir)
    if not s.entry.supports_direction then
      if nw ~= w or nh ~= h then return nil end
      nd = defines.direction.north
    end
    out[k] = { entry = s.entry, lx = lx, ly = ly, dir = nd }
  end
  return out
end

-- Tente de placer un jeu de slots (absolus) + leurs images symétriques. Retourne la liste des entités créées.
local function try_commit_slots(S, rng, slots, meta, use_symmetry)
  local sets = { slots }
  local sym = S.identity.symmetry
  if use_symmetry and sym ~= "none" then
    for _, opn in ipairs(SYMMETRY_SETS[sym]) do
      local t = transform_slots(slots, opn)
      if t then sets[#sets + 1] = t end
    end
  end
  local function validate_sets(list)
    local temp = {}
    local g = S.g
    for _, set in ipairs(list) do
      for _, s in ipairs(set) do
        local w, h = dims(s.entry, s.dir)
        if not budget_left(S) then return false end
        if not fits(S, s.lx, s.ly, w, h, meta.zone, meta.allow_resv, s.entry) then return false end
        for y = s.ly, s.ly + h - 1 do
          for x = s.lx, s.lx + w - 1 do
            local i = gidx(g, x, y)
            if temp[i] then return false end
            temp[i] = true
          end
        end
      end
    end
    return true
  end
  local chosen
  if #sets > 1 and validate_sets(sets) then chosen = sets
  elseif validate_sets({ slots }) then
    chosen = { slots }
    if #sets > 1 then Report.bump(S.report, "symmetry_fallbacks") end
  else return nil end
  local made = {}
  for _, set in ipairs(chosen) do
    for _, s in ipairs(set) do
      local w, h = dims(s.entry, s.dir)
      made[#made + 1] = commit_entity(S, s.entry, s.lx, s.ly, s.dir, w, h, meta)
    end
  end
  return made
end

-- ============================================================================
-- 11. ZONES ARCHITECTURALES
-- ============================================================================
local ZONE_TYPES = {
  industrial = { fam = { production = 6, technical = 2, storage = 1 }, density = 1.0, groups = { "row", "comb", "block" } },
  storage    = { fam = { storage = 7, technical = 1 }, density = 0.9, groups = { "block", "row", "cluster" } },
  technical  = { fam = { technical = 6, production = 1, storage = 1 }, density = 0.8, groups = { "cluster", "row", "block" } },
  defense    = { fam = { defense = 8, technical = 1 }, density = 0.55, groups = { "perimeter", "row" } },
  transport  = { fam = { storage = 1, technical = 1 }, density = 0.3, groups = { "row" } },
  outpost    = { fam = { technical = 2, storage = 2, defense = 2, production = 1 }, density = 0.4, groups = { "cluster", "row" } },
  cargo      = { fam = { cargo = 8, storage = 2 }, density = 0.7, groups = { "block", "row" } },
  void       = { fam = {}, density = 0, groups = {} },
  -- zones propres aux vaisseaux / stations
  bow     = { fam = { defense = 4, technical = 3 }, density = 0.6, groups = { "perimeter", "cluster", "row" } },
  engine  = { fam = { production = 4, technical = 3, storage = 2 }, density = 0.85, groups = { "comb", "block", "row" } },
  midship = { fam = { storage = 5, technical = 2, production = 1 }, density = 0.8, groups = { "block", "row", "cluster" } },
  solar   = { fam = { technical = 1 }, density = 0.9, groups = { "block", "row" }, prefer = { ["solar-panel"] = true, ["accumulator"] = true } },
  spine   = { fam = { technical = 1, storage = 1 }, density = 0.25, groups = { "row" } },
}

local function build_zones(S)
  local g, found, id = S.g, S.found, S.identity
  local rng = Rng.new(S.seed, "zones")
  S.edge = edge_distance(g, found)
  S.zone = layer(g, 0)
  S.zones = {}
  local ring = CONFIG.geometry.hub_ring
  local hw, hh = S.hub_w / 2, S.hub_h / 2
  local hub_zone = { id = 1, type = "cargo", cells = {}, used = 0, ztype = ZONE_TYPES.cargo }
  S.zones[1] = hub_zone
  local pool = {}
  for i = 1, g.n do
    if found[i] == 1 then
      local x, y = gxy(g, i)
      if x >= -hw - ring and x <= hw + ring - 1 and y >= -hh - ring and y <= hh + ring - 1 then
        S.zone[i] = 1; hub_zone.cells[#hub_zone.cells + 1] = i
      else pool[#pool + 1] = i end
    end
  end
  local K = 0
  if S.vessel then
    local regions = S.vessel.regions
    for k, reg in ipairs(regions) do S.zones[k + 1] = { id = k + 1, cells = {}, used = 0, type = reg.type } end
    for _, i in ipairs(pool) do
      local x, y = gxy(g, i)
      for k, reg in ipairs(regions) do
        if reg.test(x, y) then
          S.zone[i] = k + 1
          local zc = S.zones[k + 1].cells; zc[#zc + 1] = i
          break
        end
      end
    end
  else
  if #pool > 0 then
    K = clamp(round(sqrt(#pool) / rng.range(5, 9)), CONFIG.geometry.zone_min, CONFIG.geometry.zone_max)
    K = min(K, #pool)
  end
  -- semis par échantillonnage du point le plus éloigné
  local seeds = {}
  for k = 1, K do
    local best, bi = -1, nil
    for _ = 1, (k == 1) and 1 or 24 do
      local cand = pool[rng.int(1, #pool)]
      local cx, cy = gxy(g, cand)
      local dmin = math.huge
      for _, s in ipairs(seeds) do dmin = min(dmin, abs(cx - s.x) + abs(cy - s.y)) end
      if dmin > best then best, bi = dmin, cand end
    end
    local x, y = gxy(g, bi)
    seeds[k] = { x = x, y = y, wt = rng.range(0.8, 1.3) }
  end
  for k = 1, K do
    S.zones[k + 1] = { id = k + 1, cells = {}, used = 0 }
  end
  local cheb = id.angular > 0.5
  for _, i in ipairs(pool) do
    local x, y = gxy(g, i)
    local best, bk = math.huge, 1
    for k, s in ipairs(seeds) do
      local dx, dy = abs(x - s.x), abs(y - s.y)
      local d = cheb and (max(dx, dy) + 0.3 * min(dx, dy)) or sqrt(dx * dx + dy * dy)
      d = d / s.wt
      if d < best then best, bk = d, k end
    end
    S.zone[i] = bk + 1
    local z = S.zones[bk + 1].cells; z[#z + 1] = i
  end

  -- types de zones pondérés par l'identité
  local mix = id.mix
  local tw = {
    industrial = 1 + mix.industrial * 2, storage = 1 + mix.geometric, technical = 1 + mix.organic,
    transport = 0.5 + mix.industrial * 0.5, outpost = 0.7 + mix.organic,
  }
  local tkeys = { "industrial", "storage", "technical", "transport", "outpost" }
  for k = 2, #S.zones do
    local z = S.zones[k]
    if rng.chance(id.void_chance) then z.type = "void"
    else z.type = rng.weighted(tkeys, function(t) return tw[t] end) end
  end
  -- zone défensive : la plus périphérique
  if CONFIG.modules.defenses and #S.zones > 2 then
    local bestz, bestm = nil, math.huge
    for k = 2, #S.zones do
      local z = S.zones[k]
      local sum = 0
      for _, i in ipairs(z.cells) do sum = sum + S.edge[i] end
      local mean = #z.cells > 0 and sum / #z.cells or math.huge
      if mean < bestm then bestm, bestz = mean, z end
    end
    if bestz then bestz.type = "defense" end
  end
  end -- fin du découpage non-vaisseau
  for k = 1, #S.zones do
    local z = S.zones[k]
    z.ztype = ZONE_TYPES[z.type]
    z.target = clamp(id.density * z.ztype.density * rng.range(0.7, 1.3), 0, 0.85)
  end
  Report.bump(S.report, "zones", #S.zones)
end

-- ============================================================================
-- 12. SÉLECTION DE PROTOTYPES / FAMILLES
-- ============================================================================
local MODULE_OF_FAMILY = { production = "buildings", storage = "buildings", technical = "buildings",
                           defense = "defenses", cargo = "cargo" }

local function family_enabled(fam)
  local mod = MODULE_OF_FAMILY[fam]
  return mod ~= nil and CONFIG.modules[mod]
end

local function proto_bias(S, name)
  local b = S.bias[name]
  if not b then b = 0.15 + 1.85 * hash01(hash_string(name) % 100003, S.seed % 99991, 17); S.bias[name] = b end
  return b
end

local function pick_entry(S, rng, family, max_side, prefer)
  local list = S.catalog.by_family[family]
  if not list or #list == 0 then return nil end
  local cand = {}
  for _, e in ipairs(list) do if max(e.w, e.h) <= max_side then cand[#cand + 1] = e end end
  if prefer then
    local pc = {}
    for _, e in ipairs(cand) do if prefer[e.type] then pc[#pc + 1] = e end end
    if #pc > 0 then cand = pc end
  end
  if #cand == 0 then return nil end
  return rng.weighted(cand, function(e) return proto_bias(S, e.name) end)
end

local function pick_family(S, rng, zone)
  local fams = {}
  for f, w in pairs(zone.ztype.fam) do
    if family_enabled(f) and S.catalog.by_family[f] and #S.catalog.by_family[f] > 0 then fams[#fams + 1] = f end
  end
  table.sort(fams)
  return rng.weighted(fams, function(f) return zone.ztype.fam[f] * (S.identity.fam_bias[f] or 1) end)
end

-- Conduits (quille) : colonnes/rangées centrales réservées avant les bâtiments,
-- remplies ensuite par un tapis (axe 0) et un tuyau (axe -1).
local function reserve_conduits(S)
  local v = S.vessel
  if not v then return end
  local has_belt = CONFIG.modules.belts and #S.catalog.by_family.belt > 0
  local has_pipe = CONFIG.modules.pipes and #S.catalog.by_family.pipe > 0
  if not (has_belt or has_pipe) then return end   -- rien à y poser : la place reste utilisable
  local g = S.g
  for i = 1, g.n do
    if S.found[i] == 1 and S.occ[i] == 0 and S.zone[i] ~= 1 then
      local x, y = gxy(g, i)
      if (v.conduit_v and (x == -1 or x == 0)) or (v.conduit_h and (y == -1 or y == 0)) then S.resv[i] = true end
    end
  end
end

local function release_conduits(S)
  local v = S.vessel
  if not v then return end
  local g = S.g
  for i = 1, g.n do
    if S.resv[i] then
      local x, y = gxy(g, i)
      if (v.conduit_v and (x == -1 or x == 0)) or (v.conduit_h and (y == -1 or y == 0)) then S.resv[i] = false end
    end
  end
end

-- ============================================================================
-- 13. CARGO (adjacent au hub)
-- ============================================================================
local function place_cargo(S)
  if not CONFIG.modules.cargo then return end
  local list = S.catalog.by_family.cargo
  if not list or #list == 0 then Report.note(S.report, "aucune infrastructure cargo compatible dans le catalogue"); return end
  local rng = Rng.new(S.seed, "cargo")
  local entry = rng.weighted(list, function(e) return proto_bias(S, e.name) end)
  local bases = { { x = -S.hub_w / 2, y = -S.hub_h / 2, w = S.hub_w, h = S.hub_h } }
  local want = rng.int(0, 10)
  local placed, tries = 0, 0
  while placed < want and tries < 60 do
    tries = tries + 1
    local base = bases[rng.int(1, #bases)]
    local side = rng.int(1, 4)
    local bw, bh = entry.w, entry.h
    local off = rng.int(-1, max(0, floor((side % 2 == 1 and base.w or base.h) / bw))) * (side % 2 == 1 and bw or bh)
    local lx, ly
    if side == 1 then lx, ly = base.x + off, base.y - bh
    elseif side == 2 then lx, ly = base.x + base.w, base.y + off
    elseif side == 3 then lx, ly = base.x + off, base.y + base.h
    else lx, ly = base.x - bw, base.y + off end
    local made = try_commit_slots(S, rng, { { entry = entry, lx = lx, ly = ly, dir = defines.direction.north } },
      { zone = nil, zone_obj = S.zones[1], role = "cargo" }, true)
    if made then
      placed = placed + #made
      for _, e in ipairs(made) do bases[#bases + 1] = { x = e.lx, y = e.ly, w = e.w, h = e.h } end
    end
  end
  Report.bump(S.report, "cargo_bays", placed)
end

-- Propulseurs : posés au bord sud, aux seuls emplacements où leurs règles de tuiles natives
-- (corps sur fondation, zone d'échappement sans fondation...) sont satisfaites.
local function place_thrusters(S)
  if not CONFIG.modules.thrusters then return end
  local entry = S.thruster
  if not entry then Report.note(S.report, "aucun propulseur compatible dans le catalogue"); return end
  local rng = Rng.new(S.seed, "thrusters")
  local g = S.g
  local yb = {}  -- dernière ligne de fondation par colonne
  for x = g.x0, g.x1 do
    for y = g.y1, g.y0, -1 do
      if S.found[gidx(g, x, y)] == 1 then yb[x] = y; break end
    end
  end
  local w, h = entry.w, entry.h
  local cands = {}
  for lx = g.x0, g.x1 - w + 1 do
    local minb, ok = math.huge, true
    for x = lx, lx + w - 1 do
      if not yb[x] then ok = false; break end
      minb = min(minb, yb[x])
    end
    if ok then
      for d = 0, entry.overhang_ok and (h - 1) or 0 do   -- débord éventuel au-delà du bord sud
        local ly = minb - h + 1 + d
        if fits(S, lx, ly, w, h, nil, true, entry) then cands[#cands + 1] = { lx, ly }; break end
      end
    end
  end
  Report.bump(S.report, "thruster_candidates", #cands)
  if #cands == 0 then
    Report.warn(S.report, "aucun emplacement valide pour " .. entry.name .. " au bord sud (règles de tuiles non satisfaites)")
    return
  end
  rng.shuffle(cands)
  local want = rng.int(2, 6)
  local placed = 0
  for _, c in ipairs(cands) do
    if placed >= want or not budget_left(S) then break end
    local made = try_commit_slots(S, rng, { { entry = entry, lx = c[1], ly = c[2], dir = defines.direction.north } },
      { zone = nil, allow_resv = true, role = "thruster" }, true)
    if made then placed = placed + #made end
  end
  Report.bump(S.report, "thrusters", placed)
end

-- ============================================================================
-- 13 bis. SALLES (rooms) : enceinte de murs + au moins une porte (gate), intérieur meublé ensuite
-- ============================================================================
local ROOM_DIRS = { north = defines.direction.north, east = defines.direction.east,
                    south = defines.direction.south, west = defines.direction.west }

-- Orientation d'une gate selon l'axe du mur (côtés gauche/droite = mur vertical).
local function room_gate_dir(entry, rec, x, y)
  if not entry.supports_direction then return defines.direction.north end
  local vertical = (x == rec.lx or x == rec.lx + rec.w - 1)
  local key = vertical and CONFIG.rooms.gate_dir_vertical_wall or CONFIG.rooms.gate_dir_horizontal_wall
  return ROOM_DIRS[key] or defines.direction.north
end

local function rect_overlap(a, b)
  return a.lx < b.lx + b.w and b.lx < a.lx + a.w and a.ly < b.ly + b.h and b.ly < a.ly + a.h
end

-- Choisit les cellules de porte sur l'anneau (hors coins), de préférence ouvertes sur une cellule libre.
local function choose_gates(S, rng, spec, n)
  local g = S.g
  local x0, y0, x1, y1 = spec.lx, spec.ly, spec.lx + spec.w - 1, spec.ly + spec.h - 1
  local cands = {}
  local function add(x, y, ox, oy)
    local score = 1
    if inb(g, x + ox, y + oy) then
      local oi = gidx(g, x + ox, y + oy)
      if S.found[oi] == 1 then
        score = 2
        if S.occ[oi] == 0 and not S.resv[oi] then score = 3 end
      end
    end
    cands[#cands + 1] = { x = x, y = y, score = score }
  end
  for x = x0 + 1, x1 - 1 do add(x, y0, 0, -1); add(x, y1, 0, 1) end
  for y = y0 + 1, y1 - 1 do add(x0, y, -1, 0); add(x1, y, 1, 0) end
  rng.shuffle(cands)
  for k, c in ipairs(cands) do c.k = k end
  table.sort(cands, function(a, b) if a.score ~= b.score then return a.score > b.score end return a.k < b.k end)
  local out = {}
  for _, c in ipairs(cands) do
    if #out >= n then break end
    local ok = true
    for _, o in ipairs(out) do if abs(o[1] - c.x) + abs(o[2] - c.y) < 3 then ok = false end end
    if ok then out[#out + 1] = { c.x, c.y } end
  end
  return out
end

-- Rectangle utilisable par une salle : fondation libre, non réservée, hors zone hub, solaire, vide ou autre salle.
local function room_area_ok(S, lx, ly, w, h)
  local g = S.g
  S.fit_calls = S.fit_calls + 1
  if lx < g.x0 or ly < g.y0 or lx + w - 1 > g.x1 or ly + h - 1 > g.y1 then return false end
  for y = ly, ly + h - 1 do
    for x = lx, lx + w - 1 do
      local i = gidx(g, x, y)
      if S.found[i] ~= 1 or S.occ[i] ~= 0 or S.resv[i] then return false end
      local z = S.zones[S.zone[i]]
      if not z or z.id == 1 or z.room or z.type == "void" or z.type == "solar" then return false end
    end
  end
  return true
end

local function plan_rooms(S)
  local rc = CONFIG.rooms
  if not (CONFIG.modules.rooms and rc) then return end
  local rep, g = S.report, S.g
  local wall_e = S.catalog.by_name[rc.wall_entity]
  if not wall_e then
    for _, e in ipairs(S.catalog.by_family.wall) do if e.w == 1 and e.h == 1 then wall_e = e; break end end
  end
  local gate_e = S.catalog.by_name[rc.gate_entity]
  if not gate_e then
    for _, e in ipairs(S.catalog.by_family.gate) do if e.w == 1 and e.h == 1 then gate_e = e; break end end
  end
  if not (wall_e and wall_e.w == 1 and wall_e.h == 1) then
    Report.warn(rep, "rooms ignorées : aucun mur 1x1 compatible ('" .. tostring(rc.wall_entity) .. "' absent ou exclu par liste blanche/noire)")
    return
  end
  if not (gate_e and gate_e.w == 1 and gate_e.h == 1) then
    Report.warn(rep, "rooms ignorées : aucune gate 1x1 compatible ('" .. tostring(rc.gate_entity) .. "' absent ou exclu par liste blanche/noire) ; chaque salle exige une porte")
    return
  end
  S.room_gate_entry = gate_e
  local rng = Rng.new(S.seed, "rooms")
  local want = clamp(floor(sqrt(S.shape_stats.count) / 9 * rng.range(0.6, 1.4)), rc.min_rooms, rc.max_rooms)
  local touched = {}
  local made_rooms = 0

  for _ = 1, want do
    for _ = 1, rc.attempts do
      if not budget_left(S) then break end
      local elig = {}
      for k = 2, #S.zones do
        local z = S.zones[k]
        if not z.room and z.type ~= "void" and z.type ~= "solar" and #z.cells >= rc.min_size * rc.min_size then elig[#elig + 1] = z end
      end
      local z = rng.weighted(elig, function(zz) return #zz.cells end)
      if not z then break end
      local cx, cy = gxy(g, z.cells[rng.int(1, #z.cells)])
      local w0, h0 = rng.int(rc.min_size, rc.max_size), rng.int(rc.min_size, rc.max_size)
      -- tailles dégressives autour du point tiré : grande, moyenne, minimale
      local lx, ly, w, h
      for _, sz in ipairs({ { w0, h0 }, { max(rc.min_size, w0 - 4), max(rc.min_size, h0 - 4) }, { rc.min_size, rc.min_size } }) do
        for _ = 1, 3 do
          local rx, ry = cx - rng.int(0, sz[1] - 1), cy - rng.int(0, sz[2] - 1)
          if room_area_ok(S, rx, ry, sz[1], sz[2]) then lx, ly, w, h = rx, ry, sz[1], sz[2]; break end
        end
        if lx then break end
      end
      if lx then
        -- zone "parente" = zone de la cellule centrale ; toutes les zones traversées perdent ces cellules
        local pz = S.zones[S.zone[gidx(g, lx + floor(w / 2), ly + floor(h / 2))]]
        z = pz or z
        -- images symétriques (même zone intérieure => le contenu est lui aussi symétrique)
        local insts = { { lx = lx, ly = ly, w = w, h = h } }
        local sym = S.identity.symmetry
        if sym ~= "none" and (S.identity.vessel ~= nil or rng.chance(0.6)) then
          local imgs, ok = {}, true
          for _, opn in ipairs(SYMMETRY_SETS[sym]) do
            local nlx, nly, nw, nh = RECT_OPS[opn](lx, ly, w, h, 0)
            local img = { lx = nlx, ly = nly, w = nw, h = nh, op = opn }
            if not room_area_ok(S, nlx, nly, nw, nh) then ok = false; break end
            for _, o in ipairs(insts) do if rect_overlap(img, o) then ok = false end end
            for _, o in ipairs(imgs) do if rect_overlap(img, o) then ok = false end end
            if not ok then break end
            imgs[#imgs + 1] = img
          end
          if ok then for _, im in ipairs(imgs) do insts[#insts + 1] = im end
          else Report.bump(rep, "room_symmetry_fallbacks") end
        end

        local gates = choose_gates(S, rng, insts[1], rng.int(rc.min_gates, rc.max_gates))
        if #gates >= 1 then
          local new_id = #S.zones + 1
          local zone_cells = {}
          for _, inst in ipairs(insts) do
            for yy = inst.ly, inst.ly + inst.h - 1 do
              for xx = inst.lx, inst.lx + inst.w - 1 do
                local zz = S.zones[S.zone[gidx(g, xx, yy)]]
                if zz then touched[zz.id] = zz end
              end
            end
          end
          for _, inst in ipairs(insts) do
            local rec = { lx = inst.lx, ly = inst.ly, w = inst.w, h = inst.h, gate_ids = {}, wall_ids = {} }
            local gset, gcells = {}, {}
            for _, gc in ipairs(gates) do
              local x, y = gc[1], gc[2]
              if inst.op then x, y = CELL_OPS[inst.op](x, y) end
              gset[gidx(g, x, y)] = true
              gcells[#gcells + 1] = { x, y }
            end
            for y = inst.ly, inst.ly + inst.h - 1 do
              for x = inst.lx, inst.lx + inst.w - 1 do
                local i = gidx(g, x, y)
                if x == inst.lx or x == inst.lx + inst.w - 1 or y == inst.ly or y == inst.ly + inst.h - 1 then
                  if gset[i] then
                    local e = commit_entity(S, gate_e, x, y, room_gate_dir(gate_e, rec, x, y), 1, 1, { role = "room_gate" })
                    rec.gate_ids[#rec.gate_ids + 1] = e.id
                  else
                    local e = commit_entity(S, wall_e, x, y, defines.direction.north, 1, 1, { role = "room_wall" })
                    rec.wall_ids[#rec.wall_ids + 1] = e.id
                  end
                else
                  S.zone[i] = new_id
                  zone_cells[#zone_cells + 1] = i
                end
              end
            end
            -- passage devant chaque porte : cellule intérieure et cellule extérieure gardées libres
            for _, gc in ipairs(gcells) do
              local x, y = gc[1], gc[2]
              local ox, oy = 0, 0
              if y == inst.ly then oy = -1 elseif y == inst.ly + inst.h - 1 then oy = 1
              elseif x == inst.lx then ox = -1 else ox = 1 end
              S.resv[gidx(g, x - ox, y - oy)] = true
              if inb(g, x + ox, y + oy) then
                local oi = gidx(g, x + ox, y + oy)
                if S.found[oi] == 1 and S.occ[oi] == 0 then S.resv[oi] = true end
              end
            end
            S.room_instances[#S.room_instances + 1] = rec
          end
          S.zones[new_id] = { id = new_id, type = z.type, ztype = z.ztype, cells = zone_cells, used = 0,
                              target = clamp(z.target + 0.1, 0, 0.9), room = true, parent = z.id,
                              max_side = max(1, min(w, h) - 2) }
          made_rooms = made_rooms + 1
          Report.bump(rep, "room_instances", #insts)
          break
        end
      end
    end
  end

  -- les cellules des salles (enceinte + intérieur) ne font plus partie de la zone d'origine
  for _, z in pairs(touched) do
    local kept = {}
    for _, i in ipairs(z.cells) do if S.zone[i] == z.id and S.occ[i] == 0 and not S.resv[i] then kept[#kept + 1] = i end end
    z.cells = kept
  end
  Report.bump(rep, "rooms", made_rooms)
end

-- Garantit au moins une gate par salle : convertit un mur (hors coin) en gate si besoin.
local function ensure_room_gates(S)
  local gate_e = S.room_gate_entry
  if not gate_e then return true end
  local all_ok = true
  for _, rec in ipairs(S.room_instances) do
    local alive = 0
    for _, id in ipairs(rec.gate_ids) do
      local e = S.entities[id]
      if e and not e.dead then alive = alive + 1 end
    end
    if alive == 0 then
      local fixed = false
      for _, id in ipairs(rec.wall_ids) do
        local e = S.entities[id]
        if e and not e.dead then
          local corner = (e.lx == rec.lx or e.lx == rec.lx + rec.w - 1) and (e.ly == rec.ly or e.ly == rec.ly + rec.h - 1)
          if not corner then
            e.dead = true
            S.occ[gidx(S.g, e.lx, e.ly)] = 0
            local ge = commit_entity(S, gate_e, e.lx, e.ly, room_gate_dir(gate_e, rec, e.lx, e.ly), 1, 1, { role = "room_gate" })
            rec.gate_ids[#rec.gate_ids + 1] = ge.id
            Report.bump(S.report, "corrections")
            fixed = true
            break
          end
        end
      end
      if not fixed then all_ok = false end
    end
  end
  return all_ok
end

-- ============================================================================
-- 14. GROUPES ARCHITECTURAUX (un seul niveau de hiérarchie)
-- ============================================================================
local function pick_dir(rng, entry)
  if entry.supports_direction then return rng.pick(entry.dirs) end
  return defines.direction.north
end

local function slots_row(entry, n, gap, vertical, dir)
  local w, h = dims(entry, dir)
  local s = {}
  for k = 0, n - 1 do
    if vertical then s[#s + 1] = { entry = entry, lx = 0, ly = k * (h + gap), dir = dir }
    else s[#s + 1] = { entry = entry, lx = k * (w + gap), ly = 0, dir = dir } end
  end
  return s
end

local function slots_block(entry, rows, cols, gx, gy, dir)
  local w, h = dims(entry, dir)
  local s = {}
  for r = 0, rows - 1 do for c = 0, cols - 1 do
    s[#s + 1] = { entry = entry, lx = c * (w + gx), ly = r * (h + gy), dir = dir }
  end end
  return s
end

local function slots_comb(entry, n, gap, lane_w, horizontal)
  local da = horizontal and defines.direction.south or defines.direction.east
  local db = horizontal and defines.direction.north or defines.direction.west
  if not entry.supports_direction then da = defines.direction.north; db = da end
  local w, h = dims(entry, da)
  local s = {}
  local lane
  if horizontal then
    for k = 0, n - 1 do
      s[#s + 1] = { entry = entry, lx = k * (w + gap), ly = 0, dir = da }
      s[#s + 1] = { entry = entry, lx = k * (w + gap), ly = h + lane_w, dir = db }
    end
    lane = { x1 = 0, y1 = h, x2 = n * (w + gap) - gap - 1, y2 = h + lane_w - 1, horizontal = true }
  else
    for k = 0, n - 1 do
      s[#s + 1] = { entry = entry, lx = 0, ly = k * (h + gap), dir = da }
      s[#s + 1] = { entry = entry, lx = w + lane_w, ly = k * (h + gap), dir = db }
    end
    lane = { x1 = w, y1 = 0, x2 = w + lane_w - 1, y2 = n * (h + gap) - gap - 1, horizontal = false }
  end
  return s, lane
end

local function slots_cluster(rng, center, sat, k, dir_c, dir_s)
  local cw, ch = dims(center, dir_c)
  local sw, sh = dims(sat, dir_s)
  local gap = rng.int(0, 1)
  local pos = {
    { floor((cw - sw) / 2), -sh - gap }, { floor((cw - sw) / 2), ch + gap },
    { -sw - gap, floor((ch - sh) / 2) }, { cw + gap, floor((ch - sh) / 2) },
    { -sw - gap, -sh - gap }, { cw + gap, -sh - gap }, { -sw - gap, ch + gap }, { cw + gap, ch + gap },
  }
  rng.shuffle(pos)
  local s = { { entry = center, lx = 0, ly = 0, dir = dir_c } }
  for i = 1, min(k, #pos) do s[#s + 1] = { entry = sat, lx = pos[i][1], ly = pos[i][2], dir = dir_s } end
  return s
end

local function slot_bounds(slots)
  local x0, y0, x1, y1 = math.huge, math.huge, -math.huge, -math.huge
  for _, s in ipairs(slots) do
    local w, h = dims(s.entry, s.dir)
    x0 = min(x0, s.lx); y0 = min(y0, s.ly); x1 = max(x1, s.lx + w); y1 = max(y1, s.ly + h)
  end
  return x0, y0, x1, y1
end

-- Groupe "perimeter" : entités régulièrement espacées le long du bord d'une zone.
local function build_perimeter_group(S, rng, zone, group, entry)
  local g = S.g
  local depth = CONFIG.geometry.edge_depth
  local cand = {}
  for _, i in ipairs(zone.cells) do
    if S.edge[i] <= depth and S.occ[i] == 0 then
      local x, y = gxy(g, i)
      cand[#cand + 1] = { i = i, x = x, y = y, a = math.atan2(y + 0.5, x + 0.5) }
    end
  end
  if #cand < 2 then return 0 end
  table.sort(cand, function(a, b) if a.a ~= b.a then return a.a < b.a end return a.i < b.i end)
  local start = rng.int(1, #cand)
  local len = rng.int(floor(#cand * 0.2), #cand)
  local spacing = rng.int(0, 3)
  local dirc = pick_dir(rng, entry)
  local placed, last_step = 0, 0
  for k = 0, len - 1 do
    local c = cand[((start + k - 1) % #cand) + 1]
    last_step = last_step + 1
    if last_step > spacing and placed < CONFIG.groups.max_entities and budget_left(S) then
      local w, h = dims(entry, dirc)
      local made = try_commit_slots(S, rng, { { entry = entry, lx = c.x, ly = c.y, dir = dirc } },
        { zone = zone.id, zone_obj = zone, group = group.id, role = "perimeter" }, true)
      if made then
        placed = placed + #made; last_step = 0
        for _, e in ipairs(made) do group.entities[#group.entities + 1] = e.id end
      end
    end
  end
  return placed
end

local function build_group(S, rng, zone)
  local fam = pick_family(S, rng, zone)
  if not fam then return false end
  local ncells = #zone.cells
  local max_side = zone.max_side and clamp(zone.max_side, 1, CONFIG.max_entity_tiles) or clamp(floor(sqrt(ncells) / 2), 1, CONFIG.max_entity_tiles)
  local entry = pick_entry(S, rng, fam, max_side, (fam == "technical") and zone.ztype.prefer or nil)
  if not entry then return false end
  local tmpl = rng.pick(zone.ztype.groups)
  local group = { id = #S.groups + 1, zone = zone.id, family = fam, template = tmpl, entities = {} }
  S.groups[#S.groups + 1] = group

  if tmpl == "perimeter" then
    local n = build_perimeter_group(S, rng, zone, group, entry)
    if n == 0 then Report.abandon(S.report, "groupe perimeter vide (zone " .. zone.id .. ")"); S.groups[#S.groups] = nil; return false end
    return true
  end

  local cfgg = CONFIG.groups
  local area = max(1, entry.w * entry.h)
  local n = clamp(rng.int(cfgg.min_entities, cfgg.min_entities + floor(ncells / (area * 5))), cfgg.min_entities, cfgg.max_entities)
  local dir = pick_dir(rng, entry)
  for shrink = 0, 2 do
    local slots, lane
    local cur_n = max(1, floor(n / (2 ^ shrink)))
    if tmpl == "row" then
      slots = slots_row(entry, cur_n, rng.int(0, 2), rng.chance(0.5), dir)
    elseif tmpl == "block" then
      local cols = max(1, floor(sqrt(cur_n))); local rows = max(1, ceil(cur_n / cols))
      slots = slots_block(entry, rows, cols, rng.int(0, 2), rng.int(0, 2), dir)
    elseif tmpl == "comb" then
      slots, lane = slots_comb(entry, max(1, floor(cur_n / 2)), rng.int(0, 1), rng.int(1, 2), rng.chance(0.5))
    else -- cluster
      local sat = pick_entry(S, rng, rng.chance(0.7) and fam or "storage", max(1, entry.w)) or entry
      slots = slots_cluster(rng, entry, sat, max(2, cur_n), dir, pick_dir(rng, sat))
    end
    local bx0, by0, bx1, by1 = slot_bounds(slots)
    for _ = 1, cfgg.anchor_attempts do
      if not budget_left(S) then break end
      local ci = zone.cells[rng.int(1, #zone.cells)]
      local ax, ay = gxy(S.g, ci)
      local abs_slots = {}
      for k, s in ipairs(slots) do abs_slots[k] = { entry = s.entry, lx = ax + s.lx, ly = ay + s.ly, dir = s.dir } end
      local made = try_commit_slots(S, rng, abs_slots,
        { zone = zone.id, zone_obj = zone, group = group.id, role = tmpl }, S.identity.vessel ~= nil or rng.chance(0.85))
      if made then
        for _, e in ipairs(made) do group.entities[#group.entities + 1] = e.id end
        if lane then
          local lx1, ly1, lx2, ly2 = ax + lane.x1, ay + lane.y1, ax + lane.x2, ay + lane.y2
          group.lane = { x1 = lx1, y1 = ly1, x2 = lx2, y2 = ly2, horizontal = lane.horizontal }
          for yy = ly1, ly2 do for xx = lx1, lx2 do
            if inb(S.g, xx, yy) then S.resv[gidx(S.g, xx, yy)] = true end
          end end
          S.lanes[#S.lanes + 1] = group.lane
        end
        group.bbox = { ax + bx0, ay + by0, ax + bx1 - 1, ay + by1 - 1 }
        return true
      end
    end
  end
  Report.abandon(S.report, "groupe " .. tmpl .. " (" .. entry.name .. ") non plaçable en zone " .. zone.id)
  S.groups[#S.groups] = nil
  return false
end

-- ============================================================================
-- 15. PLACEMENT INDIVIDUEL
-- ============================================================================
local function place_individual(S, rng, zone, role)
  local fam = pick_family(S, rng, zone)
  if not fam then return false end
  local max_side = zone.max_side and clamp(zone.max_side, 1, CONFIG.max_entity_tiles) or clamp(floor(sqrt(#zone.cells) / 3), 1, CONFIG.max_entity_tiles)
  local entry = pick_entry(S, rng, fam, max_side, (fam == "technical") and zone.ztype.prefer or nil)
  if not entry then return false end
  local lim = CONFIG.limits
  for _ = 1, lim.spot_attempts do
    if not budget_left(S) then return false end
    local ci = zone.cells[rng.int(1, #zone.cells)]
    local cx, cy = gxy(S.g, ci)
    local dir = pick_dir(rng, entry)
    local w, h = dims(entry, dir)
    -- recherche concentrique autour du point tiré
    local r = rng.int(0, lim.spot_radius)
    for dy = -r, r do
      for dx = -r, r do
        if max(abs(dx), abs(dy)) == r then
          local made = try_commit_slots(S, rng, { { entry = entry, lx = cx + dx, ly = cy + dy, dir = dir } },
            { zone = zone.id, zone_obj = zone, role = role or "single" }, S.identity.vessel ~= nil or rng.chance(0.6))
          if made then return true end
        end
      end
    end
  end
  S.report.counters.placement_failures = (S.report.counters.placement_failures or 0) + 1
  return false
end

local function run_buildings(S)
  local rng = Rng.new(S.seed, "placement")
  local id = S.identity
  local zones_order = {}
  for k = 2, #S.zones do zones_order[#zones_order + 1] = S.zones[k] end
  zones_order[#zones_order + 1] = S.zones[1]

  -- 1) groupes
  if CONFIG.modules.groups then
    for _, z in ipairs(zones_order) do
      if z.type ~= "void" and #z.cells > 0 and z.id ~= 1 then
        local fails = 0
        local goal = z.target * id.group_ratio
        while (z.used / #z.cells) < goal and fails < 4 and budget_left(S) do
          if build_group(S, rng, z) then fails = 0 else fails = fails + 1 end
        end
      end
    end
  end
  -- 2) individuel jusqu'à la densité visée
  for _, z in ipairs(zones_order) do
    if z.type ~= "void" and #z.cells > 0 then
      local fails = 0
      while (z.used / #z.cells) < z.target and fails < 25 and budget_left(S) do
        if place_individual(S, rng, z) then fails = 0 else fails = fails + 1 end
      end
    end
  end
end

-- ============================================================================
-- 16. RÉSEAUX : TAPIS ROULANTS ET TUYAUX
-- ============================================================================
local function heap_new() return { k = {}, v = {}, n = 0 } end
local function heap_push(h, key, val)
  h.n = h.n + 1
  local i = h.n
  h.k[i], h.v[i] = key, val
  while i > 1 do
    local p = floor(i / 2)
    if h.k[p] <= h.k[i] then break end
    h.k[p], h.k[i] = h.k[i], h.k[p]; h.v[p], h.v[i] = h.v[i], h.v[p]
    i = p
  end
end
local function heap_pop(h)
  if h.n == 0 then return nil end
  local key, val = h.k[1], h.v[1]
  h.k[1], h.v[1] = h.k[h.n], h.v[h.n]
  h.k[h.n], h.v[h.n] = nil, nil
  h.n = h.n - 1
  local i = 1
  while true do
    local l, r, s = i * 2, i * 2 + 1, i
    if l <= h.n and h.k[l] < h.k[s] then s = l end
    if r <= h.n and h.k[r] < h.k[s] then s = r end
    if s == i then break end
    h.k[s], h.k[i] = h.k[i], h.k[s]; h.v[s], h.v[i] = h.v[i], h.v[s]
    i = s
  end
  return key, val
end

local function cell_free(S, i) return S.found[i] == 1 and S.occ[i] == 0 and not S.resv[i] end

-- Dijkstra borné ; l'état inclut la direction pour pénaliser les virages.
local function route(S, rng, starts, goals, opts)
  local g = S.g
  local dist, prev = {}, {}
  local heap = heap_new()
  local counter = 0
  for _, s in ipairs(starts) do
    if cell_free(S, s) then
      local key = s * 5
      dist[key] = 0; counter = counter + 1
      heap_push(heap, counter * 1e-9, key)
    end
  end
  local expanded = 0
  while true do
    local cost, key = heap_pop(heap)
    if not cost then return nil end
    if cost <= (dist[key] or math.huge) + 1e-6 then
      expanded = expanded + 1
      if expanded > CONFIG.networks.node_limit then return nil end
      local cell, dirn = floor(key / 5), key % 5
      if goals[cell] then
        local path = {}
        local k = key
        while k do path[#path + 1] = floor(k / 5); k = prev[k] end
        local rev = {}
        for j = #path, 1, -1 do rev[#rev + 1] = path[j] end
        return rev
      end
      local x, y = gxy(g, cell)
      for d = 1, 4 do
        local nx, ny = x + N4[d][1], y + N4[d][2]
        if inb(g, nx, ny) then
          local ni = gidx(g, nx, ny)
          if cell_free(S, ni) then
            local step = 1 + (opts.jitter > 0 and rng.float() * opts.jitter or 0)
            if dirn ~= 0 and dirn ~= d then step = step + opts.turn end
            local nk = ni * 5 + d
            local nd = (dist[key] or 0) + step
            if nd < (dist[nk] or math.huge) then
              dist[nk] = nd; prev[nk] = key; counter = counter + 1
              heap_push(heap, nd + counter * 1e-9, nk)
            end
          end
        end
      end
    end
  end
end

local function net_opts(S, rng)
  local style = S.identity.net_style
  if style == "hybrid" then style = rng.pick({ "orthogonal", "organic", "branched" }) end
  if style == "orthogonal" then return { turn = 2.5, jitter = 0 }, style end
  return { turn = 0.2, jitter = 1.5 }, style
end

local DIR_OF = { defines.direction.north, defines.direction.east, defines.direction.south, defines.direction.west }

-- Pose un chemin de cellules. Retourne le nombre d'entités posées.
local function place_path(S, entry, path, is_belt, network_id)
  local g = S.g
  local placed = 0
  for k, i in ipairs(path) do
    if cell_free(S, i) then
      local dir = defines.direction.north
      if is_belt then
        local nxt = path[k + 1] or nil
        local ref_a, ref_b = i, nxt
        if not nxt then ref_a, ref_b = path[k - 1], i end
        if ref_a and ref_b then
          local ax, ay = gxy(g, ref_a); local bx, by = gxy(g, ref_b)
          if bx > ax then dir = defines.direction.east elseif bx < ax then dir = defines.direction.west
          elseif by > ay then dir = defines.direction.south else dir = defines.direction.north end
        end
      end
      local x, y = gxy(g, i)
      local e = commit_entity(S, entry, x, y, dir, 1, 1, { role = is_belt and "belt" or "pipe", network = true })
      e.net = network_id
      placed = placed + 1
    end
  end
  return placed
end

local function ports_of(S, e)
  local g = S.g
  local out = {}
  for y = e.ly - 1, e.ly + e.h do
    for x = e.lx - 1, e.lx + e.w do
      local inside_x = x >= e.lx and x < e.lx + e.w
      local inside_y = y >= e.ly and y < e.ly + e.h
      if (inside_x ~= inside_y) and inb(g, x, y) then
        local i = gidx(g, x, y)
        if cell_free(S, i) then out[#out + 1] = i end
      end
    end
  end
  return out
end

local function building_entities_in_zone(S, zone_id)
  local list = {}
  for _, e in ipairs(S.entities) do
    if e.zone == zone_id and not e.net and e.role ~= "cargo" then list[#list + 1] = e end
  end
  return list
end

local function run_networks(S)
  local cfg = CONFIG.networks
  local id = S.identity
  local rng = Rng.new(S.seed, "networks")
  local g = S.g
  release_conduits(S)
  local kinds = {}
  if CONFIG.modules.belts and #S.catalog.by_family.belt > 0 then kinds[#kinds + 1] = "belt" end
  if CONFIG.modules.pipes and #S.catalog.by_family.pipe > 0 then kinds[#kinds + 1] = "pipe" end
  if #kinds == 0 then return end
  local entries = {}
  for _, k in ipairs(kinds) do
    entries[k] = rng.weighted(S.catalog.by_family[k], function(e) return proto_bias(S, e.name) end)
  end

  -- Conduits de quille (vaisseaux/stations)
  if S.vessel then
    local function line(vertical, cst)
      local cells = {}
      if vertical then for y = g.y0, g.y1 do cells[#cells + 1] = gidx(g, cst, y) end
      else for x = g.x0, g.x1 do cells[#cells + 1] = gidx(g, x, cst) end end
      return cells
    end
    local specs = {}
    if S.vessel.conduit_v then specs[#specs + 1] = { true, 0, "belt" }; specs[#specs + 1] = { true, -1, "pipe" } end
    if S.vessel.conduit_h then specs[#specs + 1] = { false, 0, "belt" }; specs[#specs + 1] = { false, -1, "pipe" } end
    for _, sp in ipairs(specs) do
      local entry = entries[sp[3]]
      if entry then
        local cur = {}
        local function flush()
          if #cur >= 3 then
            local path = cur
            local x0, y0 = gxy(g, cur[1])
            if sp[1] then  -- vertical : flux vers le nord
              local r = {}
              for k = #cur, 1, -1 do r[#r + 1] = cur[k] end
              path = r
            elseif x0 < 0 then  -- horizontal : flux vers l'extérieur
              local r = {}
              for k = #cur, 1, -1 do r[#r + 1] = cur[k] end
              path = r
            end
            Report.bump(S.report, sp[3] .. "_conduit_tiles", place_path(S, entry, path, sp[3] == "belt", "conduit"))
          end
          cur = {}
        end
        for _, i in ipairs(line(sp[1], sp[2])) do
          if S.found[i] == 1 and S.occ[i] == 0 then cur[#cur + 1] = i else flush() end
        end
        flush()
      end
    end
  end

  -- Voies des groupes en peigne
  if entries.belt then
    for _, lane in ipairs(S.lanes) do
      local path = {}
      if lane.horizontal then
        local y = lane.y1 + rng.int(0, lane.y2 - lane.y1)
        for x = lane.x1, lane.x2 do if inb(g, x, y) then path[#path + 1] = gidx(g, x, y) end end
      else
        local x = lane.x1 + rng.int(0, lane.x2 - lane.x1)
        for y = lane.y1, lane.y2 do if inb(g, x, y) then path[#path + 1] = gidx(g, x, y) end end
      end
      for _, i in ipairs(path) do S.resv[i] = false end
      if rng.chance(0.5) then
        for k = 1, #path / 2 do path[k], path[#path - k + 1] = path[#path - k + 1], path[k] end
      end
      local n = place_path(S, entries.belt, path, true, "lane")
      Report.bump(S.report, "belt_lane_tiles", n)
    end
  else
    for _, lane in ipairs(S.lanes) do
      for yy = lane.y1, lane.y2 do for xx = lane.x1, lane.x2 do
        if inb(g, xx, yy) then S.resv[gidx(g, xx, yy)] = false end
      end end
    end
  end

  local area = S.shape_stats.count
  for _, kind in ipairs(kinds) do
    local cap = (kind == "belt") and cfg.max_belt_networks or cfg.max_pipe_networks
    local nnet = min(cap, floor(sqrt(area) / 5 * id.transport_level * rng.range(0.5, 1.5)))
    local entry = entries[kind]
    local is_belt = kind == "belt"
    for net = 1, nnet do
      if not budget_left(S) then break end
      local opts, style = net_opts(S, rng)
      local success = false
      for _ = 1, cfg.attempts do
        local z = S.zones[rng.int(2, max(2, #S.zones))]
        if not z then break end
        local list = building_entities_in_zone(S, z.id)
        local path
        if #list >= 2 and rng.chance(0.75) then
          local a = list[rng.int(1, #list)]
          -- cible parmi les 3 voisins les plus proches
          local others = {}
          for _, o in ipairs(list) do if o ~= a then others[#others + 1] = o end end
          table.sort(others, function(p, q)
            local dp = abs(p.x - a.x) + abs(p.y - a.y); local dq = abs(q.x - a.x) + abs(q.y - a.y)
            if dp ~= dq then return dp < dq end
            return p.id < q.id
          end)
          local b = others[rng.int(1, min(3, #others))]
          local pa, pb = ports_of(S, a), ports_of(S, b)
          if #pa > 0 and #pb > 0 then
            local goals = {}
            for _, i in ipairs(pb) do goals[i] = true end
            path = route(S, rng, { pa[rng.int(1, #pa)] }, goals, opts)
          end
        elseif #z.cells > 0 then  -- réseau décoratif
          local s = z.cells[rng.int(1, #z.cells)]
          local sx, sy = gxy(g, s)
          local tx, ty = sx + rng.int(-18, 18), sy + rng.int(-18, 18)
          if inb(g, tx, ty) and abs(tx - sx) + abs(ty - sy) >= 5 then
            path = route(S, rng, { s }, { [gidx(g, tx, ty)] = true }, opts)
          end
        end
        if path and #path >= 2 and #path <= cfg.max_path_len then
          local n = place_path(S, entry, path, is_belt, kind .. net)
          Report.bump(S.report, kind .. "_tiles", n)
          Report.bump(S.report, kind .. "_networks")
          success = true
          -- ramification : les tuyaux (et seulement eux) se greffent sur le réseau existant
          if not is_belt and (style == "branched" or style == "organic") then
            for _ = 1, rng.int(0, 3) do
              local goals = {}
              for _, i in ipairs(path) do
                local x, y = gxy(g, i)
                for d = 1, 4 do
                  local nx, ny = x + N4[d][1], y + N4[d][2]
                  if inb(g, nx, ny) then local ni = gidx(g, nx, ny); if cell_free(S, ni) then goals[ni] = true end end
                end
              end
              local z2 = z
              if #z2.cells > 0 then
                local s = z2.cells[rng.int(1, #z2.cells)]
                if cell_free(S, s) and not goals[s] then
                  local p2 = route(S, rng, { s }, goals, opts)
                  if p2 and #p2 >= 2 and #p2 <= cfg.max_path_len then
                    Report.bump(S.report, "pipe_tiles", place_path(S, entry, p2, false, kind .. net))
                  end
                end
              end
            end
          end
          break
        end
      end
      if not success then Report.abandon(S.report, "réseau " .. kind .. " #" .. net .. " non routable") end
    end
  end
end

-- ============================================================================
-- 17. DÉCORATIONS, ÉCLAIRAGE, FINITIONS PÉRIPHÉRIQUES
-- ============================================================================
local function place_single(S, entry, i, dir, meta)
  local x, y = gxy(S.g, i)
  local w, h = dims(entry, dir)
  if fits(S, x, y, w, h, nil, false, entry) then
    commit_entity(S, entry, x, y, dir, w, h, meta)
    return true
  end
  return false
end

local function edge_ring_cells(S, depth)
  local cells = {}
  for i = 1, S.g.n do
    if S.found[i] == 1 and S.edge[i] <= depth and S.occ[i] == 0 and not S.resv[i] then
      local x, y = gxy(S.g, i)
      cells[#cells + 1] = { i = i, a = math.atan2(y + 0.5, x + 0.5) }
    end
  end
  table.sort(cells, function(p, q) if p.a ~= q.a then return p.a < q.a end return p.i < q.i end)
  return cells
end

-- Feux de navigation aux extrémités (proue, bouts d'ailes, poupe / extrémités de la station).
local function run_nav_lights(S)
  if not S.vessel or not CONFIG.modules.lighting then return end
  local lamps = S.catalog.by_family.lighting
  if #lamps == 0 then return end
  local rng = Rng.new(S.seed, "navlights")
  local lamp = rng.weighted(lamps, function(e) return proto_bias(S, e.name) end)
  if lamp.w ~= 1 or lamp.h ~= 1 then return end
  local g = S.g
  local ext = {}  -- extremums : score(i) -> meilleure cellule
  local scorers = {
    function(x, y) return -y * 1000 - abs(x + 0.5) end,                 -- proue
    function(x, y) return x * 1000 - abs(y + 0.5) end,                  -- extrémité est
    function(x, y) return -x * 1000 - abs(y + 0.5) end,                 -- extrémité ouest
    function(x, y) return y * 1000 - abs(x + 0.5) end,                  -- poupe
    function(x, y) return (x + y) * 1000 - abs(x - y) end,              -- diagonales
    function(x, y) return (x - y) * 1000 - abs(x + y) end,
    function(x, y) return (-x + y) * 1000 - abs(x + y) end,
    function(x, y) return (-x - y) * 1000 - abs(x - y) end,
  }
  local best, bi = {}, {}
  for i = 1, g.n do
    if S.found[i] == 1 then
      local x, y = gxy(g, i)
      for k, f in ipairs(scorers) do
        local v = f(x, y)
        if not best[k] or v > best[k] then best[k], bi[k] = v, i end
      end
    end
  end
  local placed = 0
  local seen = {}
  for k = 1, #scorers do
    local i = bi[k]
    if i and not seen[i] then
      seen[i] = true
      local x, y = gxy(g, i)
      -- cellule libre la plus proche (rayon 2) vers l'intérieur
      for r = 0, 2 do
        local done = false
        for dy = -r, r do for dx = -r, r do
          if not done and max(abs(dx), abs(dy)) == r and inb(g, x + dx, y + dy) then
            if place_single(S, lamp, gidx(g, x + dx, y + dy), 0, { role = "nav_light" }) then done = true; placed = placed + 1 end
          end
        end end
        if done then break end
      end
    end
  end
  Report.bump(S.report, "nav_lights", placed)
end

local function run_periphery(S)
  if not CONFIG.modules.periphery then return end
  local rng = Rng.new(S.seed, "periphery")
  local style = S.identity.periphery_style
  if style == "bare" then return end
  local cells = edge_ring_cells(S, 1)
  local walls = S.catalog.by_family.wall
  local lamps = S.catalog.by_family.lighting
  local wall = (#walls > 0) and rng.weighted(walls, function(e) return proto_bias(S, e.name) end) or nil
  local lamp = (#lamps > 0) and rng.weighted(lamps, function(e) return proto_bias(S, e.name) end) or nil
  local period = rng.int(3, 7)
  local placed = 0
  local use_walls = wall and (style == "walls" or style == "mixed") and wall.w == 1 and wall.h == 1
  local use_lamps = lamp and CONFIG.modules.lighting and (style == "lamps" or style == "mixed") and lamp.w == 1 and lamp.h == 1
  local gap_pattern = rng.int(5, 12)
  for k, c in ipairs(cells) do
    if S.occ[c.i] == 0 then
      if use_walls and (k % gap_pattern) ~= 0 then
        if place_single(S, wall, c.i, 0, { role = "periphery_wall" }) then placed = placed + 1 end
      elseif use_lamps and (k % period) == 0 then
        if place_single(S, lamp, c.i, 0, { role = "periphery_lamp" }) then placed = placed + 1 end
      end
    end
  end
  Report.bump(S.report, "periphery_entities", placed)
end

local function run_lighting(S)
  if not CONFIG.modules.lighting then return end
  local lamps = S.catalog.by_family.lighting
  if #lamps == 0 then Report.note(S.report, "aucune lampe compatible"); return end
  local rng = Rng.new(S.seed, "lighting")
  local lamp = rng.weighted(lamps, function(e) return proto_bias(S, e.name) end)
  if lamp.w ~= 1 or lamp.h ~= 1 then return end
  local target = floor(CONFIG.lighting.max_lamps * S.identity.deco_level * rng.range(0.3, 1))
  local placed = 0
  for _, grp in ipairs(S.groups) do
    if placed >= target then break end
    if grp.bbox then
      local x0, y0, x1, y1 = grp.bbox[1] - 1, grp.bbox[2] - 1, grp.bbox[3] + 1, grp.bbox[4] + 1
      local corners = { { x0, y0 }, { x1, y0 }, { x0, y1 }, { x1, y1 } }
      for _, c in ipairs(corners) do
        if placed < target and inb(S.g, c[1], c[2]) and rng.chance(0.7) then
          if place_single(S, lamp, gidx(S.g, c[1], c[2]), 0, { role = "lamp" }) then placed = placed + 1 end
        end
      end
    end
  end
  Report.bump(S.report, "lamps", placed)
end

local function run_decorations(S)
  if not CONFIG.modules.decorations then return end
  local rng = Rng.new(S.seed, "decor")
  local id = S.identity
  local target = floor(lerp(CONFIG.decorations.min, CONFIG.decorations.max, id.deco_level))
  if target <= 0 then return end
  local pools = {}
  local function small(list, maxside)
    local out = {}
    for _, e in ipairs(list) do if max(e.w, e.h) <= maxside then out[#out + 1] = e end end
    return out
  end
  local cats = {
    containers = function() local l = {}; for _, e in ipairs(small(S.catalog.by_family.storage, 3)) do if e.type ~= "storage-tank" then l[#l + 1] = e end end; return l end,
    tanks = function() local l = {}; for _, e in ipairs(S.catalog.by_family.storage) do if e.type == "storage-tank" then l[#l + 1] = e end end; return l end,
    debris = function() return S.catalog.by_family.debris end,
    structures = function() return small(S.catalog.by_family.technical, 3) end,
    fillers = function() return small(S.catalog.by_family.wall, 1) end,
  }
  local keys = sorted_keys(cats)
  local active = {}
  for _, k in ipairs(keys) do
    if rng.chance(0.5) then
      local l = cats[k]()
      if #l > 0 then active[#active + 1] = { name = k, list = l } end
    end
  end
  if #active == 0 then
    for _, k in ipairs(keys) do local l = cats[k](); if #l > 0 then active[1] = { name = k, list = l }; break end end
  end
  if #active == 0 then Report.note(S.report, "aucune catégorie de décoration disponible"); return end
  local names = {}
  for _, a in ipairs(active) do names[#names + 1] = a.name end
  Report.note(S.report, "catégories de décoration actives: " .. table.concat(names, ", "))

  -- positions candidates : cellules libres, plutôt dans les zones peu denses
  local free = {}
  for i = 1, S.g.n do if S.found[i] == 1 and S.occ[i] == 0 and not S.resv[i] and S.zone[i] ~= 1 then free[#free + 1] = i end end
  if #free == 0 then return end
  local placed, tries = 0, 0
  while placed < target and tries < target * 12 and budget_left(S) do
    tries = tries + 1
    local a = active[rng.int(1, #active)]
    local entry = rng.weighted(a.list, function(e) return proto_bias(S, e.name) end)
    local i = free[rng.int(1, #free)]
    if S.occ[i] == 0 then
      local zone = S.zones[S.zone[i]]
      if zone and zone.type ~= "void" or rng.chance(0.3) then
        if place_single(S, entry, i, pick_dir(rng, entry), { role = "decor_" .. a.name }) then placed = placed + 1 end
      end
    end
  end
  Report.bump(S.report, "decorations", placed)
end

-- ============================================================================
-- 18. VALIDATION ET CORRECTION
-- ============================================================================
local function validate_foundation(S, report, record)
  local g, found = S.g, S.found
  local ok = true
  local _, comps = components(g, found)
  local connected = #comps == 1
  local holes = find_holes(g, found)
  local hub_idx = gidx(g, 0, 0)
  local hw, hh = S.hub_w / 2, S.hub_h / 2
  local hub_ok = true
  for y = -hh, hh - 1 do for x = -hw, hw - 1 do if found[gidx(g, x, y)] ~= 1 then hub_ok = false end end end
  local north_ok = true
  for i = 1, g.n do
    if found[i] == 1 then local _, y = gxy(g, i); if y < -CONFIG.max_north then north_ok = false; break end end
  end
  ok = connected and #holes == 0 and hub_ok and north_ok
  if record then
    Report.validation(report, "fondations connexes (une seule composante)", connected, #comps .. " composante(s)")
    Report.validation(report, "aucun trou interdit", #holes == 0, #holes .. " cellule(s) enclavée(s)")
    Report.validation(report, "hub entièrement sur fondations", hub_ok)
    Report.validation(report, "limite nord (<= " .. CONFIG.max_north .. " tuiles)", north_ok)
  end
  return ok, { connected = connected, holes = holes, comps = comps, hub_ok = hub_ok, north_ok = north_ok }
end

local function rebuild_occupancy(S)
  local occ = layer(S.g, 0)
  for _, e in ipairs(S.entities) do
    if not e.dead then
      for y = e.ly, e.ly + e.h - 1 do for x = e.lx, e.lx + e.w - 1 do occ[gidx(S.g, x, y)] = e.id end end
    end
  end
  S.occ = occ
end

-- Validation indépendante des entités : retourne la liste des entités fautives (hub exclu).
local function find_bad_entities(S)
  local g = S.g
  local bad = {}
  local grid = {}
  for _, e in ipairs(S.entities) do
    if not e.dead and e.id ~= 1 then
      local why
      if e.entry.type == "electric-pole" then why = "poteau électrique interdit" end
      if not why then
        if CONFIG.blacklist[e.name] then why = "liste noire" end
        if next(CONFIG.whitelist) ~= nil and not CONFIG.whitelist[e.name] then why = "hors liste blanche" end
      end
      if not why then
        if e.dir ~= defines.direction.north and not e.entry.supports_direction then why = "direction non supportée" end
      end
      if not why then
        for y = e.ly, e.ly + e.h - 1 do
          for x = e.lx, e.lx + e.w - 1 do
            if not inb(g, x, y) or (S.found[gidx(g, x, y)] ~= 1 and not e.entry.overhang_ok) then why = "hors fondations"
            else
              local i = gidx(g, x, y)
              if grid[i] then why = "collision avec #" .. grid[i] else grid[i] = e.id end
            end
          end
        end
      end
      if not why and e.entry.rules and not rules_ok(S, e.entry, e.lx, e.ly, e.w, e.h) then why = "règles de tuiles non respectées" end
      if why then bad[#bad + 1] = { e = e, why = why } end
    elseif e.id == 1 and not e.dead then
      for y = e.ly, e.ly + e.h - 1 do for x = e.lx, e.lx + e.w - 1 do grid[gidx(g, x, y)] = 1 end end
    end
  end
  return bad
end

local function validate_and_correct(S)
  local report = S.report
  -- Fondations : contrôle ; correction locale si nécessaire (avec retrait des entités concernées).
  for round = 1, CONFIG.limits.correction_rounds do
    local ok, info = validate_foundation(S, report, false)
    if ok then break end
    Report.bump(report, "corrections")
    Report.warn(report, "fondations invalides au tour " .. round .. " : correction")
    local c = { g = S.g, m = S.found, rng = Rng.new(S.seed, "fix", round), stats = { extensions = 0, islands = 0 } }
    local gone = 0
    if #info.holes > 0 then fill_holes(S.g, S.found) end
    if not info.connected then
      -- retire les composantes détachées (le hub est toujours conservé)
      local labels = components(S.g, S.found)
      local main = labels[gidx(S.g, 0, 0)]
      for i = 1, S.g.n do if S.found[i] == 1 and labels[i] ~= main then S.found[i] = 0; gone = gone + 1 end end
    end
    -- les entités posées sur des tuiles retirées sont supprimées par la passe d'entités ci-dessous
  end

  for round = 1, CONFIG.limits.correction_rounds do
    local bad = find_bad_entities(S)
    if #bad == 0 then break end
    for _, b in ipairs(bad) do
      b.e.dead = true
      Report.bump(report, "corrections")
      Report.abandon(report, "entité " .. b.e.name .. " #" .. b.e.id .. " retirée: " .. b.why)
    end
    rebuild_occupancy(S)
  end

  local gates_ok = ensure_room_gates(S)
  local fok = validate_foundation(S, report, true)
  local bad = find_bad_entities(S)
  Report.validation(report, "entités sur fondations, sans collision, directions valides", #bad == 0, #bad .. " problème(s)")
  local hubs = 0
  for _, e in ipairs(S.entities) do if not e.dead and e.name == CONFIG.hub_entity then hubs = hubs + 1 end end
  Report.validation(report, "exactement un space-platform-hub, position (0,0)", hubs == 1)
  local poles = 0
  for _, e in ipairs(S.entities) do if not e.dead and e.entry and e.entry.type == "electric-pole" then poles = poles + 1 end end
  Report.validation(report, "aucun poteau électrique", poles == 0)
  local gate_count = 0
  for _, rec in ipairs(S.room_instances) do
    for _, id in ipairs(rec.gate_ids) do local e = S.entities[id]; if e and not e.dead then gate_count = gate_count + 1; break end end
  end
  Report.validation(report, "chaque salle possède au moins une gate", gates_ok and gate_count == #S.room_instances,
    gate_count .. " / " .. #S.room_instances .. " salle(s)")
  return fok and #bad == 0 and hubs == 1 and poles == 0 and gates_ok and gate_count == #S.room_instances
end

-- ============================================================================
-- 19. CONSTRUCTION DU BLUEPRINT NATIF + EXPORT
-- ============================================================================
local function build_blueprint(S)
  local report = S.report
  local g = S.g
  local tiles, ents = {}, {}
  for i = 1, g.n do
    if S.found[i] == 1 then
      local x, y = gxy(g, i)
      tiles[#tiles + 1] = { name = S.tile_name, position = { x = x, y = y } }
    end
  end
  local n = 0
  for _, e in ipairs(S.entities) do
    if not e.dead then
      if e.id == 1 and not S.catalog.hub.blueprintable then
        Report.warn(report, "le hub est marqué not-blueprintable : il n'est pas inclus dans les entités du Blueprint (sa fondation l'est). Collez le Blueprint en alignant le centre de la tuile d'origine sur le hub existant.")
      else
        n = n + 1
        local be = { entity_number = n, name = e.name, position = { x = e.x, y = e.y } }
        if e.dir ~= defines.direction.north then be.direction = e.dir end
        ents[#ents + 1] = be
      end
    end
  end

  local inv = game.create_inventory(2)
  local ok, result = pcall(function()
    local stack = inv[1]
    if not stack.set_stack({ name = "blueprint" }) then error("set_stack(blueprint) a échoué") end

    local function try_set(list)
      local good, err = pcall(function() stack.set_blueprint_entities(list) end)
      return good, err
    end
    local good, err = try_set(ents)
    if not good then
      -- Correction : isole les entités rejetées une par une (borné par le nombre d'entités).
      Report.warn(report, "set_blueprint_entities a échoué (" .. tostring(err) .. ") : isolement des entités fautives")
      local scratch = inv[2]
      scratch.set_stack({ name = "blueprint" })
      local kept = {}
      for _, be in ipairs(ents) do
        local g2 = pcall(function() scratch.set_blueprint_entities({ be }) end)
        if g2 then kept[#kept + 1] = be else Report.abandon(report, "entité rejetée par l'API blueprint: " .. be.name) end
      end
      for k, be in ipairs(kept) do be.entity_number = k end
      good, err = try_set(kept)
      if not good then error("set_blueprint_entities impossible: " .. tostring(err)) end
      ents = kept
    end
    stack.set_blueprint_tiles(tiles)
    pcall(function() stack.label = "Platform " .. S.seed end)
    if not stack.is_blueprint_setup() then error("le blueprint n'est pas initialisé après remplissage") end
    local str = stack.export_stack()
    if type(str) ~= "string" or #str == 0 then error("export_stack n'a retourné aucune chaîne") end

    -- Vérification native : réimport dans le second emplacement.
    local scratch2 = inv[2]
    scratch2.clear()
    local code = scratch2.import_stack(str)
    local count_ents = scratch2.get_blueprint_entity_count()
    local t = scratch2.get_blueprint_tiles()
    return { str = str, code = code, ents = count_ents, tiles = t and #t or 0 }
  end)
  inv.destroy()
  if not ok then Report.err(report, "construction du blueprint: " .. tostring(result)); return nil end
  Report.validation(report, "réimport natif du Blueprint (import_stack)", result.code == 0, "code " .. tostring(result.code))
  Report.validation(report, "entités relues = entités écrites", result.ents == #ents, result.ents .. " / " .. #ents)
  Report.validation(report, "tuiles relues = tuiles écrites", result.tiles == #tiles, result.tiles .. " / " .. #tiles)
  S.bp_counts = { entities = #ents, tiles = #tiles }
  if result.code ~= 0 then Report.err(report, "le Blueprint exporté n'a pas pu être réimporté sans erreur"); return nil end
  return result.str
end

-- ============================================================================
-- 20. RAPPORT TEXTE
-- ============================================================================
local function render_report(S, ok)
  local r, L = S.report, {}
  local function add(s) L[#L + 1] = s end
  add("=== Rapport de génération de plateforme ===")
  add("Seed : " .. r.seed)
  add("Résultat : " .. (ok and "VALIDE" or "INVALIDE"))
  add("Identité architecturale : " .. S.identity.name)
  add("  type de structure : " .. (S.identity.vessel and ("vaisseau/station (" .. S.identity.vessel .. ")") or "forme abstraite"))
  add(string.format("  style principal=%s secondaire=%s ; archétype=%s ; symétrie=%s", S.identity.primary, tostring(S.identity.secondary), S.identity.archetype, S.identity.symmetry))
  add(string.format("  complexité=%.2f densité cible=%.2f ratio groupes=%.2f réseaux=%s périphérie=%s", S.identity.complexity, S.identity.density, S.identity.group_ratio, S.identity.net_style, S.identity.periphery_style))
  local st = S.shape_stats
  add("Propulseur : " .. (S.thruster and S.thruster.name or "aucun") .. " (posés : " .. (r.counters.thrusters or 0) .. ")")
  add(string.format("Dimensions obtenues : %d x %d (cible %d x %d) ; tuile de fondation : %s", st.width, st.height, S.identity.W, S.identity.H, S.tile_name))
  add("Nombre de fondations : " .. st.count)
  local alive = 0
  local by_fam = {}
  for _, e in ipairs(S.entities) do
    if not e.dead then alive = alive + 1; local f = e.family or "hub"; by_fam[f] = (by_fam[f] or 0) + 1 end
  end
  add("Nombre d'entités (hub inclus) : " .. alive)
  for _, f in ipairs(sorted_keys(by_fam)) do add("  - " .. f .. " : " .. by_fam[f]) end
  local ng = 0
  for _, _ in ipairs(S.groups) do ng = ng + 1 end
  add("Nombre de groupes : " .. ng)
  local ngates = 0
  for _, rec in ipairs(S.room_instances) do for _, id in ipairs(rec.gate_ids) do local e = S.entities[id]; if e and not e.dead then ngates = ngates + 1 end end end
  add(string.format("Salles : %d (instances : %d) ; gates posées : %d", r.counters.rooms or 0, #S.room_instances, ngates))
  add("Nombre d'extensions (formes) : " .. st.extensions .. " dont îles reliées : " .. st.islands .. " ; passerelles : " .. st.bridges)
  add(string.format("Trous comblés : %d ; cellules épaissies : %d ; tentatives de forme : %d", st.holes_filled, st.narrow_fixed, st.attempts))
  add("Nombre de corrections : " .. (r.counters.corrections or 0))
  add("Tentatives de placement (tests de collision) : " .. S.fit_calls)
  add("Éléments abandonnés : " .. (r.counters.abandoned_total or 0))
  for _, a in ipairs(r.abandoned) do add("  * " .. a) end
  add("Compteurs :")
  for _, k in ipairs(sorted_keys(r.counters)) do add("  " .. k .. " = " .. r.counters[k]) end
  add("Catalogue : " .. S.catalog.counts.entities_total .. " prototypes d'entité analysés, " .. S.catalog.counts.tiles_total .. " tuiles")
  for _, f in ipairs(sorted_keys(S.catalog.by_family)) do add("  famille " .. f .. " : " .. #S.catalog.by_family[f] .. " prototype(s)") end
  add("  rejets (raison = nombre) :")
  for _, k in ipairs(sorted_keys(S.catalog.rejected)) do add("    " .. k .. " = " .. S.catalog.rejected[k]) end
  if S.bp_counts then add(string.format("Blueprint : %d entités, %d tuiles", S.bp_counts.entities, S.bp_counts.tiles)) end
  add("Erreurs : " .. #r.errors)
  for _, e in ipairs(r.errors) do add("  ! " .. e) end
  add("Avertissements : " .. #r.warnings)
  for _, w in ipairs(r.warnings) do add("  ~ " .. w) end
  add("Notes :")
  for _, n in ipairs(r.notes) do add("  - " .. n) end
  add("Validations :")
  for _, v in ipairs(r.validations) do add("  " .. v) end
  return table.concat(L, "\n")
end

-- ============================================================================
-- 21. PIPELINE PRINCIPAL (fonction publique unique de génération)
-- ============================================================================
local function run_pipeline(seed, report)
  local S = { seed = seed, report = report, entities = {}, groups = {}, lanes = {}, bias = {}, room_instances = {},
              counts_by_family = {}, fit_calls = 0 }
  -- 1-2 seed + analyse des prototypes
  S.catalog = Catalog.build(report)
  if not S.catalog.hub then error("prototype " .. CONFIG.hub_entity .. " introuvable (Space Age actif ?)") end
  if #S.catalog.tiles == 0 then error("aucune tuile de fondation disponible parmi: " .. table.concat(CONFIG.foundation_tiles, ", ")) end
  local hw, hh = S.catalog.hub.w, S.catalog.hub.h
  if not (hw and hh) or hw % 2 ~= 0 or hh % 2 ~= 0 then error("dimensions du hub illisibles ou impaires (" .. tostring(hw) .. "x" .. tostring(hh) .. ")") end
  S.hub_w, S.hub_h = hw, hh

  -- 3 identité
  local rng = Rng.new(seed, "identity")
  S.identity = make_identity(seed, rng)
  S.tile_name = rng.pick(S.catalog.tiles)
  S.tile_layers = { foundation = S.catalog.tile_layers[S.tile_name], empty = S.catalog.empty_layers }
  -- propulseur unique pour toute la plateforme (cohérence visuelle) ; choisi avant la forme
  if CONFIG.modules.thrusters and #S.catalog.by_family.thruster > 0 then
    local trng = Rng.new(seed, "thruster_pick")
    S.thruster = trng.weighted(S.catalog.by_family.thruster, function(e) return proto_bias(S, e.name) end)
  end

  -- 4-7 noyau, géométrie, fondations, connectivité
  build_foundation(S, hw, hh)
  S.occ = layer(S.g, 0)
  S.resv = layer(S.g, false)

  -- hub : entité n°1, jamais déplacée ni supprimée
  local hub_entry = { name = CONFIG.hub_entity, type = "space-platform-hub", family = "hub", w = hw, h = hh, supports_direction = false, dirs = { defines.direction.north } }
  commit_entity(S, hub_entry, -hw / 2, -hh / 2, defines.direction.north, hw, hh, { role = "hub" })
  S.counts_by_family.hub = nil

  -- 8 zones
  build_zones(S)
  reserve_conduits(S)
  -- 9-10 cargo, groupes, bâtiments
  place_cargo(S)
  place_thrusters(S)
  plan_rooms(S)
  run_buildings(S)
  -- 11 réseaux
  run_networks(S)
  -- 12 finitions et décoration
  run_nav_lights(S)
  run_periphery(S)
  run_lighting(S)
  run_decorations(S)
  -- 13-14 validation et corrections
  local valid = validate_and_correct(S)
  if not valid then Report.err(report, "validation finale non satisfaite") end
  -- 15-16 blueprint + export
  local bp = nil
  if valid then bp = build_blueprint(S) end
  S.ok = valid and bp ~= nil
  return S, bp
end

-- Seule fonction publique de génération : seed -> (chaîne Blueprint | nil, rapport)
local function generate_platform(seed)
  game.print("start : "..seed)
  local report = Report.new(seed)
  local ok, S, bp = pcall(run_pipeline, seed, report)
  if not ok then
    Report.err(report, tostring(S))
    report.text = "=== Échec de génération ===\nSeed : " .. seed .. "\n" .. tostring(S)
    return nil, report
  end
  report.text = render_report(S, S.ok)
  report.ok = S.ok
  game.print("end : "..seed)
  return bp, report
end

-- ============================================================================
-- 22. COMMANDE CONSOLE + INTERFACE REMOTE
-- ============================================================================
local function parse_seed(param)
  if type(param) ~= "string" then return nil, "seed manquante" end
  local s = param:match("^%s*(.-)%s*$")
  if not s:match("^%d+$") then return nil, "la seed doit être un entier positif (chiffres uniquement)" end
  if #s > 10 then return nil, "seed trop grande (maximum 4294967295)" end
  local n = tonumber(s)
  if n > 4294967295 then return nil, "seed trop grande (maximum 4294967295)" end
  return n
end

local function give_blueprint_to_player(player, blueprint_string)
  if not (player and player.valid) then return false, "joueur invalide" end
  if type(blueprint_string) ~= "string" or #blueprint_string == 0 then
    return false, "chaîne blueprint vide"
  end

  -- Libère la main (remet l'objet tenu dans l'inventaire si possible)
  player.clear_cursor()
  local stack = player.cursor_stack
  if not stack then return false, "pas de cursor_stack (joueur sans personnage ?)" end

  if not stack.set_stack({ name = "blueprint" }) then
    return false, "impossible d'initialiser un blueprint dans la main"
  end

  -- 0 = succès, -1 = importé avec avertissements, 1 = échec
  local code = stack.import_stack(blueprint_string)
  if code == 1 then
    stack.clear()
    return false, "chaîne blueprint invalide (import_stack a échoué)"
  end
  if code == -1 then
    player.print("Blueprint importé avec des avertissements (entités inconnues ignorées ?).")
  end
  return true
end

local function make_blueprint_book(strings, label)
  if type(strings) ~= "table" or #strings == 0 then return nil, "liste de blueprints vide" end

  local inv = game.create_inventory(2)
  local book, scratch = inv[1], inv[2]

  local ok, result = pcall(function()
    if not book.set_stack({ name = "blueprint-book" }) then
      error("impossible d'initialiser le blueprint book")
    end
    local book_inv = book.get_inventory(defines.inventory.item_main)
    if not book_inv then error("inventaire du livre inaccessible") end

    for idx, str in ipairs(strings) do
      scratch.clear()
      if type(str) ~= "string" or #str == 0 then error("chaîne #" .. idx .. " vide") end
      local code = scratch.import_stack(str)
      if code == 1 then error("chaîne #" .. idx .. " invalide") end
      -- insert() copie le contenu du blueprint dans une case libre du livre
      local inserted = book_inv.insert(scratch)
      if inserted < 1 then error("impossible d'insérer le blueprint #" .. idx .. " dans le livre") end
    end

    if label then book.label = label end
    local str = book.export_stack()
    if type(str) ~= "string" or #str == 0 then error("export_stack n'a rien retourné") end
    return str
  end)

  inv.destroy()
  if not ok then return nil, tostring(result) end
  return result
end

local function on_generate_book(cmd)
  local player = cmd.player_index and game.get_player(cmd.player_index) or nil
  local function say(msg) if player then player.print(msg) else game.print(msg) end end

  local seed, err = parse_seed(cmd.parameter)
  if not seed then
    say("[generate_platform] " .. err .. ". Usage : /" .. CONFIG.command_name .. " <seed>")
    return
  end
  local bps={}
  for i=1,30 do
    local bp, report = generate_platform(seed+i)
    table.insert(bps,bp)
  end

  local book_string, err = make_blueprint_book(bps, "Mes plateformes")
  if book_string then
    give_blueprint_to_player(player, book_string)
  else
    player.print("Erreur : " .. err)
  end

end


local function on_generate_command(cmd)
  local player = cmd.player_index and game.get_player(cmd.player_index) or nil
  local function say(msg) if player then player.print(msg) else game.print(msg) end end

  local seed, err = parse_seed(cmd.parameter)
  if not seed then
    say("[generate_platform] " .. err .. ". Usage : /" .. CONFIG.command_name .. " <seed>")
    return
  end
  local bp, report = generate_platform(seed)
  if not bp then
    say("[generate_platform] échec de génération (seed " .. seed .. ") :")
    for i = 1, min(5, #report.errors) do say("  " .. report.errors[i]) end
    return
  end
  local f1 = CONFIG.output_prefix .. seed .. ".txt"
  local f2 = CONFIG.output_prefix .. seed .. "_report.txt"
  
  helpers.write_file(f1, bp, false)
  give_blueprint_to_player(player,bp)
  helpers.write_file(f2, report.text, false)
  say(string.format("[generate_platform] seed %d générée. Fichiers : script-output/%s et script-output/%s", seed, f1, f2))
  return bp
end

if not (commands.commands and commands.commands[CONFIG.command_name]) then
  commands.add_command(CONFIG.command_name,
    "Génère une plateforme spatiale procédurale : /" .. CONFIG.command_name .. " <seed>", on_generate_command)

  commands.add_command("generate_book",
    "Génère une plateforme spatiale procédurale : /" .. "generate_book" .. " <seed>", on_generate_book)
end

if not remote.interfaces[CONFIG.remote_interface] then
  remote.add_interface(CONFIG.remote_interface, {
    generate = function(seed)
      local bp, report = generate_platform(seed)
      return { blueprint = bp, report = report }
    end,
  })
end