local function create_trigger(object)
    local research_trigger = {
        type = "scripted",
        trigger_description = { "star.discovery" }
    }
    return research_trigger
end

local function update_del(technology,loc)
    local prere = table.deepcopy(technology.prerequisites)
    for _, tech in pairs(data.raw["technology"]) do
        if tech.prerequisites then
            for i, pre in ipairs(tech.prerequisites) do
                if pre == technology.name then
                    util.merge({ tech.prerequisites, prere })
                    for _, p in pairs(prere) do
                        table.insert(tech.prerequisites, p)
                    end
                    table.remove(tech.prerequisites, i)
                    break
                end
            end
        end
    end
    data.raw["technology"][technology.name].localised_description="keeped for mod"
    if not loc then return end
    for name,tips in pairs(data.raw["tips-and-tricks-item"]) do
        if tips.trigger then
            if tips.trigger.type=="research" then
                if tips.trigger.technology==technology.name then
                    tips.trigger.technology= "planet-discovery-" .. loc
                end
            end
        end
    end
end

local function define_icon(recipe)
    recipe = data.raw["recipe"][recipe]
    if recipe.icon then
        return {
            {
                icon = recipe.icon
            }
        }
    end
    local result = recipe.main_product or recipe.results[1].name
    local result2 = data.raw.item[result] or data.raw.fluid[result] or data.raw["item-with-entity-data"][result]
    if result2.icons then return result2.icons end
    return {
        {
            icon = result2.icon
        }
    }
end


local function update_copy_icon(original_technology)
    local technology = table.deepcopy(data.raw["technology"][original_technology.name])
    technology.name = technology.name .. "-gp"
    
    --on cherche le 1er recipe-unlock et on le mets en icon
    for _, effect in pairs(technology.effects) do
        if effect.type == "unlock-recipe" then
            technology.icons = data.raw["recipe"][effect.recipe].icons or define_icon(effect.recipe)
            technology.description=nil
            technology.localised_description=nil
            local f_item=data.raw["recipe"][effect.recipe]["results"][1].name
            local proto=data.raw.item[f_item] or data.raw.fluid[f_item] or data.raw["item-with-entity-data"][f_item]
            technology.localised_name={"?",{"recipe-name."..effect.recipe},{"item-name."..proto.name},{"entity-name."..proto.name},{"fluid-name."..proto.name}} 
            break
        end
    end
    
    for _, tech in pairs(data.raw["technology"]) do
        if tech.prerequisites then
            for i, pre in ipairs(tech.prerequisites) do
                if pre == original_technology.name then
                    tech.prerequisites[i]=technology.name
                end
            end
        end
    end
    data.extend({ technology })
end

local dvg = {}



function dvg.create_technology(object,prerequisites)
    if not object then return end
    --if data.raw["technology"]["planet-discovery-" .. object.name.."-gp"] then return end
    if not object.icons then
        object.icons = { {
            icon = object.icon,
            icon_size = object.icon_size,
            scale = 512 / (object.icon_size or 512)
        } }
    end
    local icons = table.deepcopy(object.icons)
    table.insert(icons, {
        icon = "__core__/graphics/icons/technology/constants/constant-planet.png",
        icon_size = 128,
        scale = 0.25,
        shift = { 25, 25 },
        floating = true
    })
    local technology = {
        type = "technology",
        name = "planet-discovery-" .. object.name,
        --localised_description = { "?", { "technology-description.planet-discovery-" .. object.name }, object.localised_description },
        localised_name={"technology-name.planet-discovery", object.name},
        gp_tech = true,
        hidden = not lihop_debug,
        hidden_in_factoriopedia = false,
        icons = icons,
        icon_size = 512,
        effects =
        {
            {
                type = "unlock-space-location",
                space_location = object.name,
                use_icon_overlay_constant = true
            },
            {
                type = "unlock-travel-to-space-platforms",
                modifier = true
            }
        },
        prerequisites = prerequisites or { "gp-satellite" },
        research_trigger = create_trigger(object)
    }

    data:extend({ technology })
end

---rework toutes les tech existante qui decouvrent les planetes en faisant déblocage script + prérequis
function dvg.rework()
    local temp_loc = {}

    for name, technology in pairs(data.raw["technology"]) do
        if technology.effects and not technology.gp_tech then
            local del = false
            local loc=nil
            for i = #technology.effects, 1, -1 do
                if technology.effects[i].type == "unlock-space-location" then
                    table.insert(temp_loc, technology.effects[i].space_location)
                    loc=table.deepcopy(technology.effects[i].space_location)
                    table.remove(technology.effects, i)
                    del = true
                    --effect=nil
                elseif technology.effects[i].type == "unlock-travel-to-space-platforms" then
                    table.remove(technology.effects, i)
                end
            end
            if del then
                if #technology.effects == 0 then
                    --aucun effet on delete et on mets les precedant et antécedant
                    update_del(technology,loc)
                else
                    -- on met a jour l'icon (on duplique et on update)
                    update_copy_icon(technology)
                end
                
            end
            -- if disco then
            --     --technology.unit=nil
            --     technology.research_trigger=create_trigger(data.raw["space-location"][disco])
            --     table.insert(technology.prerequisites,"gp-satellite")
            -- end
        end
    end
    for _, loc in ipairs(temp_loc) do
        dvg.create_technology(data.raw["planet"][loc] or data.raw["space-location"][loc] or nil)
    end
    table.insert(data.raw["technology"]["space-platform-thruster"], {
        type = "unlock-travel-to-space-platforms",
        modifier = true
    })
end

return dvg
