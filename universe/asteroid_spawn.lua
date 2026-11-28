local SIZES = { "chunk", "small", "medium", "big", "huge" }

-- Paramètres par taille (à ajuster pour l'équilibrage)
local div=5
local SIZE_PARAMS = {
  chunk  = { probability = 0.050/div, speed = 0.020, chance = 1.0 }, -- toujours présent
  small  = { probability = 0.020/div, speed = 0.015, chance = 0.7 },
  medium = { probability = 0.010/div, speed = 0.012, chance = 0.5 },
  big    = { probability = 0.005/div, speed = 0.010, chance = 0.3 },
  huge   = { probability = 0.002/div, speed = 0.008, chance = 0.15 },
}

local CONNECTION_TWEAK = {
  points = { 0.1, 0.2, 0.3,0.4,0.5,0.6,0.7,0.8,0.9 }, -- points intermédiaires entre from (0) et to (1)
  bias = 0.15,                  -- décalage global de l'interpolation (par connexion)
  jitter = 0.10,                -- décalage individuel de chaque point d'interpolation
  noise_prob = { 0.8, 1.2 },    -- bruit multiplicatif sur la probabilité
  noise_speed = { 0.9, 1.1 },   -- bruit multiplicatif sur la vitesse
}


-- Multiplicateur de densité par type
local DENSITY = {
  planet = 1, star = 1, gas_giant = 2,
  asteroid_belt = 4,
  system_edge = 1,
}

-- ---------- utilitaires ----------
-- Normalise une entrée de spawn def (location) en { type, asteroid, probability, speed, angle }
local function key_of(def)
  return (def.type or "asteroid") .. "/" .. def.asteroid
end

local function index_defs(defs)
  local idx = {}
  for _, d in ipairs(defs or {}) do
    idx[key_of(d)] = d
  end
  return idx
end

local function lerp(a, b, t) return a + (b - a) * t end
local function clamp(x, lo, hi) return math.max(lo, math.min(hi, x)) end


-- float aléatoire dans [a, b] à partir d'un générateur entier
local function rnd_float(g, a, b)
  return a + (g:random(0, 1000000) / 1000000) * (b - a)
end

-- Classe un nom d'astéroïde -> famille, taille, is_promethium
-- Convention vanilla : "<famille>-asteroid-chunk" et "<taille>-<famille>-asteroid"
local function classify(name)
  local is_prom = name:find("promethium", 1, true) ~= nil
  local family, size

  if name:match("%-chunk$") then
    size = "chunk"
    family = name:gsub("%-asteroid%-chunk$", ""):gsub("%-chunk$", "")
  else
    for _, s in ipairs(SIZES) do
      local prefix = s .. "-"
      if s ~= "chunk" and name:sub(1, #prefix) == prefix then
        size = s
        family = name:sub(#prefix + 1):gsub("%-asteroid$", "")
        break
      end
    end
  end
  return family, size, is_prom
end

local gp_asteroid_spawn={}

-- Scanne data.raw.asteroid (vanilla + mods) et regroupe par famille/taille
function gp_asteroid_spawn.collect_asteroids()
  local families = {}
  for name in pairs(data.raw["asteroid"] or {}) do
    local family, size, is_prom = classify(name)
    if family and size then
      local f = families[family]
      if not f then
        f = { name = family, promethium = is_prom, sizes = {} }
        families[family] = f
      end
      f.sizes[size] = name
    else
      -- astéroïde custom non reconnu : traité individuellement, comme une famille à une seule taille
      local is_p = name:find("promethium", 1, true) ~= nil
      families[name] = { name = name, promethium = is_p, sizes = { custom = name } }
    end
  end
  for name,proto in pairs(data.raw["asteroid-chunk"] or {}) do
    if not (proto.parameter or name:find("unknown")) then
      local family, size, is_prom = classify(name)
      if family and size then
        local f = families[family]
        if not f then
          f = { name = family, promethium = is_prom, sizes = {} }
          families[family] = f
        end
        f.sizes[size] = name
      else
        -- astéroïde custom non reconnu : traité individuellement, comme une famille à une seule taille
        local is_p = name:find("promethium", 1, true) ~= nil
        families[name] = { name = name, promethium = is_p, sizes = { custom = name } }
      end
    end
  end
  return families
end

-- ---------- fonction principale ----------

function gp_asteroid_spawn.make_asteroids_spawn(type, rnd_gen, families)
  if type == "connection" then return {} end
  local density = DENSITY[type]
  if not density then return {} end

  local is_belt = (type == "asteroid_belt")
  local is_edge = (type == "system_edge")
  local result = {}

  -- familles candidates : le prométhium et huge uniquement dans les ceintures
  local candidates = {}
  for name, asteroids in pairs(families) do
    if is_belt or not asteroids.promethium then
      if not candidates[name] then candidates[name]={} end
      for size,name_ast in pairs(asteroids.sizes) do
        if is_belt or not size:find("huge") then
          candidates[name][size]=name_ast
        end
      end
    end
  end
  
  for category,asteroids in pairs(candidates) do
    for size,name in pairs(asteroids) do
      if rnd_gen:random()<0.8 and rnd_gen:random()<SIZE_PARAMS[size].chance then
        result[#result+1] = {
          type=name:find("chunk")and "asteroid-chunk" or "entity",
          asteroid=name,
          probability=SIZE_PARAMS[size].probability*density,
          speed=SIZE_PARAMS[size].speed*density,
          angle=SIZE_PARAMS[size].probability*density,
        }
      end
    end
  end

  table.sort(result, function(a, b) return a.asteroid < b.asteroid end)
  return result
end


-- from, to : listes de spawn defs de location (sortie de make_asteroids_spawn)
-- rnd_gen  : LuaRandomGenerator
-- retourne : asteroid_spawn_definitions pour une SpaceConnection (avec spawn_points)
function gp_asteroid_spawn.make_connection(from, to, rnd_gen,proto)
  local T = CONNECTION_TWEAK
  local from_idx, to_idx = index_defs(from), index_defs(to)
  local interstellar=proto.connection_type=="interstellar" and 0 or 1

  -- union des astéroïdes, triée -> déterministe
  local keys, seen = {}, {}
  for k in pairs(from_idx) do if not seen[k] then seen[k] = true; keys[#keys + 1] = k end end
  for k in pairs(to_idx)   do if not seen[k] then seen[k] = true; keys[#keys + 1] = k end end
  table.sort(keys)

  -- biais global : la connexion penche plus vers "from" ou plus vers "to"
  local bias = rnd_float(rnd_gen, -T.bias, T.bias)

  -- les mêmes t "tweakés" pour tous les astéroïdes -> transition cohérente
  local ts = {}
  for i, d in ipairs(T.points) do
    local t = clamp(d + bias + rnd_float(rnd_gen, -T.jitter, T.jitter), 0, 1)
    -- garde les t croissants
    if i > 1 and t < ts[i - 1] then t = ts[i - 1] end
    ts[i] = t
  end

  local result = {}
  for _, k in ipairs(keys) do
    local a, b = from_idx[k], to_idx[k]
    local ref = a or b
    local prom=1
    if k:find("promethium") then prom=0 end
    -- valeurs aux extrémités (probabilité 0 si absent d'un côté)
    local pa = a and a.probability or 0
    local pb = b and b.probability or 0
    local sa = (a or b).speed
    local sb = (b or a).speed
    local aa = (a and (a.angle_when_stopped or a.angle)) or (b.angle_when_stopped or b.angle)
    local ab = (b and (b.angle_when_stopped or b.angle)) or (a.angle_when_stopped or a.angle)

    local points = {
      { distance = 0, probability = pa, speed = sa, angle_when_stopped = aa },
    }
    for i, d in ipairs(T.points) do
      local t = ts[i]
      points[#points + 1] = {
        distance = d,
        probability =prom*interstellar* lerp(pa, pb, t) * rnd_gen:random(T.noise_prob[1], T.noise_prob[2]),--rnd_float(rnd_gen, T.noise_prob[1], T.noise_prob[2]),
        speed = lerp(sa, sb, t) * rnd_gen:random(T.noise_speed[1], T.noise_speed[2]),--rnd_float(rnd_gen, T.noise_speed[1], T.noise_speed[2]),
        angle_when_stopped = lerp(aa, ab, t),
      }
    end
    points[#points + 1] = { distance = 1, probability = pb, speed = sb, angle_when_stopped = ab }

    result[#result + 1] = {
      type = ref.type or "entity",
      asteroid = ref.asteroid,
      spawn_points = points,
    }
  end

  return result
end


return gp_asteroid_spawn