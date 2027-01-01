local TWO_PI = 2 * math.pi
local BASE_POINTS = {
  { 0, 800 }, { 10, 600 }, { 15, 300 }, { 20, 200 }, { 25, 120 }, { 35, 60 }, { 50, 1 },
}
local BASE_YMAX = 800
local YMIN = 1 -- valeur fixe à la fin de la courbe


local util_math = {}

function util_math.hash(str)
  local h = 0
  for i = 1, #str do
    h = h * 32 + h + str:byte(i)
  end
  return h
end

function util_math.map(n, start1, stop1, start2, stop2)
  return ((n - start1) / (stop1 - start1)) * (stop2 - start2) + start2;
end

function util_math.map_color(n, start1, stop1, color1, color2)
  -- Facteur d'interpolation entre 0 et 1 (borné pour ne pas sortir des couleurs)
  local t = (n - start1) / (stop1 - start1)
  t = math.max(0, math.min(1, t))

  -- Accepte {r=, g=, b=} ou {1, 2, 3}
  local function channels(c)
    return c.r or c[1], c.g or c[2], c.b or c[3], c.a or c[4] or 1
  end

  local r1, g1, b1, a1 = channels(color1)
  local r2, g2, b2, a2 = channels(color2)

  return {
    r = r1 + (r2 - r1) * t,
    g = g1 + (g2 - g1) * t,
    b = b1 + (b2 - b1) * t,
    a = a1 + (a2 - a1) * t,
  }
end


-- (distance, orientation) -> cartésien
function util_math.polar_to_cartesian(distance, orientation)
  local a = orientation * TWO_PI
  return {
    x = distance * math.sin(a),
    y = -distance * math.cos(a),
  }
end

-- cartésien -> (distance, orientation)
function util_math.cartesian_to_polar(pos)
  local x = pos.x
  local y = pos.y
  local distance = math.sqrt(x * x + y * y)
  local orientation = math.atan2(x, -y) / TWO_PI   -- atan(x, -y) car 0 = nord
  if orientation < 0 then orientation = orientation + 1 end
  return { distance = distance, orientation = orientation }
end

function util_math.add_polar2(A, B)
  local a = util_math.polar_to_cartesian(A.distance, A.orientation)
  local b = util_math.polar_to_cartesian(B.distance, B.orientation)
  return util_math.cartesian_to_polar({ x = a.x + b.x, y = a.y + b.y })
end

function util_math.orientation_between(A, B)
  local dx, dy = B.x - A.x, B.y - A.y
  if dx == 0 and dy == 0 then return nil end -- A et B confondus : direction indéfinie
  local o = math.atan2(dx, -dy) / TWO_PI
  if o < 0 then o = o + 1 end
  if o >= 1 then o = 0 end
  return o
end

function util_math.clamp(v, lo, hi)
  if lo > hi then lo, hi = hi, lo end -- tolère des bornes inversées
  if v < lo then return lo end
  if v > hi then return hi end
  return v
end

function util_math.sorted_by_distance(planets, descending, origin)
  origin = origin or { x = 0, y = 0 }

  local names, dist = {}, {}
  for name, p in pairs(planets) do
    names[#names + 1] = name
    local dx, dy = p.position.x - origin.x, p.position.y - origin.y
    dist[name] = dx * dx + dy * dy -- distance² suffit pour comparer
  end

  table.sort(names, function(a, b)
    if dist[a] ~= dist[b] then
      if descending then return dist[a] > dist[b] end
      return dist[a] < dist[b]
    end
    return a < b -- départage les égalités : ordre déterministe
  end)

  return names -- ,dist
end

function util_math.find_name(gen, names)
  local name = names[gen:random(1, #names)]
  if gpobject_name[name] then
    return util_math.find_name(gen, names)
  end

  gpobject_name[name] = true
  return name
end

function util_math.make_curve_log(ymax, base, base_ymax)
  base = base or BASE_POINTS
  base_ymax = base_ymax or BASE_YMAX
  assert(ymax > 1, "ymax doit être > 1")

  local k = math.log(ymax) / math.log(base_ymax)
  local pts = {}
  for i, p in ipairs(base) do
    pts[i] = { p[1], math.log(p[2]) * k } -- on garde les log
  end

  return function(x)
    if x <= pts[1][1] then return math.exp(pts[1][2]) end
    if x >= pts[#pts][1] then return math.exp(pts[#pts][2]) end
    for i = 1, #pts - 1 do
      local x0, y0 = pts[i][1], pts[i][2]
      local x1, y1 = pts[i + 1][1], pts[i + 1][2]
      if x <= x1 then
        return math.exp(y0 + (x - x0) / (x1 - x0) * (y1 - y0))
      end
    end
  end
end

function util_math.planet_pos(object_1, object_2)
  local pos = util_math.add_polar2(object_1, object_2)
  return util_math.polar_to_cartesian(pos.distance, pos.orientation)
end

function util_math.compare(a, b)
  return a < b   
end


-- X entiers distincts dans [lo, hi], écart minimal `gap` entre deux valeurs
-- retourne une liste triée par ordre croissant
function util_math.random_spaced_integers(X, lo, hi, gap, rng)
  lo, hi, gap = lo or 10, hi or 45, gap or 3
 

  local max_count = math.floor((hi - lo) / gap) + 1   -- 12 pour 10..45, écart 3
  assert(X >= 0 and X == math.floor(X), "X doit être un entier >= 0")
  assert(X <= max_count, "X trop grand : " .. max_count .. " valeurs maximum")

  -- astuce : retirer (gap-1) à chaque rang ramène le problème à "X entiers distincts"
  local m = (hi - lo + 1) - (X - 1) * (gap - 1)   -- nombre de candidats
  local pool = {}
  for i = 1, m do pool[i] = i - 1 end

  -- tirage de X valeurs distinctes (Fisher-Yates partiel)
  local picked = {}
  for i = 1, X do
    local j = rng:random(i, m)
    pool[i], pool[j] = pool[j], pool[i]
    picked[i] = pool[i]
  end
  table.sort(picked)

  -- on remet les écarts : la i-ème valeur reçoit (i-1)*(gap-1) en plus
  local out = {}
  for i = 1, X do
    out[i] = lo + picked[i] + (i - 1) * (gap - 1)
  end
  return out
end


--- Renvoie un nombre aléatoire suivant une courbe de Gauss tronquée.
-- @param min  number  borne inférieure (jamais dépassée)
-- @param max  number  borne supérieure (jamais dépassée)
-- @param mode number  centre de la cloche (valeur la plus probable), entre min et max
-- @param sigma_div number (optionnel) largeur de la cloche : sigma = distance_max_au_mode / sigma_div
--                         défaut 3 → les bornes sont à ~3 écarts-types (cloche complète)
-- @return number
function util_math.random_gauss(gen,min, max, mode, sigma_div)
  assert(min <= max, "random_gauss: min doit être <= max")
  mode = math.max(min, math.min(max, mode))   -- mode forcé dans [min, max]
  if min == max then return min end

  -- Écart-type basé sur le côté le plus éloigné du centre
  local sigma = math.max(mode - min, max - mode) / (sigma_div or 3)

  for _ = 1, 100 do
    -- Box-Muller : deux uniformes -> une normale centrée réduite
    local u1 = 1 - gen:random()              -- ]0, 1], évite log(0)
    local u2 = gen:random()
    local n  = math.sqrt(-2 * math.log(u1)) * math.cos(2 * math.pi * u2)

    local v = mode + sigma * n
    if v >= min and v <= max then
      return v                                -- rejet : on retire si hors bornes
    end
  end

  return mode                                 -- filet de sécurité (quasi jamais atteint)
end

--- Renvoie x éléments tirés au hasard dans une liste, sans doublon.
-- @param list table   liste (tableau indexé de 1 à N)
-- @param x    number  nombre d'éléments à sortir
-- @return table       nouvelle liste de x éléments (ou N si x > N)
function util_math.random_sample(gen,list, x)
  local n = #list
  x = math.max(0, math.min(x, n))   -- x borné entre 0 et N

  -- Copie, pour ne pas modifier la liste d'origine
  local copy = {}
  for i = 1, n do copy[i] = list[i] end

  -- Fisher-Yates partiel : on ne mélange que les x premières positions
  for i = 1, x do
    local j = gen:random(i, n)
    copy[i], copy[j] = copy[j], copy[i]
  end

  -- On garde les x premiers
  local result = {}
  for i = 1, x do result[i] = copy[i] end
  return result
end


-- Normalise une couleur {r,g,b}, {r=,g=,b=} (0-1 ou 0-255)
function util_math.normalize_color(c)
  if not c then return nil end
  local r, g, b = c.r or c[1], c.g or c[2], c.b or c[3]
  if not (r and g and b) then return nil end
  if r > 1 or g > 1 or b > 1 then
    r, g, b = r / 255, g / 255, b / 255
  end
  return { r = r, g = g, b = b, a = 1 }
end

function util_math.getTints(color, amount)
    amount = amount or 0.3
    local r,g,b=color.r,color.g,color.b
    -- Teinte plus claire
    local light = {
        r = r + (1 - r) * amount,
        g = g + (1 - g) * amount,
        b = b + (1 - b) * amount
    }

    -- Teinte plus sombre
    local dark = {
        r = r * (1 - amount),
        g = g * (1 - amount),
        b = b * (1 - amount)
    }

    return light, dark
end

function util_math.weighted_random(dict)
  local total = 0
  for _, weight in pairs(dict) do
    total = total + weight
  end
  if total <= 0 then return nil end

  local roll = math.random() * total
  local cumulative = 0
  for name, weight in pairs(dict) do
    cumulative = cumulative + weight
    if roll < cumulative then
      return {name,weight}
    end
  end
end

function util_math.caesar_encrypt(text, shift)
    local result = {}

    shift = shift % 26

    for i = 1, #text do
        local char = text:sub(i, i)
        local byte = string.byte(char)

        if byte >= 65 and byte <= 90 then
            -- Uppercase A-Z
            byte = ((byte - 65 + shift) % 26) + 65

        elseif byte >= 97 and byte <= 122 then
            -- Lowercase a-z
            byte = ((byte - 97 + shift) % 26) + 97
        end

        result[#result + 1] = string.char(byte)
    end

    return table.concat(result)
end

function util_math.all_prerequisite(tech)
  for name,prere in pairs(tech.prerequisites) do
    if not prere.researched then
      return false
    end
  end
  return true
end

function util_math.get_random_name(gen_switch,proto)
    local names = {}
    for name,_ in pairs(data.raw.planet) do
        names[#names+1]=name
    end
    gen_switch:shuffle(names)

    local final_name=""
    for i=1,50 do
        final_name=names[gen_switch:random(1,#names)]
        if gp_planet_added[final_name] then 
            goto bas
        end
        local distance=data.raw.planet[final_name].distance
        if proto.distance >= distance - 10 and proto.distance <= distance + 10 then
            break
        end

        ::bas::
    end
    
    
    if gp_planet_added[final_name] then 
        return get_random_name(gen_switch)
    else
        return final_name
    end
    
end

return util_math
