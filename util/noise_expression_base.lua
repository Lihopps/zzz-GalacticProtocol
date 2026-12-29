data:extend({
  -- Variation de quantité : multiplicateur entre ~0.2 et ~1.8
  {
    type = "noise-function",
    parameters = { "ore_name" },
    name = "gp_quantity_variation",
    expression = [[
      1 + 0.8 * basis_noise{
        x = x, y = y,
        seed0 = map_seed, seed1 = ore_name,
        input_scale = 1 / 400,
        output_scale = 1
      }
    ]]
  },

  -- Variation de rayon : multiplicateur entre ~0.4 et ~1.6
  {
    type = "noise-function",
    parameters = { "ore_name" },
    name = "gp_radius_variation",
    expression = [[
      1 + 0.6 * basis_noise{
        x = x, y = y,
        seed0 = map_seed, seed1 = ore_name+1,
        input_scale = 1 / 400,
        output_scale = 1
      }
    ]]
  },

})

data:extend {
  {
    type = "noise-function",
    name = "gp_simple_resource_patches",
    parameters = {
      "base_density", "base_spots_per_km2",
      "frequency_multiplier", "size_multiplier",
      "seed1",
      "random_spot_size_minimum", "random_spot_size_maximum",
      "rq_factor", "blob_amplitude_multiplier",
      "candidate_spot_count"
    },
    expression = "patches",
    local_expressions = {
      -- Quantités
      density = "base_density * frequency_multiplier * size_multiplier",
      spots_per_km2 = "base_spots_per_km2 * frequency_multiplier",
      spot_quantity_base = "density * 1000000 / spots_per_km2",
      spot_quantity = [[random_penalty_between(random_spot_size_minimum,
                          random_spot_size_maximum, 1) * spot_quantity_base]],

      -- Amplitude des blobs, proportionnelle à la hauteur typique d'un spot
      spot_height_typical = [[((random_spot_size_minimum + random_spot_size_maximum) / 2
                                * spot_quantity_base) ^ (1/3) / (pi/3 * rq_factor ^ 2)]],
      blob_amplitude = "blob_amplitude_multiplier * spot_height_typical",
      basement_value = "-6 * blob_amplitude",

      -- Bruits de déformation
      blobs0 = [[basis_noise{x = x, y = y, seed0 = map_seed, seed1 = seed1,
                               input_scale = 1/8, output_scale = 1} +
                   basis_noise{x = x, y = y, seed0 = map_seed, seed1 = seed1,
                               input_scale = 1/24, output_scale = 1}]],
      vein = [[1 - 10 * abs(multioctave_noise{x = x, y = y, persistence = 0.5,
                              seed0 = map_seed, seed1 = seed1,
                              input_scale = 1/4, output_scale = 1, octaves = 6})]],

      -- Patches : spots + blobs + veines
      patches = [[
          spot_noise{
            x = x, y = y,
            density_expression = density,
            spot_quantity_expression = spot_quantity,
            spot_radius_expression = 4 + min(32, rq_factor * spot_quantity ^ (1/3)),
            spot_favorability_expression = 1,
            seed0 = map_seed,
            seed1 = seed1,
            region_size = 1024,
            candidate_spot_count = candidate_spot_count,
            suggested_minimum_candidate_point_spacing = 128,
            skip_span = 1,
            skip_offset = 0,
            hard_region_target_quantity = 0,
            basement_value = basement_value,
            maximum_spot_basement_radius = 128
          }
          + (blobs0
             + basis_noise{x = x, y = y, seed0 = map_seed, seed1 = seed1,
                           input_scale = 1/64, output_scale = 1.5}
             - 1/3
             + 0.8 * vein) * blob_amplitude
        ]],
    },
  }
}

data:extend{
    {
      type = "noise-function",
      name = "gp_simple_fluid_patches",
      parameters = {
        "base_density", "base_spots_per_km2",
        "frequency_multiplier", "size_multiplier",
        "seed1", "rq_factor", "blob_amplitude_multiplier",
        "candidate_spot_count"
      },
      expression = "patches",
      local_expressions = {
        density = "base_density * frequency_multiplier * size_multiplier",
        spots_per_km2 = "base_spots_per_km2 * frequency_multiplier",

        -- Quantité FIXE par spot (pas de random_penalty_between)
        spot_quantity = "density * 1000000 / spots_per_km2",

        spot_height_typical = "spot_quantity ^ (1/3) / (pi/3 * rq_factor ^ 2)",
        blob_amplitude = "blob_amplitude_multiplier * spot_height_typical",
        basement_value = "-6 * blob_amplitude",

        blobs0 = [[basis_noise{x = x, y = y, seed0 = map_seed, seed1 = seed1,
                               input_scale = 1/8, output_scale = 1} +
                   basis_noise{x = x, y = y, seed0 = map_seed, seed1 = seed1,
                               input_scale = 1/24, output_scale = 1}]],

        -- Spots + blobs, sans veines
        patches = [[
          spot_noise{
            x = x, y = y,
            density_expression = density,
            spot_quantity_expression = spot_quantity,
            spot_radius_expression = 4 + min(32, rq_factor * spot_quantity ^ (1/3)),
            spot_favorability_expression = 1,
            seed0 = map_seed,
            seed1 = seed1,
            region_size = 1024,
            candidate_spot_count = candidate_spot_count,
            suggested_minimum_candidate_point_spacing = 128,
            skip_span = 1,
            skip_offset = 0,
            hard_region_target_quantity = 0,
            basement_value = basement_value,
            maximum_spot_basement_radius = 128
          }
          + (blobs0
             + basis_noise{x = x, y = y, seed0 = map_seed, seed1 = seed1,
                           input_scale = 1/64, output_scale = 1.5}
             - 1/3) * blob_amplitude
        ]],
      },
    }
  }

  data:extend{
  {
    type = "autoplace-control",
    name = "planet_size",
    localised_name = "Planet size",
    richness = true,
    order = "z-a",
    hidden=true,
    category = "terrain"
  },
  {
    type = "noise-expression",
    name = "planet_size",
    -- fallback intégré : max(...) évite 0 ou une valeur négative
    expression = "max(var('control:planet_size:size'), 0.01)"
  },
  {
    type = "noise-expression",
    name = "gp_crystal_tree_rich_2", -- not used
    expression = "gp_crystal_tree_prob_2*1000"
  },
  {
    type = "noise-expression",
    name = "gp_ancient_crash_site",

    local_expressions =
    {
      --R     = "var('control:planet_size:size')",
      R     = "300",--"(min(var('control:planet_size:size'),1000)-100)",

      -- 2 nombres aléatoires dans [0,1], constants pour une seed donnée
      -- (on change x/y pour obtenir des tirages indépendants)
      u     = "random_penalty{x = 1, y = 0, source = 1, amplitude = 1}",
      v     = "random_penalty{x = 0, y = 1, source = 1, amplitude = 1}",

      -- coordonnées polaires -> distance garantie < R
      radius = "R * sqrt(u) * 0.98",
      angle  = "v * 6.28318530718",

      tx = "radius * cos(angle)",
      ty = "radius * sin(angle)",
    },

    -- 1 seulement sur la tile qui contient le point cible
    expression ="1000*(abs(x - tx) < 0.5) * (abs(y - ty) < 0.5)"
  }
}

-- Paramètres
local N      = 500    -- rayon du cercle (en tuiles)
local FILL   = 0.40   -- pourcentage rempli (0..1)
local SIGMA  = 0.35   -- écart-type approximatif du bruit (à calibrer, voir plus bas)
local SCALE  = 1/48   -- taille des "taches" (plus petit = taches plus grosses)
local WOBBLE = 0.12   -- déformation du bord (fraction de N)

-- Le bruit est ~gaussien : on convertit le % voulu en seuil (approx. probit)
local function probit(p)
  return 4.91 * (p^0.14 - (1 - p)^0.14)
end
local bias = SIGMA * probit(FILL)   -- > 0 si FILL > 0.5

local noise_main = string.format(
  "multioctave_noise{x = x, y = y, seed0 = map_seed, seed1 = 101, octaves = 4, "..
  "persistence = 0.6, input_scale = %f, output_scale = 1}", SCALE)

local noise_edge = string.format(
  "multioctave_noise{x = x, y = y, seed0 = map_seed, seed1 = 202, octaves = 3, "..
  "persistence = 0.5, input_scale = %f, output_scale = 1}", 1 / (N / 4))

-- Rayon effectif déformé => bord organique
local radius_eff = string.format("(%d * (1 + %f * %s))", N, WOBBLE, noise_edge)

local expression = string.format(
  "if(distance < %s, if(%s + %f > 0, 2, 0), 0)",
  radius_eff, noise_main, bias)

data:extend{
  {
    type = "noise-expression",
    name = "space_circle_fill",
    expression = expression
  }
}