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


local entities={}

entities.events={
	[defines.events.on_built_entity]=on_entity_build,
	[defines.events.on_robot_built_entity]=on_entity_build,
	[defines.events.on_space_platform_built_entity]=on_entity_build,

	
}

return entities