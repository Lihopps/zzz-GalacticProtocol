local C = require("util.orbital_constant")
local gui = require("script.orbital-canon-gui")

local orbital = {}

local FLIGHT_TICKS = math.ceil(C.LAUNCH_DISTANCE / C.PROJECTILE_SPEED)

---------------------------------------------------------------------------
-- Storage
---------------------------------------------------------------------------
-- storage.orbital = {
--   cannons      = { [unit_number] = {entity, mode, target?, last_position?, expires?, projectile?} },
--   firing       = { [unit_number] = true },
--   manual_queue = { [surface_index] = { {force_index, expires, target}, ... } },
--   candidates   = { ["surface:force"] = { [unit_number] = LuaEntity } },
--   reserved     = { [target unit_number] = tick },
--   scan_index   = { ["surface:force"] = n },
--   gui          = { [player_index] = {...} },
-- }
-- target = { entity?, uid?, position, surface_index }

local function init_storage()
  storage.orbital = storage.orbital or {}
  local s = storage.orbital
  s.cannons = s.cannons or {}
  s.firing = s.firing or {}
  s.manual_queue = s.manual_queue or {}
  s.candidates = s.candidates or {}
  s.reserved = s.reserved or {}
  s.scan_index = s.scan_index or {}
end

---------------------------------------------------------------------------
-- Helpers
---------------------------------------------------------------------------
-- Surface de la planète que le canon "voit" (nil si plateforme en transit,
-- hors planète, ou surface non générée).
local function target_surface_of(entity)
  local platform = entity.surface.platform
  if not (platform and platform.valid) then return nil end
  local location = platform.space_location
  if not location then return nil end
  local planet = game.planets[location.name]
  return planet and planet.surface or nil
end

local function is_charted(force, surface, pos)
  return force.is_chunk_charted(surface, { x = math.floor(pos.x / 32), y = math.floor(pos.y / 32) })
end

-- Une cible "entité" doit encore exister ; une cible "zone" (pas d'entité,
-- position seule) ne peut pas mourir : toujours valide.
local function is_target_alive(target)
  if target.entity == nil then return true end
  return target.entity.valid
end

local function clear_output(entity)
  --local out = entity.get_inventory(defines.inventory.furnace_result)
  --if out and not out.is_empty() then out.clear() end
end

-- Prêt = un obus en entrée, ou un craft déjà entamé (obus "armé", même à 0 %
-- de progression, par exemple après un tir annulé).
local function is_ready(entity)
  if entity.is_crafting() then return true end
  if entity.crafting_progress and entity.crafting_progress > 0 then return true end
  local src = entity.get_inventory(defines.inventory.crafter_input)
  return (src and not src.is_empty()) or false
end

-- Projectile par défaut selon l'obus en entrée (repli si la recette ne le donne pas).
local function projectile_for(entity, cannon)
  local src = entity.get_inventory(defines.inventory.crafter_input)
  if src and not src.is_empty() then
    local stack = src[1]
    if stack and stack.valid_for_read then
      local projectile = C.SHELL_PROJECTILES and C.SHELL_PROJECTILES[stack.name]
      if projectile then cannon.last_projectile = projectile end
    end
  end
  return cannon.last_projectile or C.DEFAULT_PROJECTILE
end

local function candidate_key(surface, force)
  return surface.index .. ":" .. force.index
end

local function register_cannon(entity)
  local s = storage.orbital
  local unit = entity.unit_number
  if not unit then return end
  if not s.cannons[unit] then
    s.cannons[unit] = { entity = entity, mode = "manual" }
  end
  if not s.firing[unit] then 
    entity.disabled_by_script = true 
  end
end

---------------------------------------------------------------------------
-- Sélection de cibles
-- Les fonctions ne renvoient qu'une cible VALIDE au moment de l'appel : les
-- cibles mortes sont écartées et on passe à la suivante, sans consommer d'obus.
---------------------------------------------------------------------------
local function pop_order(surface, force)
  local queue = storage.orbital.manual_queue[surface.index]
  if not queue then return nil end
  local i = 1
  while i <= #queue do
    local order = queue[i]
    if game.tick > order.expires or not is_target_alive(order.target) then
      -- ordre périmé ou cible morte (pour toutes les forces) : on le retire
      table.remove(queue, i)
    elseif order.force_index == force.index then
      table.remove(queue, i)
      local target = order.target
      if target.entity then
        target.position = target.entity.position
      end
      return target
    else
      i = i + 1
    end
  end
  return nil
end

local function pick_auto(surface, force)
  local s = storage.orbital
  local bucket = s.candidates[candidate_key(surface, force)]
  if not bucket then return nil end
  for uid, entity in pairs(bucket) do
    if not entity.valid then
      bucket[uid] = nil
    elseif (s.reserved[uid] or 0) <= game.tick and is_charted(force, surface, entity.position) then
      return { entity = entity, uid = uid, position = entity.position, surface_index = surface.index }
    end
  end
  return nil
end

-- Prochaine cible valide pour ce canon, selon son mode (nil si aucune, ou si
-- la plateforme n'est plus en orbite d'une planète).
local function next_target(cannon)
  local entity = cannon.entity
  local surface = target_surface_of(entity)
  if not surface then return nil end
  if cannon.mode == "auto" then
    return pick_auto(surface, entity.force)
  end
  return pop_order(surface, entity.force)
end

---------------------------------------------------------------------------
-- Tir
---------------------------------------------------------------------------
local function assign(cannon, target)
  local s = storage.orbital
  local entity = cannon.entity
  cannon.target = target
  cannon.last_position = { x = target.position.x, y = target.position.y }
  cannon.expires = game.tick + C.FIRE_TIMEOUT
  cannon.projectile = projectile_for(entity, cannon)
  if target.uid then
    s.reserved[target.uid] = game.tick + C.FIRE_TIMEOUT + FLIGHT_TICKS
  end
  s.firing[entity.unit_number] = true
  entity.disabled_by_script = false
end

-- Changement de cible EN COURS DE TIR : l'ancienne cible est morte.
-- L'obus est déjà consommé ; on remet le craft à 0 pour que l'animation de tir
-- reparte du début vers la nouvelle cible.
local function retarget(cannon, new_target)
  local s = storage.orbital
  local old = cannon.target
  if old and old.uid then s.reserved[old.uid] = nil end

  cannon.target = new_target
  cannon.last_position = { x = new_target.position.x, y = new_target.position.y }
  cannon.expires = game.tick + C.FIRE_TIMEOUT
  if new_target.uid then
    s.reserved[new_target.uid] = game.tick + C.FIRE_TIMEOUT + FLIGHT_TICKS
  end

  cannon.entity.crafting_progress = 0.001
end

-- fired = true : le craft est fini -> on crée le projectile.
-- recipe_name (optionnel) : recette craftée, pour choisir le projectile.
local function finish(cannon, fired, recipe_name)
  local s = storage.orbital
  local entity = cannon.entity
  local target = cannon.target

  entity.disabled_by_script = true
  clear_output(entity)

  if fired and target then
    local surface = game.get_surface(target.surface_index)
    local orbit = target_surface_of(entity)
    -- Tir perdu si la plateforme a quitté l'orbite pendant le craft.
    if surface and orbit and orbit.index == surface.index then
      -- Cible encore vivante : sa position actuelle ; sinon dernière position connue.
      if target.entity and target.entity.valid then
        cannon.last_position = target.entity.position
      end
      entity.surface.play_sound({
        path=C.CANNON,
        position=entity.position,
        volume_modifier=1
      })
      rendering.draw_animation({
        animation="gp-orbital-fire",
        target=entity,
        surface=entity.surface,
        time_to_live=4,
        render_layer="wires-above"
      })
      --game.tick_paused=true
      local projectile = C.SHELL_PROJECTILES[prototypes.recipe[recipe_name].ingredients[1].name]
      surface.create_entity{
        name = projectile,
        position = { x = cannon.last_position.x, y = cannon.last_position.y - C.LAUNCH_DISTANCE },
        force = entity.force,
        target = cannon.last_position,
        speed = C.PROJECTILE_SPEED,
      }
    end
  end

  if target and target.uid then
    s.reserved[target.uid] = fired and (game.tick + FLIGHT_TICKS + 30) or nil
  end
  cannon.target = nil
  s.firing[entity.unit_number] = nil
end

-- Tir ANNULÉ (cible morte, aucune autre cible disponible) : progression du craft
-- remise à 0 et canon désactivé. Le craft reste armé pour la prochaine cible.
local function cancel_shot(cannon)
  cannon.entity.crafting_progress = 0
  finish(cannon, false)
end

-- Suivi léger des canons en train de tirer (aucun travail si aucun ne tire) :
--   * canon disparu           -> libère la cible
--   * délai maximal dépassé   -> abandon (pas d'obus / pas d'énergie)
--   * cible morte             -> prochaine cible valide + reset du craft à 0 ;
--                                s'il n'y en a aucune : tir annulé (cancel_shot)
--   * cible vivante           -> rafraîchit la dernière position connue
-- La FIN du craft n'est PAS détectée ici : voir on_crafted.
local function update_firing()
  local s = storage.orbital
  if not s or not next(s.firing) then return end
  for unit in pairs(s.firing) do
    local cannon = s.cannons[unit]
    if not (cannon and cannon.entity.valid) then
      if cannon and cannon.target and cannon.target.uid then
        s.reserved[cannon.target.uid] = nil
      end
      s.cannons[unit] = nil
      s.firing[unit] = nil
    else
      local target = cannon.target
      if not target then
        finish(cannon, false)
      elseif game.tick > cannon.expires then
        finish(cannon, false)
      elseif not is_target_alive(target) then
        local new_target = next_target(cannon)
        if new_target then
          retarget(cannon, new_target)
        else
          cancel_shot(cannon)
        end
      elseif target.entity then
        cannon.last_position = target.entity.position
      end
    end
  end
end

---------------------------------------------------------------------------
-- Fin de craft : RecipeCraftedEvent
---------------------------------------------------------------------------
local function on_crafted(event)
  -- Les produits bonus (productivité) ne sont pas un nouveau craft.
  if event.bonus then return end

  local entity = event.entity
  if not (entity and entity.valid and entity.name == C.CANNON) then return end

  local s = storage.orbital
  local cannon = s and s.cannons[entity.unit_number]
  if not cannon then return end

  if s.firing[entity.unit_number] and cannon.target then
    finish(cannon, true, event.recipe)
  else
    -- Craft terminé sans ordre de tir (craft "armé" hérité, etc.) : on coupe, rien n'est tiré.
    entity.disabled_by_script = true
  end
end

---------------------------------------------------------------------------
-- Répartiteur (toutes les 30 ticks)
---------------------------------------------------------------------------
local function dispatch()
  local s = storage.orbital
  if not s then return end
  for unit, cannon in pairs(s.cannons or {}) do
    local entity = cannon.entity
    if not entity.valid then
      s.cannons[unit] = nil
      s.firing[unit] = nil
    elseif not cannon.target then
      clear_output(entity)
      if is_ready(entity) then
        local target = next_target(cannon)
        if target then assign(cannon, target) end
      end
    end
  end
end

---------------------------------------------------------------------------
-- Scanner du mode auto (toutes les 60 ticks, un radar à la fois)
-- La "visibilité" vient des radars de la force (comme l'artillerie vanilla).
---------------------------------------------------------------------------
local function scan_surface(surface, force)
  local s = storage.orbital

  local enemies = {}
  for _, other in pairs(game.forces) do
    if other.index ~= force.index and force.is_enemy(other) then
      enemies[#enemies + 1] = other.name
    end
  end
  if #enemies == 0 then return end

  local found = surface.find_entities_filtered{
    force = enemies,
    type = C.TARGET_TYPES,
  }
  if #found<1 then
    found = surface.find_entities_filtered{
      force = enemies,
      type = "unit",
      limit=10
    }
  end
  local key = candidate_key(surface, force)
  local bucket = s.candidates[key] or {}
  s.candidates[key] = bucket
  for _, entity in pairs(found) do
    if entity.unit_number then bucket[entity.unit_number] = entity end
  end
end

local function scan()
  local s = storage.orbital
  if not s then return end
  local watched = {}
  for _, cannon in pairs(s.cannons or {}) do
    local entity = cannon.entity
    if entity.valid and cannon.mode == "auto" and not cannon.target then
      local surface = target_surface_of(entity)
      if surface then
        watched[candidate_key(surface, entity.force)] = { surface = surface, force = entity.force }
      end
    end
  end
  for _, w in pairs(watched) do scan_surface(w.surface, w.force) end

  for uid, tick in pairs(s.reserved) do
    if tick <= game.tick then s.reserved[uid] = nil end
  end
end

---------------------------------------------------------------------------
-- Mode manuel : outil de sélection
---------------------------------------------------------------------------
local function count_cannons(surface, force, mode)
  local n = 0
  for _, cannon in pairs(storage.orbital.cannons) do
    local entity = cannon.entity
    if entity.valid and cannon.mode == mode and entity.force.index == force.index then
      local orbit = target_surface_of(entity)
      if orbit and orbit.index == surface.index then n = n + 1 end
    end
  end
  return n
end

local function add_order(player, surface, entity, position)
  local s = storage.orbital
  local queue = s.manual_queue[surface.index] or {}
  s.manual_queue[surface.index] = queue
  queue[#queue + 1] = {
    force_index = player.force.index,
    expires = game.tick + C.ORDER_TIMEOUT,
    target = {
      entity = entity,
      uid = entity and entity.unit_number or nil,
      position = { x = position.x, y = position.y },
      surface_index = surface.index,
    },
  }
  rendering.draw_sprite{
    sprite="utility/shoot_cursor_red",
    surface=surface,
    forces=player.force.index,
    target=entity or position,
    time_to_live=C.ORDER_TIMEOUT,
    blink_interval=30
  }
end

local function on_selected(event)
  if event.item ~= C.TOOL then return end
  local player = game.get_player(event.player_index)
  if not player then return end
  local surface = event.surface

  if not surface.planet then
    player.print("[Canon orbital] Cette surface n'est pas une planète.")
    return
  end
  if count_cannons(surface, player.force, "manual") == 0 then
    player.print("[Canon orbital] Aucun canon en mode manuel en orbite de cette planète.")
    return
  end

  if event.name == defines.events.on_player_alt_selected_area then
    local a = event.area
    add_order(player, surface, nil, {
      x = (a.left_top.x + a.right_bottom.x) / 2,
      y = (a.left_top.y + a.right_bottom.y) / 2,
    })
  else
    for _, entity in pairs(event.entities) do
      if entity.valid then add_order(player, surface, entity, entity.position) end
    end
  end
end

local function on_entity_settings_pasted(event)
  local source=event.source
  local dest=event.destination
  if source and source.valid and dest and dest.valid then
    if not source.name==C.CANNON and not dest.name==C.CANNON then return end
    source = storage.orbital.cannons[source.unit_number]
    dest= storage.orbital.cannons[dest.unit_number]
    if not source and not dest then return end
    dest.mode=source.mode
  end
end

---------------------------------------------------------------------------
-- Construction : un canon doit toujours démarrer DÉSACTIVÉ
---------------------------------------------------------------------------
local function on_built(event)
  local entity = event.entity or event.destination
  if entity and entity.valid and entity.name == C.CANNON then
    register_cannon(entity)
  end
end

---------------------------------------------------------------------------
-- Init / tick / events
---------------------------------------------------------------------------
-- Aussi appelé à on_configuration_changed : désactive les canons au repos
-- (passe de sécurité après mise à jour du mod).
function orbital.init()
  init_storage()
  gui.init()
  for _, surface in pairs(game.surfaces) do
    for _, entity in pairs(surface.find_entities_filtered{ name = C.CANNON }) do
      register_cannon(entity)
    end
  end
end

orbital.events = {
  [defines.events.on_built_entity] = on_built,
  [defines.events.on_robot_built_entity] = on_built,
  [defines.events.on_space_platform_built_entity] = on_built,
  [defines.events.script_raised_built] = on_built,
  [defines.events.script_raised_revive] = on_built,
  [defines.events.on_entity_cloned] = on_built,
  [defines.events.on_player_selected_area] = on_selected,
  [defines.events.on_player_alt_selected_area] = on_selected,
  [defines.events.on_entity_settings_pasted]=on_entity_settings_pasted,
}

for item, _ in pairs(C.SHELL_PROJECTILES) do
  local proto = prototypes.recipe[C.RECIPE..item]
  if proto and proto.on_crafted_event then
    orbital.events[proto.on_crafted_event] = on_crafted
  end
end

orbital.on_nth_tick = {
  [2] = update_firing,
  [30] = dispatch,
  [120] = scan,
}
--for id, handler in pairs(gui.events) do orbital.events[id] = handler end

return orbital