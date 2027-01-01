--all function that collect data (tile,entity,etc to populate planets)


local collector = {}

local function contains_filter(str, filters)
    str = string.lower(str)
    for _, filter in pairs(filters) do
        if str:find(filter, 1, true) then
            return true
        end
    end
    return false
end

-- un élément est retenu si :
--   dmin ~= dmax : dmin <= A <= dmax
--   dmin == dmax : |A - dmin| <= B
-- si expanded on prend toujours B
local function matches(e, A, B, expanded)
    if expanded then
        return A >= (e.dmin-B) and A <= (e.dmax+B)
    end
    if e.dmin == e.dmax then
        return math.abs(A - e.dmin) <= B
    end
    return A >= e.dmin and A <= e.dmax
end

local function filter_group(group, A, B, expanded)
    local out = {}
    for name, e in pairs(group) do
        if matches(e, A, B, expanded) then out[name] = e end
    end
    return out
end

-- un élément est retenu si :
--   dmin ~= dmax : dmin <= A <= dmax
--   dmin == dmax : |A - dmin| <= B
function collector.filter_collecte(collected, A, B, expanded)
    B = B or 0
    if expanded and (A+B)>collected.data.max then A=collected.data.max end
    if not expanded and A>collected.data.max then A=collected.data.max end
    -- local fluids={}
    -- for fluid,data in pairs(collected.tile.fluid) do
    --     fluids[fluid]=filter_group(data, A, B, expanded)
    -- end
    -- local out={
    --     tile       = {
    --         land  = filter_group(collected.tile.land, A, B, expanded),
    --         fluid = fluids,
    --     },
    --     entity     = filter_group(collected.entity, A, B, expanded),
    --     decorative = filter_group(collected.decorative, A, B, expanded),
    --     cliff=filter_group(collected.cliff,A,B,expanded)
    -- }
    local out={}
    for name,c_data in pairs(collected) do
        if name=="data" then goto continue end
        if not out[name] then out[name]={} end
        if name=="tile" then
            local fluids={}
            for fluid,data in pairs(collected.tile.fluid) do
                local g=filter_group(data, A, B, expanded)
                fluids[fluid]=next(g) and g or nil
            end
            out[name]["fluid"]=fluids
            out[name]["land"]=filter_group(collected[name]["land"], A, B, expanded)
        else
            out[name]=filter_group(c_data,A,B,expanded)
        end

        ::continue::
    end
    return out
end


local function add(target, name, d,fluid,control,force)
        if fluid then
            if not target[fluid] then target[fluid]={} end
            target=target[fluid]
        end
        local e = target[name]
        if not e then
            target[name] = { dmin = d, dmax = d, n = 1,control=control,force=force } -- n = nombre de planètes
        else
            if d < e.dmin then e.dmin = d end
            if d > e.dmax then e.dmax = d end
            e.n = e.n + 1
        end
    end

function collector.collect_custom(collecte,custom_list)
    for _,name_l in pairs(custom_list) do
        for name,proto in pairs(data.raw[name_l]) do
            if proto.autoplace then
                if proto.autoplace.control then
                    local control=proto.autoplace.control
                    local force=proto.autoplace.force or "neutral"
                    local pnames = {}
                    for name in pairs(data.raw.planet) do pnames[#pnames + 1] = name end
                    table.sort(pnames)

                    for _, pname in ipairs(pnames) do
                        local p = data.raw.planet[pname]
                        local s = p.map_gen_settings and p.map_gen_settings.autoplace_controls

                        if s and type(p.distance) == "number" then
                            local d = p.distance
                            if s[control] then
                                if not collecte[name_l] then collecte[name_l]={} end
                                add(collecte[name_l], name, d,nil,control,force)
                            end
                        end
                    end
                else
                -- on force l'ajout de certain
                    if proto.name=="gp-crystal-tree" then
                        add(collecte[name_l], name, -1,nil,nil,"neutral")
                    end
                end
            end
        end
    end
    return collecte
end


-- à appeler dans data-final-fixes.lua
-- exclude : {["nom-planete"] = true} planètes ignorées (celle qu'on configure)
function collector.collect_autoplace_by_distance(exclude,custom_list)
    exclude = exclude or {}
    local collecte = {
        tile = { land = {}, fluid = {} },
        entity = {},
        decorative = {},
        cliff={},
        data={min=0,max=0}
    }

    

    -- ordre stable (min, max et n ne dépendent pas de l'ordre, mais c'est plus propre)
    local pnames = {}
    for name in pairs(data.raw.planet) do pnames[#pnames + 1] = name end
    table.sort(pnames)

    for _, pname in ipairs(pnames) do
        local p = data.raw.planet[pname]
        local s = p.map_gen_settings and p.map_gen_settings.autoplace_settings

        if s and not exclude[pname] and type(p.distance) == "number" then
            local d = p.distance

            -- tuiles : eau (couche water_tile) ou terre
            for name in pairs(s.tile and s.tile.settings or {}) do
                local tile = data.raw.tile[name]
                if tile then
                    local layers = tile.collision_mask and tile.collision_mask.layers
                    local group = tile.fluid and collecte.tile.fluid or collecte.tile.land --(layers and layers.water_tile) and collecte.tile.fluid or collecte.tile.land
                    add(group, name, d,tile.fluid)
                    collecte.data.max=collecte.data.max<d and d or collecte.data.max
                    collecte.data.min=collecte.data.min>d and d or collecte.data.min
                end
            end

            for name in pairs(s.entity and s.entity.settings or {}) do
                add(collecte.entity, name, d)
                collecte.data.max=collecte.data.max<d and d or collecte.data.max
                collecte.data.min=collecte.data.min>d and d or collecte.data.min
            end

            for name in pairs(s.decorative and s.decorative.settings or {}) do
                add(collecte.decorative, name, d)
                collecte.data.max=collecte.data.max<d and d or collecte.data.max
                collecte.data.min=collecte.data.min>d and d or collecte.data.min
            end
        end

        --collect gliff
        s=p.map_gen_settings and p.map_gen_settings.cliff_settings
        if s and not exclude[pname] and type(p.distance) == "number" then
            local d = p.distance
            add(collecte.cliff, s.name, d,nil,s.control)
            collecte.data.max=collecte.data.max<d and d or collecte.data.max
            collecte.data.min=collecte.data.min>d and d or collecte.data.min
        end


    end
    collector.collect_custom(collecte,custom_list)
    return collecte
end


function collector.add(collecte,group,name,dmin,dmax,n,force,control)
    if not collecte[group] then log(group .." doesn't existe") return end
    if collecte[group][name] then log(name.." is alreagy register") return end
    local object={dmin=dmin,dmax=dmax,n=n,force=force,control=control}
    collecte[group][name]=object
    return collecte
end

local radioactive_filter={"radioactive", "radioactif","uranium"}

function collector.collect_radioactive_items(radioactive_items)
    for name,_ in pairs(data.raw.item) do
        if contains_filter(name, radioactive_filter) then
            table.insert(radioactive_items,name)
        end
    end
    for name,_ in pairs(data.raw["item-with-entity-data"])do
        if contains_filter(name, radioactive_filter) then
            table.insert(radioactive_items,name)
        end
    end
    return radioactive_items
end

function collector.collect_radioactive_resources(radioactive_res)
    for name,_ in pairs(data.raw["resource"])do
        if contains_filter(name, radioactive_filter) then
            table.insert(radioactive_res,name)
        end
    end
    return radioactive_res
end

return collector
