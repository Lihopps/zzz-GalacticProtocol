local function toogle_planet_visibility(e)
	if e.selected_prototype then
		if e.selected_prototype.base_type=="space-location" then
			if e.selected_prototype.derived_type=="planet" then
				local surface=game.planets[e.selected_prototype.name].surface
				if surface and surface.valid then
					local player=game.players[e.player_index]
					local hidden=player.force.get_surface_hidden(surface) or false
					player.force.set_surface_hidden(surface,not hidden)
					
					player.game_view_settings.show_surface_list=false
					player.game_view_settings.show_surface_list=true
					
				end
			end
		end
	end
end

local function toogle_platform_hub(e)
	local player=game.players[e.player_index]
	if not player then return end
	if not player.valid then return end
	if not player.character then return end
	
		if player.hub then 
			player.leave_space_platform()
			player.set_controller { type = player.physical_controller_type, character = player.character }
			local pos = player.physical_surface.find_non_colliding_position("character", player.physical_position, 6, 0.1) or { 4.19922, 4.19922 }
			player.teleport(pos)
			return
		end
	return
end

local function on_surface_created(event)
	game.print("created")
	local surface=game.surfaces[event.surface_index]
	if storage.mod_data.gp_star_list[surface.name] then
		surface.create_global_electric_network()
		surface.show_clouds=false
		surface.always_day=true
		local sprite=rendering.draw_sprite{
			sprite="visible-planets-"..surface.name,
			target={x=0,y=0},
			surface=surface,
			render_layer="zero",
			x_scale=10,
			y_scale=10
		}
	end
end


local surface={}


surface.events={
	["toggle-PLANET"] = toogle_planet_visibility,
	["toggle-platform-hub"] = toogle_platform_hub,
	[defines.events.on_surface_created]=on_surface_created
}

return surface

