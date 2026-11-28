local function set_recipe(surface,name)
    if not surface then return end
    local harvesters=surface.find_entities_filtered{name="gp-harvester"}
    for _,harvester in pairs(harvesters) do
        if harvester and harvester.valid then 
            harvester.set_recipe(name)
        end
    end
end


local function on_space_platform_changed_state(e)
    local platforme=e.platform
    if not platforme then return end
    if platforme.space_location then 
        local spl=platforme.space_location.name
        if storage.mod_data.space_location_info[spl] then
            -- si c'est une geante gazeuse
            if  storage.mod_data.space_location_info[spl].gazeous_field then
                --on debloque la recherche
                platforme.force.script_trigger_research("gp-gazeous-harvesting-1") 

                --on defini la recette
                set_recipe(platforme.surface,"gp-harvesting-" .. storage.mod_data.space_location_info[spl].gazeous_field)
                
                return
            elseif storage.mod_data.space_location_info[spl].belt then
                platforme.force.script_trigger_research("promethium-science-pack")
            end   
        end
    end
    set_recipe(platforme.surface,nil)
end




local plateform={}


plateform.events={
	[defines.events.on_space_platform_changed_state]=on_space_platform_changed_state,
}


return plateform