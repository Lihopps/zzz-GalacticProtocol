local util_math = require("util.math")

local function set_recipe(surface, name)
    if not surface then return end
    local harvesters = surface.find_entities_filtered { name = "gp-harvester" }
    for _, harvester in pairs(harvesters) do
        if harvester and harvester.valid then
            harvester.set_recipe(name)
        end
    end
end


local function on_space_platform_changed_state(e)
    local platforme = e.platform
    if not platforme then return end
    if platforme.space_location then
        local spl = platforme.space_location.name
        if storage.mod_data.space_location_info[spl] then
            -- si c'est une geante gazeuse
            if storage.mod_data.space_location_info[spl].gazeous_field then
                --on debloque la recherche
                if util_math.all_prerequisite(platforme.force.technologies["gp-gazeous-harvesting-1"]) then
                    platforme.force.script_trigger_research("gp-gazeous-harvesting-1")

                    --on defini la recette
                    set_recipe(platforme.surface,
                        "gp-harvesting-" .. storage.mod_data.space_location_info[spl].gazeous_field)
                end
                return
            elseif storage.mod_data.space_location_info[spl].belt then
                if util_math.all_prerequisite(platforme.force.technologies["promethium-science-pack-gp"]) then
                    platforme.force.script_trigger_research("promethium-science-pack-gp")
                end
            elseif storage.mod_data.space_location_info[spl].star then
                if util_math.all_prerequisite(platforme.force.technologies["gp-star-factory-1"]) then
                    platforme.force.script_trigger_research("gp-star-factory-1")
                end
            end
        end
    end
    set_recipe(platforme.surface, nil)
end




local plateform = {}

plateform.events = {
    [defines.events.on_space_platform_changed_state] = on_space_platform_changed_state,
}

return plateform
