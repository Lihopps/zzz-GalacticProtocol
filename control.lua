local handler = require("__core__.lualib.event_handler")

handler.add_libraries({
	require("script.main"),
	require("script.cargo"),
	require("script.entity"),
	require("script.platform"),
	require("script.surface"),
	require("script.hazard"),
	require("script.cargo-switch"),
	require("script.elevator"),
	require("util.gprotocole")
	
})


-- local function dump(tag, player)
--   game.print(string.format("[%s] tick=%d render_mode=%s gui_type=%s controller=%s",
--     tag, game.tick,
--     tostring(player.render_mode),
--     tostring(player.opened_gui_type),
--     tostring(player.controller_type)))
-- end

-- script.on_event(defines.events.on_gui_opened, function(e)
--   dump("gui_opened(" .. tostring(e.gui_type) .. ")", game.get_player(e.player_index))
-- end)

-- script.on_event(defines.events.on_gui_closed, function(e)
--   dump("gui_closed(" .. tostring(e.gui_type) .. ")", game.get_player(e.player_index))
-- end)

-- script.on_event(defines.events.on_player_controller_changed, function(e)
--   dump("controller_changed", game.get_player(e.player_index))
-- end)

-- script.on_event(defines.events.on_player_changed_surface, function(e)
--   game.print(e.surface_index)
-- end)

-- -- polling fallback: print only when something changes
-- local last = {}
-- script.on_nth_tick(5, function()
--   for _, p in pairs(game.connected_players) do
--     local key = tostring(p.render_mode) .. "|" .. tostring(p.opened_gui_type) .. "|" .. tostring(p.controller_type)
--     if last[p.index] ~= key then
--       last[p.index] = key
--       dump("poll", p)
--     end
--   end
-- end)