local simulation_error={}


--- Enregistre une menu simulation qui n'affiche rien d'autre qu'un message.
--- @param name string       Nom unique de la simulation
--- @param message LocalisedString|string  Message (texte ou clé de locale)
--- @param position {x:number,y:number}    Position du message (et centre de la caméra)
--- @param options table|nil
---   save   : string  Chemin du save .zip (défaut: "__space-mod__/menu-simulations/empty.zip")
---   length : number  Durée en ticks (défaut: 600)
---   zoom   : number  Zoom caméra (défaut: 1)
---   size   : number  Taille du texte (défaut: 2)
---   color  : table   Couleur du texte (défaut: blanc)
---   checkboard : boolean  Damier de fond (défaut: false)
function simulation_error.create_message_simulation(name, message, position, options)
  options = options or {}

  local params = serpent.line({
    message  = message,
    position = {position.x or position[1], position.y or position[2]},
    zoom     = options.zoom or 1,
    size     = options.size or 2,
    color    = options.color or {r = 1, g = 1, b = 1},
  }, {comment = false})

  local script = "local p = " .. params .. [[

    game.simulation.camera_position = {x=0,y=0}
    game.simulation.camera_zoom = p.zoom
  ]]

  local update = "local p = " .. params .. [[
    for i,line in ipairs(p.message) do
      rendering.draw_text{
        text = line,
        target = {type = "position", position = {p.position[1],p.position[2]+i}},
        size = p.size,
        color = p.color,
        alignment = "center",
        vertical_alignment = "middle",
        surface=game.surfaces[1],
        use_rich_text=true
      }
    end
  ]]

  local simulations = data.raw["utility-constants"]["default"].main_menu_simulations
  simulations[name] = {
    checkboard = options.checkboard or false,
    --save       = options.save or "__space-mod__/menu-simulations/empty.zip",
    length     = options.length or 600,
    init       = script,
    update     = update,
    --mods       = {"zzz-GalacticProtocol"}, -- ne s'affiche que si le mod est actif
  }
end



return simulation_error
-- -- Exemple
-- create_message_simulation(
--   "space_welcome",
--   {"space-mod.welcome-message"},
--   {x = 0, y = 0},
--   {size = 3, length = 900}
-- )