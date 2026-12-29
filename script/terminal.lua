local ancient_site=require("script.ancient-site")

local terminal = {}

-- ─── Constantes ─────────────────────────────────────────────────────────────
local ENTITY_NAME      = "gp-ancient-terminal"
local FRAME_NAME       = "gp_ancient_terminal_frame"
local SLOT_COUNT       = 6
local ALLOW_DUPLICATES = false   -- autoriser le même lieu dans plusieurs slots

-- Filtrage de la grille
local EXCLUDED_SUFFIX = "-system-edge"   -- tout nom finissant par ça est ignoré
local BLACKLIST = {                      -- noms exacts à ignorer
  ["gp-final-destination"] = true,
  ["gp-dyson-sphere-relay"] = true,
  ["space-location-unknown"]=true,
}

local TOTAL_WIDTH  = 1000
local LEFT_WIDTH   = TOTAL_WIDTH * 3 / 5   -- 600
local RIGHT_WIDTH  = TOTAL_WIDTH * 2 / 5       -- 300
local BODY_HEIGHT  = 420
local GRID_COLUMNS = 10
local GRID_BUTTON  = 48
local SLOT_BUTTON  = 64

-- Onglet B : rosette
local ROSETTE_COLUMNS = 10
local ROSETTE_PREFILLED = 3            -- nombre de sélecteurs remplis par défaut (les premiers)
local ROSETTE_CELL    = 48             -- taille des sprites / sélecteurs de la partie 1 (px)
local GLYPH_SIZE      = 32             -- taille des glyphes de la partie 2 (px)
local CODE_LENGTH     = 3              -- un code = 3 chiffres (000 à 999)
local TAB_B_DIRECTION = "vertical"   
local POSITION_SIGNALS = {
  on_land  = { type = "virtual", name = "signal-gp-on-land" },
  on_space = { type = "virtual", name = "signal-gp-on-space" },
}

-- ─── Helpers ────────────────────────────────────────────────────────────────

local function get_all_states()
  storage.ancient_terminal = storage.ancient_terminal or {}
  return storage.ancient_terminal
end

local function get_state(player_index)
  return get_all_states()[player_index]
end

--- Exécute fn en protégé (certains champs de prototypes peuvent ne pas exister).
local function safe(fn)
  local ok, result = pcall(fn)
  if ok then return result end
  return nil
end

--- Récupère le prototype (planète ou space-location) par son noterminal.
local function get_proto(name)
  return safe(function() return prototypes.space_location[name] end)
      or safe(function() return prototypes.planet[name] end)
end

--- Liste de tous les lieux (planètes + space-locations), triés.
function terminal.collect_locations(gen)
  local list, seen = {}, {}

  local function add(proto)
    if seen[proto.name] then return end
    if BLACKLIST[proto.name] then return end
    if proto.name:sub(-#EXCLUDED_SUFFIX) == EXCLUDED_SUFFIX then return end
    local hidden = safe(function() return proto.hidden end)
    if hidden then return end
    seen[proto.name] = true
    list[#list + 1] = proto
  end

  local function shuffle()
    for i = #list, 2, -1 do
        local j = gen:random(1,i)
        list[i], list[j] = list[j], list[i]
    end
  end

  --local sl = safe(function() return prototypes.space_location end)
  local sl = safe(function() return data.raw["space-location"] end)
  if sl then for _, proto in pairs(sl) do add(proto) end end

  --local pl = safe(function() return prototypes.planet end)
  local pl = safe(function() return data.raw["planet"] end)
  if pl then for _, proto in pairs(pl) do add(proto) end end

--   table.sort(list, function(a, b)
--     local oa, ob = a.order or "", b.order or ""
--     if oa ~= ob then return oa < ob end
--     return a.name < b.name
--   end)
  shuffle()
  return list
end

--- Chemin de sprite d'un lieu, avec fallback.
local function sprite_of(name)
  local path = "space-location/" .. name
  if helpers.is_valid_sprite_path(path) then return path end
  return "utility/questionmark"
end

local function tooltip_of(proto)
  return { "", proto.localised_name, "\n", proto.localised_description }
end

-- ─── Sauvegarde dans le constant combinator ─────────────────────────────────
-- Le slot i de la GUI correspond au slot i de la section 1 du combinator.

--- Écrit les slots remplis (même partiellement) dans le combinator.
local function write_output(state)
  local entity = state.entity
  if not (entity and entity.valid) then return end

  local cb = entity.get_or_create_control_behavior()
  for i = cb.sections_count, 1, -1 do
    cb.remove_section(i)
  end

  -- Un même signal ne peut apparaître qu'une fois : on garde la 1re position
  -- et on cumule le nombre d'occurrences dans la valeur.
  local first_index, counts = {}, {}
  for i = 1, SLOT_COUNT do
    local name = state.slots[i]
    if name then
      if first_index[name] then
        counts[name] = counts[name] + 1
      else
        first_index[name] = i
        counts[name] = 1
      end
    end
  end
  if next(first_index) == nil then return end

  local section = cb.add_section()
  for name, idx in pairs(first_index) do
    section.set_slot(idx, {
      value = { type = "space-location", name = name, quality = "normal" },
      min = idx--counts[name],
    })
  end
end

--- Lit le combinator et renvoie la table slots[i] = nom.
local function read_output(entity)
  local slots = {}
  if not (entity and entity.valid) then return slots end

  local cb = entity.get_control_behavior()
  if not (cb and cb.sections_count >= 1) then return slots end
  local section = cb.get_section(1)

  local extras = {}   -- occurrences supplémentaires (valeur > 1)
  for i = 1, SLOT_COUNT do
    local filter = section.get_slot(i)
    local v = filter and filter.value
    if v and v.type == "space-location" and get_proto(v.name) then
      slots[i] = v.name
      for _ = 2, math.min(filter.min or 1, SLOT_COUNT) do
        extras[#extras + 1] = v.name
      end
    end
  end

  if ALLOW_DUPLICATES then
    for _, name in ipairs(extras) do
      for i = 1, SLOT_COUNT do
        if not slots[i] then slots[i] = name break end
      end
    end
  end
  return slots
end

-- ─── Statistiques du lieu sélectionné (panneau de droite) ───────────────────

local NONE = "—"

--- Nombre sans zéros inutiles : 10.00 -> "10", 1.50 -> "1.5"
local function fmt_number(v)
  local s = string.format("%.2f", v)
  s = s:gsub("(%..-)0+$", "%1")
  s = s:gsub("%.$", "")
  return s
end

--- Facteur d'évolution des ennemis sur la surface de la planète.
local function evolution_of(name)
  local planet = safe(function() return game.planets[name] end)
  if not planet then return NONE end            -- pas une planète
  local surface = planet.surface
  if not (surface and surface.valid) then return {"gp-error.no_surface"} end
  local enemy = game.forces["enemy"]
  if not enemy then return NONE end
  local evo = safe(function() return enemy.get_evolution_factor(surface) end)
  if not evo then return NONE end
  return string.format("%.1f%%", evo * 100)
end

--- Renvoie une liste de { libellé, valeur } pour le lieu.
local function build_stats(name, proto)
  -- surface_properties n'existe que pour les planètes (nil sinon)
  local props = safe(function() return proto.surface_properties end) or {}
  local gravity, pressure = props["gravity"], props["pressure"]

  local function num(v, suffix)
    if v == nil then return NONE end
    return fmt_number(v) .. (suffix or "")
  end

  -- Utilisation d'énergie des robots (en %) : aucune propriété dédiée n'existe,
  -- la valeur affichée en jeu correspond à (gravité / pression) * 100 en facteur.
  local robot = nil
  if gravity and pressure and pressure > 0 then
    robot = gravity / pressure * 10000
  end

  local cycle = props["day-night-cycle"]   -- en ticks (60 ticks = 1 s)
  local solar_space = safe(function() return proto.solar_power_in_space end)
  local magnitude   = safe(function() return proto.magnitude end)

  return {
    { {"surface-property-name.gravity"},                        num(gravity) },
    { {"surface-property-name.magnetic-field"},                 num(props["magnetic-field"]) },
    { {"surface-property-name.pressure"},                       num(pressure) },
    { {"surface-property-name.robot-energy-usage"},             num(robot, "%") },
    { {"surface-property-name.day-night-cycle"},                cycle and num(cycle / 3600, " min") or NONE },
    { {"surface-property-name.solar-power-in-space"},           num(solar_space, "%") },
    { {"surface-property-name.solar-power"},                    num(props["solar-power"], "%") },
    { {"gui-map-generator.evolution"},                          evolution_of(name) },
    { {"surface-property-name.magnitude"},                      num(magnitude) },
  }
end

-- ─── Rafraîchissement ───────────────────────────────────────────────────────

local function refresh(state)
  local els = state.elements
  local filled = 0
  local first_empty = nil

  -- Slots du bandeau
  for i = 1, SLOT_COUNT do
    local btn  = els.slots[i]
    local name = state.slots[i]
    if name then
      filled = filled + 1
      local proto = get_proto(name)
      btn.sprite  = sprite_of(name)
      btn.tooltip = proto
        and { "", proto.localised_name, "\n", {"gui.click-to-retire"} }
        or  {"gui.click-to-retire"}
    else
      first_empty = first_empty or i
      btn.sprite  = ""
      btn.tooltip = {"gui.empty-slot"}
    end
  end

  -- Bouton valider : actif seulement si les 6 slots sont remplis
  els.validate.enabled = (filled == SLOT_COUNT)

  -- Panneau de droite
  local sel = state.selected
  local proto = sel and get_proto(sel)
  if proto then
    els.preview_sprite.visible = true
    els.preview_sprite.sprite  = sprite_of(sel)
    els.preview_name.caption   = proto.localised_name
    els.preview_desc.caption   = {"?",proto.localised_description,""}
  else
    els.preview_sprite.visible = false
    els.preview_name.caption   = ""
    els.preview_desc.caption   = {"gui.select-planet"}
  end

  -- Statistiques (reconstruites à chaque rafraîchissement : l'évolution varie)
  els.stats.clear()
  if proto then
    for _, row in ipairs(build_stats(sel, proto)) do
      els.stats.add { type = "label", style = "bold_label", caption = row[1] }
      els.stats.add { type = "label", caption = row[2] }
    end
  end
  els.stats_line.visible = (proto ~= nil)

  -- Surbrillance dans la grille
  for name, btn in pairs(els.grid) do
    if btn.valid then btn.toggled = (name == sel) end
  end

  -- Bouton "Sélectionner" : il faut une sélection et un slot libre
  local can_add = (sel ~= nil) and (first_empty ~= nil)
  if sel and not ALLOW_DUPLICATES then
    for i = 1, SLOT_COUNT do
      if state.slots[i] == sel then can_add = false end
    end
  end
  els.select.enabled = can_add
end

-- ─── Onglet B : rosette ─────────────────────────────────────────────────────

--- Données du puzzle. À adapter si gp_rosette / gp_rosette_code sont ailleurs.
local function get_rosette()
  return storage.puzzle and storage.puzzle.rosette          -- { [key] = chiffre 0-9 ou vide }
end

local function get_rosette_r()
  return storage.puzzle and storage.puzzle.rosette_r   
end

local function get_rosette_code()
  return storage.puzzle and storage.puzzle.rosette_code     -- { {index=, key=, value=, position_type=}, ... }
end

--- Section de sauvegarde (séparée des données du puzzle) :
---   rosette[key] = chiffre 0-9, ou false si le joueur a vidé le sélecteur
---   codes[id]    = true si le code de la librairy a été validé
local function get_saved()
  storage.terminal_saved = storage.terminal_saved or {}
  local saved = storage.terminal_saved
  saved.rosette = saved.rosette or {}
  saved.codes   = saved.codes   or {}
  return saved
end

--- SignalID -> chiffre 0-9 (nil si ce n'est pas un des signaux 0-9).
local function digit_of_signal(signal)
  if type(signal) ~= "table" then return nil end
  if signal.type ~= nil and signal.type ~= "virtual" then return nil end
  local d = tostring(signal.name):match("^signal%-(%d)$")
  return d and tonumber(d) or nil
end

--- Valeur quelconque (nombre, "3", "signal-3", SignalID) -> chiffre 0-9 ou nil.
local function digit_of_value(value)
  if value == nil or value == false or value == "" then return nil end
  if type(value) == "table" then return digit_of_signal(value) end
  local n = tonumber(value)
  if n and n >= 0 and n <= 9 and n == math.floor(n) then return n end
  local d = tostring(value):match("^signal%-(%d)$")
  return d and tonumber(d) or nil
end

--- Valeur -> SignalID du signal virtuel "signal-<chiffre>" (nil si vide/invalide).
local function signal_of_digit(value)
  local d = digit_of_value(value)
  if d == nil then return nil end
  return { type = "virtual", name = "signal-" .. d }
end

--- Clés de la rosette, triées (ordre stable en multijoueur), limitées au nombre de colonnes.
local function sorted_rosette_keys()
  local keys = {}
  local rosette = get_rosette()
  if rosette then
    for key in pairs(rosette) do keys[#keys + 1] = key end
    table.sort(keys)
    while #keys > ROSETTE_COLUMNS do keys[#keys] = nil end
  end
  return keys
end

--- Valeur par défaut d'une clé : seules les ROSETTE_PREFILLED premières clés
--- reprennent la valeur du dictionnaire, les autres sont vides.
local function default_rosette_value(key)
  local rosette = get_rosette()
  if not rosette then return nil end
  local keys = sorted_rosette_keys()
  for i = 1, math.min(ROSETTE_PREFILLED, #keys) do
    if keys[i] == key then return rosette[key] end
  end
  return nil
end

--- Valeur d'une clé de la rosette : sauvegarde du joueur, sinon valeur par défaut.
local function rosette_value(key)
  local v = get_saved().rosette[key]
  if v == nil then v = default_rosette_value(key) end
  return v
end

--- Valeur d'une librairy (nom de signal ou SignalID) -> SignalID pour le sélecteur.
local function to_signal(value)
  if type(value) == "table" then return value end
  if type(value) ~= "string" or value == "" then return nil end
  if safe(function() return prototypes.virtual_signal[value] end) then
    return { type = "virtual", name = value }
  end
  if safe(function() return prototypes.item[value] end) then
    return { type = "item", name = value }
  end
  if safe(function() return prototypes.fluid[value] end) then
    return { type = "fluid", name = value }
  end
  if get_proto(value) then
    return { type = "space-location", name = value }
  end
  return nil
end

--- Chemin de sprite fichier, avec repli.
local function resolve_sprite(path)
  return "gp_"..path
end

local function rosette_sprite(key)
  return resolve_sprite(key)
end

local function glyph_sprite(key)
  return resolve_sprite(key)
end

--- Clé sur 3 chiffres ("7" -> "007").
local function normalize_key(key)
  local n = tonumber(key)
  if n then return string.format("%0" .. CODE_LENGTH .. "d", n) end
  return tostring(key)
end

--- Passe une ligne de code à l'état "validé" (verrouillée, valeur affichée,
--- sélecteur de position rempli selon position_type).
--- `force` n'est utilisé que si persist == true (nouvelle validation par le joueur).
local function mark_validated(force,row, id, persist)
  row.text.text    = row.key
  row.text.enabled = false
  row.button.enabled = false
  row.selector.elem_value = {type="space-location",name=row.signal.name}

  -- Sélecteur de position (selon la clé position_type de rosette_code)
  local position_signal = POSITION_SIGNALS[row.signal.gp_custom_info.puzzle]
  if position_signal then
    row.position.elem_value = { type = position_signal.type, name = position_signal.name }
  end

  if persist then get_saved().codes[id] = true end
  if persist and row.signal.gp_custom_info.puzzle=="on_space" then
    ancient_site.build_station(force,row.signal.name,id)
  end
end

--- Contenu de l'onglet B.
local function build_tab_b(parent, state)
  local els = state.elements
  els.codes = {}                      -- els.codes[id] = { key, signal, text, button, selector, position }
  local saved = get_saved()

  local body = parent.add { type = "flow", direction = TAB_B_DIRECTION }
  --body.style.horizontal_spacing = 12
  body.style.vertical_spacing   = 12

  -- ── Partie 1 : tableau 2 lignes x 10 colonnes ──
  local part1 = body.add {
    type = "frame", style = "inside_shallow_frame_with_padding", direction = "vertical",
  }

  local rosette = get_rosette()
  if not rosette then
    part1.add { type = "label", caption = {"gp-error.gp_rosette"} }
  else
    local keys = sorted_rosette_keys()

    local tbl = part1.add { type = "table", column_count = ROSETTE_COLUMNS }
    tbl.style.horizontal_spacing = 4
    tbl.style.vertical_spacing   = 4

    -- Ligne 1 : une sprite par clé
    for col = 1, ROSETTE_COLUMNS do
      local key = keys[col]
      if key then
        local image = tbl.add {
          type = "sprite", sprite = rosette_sprite(key),
          resize_to_sprite = false,
        }
        image.style.size = ROSETTE_CELL
      else
        local filler = tbl.add { type = "empty-widget" }
        filler.style.size = ROSETTE_CELL
      end
    end

    -- Ligne 2 : sélecteur d'icône (chiffres 0-9)
    -- valeur = sauvegarde du joueur, sinon valeur par défaut (3 premières clés seulement)
    for col = 1, ROSETTE_COLUMNS do
      local key = keys[col]
      if key then
        local selector = tbl.add {
          type = "choose-elem-button", elem_type = "signal",
          tags = { gp_action = "rosette", key = key },
        }
        selector.style.size = ROSETTE_CELL
        selector.elem_value = signal_of_digit(rosette_value(key))
      else
        local filler = tbl.add { type = "empty-widget" }
        filler.style.size = ROSETTE_CELL
      end
    end
  end

  -- ── Partie 2 : une ligne par entrée de gp_rosette_code ──
  local part2 = body.add {
    type = "frame", style = "inside_shallow_frame_with_padding", direction = "vertical",
  }

  local list = get_rosette_code()
  local list_r=get_rosette_r()
  if not (list and #list > 0) then
    part2.add { type = "label", caption = {"gp-error.gp_rosette_code"} }
    return
  end

  local scroll = part2.add {
    type = "scroll-pane", style = "naked_scroll_pane", direction = "vertical",
    horizontal_scroll_policy = "never", vertical_scroll_policy = "auto",
  }
  scroll.style.maximal_height = BODY_HEIGHT

  local rows = scroll.add { type = "flow", direction = "vertical" }
  rows.style.vertical_spacing = 6

  for i, item in ipairs(list) do
    local id  = tostring(item.index or i)
    local key = normalize_key(item.key)

    local line = rows.add { type = "flow", direction = "horizontal" }
    line.style.vertical_align = "center"
    line.style.horizontal_spacing = 8

    -- Libellé
    local label = line.add { type = "label", caption = {"gui.librairy",id} }
    label.style.minimal_width = 100

    -- Trois glyphes (un par chiffre de la clé)
    for pos = 1, CODE_LENGTH do
      local digit = key:sub(pos, pos)
      local glyph = line.add {
        type = "sprite", sprite = glyph_sprite(list_r[digit]), resize_to_sprite = false,
      }
      glyph.style.size = GLYPH_SIZE
    end

    -- Champ texte (chiffres uniquement, filtré dans on_gui_text_changed)
    local text = line.add {
      type = "textfield", text = "",
      tags = { gp_action = "code_text", id = id },
    }
    text.style.width = 60
    text.style.horizontal_align = "center"

    -- Bouton check : toujours actif, sauf quand le code a été trouvé (validé)
    local button = line.add {
      type = "sprite-button", style = "tool_button", sprite = "utility/check_mark",
      tooltip = {"gui.code"},
      tags = { gp_action = "code_check", id = id },
    }

    -- Sélecteur d'icône (verrouillé : affiche la valeur une fois le code validé)
    local selector = line.add {
      type = "choose-elem-button", elem_type = "signal", locked = true,
      tags = { gp_action = "code_value", id = id },
    }

    -- Sélecteur de position (verrouillé) : vide tant que le code n'est pas validé,
    -- puis rempli selon position_type (on_land / on_space)
    local position = line.add {
      type = "choose-elem-button", elem_type = "signal", locked = true,
      tags = { gp_action = "code_position", id = id },
    }

    local row = {
      key = key, signal = to_signal(item.value),
      position_type = item.position_type,
      text = text, button = button, selector = selector, position = position,
    }
    els.codes[id] = row

    -- Reprise de la sauvegarde (pas de nouvelle validation : force inutile)
    if saved.codes[id] then mark_validated(nil, row, id, false) end
  end
end

-- ─── Construction de la GUI ─────────────────────────────────────────────────

function terminal.close(player)
  local state = get_state(player.index)
  get_all_states()[player.index] = nil

  local frame = (state and state.frame and state.frame.valid) and state.frame
              or player.gui.screen[FRAME_NAME]
  if frame and frame.valid then frame.destroy() end
end

function terminal.open(player, entity)
  terminal.close(player)

  local state = {
    entity   = entity,
    slots    = read_output(entity),   -- slots[i] = nom du lieu ou nil (relu du combinator)
    selected = nil,
    elements = { slots = {}, grid = {} },
  }
  local els = state.elements

  -- Fenêtre principale
  local frame = player.gui.screen.add {
    type = "frame", name = FRAME_NAME, direction = "vertical",
  }
  frame.auto_center = true
  state.frame = frame

  -- Barre de titre (déplaçable)
  local titlebar = frame.add { type = "flow", direction = "horizontal" }
  titlebar.drag_target = frame
  titlebar.add {
    type = "label", style = "frame_title",
    caption = {"entity-name.gp-ancient-terminal"}, ignored_by_interaction = true,
  }
  local drag = titlebar.add {
    type = "empty-widget", style = "draggable_space_header",
    ignored_by_interaction = true,
  }
  drag.style.horizontally_stretchable = true
  drag.style.height = 24
  drag.style.right_margin = 4
  titlebar.add {
    type = "sprite-button", style = "frame_action_button",
    sprite = "utility/close", hovered_sprite = "utility/close_black",
    clicked_sprite = "utility/close_black",
    tags = { gp_action = "close" },
  }

  -- ── Onglets ──
  local tabs  = frame.add { type = "tabbed-pane" }
  local tab_a = tabs.add { type = "tab", caption = {"gui.data-base"} }
  local tab_b = tabs.add { type = "tab", caption = {"gui.rosetta"} }

  local content_a = tabs.add { type = "flow", direction = "vertical" }
  tabs.add_tab(tab_a, content_a)
  local content_b = tabs.add { type = "flow", direction = "vertical" }
  tabs.add_tab(tab_b, content_b)

  -- ── Onglet A : bandeau du haut (6 slots + valider) ──
  local banner = content_a.add {
    type = "frame", style = "inside_shallow_frame_with_padding", direction = "horizontal",
  }
  banner.style.width = TOTAL_WIDTH
  banner.style.vertical_align = "center"

  local slots_flow = banner.add { type = "flow", direction = "horizontal" }
  slots_flow.style.horizontal_spacing = 8
  for i = 1, SLOT_COUNT do
    local btn = slots_flow.add {
      type = "sprite-button", style = "slot_button",
      tags = { gp_action = "slot", index = i },
    }
    btn.style.size = SLOT_BUTTON
    els.slots[i] = btn
  end

  local filler = banner.add { type = "empty-widget" }
  filler.style.horizontally_stretchable = true

  els.validate = banner.add {
    type = "button", style = "confirm_button", caption = {"gui.confirm"},
    tags = { gp_action = "validate" },
  }
  els.validate.enabled = false
  els.validate.visible = false

  -- ── Corps : 2/3 grille | 1/3 détails ──
  local body = content_a.add { type = "flow", direction = "horizontal" }
  body.style.horizontal_spacing = 8

  -- Gauche : grille
  local left = body.add { type = "frame", style = "inside_shallow_frame", direction = "vertical" }
  left.style.width  = LEFT_WIDTH - 4
  left.style.height = BODY_HEIGHT

  local scroll = left.add {
    type = "scroll-pane", direction = "vertical",
    horizontal_scroll_policy = "never", vertical_scroll_policy = "auto-and-reserve-space",
  }
  scroll.style.horizontally_stretchable = true
  scroll.style.vertically_stretchable   = true
  scroll.style.padding = 4

  local grid = scroll.add { type = "table", column_count = GRID_COLUMNS }
  --for _, proto in ipairs(collect_locations()) do
  for _, proto in ipairs(storage.puzzle.location) do
    local btn = grid.add {
      type = "sprite-button", style = "slot_button",
      sprite = sprite_of(proto.name),
      tooltip = proto.localised_name,--tooltip_of(proto),
      tags = { gp_action = "location", name = proto.name },
    }
    btn.style.size = GRID_BUTTON
    els.grid[proto.name] = btn
  end

  -- Droite : détails + bouton
  local right = body.add {
    type = "frame", style = "inside_shallow_frame_with_padding", direction = "vertical",
  }
  right.style.width  = RIGHT_WIDTH - 4
  right.style.height = BODY_HEIGHT

  local head = right.add { type = "flow", direction = "horizontal" }
  head.style.vertical_align = "center"
  head.style.horizontal_spacing = 8
  els.preview_sprite = head.add { type = "sprite", sprite = "utility/questionmark" }
  els.preview_sprite.style.size = 48
  els.preview_sprite.visible = false
  els.preview_name = head.add { type = "label", style = "heading_2_label", caption = "" }

  -- Zone défilante : description + statistiques (prend toute la place libre)
  local info = right.add {
    type = "scroll-pane", direction = "vertical",
    horizontal_scroll_policy = "never", vertical_scroll_policy = "auto",
  }
  info.style.horizontally_stretchable = true
  info.style.vertically_stretchable   = true

  els.preview_desc = info.add { type = "label", caption = "" }
  els.preview_desc.style.single_line = false
  els.preview_desc.style.maximal_width = RIGHT_WIDTH - 60

  els.stats_line = info.add { type = "line" }
  els.stats_line.visible = false

  els.stats = info.add { type = "table", column_count = 2 }
  els.stats.style.horizontal_spacing = 16
  els.stats.style.vertical_spacing = 4

  els.select = right.add {
    type = "button", style = "green_button", caption = {"gui.select-planet"},
    tags = { gp_action = "select" },
  }
  els.select.style.horizontally_stretchable = true
  els.select.enabled = false

  -- ── Onglet B ──
  build_tab_b(content_b, state)

  -- Enregistrement + ouverture comme GUI "active" (Echap pour fermer)
  get_all_states()[player.index] = state
  player.opened = frame
  refresh(state)
end

-- ─── Actions ────────────────────────────────────────────────────────────────

local function find_first_empty(state)
  for i = 1, SLOT_COUNT do
    if not state.slots[i] then return i end
  end
end

local actions = {}

function actions.close(player)
  terminal.close(player)
end

function actions.slot(player, state, tags)
  state.slots[tags.index] = nil
  write_output(state)
  refresh(state)
end

function actions.location(player, state, tags)
  state.selected = tags.name
  refresh(state)
end

function actions.select(player, state)
  if not state.selected then return end
  local idx = find_first_empty(state)
  if not idx then
    player.print("Tous les slots sont déjà remplis.")
    return
  end
  state.slots[idx] = state.selected
  write_output(state)
  refresh(state)
end

function actions.validate(player, state)
  for i = 1, SLOT_COUNT do
    if not state.slots[i] then return end
  end
  -- L'output est déjà à jour (écrit à chaque modification des slots),
  -- on le réécrit par sécurité.
  write_output(state)
  player.print("c'est bon ")
end

--- Bouton check d'une librairy (toujours actif tant que le code n'est pas trouvé) :
--- valide si le texte == la clé, sinon indique que le code est faux.
function actions.code_check(player, state, tags)
  local row = state.elements.codes and state.elements.codes[tags.id]
  if not row then return end
  if row.text.text ~= row.key then
    player.print("Code incorrect.")
    return
  end
  mark_validated(player.force,row, tags.id, true)   -- affiche la value + sauvegarde + désactive le bouton
end

-- ─── Événements ─────────────────────────────────────────────────────────────

local function on_gui_opened(event)
  if event.gui_type ~= defines.gui_type.entity then return end
  local entity = event.entity
  if not (entity and entity.valid and entity.name == ENTITY_NAME) then return end
  local player = game.get_player(event.player_index)
  if not player then return end
  local player_surface = player.physical_surface
  if player_surface ~= entity.surface then
    player.opened=nil 
    player.print({"gp-error.same_surface"})
    return 
  end
  if player.controller_type == defines.controllers.remote then 
    player.opened=nil
    player.print({"gp-error.not_remote"})
    return 
  end
  if player then terminal.open(player, entity) end
end

local function on_gui_closed(event)
  local element = event.element
  if element and element.valid and element.name == FRAME_NAME then
    local player = game.get_player(event.player_index)
    if player then terminal.close(player) end
  end
end

local function on_gui_click(event)
  local element = event.element
  if not (element and element.valid) then return end
  local tags = element.tags
  local action = tags and tags.gp_action
  if not action then return end

  local player = game.get_player(event.player_index)
  if not player then return end

  local handler = actions[action]
  if not handler then return end

  if action == "close" then
    handler(player)
    return
  end

  local state = get_state(event.player_index)
  if state and state.frame and state.frame.valid then
    handler(player, state, tags)
  end
end

--- Sélecteurs de la rosette : seuls les signaux 0-9 sont acceptés,
--- la valeur est sauvegardée dans la section séparée (storage.terminal_saved).
local function on_gui_elem_changed(event)
  local element = event.element
  if not (element and element.valid) then return end
  local tags = element.tags
  if not (tags and tags.gp_action == "rosette") then return end

  local key    = tags.key
  local saved  = get_saved()
  local signal = element.elem_value

  if signal == nil then
    saved.rosette[key] = false          -- vidé par le joueur (prime sur la valeur par défaut)
    return
  end

  local digit = digit_of_signal(signal)
  if digit == nil then
    -- Refusé : on remet l'ancienne valeur (n'émet pas de nouvel événement)
    element.elem_value = signal_of_digit(rosette_value(key))
    local player = game.get_player(event.player_index)
    if player then player.print("Seuls les chiffres 0 à 9 sont autorisés.") end
    return
  end

  saved.rosette[key] = digit
end

--- Champ texte d'une librairy : chiffres uniquement (3 max).
local function on_gui_text_changed(event)
  local element = event.element
  if not (element and element.valid) then return end
  local tags = element.tags
  if not (tags and tags.gp_action == "code_text") then return end

  local clean = element.text:gsub("%D", ""):sub(1, CODE_LENGTH)
  if clean ~= element.text then element.text = clean end
end

local function on_player_removed(event)
  get_all_states()[event.player_index] = nil
end

-- Ferme toutes les GUI à la mise à jour du mod (références invalides sinon)
local function destroy_all_guis()
  storage.ancient_terminal = {}
  for _, player in pairs(game.players) do
    local frame = player.gui.screen[FRAME_NAME]
    if frame and frame.valid then frame.destroy() end
  end
end

function terminal.init()
    if not storage.puzzle then storage.puzzle =util.table.deepcopy(prototypes.mod_data["gp_puzzle"].data) end
    storage.ancient_terminal = {}
end
terminal.configuration_changed = destroy_all_guis

terminal.events = {
  [defines.events.on_gui_opened]       = on_gui_opened,
  [defines.events.on_gui_closed]       = on_gui_closed,
  [defines.events.on_gui_click]        = on_gui_click,
  [defines.events.on_gui_elem_changed] = on_gui_elem_changed,
  [defines.events.on_gui_text_changed] = on_gui_text_changed,
  [defines.events.on_player_removed]   = on_player_removed,
}

return terminal