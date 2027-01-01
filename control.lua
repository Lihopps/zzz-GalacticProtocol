local handler = require("__core__.lualib.event_handler")

handler.add_libraries({
	require("script.freeplay"),
	require("script.main"),
	require("script.cargo"),
	require("script.entity"),
	require("script.platform"),
	require("script.surface"),
	require("script.hazard"),
	require("script.elevator"),
	require("script.terminal"),
	require("script.library"),
	require("script.ancient-site"),
	require("script.orbital-canon"),
	require("script.orbital-canon-gui"),
	require("script.orbital-radar")
})

if lihop_debug then
	require("tools.ship_generator")
end
