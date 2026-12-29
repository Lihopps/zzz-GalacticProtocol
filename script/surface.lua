local TOTAL_DYSON_PART=502605-(502605*0.05)--5% d'erreur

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
	--game.print("created")
	local surface=game.surfaces[event.surface_index]
	if storage.mod_data.gp_dyson_site==surface.name then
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
		local dyson=surface.create_entity{
			name="gp-dyson-factory",
			position={x=1,y=0},
			force="player",
		}
		local ordi=surface.create_entity{
			name="gp-ancient-terminal",
			position={x=1,y=5},
			force="player",
		}
		if not dyson then return end
		if not ordi then return end

		ordi.get_or_create_control_behavior().add_section()
		local section =ordi.get_or_create_control_behavior().get_section(1)
		local base=prototypes.mod_data.gp_coord.data["standard"]
		base=helpers.decode_string(base)
		base=helpers.json_to_table(base)
		local filters={}
		for name,value in pairs(base) do
			table.insert(filters,{
				value={
					type="space-location",
					name=name,
					quality="normal"
				},
				min=value
			})
		end
		section.filters=filters
        ordi.get_wire_connector(defines.wire_connector_id.circuit_red, true).connect_to(dyson.get_wire_connector(defines.wire_connector_id.circuit_red, true))
		--ordi.get_wire_connector(defines.wire_connector_id.circuit_green, true).connect_to(dyson.get_wire_connector(defines.wire_connector_id.circuit_green, true))
		
		dyson.set_recipe("gp-coord-1")
		dyson.recipe_locked=true
		dyson.destructible=false
		ordi.destructible=false
		dyson.temperature=0	
		--ordi.combinator_description={"star.dont_touch"}
		dyson.set_tooltip_field({
			id=1,
			name={"star.relay-position"},
			value=""
		})

	end
end

local function check_for_victory()
	local surf=game.surfaces[storage.mod_data.gp_dyson_site]
	if not surf then return end
	if not surf.is_chunk_generated({0,0}) then return end
	local dyson=surf.find_entity("gp-dyson-factory",{x=0,y=0})
	if not dyson then return end
	--if dyson.temperature>=1000000000 then return end
	--local build=surf.count_tiles_filtered{name="gp-dyson-part"}
	local rem=surf.count_tiles_filtered{name="gp-empty-space-inner"}
	local percent=1-math.min(rem/TOTAL_DYSON_PART,1)
	dyson.temperature=percent*(1000000000/0.998)
	if dyson.temperature<1000000000 then
		dyson.crafting_progress=0
	end
	
end

local surface={}

surface.on_nth_tick = {
    [60]=check_for_victory
}

surface.events={
	["toggle-PLANET"] = toogle_planet_visibility,
	["toggle-platform-hub"] = toogle_platform_hub,
	[defines.events.on_surface_created]=on_surface_created
}

return surface

