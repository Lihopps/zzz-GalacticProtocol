local math_util=require("util.math")

gp_slider_value={1/6,1/4,1/3,1/2,3/4,1,1+1/3,1+1/2,2,3,4,6}


local noise={}
function noise.build_noise_expressions(seed, prefix)
  prefix = prefix or "gp_"
  math.randomseed(seed)
  local R = math.random
  local function rnd(a, b) return a + (b - a) * R() end
  local function f(n) return string.format("%.6g", n) end

  local seed1 = 0
  -- bruit multi-octave ; seed1 unique => chaque appel est un bruit indépendant
  -- xs, ys : facteurs sur x et y (anisotropie, pour des bandes)
  local function N(scale, amp, oct, pers, xs, ys)
    seed1 = seed1 + 1
    return string.format(
      "multioctave_noise{x=x*%s, y=y*%s, persistence=%s, seed0=map_seed, seed1=%d, " ..
      "input_scale=%s, output_scale=%s, octaves=%d}",
      f(xs or 1), f(ys or 1), f(pers or 0.6), seed1, f(scale), f(amp), oct or 4)
  end
  local function sgn() return (R() < 0.5) and -1 or 1 end

  -- 10 formes pour la température (°C approximatives)
  local temperature = {
    function() return f(rnd(10, 35)) .. " + " .. N(1/128, rnd(8, 14), 4) end,                    -- 1 lisse
    function() return f(rnd(20, 40)) .. " - 2*abs(" .. N(1/96, rnd(5, 9), 4) .. ")" end,         -- 2 crêtes
    function() return f(rnd(15, 30)) .. " + y*" .. f(sgn() * rnd(0.05, 0.2)) .. " + " ..
                      N(1/64, 4, 3) end,                                                         -- 3 nord-sud
    function() return f(rnd(15, 30)) .. " + x*" .. f(sgn() * rnd(0.05, 0.2)) .. " + " ..
                      N(1/64, 4, 3) end,                                                         -- 4 est-ouest
    function() return f(rnd(30, 45)) .. " - (abs(x)+abs(y))*" .. f(rnd(0.05, 0.15)) .. " + " ..
                      N(1/96, 5, 3) end,                                                         -- 5 radial
    function() return "clamp(" .. f(rnd(10, 30)) .. " + 2*" .. N(1/128, 10, 4) .. ", " ..
                      f(rnd(0, 8)) .. ", " .. f(rnd(30, 45)) .. ")" end,                         -- 6 plateau
    function() return f(rnd(10, 35)) .. " + " .. N(1/256, 10, 3) .. " + " ..
                      N(1/24, 4, 3) end,                                                         -- 7 deux échelles
    function() return f(rnd(10, 35)) .. " + " .. N(1/16, 6, 3, 0.5) end,                         -- 8 grain fin
    function() return f(rnd(10, 35)) .. " + " .. N(1/64, rnd(8, 12), 4, 0.6, 1, 0.15) end,       -- 9 bandes
    function() return f(rnd(10, 35)) .. " + " .. f(rnd(6, 12)) .. "*clamp(3*" ..
                      N(1/80, 1, 3) .. ", -1, 1)" end,                                           -- 10 paliers
  }

  -- 10 formes pour l'élévation (< 0 : sous le niveau de la mer)
  local elevation = {
    function() return f(rnd(-3, 8)) .. " + " .. N(1/256, rnd(25, 35), 5) end,                    -- 1 continents
    function() return f(rnd(-14, -6)) .. " + " .. N(1/48, rnd(20, 28), 4, 0.55) end,             -- 2 archipel
    function() return f(rnd(15, 25)) .. " - 4*abs(" .. N(1/96, rnd(8, 12), 4) .. ")" end,        -- 3 crêtes
    function() return f(rnd(30, 45)) .. " - (abs(x)+abs(y))*" .. f(rnd(0.15, 0.3)) .. " + " ..
                      N(1/64, 8, 4) end,                                                         -- 4 île centrale
    function() return f(rnd(-35, -20)) .. " + (abs(x)+abs(y))*" .. f(rnd(0.15, 0.3)) .. " + " ..
                      N(1/64, 8, 4) end,                                                         -- 5 bassin
    function() return "clamp(" .. f(rnd(-3, 6)) .. " + 2*" .. N(1/128, 10, 4) .. ", -8, 12)" end, -- 6 plateau
    function() return f(rnd(-2, 8)) .. " + " .. N(1/64, rnd(15, 22), 4, 0.6, 1, 0.12) end,       -- 7 failles
    function() return f(rnd(-2, 8)) .. " + " .. N(1/24, rnd(12, 18), 4) end,                     -- 8 relief rude
    function() return f(rnd(-3, 5)) .. " + x*" .. f(sgn() * rnd(0.1, 0.25)) .. " + " ..
                      N(1/64, 8, 4) end,                                                         -- 9 rivage
    function() return f(rnd(-3, 5)) .. " + clamp(4*" .. N(1/80, 3, 3) .. ", -10, 10)" end,       -- 10 mesas
  }

  local protos, names = {}, {temperature = {}, elevation = {}}
  for i = 1, 10 do
    local tn = string.format("%s-temperature-%02d", prefix, i)
    local en = string.format("%s-elevation-%02d", prefix, i)
    protos[#protos + 1] = {type = "noise-expression", name = tn, expression = temperature[i]()}
    protos[#protos + 1] = {type = "noise-expression", name = en, expression = elevation[i]()}
    names.temperature[i], names.elevation[i] = tn, en
  end

  data:extend(protos)
  return names
end

function noise.generate_noise_resource(seed)
  for name,resource in pairs(data.raw["resource"]) do
    for f_index,f_value in ipairs(gp_slider_value) do
      for r_index,r_value in ipairs(gp_slider_value) do
        local noise_exp=
          {
            type = "noise-expression",
            name = "gp_ore_spots_"..name.."_"..f_index.."_"..r_index,
            expression =
                "spot_noise{ \z
                x = wx,\z
                y = wy ,\z
                seed0 = ore_name+galaxy_seed+map_seed,\z
                seed1 = ore_name*ore_name,  \z
                region_size = 512,\z
                candidate_spot_count = 21,\z
                suggested_minimum_candidate_point_spacing = 128,\z
                skip_span = 1,\z
                skip_offset = 0,\z
                hard_region_target_quantity = 0, \z
                basement_value = -1000,\z
                maximum_spot_basement_radius = 128,\z
                density_expression = density_expression,\z
                spot_quantity_expression =spot_quantity_expression ,\z
                spot_radius_expression = spot_radius_expression,\z
                spot_favorability_expression = 1}*(1+edge*0.15)",
            local_expressions =
            {
                ore_name=math_util.hash(name),
                galaxy_seed=seed,
                spot_radius_expression = "10 * sqrt("..r_value..")*gp_radius_variation(ore_name)",
                spot_quantity_expression = "400000 *"..r_value.." *gp_quantity_variation(ore_name)",
                density_expression = "0.00001 + 0.000003 *spot_quantity_expression* "..f_value.."",
                edge = "multioctave_noise{\z
                    x = x, y = y, seed0 = map_seed, seed1 = ore_name+1,\z
                    octaves = 4, persistence = 0.6,\z
                    input_scale = 1/8, output_scale = 1 }",
                warp_amp = 18, -- amplitude en tuiles
                wx = "x + warp_amp * multioctave_noise{\z
                    x = x, y = y, seed0 = map_seed, seed1 = ore_name+2,\z
                    octaves = 3, persistence = 0.6,\z
                    input_scale = 1 / 30, output_scale = 1 }",
                wy = "y + warp_amp * multioctave_noise{\z
                    x = x, y = y, seed0 = map_seed, seed1 = ore_name+3,\z
                    octaves = 3, persistence = 0.6,\z
                    input_scale = 1 / 30, output_scale = 1 }",
            },
          }
        --data:extend({noise_exp})
      end
    end
  end
end



--- Creates and returns an AutoplaceSpecification that will generate spot-based ore patches.
-- Required parameters:
-- - name - name for the type, used as the default autoplace control name and patch set name
--   (each of which can be overridden separately)
-- - base_density - amount of stuff, on average, to be placed per tile
-- Optional parameters:
-- - patch_set_name - name of the patch set; patches sets of the same name and seed1 will overlap; default: name
-- - autoplace_control_name - name of the corresponding autoplace control; default: name
-- - random_probability - probability of placement at any given tile within a patch; default: 1
-- - base_spots_per_km2 - number of patches per square kilometer near the starting area
-- - has_starting_area_placement - true|false|nil - yes, no, and there is no special starting area, respectively
-- - seed1 - random seed to use when generating patch positions; default: 100
function noise.gp_resource_autoplace_settings(params)
  params=params or {}
  params.random_probability=0.9

  for name,resource in pairs(data.raw["resource"]) do
    for f_index,f_value in ipairs(gp_slider_value) do
      for r_index,r_value in ipairs(gp_slider_value) do
      local all_patches_name = "gp_ore_spots_"..name.."_"..f_index.."_"..r_index
      
  data:extend
  {
    {
      type = "noise-expression",
      name = all_patches_name,
      expression = "resource_autoplace_all_patches{base_density = 10,\z
                                                   base_spots_per_km2 = " .. (2.5) .. ",\z
                                                   candidate_spot_count = " .. ( 21) .. ",\z
                                                   frequency_multiplier = "..f_value..",\z
                                                   has_starting_area_placement = -1,\z
                                                   random_spot_size_minimum = " .. ( 0.25) .. ",\z
                                                   random_spot_size_maximum = " .. ( 2) .. ",\z
                                                   regular_blob_amplitude_multiplier = " .. (1 / 8) .. ",\z
                                                   regular_patch_set_count = 1,\z
                                                   regular_patch_set_index = 1,\z
                                                   regular_rq_factor = " .. (1 / 10) .. ",\z
                                                   seed1 = " .. ( math_util.hash(name)) .. ",\z
                                                   size_multiplier = "..r_value..",\z
                                                   starting_blob_amplitude_multiplier = " .. (1 / 8) .. ",\z
                                                   starting_patch_set_count = 1,\z
                                                   starting_patch_set_index = 0,\z
                                                   starting_rq_factor = " .. (1 / 7) .. "}"
    }
  }

  local probability_expression = "clamp(var('" .. all_patches_name .. "'), 0, 1)"
  local richness_expression = "var('" .. all_patches_name .. "')"
  if (0.9 or 1) < 1 then
    probability_expression = probability_expression .. "* random_penalty{x = x, y = y, source = 1, amplitude = 1 /" .. params.random_probability .. "}"
    richness_expression = richness_expression .. "/" .. params.random_probability
  end
  if (params.additional_richness or 0) > 0 then
    richness_expression = richness_expression .. "+" .. params.additional_richness
  end
  if (params.minimum_richness or 0) > 0 then
    richness_expression = "max(" .. richness_expression .. "," .. params.minimum_richness .. ")"
  end

  local local_expressions = data.raw["noise-function"]["resource_autoplace_all_patches"].local_expressions
  local richness_multiplier_exp = ( 1) .. "*" ..r_value

    local probability_name = all_patches_name .. "-probability"
    local richness_name = all_patches_name .. "-richness"
    data:extend
    {
      {type = "noise-expression", name = probability_name, expression = probability_expression},
      {type = "noise-expression", name = richness_name, expression = richness_expression}
    }
  
end
end
end
end


return noise