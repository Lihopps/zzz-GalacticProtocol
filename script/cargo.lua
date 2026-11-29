local util_math = require("util.math")
local star_factory=require("script.star-factory")

local cargo = {}

local function canberesearched(force, name)
    local bool = true
    local prerequisites = prototypes.technology[name].prerequisites
    for tname, data in pairs(prerequisites) do
        if not force.technologies[tname] then
            return false
        else
            if not force.technologies[tname].researched then
                return false
            end
        end
    end

    return bool
end

local function discover_stellar_object(pod)
    local space_location = pod.surface.planet and pod.surface.planet.name or pod.surface.platform.space_location.name
    local possible_discovery = storage.mod_data.connections[space_location] or {}
    if next(possible_discovery) then
        local disc = util_math.weighted_random(possible_discovery)
        if disc[1] == "GP-CARRYING" then game.print("satellite can't find anything_1") end
        local carry = possible_discovery["GP-CARRYING"] or 0
        local chance = util_math.map(disc[2], 10000, 3000000, 0.1, 0.02)
        local canbe = canberesearched(pod.force, "planet-discovery-" .. disc[1])
        if canbe then
            if math.random() < chance + carry then
                game.print("discover " .. disc[1])
                storage.mod_data.connections[space_location][disc[1]] = nil
                storage.mod_data.connections[space_location]["GP-CARRYING"] = nil
                storage.mod_data.connections[disc[1]][space_location] = nil
                pod.force.script_trigger_research("planet-discovery-" .. disc[1])

                -- if storage.mod_data.space_location_info[space_location] then
                --     -- si c'est une geante gazeuse
                --     if storage.mod_data.space_location_info[space_location].gazeous_field then
                --         --on debloque la recherche
                --         -- if canberesearched(pod.force,"gp-gazeous-harvesting-1") then
                --         --     platforme.force.script_trigger_research("gp-gazeous-harvesting-1")
                --         -- end
                --     elseif storage.mod_data.space_location_info[space_location].starfield then
                --         --on debloque un truc pour les etoile
                --     elseif storage.mod_data.space_location_info[space_location].belt then
                --         if canberesearched(pod.force,"promethium-science-pack") then
                --             platforme.force.script_trigger_research("promethium-science-pack")
                --         end
                --     end
                -- end
                return
            else
                --if not storage.mod_data.connections[space_location]["GP-CARRYING"] then storage.mod_data.data.connections[space_location]["GP-CARRYING"]=0 end
                storage.mod_data.connections[space_location]["GP-CARRYING"] = (storage.mod_data.connections[space_location]["GP-CARRYING"] or 0) +
                    0.025
                game.print("satellite can't find anything, but there are ".. #possible_discovery.." to discover")
            end
        end
    end
    game.print("satellite can't find anything")
end

local function harvest_gas_object(pod, inv)
    local space_location = pod.surface.platform and pod.surface.platform.space_location.name or nil
    if storage.mod_data.space_location_info[space_location] then
        -- si c'est une geante gazeuse
        if storage.mod_data.space_location_info[space_location].gazeous_field then
            local field_mult=storage.mod_data.gp_gazeous_productivity[storage.mod_data.space_location_info[space_location].gazeous_field]
            local tech_mult=1+0
            local bonus_count=math.floor((field_mult*tech_mult)*10)
            storage.cargo_pod[pod.unit_number]={count=bonus_count,name="gp-gazeous-field-barrel"}
        end
    end
end

local function harvest_star_object(pod, inv)

end

local function  to_star_factory(pod,item)
    star_factory.to_star_factory(pod,item)
end

local function on_cargo_pod_finished_ascending(e)
    local pod = e.cargo_pod
    if not (pod and pod.valid) then return end
    if not e.launched_by_rocket then return end
    
    local inv = pod.get_inventory(defines.inventory.cargo_unit)
    if inv.is_empty() then return end
    local count = inv and inv.get_item_count("gp-satellite-disco") or 0
    if count > 0 then
        discover_stellar_object(pod)
        return
    end
    count = inv and inv.get_item_count("gp-satellite-gas") or 0
    if count > 0 then
        harvest_gas_object(pod, inv)
        return
    end

    -- count = inv and inv.get_item_count("satellite_harvest_star") or 0
    -- if count > 0 then
    --     harvest_star_object(pod, inv)
    -- end
    if not pod.cargo_pod_origin then return end
    if not pod.cargo_pod_origin.name=="gp-platform-rocket-silo" then return end
    if inv.get_contents()[1].name then
        -- ici mettre le test de la tech
        to_star_factory(pod,inv.get_contents()[1])
    end
end

local function on_cargo_pod_finished_descending(e)
    local pod = e.cargo_pod
    if not pod or not pod.valid then return end
    if storage.cargo_pod[pod.unit_number] then
        local inv = pod.get_inventory(defines.inventory.cargo_unit)
        if not inv then return end
        inv.clear()
        inv.insert({name=storage.cargo_pod[pod.unit_number].name,count=storage.cargo_pod[pod.unit_number].count})
        storage.cargo_pod[pod.unit_number]=nil
    end
end

cargo.events = {
    [defines.events.on_cargo_pod_finished_ascending] = on_cargo_pod_finished_ascending,
    [defines.events.on_cargo_pod_finished_descending] = on_cargo_pod_finished_descending
   
}

return cargo


