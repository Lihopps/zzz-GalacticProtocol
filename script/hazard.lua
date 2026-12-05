local mod_gui = require("mod-gui")

local CFG = {
  interval = 30,                       -- ticks entre deux vérifications

  no_oxygen_dps = 8,
  radioactive_resource_dps = 5,        -- près d'un minerai radioactif
  radioactive_item_dps = 2,            -- par type d'item radioactif en inventaire
  resource_radius = 2,                 -- tiles

  cold_dps = 3,
  cold_speed_malus = 0.30,             -- -30 % vitesse de course

  fog_sprite = "gp-hazard-fog-overlay",
  fog_scale = 7,
  fog_tint = { r = 0.6, g = 0.6, b = 0.65, a = 0.99 },

  dust_duration = 3 * 60 * 60,         -- 3 min
  dust_min_delay = 2 * 60 * 60,       -- 2 min
  dust_max_delay = 20 * 60 * 60,       -- 20 min
  dust_warning = 30 * 60,              -- alerte 10 s avant
  dust_speed_malus = 0.50,             -- -20 % vitesse des machines
  dust_solar_factor = 0.5,             -- solaire à 50 %
}

-- Équipement de grille qui annule chaque hazard
local EQUIP = {
  no_oxygen = "gp-respirator-equipment",
  radioactive = "gp-radiation-shield",
  cold = "gp-thermal-suit",
  fog = "gp-fog-lens",
}

local HUD = {
  frame = "hazard_frame",
  btn_prefix = "hazard_btn_",
  fallback_icon = "virtual-signal/signal-info", -- si une icône n'existe pas
}

-- Ordre d'affichage
local HAZARD_ORDER = { "no_oxygen", "radioactive", "cold", "fog", "sun" }

-- Icône de chaque hazard (virtual-signal à créer au data stage).
-- Si le signal n'existe pas encore, l'icône de secours est utilisée.
local HAZARD_ICON = {
  no_oxygen   = "virtual-signal/signal-hazard-no-oxygen",
  fog         = "virtual-signal/signal-hazard-fog",
  radioactive = "virtual-signal/signal-radioactivity",
  cold        = "virtual-signal/signal-thermometer-blue",
  sun         = "virtual-signal/signal-thermometer-red",
}

-- ---------------------------------------------------------------------
-- Données
-- ---------------------------------------------------------------------

local cached
local function get_data()
  if not cached then
    local proto = prototypes.mod_data["gp_hazards"]
    local d = proto and proto.data or {}
    cached = {
      surfaces = d.surfaces or {},
      radioactive_items = d.radioactive_items or {},
      radioactive_resources = d.radioactive_resources or {},
    }
  end
  return cached
end

local function init_storage()
  storage.players = storage.players or {}
  storage.dust = storage.dust or {}
end

local function pstate(player)
  local s = storage.players[player.index]
  if not s then
    s = { cold_applied = false }
    storage.players[player.index] = s
  end
  return s
end

local function surface_hazards(surface)
  local list = surface.platform and get_data().surfaces["platform"]
                                 or get_data().surfaces[surface.name]
  local set = {}
  if list then
    for _, h in pairs(list) do set[h] = true end
  end
  return set
end

local function equipment_set(character)
  local set = {}
  local grid = character.grid
  if grid then
    for _, eq in pairs(grid.equipment) do
      -- Actif si : pas de buffer d'énergie (équipement passif)
      -- ou énergie restante > 0
      local tmp=false
      if eq.burner then
        if eq.burner.heat>0 then tmp=true end
      end
      if (eq.max_energy == 0 or eq.energy > 0 or tmp)  then
        set[eq.name] = true
      end
    end
  end
  return set
end

-- ---------------------------------------------------------------------
-- Effets joueur
-- ---------------------------------------------------------------------

local function hurt(character, dps)
  character.damage(dps * CFG.interval / 60, game.forces.neutral, "gp-hazard")
end

local function near_radioactive_resource(character)
  local names = get_data().radioactive_resources
  if #names == 0 then return false end
  return character.surface.count_entities_filtered{
    position = character.position,
    radius = CFG.resource_radius,
    type = "resource",
    name = names,
    limit = 1,
  } > 0
end

local function radioactive_item_types(character)
  local inv = character.get_main_inventory()
  if not inv then return 0 end
  local n = 0
  for _, name in pairs(get_data().radioactive_items) do
    if inv.get_item_count(name) > 0 then n = n + 1 end
  end
  return n
end

local function set_cold_slow(player, character, active)
  local st = pstate(player)
  if active and not st.cold_applied then
    character.character_running_speed_modifier =
      character.character_running_speed_modifier - CFG.cold_speed_malus
    st.cold_applied = true
  elseif not active and st.cold_applied then
    character.character_running_speed_modifier =
      character.character_running_speed_modifier + CFG.cold_speed_malus
    st.cold_applied = false
  end
end

local function set_fog(player, character, active)
  local st = pstate(player)
  if st.fog and not st.fog.valid then st.fog = nil end

  if active then
    if st.fog and st.fog_surface ~= character.surface.index then
      st.fog.destroy()
      st.fog = nil
    end
    if not st.fog then
      st.fog = rendering.draw_sprite{
        sprite = CFG.fog_sprite,
        target = character,
        surface = character.surface,
        x_scale = CFG.fog_scale,
        y_scale = CFG.fog_scale,
        tint = CFG.fog_tint,
        players = { player },
        render_layer = "light-effect",
      }
      st.fog_surface = character.surface.index
    end
  elseif st.fog then
    st.fog.destroy()
    st.fog = nil
  end
end

local function clear_player(player)
  local st = storage.players[player.index]
  if not st then return end
  if st.fog and st.fog.valid then st.fog.destroy() end
  st.fog = nil
  st.cold_applied = false -- le modificateur est perdu avec le personnage
end

local function process_player(player)
  local character = player.character
  if not character or not character.valid
     or player.controller_type ~= defines.controllers.character then
    set_fog(player, player.character or {}, false)
    return
  end

  local hz = surface_hazards(character.surface)
  local eq = equipment_set(character)

  -- Atmosphère
  if hz.no_oxygen and not eq[EQUIP.no_oxygen] then
    hurt(character, CFG.no_oxygen_dps)
  end

  -- Radioactivité
  if hz.radioactive and not eq[EQUIP.radioactive] then
    local dps = 0
    if near_radioactive_resource(character) then
      dps = dps + CFG.radioactive_resource_dps
    end
    dps = dps + radioactive_item_types(character) * CFG.radioactive_item_dps
    if dps > 0 then hurt(character, dps) end
  end

  -- Froid
  local cold = hz.cold and not eq[EQUIP.cold]
  if cold then hurt(character, CFG.cold_dps) end
  set_cold_slow(player, character, cold)

  -- Brouillard
  local dst = storage.dust[character.surface.index]
  local storm_active = dst ~= nil and dst.active == true
  set_fog(player, character,(hz.fog and storm_active and not eq[EQUIP.fog]) == true)
end

-- ---------------------------------------------------------------------
-- Poussière (effet de surface)
-- ---------------------------------------------------------------------
local function schedule_dust(st)
  st.next = game.tick + math.random(CFG.dust_min_delay, CFG.dust_max_delay)
  --game.print("next in :".. st.next-game.tick)
  st.warned = false
end

local function get_dust_state(surface)
  local st = storage.dust[surface.index]
  if not st then
    st = {}
    storage.dust[surface.index] = st
    schedule_dust(st)
  end
  return st
end

local function add_machine_speed(surface, delta)
  local eff = surface.global_effect or {}
  surface.global_effect = {
    speed = (eff.speed or 0) + delta,
    productivity = eff.productivity or 0,
    consumption = eff.consumption or 0,
    pollution = eff.pollution or 0,
    quality = eff.quality or 0,
  }
end

local function start_dust(surface, st)
  st.active = true
  st.ends = game.tick + CFG.dust_duration
  st.saved_solar = surface.solar_power_multiplier
  surface.solar_power_multiplier = st.saved_solar * CFG.dust_solar_factor
  add_machine_speed(surface, -CFG.dust_speed_malus)
  surface.print({ "hazard-message.dust-start" })
end

local function stop_dust(surface, st)
  st.active = false
  surface.solar_power_multiplier = st.saved_solar or surface.solar_power_multiplier
  add_machine_speed(surface, CFG.dust_speed_malus)
  surface.print({ "hazard-message.dust-end" })
  for name,player in pairs(game.players) do
    if player.physical_surface==surface then
      set_fog(player,player.character,false)
    end
  end
  schedule_dust(st)
end

local function process_dust(surface)
  if not surface_hazards(surface).fog then return end

  local st = storage.dust[surface.index]
  if not st then
    st = {}
    storage.dust[surface.index] = st
    schedule_dust(st)
  end

  local tick = game.tick
  if st.active then
    if tick >= st.ends then stop_dust(surface, st) end
  else
    if not st.warned and tick >= st.next - CFG.dust_warning then
      st.warned = true
      surface.print({ "hazard-message.dust-warning" })
    end
    if tick >= st.next then start_dust(surface, st) end
  end
end

local function on_player_died(e)
    local p = game.get_player(e.player_index)
    if p then clear_player(p) end
end

local function on_player_removed(e)
    storage.players[e.player_index] = nil
end

local function on_surface_deleted(e)
    storage.dust[e.surface_index] = nil
end

local function update_all()
    for _, player in pairs(game.connected_players) do
    process_player(player)
  end
  for _, surface in pairs(game.surfaces) do
    process_dust(surface)
  end
end
-- ---------------------------------------------------------------------
-- Boucle principale et événements
-- ---------------------------------------------------------------------

commands.add_command("storm", { "command.storm-help" }, function(cmd)
  local player = cmd.player_index and game.get_player(cmd.player_index)

  local function reply(msg)
    if player then player.print(msg) else game.print(msg) end
  end

  -- Réservé aux admins (en multijoueur)
  if player and not player.admin then
    reply({ "command.not-admin" })
    return
  end

  -- Analyse des arguments
  local args = {}
  for word in (cmd.parameter or ""):gmatch("%S+") do
    args[#args + 1] = word
  end

  local stopping = false
  if args[1] == "stop" then
    stopping = true
    table.remove(args, 1)
  end

  -- Surface cible : argument sinon surface du joueur
  local surface
  if #args > 0 then
    surface = game.get_surface(table.concat(args, " "))
  elseif player then
    surface = player.surface
  end

  if not surface then
    reply({ "command.unknown-surface" })
    return
  end

  if not surface_hazards(surface).fog then
    reply({ "command.no-dust", surface.name })
    return
  end

  local st = get_dust_state(surface)

  if stopping then
    if not st.active then
      reply({ "command.not-active", surface.name })
      return
    end
    stop_dust(surface, st)
    return
  end

  if st.active then
    reply({ "command.already-active", surface.name })
    return
  end

  start_dust(surface, st)
end)

-- ---------------------------------------------------------------------
-- >>>>>>>>>>>>>>>>  TEXTE DYNAMIQUE DES TOOLTIPS  <<<<<<<<<<<<<<<<<<<<<<
-- Une fonction par hazard. Elle est appelée toutes les secondes.
-- Retourne un LocalisedString (ex: {"hazard-gui.time-left", 42})
-- ou nil pour ne rien ajouter sous la description.
-- Arguments : player (LuaPlayer), surface (LuaSurface)
-- ---------------------------------------------------------------------
local DYNAMIC_INFO = {

  no_oxygen = function(player, surface)
    -- >>> ÉCRIS ICI les infos dynamiques pour no_oxygen <<<
    return nil
  end,

  radioactive = function(player, surface)
    -- >>> ÉCRIS ICI les infos dynamiques pour radioactive <<<
    return nil
  end,

  cold = function(player, surface)
    -- >>> ÉCRIS ICI les infos dynamiques pour cold <<<
    return nil
  end,

  fog = function(player, surface)
    -- >>> ÉCRIS ICI les infos dynamiques pour fog <<<
    -- Exemple (temps avant la prochaine tempête, en secondes) :
    local st = storage.dust[surface.index]
    if st and not st.active and st.next then
      return { "hazard.time-left", math.max(0, math.ceil((st.next - game.tick) / 60)) }
    end
    if st and st.active and st.ends then
      return { "hazard.time-left-end", math.max(0, math.ceil((st.ends - game.tick) / 60)) }
    end
    return nil
  end,

  sun = function(player, surface)
    -- >>> ÉCRIS ICI les infos dynamiques pour sun <<<
    return nil
  end,
}
-- ---------------------------------------------------------------------

local function hazard_icon(h)
  local path = HAZARD_ICON[h]
  if path and helpers.is_valid_sprite_path(path) then return path end
  return HUD.fallback_icon
end

local function hazard_tooltip(h, player, surface)
  local tip = { "", { "hazard.title-" .. h } }
  local fn = DYNAMIC_INFO[h]
  local extra = fn and fn(player, surface)
  if extra then
    tip[#tip + 1] = "\n"
    tip[#tip + 1] = extra
  end
  return tip
end

local function surface_hazard_list(surface)
  local set = surface_hazards(surface)
  local list = {}
  for _, h in ipairs(HAZARD_ORDER) do
    if set[h] then list[#list + 1] = h end
  end
  return list
end

local function update_hazard_gui(player)
  local st = pstate(player)
  local surface = player.surface
  local list = surface_hazard_list(surface)
  local root = mod_gui.get_button_flow(player) 
  local frame = root[HUD.frame]

  -- Aucun hazard sur cette surface : pas de HUD
  if #list == 0 then
    if frame then frame.destroy() end
    st.hud_key, st.hud_sig = nil, nil
    return
  end

  -- La liste des hazards a changé (changement de surface) : on reconstruit
  local key = table.concat(list, ",")
  if frame and st.hud_key ~= key then
    frame.destroy()
    frame = nil
  end

  if not frame then
    frame = root.add{
      type = "flow",
      name = HUD.frame,
      direction = "horizontal",
    }
    for _, h in ipairs(list) do
      frame.add{
        type = "sprite-button",
        name = HUD.btn_prefix .. h,
        style = "slot_button",
        sprite = hazard_icon(h),
        tags={equip=h}
      }
    end
    st.hud_key = key
    st.hud_sig = {}
  end

  -- Mise à jour des tooltips, seulement si le contenu a changé
  st.hud_sig = st.hud_sig or {}
  for _, h in ipairs(list) do
    local btn = frame[HUD.btn_prefix .. h]
    if btn and btn.valid then
      local tip = hazard_tooltip(h, player, surface)
      local sig = serpent.line(tip)
      if st.hud_sig[h] ~= sig then
        btn.tooltip = tip
        st.hud_sig[h] = sig
      end
    end
  end
end

-- Rafraîchissement toutes les secondes
local function update_hazard_gui_connected()
  for _, player in pairs(game.connected_players) do
    update_hazard_gui(player)
  end
end

-- Mise à jour immédiate à la connexion et au changement de surface
local function update_hazard_gui_all(e)
  local p = game.get_player(e.player_index)
  if p then update_hazard_gui(p) end
end

local function migrate_gui()
  for _, player in pairs(game.players) do
    local old = player.gui.top[HUD.frame]
    if old then old.destroy() end
    local pst = storage.players and storage.players[player.index]
    if pst then pst.hud_key, pst.hud_sig = nil, nil end
  end
end

local function on_gui_click(event)
    local element = event.element
    if not (element and element.valid) then return end
    local player = game.get_player(event.player_index)

    if element.name:find(HUD.btn_prefix,1,true) then
        player.open_factoriopedia_gui(prototypes.item[EQUIP[element.tags["equip"]]])
    end
end

local hazard={}

function hazard.init()
    init_storage()
end

function hazard.on_configuration_changed()
    init_storage()
    migrate_gui()
end

hazard.events={
    [defines.events.on_player_died]=on_player_died,
    [defines.events.on_player_respawned]=on_player_died,
    [defines.events.on_player_removed]=on_player_removed,
    [defines.events.on_surface_deleted]=on_surface_deleted,
    [defines.events.on_player_created]=update_hazard_gui_all,
    [defines.events.on_player_joined_game]=update_hazard_gui_all,
    [defines.events.on_player_changed_surface]=update_hazard_gui_all,
    [defines.events.on_gui_click]=on_gui_click

}

hazard.on_nth_tick = {
    [CFG.interval] = update_all,
    [60]=update_hazard_gui_connected
}

return hazard

