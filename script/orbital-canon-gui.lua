-- orbital_cannon/gui.lua
-- Panneau ancré à la fenêtre du canon (furnace) :
--   * interrupteur Manuel / Auto (par canon)
--   * caméra centrée sur la cible en cours (même sur une autre surface)
--   * statut texte

local C = require("util.orbital_constant")

local orbital_gui = {}

local PANEL, SWITCH, CAMERA, LABEL =
  "orbital-cannon-panel", "orbital-cannon-mode", "orbital-cannon-camera", "orbital-cannon-label"

-- PLACEHOLDER : à passer en locale
local TXT = {
  title = "Canon orbital",
  manual = "Manuel",
  auto = "Auto",
  idle = "En attente de cible",
  target = "Cible : %.0f, %.0f",
}

function orbital_gui.init()
  storage.orbital.gui = storage.orbital.gui or {}
end

local function destroy(player)
  local old = player.gui.relative[PANEL]
  if old then old.destroy() end
  storage.orbital.gui[player.index] = nil
end

local function build(player, unit)
  destroy(player)
  local cannon = storage.orbital.cannons[unit]
  if not cannon then return end

  local frame = player.gui.relative.add{
    type = "frame",
    name = PANEL,
    caption = TXT.title,
    direction = "vertical",
    anchor = {
      gui = defines.relative_gui_type.furnace_gui,
      position = defines.relative_gui_position.right,
      names = { C.CANNON },
    },
  }

  frame.add{
    type = "switch",
    name = SWITCH,
    switch_state = cannon.mode == "auto" and "right" or "left",
    left_label_caption = TXT.manual,
    right_label_caption = TXT.auto,
  }

  local label = frame.add{ type = "label", name = LABEL, caption = TXT.idle }

  local camera = frame.add{
    type = "camera",
    name = CAMERA,
    position = cannon.entity.position,
    surface_index = cannon.entity.surface.index,
    zoom = 0.4,
  }
  camera.style.width = 300
  camera.style.height = 300
  camera.visible = false

  storage.orbital.gui[player.index] = { unit = unit, label = label, camera = camera }
end

-- Appelé toutes les 5 ticks : recale la caméra sur la dernière position connue.
local function update()
  local states = storage.orbital and storage.orbital.gui or {}
  if not next(states) then return end

  for player_index, g in pairs(states) do
    local cannon = storage.orbital.cannons[g.unit]
    if not (cannon and cannon.entity.valid and g.camera.valid and g.label.valid) then
      local player = game.get_player(player_index)
      if player then destroy(player) else states[player_index] = nil end
    else
      local target = cannon.target
      if target and cannon.last_position then
        g.camera.visible = true
        g.camera.surface_index = target.surface_index
        g.camera.position = cannon.last_position
        g.label.caption = string.format(TXT.target, cannon.last_position.x, cannon.last_position.y)
      else
        g.camera.visible = false
        g.label.caption = TXT.idle
      end
    end
  end
end

orbital_gui.events = {
  [defines.events.on_gui_opened] = function(event)
    local entity = event.entity
    if not (entity and entity.valid and entity.name == C.CANNON) then return end
    local player = game.get_player(event.player_index)
    if player and entity.unit_number then build(player, entity.unit_number) end
  end,

  [defines.events.on_gui_closed] = function(event)
    local entity = event.entity
    if not (entity and entity.valid and entity.name == C.CANNON) then return end
    local player = game.get_player(event.player_index)
    if player then destroy(player) end
  end,

  [defines.events.on_gui_switch_state_changed] = function(event)
    local element = event.element
    if not (element and element.valid and element.name == SWITCH) then return end
    local g = storage.orbital.gui[event.player_index]
    local cannon = g and storage.orbital.cannons[g.unit]
    if cannon then
      cannon.mode = element.switch_state == "right" and "auto" or "manual"
    end
  end,
}

orbital_gui.on_nth_tick={
  [5]=update,

}

return orbital_gui