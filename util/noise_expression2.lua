local slider_value = { 1 / 6, 1 / 4, 1 / 3, 1 / 2, 3 / 4, 1, 1 + 1 / 3, 1 + 1 / 2, 2, 3, 4, 6 }
-- seed1 déterministe à partir du nom (évite de les choisir à la main)
local function seed_from_name(name)
    local h = 0
    for i = 1, #name do
        h = (h * 31 + name:byte(i)) % 1000000
    end
    return h
end

--- Génère probability_expression et richness_expression pour une ressource.
-- @param resource_name string  nom de la ressource (= nom de l'autoplace-control)
-- @param frequency     number  nombre de patches par km² (base_spots_per_km2)
-- @param richness      number  quantité moyenne par tuile (base_density)
-- @return table {probability_expression, richness_expression}
local function make_resource_autoplace(resource_name, f_index, r_index)
    local patches_name = "gp_" .. resource_name .. "_patches_" .. f_index .. "_" .. r_index
    local frequency = slider_value[f_index]
    local richness = slider_value[r_index]
    data:extend {
        {
            type = "noise-expression",
            name = patches_name,
            expression = string.format([[gp_simple_resource_patches{
            base_density = %s*7,
            base_spots_per_km2 = %s,
            frequency_multiplier = (7*%s) ^ 0.8,
            size_multiplier = (7*%s * %s) ^ 0.8,
            seed1 = %d,
            random_spot_size_minimum = 0.25,
            random_spot_size_maximum = 4,
            rq_factor = 0.1,
            blob_amplitude_multiplier = 0.125,
            candidate_spot_count = 64
        }]], richness, frequency, frequency, richness, frequency, seed_from_name(resource_name))
        },
        {
            type = "noise-expression",
            name = patches_name .. "_prob",
            expression = "clamp(var('" .. patches_name .. "'), 0, 1)"
        },
        {
            type = "noise-expression",
            name = patches_name .. "_rich",
            expression = "0.25*var('" .. patches_name .. "') * " .. richness .. " ^ 0.8"
        }
    }
end



local function make_fluid_autoplace(resource_name, f_index, r_index)
    local patches_name = "gp_" .. resource_name .. "_patches_" .. f_index .. "_" .. r_index
    local frequency = slider_value[f_index]
    local richness = slider_value[r_index]

    local random_probability = 1 / 48 -- 1 tuile sur 48 devient un puits
    local additional_richness = 220000 -- richesse de base de chaque puits

    data:extend {
        {
            type = "noise-expression",
            name = patches_name,
            expression = string.format([[gp_simple_fluid_patches{
        base_density = %s*7,
        base_spots_per_km2 = %s,
        frequency_multiplier = (7*%s) ^ 0.8,
        size_multiplier = (7*%s * %s) ^ 0.8,
        seed1 = %d,
        rq_factor = 0.1,
        blob_amplitude_multiplier = 0.125,
        candidate_spot_count = 64
      }]], richness, frequency, frequency, frequency, richness, seed_from_name(resource_name))
        },
        {
            type = "noise-expression",
            name = patches_name .. "_prob",
            expression = "clamp(var('" .. patches_name .. "'), 0, 1) * "
                .. "random_penalty{x = x, y = y, source = 1, amplitude = "
                .. (1 / random_probability) .. "}"
        },
        {
            type = "noise-expression",
            name = patches_name .. "_rich",
            expression = "(var('" .. patches_name .. "') / " .. random_probability
                .. " + " .. additional_richness .. ") * " .. richness .. " ^ 0.8"
        }
    }
end

--- Renvoie une probability_expression pour des bases ennemies.
-- @param frequency number  nombre de bases par km² (ex. 2)
-- @param size      number  rayon moyen d'une base en tuiles (ex. 40)
-- @param seed1     number  (optionnel) graine propre à cette expression
-- @return string  valeur entre 0 (hors base) et 1 (centre de la base)
function make_enemy_base_probability(frequency, size, seed1)
    local multi=3
   local int=
        {
            type = "noise-expression",
            name = "gp_enemy_base_intensity_"..tostring(frequency).."_"..tostring(size),
            -- biter placement stops increasing in "intensity" after 75 chunks (2400 tiles)
            expression = "clamp(distance, 0, 2400) / 325"
        }
        local rad=
        {
            type = "noise-expression",
            name = "gp_enemy_base_radius_"..tostring(frequency).."_"..tostring(size),
            expression = "sqrt("..tostring(slider_value[size]*multi)..") * (15 + 4 * gp_enemy_base_intensity_"..tostring(frequency).."_"..tostring(size)..")"
        }
        local freq=
        {
            type = "noise-expression",
            name = "gp_enemy_base_frequency_"..tostring(frequency).."_"..tostring(size),
            -- bases_per_km2 = 10 + 3 * "gp_enemy_base_intensity_"..tostring(frequency).."_"..tostring(size)
            expression = "(0.00001 + 0.000003 * gp_enemy_base_intensity_"..tostring(frequency).."_"..tostring(size).." )*"..tostring(slider_value[frequency]*multi)
        }
        local prob=
        {
            type = "noise-expression",
            name = "gp_enemy_base_probability_"..tostring(frequency).."_"..tostring(size),
            expression = "spot_noise{x = x,\z
                             y = y,\z
                             density_expression = spot_quantity_expression * max(0, gp_enemy_base_frequency_"..tostring(frequency).."_"..tostring(size).."),\z
                             spot_quantity_expression = spot_quantity_expression,\z
                             spot_radius_expression = spot_radius_expression,\z
                             spot_favorability_expression = 1,\z
                             seed0 = map_seed,\z
                             seed1 = 123,\z
                             region_size = 512,\z
                             candidate_point_count = 100,\z
                             hard_region_target_quantity = 0,\z
                             basement_value = -1000,\z
                             maximum_spot_basement_radius = 128} + \z
                  (blob(1/8, 1) + blob(1/24, 1) + blob(1/64, 2) - 0.5) * spot_radius_expression / 150 * \z
                  (0.1 + 0.9 * clamp(distance / 3000, 0, 1)) - 0.3 + min(0, 20 / starting_area_radius * distance - 20)",
            local_expressions =
            {
                spot_radius_expression = "max(0, gp_enemy_base_radius_"..tostring(frequency).."_"..tostring(size)..")",
                spot_quantity_expression = "pi/90 * spot_radius_expression ^ 3"
            },
            local_functions =
            {
                blob =
                {
                    parameters = { "input_scale", "output_scale" },
                    expression = "basis_noise{x = x, y = y, seed0 = map_seed, seed1 = 123, input_scale = input_scale, output_scale = output_scale}"
                }
            }
        }
        
    data:extend({int,rad,freq,prob})
end


--- Renvoie une probability_expression pour de petits patches d'arbres rares.
-- @param frequency number  nombre de patches par km² (ex. 3 = très rare)
-- @param size      number  rayon du patch en tuiles (2 ≈ 3-4 arbres)
-- @param seed1     number  (optionnel) graine propre à cette expression
-- @return string  1 dans le patch, 0 ailleurs
local function make_crystal_tree_patch_probability(frequency, size, seed1)
  seed1 = seed1 or 5150

  local radius   = string.format("(%s * 1)", size)
  local spots    = string.format("(%s * 1)", frequency)
  local quantity = "(pi * " .. radius .. " * " .. radius .. " / 3)"

  local core = string.format([[spot_noise{
    x = x, y = y,
    density_expression = %s * %s / 1000000,
    spot_quantity_expression = %s,
    spot_radius_expression = %s,
    spot_favorability_expression = 1,
    seed0 = map_seed,
    seed1 = %d,
    region_size = 1024,
    candidate_spot_count = 16,
    suggested_minimum_candidate_point_spacing = 128,
    skip_span = 1,
    skip_offset = 0,
    hard_region_target_quantity = 0,
    basement_value = -1,
    maximum_spot_basement_radius = 16
  }]], spots, quantity, quantity, radius, seed1)

  -- 1 dans le disque du spot, 0 ailleurs
  data:extend({
    {
    type = "noise-expression",
    name = "gp_crystal_tree_prob_2",
    expression ="(" .. core .. " > 0)"-- make_crystal_tree_patch_probability(3, 2)
  }
  })
  return "(" .. core .. " > 0)"
end


local noise = {}

function noise.gp_resource_autoplace_settings()
    for name, resource in pairs(data.raw["resource"]) do
        for f_index, f_value in ipairs(slider_value) do
            for r_index, r_value in ipairs(slider_value) do
                if resource.minable.results then
                    if resource.minable.results[1].type == "fluid" then
                        make_fluid_autoplace(name, f_index, r_index)
                    else
                        make_resource_autoplace(name, f_index, r_index)
                    end
                else
                    make_resource_autoplace(name, f_index, r_index)
                end
            end
        end
    end
    make_crystal_tree_patch_probability(3,2,seed_from_name("gp-crystal-tree"))
end

function noise.gp_enemy_base()
    for f_index, f_value in ipairs(slider_value) do
        for r_index, r_value in ipairs(slider_value) do
            make_enemy_base_probability(f_index, r_index)
        end
    end
end

function noise.gp_custom_autoplace_settings()

end

return noise
