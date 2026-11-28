 

local CFG = {
  interval = 30,                       -- ticks entre deux vérifications

  no_oxygen_dps = 8,
  radioactive_resource_dps = 5,        -- près d'un minerai radioactif
  radioactive_item_dps = 2,            -- par type d'item radioactif en inventaire
  resource_radius = 2,                 -- tiles

  cold_dps = 3,
  cold_speed_malus = 0.30,             -- -30 % vitesse de course

  fog_sprite = "gp-hazard-fog-overlay",
  fog_tint = { r = 0.6, g = 0.6, b = 0.65, a = 0.6 },
  fog_scale = 30,

  dust_duration = 3 * 60 * 60,         -- 3 min
  dust_min_delay = 10 * 60 * 60,       -- 10 min
  dust_max_delay = 20 * 60 * 60,       -- 20 min
  dust_warning = 10 * 60,              -- alerte 10 s avant
  dust_speed_malus = 0.20,             -- -20 % vitesse des machines
  dust_solar_factor = 0.5,             -- solaire à 50 %
}

-- Équipement de grille qui annule chaque hazard
local EQUIP = {
  no_oxygen = "gp-respirator-equipment",
  radioactive = "gp-radiation-shield",
  cold = "thermal-suit",
  fog = "fog-lens",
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
      if eq.max_energy == 0 or eq.energy > 0 then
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
  set_fog(player, character, hz.fog and not eq[EQUIP.fog])
end

-- ---------------------------------------------------------------------
-- Poussière (effet de surface)
-- ---------------------------------------------------------------------

local function schedule_dust(st)
  st.next = game.tick + math.random(CFG.dust_min_delay, CFG.dust_max_delay)
  st.warned = false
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
  schedule_dust(st)
end

local function process_dust(surface)
  if not surface_hazards(surface).dust then return end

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

local hazard={}

function hazard.init()
    init_storage()
end

function hazard.on_configuration_changed()
    init_storage()
end

hazard.events={
    [defines.events.on_player_died]=on_player_died,
    [defines.events.on_player_respawned]=on_player_died,
    [defines.events.on_player_removed]=on_player_removed,
    [defines.events.on_surface_deleted]=on_surface_deleted
}

hazard.on_nth_tick = {
    [CFG.interval] = update_all,
}

return hazard

