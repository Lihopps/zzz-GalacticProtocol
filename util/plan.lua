local plan={}

---Plance N point a min d des autres et au plus D d'un autre
---@param N any total point
---@param d any distance min
---@param D any distance max
---@param rng any random generator
---@param max_attempts any  max attempts pour boucle
---@return table
function plan.place_points(N, d, D, rng, max_attempts)
  max_attempts = max_attempts or 50

  local points = { {x = 0, y = 0} }  -- point initial
  local d2 = d * d

  local function far_enough(x, y)
    for i = 1, #points do
      local dx, dy = x - points[i].x, y - points[i].y
      if dx * dx + dy * dy < d2 then return false end
    end
    return true
  end

  local failures = 0
  while #points < N do
    -- point parent choisi au hasard parmi ceux déjà placés
    local parent = points[rng:random(1, #points)]

    -- position aléatoire dans la couronne [d, D] autour du parent
    local angle = rng:random() * 2 * math.pi
    local r = math.sqrt(d2 + rng:random() * (D * D - d2))  -- uniforme sur la surface
    local x = parent.x + r * math.cos(angle)
    local y = parent.y + r * math.sin(angle)

    if far_enough(x, y) then
      points[#points + 1] = {x = x, y = y}
      failures = 0
    else
      failures = failures + 1
      if failures >= max_attempts * #points then
        break  -- plus de place disponible (D trop petit par rapport à d et N)
      end
    end
  end

  return points
end

---Construit le graph de connection entre les positions (renvoi la meme table mais a jour)
---@param planets any la tables des system avec et position en x,y de tout les emplacement de system
---@return any 
function plan.triangulate(planets)
  -- ordre stable (déterminisme : pairs() ne garantit pas l'ordre)
  local names = {}
  for name in pairs(planets) do names[#names + 1] = name end
  table.sort(names)
  local n = #names

  local pts = {}
  local minx, miny, maxx, maxy = math.huge, math.huge, -math.huge, -math.huge
  for i, name in ipairs(names) do
    local p = planets[name].position
    pts[i] = {x = p.x, y = p.y}
    minx, maxx = math.min(minx, p.x), math.max(maxx, p.x)
    miny, maxy = math.min(miny, p.y), math.max(maxy, p.y)
  end

  -- super-triangle englobant tous les points
  local m = math.max(maxx - minx, maxy - miny, 1) * 100
  local cx, cy = (minx + maxx) / 2, (miny + maxy) / 2
  pts[n + 1] = {x = cx - m, y = cy - m}
  pts[n + 2] = {x = cx,     y = cy + m}
  pts[n + 3] = {x = cx + m, y = cy - m}

  -- test "p est dans le cercle circonscrit de (a,b,c)" (triangle orienté CCW)
  local function in_circle(a, b, c, p)
    local adx, ady = a.x - p.x, a.y - p.y
    local bdx, bdy = b.x - p.x, b.y - p.y
    local cdx, cdy = c.x - p.x, c.y - p.y
    local det = (adx*adx + ady*ady) * (bdx*cdy - cdx*bdy)
              - (bdx*bdx + bdy*bdy) * (adx*cdy - cdx*ady)
              + (cdx*cdx + cdy*cdy) * (adx*bdy - bdx*ady)
    return det > 0
  end

  local function make_tri(i, j, k)
    local a, b, c = pts[i], pts[j], pts[k]
    local orient = (b.x - a.x) * (c.y - a.y) - (b.y - a.y) * (c.x - a.x)
    if orient < 0 then j, k = k, j end  -- force CCW
    return {i, j, k}
  end

  local tris = { make_tri(n + 1, n + 2, n + 3) }

  for pi = 1, n do
    local p = pts[pi]
    local bad, keep = {}, {}
    for _, t in ipairs(tris) do
      if in_circle(pts[t[1]], pts[t[2]], pts[t[3]], p) then
        bad[#bad + 1] = t
      else
        keep[#keep + 1] = t
      end
    end

    -- arêtes du contour du "trou" = arêtes présentes une seule fois
    local count, edge_of = {}, {}
    for _, t in ipairs(bad) do
      for e = 1, 3 do
        local a, b = t[e], t[e % 3 + 1]
        local key = math.min(a, b) .. "," .. math.max(a, b)
        count[key] = (count[key] or 0) + 1
        edge_of[key] = {a, b}
      end
    end
    for key, c in pairs(count) do
      if c == 1 then
        local e = edge_of[key]
        keep[#keep + 1] = make_tri(e[1], e[2], pi)
      end
    end
    tris = keep
  end

  -- remplir connection (sans doublons) en ignorant les sommets du super-triangle
  local links = {}
  for i = 1, n do links[i] = {} end
  for _, t in ipairs(tris) do
    for e = 1, 3 do
      local a, b = t[e], t[e % 3 + 1]
      if a <= n and b <= n then
        links[a][b] = true
        links[b][a] = true
      end
    end
  end

  for i = 1, n do
    local conn = {}
    for j in pairs(links[i]) do conn[#conn + 1] = names[j] end
    table.sort(conn)  -- ordre stable
    planets[names[i]].connection = conn
  end

  return planets
end


function plan.apply_density(planets, density, rng, short_bias)
  density = math.max(0, math.min(1, density or 1))
  short_bias = short_bias or 0  -- 0..1 : favorise les liens courts

  -- ordre stable
  local names = {}
  for name in pairs(planets) do names[#names + 1] = name end
  table.sort(names)
  local index = {}
  for i, name in ipairs(names) do index[name] = i end

  -- arêtes uniques (a < b) avec leur longueur
  local edges = {}
  local minlen, maxlen = math.huge, 0
  for i, name in ipairs(names) do
    local p = planets[name].position
    for _, other in ipairs(planets[name].connection) do
      local j = index[other]
      if j and i < j then
        local q = planets[other].position
        local len = math.sqrt((p.x - q.x)^2 + (p.y - q.y)^2)
        edges[#edges + 1] = {a = i, b = j, len = len}
        minlen, maxlen = math.min(minlen, len), math.max(maxlen, len)
      end
    end
  end
  table.sort(edges, function(e1, e2)
    if e1.len ~= e2.len then return e1.len < e2.len end
    if e1.a ~= e2.a then return e1.a < e2.a end
    return e1.b < e2.b
  end)

  -- Kruskal (union-find) : arbre couvrant minimal
  local parent = {}
  for i = 1, #names do parent[i] = i end
  local function find(x)
    while parent[x] ~= x do
      parent[x] = parent[parent[x]]
      x = parent[x]
    end
    return x
  end

  local kept = {}
  for _, e in ipairs(edges) do
    local ra, rb = find(e.a), find(e.b)
    if ra ~= rb then
      parent[ra] = rb
      kept[#kept + 1] = e
    else
      -- arête hors arbre : gardée selon la densité
      local t = (maxlen > minlen) and (e.len - minlen) / (maxlen - minlen) or 0
      local p = density * (1 - short_bias * t)
      if rng:random() < p then kept[#kept + 1] = e end
    end
  end

  -- reconstruire connection
  local links = {}
  for i = 1, #names do links[i] = {} end
  for _, e in ipairs(kept) do
    links[e.a][#links[e.a] + 1] = names[e.b]
    links[e.b][#links[e.b] + 1] = names[e.a]
  end
  for i, name in ipairs(names) do
    table.sort(links[i])
    planets[name].connection = links[i]
  end

  return planets
end

return plan