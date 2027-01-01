local util_math = require("util.math")
local star_factory=require("script.star-factory")

local function is_spider_item(stack)
  if not (stack and stack.valid_for_read) then return false end
  local place = stack.prototype.place_result
  return place ~= nil and place.type == "spider-vehicle"
end

local function insert_into_spider(spider, stack)
  local trunk = spider.get_inventory(defines.inventory.spider_trunk)
  local ammo  = spider.get_inventory(defines.inventory.spider_ammo)
  local trash = spider.get_inventory(defines.inventory.spider_trash)

  local order = {}
  if stack.prototype.type == "ammo" and ammo then order[#order + 1] = ammo end
  if trunk then order[#order + 1] = trunk end
  if trash then order[#order + 1] = trash end

  local total = 0
  for _, inv in ipairs(order) do
    if stack.count == 0 then break end
    local inserted = inv.insert(stack)
    if inserted > 0 then
      stack.count = stack.count - inserted
      total = total + inserted
    end
  end
  return total
end

-- Vrai uniquement si le pod atterrit au sol (pas dans un hub / landing pad / plateforme)
local function lands_on_ground(pod)
  local dest = pod.cargo_pod_destination
  if not dest then return false end
  return dest.type == defines.cargo_destination.surface
end

local function on_pod_landed(event)
  local pod = event.cargo_pod
  if not (pod and pod.valid) then return end

  -- Atterrissage dans un hub : on laisse le jeu gérer
  if not lands_on_ground(pod) then return end

  local inv = pod.get_inventory(defines.inventory.cargo_unit)
  if not inv or inv.is_empty() then return end

  local surface = pod.surface
  local spiders = {}

  for i = 1, #inv do
    local stack = inv[i]
    if is_spider_item(stack) then
      local proto = stack.prototype.place_result
      local pos = surface.find_non_colliding_position(
        proto.name, pod.position, 30, 1
      ) or pod.position

      local spider = surface.create_entity{
        name     = proto.name,
        position = pos,
        force    = pod.force,
        quality  = stack.quality,
        item     = stack,
      }

      if spider and spider.valid then
        spiders[#spiders + 1] = spider
        stack.count = stack.count - 1
      end
    end
  end

  if #spiders == 0 then return end

  local idx = 1
  for i = 1, #inv do
    local stack = inv[i]
    while stack.valid_for_read and idx <= #spiders do
      local moved = insert_into_spider(spiders[idx], stack)
      if stack.valid_for_read and stack.count > 0 and moved == 0 then
        idx = idx + 1
      end
    end
  end
end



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
                local t=0
                for name,_ in pairs(possible_discovery) do
                    t=t+1
                end
                game.print("satellite can't find anything, but there are ".. (t-1).." to discover")
                return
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
        return
    end
    on_pod_landed(e)
end

local cargo = {}

cargo.events = {
    [defines.events.on_cargo_pod_finished_ascending] = on_cargo_pod_finished_ascending,
    [defines.events.on_cargo_pod_finished_descending] = on_cargo_pod_finished_descending
   
}

return cargo


