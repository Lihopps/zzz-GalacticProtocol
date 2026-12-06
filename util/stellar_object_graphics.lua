local math_util = require("util.math")
local visible=require("util.visible")

local ring_scale=0.6--0.8

-- Accumulateur de moyenne de couleurs
local function new_acc() return { r = 0, g = 0, b = 0, n = 0 } end
local function acc_add(acc, c)
    acc.r, acc.g, acc.b, acc.n = acc.r + c.r, acc.g + c.g, acc.b + c.b, acc.n + 1
end
local function acc_avg(acc)
    return { r = acc.r / acc.n, g = acc.g / acc.n, b = acc.b / acc.n, a = 1 }
end

---defines color from temp
---@param v number :temperature of the star
---@return Color : rgb color tint
local function star_color(v, vmin, vmax)
    vmin = vmin or 400
    vmax = vmax or 1200
    local t = (v - vmin) / (vmax - vmin)
    t = math.max(0, math.min(1, t))

    if t < 0.5 then
        -- rouge (1,0,0) -> jaune (1,1,0)
        local k = t * 2
        return { r = 1, g = k, b = 0 }
    else
        local k = (t - 0.5) * 2
        -- jaune -> vert -> bleu
        if k < 0.5 then
            return { r = 1 - k * 2, g = 1, b = 0 }
        else
            return { r = 0, g = 1 - (k - 0.5) * 2, b = (k - 0.5) * 2 }
        end
    end
end


--- @param entities table  liste d'entités (prototypes)
--- @param max_territories integer  1 à 4 (défaut 4)
--- @param levels integer  finesse de quantification par canal (défaut 4)
--- @return table { fluid_color = tint, territory_1 = tint, ... }
function build_tint_map(entities, max_territories, levels)
    max_territories = math.max(1, math.min(max_territories or 4, 4))
    levels = levels or 4

    local fluid_acc = new_acc()
    local buckets = {} -- key -> { acc = acc, count = n }

    for name, _ in pairs(entities) do
        if data.raw.tile[name] then
            local e = data.raw.tile[name]
            local color = math_util.normalize_color(e.map_color)
            if color then
                if e.fluid then
                    -- tile avec fluide -> fluid_color
                    acc_add(fluid_acc, color)
                else
                    -- sol -> quantification dans l'espace RGB
                    local function q(v) return math.min(levels - 1, math.floor(v * levels)) end
                    local key = q(color.r) .. "_" .. q(color.g) .. "_" .. q(color.b)
                    local bucket = buckets[key]
                    if not bucket then
                        bucket = { key = key, acc = new_acc() }
                        buckets[key] = bucket
                    end
                    acc_add(bucket.acc, color)
                end
            end
        end
    end

    local result = {}

    if fluid_acc.n > 0 then
        result.fluid_color = acc_avg(fluid_acc)
    end

    -- tri des couleurs de sol par prédominance (clé en départage => déterministe)
    local sorted = {}
    for _, b in pairs(buckets) do sorted[#sorted + 1] = b end
    table.sort(sorted, function(a, b)
        if a.acc.n ~= b.acc.n then return a.acc.n > b.acc.n end
        return a.key < b.key
    end)

    for i = 1, math.min(max_territories, #sorted) do
        result["territory_" .. i] = acc_avg(sorted[i].acc)
    end

    return result
end

local stg = {}

function stg.star_graphics(gen,object,solar)
    local index = gen:random(1, gp_star_graphics)
    local path = "__zzz-GalacticProtocol__/graphics/starmap/star/star_" .. string.format("%04d", index)
    local tint = star_color(solar)
    local tint_c,tint_s=math_util.getTints(tint)

    local icons={
        {
            icon =path.."/corona.png",
            tint = tint_c,
            icon_size = 512,
        },
        {
            icon =path.."/surface.png",
            tint = tint,
            icon_size = 512,
        },
        {
            icon =path.."/spots.png",
            tint = tint_s,
            icon_size = 512,
        },
    }
    

    object.starmap_icons = table.deepcopy(icons)

    if mods["visible-planets"] then
        visible.create_planet_sprite_prototype(object)
        vp_disable_planet_rotation(object.name)
    end

   

    for _, layer in pairs(icons) do
        layer.scale = 64 / 512
    end
    object.icons = icons

    if gen:random()<0.5 then
        table.insert(data.raw["utility-sprites"]["default"]["starmap_star"].layers,{
            type = "sprite",
            filename = "__zzz-GalacticProtocol__/graphics/starmap/star/nebula_deep_hubble_"..tostring(547+index)..".png",
            priority = "extra-high-no-scale",
            size = 2048,
            scale=math_util.map(gen:random(),0,1,0.4,1.3),
            --tint={r=0.5,g=0.5,b=0.5,a=0.5},
            shift = math_util.polar_to_cartesian(object.distance*32,object.orientation),
        })
    end
    return object
end

function stg.gazeous_graphics(gen, object)
    local index = gen:random(1, gp_gazeous_graphics)
    local path = "__zzz-GalacticProtocol__/graphics/starmap/gazeous/gas_" .. string.format("%04d", index)

    local tint={r=gen:random(),g=gen:random(),b=gen:random()}
    local tint_1,tint_2=math_util.getTints(tint,0.5)


    local icons = {
        {
            icon = path .. "/bands_1.png",
            icon_size = 512,
            tint = tint,
                
        },
        {
            icon = path .. "/storms.png",
            icon_size = 512,
            tint = tint_2,
                
        },
        {
            icon = path .. "/atmosphere.png",
            icon_size = 512,
            tint = { 211 / 255, 211 / 255, 211 / 255 },
                
        },
        {
            icon = path .. "/rings.png",
            icon_size = 906,
            rings=true,
            scale=ring_scale,
            tint = { 211 / 255, 211 / 255, 211 / 255 },
            floating=true,
                
        }
    }
    object.starmap_icons = table.deepcopy(icons)

    if mods["visible-planets"] then
        visible.create_planet_sprite_prototype(object)
        vp_disable_planet_rotation(object.name)
    end

    for _, layer in pairs(icons) do
        layer.scale = 64 / 512
    end

    
    object.icons = icons

    return object
end


function stg.solid_graphics(gen, object)
    local index = gen:random(1, gp_solid_graphics)
    local path = "__zzz-GalacticProtocol__/graphics/starmap/solid/planet_" .. string.format("%04d", index)

    local max_territories = 4
    local territoire = build_tint_map(object.map_gen_settings.autoplace_settings.tile.settings, max_territories)


    local icons = {}
    for i = 1, max_territories do
        if territoire["territory_" .. i] then
            table.insert(icons, {
                icon = path .. "/territory_" .. tostring(i) .. ".png",
                icon_size = 512,
                tint = territoire["territory_" .. i],
            })
        end
    end
    if territoire.fluid_color then
        table.insert(icons, {
            icon = path .. "/ocean.png",
            icon_size = 512,
            tint = territoire.fluid_color,
                
        })
    end

    table.insert(icons, {
        icon = path .. "/atmosphere.png",
        icon_size = 512,
        tint = { 211 / 255, 211 / 255, 211 / 255 },
    })


    if gen:random() < 0.08 then
        table.insert(icons, {
            icon = path .. "/rings.png",
            rings=true,
            icon_size = 854,
            scale=ring_scale,
            floating=true,
            --scale=854/512,
            tint = { 211 / 255, 211 / 255, 211 / 255 },
        })
    end

    

    object.starmap_icons = table.deepcopy(icons)

    if mods["visible-planets"] then
        visible.create_planet_sprite_prototype(object)
    end


    for _, layer in pairs(icons) do
        layer.scale = 64 / 512
    end
    object.icons = icons

    return object
end

return stg
