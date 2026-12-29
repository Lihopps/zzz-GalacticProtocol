local library = {}

-- ─── Constantes ─────────────────────────────────────────────────────────────
-- Entités "gp-ancient-librairy-<i>" (i = nombre) -> sprite du même nom
local ENTITY_PATTERN = "^gp%-ancient%-library%-(%d+)$"
local FRAME_NAME     = "gp_ancient_library_frame"
local CLOSE_TAG      = "gp_lib_action"     -- tag propre à cette GUI (pas de conflit avec le terminal)

-- Part maximale de l'écran occupée par la fenêtre
local MAX_SCREEN_RATIO = 0.8

local SCROLLBAR_SIZE = 12   -- largeur d'une barre de défilement

-- ─── Helpers ────────────────────────────────────────────────────────────────

--- Exécute fn en protégé, renvoie nil en cas d'erreur.
local function safe(fn)
  local ok, result = pcall(fn)
  if ok then return result end
  return nil
end

--- Taille max (en pixels GUI) du scroll-pane selon la résolution du joueur.
local function max_size(player)
  local res   = player.display_resolution
  local scale = player.display_scale
  if not (res and scale and scale > 0) then return 1200, 700 end
  -- on retire la place de la barre de titre et des marges
  local w = res.width  / scale * MAX_SCREEN_RATIO - 40
  local h = res.height / scale * MAX_SCREEN_RATIO - 80
  return math.max(w, 300), math.max(h, 200)
end

-- ─── GUI ────────────────────────────────────────────────────────────────────

function library.close(player)
  local frame = player.gui.screen[FRAME_NAME]
  if frame and frame.valid then frame.destroy() end
end

function library.open(player, entity)
  library.close(player)

  local sprite_name = entity.name          -- le sprite porte le nom de l'entité
  local sprite_ok   = helpers.is_valid_sprite_path(sprite_name)

  local frame = player.gui.screen.add {
    type = "frame", name = FRAME_NAME, direction = "vertical",
  }
  frame.auto_center = true

  -- Barre de titre (déplaçable) : nom localisé de l'entité
  local titlebar = frame.add { type = "flow", direction = "horizontal" }
  titlebar.drag_target = frame
  titlebar.add {
    type = "label", style = "frame_title",
    caption = entity.localised_name, ignored_by_interaction = true,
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
    tags = { [CLOSE_TAG] = "close" },
  }

  -- Contenu : scroll-pane (dans les deux sens) qui contient le sprite
  local content = frame.add {
    type = "frame", style = "inside_shallow_frame", direction = "vertical",
  }

  local max_w, max_h = max_size(player)
  -- naked_scroll_pane : pas de padding ni de fond, donc pas de marge morte
  local scroll = content.add {
    type = "scroll-pane", style = "naked_scroll_pane", direction = "vertical",
    horizontal_scroll_policy = "auto", vertical_scroll_policy = "auto",
  }
  scroll.style.padding = 0
  scroll.style.maximal_width  = max_w
  scroll.style.maximal_height = max_h

  if sprite_ok then
    -- Le sprite garde sa taille native ; le scroll-pane gère le dépassement
    local image = scroll.add { type = "sprite", sprite = sprite_name }

    -- On ajuste le scroll-pane à la taille réelle du sprite : on ne réserve
    -- la place d'une barre de défilement que si elle est vraiment nécessaire.
    local nat_w = safe(function() return image.style.natural_width end)
    local nat_h = safe(function() return image.style.natural_height end)
    if nat_w and nat_h and nat_w > 0 and nat_h > 0 then
      local need_v = nat_h > max_h
      local need_h = nat_w > max_w
      scroll.style.width  = math.min(nat_w + (need_v and SCROLLBAR_SIZE or 0), max_w)
      scroll.style.height = math.min(nat_h + (need_h and SCROLLBAR_SIZE or 0), max_h)
    end
  else
    local label = scroll.add {
      type = "label",
      caption = {"gp-error.no_sprite",sprite_name},
    }
    label.style.margin = 12
  end

  player.opened = frame
end

-- ─── Événements ─────────────────────────────────────────────────────────────

local function on_gui_opened(event)
  if event.gui_type ~= defines.gui_type.entity then return end
  local entity = event.entity
  if not (entity and entity.valid) then return end
  if not entity.name:match(ENTITY_PATTERN) then return end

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
  if player then library.open(player, entity) end
end

local function on_gui_closed(event)
  local element = event.element
  if element and element.valid and element.name == FRAME_NAME then
    local player = game.get_player(event.player_index)
    if player then library.close(player) end
  end
end

local function on_gui_click(event)
  local element = event.element
  if not (element and element.valid) then return end
  local tags = element.tags
  if not (tags and tags[CLOSE_TAG] == "close") then return end

  local player = game.get_player(event.player_index)
  if player then library.close(player) end
end

-- Ferme les GUI ouvertes lors d'une mise à jour du mod
local function destroy_all_guis()
  for _, player in pairs(game.players) do
    library.close(player)
  end
end

-- ─── Interface compatible event_handler ─────────────────────────────────────

library.on_configuration_changed = destroy_all_guis

library.events = {
  [defines.events.on_gui_opened] = on_gui_opened,
  [defines.events.on_gui_closed] = on_gui_closed,
  [defines.events.on_gui_click]  = on_gui_click, 

}

return library

