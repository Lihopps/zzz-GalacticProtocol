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
        entity.recipe_locked=true
	elseif (entity.name == "gp-orbital-elevator") then
		local sp=rendering.draw_sprite{
			sprite="gp-elevator-sprite",
			target={type = "entity", entity = entity, offset = {0, -4.6}},
			surface=entity.surface,
		}
		sp.render_layer="wires-above"
		sp.tall=true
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
	if event.recipe=="gp-coord-1" then
		local dyson=event.entity
		local force=event.entity.force

		local signal_green=dyson.get_circuit_network(defines.wire_connector_id.circuit_green)
		if signal_green then signal_green=signal_green.signals or {} end

		local signal_red=dyson.get_circuit_network(defines.wire_connector_id.circuit_red)
		if signal_red then signal_red=signal_red.signals or {} end

		local signals={}
		for _,signal in pairs(signal_red) do
			signals[signal.signal.name]=(signals[signal.signal.name] or 0)+signal.count
		end
		for _,signal in pairs(signal_green) do
			signals[signal.signal.name]=(signals[signal.signal.name] or 0)+signal.count
		end


		force.print("coordonnée send")
		--if signals["nauvis"]==24 then
		if prototypes.mod_data.gp_coord.data["standard"]==helpers.encode_string(helpers.table_to_json(signals)) then
			force.print("destination found")
			force.set_script_visible({type="space-location",name="gp-final-destination"},true)
			force.unlock_space_location("gp-final-destination")
		else
			force.print("destination not found")
			force.set_script_visible({type="space-location",name="gp-final-destination"},false)
			force.lock_space_location("gp-final-destination")
		end
	end
end

local entities={}

entities.events={
	[defines.events.on_built_entity]=on_entity_build,
	[defines.events.on_robot_built_entity]=on_entity_build,
	[defines.events.on_space_platform_built_entity]=on_entity_build,
	[prototypes.recipe["gp-coord-1"].on_crafted_event]=crafted

	
}

return entities