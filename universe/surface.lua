local math_util = require("util.math")
local collector = require("util.collector")

local MAX_RESOURCE_PER_PLANET = 4
local CLIFF_APPARITION = 0.7
local ENEMY_BASE = 0.8

local function FrequencySizeRichness(planet_gen)
    local t = {
        frequency = planet_gen:random() * 6,
        richness = planet_gen:random() * 6,
        size = planet_gen:random() * 6
    }
    return t
end

local function make_lightning_properties(planet, planet_gen)
    local light = table.deepcopy(data.raw.planet["fulgora"].lightning_properties)
    light.multiplier_surface_property = "magnetic-field"
    light.lightnings_per_chunk_per_tick = 1 /
    (60 * planet_gen:random(5, 20))                                         --cca once per chunk every 10 seconds (600 ticks)
    light.search_radius = planet_gen:random(5, 20)
    light.lightning_multiplier_at_day = planet_gen:random()
    light.lightning_multiplier_at_night = planet_gen:random()
    return light
end

local function populate_autoplace_settings(planet_gen, all)
    local autoplace_settings = {
        tile = { treat_missing_as_default = false, settings = {} },
        entity = { treat_missing_as_default = false, settings = {} },
        decorative = { treat_missing_as_default = false, settings = {} }
    }

    local fnames = {}
    for name in pairs(all.tile.fluid) do fnames[#fnames + 1] = name end
    table.sort(fnames)
    local fluid = fnames[planet_gen:random(1, #fnames)]

    local resource_name = {}

    for t_name, _ in pairs(autoplace_settings) do
        local t_data = all[t_name]
        if t_name == "tile" then
            local tiles_name = {}
            local tiles_name_fluid = {}
            for typ, typ_data in pairs(t_data) do
                if typ == "fluid" then
                    typ_data = typ_data[fluid]
                    for name, data in pairs(typ_data) do
                        tiles_name_fluid[#tiles_name_fluid + 1] = name
                    end
                else
                    for name, data in pairs(typ_data) do
                        tiles_name[#tiles_name + 1] = name
                    end
                end
            end
            table.sort(tiles_name)
            for _, name in pairs(math_util.random_sample(planet_gen, tiles_name, planet_gen:random(3, #tiles_name))) do
                autoplace_settings[t_name].settings[name] = FrequencySizeRichness(planet_gen)
            end
            table.sort(tiles_name_fluid)
            for _, name in pairs(math_util.random_sample(planet_gen, tiles_name_fluid, planet_gen:random(1, #tiles_name_fluid))) do
                autoplace_settings[t_name].settings[name] = FrequencySizeRichness(planet_gen)
            end
        else
            --decorative and entity
            for name, datat in pairs(t_data) do
                if planet_gen:random() < 0.66 then
                    if data.raw.resource[name] then
                        table.insert(resource_name, { name = name, t_name = t_name })
                    else
                        if name == "fish" and fluid == "water" then
                            autoplace_settings[t_name].settings[name] = FrequencySizeRichness(planet_gen)
                        elseif name ~= "fish" then
                            autoplace_settings[t_name].settings[name] = FrequencySizeRichness(planet_gen)
                        end
                    end
                end
            end
        end
    end

    for _, t_data in ipairs(math_util.random_sample(planet_gen, resource_name, MAX_RESOURCE_PER_PLANET)) do
        autoplace_settings[t_data.t_name].settings[t_data.name] = FrequencySizeRichness(planet_gen)
        if t_data.name=="gp-titan-ore" then
            gp_validation.titanium=true
        end
    end


    -- ajout des trees
    if planet_gen:random() < 0.5 and (all["tree"] or all["plant"]) then
        local tnames = {}
        for name, control in pairs(all["tree"]) do table.insert(tnames, name) end
        for name, control in pairs(all["plant"]) do table.insert(tnames, name) end
        table.sort(tnames)
        tnames = math_util.random_sample(planet_gen, tnames, planet_gen:random(1, #tnames))
        for _, t_name in ipairs(tnames) do
            autoplace_settings["entity"].settings[t_name] = FrequencySizeRichness(planet_gen)
        end
    end
    if planet_gen:random() < 0.05 then --forcé car pas sur une planet de base
        autoplace_settings["entity"].settings["gp-crystal-tree"] = {}
        autoplace_settings["tile"].settings["gp-crystal-tree-tile"] = FrequencySizeRichness(planet_gen)
        gp_validation.crystal=true
    end

    return autoplace_settings
end

local function populate_autoplace_controls(planet_gen, map_gen)
    local autoplace_controls = {}
    --["trees"] = FrequencySizeRichness(planet_gen),
    --["gleba_plants"] = FrequencySizeRichness(planet_gen),

    return autoplace_controls
end

local function get_name(name)
    if data.raw.item[name] then
        return "[item=" .. name .. "]"
    elseif data.raw.fluid[name] then
        return "[fluid=" .. name .. "]"
    else
        return "[entity=" .. name .. "]"
    end
end

local function populate_property_expression_names(planet_gen, planet, map_gen)
    local property_expression_names = {}
    property_expression_names["elevation"] = gp_noise_elevation_temp.elevation[planet_gen:random(1, 10)]
    property_expression_names["temperature"] = gp_noise_elevation_temp.temperature[planet_gen:random(1, 10)]
    if planet.name=="LOFT" then
        log(("ici"))
    end

    for name, entity in pairs(map_gen.autoplace_settings.entity.settings) do
        if data.raw.resource[name] then
            --if data.raw["resource"][name].autoplace.probability_expression=="" or data.raw["resource"][name].autoplace.probability_expression==0 then
            local f_index, r_index = math.ceil(math_util.random_gauss(planet_gen, 1, 12, 4)),
                math.ceil(math_util.random_gauss(planet_gen, 1, 12, 4))
            property_expression_names["entity:" .. name .. ":probability"] = "gp_" ..
                name .. "_patches_" .. f_index .. "_" .. r_index .. "_prob"
            property_expression_names["entity:" .. name .. ":richness"] = "gp_" ..
                name .. "_patches_" .. f_index .. "_" .. r_index .. "_rich"
            table.insert(planet.custom_tooltip_fields, {
                name = get_name(name),
                value = { "star.freq_rich", string.format("%d", gp_slider_value[f_index] * 100), string.format("%d", gp_slider_value[r_index] * 100) } -- "frequency :" .. tostring(f_index) .. "/richness :" .. tostring(r_index)
            })
        end
        if name == "gp-crystal-tree" then
            property_expression_names["entity:" .. name .. ":probability"] = "gp_crystal_tree_prob_2"
            property_expression_names["tile:" .. "gp-crystal-tree-tile" .. ":probability"] = "gp_crystal_tree_rich_2"
            --property_expression_names["entity:" .. name .. ":richness"] ="1"
        end
    end
    return property_expression_names
end

local function populate_cliff(planet_gen, map_gen, all)
    if not next(all.cliff) then return nil end
    local cnames = {}
    for name in pairs(all.cliff) do cnames[#cnames + 1] = name end
    table.sort(cnames)
    local cliff_name = cnames[planet_gen:random(1, #cnames)]
    local cliff =
    {
        name = cliff_name,
        --control = all.cliff[cliff_name].control or nil,
        cliff_elevation_0 = planet_gen:random(10, 80),
        cliff_elevation_interval = math_util.map(planet_gen:random(), 0, 1, 0, 120),
        richness = planet_gen:random() * 2,
        cliff_smoothing = planet_gen:random() -- Not critical but looks better
    }
    map_gen.property_expression_names.cliffiness = "cliffiness_basic"
    map_gen.property_expression_names.cliff_elevation = "cliff_elevation_from_elevation"
    return cliff
end

local function populate_enemy(planet_gen, planet, map_gen, all)
    if planet_gen:random() < 0.3 then -- territory_settings
        local units = { "small-demolisher", "medium-demolisher", "big-demolisher" }
        map_gen.territory_settings =
        {
            units = units,
            territory_index_expression = "demolisher_territory_expression",
            territory_variation_expression = "unit_" .. tostring(#units) .. "_variation_expression",
            minimum_territory_size = 5
        }
        if not data.raw["noise-expression"]["unit_" .. tostring(#units) .. "_variation_expression"] then
            data:extend({
                {
                    type = "noise-expression",
                    name = "unit_" .. tostring(#units) .. "_variation_expression",
                    expression =
                        "floor(clamp(basis_noise{x = x, y = y, seed0 = map_seed, seed1 = 18754, input_scale = 1, output_scale = " ..
                        tostring(#units) .. "}, 0, " .. tostring(#units) .. "))"
                }
            })
        end
    else
        local tnames = {}
        for name, control in pairs(gp_map_gen_collected["unit-spawner"]) do table.insert(tnames, name) end
        for name, control in pairs(gp_map_gen_collected["turret"]) do table.insert(tnames, name) end
        table.sort(tnames)
        tnames = math_util.random_sample(planet_gen, tnames, planet_gen:random(1, #tnames))
        local temp = {
            frequency = math.ceil(math_util.random_gauss(planet_gen, 1, 12, 5)),
            size = math.ceil(math_util
                .random_gauss(planet_gen, 1, 12, 5))
        }
        table.insert(planet.custom_tooltip_fields, {
            name = { "star.enemy" },
            value = { "star.freq_size", string.format("%d", gp_slider_value[temp.frequency] * 100), string.format("%d", gp_slider_value[temp.size] * 100) } --"frequency :" .. tostring(temp.frequency) .. "/size :" .. tostring(temp.size)
        })
        for _, t_name in ipairs(tnames) do
            map_gen.autoplace_settings["entity"].settings[t_name] = {}
            map_gen.property_expression_names["entity:" .. t_name .. ":probability"] = "gp_enemy_base_probability_f_" ..
                tostring(temp.frequency) .. "_" .. tostring(temp.size)
            data:extend(
                { {
                    type = "noise-expression",
                    name = "gp_enemy_base_probability_f_" .. tostring(temp.frequency) .. "_" .. tostring(temp.size),
                    expression = "random_penalty{x=x,y=y,seed=" ..
                        tostring(math_util.hash(t_name)) ..
                        ",source=gp_enemy_base_probability_" .. tostring(temp.frequency) .. "_" ..
                        tostring(temp.size) .. ",amplitude=0.1}"
                } })
        end
    end
    return map_gen
end

local function map_gen_settings(planet_gen, planet, distance)
    local all = collector.filter_collecte(gp_map_gen_collected, distance, 5, true)
    local map_gen = {}

    map_gen["autoplace_settings"] = populate_autoplace_settings(planet_gen, all)
    map_gen["autoplace_controls"] = populate_autoplace_controls(planet_gen, map_gen)
    map_gen["property_expression_names"] = populate_property_expression_names(planet_gen, planet, map_gen)
    map_gen["cliff_settings"] = planet_gen:random() < CLIFF_APPARITION and populate_cliff(planet_gen, map_gen, all) or
        nil

    map_gen = planet_gen:random() < ENEMY_BASE and populate_enemy(planet_gen, planet, map_gen, all) or map_gen
    --map_gen["territory_settings"]={}



    return map_gen
end


-- pour les planet magnitude entre 0.7 et 2
-- pour les lunes 0.7-0.35-1/5=0.15   2+1+1/5=3.2
-- nauvis a 1 => 3000 tiles
--[400;6000]
local function magnitude_to_size(magnitude)
    local size=math_util.map(magnitude,0.15,3.2,400,6000) --/!\ 1=>1960
    return math.floor(size)
end

local function surface_hazards(planet_gen, planet)
    local planet_hazard = {}

    if planet.surface_properties.pressure < 500 then
        table.insert(planet_hazard, "no_oxygen")
    end
    if planet.entities_require_heating then
        table.insert(planet_hazard, "cold")
    end

    if planet_gen:random()<0.1 then --fog==dust storm
        table.insert(planet_hazard, "fog")
    end

    if #planet_hazard==0 then return nil end
    if not planet.custom_tooltip_fields then planet.custom_tooltip_fields = {} end
    local hazard_string={""}
    for _,name in pairs(planet_hazard) do
        table.insert(hazard_string,{"hazard."..name})
    end
    table.insert(planet.custom_tooltip_fields, {
        name = { "star.hazard" },
        value = hazard_string
    })
    return planet_hazard
end

local function surface_property(planet,planet_gen,solar_surface)
    local properties ={
        gravity = planet.magnitude * 10, --1 = 10m/s
        pressure = math_util.map(planet_gen:random(), 0, 1, 100, 4500),
        ["magnetic-field"] = math_util.map(planet_gen:random(), 0, 1, 0, 100),
        ["robot-energy-usage"] = (planet_gen:random() < 0.2) and planet_gen:random(1, 4) or 1, --normalement ce calcul
        ["solar-power"] = solar_surface,
        ["day-night-cycle"] = math_util.map(planet_gen:random(), 0, 1, 60 * 60, 60 * 60 * 10)
    }
    for name,property in pairs(gp_surface_property) do
        if not properties[name] then
            local delta=(property.max-property.min)*10/100
            local value=math_util.map(planet_gen:random(), 0, 1, property.min-delta, property.max+delta)
            value=math_util.clamp(value,0,math.huge)
            properties[name]=value
        end
    end
    return properties
end

local surface = {}
function surface.create_surface(planet_gen, planet, solar_surface)
    planet.entities_require_heating  = (solar_surface < 40) and true or false
    planet.surface_properties        = surface_property(planet,planet_gen,solar_surface)

    planet.lightning_properties      = planet.surface_properties["magnetic-field"] > 90 and
        make_lightning_properties(planet, planet_gen) or nil

    local distance                   = planet.is_moon and planet.parent_distance or planet.distance
    planet.map_gen_settings          = map_gen_settings(planet_gen, planet, distance)

    planet.map_seed_offset           = nil
    planet.persistent_ambient_sounds = nil
    --planet.ticks_between_player_effects = nil
    --planet.player_effects               = planet_gen:random()<1 and surface_player_effect(planet_gen,planet) or nil

    planet.gp_flags_hazard           = surface_hazards(planet_gen, planet)

    local pollution                  = {}
    for pol_name, _ in pairs(data.raw["airborne-pollutant"]) do
        table.insert(pollution, pol_name)
    end

    planet.pollutant_type            = pollution[planet_gen:random(1, #pollution)]
    planet.surface_render_parameters = nil


    return planet
end

function surface.planet_size()
    -- add tile prop for planet size
    for name, tile in pairs(data.raw.tile) do
        if name == "out-of-map" then
            tile.autoplace = { probability_expression = "if(distance < planet_size, -1000, 10000)" }
        elseif name == "gp-empty-space" then
            tile.autoplace = { probability_expression = "if(distance < planet_size+5, -1000, 10000)" }
        else
            if tile.autoplace and tile.autoplace.probability_expression then
                tile.autoplace.probability_expression = "if(distance < planet_size, " ..
                    tile.autoplace.probability_expression .. ", -10000)"
            end
        end
    end

    for name, planet in pairs(data.raw.planet) do
        local map_settings = planet.map_gen_settings
        if not map_settings then
            log("skipping planet with no mapgen settings: " .. name)
            goto continue
        end

        map_settings.autoplace_settings.tile.settings["out-of-map"] = {}
        map_settings.autoplace_settings.tile.settings["gp-empty-space"] = {}
       
        local planet_scale = planet.force_scale or magnitude_to_size(planet.magnitude or 1)
        --map_settings.property_expression_names["planet_size"] = planet_scale
        if not map_settings.autoplace_controls then map_settings.autoplace_controls={} end
        map_settings.autoplace_controls["planet_size"] = { size = planet_scale }
        if not planet.custom_tooltip_fields then planet.custom_tooltip_fields = {} end
        if not planet.force_scale then
            table.insert(planet.custom_tooltip_fields, {
                name = { "star.planet_size" },
                value = tostring(planet_scale)
            })
        end

        if not map_settings.territory_settings then goto continue end
        local expr_name = map_settings.territory_settings.territory_index_expression
        if not expr_name then goto continue end

        local new_expr_name = expr_name .. "_with_radius"

        local new_expr = data.raw["noise-expression"][new_expr_name]
        if not new_expr then
            data:extend {
                {
                    type = "noise-expression",
                    name = new_expr_name,
                    expression = expr_name .. " - (distance >= planet_size-32)"
                }
            }
        end

        map_settings.territory_settings.territory_index_expression = new_expr_name


        ::continue::
    end
end

return surface
