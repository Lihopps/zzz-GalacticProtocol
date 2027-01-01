-- Procedural planet description from a planet prototype.
-- Returns a LocalisedString built from fragments in locale/en/planet-description.cfg.
-- Must run in data-final-fixes (it inspects data.raw).
-- IMPORTANT: pass the whole planet prototype (not planet.map_gen_settings),
-- otherwise lightning_properties / entities_require_heating are invisible.

local PREFIX = "planet-desc."
local MAX_PARTS = 19 -- LocalisedString tables are limited to 20 entries

-- Tunables
-- lightnings_per_chunk_per_tick is read as "1 strike every 1/rate seconds" (1/5 = every 5 s = a lot, 1/20 = every 20 s = few)
local LIGHTNING_INTERVAL = { extreme = 3, frequent = 8, normal = 15 } -- max seconds between strikes for each tier
local TERRITORY_SIZE = { small = 5, large = 20 }                       -- minimum_territory_size
local MAX_LABELS = 6

----------------------------------------------------------------
-- Generic helpers
----------------------------------------------------------------
local function L(key, ...)
  local t = { PREFIX .. key }
  for i = 1, select("#", ...) do
    local v = select(i, ...)
    if type(v) == "number" then
      -- data stage: numbers are not valid LocalisedString parameters
      v = (v == math.floor(v)) and string.format("%d", v) or tostring(v)
    elseif type(v) == "boolean" then
      v = tostring(v)
    end
    t[#t + 1] = v
  end
  return t
end

local function concat(parts)
  if #parts == 0 then return "" end
  if #parts == 1 then return parts[1] end
  if #parts <= MAX_PARTS then
    local r = { "" }
    for i, p in ipairs(parts) do r[i + 1] = p end
    return r
  end
  local groups = {}
  for i = 1, #parts, MAX_PARTS do
    local chunk = {}
    for j = i, math.min(i + MAX_PARTS - 1, #parts) do chunk[#chunk + 1] = parts[j] end
    groups[#groups + 1] = concat(chunk)
  end
  return concat(groups)
end

-- "a", "a and b", "a, b and c"
local function list(items)
  local n = #items
  if n == 0 then return "" end
  if n == 1 then return items[1] end
  local parts = {}
  for i, item in ipairs(items) do
    if i > 1 then
      if i == n then
        parts[#parts + 1] = " "
        parts[#parts + 1] = L("list-and")
        parts[#parts + 1] = " "
      else
        parts[#parts + 1] = ", "
      end
    end
    parts[#parts + 1] = item
  end
  return concat(parts)
end

-- Sorted keys => deterministic output (pairs() order must never matter in the data stage)
local function sorted_keys(t)
  local keys = {}
  if type(t) == "table" then for k in pairs(t) do keys[#keys + 1] = k end end
  table.sort(keys)
  return keys
end

local function count(t)
  local n = 0
  if type(t) == "table" then for _ in pairs(t) do n = n + 1 end end
  return n
end

local function num(v, default)
  v = tonumber(v)
  if v == nil then return default end
  return v
end

-- Word matching: the name is split into alphabetic words ("soil-dirt-3" -> soil, dirt)
-- and a pattern matches a word that STARTS with it. So "oil" no longer matches "soil".
local function words(str)
  local t = {}
  for w in tostring(str):lower():gmatch("%a+") do t[#t + 1] = w end
  return t
end

local function has(name, patterns)
  if not name then return false end
  for _, w in ipairs(words(name)) do
    for _, p in ipairs(patterns) do
      if w:sub(1, #p) == p then return true end
    end
  end
  return false
end

local function first_kind(str, kinds)
  for _, kind in ipairs(kinds) do
    if has(str, kind[2]) then return kind[1] end
  end
end

local function match_kinds(str, kinds)
  local out = {}
  if not str then return out end
  for _, kind in ipairs(kinds) do
    if has(str, kind[2]) then out[#out + 1] = kind[1] end
  end
  return out
end

local function top_keys(counts, limit)
  local keys = sorted_keys(counts)
  table.sort(keys, function(a, b)
    if counts[a] ~= counts[b] then return counts[a] > counts[b] end
    return a < b
  end)
  local out = {}
  for i = 1, math.min(limit, #keys) do out[i] = keys[i] end
  return out
end

local function proto(category, name)
  local t = data and data.raw and data.raw[category]
  return t and t[name]
end

local function expr_string(v)
  if type(v) == "string" and not tonumber(v) then return v:lower() end
end

local function tier(score)
  if score <= 0 then return "none" end
  if score >= 1.5 then return "high" end
  if score <= 0.6 then return "low" end
  return "normal"
end

local function add(list_, x) if x then list_[#list_ + 1] = x end end

-- Joins sentences with a single space (no line break)
local function paragraph(sentences)
  local parts = {}
  for _, s in ipairs(sentences) do
    if #parts > 0 then parts[#parts + 1] = " " end
    parts[#parts + 1] = s
  end
  if #parts == 0 then return nil end
  return concat(parts)
end

----------------------------------------------------------------
-- Keyword tables (extend freely for your own planets)
----------------------------------------------------------------
local LIQUID_KINDS = {
  { "lava",    { "lava", "magma" } },
  { "oil",     { "oil", "crude" } },
  { "ammonia", { "ammonia" } },
  { "water",   { "water", "deepwater" } },
}

local SURFACE_KINDS = {
  { "ice",       { "snow", "ice", "frozen", "brash" } },
  { "volcanic",  { "volcanic", "ash", "basalt" } },
  { "desert",    { "desert", "sand", "dune" } },
  { "grassland", { "grass" } },
  { "wetland",   { "mud", "wetland", "swamp", "jelly" } },
  { "dust",      { "dust", "fulgoran" } },
  { "rocky",     { "rock", "stone", "cobble", "gravel" } },
  { "dirt",      { "dirt", "soil", "clay" } },
}

local ELEVATION_KINDS = {
  { "islands",   { "island", "archipelago" } },
  { "lakes",     { "lake" } },
  { "oceans",    { "ocean" } },
  { "mountains", { "mountain", "peak", "ridge" } },
  { "plateaus",  { "plateau", "mesa" } },
  { "craters",   { "crater" } },
  { "canyons",   { "canyon", "gorge", "chasm" } },
  { "flat",      { "flat", "plain" } },
}

local COLD_WORDS  = { "frozen", "ice", "snow", "cold", "arctic" }
local HOT_WORDS   = { "hot", "lava", "volcan", "scorch", "magma", "fire" }
local ARID_WORDS  = { "arid", "dry", "desert" }
local HUMID_WORDS = { "wet", "humid", "swamp", "jungle", "rain" }

-- Fallback names when a keyword is found in a property name but no prototype matches
local KEYWORD_CONTROLS = {
  { "water", "water" }, { "tree", "trees" }, { "enemy", "enemy-base" }, { "cliff", "cliffs" },
}

-- property_expression_names keys that never carry "<name>-<freq>-<size>" data
local SKIP_KEYS = {
  elevation = true, temperature = true, moisture = true, aux = true, cliffiness = true,
  ["cliff-elevation"] = true, ["enemy-base-intensity"] = true, ["enemy-base-radius"] = true,
}

local ENTITY_TYPES = { "tree", "fish", "plant", "simple-entity", "unit-spawner", "turret", "resource", "cliff" }
local PREFERRED_TYPES = { "segmented-unit", "unit", "spider-unit", "unit-spawner", "turret",
                          "lightning-attractor", "resource", "tree" }

local START_PRESETS = { none = 0, ["very-low"] = 0.35, low = 0.6, normal = 1, high = 1.6, ["very-high"] = 2.5 }

----------------------------------------------------------------
-- Entity lookup (localised label with rich-text icon)
----------------------------------------------------------------
local entity_cache = {}

local function entity_proto(name)
  if entity_cache[name] ~= nil then return entity_cache[name] or nil end
  local found = false
  for _, t in ipairs(PREFERRED_TYPES) do
    local p = proto(t, name)
    if p then found = p; break end
  end
  if not found and data and data.raw then
    for _, t in ipairs(sorted_keys(data.raw)) do
      local p = data.raw[t][name]
      if type(p) == "table" and (p.collision_box or p.selection_box or p.max_health) then
        found = p
        break
      end
    end
  end
  entity_cache[name] = found
  return found or nil
end

local function entity_label(name)
  local p = entity_proto(name)
  if not p then return name end
  return concat({ "[entity=" .. name .. "] ", p.localised_name or { "entity-name." .. name } })
end

----------------------------------------------------------------
-- Names containing numbers: "<name>-<frequency>-<size|richness>"
-- Numbers go from 1 (very low) to 12 (very high), 6 = normal (x1.0)
----------------------------------------------------------------
local function scale12(n)
  n = math.max(1, math.min(12, n))
  if n <= 6 then return 0.2 + 0.8 * (n - 1) / 5 end -- 1 -> 0.2 ... 6 -> 1.0
  return 1 + 2 * (n - 6) / 6                          -- 6 -> 1.0 ... 12 -> 3.0
end

local function norm(s) return (s:lower():gsub("_", "-")) end

local function numbers_in(str)
  local out = {}
  for n in str:gmatch("%d+%.?%d*") do
    local v = tonumber(n)
    if v then out[#out + 1] = v end
  end
  return out
end

local function base_name(str)
  local s = str:lower():gsub("%d+%.?%d*", "")
  s = s:gsub("[%-_:%s%.]+", "-"):gsub("^%-+", ""):gsub("%-+$", "")
  s = s:gsub("^control%-", "")
  return s
end

local function build_known(eff)
  local known = {}
  local resources = data and data.raw and data.raw.resource or {}
  for _, name in ipairs(sorted_keys(resources)) do
    local ctl = resources[name].autoplace and resources[name].autoplace.control
    known[norm(name)] = ctl or name
  end
  local controls = data and data.raw and data.raw["autoplace-control"] or {}
  for _, name in ipairs(sorted_keys(controls)) do known[norm(name)] = name end
  for _, name in ipairs(sorted_keys(eff)) do known[norm(name)] = name end
  return known
end

local function resolve_name(str, known)
  local base = base_name(str)
  if base == "" then return nil end
  if known[base] then return known[base] end
  for _, kw in ipairs(KEYWORD_CONTROLS) do
    if base:find(kw[1], 1, true) then return kw[2] end
  end
end

----------------------------------------------------------------
-- Effective autoplace controls
-- = explicit autoplace_controls
--   + controls deduced from autoplace_settings
--   + overrides from property_expression_names
-- Each entry: { frequency, size, richness, category, resource?, derived? }
----------------------------------------------------------------
local function control_category(name)
  local p = proto("autoplace-control", name)
  if p and p.category then return p.category end
  local n = name:lower()
  if n == "water" or n == "trees" then return "terrain" end
  if n:find("cliff", 1, true) then return "cliff" end
  if n:find("enemy", 1, true) then return "enemy" end
  return "resource"
end

local function new_entry(src, category, resource, derived)
  src = type(src) == "table" and src or {}
  return {
    frequency = num(src.frequency, 1),
    size = num(src.size, 1),
    richness = num(src.richness, 1),
    category = category,
    resource = resource,
    derived = derived,
  }
end

local function score(e) return e.frequency * e.size * e.richness end

local function find_control(eff, patterns, category)
  for _, name in ipairs(sorted_keys(eff)) do
    local e = eff[name]
    if (not category or e.category == category) and has(name, patterns) then
      return name, e
    end
  end
end

local function apply_modifiers(eff, ensure, props)
  local known = build_known(eff)
  for _, key in ipairs(sorted_keys(props)) do
    local value = props[key]
    local cname, field = key:match("^control:(.+):(%a+)$")
    if SKIP_KEYS[key] then
      -- handled elsewhere (climate / relief / cliffs / enemies)
    elseif cname and (field == "frequency" or field == "size" or field == "richness") then
      -- Vanilla-style: ["control:iron-ore:richness"] = 2 (raw multiplier, not the 1-12 scale)
      local v = tonumber(value)
      local target = v and resolve_name(cname, known)
      if target then ensure(target)[field] = v end
    else
      -- Numbers embedded in the name (key, or string value):
      -- 1st = frequency, 2nd = size (or richness for resources), both on the 1-12 scale
      local sources = { key }
      if type(value) == "string" then sources[2] = value end
      for _, str in ipairs(sources) do
        local nums = numbers_in(str)
        if #nums > 0 then
          local target = resolve_name(str, known)
          if target then
            local e = ensure(target)
            e.frequency = scale12(nums[1])
            if nums[2] then
              local v = scale12(nums[2])
              if e.category == "resource" then e.richness = v else e.size = v end
            end
            break
          end
        end
      end
    end
  end
end

local function build_controls(mgs, entity_settings, liquid_size, props)
  local eff = {}

  local function ensure(key, category, src, resource)
    local e = eff[key]
    if not e then
      category = category or control_category(key)
      resource = resource or (category == "resource" and proto("resource", key) and key) or nil
      e = new_entry(src, category, resource, true)
      eff[key] = e
    end
    return e
  end

  -- 1. explicit controls
  local controls = mgs.autoplace_controls or {}
  for _, name in ipairs(sorted_keys(controls)) do
    eff[name] = new_entry(controls[name], control_category(name))
  end

  -- 2. complete from autoplace_settings.entity
  for _, name in ipairs(sorted_keys(entity_settings)) do
    local s = entity_settings[name]
    local res = proto("resource", name)
    if res then
      local ctl = res.autoplace and res.autoplace.control
      ensure(ctl or name, "resource", s, name)
    elseif proto("tree", name) then
      local t = proto("tree", name)
      ensure(t.autoplace and t.autoplace.control or "trees", "terrain", s)
    elseif proto("unit-spawner", name) or proto("turret", name) then
      local p = proto("unit-spawner", name) or proto("turret", name)
      ensure(p.autoplace and p.autoplace.control or "enemy-base", "enemy", s)
    elseif proto("cliff", name) then
      ensure("cliffs", "cliff", s)
    end
  end

  -- 3. complete from liquid tiles
  if liquid_size and not find_control(eff, { "water", "ocean", "lake" }) then
    ensure("water", "terrain", { size = liquid_size })
  end

  -- 4. property_expression_names overrides
  apply_modifiers(eff, ensure, props)

  return eff
end

----------------------------------------------------------------
-- Resources & terrain controls
----------------------------------------------------------------
local function build_resource_index()
  local index = {}
  local resources = data and data.raw and data.raw.resource or {}
  for _, name in ipairs(sorted_keys(resources)) do
    local autoplace = resources[name].autoplace
    local ctl = autoplace and autoplace.control
    if ctl and not index[ctl] then index[ctl] = name end
  end
  return index
end

local function resource_label(key, entry, index)
  local res_name = entry.resource or index[key]
  local res = res_name and proto("resource", res_name)
  if res then
    return concat({ "[entity=" .. res_name .. "] ", res.localised_name or { "entity-name." .. res_name } })
  end
  return { "autoplace-control-names." .. key }
end

local function analyse_resources(eff)
  local index = build_resource_index()
  local groups = { high = {}, normal = {}, low = {} }
  local any, found = false, false
  for _, name in ipairs(sorted_keys(eff)) do
    local e = eff[name]
    if e.category == "resource" then
      any = true
      local t = tier(score(e))
      if groups[t] then
        add(groups[t], resource_label(name, e, index))
        found = true
      end
    end
  end
  local out = {}
  if found then
    for _, t in ipairs({ "high", "normal", "low" }) do
      if #groups[t] > 0 then add(out, L("resources-" .. t, list(groups[t]))) end
    end
  elseif any or next(eff) ~= nil then
    add(out, L("resources-none"))
  end
  return out
end

local function analyse_features(eff)
  local names = {}
  for _, name in ipairs(sorted_keys(eff)) do
    local e = eff[name]
    if e.category == "terrain"
       and not has(name, { "water", "ocean", "lake", "tree" })
       and score(e) > 0 then
      add(names, { "autoplace-control-names." .. name })
    end
  end
  if #names == 0 then return nil end
  return L("terrain-features", list(names))
end

----------------------------------------------------------------
-- Tiles / entities
----------------------------------------------------------------
-- Liquid kind of a tile: the tile's fluid wins, the name is only a fallback.
-- Returns "water" / "lava" / "oil" / "ammonia", or "fluid:<name>" for any other fluid.
local function tile_liquid(name, p)
  if p and p.fluid then
    local fluid = tostring(p.fluid)
    return first_kind(fluid, LIQUID_KINDS) or ("fluid:" .. fluid)
  end
  return first_kind(name, LIQUID_KINDS)
end

local function liquid_label(key)
  if key:sub(1, 6) == "fluid:" then
    local f = key:sub(7)
    local p = proto("fluid", f)
    return (p and p.localised_name) or { "fluid-name." .. f }
  end
  return L("liquid-" .. key)
end

local function analyse_tiles(tile_settings)
  local surface, liquid, total = {}, {}, 0
  local liquid_sum, liquid_n = 0, 0
  for _, name in ipairs(sorted_keys(tile_settings)) do
    total = total + 1
    local kind = tile_liquid(name, proto("tile", name))
    if kind then
      liquid[kind] = (liquid[kind] or 0) + 1
      local s = tile_settings[name]
      liquid_sum = liquid_sum + (type(s) == "table" and num(s.size, 1) or 1)
      liquid_n = liquid_n + 1
    else
      kind = first_kind(name, SURFACE_KINDS)
      if kind then surface[kind] = (surface[kind] or 0) + 1 end
    end
  end
  local liquid_size = liquid_n > 0 and liquid_sum / liquid_n or nil
  return surface, liquid, total, liquid_size
end

local function entity_type(name)
  for _, t in ipairs(ENTITY_TYPES) do
    if proto(t, name) then return t end
  end
end

local function analyse_entities(entity_settings)
  local kinds = {}
  for _, name in ipairs(sorted_keys(entity_settings)) do
    local t = entity_type(name)
    if t == "tree" or (not t and has(name, { "tree" })) then
      kinds.tree = true
    elseif t == "fish" or (not t and has(name, { "fish" })) then
      kinds.fish = true
    elseif t == "plant" then
      kinds.plant = true
    elseif t == "unit-spawner" or t == "turret" then
      kinds.spawner = true
    elseif t == "cliff" then
      kinds.cliff = true
    elseif (t == "simple-entity" or not t) and has(name, { "rock", "boulder", "stone" }) then
      kinds.rock = true
    end
  end
  return kinds
end

----------------------------------------------------------------
-- Individual analyses
----------------------------------------------------------------
local function analyse_climate(props)
  local out = {}
  local t = props.temperature
  local tn = tonumber(t)
  if tn then
    add(out, tn <= -20 and "freezing" or tn <= 5 and "cold" or tn <= 25 and "temperate"
             or tn <= 60 and "warm" or "scorching")
  else
    local s = expr_string(t)
    if has(s, COLD_WORDS) then add(out, "cold") elseif has(s, HOT_WORDS) then add(out, "scorching") end
  end
  local m = props.moisture
  local mn = tonumber(m)
  if mn then
    if mn <= 0.25 then add(out, "arid") elseif mn >= 0.75 then add(out, "humid") end
  else
    local s = expr_string(m)
    if has(s, ARID_WORDS) then add(out, "arid") elseif has(s, HUMID_WORDS) then add(out, "humid") end
  end
  return out
end

local function analyse_relief(props)
  local out = {}
  local e = props.elevation
  local en = tonumber(e)
  if en then
    add(out, en < 0 and "flooded" or "flat")
  else
    out = match_kinds(expr_string(e), ELEVATION_KINDS)
  end
  while #out > 3 do out[#out] = nil end
  return out
end

local function analyse_water(mgs, eff, liquids, tile_count)
  local _, c = find_control(eff, { "water", "ocean", "lake" })
  local has_liquid = #liquids > 0
  if not c and not has_liquid and mgs.water == nil then
    if tile_count > 0 then return { L("water-none") } end
    return {}
  end
  local coverage = (c and c.size or 1) * num(mgs.water, 1)
  if c and c.frequency <= 0 then coverage = 0 end
  if coverage <= 0 then return { L("water-none") } end

  local names = {}
  if has_liquid then
    for _, k in ipairs(liquids) do add(names, liquid_label(k)) end
  else
    add(names, L("liquid-water"))
  end
  local key = coverage >= 1.5 and "water-abundant" or coverage <= 0.6 and "water-scarce" or "water-normal"
  local out = { L(key, list(names)) }

  local seg = tonumber(mgs.terrain_segmentation)
  if seg then
    if seg >= 2 then add(out, L("segmentation-high"))
    elseif seg <= 0.5 then add(out, L("segmentation-low")) end
  end
  return out
end

local function analyse_cliffs(mgs, eff, props, kinds)
  local cs = type(mgs.cliff_settings) == "table" and mgs.cliff_settings or nil
  local entry = cs and cs.control and eff[cs.control] or select(2, find_control(eff, { "cliff" }, "cliff"))
  if not cs and not entry and not kinds.cliff then return nil end

  if cs and cs.richness ~= nil and num(cs.richness, 1) <= 0 then return L("cliffs-none") end
  local cliffiness = tonumber(props.cliffiness)
  if cliffiness and cliffiness <= 0 then return L("cliffs-none") end

  local density = entry and score(entry) or 1
  local interval = cs and num(cs.cliff_elevation_interval, 40) or 40
  if interval > 0 then density = density * 40 / interval end
  return L("cliffs-" .. tier(density))
end

local function analyse_trees(eff, kinds)
  local _, c = find_control(eff, { "tree" })
  if not c and not kinds.tree then return nil end
  return L("trees-" .. tier(c and score(c) or 1))
end

local function analyse_enemies(mgs, eff, props, kinds)
  local best
  for _, name in ipairs(sorted_keys(eff)) do
    if eff[name].category == "enemy" then
      best = math.max(best or 0, score(eff[name]))
    end
  end
  local intensity = tonumber(props["enemy-base-intensity"])
  if intensity and intensity <= 0 then best = 0 end
  if best == nil then
    if not kinds.spawner then return nil end
    best = 1
  end
  if best <= 0 then return L("enemies-none") end
  if mgs.peaceful_mode then return L("enemies-peaceful") end
  return L("enemies-" .. tier(best))
end

-- Territory-based enemies (e.g. demolishers)
local function analyse_territory(ts)
  local out = {}
  if type(ts) ~= "table" then return out end
  local labels, seen = {}, {}
  if type(ts.units) == "table" then
    for _, u in ipairs(ts.units) do
      if type(u) == "string" and not seen[u] and #labels < MAX_LABELS then
        seen[u] = true
        add(labels, entity_label(u))
      end
    end
  end
  if #labels > 0 then
    add(out, L("territory", list(labels)))
  else
    add(out, L("territory-generic"))
  end
  local size = tonumber(ts.minimum_territory_size)
  if size then
    if size >= TERRITORY_SIZE.large then add(out, L("territory-large"))
    elseif size <= TERRITORY_SIZE.small then add(out, L("territory-small")) end
  end
  return out
end

-- planet.lightning_properties
local function rule_labels(rules, positive_only)
  local out, seen = {}, {}
  if type(rules) ~= "table" then return out end
  for _, r in ipairs(rules) do
    if type(r) == "table" and r.type == "prototype" and type(r.string) == "string"
       and not seen[r.string] and #out < MAX_LABELS
       and (not positive_only or num(r.priority_bonus, 0) > 0) then
      seen[r.string] = true
      add(out, entity_label(r.string))
    end
  end
  return out
end

local function analyse_lightning(lp)
  local out = {}
  if type(lp) ~= "table" then return out end

  local rate = tonumber(lp.lightnings_per_chunk_per_tick)
  if rate and rate <= 0 then return out end -- explicitly disabled

  if not rate then
    add(out, L("lightning-unknown")) -- lightning_properties exists but no explicit rate
  else
    local interval =(1/ rate)/60 -- seconds between two strikes (1/5 -> 5 s, 1/20 -> 20 s)
    local key = interval <= LIGHTNING_INTERVAL.extreme and "extreme"
             or interval <= LIGHTNING_INTERVAL.frequent and "frequent"
             or interval <= LIGHTNING_INTERVAL.normal and "normal"
             or "rare"
    add(out, L("lightning-" .. key, math.max(1, math.floor(interval + 0.5))))
  end

  -- local attracted = rule_labels(lp.priority_rules, true)
  -- if #attracted > 0 then add(out, L("lightning-attracted", list(attracted))) end
  -- local spared = rule_labels(lp.exemption_rules, false)
  -- if #spared > 0 then add(out, L("lightning-spared", list(spared))) end
  return out
end

local function analyse_start(mgs)
  local out = {}
  local sa = mgs.starting_area
  sa = tonumber(sa) or START_PRESETS[sa]
  if sa then
    if sa <= 0 then add(out, L("start-none"))
    elseif sa >= 1.5 then add(out, L("start-large"))
    elseif sa <= 0.6 then add(out, L("start-small")) end
  end
  if type(mgs.starting_points) == "table" and #mgs.starting_points > 1 then
    add(out, L("start-multiple", #mgs.starting_points))
  end
  local w, h = num(mgs.width, 0), num(mgs.height, 0)
  if w > 0 or h > 0 then
    add(out, L("size-limited", w > 0 and w or L("size-unlimited"), h > 0 and h or L("size-unlimited")))
  end
  return out
end

----------------------------------------------------------------
-- Main: takes the planet prototype (or a bare map_gen_settings)
----------------------------------------------------------------
local describe={}

function describe.generate(planet)
  planet = type(planet) == "table" and planet or {}
  local mgs = planet.map_gen_settings
  if type(mgs) ~= "table" then
    if planet.autoplace_controls or planet.autoplace_settings or planet.property_expression_names then
      mgs = planet -- a bare map_gen_settings was passed (hazards will be unavailable)
    else
      mgs = {}
    end
  end

  local props    = mgs.property_expression_names or {}
  local settings = mgs.autoplace_settings or {}

  local tile_settings   = settings.tile and settings.tile.settings or {}
  local entity_settings = settings.entity and settings.entity.settings or {}
  local decor_settings  = settings.decorative and settings.decorative.settings or {}

  local surface, liquid, tile_count, liquid_size = analyse_tiles(tile_settings)
  local kinds = analyse_entities(entity_settings)
  local liquid_keys = top_keys(liquid, 3)
  local eff = build_controls(mgs, entity_settings, liquid_size, props)

  local s = {} -- all sentences, in reading order

  -- 1. Geography
  local surface_names = {}
  for _, k in ipairs(top_keys(surface, 3)) do add(surface_names, L("surface-" .. k)) end
  if #surface_names > 0 then
    add(s, L("terrain", list(surface_names)))
  elseif tile_count > 0 then
    add(s, L("terrain-generic"))
  end
  if tile_count >= 12 then add(s, L("variety")) end
  if count(decor_settings) >= 15 then add(s, L("decor")) end

  local relief = {}
  for _, k in ipairs(analyse_relief(props)) do add(relief, L("relief-" .. k)) end
  if #relief > 0 then add(s, L("relief", list(relief))) end

  local climate = {}
  for _, k in ipairs(analyse_climate(props)) do add(climate, L("climate-" .. k)) end
  if #climate > 0 then add(s, L("climate", list(climate))) end

  -- 2. Liquids, cliffs, flora
  for _, x in ipairs(analyse_water(mgs, eff, liquid_keys, tile_count)) do add(s, x) end
  add(s, analyse_cliffs(mgs, eff, props, kinds))
  add(s, analyse_trees(eff, kinds))
  local feats = {}
  if kinds.fish  then add(feats, L("feat-fish")) end
  if kinds.plant then add(feats, L("feat-flora")) end
  if kinds.rock  then add(feats, L("feat-rocks")) end
  if #feats > 0 then add(s, L("features", list(feats))) end
  add(s, analyse_features(eff))

  -- 3. Hazards: heating + lightning (fields of the planet prototype itself)
  if planet.entities_require_heating then add(s, L("heating-required")) end
  for _, x in ipairs(analyse_lightning(planet.lightning_properties)) do add(s, x) end

  -- 4. Resources
  for _, x in ipairs(analyse_resources(eff)) do add(s, x) end

  -- 5. Life & landing
  if mgs.no_enemies_mode then
    add(s, L("enemies-none"))
  else
    add(s, analyse_enemies(mgs, eff, props, kinds))
    for _, x in ipairs(analyse_territory(mgs.territory_settings)) do add(s, x) end
  end
  for _, x in ipairs(analyse_start(mgs)) do add(s, x) end

  return paragraph(s) or L("nothing")
end

function describe.generate_space(custom_tooltip_fields,asteroid_spawn_definitions)
  local asteroid={""}
  if not asteroid_spawn_definitions then return nil end
  for _,definition in pairs(asteroid_spawn_definitions)do
    if #asteroid>=20 then
      table.remove(asteroid)
      table.insert(asteroid,"[virtual-signal=signal-plus]")
      break
    end
    local s=data.raw.item[definition.asteroid] and "[item="..definition.asteroid.."]" or "[entity="..definition.asteroid.."]"
    table.insert(asteroid,s)
  end
  --asteroid=table.concat(asteroid,",")
  custom_tooltip_fields=custom_tooltip_fields or {}
  table.insert(custom_tooltip_fields,{
    name={"star.inspace"},
    value=asteroid
  })
  return custom_tooltip_fields
end
return describe