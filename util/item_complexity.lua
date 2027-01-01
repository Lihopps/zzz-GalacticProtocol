-- Complexité d'un item = nombre d'items/fluides différents nécessaires dans tout
-- son arbre de craft (avec la recette la plus simple), combiné à la profondeur.

local ITEM_TYPES = {
  "item",
  "item-with-entity-data", "item-with-inventory",
  "item-with-label", "item-with-tags",
  "space-platform-starter-pack",
} -- retirés : "ammo", "armor", "capsule", "gun", "module", "rail-planner", "spidertron-remote", "tool", "repair-tool"

-- Score = profondeur * DEPTH_WEIGHT + nombre d'items et fluides différents
local DEPTH_WEIGHT = 5 -- augmenter pour favoriser les longues chaînes

-- Recettes qui créent des boucles ou des raccourcis trompeurs
local function is_ignored(recipe)
  if recipe.parameter then return true end
  local name = recipe.name
  if name:match("%-recycling$") or name:match("%-barrel$") and
     (name:match("^empty%-") or name:match("%-barrel$") and recipe.subgroup == "fill-barrel") then
    return true
  end
  if recipe.category == "recycling" then return true end
  for _, c in pairs(recipe.categories or {}) do
    if c == "recycling" then return true end
  end
  return false
end

-- Gère {type=, name=} (2.0+) et {"iron-plate", 2} (1.1)
local function key(entry)
  return (entry.type or "item") .. "/" .. (entry.name or entry[1])
end

local function products(def) -- recette ou table "minable"
  if def.results then return def.results end
  if def.result then return { { type = "item", name = def.result } } end
  return {}
end

-- Ce qu'on récolte directement dans le monde : coût nul
local function find_raw(raw)
  local base = {}
  for _, proto_type in pairs({ "resource", "tree", "plant", "fish", "simple-entity", "asteroid-chunk" }) do
    for _, proto in pairs(raw[proto_type] or {}) do
      if proto.minable then
        for _, p in pairs(products(proto.minable)) do base[key(p)] = true end
      end
    end
  end
  for _, tile in pairs(raw.tile or {}) do
    if tile.fluid then base["fluid/" .. tile.fluid] = true end
  end
  return base
end

local function get_most_complex_item(raw)
  local recipes, produced = {}, {}
  for _, recipe in pairs(raw.recipe or {}) do
    if not is_ignored(recipe) then
      local r = recipe.normal or recipe -- 1.1 : normal / expensive
      local entry = { inputs = r.ingredients or {}, outputs = products(r) }
      recipes[#recipes + 1] = entry
      for _, p in pairs(entry.outputs) do produced[key(p)] = true end
    end
  end

  local info = {} -- clé -> { deps = set, size = n, depth = n }
  local raw_keys = find_raw(raw)
  local function base_info() return { deps = {}, size = 0, depth = 0 } end
  for k in pairs(raw_keys) do info[k] = base_info() end
  -- Tout ingrédient qu'aucune recette ne produit est aussi une base
  for _, r in pairs(recipes) do
    for _, i in pairs(r.inputs) do
      local k = key(i)
      if not produced[k] then info[k] = info[k] or base_info() end
    end
  end

  -- Propagation jusqu'à stabilisation (supporte les cycles)
  local changed = true
  while changed do
    changed = false
    for _, r in ipairs(recipes) do
      local deps, size, depth, ready = {}, 0, 0, true
      local function add(k)
        if not deps[k] then deps[k], size = true, size + 1 end
      end
      for _, ingredient in pairs(r.inputs) do
        local k = key(ingredient)
        local sub = info[k]
        if not sub then ready = false break end
        add(k)
        for d in pairs(sub.deps) do add(d) end
        depth = math.max(depth, sub.depth + 1)
      end
      if ready then
        for _, p in pairs(r.outputs) do
          local k = key(p)
          local old = info[k]
          if not raw_keys[k] and not deps[k] and (not old or size < old.size
              or (size == old.size and depth < old.depth)) then
            info[k] = { deps = deps, size = size, depth = depth }
            changed = true
          end
        end
      end
    end
  end

  -- Science packs = tout ce qu'un laboratoire consomme (marche aussi pour ceux des mods)
  local science_packs = {}
  for _, lab in pairs(raw.lab or {}) do
    for _, name in pairs(lab.inputs or {}) do science_packs[name] = true end
  end

  local best_name, best, best_type, best_score
  local candidate_types = { "fluid" }
  for _, t in ipairs(ITEM_TYPES) do candidate_types[#candidate_types + 1] = t end
  for _, item_type in ipairs(candidate_types) do
    local kind = item_type == "fluid" and "fluid" or "item"
    for name, proto in pairs(raw[item_type] or {}) do
      local i = info[kind .. "/" .. name]
      if i and not proto.hidden and not proto.parameter
          and not (kind == "item" and science_packs[name]) -- pas les science packs
          and not proto.place_as_equipment_result -- pas les équipements
          and not proto.place_result then -- ni les items qui posent une entité
        local score = i.depth * DEPTH_WEIGHT + i.size
        if not best or score > best_score
            or (score == best_score and i.depth > best.depth)
            or (score == best_score and i.depth == best.depth and name > best_name) then
          best_score = score
          best_name, best, best_type = name, i, item_type
        end
      end
    end
  end

  if not best then return nil end
  return raw[best_type][best_name], best.size, best.depth, best_score
end

return get_most_complex_item