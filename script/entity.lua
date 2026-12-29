local function on_entity_build(e)
	local entity = e.entity or e.created_entity
	local constructeur = nil
	if e.player_index then
		constructeur = game.players[e.player_index]
	else
		constructeur = e.robot or e.platform
	end
	if not entity or not entity.valid then
		return
	end
	if not constructeur or not constructeur.valid then
		return
	end
	if (entity.name == "gp-harvester") then
		entity.recipe_locked = true
	elseif (entity.name == "gp-orbital-elevator") then
		local sp = rendering.draw_sprite {
			sprite = "gp-elevator-sprite",
			target = { type = "entity", entity = entity, offset = { 0, -4.6 } },
			surface = entity.surface,
		}
		sp.render_layer = "wires-above"
		sp.tall = true
	end

	---test.on_entity_build(e)
	-- for _,force in pairs(game.forces) do
	--     for name,_ in pairs(prototypes.space_location) do
	-- 		if name~="nauvis" and name~="gleba" then
	-- 			force.lock_space_location(name)
	--         	--force.set_script_visible({type="space-location",name=name},false)
	-- 		end
	--     end
	-- end
end

local function crafted(event)
	if event.recipe == "gp-coord-1" then
		local dyson = event.entity
		local force = event.entity.force
		dyson.temperature = 0

		local signal_green = dyson.get_circuit_network(defines.wire_connector_id.circuit_green)
		if signal_green then signal_green = signal_green.signals or {} else signal_green ={} end

		local signal_red = dyson.get_circuit_network(defines.wire_connector_id.circuit_red)
		if signal_red then signal_red = signal_red.signals or {} else signal_red ={} end

		local signals = {}
		for _, signal in pairs(signal_red) do
			signals[signal.signal.name] = (signals[signal.signal.name] or 0) + signal.count
		end
		for _, signal in pairs(signal_green) do
			signals[signal.signal.name] = (signals[signal.signal.name] or 0) + signal.count
		end


		--force.print("coordonnée send")


		local coded=helpers.encode_string(helpers.table_to_json(signals))
		
		if prototypes.mod_data.gp_coord.data["standard"] == coded then
			dyson.set_tooltip_field({
				id = 1,
				name = { "star.relay-position" },
				value = "home"
			})
			--force.lock_space_location("gp-final-destination-secret")
			if not force.is_space_location_unlocked("gp-final-destination") then
				force.unlock_space_location("gp-final-destination")
			end
			dyson.custom_status={
				diode=defines.entity_status_diode.green,
				label={"star.target_confirmed"}
			}
		elseif prototypes.mod_data.gp_coord.data["secret"] == coded then
			game.print("secret")
			force.lock_space_location("gp-final-destination")
			dyson.set_tooltip_field({
				id = 1,
				name = { "star.relay-position" },
				value = "la position secret"
			})
			if not force.is_space_location_unlocked("gp-final-destination-secret") then
				force.unlock_space_location("gp-final-destination-secret")
			end
			dyson.custom_status={
				diode=defines.entity_status_diode.green,
				label={"star.target_confirmed"}
			}
		else
			dyson.set_tooltip_field({
				id = 1,
				name = { "star.relay-position" },
				value = "[virtual-signal=signal-no-entry]"
			})
			dyson.custom_status={
				diode=defines.entity_status_diode.yellow,
				label={"star.incorrect_code"}
			}
			force.lock_space_location("gp-final-destination")
			--force.lock_space_location("gp-final-destination-secret")
		end
	end
end

local entities = {}

entities.events = {
	[defines.events.on_built_entity] = on_entity_build,
	[defines.events.on_robot_built_entity] = on_entity_build,
	[defines.events.on_space_platform_built_entity] = on_entity_build,
	[prototypes.recipe["gp-coord-1"].on_crafted_event] = crafted


}

return entities
