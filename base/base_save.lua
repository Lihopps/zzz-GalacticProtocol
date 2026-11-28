return {
 recipe = {
  ["recipe-unknown"] = {
   type = "recipe",
   name = "recipe-unknown",
   icon = "__core__/graphics/icons/unknown.png",
   icon_size = 64,
   hidden = true,
   ingredients = {},
   results = {},
  },
  ["parameter-0"] = {
   type = "recipe",
   name = "parameter-0",
   icon = "__base__/graphics/icons/parameter/parameter-0.png",
   localised_name = {
    "parameter-x",
    "0",
   },
   subgroup = "parameters",
   categories = {
    "parameters",
   },
   order = "a",
   parameter = true,
   allow_productivity = true,
  },
  ["parameter-1"] = {
   type = "recipe",
   name = "parameter-1",
   icon = "__base__/graphics/icons/parameter/parameter-1.png",
   localised_name = {
    "parameter-x",
    "1",
   },
   subgroup = "parameters",
   categories = {
    "parameters",
   },
   order = "a",
   parameter = true,
   allow_productivity = true,
  },
  ["parameter-2"] = {
   type = "recipe",
   name = "parameter-2",
   icon = "__base__/graphics/icons/parameter/parameter-2.png",
   localised_name = {
    "parameter-x",
    "2",
   },
   subgroup = "parameters",
   categories = {
    "parameters",
   },
   order = "a",
   parameter = true,
   allow_productivity = true,
  },
  ["parameter-3"] = {
   type = "recipe",
   name = "parameter-3",
   icon = "__base__/graphics/icons/parameter/parameter-3.png",
   localised_name = {
    "parameter-x",
    "3",
   },
   subgroup = "parameters",
   categories = {
    "parameters",
   },
   order = "a",
   parameter = true,
   allow_productivity = true,
  },
  ["parameter-4"] = {
   type = "recipe",
   name = "parameter-4",
   icon = "__base__/graphics/icons/parameter/parameter-4.png",
   localised_name = {
    "parameter-x",
    "4",
   },
   subgroup = "parameters",
   categories = {
    "parameters",
   },
   order = "a",
   parameter = true,
   allow_productivity = true,
  },
  ["parameter-5"] = {
   type = "recipe",
   name = "parameter-5",
   icon = "__base__/graphics/icons/parameter/parameter-5.png",
   localised_name = {
    "parameter-x",
    "5",
   },
   subgroup = "parameters",
   categories = {
    "parameters",
   },
   order = "a",
   parameter = true,
   allow_productivity = true,
  },
  ["parameter-6"] = {
   type = "recipe",
   name = "parameter-6",
   icon = "__base__/graphics/icons/parameter/parameter-6.png",
   localised_name = {
    "parameter-x",
    "6",
   },
   subgroup = "parameters",
   categories = {
    "parameters",
   },
   order = "a",
   parameter = true,
   allow_productivity = true,
  },
  ["parameter-7"] = {
   type = "recipe",
   name = "parameter-7",
   icon = "__base__/graphics/icons/parameter/parameter-7.png",
   localised_name = {
    "parameter-x",
    "7",
   },
   subgroup = "parameters",
   categories = {
    "parameters",
   },
   order = "a",
   parameter = true,
   allow_productivity = true,
  },
  ["parameter-8"] = {
   type = "recipe",
   name = "parameter-8",
   icon = "__base__/graphics/icons/parameter/parameter-8.png",
   localised_name = {
    "parameter-x",
    "8",
   },
   subgroup = "parameters",
   categories = {
    "parameters",
   },
   order = "a",
   parameter = true,
   allow_productivity = true,
  },
  ["parameter-9"] = {
   type = "recipe",
   name = "parameter-9",
   icon = "__base__/graphics/icons/parameter/parameter-9.png",
   localised_name = {
    "parameter-x",
    "9",
   },
   subgroup = "parameters",
   categories = {
    "parameters",
   },
   order = "a",
   parameter = true,
   allow_productivity = true,
  },
  ["speed-module"] = {
   type = "recipe",
   name = "speed-module",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "advanced-circuit",
     amount = 5,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 5,
    },
   },
   energy_required = 15,
   results = {
    {
     type = "item",
     name = "speed-module",
     amount = 1,
    },
   },
   categories = {
    "crafting",
    "electromagnetics",
   },
  },
  ["speed-module-2"] = {
   type = "recipe",
   name = "speed-module-2",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "speed-module",
     amount = 4,
    },
    {
     type = "item",
     name = "advanced-circuit",
     amount = 5,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 5,
    },
   },
   energy_required = 30,
   results = {
    {
     type = "item",
     name = "speed-module-2",
     amount = 1,
    },
   },
   categories = {
    "crafting",
    "electromagnetics",
   },
  },
  ["speed-module-3"] = {
   type = "recipe",
   name = "speed-module-3",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "speed-module-2",
     amount = 4,
    },
    {
     type = "item",
     name = "advanced-circuit",
     amount = 5,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 5,
    },
    {
     type = "item",
     name = "tungsten-carbide",
     amount = 1,
    },
   },
   energy_required = 60,
   results = {
    {
     type = "item",
     name = "speed-module-3",
     amount = 1,
    },
   },
   categories = {
    "crafting",
    "electromagnetics",
   },
  },
  ["productivity-module"] = {
   type = "recipe",
   name = "productivity-module",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "advanced-circuit",
     amount = 5,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 5,
    },
   },
   energy_required = 15,
   results = {
    {
     type = "item",
     name = "productivity-module",
     amount = 1,
    },
   },
   categories = {
    "crafting",
    "electromagnetics",
   },
  },
  ["productivity-module-2"] = {
   type = "recipe",
   name = "productivity-module-2",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "productivity-module",
     amount = 4,
    },
    {
     type = "item",
     name = "advanced-circuit",
     amount = 5,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 5,
    },
   },
   energy_required = 30,
   results = {
    {
     type = "item",
     name = "productivity-module-2",
     amount = 1,
    },
   },
   categories = {
    "crafting",
    "electromagnetics",
   },
  },
  ["productivity-module-3"] = {
   type = "recipe",
   name = "productivity-module-3",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "productivity-module-2",
     amount = 4,
    },
    {
     type = "item",
     name = "advanced-circuit",
     amount = 5,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 5,
    },
    {
     type = "item",
     name = "biter-egg",
     amount = 1,
    },
   },
   energy_required = 60,
   results = {
    {
     type = "item",
     name = "productivity-module-3",
     amount = 1,
    },
   },
   categories = {
    "crafting",
    "electromagnetics",
   },
  },
  ["efficiency-module"] = {
   type = "recipe",
   name = "efficiency-module",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "advanced-circuit",
     amount = 5,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 5,
    },
   },
   energy_required = 15,
   results = {
    {
     type = "item",
     name = "efficiency-module",
     amount = 1,
    },
   },
   categories = {
    "crafting",
    "electromagnetics",
   },
  },
  ["efficiency-module-2"] = {
   type = "recipe",
   name = "efficiency-module-2",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "efficiency-module",
     amount = 4,
    },
    {
     type = "item",
     name = "advanced-circuit",
     amount = 5,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 5,
    },
   },
   energy_required = 30,
   results = {
    {
     type = "item",
     name = "efficiency-module-2",
     amount = 1,
    },
   },
   categories = {
    "crafting",
    "electromagnetics",
   },
  },
  ["efficiency-module-3"] = {
   type = "recipe",
   name = "efficiency-module-3",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "efficiency-module-2",
     amount = 4,
    },
    {
     type = "item",
     name = "advanced-circuit",
     amount = 5,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 5,
    },
    {
     type = "item",
     name = "spoilage",
     amount = 5,
    },
   },
   energy_required = 60,
   results = {
    {
     type = "item",
     name = "efficiency-module-3",
     amount = 1,
    },
   },
   categories = {
    "crafting",
    "electromagnetics",
   },
  },
  ["bulk-inserter"] = {
   type = "recipe",
   name = "bulk-inserter",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 15,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 15,
    },
    {
     type = "item",
     name = "advanced-circuit",
     amount = 1,
    },
    {
     type = "item",
     name = "fast-inserter",
     amount = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "bulk-inserter",
     amount = 1,
    },
   },
  },
  ["basic-oil-processing"] = {
   type = "recipe",
   name = "basic-oil-processing",
   categories = {
    "oil-processing",
   },
   enabled = false,
   energy_required = 5,
   ingredients = {
    {
     type = "fluid",
     name = "crude-oil",
     amount = 100,
     fluidbox_index = 2,
    },
   },
   results = {
    {
     type = "fluid",
     name = "petroleum-gas",
     amount = 45,
     fluidbox_index = 3,
    },
   },
   allow_productivity = true,
   icon = "__base__/graphics/icons/fluid/basic-oil-processing.png",
   subgroup = "fluid-recipes",
   order = "a[oil-processing]-a[basic-oil-processing]",
   main_product = "",
   crafting_machine_tint = {
    primary = {
     r = 0.489,
     g = 0.316,
     b = 0.549,
     a = 1,
    },
   },
  },
  ["advanced-oil-processing"] = {
   type = "recipe",
   name = "advanced-oil-processing",
   categories = {
    "oil-processing",
   },
   enabled = false,
   energy_required = 5,
   ingredients = {
    {
     type = "fluid",
     name = "water",
     amount = 50,
    },
    {
     type = "fluid",
     name = "crude-oil",
     amount = 100,
    },
   },
   results = {
    {
     type = "fluid",
     name = "heavy-oil",
     amount = 25,
    },
    {
     type = "fluid",
     name = "light-oil",
     amount = 45,
    },
    {
     type = "fluid",
     name = "petroleum-gas",
     amount = 55,
    },
   },
   allow_productivity = true,
   icon = "__base__/graphics/icons/fluid/advanced-oil-processing.png",
   subgroup = "fluid-recipes",
   order = "a[oil-processing]-b[advanced-oil-processing]",
   crafting_machine_tint = {
    primary = {
     r = 0.9960000000000001,
     g = 0.454,
     b = 0.061,
     a = 1,
    },
   },
  },
  ["coal-liquefaction"] = {
   type = "recipe",
   name = "coal-liquefaction",
   categories = {
    "oil-processing",
   },
   enabled = false,
   energy_required = 5,
   ingredients = {
    {
     type = "item",
     name = "coal",
     amount = 10,
    },
    {
     type = "fluid",
     name = "heavy-oil",
     amount = 25,
     ignored_by_stats = 25,
    },
    {
     type = "fluid",
     name = "steam",
     amount = 50,
    },
   },
   results = {
    {
     type = "fluid",
     name = "heavy-oil",
     amount = 90,
     ignored_by_stats = 25,
     ignored_by_productivity = 25,
    },
    {
     type = "fluid",
     name = "light-oil",
     amount = 20,
    },
    {
     type = "fluid",
     name = "petroleum-gas",
     amount = 10,
    },
   },
   allow_productivity = true,
   icon = "__base__/graphics/icons/fluid/coal-liquefaction.png",
   subgroup = "fluid-recipes",
   order = "a[oil-processing]-d[coal-liquefaction]",
   allow_decomposition = false,
   crafting_machine_tint = {
    primary = {
     r = 0.406,
     g = 0.095,
     b = 0,
     a = 1,
    },
   },
  },
  ["heavy-oil-cracking"] = {
   type = "recipe",
   name = "heavy-oil-cracking",
   categories = {
    "chemistry",
    "organic",
   },
   auto_recycle = false,
   enabled = false,
   energy_required = 2,
   ingredients = {
    {
     type = "fluid",
     name = "water",
     amount = 30,
    },
    {
     type = "fluid",
     name = "heavy-oil",
     amount = 40,
    },
   },
   results = {
    {
     type = "fluid",
     name = "light-oil",
     amount = 30,
    },
   },
   allow_productivity = true,
   main_product = "",
   icon = "__base__/graphics/icons/fluid/heavy-oil-cracking.png",
   subgroup = "fluid-recipes",
   order = "b[fluid-chemistry]-a[heavy-oil-cracking]",
   crafting_machine_tint = {
    primary = {
     r = 1,
     g = 0.642,
     b = 0.261,
     a = 1,
    },
    secondary = {
     r = 1,
     g = 0.722,
     b = 0.376,
     a = 1,
    },
    tertiary = {
     r = 0.8539999999999999,
     g = 0.659,
     b = 0.576,
     a = 1,
    },
    quaternary = {
     r = 1,
     g = 0.49399999999999994,
     b = 0.271,
     a = 1,
    },
   },
  },
  ["light-oil-cracking"] = {
   type = "recipe",
   name = "light-oil-cracking",
   categories = {
    "chemistry",
    "organic",
   },
   auto_recycle = false,
   enabled = false,
   energy_required = 2,
   ingredients = {
    {
     type = "fluid",
     name = "water",
     amount = 30,
    },
    {
     type = "fluid",
     name = "light-oil",
     amount = 30,
    },
   },
   results = {
    {
     type = "fluid",
     name = "petroleum-gas",
     amount = 20,
    },
   },
   allow_productivity = true,
   main_product = "",
   icon = "__base__/graphics/icons/fluid/light-oil-cracking.png",
   subgroup = "fluid-recipes",
   order = "b[fluid-chemistry]-b[light-oil-cracking]",
   crafting_machine_tint = {
    primary = {
     r = 0.764,
     g = 0.596,
     b = 0.78,
     a = 1,
    },
    secondary = {
     r = 0.762,
     g = 0.551,
     b = 0.844,
     a = 1,
    },
    tertiary = {
     r = 0.8949999999999999,
     g = 0.773,
     b = 0.596,
     a = 1,
    },
    quaternary = {
     r = 1,
     g = 0.734,
     b = 0.29,
     a = 1,
    },
   },
  },
  ["sulfuric-acid"] = {
   type = "recipe",
   name = "sulfuric-acid",
   categories = {
    "chemistry",
    "cryogenics",
   },
   subgroup = "fluid-recipes",
   order = "c[oil-products]-b[sulfuric-acid]",
   energy_required = 1,
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "sulfur",
     amount = 5,
    },
    {
     type = "item",
     name = "iron-plate",
     amount = 1,
    },
    {
     type = "fluid",
     name = "water",
     amount = 100,
    },
   },
   results = {
    {
     type = "fluid",
     name = "sulfuric-acid",
     amount = 50,
    },
   },
   allow_productivity = true,
   auto_recycle = false,
   crafting_machine_tint = {
    primary = {
     r = 1,
     g = 0.958,
     b = 0,
     a = 1,
    },
    secondary = {
     r = 1,
     g = 0.852,
     b = 0.172,
     a = 1,
    },
    tertiary = {
     r = 0.876,
     g = 0.869,
     b = 0.597,
     a = 1,
    },
    quaternary = {
     r = 0.969,
     g = 1,
     b = 0.019,
     a = 1,
    },
   },
  },
  ["plastic-bar"] = {
   type = "recipe",
   name = "plastic-bar",
   categories = {
    "chemistry",
    "cryogenics",
   },
   energy_required = 1,
   enabled = false,
   auto_recycle = false,
   ingredients = {
    {
     type = "fluid",
     name = "petroleum-gas",
     amount = 20,
    },
    {
     type = "item",
     name = "coal",
     amount = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "plastic-bar",
     amount = 2,
    },
   },
   allow_productivity = true,
   crafting_machine_tint = {
    primary = {
     r = 1,
     g = 1,
     b = 1,
     a = 1,
    },
    secondary = {
     r = 0.771,
     g = 0.771,
     b = 0.771,
     a = 1,
    },
    tertiary = {
     r = 0.768,
     g = 0.665,
     b = 0.762,
     a = 1,
    },
    quaternary = {
     r = 0,
     g = 0,
     b = 0,
     a = 1,
    },
   },
  },
  ["solid-fuel-from-light-oil"] = {
   type = "recipe",
   name = "solid-fuel-from-light-oil",
   categories = {
    "chemistry",
   },
   auto_recycle = false,
   energy_required = 1,
   ingredients = {
    {
     type = "fluid",
     name = "light-oil",
     amount = 10,
    },
   },
   results = {
    {
     type = "item",
     name = "solid-fuel",
     amount = 1,
    },
   },
   allow_productivity = true,
   icon = "__base__/graphics/icons/solid-fuel-from-light-oil.png",
   subgroup = "fluid-recipes",
   enabled = false,
   order = "b[fluid-chemistry]-d[solid-fuel-from-light-oil]",
   crafting_machine_tint = {
    primary = {
     r = 0.71,
     g = 0.633,
     b = 0.48200000000000004,
     a = 1,
    },
    secondary = {
     r = 0.745,
     g = 0.672,
     b = 0.527,
     a = 1,
    },
    tertiary = {
     r = 0.8939999999999999,
     g = 0.773,
     b = 0.596,
     a = 1,
    },
    quaternary = {
     r = 0.812,
     g = 0.583,
     b = 0.202,
     a = 1,
    },
   },
  },
  ["solid-fuel-from-petroleum-gas"] = {
   type = "recipe",
   name = "solid-fuel-from-petroleum-gas",
   categories = {
    "chemistry",
   },
   auto_recycle = false,
   energy_required = 1,
   ingredients = {
    {
     type = "fluid",
     name = "petroleum-gas",
     amount = 20,
    },
   },
   results = {
    {
     type = "item",
     name = "solid-fuel",
     amount = 1,
    },
   },
   allow_productivity = true,
   icon = "__base__/graphics/icons/solid-fuel-from-petroleum-gas.png",
   subgroup = "fluid-recipes",
   enabled = false,
   order = "b[fluid-chemistry]-c[solid-fuel-from-petroleum-gas]",
   crafting_machine_tint = {
    primary = {
     r = 0.768,
     g = 0.631,
     b = 0.768,
     a = 1,
    },
    secondary = {
     r = 0.659,
     g = 0.592,
     b = 0.678,
     a = 1,
    },
    tertiary = {
     r = 0.774,
     g = 0.631,
     b = 0.766,
     a = 1,
    },
    quaternary = {
     r = 0.564,
     g = 0.364,
     b = 0.564,
     a = 1,
    },
   },
  },
  ["solid-fuel-from-heavy-oil"] = {
   type = "recipe",
   name = "solid-fuel-from-heavy-oil",
   categories = {
    "chemistry",
   },
   auto_recycle = false,
   energy_required = 1,
   ingredients = {
    {
     type = "fluid",
     name = "heavy-oil",
     amount = 20,
    },
   },
   results = {
    {
     type = "item",
     name = "solid-fuel",
     amount = 1,
    },
   },
   allow_productivity = true,
   icon = "__base__/graphics/icons/solid-fuel-from-heavy-oil.png",
   subgroup = "fluid-recipes",
   enabled = false,
   order = "b[fluid-chemistry]-e[solid-fuel-from-heavy-oil]",
   crafting_machine_tint = {
    primary = {
     r = 0.889,
     g = 0.628,
     b = 0.566,
     a = 1,
    },
    secondary = {
     r = 0.8030000000000002,
     g = 0.668,
     b = 0.644,
     a = 1,
    },
    tertiary = {
     r = 0.8539999999999999,
     g = 0.659,
     b = 0.576,
     a = 1,
    },
    quaternary = {
     r = 1,
     g = 0.395,
     b = 0.127,
     a = 1,
    },
   },
  },
  sulfur = {
   type = "recipe",
   name = "sulfur",
   categories = {
    "chemistry",
    "cryogenics",
   },
   energy_required = 1,
   enabled = false,
   auto_recycle = false,
   ingredients = {
    {
     type = "fluid",
     name = "water",
     amount = 30,
    },
    {
     type = "fluid",
     name = "petroleum-gas",
     amount = 30,
    },
   },
   results = {
    {
     type = "item",
     name = "sulfur",
     amount = 2,
    },
   },
   allow_productivity = true,
   crafting_machine_tint = {
    primary = {
     r = 1,
     g = 0.9949999999999999,
     b = 0.08899999999999998,
     a = 1,
    },
    secondary = {
     r = 1,
     g = 0.974,
     b = 0.691,
     a = 1,
    },
    tertiary = {
     r = 0.723,
     g = 0.638,
     b = 0.714,
     a = 1,
    },
    quaternary = {
     r = 0.954,
     g = 1,
     b = 0.35,
     a = 1,
    },
   },
  },
  lubricant = {
   type = "recipe",
   name = "lubricant",
   categories = {
    "chemistry",
   },
   auto_recycle = false,
   enabled = false,
   energy_required = 1,
   ingredients = {
    {
     type = "fluid",
     name = "heavy-oil",
     amount = 10,
    },
   },
   results = {
    {
     type = "fluid",
     name = "lubricant",
     amount = 10,
    },
   },
   allow_productivity = true,
   subgroup = "fluid-recipes",
   order = "c[oil-products]-a[lubricant]",
   crafting_machine_tint = {
    primary = {
     r = 0.268,
     g = 0.723,
     b = 0.223,
     a = 1,
    },
    secondary = {
     r = 0.43200000000000005,
     g = 0.793,
     b = 0.386,
     a = 1,
    },
    tertiary = {
     r = 0.647,
     g = 0.471,
     b = 0.396,
     a = 1,
    },
    quaternary = {
     r = 1,
     g = 0.395,
     b = 0.127,
     a = 1,
    },
   },
  },
  barrel = {
   type = "recipe",
   name = "barrel",
   categories = {
    "crafting",
   },
   energy_required = 1,
   subgroup = "intermediate-product",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "steel-plate",
     amount = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "barrel",
     amount = 1,
    },
   },
   allow_productivity = true,
  },
  ["night-vision-equipment"] = {
   type = "recipe",
   name = "night-vision-equipment",
   enabled = false,
   energy_required = 10,
   ingredients = {
    {
     type = "item",
     name = "advanced-circuit",
     amount = 5,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 10,
    },
   },
   results = {
    {
     type = "item",
     name = "night-vision-equipment",
     amount = 1,
    },
   },
  },
  ["belt-immunity-equipment"] = {
   type = "recipe",
   name = "belt-immunity-equipment",
   enabled = false,
   energy_required = 10,
   ingredients = {
    {
     type = "item",
     name = "advanced-circuit",
     amount = 5,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 10,
    },
   },
   results = {
    {
     type = "item",
     name = "belt-immunity-equipment",
     amount = 1,
    },
   },
  },
  ["energy-shield-equipment"] = {
   type = "recipe",
   name = "energy-shield-equipment",
   enabled = false,
   energy_required = 10,
   ingredients = {
    {
     type = "item",
     name = "advanced-circuit",
     amount = 5,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 10,
    },
   },
   results = {
    {
     type = "item",
     name = "energy-shield-equipment",
     amount = 1,
    },
   },
  },
  ["energy-shield-mk2-equipment"] = {
   type = "recipe",
   name = "energy-shield-mk2-equipment",
   enabled = false,
   energy_required = 10,
   ingredients = {
    {
     type = "item",
     name = "energy-shield-equipment",
     amount = 10,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 5,
    },
    {
     type = "item",
     name = "low-density-structure",
     amount = 5,
    },
   },
   results = {
    {
     type = "item",
     name = "energy-shield-mk2-equipment",
     amount = 1,
    },
   },
  },
  ["battery-equipment"] = {
   type = "recipe",
   name = "battery-equipment",
   enabled = false,
   energy_required = 10,
   ingredients = {
    {
     type = "item",
     name = "battery",
     amount = 5,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 10,
    },
   },
   results = {
    {
     type = "item",
     name = "battery-equipment",
     amount = 1,
    },
   },
  },
  ["battery-mk2-equipment"] = {
   type = "recipe",
   name = "battery-mk2-equipment",
   enabled = false,
   energy_required = 10,
   ingredients = {
    {
     type = "item",
     name = "battery-equipment",
     amount = 10,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 15,
    },
    {
     type = "item",
     name = "low-density-structure",
     amount = 5,
    },
   },
   results = {
    {
     type = "item",
     name = "battery-mk2-equipment",
     amount = 1,
    },
   },
  },
  ["solar-panel-equipment"] = {
   type = "recipe",
   name = "solar-panel-equipment",
   enabled = false,
   energy_required = 10,
   ingredients = {
    {
     type = "item",
     name = "solar-panel",
     amount = 1,
    },
    {
     type = "item",
     name = "advanced-circuit",
     amount = 2,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 5,
    },
   },
   results = {
    {
     type = "item",
     name = "solar-panel-equipment",
     amount = 1,
    },
   },
  },
  ["fission-reactor-equipment"] = {
   type = "recipe",
   name = "fission-reactor-equipment",
   enabled = false,
   energy_required = 10,
   ingredients = {
    {
     type = "item",
     name = "processing-unit",
     amount = 200,
    },
    {
     type = "item",
     name = "low-density-structure",
     amount = 50,
    },
    {
     type = "item",
     name = "uranium-fuel-cell",
     amount = 4,
    },
   },
   results = {
    {
     type = "item",
     name = "fission-reactor-equipment",
     amount = 1,
    },
   },
  },
  ["personal-laser-defense-equipment"] = {
   type = "recipe",
   name = "personal-laser-defense-equipment",
   enabled = false,
   energy_required = 10,
   ingredients = {
    {
     type = "item",
     name = "processing-unit",
     amount = 20,
    },
    {
     type = "item",
     name = "low-density-structure",
     amount = 5,
    },
    {
     type = "item",
     name = "laser-turret",
     amount = 5,
    },
   },
   results = {
    {
     type = "item",
     name = "personal-laser-defense-equipment",
     amount = 1,
    },
   },
  },
  ["discharge-defense-equipment"] = {
   type = "recipe",
   name = "discharge-defense-equipment",
   enabled = false,
   energy_required = 10,
   ingredients = {
    {
     type = "item",
     name = "processing-unit",
     amount = 5,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 20,
    },
    {
     type = "item",
     name = "laser-turret",
     amount = 10,
    },
   },
   results = {
    {
     type = "item",
     name = "discharge-defense-equipment",
     amount = 1,
    },
   },
   categories = {
    "crafting",
    "electromagnetics",
   },
  },
  ["exoskeleton-equipment"] = {
   type = "recipe",
   name = "exoskeleton-equipment",
   enabled = false,
   energy_required = 10,
   ingredients = {
    {
     type = "item",
     name = "processing-unit",
     amount = 10,
    },
    {
     type = "item",
     name = "electric-engine-unit",
     amount = 30,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 20,
    },
   },
   results = {
    {
     type = "item",
     name = "exoskeleton-equipment",
     amount = 1,
    },
   },
  },
  ["personal-roboport-equipment"] = {
   type = "recipe",
   name = "personal-roboport-equipment",
   enabled = false,
   energy_required = 10,
   ingredients = {
    {
     type = "item",
     name = "advanced-circuit",
     amount = 10,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 40,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 20,
    },
    {
     type = "item",
     name = "battery",
     amount = 45,
    },
   },
   results = {
    {
     type = "item",
     name = "personal-roboport-equipment",
     amount = 1,
    },
   },
  },
  ["personal-roboport-mk2-equipment"] = {
   type = "recipe",
   name = "personal-roboport-mk2-equipment",
   enabled = false,
   energy_required = 20,
   ingredients = {
    {
     type = "item",
     name = "personal-roboport-equipment",
     amount = 5,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 50,
    },
    {
     type = "item",
     name = "superconductor",
     amount = 50,
    },
   },
   results = {
    {
     type = "item",
     name = "personal-roboport-mk2-equipment",
     amount = 1,
    },
   },
  },
  ["laser-turret"] = {
   type = "recipe",
   name = "laser-turret",
   enabled = false,
   energy_required = 20,
   ingredients = {
    {
     type = "item",
     name = "steel-plate",
     amount = 20,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 20,
    },
    {
     type = "item",
     name = "battery",
     amount = 12,
    },
   },
   results = {
    {
     type = "item",
     name = "laser-turret",
     amount = 1,
    },
   },
  },
  ["flamethrower-turret"] = {
   type = "recipe",
   name = "flamethrower-turret",
   enabled = false,
   energy_required = 20,
   ingredients = {
    {
     type = "item",
     name = "steel-plate",
     amount = 30,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 15,
    },
    {
     type = "item",
     name = "pipe",
     amount = 10,
    },
    {
     type = "item",
     name = "engine-unit",
     amount = 5,
    },
   },
   results = {
    {
     type = "item",
     name = "flamethrower-turret",
     amount = 1,
    },
   },
  },
  ["artillery-turret"] = {
   type = "recipe",
   name = "artillery-turret",
   enabled = false,
   energy_required = 40,
   ingredients = {
    {
     type = "item",
     name = "tungsten-plate",
     amount = 60,
    },
    {
     type = "item",
     name = "refined-concrete",
     amount = 60,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 40,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 10,
    },
   },
   results = {
    {
     type = "item",
     name = "artillery-turret",
     amount = 1,
    },
   },
  },
  ["gun-turret"] = {
   type = "recipe",
   name = "gun-turret",
   enabled = false,
   energy_required = 8,
   ingredients = {
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 10,
    },
    {
     type = "item",
     name = "copper-plate",
     amount = 10,
    },
    {
     type = "item",
     name = "iron-plate",
     amount = 20,
    },
   },
   results = {
    {
     type = "item",
     name = "gun-turret",
     amount = 1,
    },
   },
  },
  ["wooden-chest"] = {
   type = "recipe",
   name = "wooden-chest",
   ingredients = {
    {
     type = "item",
     name = "wood",
     amount = 2,
    },
   },
   results = {
    {
     type = "item",
     name = "wooden-chest",
     amount = 1,
    },
   },
  },
  ["display-panel"] = {
   type = "recipe",
   name = "display-panel",
   ingredients = {
    {
     type = "item",
     name = "iron-plate",
     amount = 1,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "display-panel",
     amount = 1,
    },
   },
   enabled = false,
  },
  ["iron-stick"] = {
   type = "recipe",
   name = "iron-stick",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "iron-plate",
     amount = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "iron-stick",
     amount = 2,
    },
   },
   allow_productivity = true,
  },
  ["stone-furnace"] = {
   type = "recipe",
   name = "stone-furnace",
   ingredients = {
    {
     type = "item",
     name = "stone",
     amount = 5,
    },
   },
   results = {
    {
     type = "item",
     name = "stone-furnace",
     amount = 1,
    },
   },
  },
  boiler = {
   type = "recipe",
   name = "boiler",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "stone-furnace",
     amount = 1,
    },
    {
     type = "item",
     name = "pipe",
     amount = 4,
    },
   },
   results = {
    {
     type = "item",
     name = "boiler",
     amount = 1,
    },
   },
  },
  ["steam-engine"] = {
   type = "recipe",
   name = "steam-engine",
   ingredients = {
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 8,
    },
    {
     type = "item",
     name = "pipe",
     amount = 5,
    },
    {
     type = "item",
     name = "iron-plate",
     amount = 10,
    },
   },
   results = {
    {
     type = "item",
     name = "steam-engine",
     amount = 1,
    },
   },
   enabled = false,
  },
  ["iron-gear-wheel"] = {
   type = "recipe",
   name = "iron-gear-wheel",
   ingredients = {
    {
     type = "item",
     name = "iron-plate",
     amount = 2,
    },
   },
   results = {
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 1,
    },
   },
   allow_productivity = true,
  },
  ["electronic-circuit"] = {
   type = "recipe",
   name = "electronic-circuit",
   ingredients = {
    {
     type = "item",
     name = "iron-plate",
     amount = 1,
    },
    {
     type = "item",
     name = "copper-cable",
     amount = 3,
    },
   },
   results = {
    {
     type = "item",
     name = "electronic-circuit",
     amount = 1,
    },
   },
   enabled = false,
   allow_productivity = true,
   categories = {
    "crafting",
    "electromagnetics",
   },
  },
  ["transport-belt"] = {
   type = "recipe",
   name = "transport-belt",
   ingredients = {
    {
     type = "item",
     name = "iron-plate",
     amount = 1,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "transport-belt",
     amount = 2,
    },
   },
   categories = {
    "crafting",
    "metallurgy",
   },
  },
  ["electric-mining-drill"] = {
   type = "recipe",
   name = "electric-mining-drill",
   energy_required = 2,
   ingredients = {
    {
     type = "item",
     name = "electronic-circuit",
     amount = 3,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 5,
    },
    {
     type = "item",
     name = "iron-plate",
     amount = 10,
    },
   },
   results = {
    {
     type = "item",
     name = "electric-mining-drill",
     amount = 1,
    },
   },
   enabled = false,
  },
  ["burner-mining-drill"] = {
   type = "recipe",
   name = "burner-mining-drill",
   energy_required = 2,
   ingredients = {
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 3,
    },
    {
     type = "item",
     name = "stone-furnace",
     amount = 1,
    },
    {
     type = "item",
     name = "iron-plate",
     amount = 3,
    },
   },
   results = {
    {
     type = "item",
     name = "burner-mining-drill",
     amount = 1,
    },
   },
  },
  inserter = {
   type = "recipe",
   name = "inserter",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "electronic-circuit",
     amount = 1,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 1,
    },
    {
     type = "item",
     name = "iron-plate",
     amount = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "inserter",
     amount = 1,
    },
   },
  },
  ["fast-inserter"] = {
   type = "recipe",
   name = "fast-inserter",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "electronic-circuit",
     amount = 2,
    },
    {
     type = "item",
     name = "iron-plate",
     amount = 2,
    },
    {
     type = "item",
     name = "inserter",
     amount = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "fast-inserter",
     amount = 1,
    },
   },
  },
  ["long-handed-inserter"] = {
   type = "recipe",
   name = "long-handed-inserter",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 1,
    },
    {
     type = "item",
     name = "iron-plate",
     amount = 1,
    },
    {
     type = "item",
     name = "inserter",
     amount = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "long-handed-inserter",
     amount = 1,
    },
   },
  },
  ["burner-inserter"] = {
   type = "recipe",
   name = "burner-inserter",
   ingredients = {
    {
     type = "item",
     name = "iron-plate",
     amount = 1,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "burner-inserter",
     amount = 1,
    },
   },
  },
  pipe = {
   type = "recipe",
   name = "pipe",
   ingredients = {
    {
     type = "item",
     name = "iron-plate",
     amount = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "pipe",
     amount = 1,
    },
   },
   enabled = false,
  },
  ["offshore-pump"] = {
   type = "recipe",
   name = "offshore-pump",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "pipe",
     amount = 3,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 2,
    },
   },
   results = {
    {
     type = "item",
     name = "offshore-pump",
     amount = 1,
    },
   },
  },
  ["copper-cable"] = {
   type = "recipe",
   name = "copper-cable",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "copper-plate",
     amount = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "copper-cable",
     amount = 2,
    },
   },
   allow_productivity = true,
   categories = {
    "crafting",
    "electromagnetics",
   },
  },
  ["small-electric-pole"] = {
   type = "recipe",
   name = "small-electric-pole",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "wood",
     amount = 1,
    },
    {
     type = "item",
     name = "copper-cable",
     amount = 2,
    },
   },
   results = {
    {
     type = "item",
     name = "small-electric-pole",
     amount = 2,
    },
   },
   categories = {
    "crafting",
    "electromagnetics",
   },
  },
  pistol = {
   type = "recipe",
   name = "pistol",
   enabled = false,
   hidden = true,
   energy_required = 5,
   ingredients = {
    {
     type = "item",
     name = "copper-plate",
     amount = 5,
    },
    {
     type = "item",
     name = "iron-plate",
     amount = 5,
    },
   },
   results = {
    {
     type = "item",
     name = "pistol",
     amount = 1,
    },
   },
   auto_recycle = false,
  },
  ["submachine-gun"] = {
   type = "recipe",
   name = "submachine-gun",
   enabled = false,
   energy_required = 10,
   ingredients = {
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 10,
    },
    {
     type = "item",
     name = "copper-plate",
     amount = 5,
    },
    {
     type = "item",
     name = "iron-plate",
     amount = 10,
    },
   },
   results = {
    {
     type = "item",
     name = "submachine-gun",
     amount = 1,
    },
   },
  },
  ["firearm-magazine"] = {
   type = "recipe",
   name = "firearm-magazine",
   energy_required = 1,
   ingredients = {
    {
     type = "item",
     name = "iron-plate",
     amount = 4,
    },
   },
   results = {
    {
     type = "item",
     name = "firearm-magazine",
     amount = 1,
    },
   },
  },
  ["light-armor"] = {
   type = "recipe",
   name = "light-armor",
   enabled = true,
   energy_required = 3,
   ingredients = {
    {
     type = "item",
     name = "iron-plate",
     amount = 40,
    },
   },
   results = {
    {
     type = "item",
     name = "light-armor",
     amount = 1,
    },
   },
  },
  radar = {
   type = "recipe",
   name = "radar",
   ingredients = {
    {
     type = "item",
     name = "electronic-circuit",
     amount = 5,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 5,
    },
    {
     type = "item",
     name = "iron-plate",
     amount = 10,
    },
   },
   results = {
    {
     type = "item",
     name = "radar",
     amount = 1,
    },
   },
   enabled = false,
  },
  ["small-lamp"] = {
   type = "recipe",
   name = "small-lamp",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "electronic-circuit",
     amount = 1,
    },
    {
     type = "item",
     name = "copper-cable",
     amount = 3,
    },
    {
     type = "item",
     name = "iron-plate",
     amount = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "small-lamp",
     amount = 1,
    },
   },
  },
  ["pipe-to-ground"] = {
   type = "recipe",
   name = "pipe-to-ground",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "pipe",
     amount = 10,
    },
    {
     type = "item",
     name = "iron-plate",
     amount = 5,
    },
   },
   results = {
    {
     type = "item",
     name = "pipe-to-ground",
     amount = 2,
    },
   },
  },
  ["assembling-machine-1"] = {
   type = "recipe",
   name = "assembling-machine-1",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "electronic-circuit",
     amount = 3,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 5,
    },
    {
     type = "item",
     name = "iron-plate",
     amount = 9,
    },
   },
   results = {
    {
     type = "item",
     name = "assembling-machine-1",
     amount = 1,
    },
   },
  },
  ["repair-pack"] = {
   type = "recipe",
   name = "repair-pack",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "electronic-circuit",
     amount = 2,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 2,
    },
   },
   results = {
    {
     type = "item",
     name = "repair-pack",
     amount = 1,
    },
   },
  },
  ["automation-science-pack"] = {
   type = "recipe",
   name = "automation-science-pack",
   enabled = false,
   energy_required = 5,
   ingredients = {
    {
     type = "item",
     name = "copper-plate",
     amount = 1,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "automation-science-pack",
     amount = 1,
    },
   },
   crafting_machine_tint = {
    primary = {
     r = 1,
     g = 0,
     b = 0,
     a = 1,
    },
    secondary = {
     r = 1,
     g = 0,
     b = 0,
     a = 1,
    },
   },
   allow_productivity = true,
  },
  ["logistic-science-pack"] = {
   type = "recipe",
   name = "logistic-science-pack",
   enabled = false,
   energy_required = 6,
   ingredients = {
    {
     type = "item",
     name = "inserter",
     amount = 1,
    },
    {
     type = "item",
     name = "transport-belt",
     amount = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "logistic-science-pack",
     amount = 1,
    },
   },
   crafting_machine_tint = {
    primary = {
     r = 0,
     g = 1,
     b = 0,
     a = 1,
    },
    secondary = {
     r = 0,
     g = 1,
     b = 0,
     a = 1,
    },
   },
   allow_productivity = true,
  },
  lab = {
   type = "recipe",
   name = "lab",
   energy_required = 2,
   ingredients = {
    {
     type = "item",
     name = "electronic-circuit",
     amount = 10,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 10,
    },
    {
     type = "item",
     name = "transport-belt",
     amount = 4,
    },
   },
   results = {
    {
     type = "item",
     name = "lab",
     amount = 1,
    },
   },
   enabled = false,
  },
  ["stone-wall"] = {
   type = "recipe",
   name = "stone-wall",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "stone-brick",
     amount = 5,
    },
   },
   results = {
    {
     type = "item",
     name = "stone-wall",
     amount = 1,
    },
   },
  },
  ["assembling-machine-2"] = {
   type = "recipe",
   name = "assembling-machine-2",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "steel-plate",
     amount = 2,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 3,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 5,
    },
    {
     type = "item",
     name = "assembling-machine-1",
     amount = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "assembling-machine-2",
     amount = 1,
    },
   },
  },
  splitter = {
   type = "recipe",
   name = "splitter",
   enabled = false,
   energy_required = 1,
   ingredients = {
    {
     type = "item",
     name = "electronic-circuit",
     amount = 5,
    },
    {
     type = "item",
     name = "iron-plate",
     amount = 5,
    },
    {
     type = "item",
     name = "transport-belt",
     amount = 4,
    },
   },
   results = {
    {
     type = "item",
     name = "splitter",
     amount = 1,
    },
   },
   categories = {
    "crafting",
    "metallurgy",
   },
  },
  ["underground-belt"] = {
   type = "recipe",
   name = "underground-belt",
   enabled = false,
   energy_required = 1,
   ingredients = {
    {
     type = "item",
     name = "iron-plate",
     amount = 10,
    },
    {
     type = "item",
     name = "transport-belt",
     amount = 5,
    },
   },
   results = {
    {
     type = "item",
     name = "underground-belt",
     amount = 2,
    },
   },
   categories = {
    "crafting",
    "metallurgy",
   },
  },
  loader = {
   type = "recipe",
   name = "loader",
   enabled = false,
   hidden = true,
   energy_required = 1,
   ingredients = {
    {
     type = "item",
     name = "inserter",
     amount = 5,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 5,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 5,
    },
    {
     type = "item",
     name = "iron-plate",
     amount = 5,
    },
    {
     type = "item",
     name = "transport-belt",
     amount = 5,
    },
   },
   results = {
    {
     type = "item",
     name = "loader",
     amount = 1,
    },
   },
  },
  car = {
   type = "recipe",
   name = "car",
   enabled = false,
   energy_required = 2,
   ingredients = {
    {
     type = "item",
     name = "engine-unit",
     amount = 8,
    },
    {
     type = "item",
     name = "iron-plate",
     amount = 20,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 5,
    },
   },
   results = {
    {
     type = "item",
     name = "car",
     amount = 1,
    },
   },
  },
  ["engine-unit"] = {
   type = "recipe",
   name = "engine-unit",
   energy_required = 10,
   categories = {
    "advanced-crafting",
   },
   ingredients = {
    {
     type = "item",
     name = "steel-plate",
     amount = 1,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 1,
    },
    {
     type = "item",
     name = "pipe",
     amount = 2,
    },
   },
   results = {
    {
     type = "item",
     name = "engine-unit",
     amount = 1,
    },
   },
   enabled = false,
   allow_productivity = true,
  },
  ["iron-chest"] = {
   type = "recipe",
   name = "iron-chest",
   enabled = true,
   ingredients = {
    {
     type = "item",
     name = "iron-plate",
     amount = 8,
    },
   },
   results = {
    {
     type = "item",
     name = "iron-chest",
     amount = 1,
    },
   },
  },
  ["big-electric-pole"] = {
   type = "recipe",
   name = "big-electric-pole",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "iron-stick",
     amount = 8,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 5,
    },
    {
     type = "item",
     name = "copper-cable",
     amount = 4,
    },
   },
   results = {
    {
     type = "item",
     name = "big-electric-pole",
     amount = 1,
    },
   },
   categories = {
    "crafting",
    "electromagnetics",
   },
  },
  ["medium-electric-pole"] = {
   type = "recipe",
   name = "medium-electric-pole",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "iron-stick",
     amount = 4,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 2,
    },
    {
     type = "item",
     name = "copper-cable",
     amount = 2,
    },
   },
   results = {
    {
     type = "item",
     name = "medium-electric-pole",
     amount = 1,
    },
   },
   categories = {
    "crafting",
    "electromagnetics",
   },
  },
  shotgun = {
   type = "recipe",
   name = "shotgun",
   enabled = false,
   energy_required = 10,
   ingredients = {
    {
     type = "item",
     name = "iron-plate",
     amount = 15,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 5,
    },
    {
     type = "item",
     name = "copper-plate",
     amount = 10,
    },
    {
     type = "item",
     name = "wood",
     amount = 5,
    },
   },
   results = {
    {
     type = "item",
     name = "shotgun",
     amount = 1,
    },
   },
  },
  ["shotgun-shell"] = {
   type = "recipe",
   name = "shotgun-shell",
   enabled = false,
   energy_required = 3,
   ingredients = {
    {
     type = "item",
     name = "copper-plate",
     amount = 2,
    },
    {
     type = "item",
     name = "iron-plate",
     amount = 2,
    },
   },
   results = {
    {
     type = "item",
     name = "shotgun-shell",
     amount = 1,
    },
   },
  },
  ["piercing-rounds-magazine"] = {
   type = "recipe",
   name = "piercing-rounds-magazine",
   enabled = false,
   energy_required = 6,
   ingredients = {
    {
     type = "item",
     name = "firearm-magazine",
     amount = 2,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 1,
    },
    {
     type = "item",
     name = "copper-plate",
     amount = 2,
    },
   },
   results = {
    {
     type = "item",
     name = "piercing-rounds-magazine",
     amount = 2,
    },
   },
  },
  grenade = {
   type = "recipe",
   name = "grenade",
   enabled = false,
   energy_required = 8,
   ingredients = {
    {
     type = "item",
     name = "iron-plate",
     amount = 5,
    },
    {
     type = "item",
     name = "coal",
     amount = 10,
    },
   },
   results = {
    {
     type = "item",
     name = "grenade",
     amount = 1,
    },
   },
  },
  ["steel-furnace"] = {
   type = "recipe",
   name = "steel-furnace",
   ingredients = {
    {
     type = "item",
     name = "steel-plate",
     amount = 6,
    },
    {
     type = "item",
     name = "stone-brick",
     amount = 10,
    },
   },
   results = {
    {
     type = "item",
     name = "steel-furnace",
     amount = 1,
    },
   },
   energy_required = 3,
   enabled = false,
  },
  gate = {
   type = "recipe",
   name = "gate",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "stone-wall",
     amount = 1,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 2,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 2,
    },
   },
   results = {
    {
     type = "item",
     name = "gate",
     amount = 1,
    },
   },
  },
  ["heavy-armor"] = {
   type = "recipe",
   name = "heavy-armor",
   enabled = false,
   energy_required = 8,
   ingredients = {
    {
     type = "item",
     name = "copper-plate",
     amount = 100,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 50,
    },
   },
   results = {
    {
     type = "item",
     name = "heavy-armor",
     amount = 1,
    },
   },
  },
  ["steel-chest"] = {
   type = "recipe",
   name = "steel-chest",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "steel-plate",
     amount = 8,
    },
   },
   results = {
    {
     type = "item",
     name = "steel-chest",
     amount = 1,
    },
   },
  },
  ["fast-underground-belt"] = {
   type = "recipe",
   name = "fast-underground-belt",
   energy_required = 2,
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 40,
    },
    {
     type = "item",
     name = "underground-belt",
     amount = 2,
    },
   },
   results = {
    {
     type = "item",
     name = "fast-underground-belt",
     amount = 2,
    },
   },
   categories = {
    "crafting",
    "metallurgy",
   },
  },
  ["fast-splitter"] = {
   type = "recipe",
   name = "fast-splitter",
   enabled = false,
   energy_required = 2,
   ingredients = {
    {
     type = "item",
     name = "splitter",
     amount = 1,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 10,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 10,
    },
   },
   results = {
    {
     type = "item",
     name = "fast-splitter",
     amount = 1,
    },
   },
   categories = {
    "crafting",
    "metallurgy",
   },
  },
  concrete = {
   type = "recipe",
   name = "concrete",
   energy_required = 10,
   enabled = false,
   categories = {
    "crafting-with-fluid",
   },
   ingredients = {
    {
     type = "item",
     name = "stone-brick",
     amount = 5,
    },
    {
     type = "item",
     name = "iron-ore",
     amount = 1,
    },
    {
     type = "fluid",
     name = "water",
     amount = 100,
    },
   },
   results = {
    {
     type = "item",
     name = "concrete",
     amount = 10,
    },
   },
  },
  ["hazard-concrete"] = {
   type = "recipe",
   name = "hazard-concrete",
   energy_required = 0.25,
   enabled = false,
   categories = {
    "crafting",
   },
   ingredients = {
    {
     type = "item",
     name = "concrete",
     amount = 10,
    },
   },
   results = {
    {
     type = "item",
     name = "hazard-concrete",
     amount = 10,
    },
   },
   recycle_to_ingredients_of = "concrete",
  },
  ["refined-concrete"] = {
   type = "recipe",
   name = "refined-concrete",
   energy_required = 15,
   enabled = false,
   categories = {
    "crafting-with-fluid",
   },
   ingredients = {
    {
     type = "item",
     name = "concrete",
     amount = 20,
    },
    {
     type = "item",
     name = "iron-stick",
     amount = 8,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 1,
    },
    {
     type = "fluid",
     name = "water",
     amount = 100,
    },
   },
   results = {
    {
     type = "item",
     name = "refined-concrete",
     amount = 10,
    },
   },
  },
  ["refined-hazard-concrete"] = {
   type = "recipe",
   name = "refined-hazard-concrete",
   energy_required = 0.25,
   enabled = false,
   categories = {
    "crafting",
   },
   ingredients = {
    {
     type = "item",
     name = "refined-concrete",
     amount = 10,
    },
   },
   results = {
    {
     type = "item",
     name = "refined-hazard-concrete",
     amount = 10,
    },
   },
   recycle_to_ingredients_of = "refined-concrete",
  },
  landfill = {
   type = "recipe",
   name = "landfill",
   energy_required = 0.5,
   enabled = false,
   auto_recycle = false,
   categories = {
    "crafting",
   },
   ingredients = {
    {
     type = "item",
     name = "stone",
     amount = 50,
    },
   },
   results = {
    {
     type = "item",
     name = "landfill",
     amount = 1,
    },
   },
  },
  ["fast-transport-belt"] = {
   type = "recipe",
   name = "fast-transport-belt",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 5,
    },
    {
     type = "item",
     name = "transport-belt",
     amount = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "fast-transport-belt",
     amount = 1,
    },
   },
   categories = {
    "crafting",
    "metallurgy",
   },
  },
  ["solar-panel"] = {
   type = "recipe",
   name = "solar-panel",
   energy_required = 10,
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "steel-plate",
     amount = 5,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 15,
    },
    {
     type = "item",
     name = "copper-plate",
     amount = 5,
    },
   },
   results = {
    {
     type = "item",
     name = "solar-panel",
     amount = 1,
    },
   },
   categories = {
    "crafting",
    "electromagnetics",
   },
  },
  rail = {
   type = "recipe",
   name = "rail",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "stone",
     amount = 1,
    },
    {
     type = "item",
     name = "iron-stick",
     amount = 1,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "rail",
     amount = 2,
    },
   },
  },
  locomotive = {
   type = "recipe",
   name = "locomotive",
   energy_required = 4,
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "engine-unit",
     amount = 20,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 10,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 30,
    },
   },
   results = {
    {
     type = "item",
     name = "locomotive",
     amount = 1,
    },
   },
  },
  ["cargo-wagon"] = {
   type = "recipe",
   name = "cargo-wagon",
   energy_required = 1,
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 10,
    },
    {
     type = "item",
     name = "iron-plate",
     amount = 20,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 20,
    },
   },
   results = {
    {
     type = "item",
     name = "cargo-wagon",
     amount = 1,
    },
   },
  },
  ["rail-signal"] = {
   type = "recipe",
   name = "rail-signal",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "electronic-circuit",
     amount = 1,
    },
    {
     type = "item",
     name = "iron-plate",
     amount = 5,
    },
   },
   results = {
    {
     type = "item",
     name = "rail-signal",
     amount = 1,
    },
   },
  },
  ["rail-chain-signal"] = {
   type = "recipe",
   name = "rail-chain-signal",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "electronic-circuit",
     amount = 1,
    },
    {
     type = "item",
     name = "iron-plate",
     amount = 5,
    },
   },
   results = {
    {
     type = "item",
     name = "rail-chain-signal",
     amount = 1,
    },
   },
  },
  ["train-stop"] = {
   type = "recipe",
   name = "train-stop",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "electronic-circuit",
     amount = 5,
    },
    {
     type = "item",
     name = "iron-plate",
     amount = 6,
    },
    {
     type = "item",
     name = "iron-stick",
     amount = 6,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 3,
    },
   },
   results = {
    {
     type = "item",
     name = "train-stop",
     amount = 1,
    },
   },
  },
  ["copper-plate"] = {
   type = "recipe",
   name = "copper-plate",
   categories = {
    "smelting",
   },
   auto_recycle = false,
   energy_required = 3.2,
   ingredients = {
    {
     type = "item",
     name = "copper-ore",
     amount = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "copper-plate",
     amount = 1,
    },
   },
   allow_productivity = true,
  },
  ["iron-plate"] = {
   type = "recipe",
   name = "iron-plate",
   categories = {
    "smelting",
   },
   auto_recycle = false,
   energy_required = 3.2,
   ingredients = {
    {
     type = "item",
     name = "iron-ore",
     amount = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "iron-plate",
     amount = 1,
    },
   },
   allow_productivity = true,
  },
  ["stone-brick"] = {
   type = "recipe",
   name = "stone-brick",
   categories = {
    "smelting",
   },
   auto_recycle = false,
   energy_required = 3.2,
   enabled = true,
   ingredients = {
    {
     type = "item",
     name = "stone",
     amount = 2,
    },
   },
   results = {
    {
     type = "item",
     name = "stone-brick",
     amount = 1,
    },
   },
   allow_productivity = true,
  },
  ["steel-plate"] = {
   type = "recipe",
   name = "steel-plate",
   categories = {
    "smelting",
   },
   auto_recycle = false,
   enabled = false,
   energy_required = 16,
   ingredients = {
    {
     type = "item",
     name = "iron-plate",
     amount = 5,
    },
   },
   results = {
    {
     type = "item",
     name = "steel-plate",
     amount = 1,
    },
   },
   allow_productivity = true,
  },
  ["arithmetic-combinator"] = {
   type = "recipe",
   name = "arithmetic-combinator",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "copper-cable",
     amount = 5,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 5,
    },
   },
   results = {
    {
     type = "item",
     name = "arithmetic-combinator",
     amount = 1,
    },
   },
  },
  ["decider-combinator"] = {
   type = "recipe",
   name = "decider-combinator",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "copper-cable",
     amount = 5,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 5,
    },
   },
   results = {
    {
     type = "item",
     name = "decider-combinator",
     amount = 1,
    },
   },
  },
  ["constant-combinator"] = {
   type = "recipe",
   name = "constant-combinator",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "copper-cable",
     amount = 5,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 2,
    },
   },
   results = {
    {
     type = "item",
     name = "constant-combinator",
     amount = 1,
    },
   },
  },
  ["selector-combinator"] = {
   type = "recipe",
   name = "selector-combinator",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "advanced-circuit",
     amount = 2,
    },
    {
     type = "item",
     name = "decider-combinator",
     amount = 5,
    },
   },
   results = {
    {
     type = "item",
     name = "selector-combinator",
     amount = 1,
    },
   },
  },
  ["power-switch"] = {
   type = "recipe",
   name = "power-switch",
   enabled = false,
   energy_required = 2,
   ingredients = {
    {
     type = "item",
     name = "iron-plate",
     amount = 5,
    },
    {
     type = "item",
     name = "copper-cable",
     amount = 5,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 2,
    },
   },
   results = {
    {
     type = "item",
     name = "power-switch",
     amount = 1,
    },
   },
  },
  ["programmable-speaker"] = {
   type = "recipe",
   name = "programmable-speaker",
   enabled = false,
   energy_required = 2,
   ingredients = {
    {
     type = "item",
     name = "iron-plate",
     amount = 3,
    },
    {
     type = "item",
     name = "iron-stick",
     amount = 4,
    },
    {
     type = "item",
     name = "copper-cable",
     amount = 5,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 4,
    },
   },
   results = {
    {
     type = "item",
     name = "programmable-speaker",
     amount = 1,
    },
   },
  },
  ["poison-capsule"] = {
   type = "recipe",
   name = "poison-capsule",
   enabled = false,
   energy_required = 8,
   ingredients = {
    {
     type = "item",
     name = "steel-plate",
     amount = 3,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 3,
    },
    {
     type = "item",
     name = "coal",
     amount = 10,
    },
   },
   results = {
    {
     type = "item",
     name = "poison-capsule",
     amount = 1,
    },
   },
  },
  ["slowdown-capsule"] = {
   type = "recipe",
   name = "slowdown-capsule",
   enabled = false,
   energy_required = 8,
   ingredients = {
    {
     type = "item",
     name = "steel-plate",
     amount = 2,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 2,
    },
    {
     type = "item",
     name = "coal",
     amount = 5,
    },
   },
   results = {
    {
     type = "item",
     name = "slowdown-capsule",
     amount = 1,
    },
   },
  },
  ["cluster-grenade"] = {
   type = "recipe",
   name = "cluster-grenade",
   enabled = false,
   energy_required = 8,
   ingredients = {
    {
     type = "item",
     name = "grenade",
     amount = 7,
    },
    {
     type = "item",
     name = "explosives",
     amount = 5,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 5,
    },
   },
   results = {
    {
     type = "item",
     name = "cluster-grenade",
     amount = 1,
    },
   },
  },
  ["defender-capsule"] = {
   type = "recipe",
   name = "defender-capsule",
   enabled = false,
   energy_required = 8,
   ingredients = {
    {
     type = "item",
     name = "piercing-rounds-magazine",
     amount = 3,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 3,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 3,
    },
   },
   results = {
    {
     type = "item",
     name = "defender-capsule",
     amount = 1,
    },
   },
  },
  ["distractor-capsule"] = {
   type = "recipe",
   name = "distractor-capsule",
   enabled = false,
   energy_required = 15,
   ingredients = {
    {
     type = "item",
     name = "defender-capsule",
     amount = 4,
    },
    {
     type = "item",
     name = "advanced-circuit",
     amount = 3,
    },
   },
   results = {
    {
     type = "item",
     name = "distractor-capsule",
     amount = 1,
    },
   },
  },
  ["destroyer-capsule"] = {
   type = "recipe",
   name = "destroyer-capsule",
   enabled = false,
   energy_required = 15,
   ingredients = {
    {
     type = "item",
     name = "distractor-capsule",
     amount = 4,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 4,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "destroyer-capsule",
     amount = 1,
    },
   },
  },
  ["cliff-explosives"] = {
   type = "recipe",
   name = "cliff-explosives",
   enabled = false,
   energy_required = 8,
   ingredients = {
    {
     type = "item",
     name = "explosives",
     amount = 10,
    },
    {
     type = "item",
     name = "calcite",
     amount = 10,
    },
    {
     type = "item",
     name = "grenade",
     amount = 1,
    },
    {
     type = "item",
     name = "barrel",
     amount = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "cliff-explosives",
     amount = 1,
    },
   },
  },
  ["uranium-rounds-magazine"] = {
   type = "recipe",
   name = "uranium-rounds-magazine",
   enabled = false,
   energy_required = 10,
   ingredients = {
    {
     type = "item",
     name = "piercing-rounds-magazine",
     amount = 1,
    },
    {
     type = "item",
     name = "uranium-238",
     amount = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "uranium-rounds-magazine",
     amount = 1,
    },
   },
  },
  rocket = {
   type = "recipe",
   name = "rocket",
   enabled = false,
   energy_required = 4,
   ingredients = {
    {
     type = "item",
     name = "explosives",
     amount = 1,
    },
    {
     type = "item",
     name = "iron-plate",
     amount = 2,
    },
   },
   results = {
    {
     type = "item",
     name = "rocket",
     amount = 1,
    },
   },
  },
  ["explosive-rocket"] = {
   type = "recipe",
   name = "explosive-rocket",
   enabled = false,
   energy_required = 8,
   ingredients = {
    {
     type = "item",
     name = "rocket",
     amount = 1,
    },
    {
     type = "item",
     name = "explosives",
     amount = 2,
    },
   },
   results = {
    {
     type = "item",
     name = "explosive-rocket",
     amount = 1,
    },
   },
  },
  ["atomic-bomb"] = {
   type = "recipe",
   name = "atomic-bomb",
   enabled = false,
   energy_required = 50,
   ingredients = {
    {
     type = "item",
     name = "processing-unit",
     amount = 10,
    },
    {
     type = "item",
     name = "explosives",
     amount = 10,
    },
    {
     type = "item",
     name = "uranium-235",
     amount = 100,
    },
   },
   results = {
    {
     type = "item",
     name = "atomic-bomb",
     amount = 1,
    },
   },
  },
  ["piercing-shotgun-shell"] = {
   type = "recipe",
   name = "piercing-shotgun-shell",
   enabled = false,
   energy_required = 8,
   ingredients = {
    {
     type = "item",
     name = "shotgun-shell",
     amount = 2,
    },
    {
     type = "item",
     name = "copper-plate",
     amount = 2,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "piercing-shotgun-shell",
     amount = 2,
    },
   },
  },
  ["cannon-shell"] = {
   type = "recipe",
   name = "cannon-shell",
   enabled = false,
   energy_required = 8,
   ingredients = {
    {
     type = "item",
     name = "steel-plate",
     amount = 2,
    },
    {
     type = "item",
     name = "plastic-bar",
     amount = 2,
    },
    {
     type = "item",
     name = "explosives",
     amount = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "cannon-shell",
     amount = 1,
    },
   },
  },
  ["explosive-cannon-shell"] = {
   type = "recipe",
   name = "explosive-cannon-shell",
   enabled = false,
   energy_required = 8,
   ingredients = {
    {
     type = "item",
     name = "steel-plate",
     amount = 2,
    },
    {
     type = "item",
     name = "plastic-bar",
     amount = 2,
    },
    {
     type = "item",
     name = "explosives",
     amount = 2,
    },
   },
   results = {
    {
     type = "item",
     name = "explosive-cannon-shell",
     amount = 1,
    },
   },
  },
  ["uranium-cannon-shell"] = {
   type = "recipe",
   name = "uranium-cannon-shell",
   enabled = false,
   energy_required = 12,
   ingredients = {
    {
     type = "item",
     name = "cannon-shell",
     amount = 1,
    },
    {
     type = "item",
     name = "uranium-238",
     amount = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "uranium-cannon-shell",
     amount = 1,
    },
   },
  },
  ["explosive-uranium-cannon-shell"] = {
   type = "recipe",
   name = "explosive-uranium-cannon-shell",
   enabled = false,
   energy_required = 12,
   ingredients = {
    {
     type = "item",
     name = "explosive-cannon-shell",
     amount = 1,
    },
    {
     type = "item",
     name = "uranium-238",
     amount = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "explosive-uranium-cannon-shell",
     amount = 1,
    },
   },
  },
  ["artillery-shell"] = {
   type = "recipe",
   name = "artillery-shell",
   enabled = false,
   energy_required = 15,
   ingredients = {
    {
     type = "item",
     name = "radar",
     amount = 1,
    },
    {
     type = "item",
     name = "calcite",
     amount = 1,
    },
    {
     type = "item",
     name = "tungsten-plate",
     amount = 4,
    },
    {
     type = "item",
     name = "explosives",
     amount = 8,
    },
   },
   results = {
    {
     type = "item",
     name = "artillery-shell",
     amount = 1,
    },
   },
  },
  ["flamethrower-ammo"] = {
   type = "recipe",
   name = "flamethrower-ammo",
   categories = {
    "chemistry",
   },
   auto_recycle = false,
   enabled = false,
   energy_required = 6,
   ingredients = {
    {
     type = "item",
     name = "steel-plate",
     amount = 5,
    },
    {
     type = "fluid",
     name = "crude-oil",
     amount = 100,
    },
   },
   results = {
    {
     type = "item",
     name = "flamethrower-ammo",
     amount = 1,
    },
   },
   crafting_machine_tint = {
    primary = {
     r = 1,
     g = 0.735,
     b = 0.643,
     a = 1,
    },
    secondary = {
     r = 0.749,
     g = 0.557,
     b = 0.49000000000000005,
     a = 1,
    },
    tertiary = {
     r = 0.637,
     g = 0.637,
     b = 0.637,
     a = 1,
    },
    quaternary = {
     r = 0.283,
     g = 0.283,
     b = 0.283,
     a = 1,
    },
   },
  },
  ["express-transport-belt"] = {
   type = "recipe",
   name = "express-transport-belt",
   categories = {
    "crafting-with-fluid",
    "metallurgy",
   },
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 10,
    },
    {
     type = "item",
     name = "fast-transport-belt",
     amount = 1,
    },
    {
     type = "fluid",
     name = "lubricant",
     amount = 20,
    },
   },
   results = {
    {
     type = "item",
     name = "express-transport-belt",
     amount = 1,
    },
   },
  },
  ["assembling-machine-3"] = {
   type = "recipe",
   name = "assembling-machine-3",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "assembling-machine-2",
     amount = 2,
    },
    {
     type = "item",
     name = "speed-module",
     amount = 4,
    },
   },
   results = {
    {
     type = "item",
     name = "assembling-machine-3",
     amount = 1,
    },
   },
  },
  tank = {
   type = "recipe",
   name = "tank",
   enabled = false,
   energy_required = 5,
   ingredients = {
    {
     type = "item",
     name = "engine-unit",
     amount = 32,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 50,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 15,
    },
    {
     type = "item",
     name = "advanced-circuit",
     amount = 10,
    },
   },
   results = {
    {
     type = "item",
     name = "tank",
     amount = 1,
    },
   },
  },
  spidertron = {
   type = "recipe",
   name = "spidertron",
   enabled = false,
   energy_required = 10,
   ingredients = {
    {
     type = "item",
     name = "exoskeleton-equipment",
     amount = 4,
    },
    {
     type = "item",
     name = "fission-reactor-equipment",
     amount = 2,
    },
    {
     type = "item",
     name = "rocket-turret",
     amount = 1,
    },
    {
     type = "item",
     name = "radar",
     amount = 2,
    },
    {
     type = "item",
     name = "raw-fish",
     amount = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "spidertron",
     amount = 1,
    },
   },
  },
  ["fluid-wagon"] = {
   type = "recipe",
   name = "fluid-wagon",
   enabled = false,
   energy_required = 1.5,
   ingredients = {
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 10,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 16,
    },
    {
     type = "item",
     name = "pipe",
     amount = 8,
    },
    {
     type = "item",
     name = "storage-tank",
     amount = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "fluid-wagon",
     amount = 1,
    },
   },
  },
  ["artillery-wagon"] = {
   type = "recipe",
   name = "artillery-wagon",
   energy_required = 4,
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "engine-unit",
     amount = 60,
    },
    {
     type = "item",
     name = "tungsten-plate",
     amount = 60,
    },
    {
     type = "item",
     name = "refined-concrete",
     amount = 60,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 40,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 10,
    },
   },
   results = {
    {
     type = "item",
     name = "artillery-wagon",
     amount = 1,
    },
   },
  },
  ["modular-armor"] = {
   type = "recipe",
   name = "modular-armor",
   enabled = false,
   energy_required = 15,
   ingredients = {
    {
     type = "item",
     name = "advanced-circuit",
     amount = 30,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 50,
    },
   },
   results = {
    {
     type = "item",
     name = "modular-armor",
     amount = 1,
    },
   },
  },
  ["power-armor"] = {
   type = "recipe",
   name = "power-armor",
   enabled = false,
   energy_required = 20,
   ingredients = {
    {
     type = "item",
     name = "processing-unit",
     amount = 40,
    },
    {
     type = "item",
     name = "electric-engine-unit",
     amount = 20,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 40,
    },
   },
   results = {
    {
     type = "item",
     name = "power-armor",
     amount = 1,
    },
   },
   requester_paste_multiplier = 1,
  },
  ["power-armor-mk2"] = {
   type = "recipe",
   name = "power-armor-mk2",
   enabled = false,
   energy_required = 25,
   ingredients = {
    {
     type = "item",
     name = "efficiency-module",
     amount = 100,
    },
    {
     type = "item",
     name = "speed-module",
     amount = 100,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 60,
    },
    {
     type = "item",
     name = "electric-engine-unit",
     amount = 40,
    },
    {
     type = "item",
     name = "low-density-structure",
     amount = 30,
    },
   },
   results = {
    {
     type = "item",
     name = "power-armor-mk2",
     amount = 1,
    },
   },
   requester_paste_multiplier = 1,
  },
  flamethrower = {
   type = "recipe",
   name = "flamethrower",
   enabled = false,
   energy_required = 10,
   ingredients = {
    {
     type = "item",
     name = "steel-plate",
     amount = 5,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 10,
    },
   },
   results = {
    {
     type = "item",
     name = "flamethrower",
     amount = 1,
    },
   },
  },
  ["land-mine"] = {
   type = "recipe",
   name = "land-mine",
   enabled = false,
   energy_required = 5,
   ingredients = {
    {
     type = "item",
     name = "steel-plate",
     amount = 1,
    },
    {
     type = "item",
     name = "explosives",
     amount = 2,
    },
   },
   results = {
    {
     type = "item",
     name = "land-mine",
     amount = 4,
    },
   },
  },
  ["rocket-launcher"] = {
   type = "recipe",
   name = "rocket-launcher",
   enabled = false,
   energy_required = 10,
   ingredients = {
    {
     type = "item",
     name = "iron-plate",
     amount = 5,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 5,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 5,
    },
   },
   results = {
    {
     type = "item",
     name = "rocket-launcher",
     amount = 1,
    },
   },
  },
  ["combat-shotgun"] = {
   type = "recipe",
   name = "combat-shotgun",
   enabled = false,
   energy_required = 10,
   ingredients = {
    {
     type = "item",
     name = "steel-plate",
     amount = 15,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 5,
    },
    {
     type = "item",
     name = "copper-plate",
     amount = 10,
    },
    {
     type = "item",
     name = "wood",
     amount = 10,
    },
   },
   results = {
    {
     type = "item",
     name = "combat-shotgun",
     amount = 1,
    },
   },
  },
  ["chemical-science-pack"] = {
   type = "recipe",
   name = "chemical-science-pack",
   enabled = false,
   energy_required = 24,
   ingredients = {
    {
     type = "item",
     name = "engine-unit",
     amount = 2,
    },
    {
     type = "item",
     name = "advanced-circuit",
     amount = 3,
    },
    {
     type = "item",
     name = "sulfur",
     amount = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "chemical-science-pack",
     amount = 2,
    },
   },
   crafting_machine_tint = {
    primary = {
     r = 0,
     g = 0.8,
     b = 1,
     a = 1,
    },
    secondary = {
     r = 0,
     g = 0.8,
     b = 1,
     a = 1,
    },
   },
   allow_productivity = true,
  },
  ["military-science-pack"] = {
   type = "recipe",
   name = "military-science-pack",
   enabled = false,
   energy_required = 10,
   ingredients = {
    {
     type = "item",
     name = "piercing-rounds-magazine",
     amount = 1,
    },
    {
     type = "item",
     name = "grenade",
     amount = 1,
    },
    {
     type = "item",
     name = "stone-wall",
     amount = 2,
    },
   },
   results = {
    {
     type = "item",
     name = "military-science-pack",
     amount = 2,
    },
   },
   crafting_machine_tint = {
    primary = {
     r = 0.3,
     g = 0.3,
     b = 0.3,
     a = 1,
    },
    secondary = {
     r = 0.3,
     g = 0.3,
     b = 0.3,
     a = 1,
    },
   },
   allow_productivity = true,
  },
  ["production-science-pack"] = {
   type = "recipe",
   name = "production-science-pack",
   enabled = false,
   energy_required = 21,
   ingredients = {
    {
     type = "item",
     name = "electric-furnace",
     amount = 1,
    },
    {
     type = "item",
     name = "productivity-module",
     amount = 1,
    },
    {
     type = "item",
     name = "rail",
     amount = 30,
    },
   },
   results = {
    {
     type = "item",
     name = "production-science-pack",
     amount = 3,
    },
   },
   crafting_machine_tint = {
    primary = {
     r = 0.8,
     g = 0,
     b = 1,
     a = 1,
    },
    secondary = {
     r = 0.8,
     g = 0,
     b = 1,
     a = 1,
    },
   },
   allow_productivity = true,
  },
  ["utility-science-pack"] = {
   type = "recipe",
   name = "utility-science-pack",
   enabled = false,
   energy_required = 21,
   ingredients = {
    {
     type = "item",
     name = "low-density-structure",
     amount = 3,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 2,
    },
    {
     type = "item",
     name = "flying-robot-frame",
     amount = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "utility-science-pack",
     amount = 3,
    },
   },
   crafting_machine_tint = {
    primary = {
     r = 1,
     g = 0.8,
     b = 0,
     a = 1,
    },
    secondary = {
     r = 1,
     g = 0.8,
     b = 0,
     a = 1,
    },
   },
   allow_productivity = true,
  },
  ["express-underground-belt"] = {
   type = "recipe",
   name = "express-underground-belt",
   energy_required = 2,
   categories = {
    "crafting-with-fluid",
    "metallurgy",
   },
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 80,
    },
    {
     type = "item",
     name = "fast-underground-belt",
     amount = 2,
    },
    {
     type = "fluid",
     name = "lubricant",
     amount = 40,
    },
   },
   results = {
    {
     type = "item",
     name = "express-underground-belt",
     amount = 2,
    },
   },
  },
  ["fast-loader"] = {
   type = "recipe",
   name = "fast-loader",
   enabled = false,
   hidden = true,
   energy_required = 3,
   ingredients = {
    {
     type = "item",
     name = "fast-transport-belt",
     amount = 5,
    },
    {
     type = "item",
     name = "loader",
     amount = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "fast-loader",
     amount = 1,
    },
   },
  },
  ["express-loader"] = {
   type = "recipe",
   name = "express-loader",
   enabled = false,
   hidden = true,
   energy_required = 10,
   ingredients = {
    {
     type = "item",
     name = "express-transport-belt",
     amount = 5,
    },
    {
     type = "item",
     name = "fast-loader",
     amount = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "express-loader",
     amount = 1,
    },
   },
  },
  ["express-splitter"] = {
   type = "recipe",
   name = "express-splitter",
   categories = {
    "crafting-with-fluid",
    "metallurgy",
   },
   enabled = false,
   energy_required = 2,
   ingredients = {
    {
     type = "item",
     name = "fast-splitter",
     amount = 1,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 10,
    },
    {
     type = "item",
     name = "advanced-circuit",
     amount = 10,
    },
    {
     type = "fluid",
     name = "lubricant",
     amount = 80,
    },
   },
   results = {
    {
     type = "item",
     name = "express-splitter",
     amount = 1,
    },
   },
  },
  ["advanced-circuit"] = {
   type = "recipe",
   name = "advanced-circuit",
   enabled = false,
   energy_required = 6,
   ingredients = {
    {
     type = "item",
     name = "electronic-circuit",
     amount = 2,
    },
    {
     type = "item",
     name = "plastic-bar",
     amount = 2,
    },
    {
     type = "item",
     name = "copper-cable",
     amount = 4,
    },
   },
   results = {
    {
     type = "item",
     name = "advanced-circuit",
     amount = 1,
    },
   },
   allow_productivity = true,
   categories = {
    "crafting",
    "electromagnetics",
   },
  },
  ["processing-unit"] = {
   type = "recipe",
   name = "processing-unit",
   categories = {
    "crafting-with-fluid",
    "electromagnetics",
   },
   enabled = false,
   energy_required = 10,
   ingredients = {
    {
     type = "item",
     name = "electronic-circuit",
     amount = 20,
    },
    {
     type = "item",
     name = "advanced-circuit",
     amount = 2,
    },
    {
     type = "fluid",
     name = "sulfuric-acid",
     amount = 5,
    },
   },
   results = {
    {
     type = "item",
     name = "processing-unit",
     amount = 1,
    },
   },
   allow_productivity = true,
  },
  ["logistic-robot"] = {
   type = "recipe",
   name = "logistic-robot",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "flying-robot-frame",
     amount = 1,
    },
    {
     type = "item",
     name = "advanced-circuit",
     amount = 2,
    },
   },
   results = {
    {
     type = "item",
     name = "logistic-robot",
     amount = 1,
    },
   },
  },
  ["construction-robot"] = {
   type = "recipe",
   name = "construction-robot",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "flying-robot-frame",
     amount = 1,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 2,
    },
   },
   results = {
    {
     type = "item",
     name = "construction-robot",
     amount = 1,
    },
   },
  },
  ["passive-provider-chest"] = {
   type = "recipe",
   name = "passive-provider-chest",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "steel-chest",
     amount = 1,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 3,
    },
    {
     type = "item",
     name = "advanced-circuit",
     amount = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "passive-provider-chest",
     amount = 1,
    },
   },
  },
  ["active-provider-chest"] = {
   type = "recipe",
   name = "active-provider-chest",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "steel-chest",
     amount = 1,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 3,
    },
    {
     type = "item",
     name = "advanced-circuit",
     amount = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "active-provider-chest",
     amount = 1,
    },
   },
  },
  ["storage-chest"] = {
   type = "recipe",
   name = "storage-chest",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "steel-chest",
     amount = 1,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 3,
    },
    {
     type = "item",
     name = "advanced-circuit",
     amount = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "storage-chest",
     amount = 1,
    },
   },
  },
  ["buffer-chest"] = {
   type = "recipe",
   name = "buffer-chest",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "steel-chest",
     amount = 1,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 3,
    },
    {
     type = "item",
     name = "advanced-circuit",
     amount = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "buffer-chest",
     amount = 1,
    },
   },
  },
  ["requester-chest"] = {
   type = "recipe",
   name = "requester-chest",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "steel-chest",
     amount = 1,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 3,
    },
    {
     type = "item",
     name = "advanced-circuit",
     amount = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "requester-chest",
     amount = 1,
    },
   },
  },
  ["rocket-silo"] = {
   type = "recipe",
   name = "rocket-silo",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "steel-plate",
     amount = 1000,
    },
    {
     type = "item",
     name = "concrete",
     amount = 1000,
    },
    {
     type = "item",
     name = "pipe",
     amount = 100,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 200,
    },
    {
     type = "item",
     name = "electric-engine-unit",
     amount = 200,
    },
   },
   energy_required = 30,
   results = {
    {
     type = "item",
     name = "rocket-silo",
     amount = 1,
    },
   },
   requester_paste_multiplier = 1,
  },
  ["cargo-landing-pad"] = {
   type = "recipe",
   name = "cargo-landing-pad",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "concrete",
     amount = 200,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 25,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 10,
    },
   },
   energy_required = 30,
   results = {
    {
     type = "item",
     name = "cargo-landing-pad",
     amount = 1,
    },
   },
  },
  roboport = {
   type = "recipe",
   name = "roboport",
   enabled = false,
   energy_required = 5,
   ingredients = {
    {
     type = "item",
     name = "steel-plate",
     amount = 45,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 45,
    },
    {
     type = "item",
     name = "advanced-circuit",
     amount = 45,
    },
   },
   results = {
    {
     type = "item",
     name = "roboport",
     amount = 1,
    },
   },
  },
  substation = {
   type = "recipe",
   name = "substation",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "steel-plate",
     amount = 10,
    },
    {
     type = "item",
     name = "advanced-circuit",
     amount = 5,
    },
    {
     type = "item",
     name = "copper-cable",
     amount = 6,
    },
   },
   results = {
    {
     type = "item",
     name = "substation",
     amount = 1,
    },
   },
   categories = {
    "crafting",
    "electromagnetics",
   },
  },
  accumulator = {
   type = "recipe",
   name = "accumulator",
   energy_required = 10,
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "iron-plate",
     amount = 2,
    },
    {
     type = "item",
     name = "battery",
     amount = 5,
    },
   },
   results = {
    {
     type = "item",
     name = "accumulator",
     amount = 1,
    },
   },
   categories = {
    "crafting",
    "electromagnetics",
   },
  },
  ["electric-furnace"] = {
   type = "recipe",
   name = "electric-furnace",
   ingredients = {
    {
     type = "item",
     name = "steel-plate",
     amount = 10,
    },
    {
     type = "item",
     name = "advanced-circuit",
     amount = 5,
    },
    {
     type = "item",
     name = "stone-brick",
     amount = 10,
    },
   },
   results = {
    {
     type = "item",
     name = "electric-furnace",
     amount = 1,
    },
   },
   energy_required = 5,
   enabled = false,
  },
  beacon = {
   type = "recipe",
   name = "beacon",
   enabled = false,
   energy_required = 15,
   ingredients = {
    {
     type = "item",
     name = "electronic-circuit",
     amount = 20,
    },
    {
     type = "item",
     name = "advanced-circuit",
     amount = 20,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 10,
    },
    {
     type = "item",
     name = "copper-cable",
     amount = 10,
    },
   },
   results = {
    {
     type = "item",
     name = "beacon",
     amount = 1,
    },
   },
   categories = {
    "crafting",
    "electromagnetics",
   },
  },
  pumpjack = {
   type = "recipe",
   name = "pumpjack",
   energy_required = 5,
   ingredients = {
    {
     type = "item",
     name = "steel-plate",
     amount = 5,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 10,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 5,
    },
    {
     type = "item",
     name = "pipe",
     amount = 10,
    },
   },
   results = {
    {
     type = "item",
     name = "pumpjack",
     amount = 1,
    },
   },
   enabled = false,
  },
  ["oil-refinery"] = {
   type = "recipe",
   name = "oil-refinery",
   energy_required = 8,
   ingredients = {
    {
     type = "item",
     name = "steel-plate",
     amount = 15,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 10,
    },
    {
     type = "item",
     name = "stone-brick",
     amount = 10,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 10,
    },
    {
     type = "item",
     name = "pipe",
     amount = 10,
    },
   },
   results = {
    {
     type = "item",
     name = "oil-refinery",
     amount = 1,
    },
   },
   enabled = false,
  },
  ["electric-engine-unit"] = {
   type = "recipe",
   name = "electric-engine-unit",
   categories = {
    "crafting-with-fluid",
   },
   energy_required = 10,
   ingredients = {
    {
     type = "item",
     name = "engine-unit",
     amount = 1,
    },
    {
     type = "fluid",
     name = "lubricant",
     amount = 15,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 2,
    },
   },
   results = {
    {
     type = "item",
     name = "electric-engine-unit",
     amount = 1,
    },
   },
   enabled = false,
   allow_productivity = true,
  },
  ["flying-robot-frame"] = {
   type = "recipe",
   name = "flying-robot-frame",
   energy_required = 20,
   ingredients = {
    {
     type = "item",
     name = "electric-engine-unit",
     amount = 1,
    },
    {
     type = "item",
     name = "battery",
     amount = 2,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 1,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 3,
    },
   },
   results = {
    {
     type = "item",
     name = "flying-robot-frame",
     amount = 1,
    },
   },
   enabled = false,
   allow_productivity = true,
  },
  explosives = {
   type = "recipe",
   name = "explosives",
   categories = {
    "chemistry",
    "cryogenics",
   },
   crafting_machine_tint = {
    primary = {
     r = 0.968,
     g = 0.381,
     b = 0.259,
     a = 1,
    },
    secondary = {
     r = 0.892,
     g = 0.664,
     b = 0.534,
     a = 1,
    },
    tertiary = {
     r = 1,
     g = 0.978,
     b = 0.513,
     a = 1,
    },
    quaternary = {
     r = 0.21000000000000002,
     g = 0.17,
     b = 0.013000000000000001,
     a = 1,
    },
   },
   energy_required = 4,
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "sulfur",
     amount = 1,
    },
    {
     type = "item",
     name = "coal",
     amount = 1,
    },
    {
     type = "fluid",
     name = "water",
     amount = 10,
    },
   },
   results = {
    {
     type = "item",
     name = "explosives",
     amount = 2,
    },
   },
   allow_productivity = true,
   auto_recycle = false,
  },
  battery = {
   type = "recipe",
   name = "battery",
   categories = {
    "chemistry",
    "cryogenics",
   },
   energy_required = 4,
   enabled = false,
   ingredients = {
    {
     type = "fluid",
     name = "sulfuric-acid",
     amount = 20,
    },
    {
     type = "item",
     name = "iron-plate",
     amount = 1,
    },
    {
     type = "item",
     name = "copper-plate",
     amount = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "battery",
     amount = 1,
    },
   },
   crafting_machine_tint = {
    primary = {
     r = 0.9650000000000001,
     g = 0.48200000000000004,
     b = 0.338,
     a = 1,
    },
    secondary = {
     r = 0.8309999999999998,
     g = 0.56,
     b = 0.22200000000000003,
     a = 1,
    },
    tertiary = {
     r = 0.728,
     g = 0.818,
     b = 0.44299999999999995,
     a = 1,
    },
    quaternary = {
     r = 0.9389999999999998,
     g = 0.763,
     b = 0.191,
     a = 1,
    },
   },
   allow_productivity = true,
   auto_recycle = true,
  },
  ["storage-tank"] = {
   type = "recipe",
   name = "storage-tank",
   energy_required = 3,
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "iron-plate",
     amount = 20,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 5,
    },
   },
   results = {
    {
     type = "item",
     name = "storage-tank",
     amount = 1,
    },
   },
  },
  pump = {
   type = "recipe",
   name = "pump",
   energy_required = 2,
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "engine-unit",
     amount = 1,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 1,
    },
    {
     type = "item",
     name = "pipe",
     amount = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "pump",
     amount = 1,
    },
   },
  },
  ["chemical-plant"] = {
   type = "recipe",
   name = "chemical-plant",
   energy_required = 5,
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "steel-plate",
     amount = 5,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 5,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 5,
    },
    {
     type = "item",
     name = "pipe",
     amount = 5,
    },
   },
   results = {
    {
     type = "item",
     name = "chemical-plant",
     amount = 1,
    },
   },
  },
  ["low-density-structure"] = {
   type = "recipe",
   name = "low-density-structure",
   categories = {
    "crafting",
   },
   energy_required = 15,
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "steel-plate",
     amount = 2,
    },
    {
     type = "item",
     name = "copper-plate",
     amount = 20,
    },
    {
     type = "item",
     name = "plastic-bar",
     amount = 5,
    },
   },
   results = {
    {
     type = "item",
     name = "low-density-structure",
     amount = 1,
    },
   },
   allow_productivity = true,
  },
  ["rocket-fuel"] = {
   type = "recipe",
   name = "rocket-fuel",
   energy_required = 15,
   enabled = false,
   categories = {
    "crafting-with-fluid",
    "organic",
   },
   ingredients = {
    {
     type = "item",
     name = "solid-fuel",
     amount = 10,
    },
    {
     type = "fluid",
     name = "light-oil",
     amount = 10,
    },
   },
   results = {
    {
     type = "item",
     name = "rocket-fuel",
     amount = 1,
    },
   },
   crafting_machine_tint = {
    primary = {
     r = 1,
     g = 0.7,
     b = 0,
     a = 1,
    },
    secondary = {
     r = 1,
     g = 0.7,
     b = 0,
     a = 1,
    },
   },
   allow_productivity = true,
  },
  ["rocket-part"] = {
   type = "recipe",
   name = "rocket-part",
   energy_required = 3,
   enabled = false,
   hide_from_player_crafting = true,
   auto_recycle = false,
   categories = {
    "rocket-building",
   },
   ingredients = {
    {
     type = "item",
     name = "processing-unit",
     amount = 1,
    },
    {
     type = "item",
     name = "low-density-structure",
     amount = 1,
    },
    {
     type = "item",
     name = "rocket-fuel",
     amount = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "rocket-part",
     amount = 1,
    },
   },
   allow_productivity = true,
  },
  ["nuclear-reactor"] = {
   type = "recipe",
   name = "nuclear-reactor",
   energy_required = 8,
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "concrete",
     amount = 500,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 500,
    },
    {
     type = "item",
     name = "advanced-circuit",
     amount = 500,
    },
    {
     type = "item",
     name = "copper-plate",
     amount = 500,
    },
   },
   results = {
    {
     type = "item",
     name = "nuclear-reactor",
     amount = 1,
    },
   },
   requester_paste_multiplier = 1,
  },
  centrifuge = {
   type = "recipe",
   name = "centrifuge",
   energy_required = 4,
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "concrete",
     amount = 100,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 50,
    },
    {
     type = "item",
     name = "advanced-circuit",
     amount = 100,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 100,
    },
   },
   results = {
    {
     type = "item",
     name = "centrifuge",
     amount = 1,
    },
   },
   requester_paste_multiplier = 10,
  },
  ["uranium-processing"] = {
   type = "recipe",
   name = "uranium-processing",
   energy_required = 12,
   enabled = false,
   auto_recycle = false,
   categories = {
    "centrifuging",
   },
   ingredients = {
    {
     type = "item",
     name = "uranium-ore",
     amount = 10,
    },
   },
   icon = "__base__/graphics/icons/uranium-processing.png",
   subgroup = "uranium-processing",
   order = "a[uranium-processing]-a[uranium-processing]",
   results = {
    {
     type = "item",
     name = "uranium-235",
     shared_probability = {
      min = 0,
      max = 0.007000000000000001,
     },
     amount = 1,
    },
    {
     type = "item",
     name = "uranium-238",
     shared_probability = {
      min = 0.007000000000000001,
      max = 1,
     },
     amount = 1,
    },
   },
   allow_productivity = true,
  },
  ["kovarex-enrichment-process"] = {
   type = "recipe",
   name = "kovarex-enrichment-process",
   energy_required = 60,
   enabled = false,
   auto_recycle = false,
   categories = {
    "centrifuging",
   },
   icon = "__base__/graphics/icons/kovarex-enrichment-process.png",
   subgroup = "uranium-processing",
   order = "b[uranium-products]-c[kovarex-enrichment-process]",
   ingredients = {
    {
     type = "item",
     name = "uranium-235",
     amount = 40,
     ignored_by_stats = 40,
    },
    {
     type = "item",
     name = "uranium-238",
     amount = 5,
     ignored_by_stats = 2,
    },
   },
   results = {
    {
     type = "item",
     name = "uranium-235",
     amount = 41,
     ignored_by_stats = 40,
     ignored_by_productivity = 40,
    },
    {
     type = "item",
     name = "uranium-238",
     amount = 2,
     ignored_by_stats = 2,
     ignored_by_productivity = 2,
    },
   },
   main_product = "",
   allow_decomposition = false,
   allow_productivity = true,
   allow_quality = false,
  },
  ["nuclear-fuel"] = {
   type = "recipe",
   name = "nuclear-fuel",
   energy_required = 90,
   enabled = false,
   categories = {
    "centrifuging",
   },
   subgroup = "uranium-processing",
   order = "b[uranium-products]-d[nuclear-fuel]",
   ingredients = {
    {
     type = "item",
     name = "uranium-235",
     amount = 1,
    },
    {
     type = "item",
     name = "rocket-fuel",
     amount = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "nuclear-fuel",
     amount = 1,
    },
   },
   allow_productivity = true,
  },
  ["nuclear-fuel-reprocessing"] = {
   type = "recipe",
   name = "nuclear-fuel-reprocessing",
   energy_required = 60,
   enabled = false,
   auto_recycle = false,
   categories = {
    "centrifuging",
   },
   ingredients = {
    {
     type = "item",
     name = "depleted-uranium-fuel-cell",
     amount = 5,
    },
   },
   icon = "__base__/graphics/icons/nuclear-fuel-reprocessing.png",
   subgroup = "uranium-processing",
   order = "b[uranium-products]-b[nuclear-fuel-reprocessing]",
   main_product = "",
   results = {
    {
     type = "item",
     name = "uranium-238",
     amount = 3,
    },
   },
   allow_decomposition = false,
   allow_productivity = true,
  },
  ["uranium-fuel-cell"] = {
   type = "recipe",
   name = "uranium-fuel-cell",
   energy_required = 10,
   enabled = false,
   auto_recycle = false,
   ingredients = {
    {
     type = "item",
     name = "iron-plate",
     amount = 10,
    },
    {
     type = "item",
     name = "uranium-235",
     amount = 1,
    },
    {
     type = "item",
     name = "uranium-238",
     amount = 19,
    },
   },
   results = {
    {
     type = "item",
     name = "uranium-fuel-cell",
     amount = 10,
    },
   },
   subgroup = "uranium-processing",
   allow_productivity = true,
  },
  ["heat-exchanger"] = {
   type = "recipe",
   name = "heat-exchanger",
   energy_required = 3,
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "steel-plate",
     amount = 10,
    },
    {
     type = "item",
     name = "copper-plate",
     amount = 100,
    },
    {
     type = "item",
     name = "pipe",
     amount = 10,
    },
   },
   results = {
    {
     type = "item",
     name = "heat-exchanger",
     amount = 1,
    },
   },
  },
  ["heat-pipe"] = {
   type = "recipe",
   name = "heat-pipe",
   energy_required = 1,
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "steel-plate",
     amount = 10,
    },
    {
     type = "item",
     name = "copper-plate",
     amount = 20,
    },
   },
   results = {
    {
     type = "item",
     name = "heat-pipe",
     amount = 1,
    },
   },
  },
  ["steam-turbine"] = {
   type = "recipe",
   name = "steam-turbine",
   enabled = false,
   energy_required = 3,
   ingredients = {
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 50,
    },
    {
     type = "item",
     name = "copper-plate",
     amount = 50,
    },
    {
     type = "item",
     name = "pipe",
     amount = 20,
    },
   },
   results = {
    {
     type = "item",
     name = "steam-turbine",
     amount = 1,
    },
   },
  },
  ["rail-support"] = {
   type = "recipe",
   name = "rail-support",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "refined-concrete",
     amount = 20,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 10,
    },
   },
   results = {
    {
     type = "item",
     name = "rail-support",
     amount = 1,
    },
   },
  },
  ["rail-ramp"] = {
   type = "recipe",
   name = "rail-ramp",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "refined-concrete",
     amount = 100,
    },
    {
     type = "item",
     name = "rail",
     amount = 8,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 10,
    },
   },
   results = {
    {
     type = "item",
     name = "rail-ramp",
     amount = 1,
    },
   },
  },
  recycler = {
   type = "recipe",
   name = "recycler",
   ingredients = {
    {
     type = "item",
     name = "processing-unit",
     amount = 6,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 20,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 40,
    },
    {
     type = "item",
     name = "concrete",
     amount = 20,
    },
   },
   results = {
    {
     type = "item",
     name = "recycler",
     amount = 1,
    },
   },
   energy_required = 3,
   enabled = false,
   surface_conditions = {
    {
     property = "magnetic-field",
     min = 99,
     max = 99,
    },
   },
  },
  ["simple-coal-liquefaction"] = {
   type = "recipe",
   name = "simple-coal-liquefaction",
   categories = {
    "oil-processing",
   },
   enabled = false,
   energy_required = 5,
   ingredients = {
    {
     type = "item",
     name = "coal",
     amount = 10,
    },
    {
     type = "item",
     name = "calcite",
     amount = 2,
    },
    {
     type = "fluid",
     name = "sulfuric-acid",
     amount = 25,
    },
   },
   results = {
    {
     type = "fluid",
     name = "heavy-oil",
     amount = 50,
     fluidbox_index = 1,
    },
   },
   allow_productivity = true,
   icon = "__space-age__/graphics/icons/fluid/simple-coal-liquefaction.png",
   subgroup = "fluid-recipes",
   order = "a[oil-processing]-c[coal-liquefaction]",
   allow_decomposition = false,
   crafting_machine_tint = {
    primary = {
     r = 0.469,
     g = 0.461,
     b = 0.26,
     a = 1,
    },
   },
  },
  ["yumako-processing"] = {
   type = "recipe",
   name = "yumako-processing",
   icon = "__space-age__/graphics/icons/yumako-processing.png",
   categories = {
    "organic",
    "crafting",
   },
   subgroup = "agriculture-processes",
   order = "a[seeds]-a[yumako-processing]",
   enabled = false,
   allow_productivity = true,
   energy_required = 1,
   ingredients = {
    {
     type = "item",
     name = "yumako",
     amount = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "yumako-seed",
     amount = 1,
     independent_probability = 0.02,
    },
    {
     type = "item",
     name = "yumako-mash",
     amount = 2,
    },
   },
   crafting_machine_tint = {
    primary = {
     r = 0.976,
     g = 0.006,
     b = 0.31,
     a = 1,
    },
    secondary = {
     r = 0.805,
     g = 0.701,
     b = 0.293,
     a = 1,
    },
   },
  },
  ["jellynut-processing"] = {
   type = "recipe",
   name = "jellynut-processing",
   icon = "__space-age__/graphics/icons/jellynut-processing.png",
   categories = {
    "organic",
    "crafting",
   },
   subgroup = "agriculture-processes",
   order = "a[seeds]-b[jellynut-processing]",
   enabled = false,
   allow_productivity = true,
   energy_required = 1,
   ingredients = {
    {
     type = "item",
     name = "jellynut",
     amount = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "jellynut-seed",
     amount = 1,
     independent_probability = 0.02,
    },
    {
     type = "item",
     name = "jelly",
     amount = 4,
    },
   },
   crafting_machine_tint = {
    primary = {
     r = 0.4050000000000001,
     g = 0.701,
     b = 0.693,
     a = 1,
    },
    secondary = {
     r = 0.876,
     g = 0.406,
     b = 0.71,
     a = 1,
    },
   },
  },
  ["copper-bacteria"] = {
   type = "recipe",
   name = "copper-bacteria",
   icon = "__space-age__/graphics/icons/copper-bacteria.png",
   categories = {
    "organic",
    "crafting",
   },
   surface_conditions = {
    {
     property = "pressure",
     min = 2000,
     max = 2000,
    },
   },
   subgroup = "agriculture-processes",
   order = "b[agriculture]-d[bacteria]-c[copper-bacteria]",
   enabled = false,
   allow_productivity = true,
   energy_required = 1,
   ingredients = {
    {
     type = "item",
     name = "yumako-mash",
     amount = 3,
    },
   },
   results = {
    {
     type = "item",
     name = "copper-bacteria",
     amount = 1,
     independent_probability = 0.1,
    },
    {
     type = "item",
     name = "spoilage",
     amount = 1,
    },
   },
   main_product = "copper-bacteria",
   crafting_machine_tint = {
    primary = {
     r = 1,
     g = 0.457,
     b = 0,
     a = 1,
    },
    secondary = {
     r = 1,
     g = 0.196,
     b = 0,
     a = 1,
    },
   },
  },
  ["copper-bacteria-cultivation"] = {
   type = "recipe",
   name = "copper-bacteria-cultivation",
   icon = "__space-age__/graphics/icons/copper-bacteria-cultivation.png",
   categories = {
    "organic",
   },
   auto_recycle = false,
   surface_conditions = {
    {
     property = "pressure",
     min = 2000,
     max = 2000,
    },
   },
   subgroup = "agriculture-processes",
   order = "b[agriculture]-d[bacteria]-d[copper-bacteria-cultivation]",
   enabled = false,
   allow_productivity = true,
   energy_required = 4,
   ingredients = {
    {
     type = "item",
     name = "copper-bacteria",
     amount = 1,
    },
    {
     type = "item",
     name = "bioflux",
     amount = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "copper-bacteria",
     amount = 4,
     reset_freshness_on_craft = true,
    },
   },
   crafting_machine_tint = {
    primary = {
     r = 1,
     g = 0.457,
     b = 0,
     a = 1,
    },
    secondary = {
     r = 1,
     g = 0.196,
     b = 0,
     a = 1,
    },
   },
  },
  ["iron-bacteria"] = {
   type = "recipe",
   name = "iron-bacteria",
   icon = "__space-age__/graphics/icons/iron-bacteria.png",
   categories = {
    "organic",
    "crafting",
   },
   surface_conditions = {
    {
     property = "pressure",
     min = 2000,
     max = 2000,
    },
   },
   subgroup = "agriculture-processes",
   order = "b[agriculture]-d[bacteria]-a[iron-bacteria]",
   enabled = false,
   allow_productivity = true,
   energy_required = 1,
   ingredients = {
    {
     type = "item",
     name = "jelly",
     amount = 6,
    },
   },
   results = {
    {
     type = "item",
     name = "iron-bacteria",
     amount = 1,
     independent_probability = 0.1,
    },
    {
     type = "item",
     name = "spoilage",
     amount = 4,
    },
   },
   main_product = "iron-bacteria",
   crafting_machine_tint = {
    primary = {
     r = 0,
     g = 0.5,
     b = 1,
     a = 1,
    },
    secondary = {
     r = 0.095,
     g = 0.41200000000000003,
     b = 0.8219999999999998,
     a = 1,
    },
   },
  },
  ["iron-bacteria-cultivation"] = {
   type = "recipe",
   name = "iron-bacteria-cultivation",
   icon = "__space-age__/graphics/icons/iron-bacteria-cultivation.png",
   categories = {
    "organic",
   },
   auto_recycle = false,
   surface_conditions = {
    {
     property = "pressure",
     min = 2000,
     max = 2000,
    },
   },
   subgroup = "agriculture-processes",
   order = "b[agriculture]-d[bacteria]-b[iron-bacteria-cultivation]",
   enabled = false,
   allow_productivity = true,
   energy_required = 4,
   ingredients = {
    {
     type = "item",
     name = "iron-bacteria",
     amount = 1,
    },
    {
     type = "item",
     name = "bioflux",
     amount = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "iron-bacteria",
     amount = 4,
     reset_freshness_on_craft = true,
    },
   },
   crafting_machine_tint = {
    primary = {
     r = 0,
     g = 0.5,
     b = 1,
     a = 1,
    },
    secondary = {
     r = 0.095,
     g = 0.41200000000000003,
     b = 0.8219999999999998,
     a = 1,
    },
   },
  },
  ["artificial-yumako-soil"] = {
   type = "recipe",
   name = "artificial-yumako-soil",
   icon = "__space-age__/graphics/icons/artificial-yumako-soil.png",
   categories = {
    "crafting",
   },
   surface_conditions = {
    {
     property = "pressure",
     min = 2000,
     max = 2000,
    },
   },
   enabled = false,
   allow_productivity = true,
   energy_required = 2,
   ingredients = {
    {
     type = "item",
     name = "yumako-seed",
     amount = 2,
    },
    {
     type = "item",
     name = "nutrients",
     amount = 50,
    },
    {
     type = "item",
     name = "landfill",
     amount = 5,
    },
   },
   results = {
    {
     type = "item",
     name = "artificial-yumako-soil",
     amount = 10,
    },
   },
  },
  ["overgrowth-yumako-soil"] = {
   type = "recipe",
   name = "overgrowth-yumako-soil",
   icon = "__space-age__/graphics/icons/overgrowth-yumako-soil.png",
   categories = {
    "crafting-with-fluid",
   },
   surface_conditions = {
    {
     property = "pressure",
     min = 2000,
     max = 2000,
    },
   },
   enabled = false,
   allow_productivity = true,
   energy_required = 10,
   ingredients = {
    {
     type = "item",
     name = "artificial-yumako-soil",
     amount = 2,
    },
    {
     type = "item",
     name = "yumako-seed",
     amount = 5,
    },
    {
     type = "item",
     name = "biter-egg",
     amount = 10,
    },
    {
     type = "item",
     name = "spoilage",
     amount = 50,
    },
    {
     type = "fluid",
     name = "water",
     amount = 100,
    },
   },
   results = {
    {
     type = "item",
     name = "overgrowth-yumako-soil",
     amount = 1,
    },
   },
  },
  ["artificial-jellynut-soil"] = {
   type = "recipe",
   name = "artificial-jellynut-soil",
   icon = "__space-age__/graphics/icons/artificial-jellynut-soil.png",
   categories = {
    "crafting",
   },
   surface_conditions = {
    {
     property = "pressure",
     min = 2000,
     max = 2000,
    },
   },
   enabled = false,
   allow_productivity = true,
   energy_required = 2,
   ingredients = {
    {
     type = "item",
     name = "jellynut-seed",
     amount = 2,
    },
    {
     type = "item",
     name = "nutrients",
     amount = 50,
    },
    {
     type = "item",
     name = "landfill",
     amount = 5,
    },
   },
   results = {
    {
     type = "item",
     name = "artificial-jellynut-soil",
     amount = 10,
    },
   },
  },
  ["overgrowth-jellynut-soil"] = {
   type = "recipe",
   name = "overgrowth-jellynut-soil",
   icon = "__space-age__/graphics/icons/overgrowth-jellynut-soil.png",
   categories = {
    "crafting-with-fluid",
   },
   surface_conditions = {
    {
     property = "pressure",
     min = 2000,
     max = 2000,
    },
   },
   enabled = false,
   allow_productivity = true,
   energy_required = 10,
   ingredients = {
    {
     type = "item",
     name = "artificial-jellynut-soil",
     amount = 2,
    },
    {
     type = "item",
     name = "jellynut-seed",
     amount = 5,
    },
    {
     type = "item",
     name = "biter-egg",
     amount = 10,
    },
    {
     type = "item",
     name = "spoilage",
     amount = 50,
    },
    {
     type = "fluid",
     name = "water",
     amount = 100,
    },
   },
   results = {
    {
     type = "item",
     name = "overgrowth-jellynut-soil",
     amount = 1,
    },
   },
  },
  ["nutrients-from-spoilage"] = {
   type = "recipe",
   name = "nutrients-from-spoilage",
   icon = "__space-age__/graphics/icons/nutrients-from-spoilage.png",
   categories = {
    "organic",
    "crafting",
   },
   subgroup = "agriculture-processes",
   order = "c[nutrients]-c[nutrients-from-spoilage]",
   enabled = false,
   allow_productivity = true,
   energy_required = 2,
   ingredients = {
    {
     type = "item",
     name = "spoilage",
     amount = 10,
    },
   },
   results = {
    {
     type = "item",
     name = "nutrients",
     amount = 1,
     percent_spoiled = 0.5,
    },
   },
   crafting_machine_tint = {
    primary = {
     r = 0.8,
     g = 0.9,
     b = 1,
     a = 1,
    },
    secondary = {
     r = 0.5,
     g = 0.5,
     b = 0.8,
     a = 1,
    },
   },
  },
  ["nutrients-from-yumako-mash"] = {
   type = "recipe",
   name = "nutrients-from-yumako-mash",
   icon = "__space-age__/graphics/icons/nutrients-from-yumako-mash.png",
   categories = {
    "organic",
   },
   auto_recycle = false,
   subgroup = "agriculture-processes",
   enabled = false,
   allow_productivity = true,
   order = "c[nutrients]-d[nutrients-from-yumako-mash]",
   energy_required = 4,
   ingredients = {
    {
     type = "item",
     name = "yumako-mash",
     amount = 4,
    },
   },
   results = {
    {
     type = "item",
     name = "nutrients",
     amount = 6,
    },
   },
   crafting_machine_tint = {
    primary = {
     r = 0.8,
     g = 0.9,
     b = 1,
     a = 1,
    },
    secondary = {
     r = 0.8,
     g = 0.2,
     b = 0,
     a = 1,
    },
   },
  },
  ["nutrients-from-bioflux"] = {
   type = "recipe",
   name = "nutrients-from-bioflux",
   icon = "__space-age__/graphics/icons/nutrients-from-bioflux.png",
   categories = {
    "organic",
   },
   auto_recycle = false,
   subgroup = "agriculture-processes",
   enabled = false,
   allow_productivity = true,
   order = "c[nutrients]-e[nutrients-from-bioflux]",
   energy_required = 2,
   ingredients = {
    {
     type = "item",
     name = "bioflux",
     amount = 5,
    },
   },
   results = {
    {
     type = "item",
     name = "nutrients",
     amount = 40,
    },
   },
   crafting_machine_tint = {
    primary = {
     r = 0.8,
     g = 0.9,
     b = 1,
     a = 1,
    },
    secondary = {
     r = 0.9,
     g = 0.137,
     b = 0,
     a = 1,
    },
   },
  },
  ["pentapod-egg"] = {
   type = "recipe",
   name = "pentapod-egg",
   icon = "__space-age__/graphics/icons/pentapod-egg-3.png",
   categories = {
    "organic",
   },
   surface_conditions = {
    {
     property = "pressure",
     min = 2000,
     max = 2000,
    },
   },
   subgroup = "agriculture-processes",
   order = "d[organic-processing]-a[pentapod-egg]",
   auto_recycle = false,
   enabled = false,
   allow_productivity = true,
   hide_from_signal_gui = true,
   energy_required = 15,
   ingredients = {
    {
     type = "item",
     name = "pentapod-egg",
     amount = 1,
     ignored_by_stats = 1,
    },
    {
     type = "item",
     name = "nutrients",
     amount = 30,
    },
    {
     type = "fluid",
     name = "water",
     amount = 60,
    },
   },
   results = {
    {
     type = "item",
     name = "pentapod-egg",
     amount = 2,
     ignored_by_stats = 1,
     ignored_by_productivity = 1,
     reset_freshness_on_craft = true,
    },
   },
   crafting_machine_tint = {
    primary = {
     r = 45,
     g = 129,
     b = 86,
     a = 1,
    },
    secondary = {
     r = 122,
     g = 75,
     b = 156,
     a = 1,
    },
   },
  },
  ["rocket-fuel-from-jelly"] = {
   type = "recipe",
   name = "rocket-fuel-from-jelly",
   icon = "__space-age__/graphics/icons/rocket-fuel-from-jelly.png",
   categories = {
    "organic",
   },
   subgroup = "agriculture-products",
   order = "a[organic-products]-a[rocket-fuel-from-jelly]",
   auto_recycle = false,
   enabled = false,
   allow_productivity = true,
   energy_required = 10,
   ingredients = {
    {
     type = "fluid",
     name = "water",
     amount = 30,
    },
    {
     type = "item",
     name = "jelly",
     amount = 30,
    },
    {
     type = "item",
     name = "bioflux",
     amount = 2,
    },
   },
   results = {
    {
     type = "item",
     name = "rocket-fuel",
     amount = 1,
    },
   },
   crafting_machine_tint = {
    primary = {
     r = 151,
     g = 66,
     b = 0,
     a = 1,
    },
    secondary = {
     r = 0.3,
     g = 0.9,
     b = 0.3,
     a = 1,
    },
   },
  },
  bioflux = {
   type = "recipe",
   name = "bioflux",
   icon = "__space-age__/graphics/icons/bioflux.png",
   categories = {
    "organic",
   },
   subgroup = "agriculture-products",
   order = "a[organic-products]-g[bioflux]",
   auto_recycle = false,
   enabled = false,
   allow_productivity = true,
   energy_required = 6,
   ingredients = {
    {
     type = "item",
     name = "yumako-mash",
     amount = 15,
    },
    {
     type = "item",
     name = "jelly",
     amount = 12,
    },
   },
   results = {
    {
     type = "item",
     name = "bioflux",
     amount = 4,
    },
   },
   crafting_machine_tint = {
    primary = {
     r = 0.3,
     g = 0.9,
     b = 0.8,
     a = 1,
    },
    secondary = {
     r = 0.8,
     g = 0.5,
     b = 0.3,
     a = 1,
    },
   },
  },
  bioplastic = {
   type = "recipe",
   name = "bioplastic",
   icon = "__space-age__/graphics/icons/bioplastic.png",
   categories = {
    "organic",
   },
   subgroup = "agriculture-products",
   order = "a[organic-products]-c[bioplastic]",
   auto_recycle = false,
   enabled = false,
   allow_productivity = true,
   energy_required = 2,
   ingredients = {
    {
     type = "item",
     name = "bioflux",
     amount = 1,
    },
    {
     type = "item",
     name = "yumako-mash",
     amount = 4,
    },
   },
   results = {
    {
     type = "item",
     name = "plastic-bar",
     amount = 3,
    },
   },
   crafting_machine_tint = {
    primary = {
     r = 189,
     g = 31,
     b = 50,
     a = 1,
    },
    secondary = {
     r = 235,
     g = 83,
     b = 0,
     a = 1,
    },
   },
  },
  biosulfur = {
   type = "recipe",
   name = "biosulfur",
   icon = "__space-age__/graphics/icons/biosulfur.png",
   categories = {
    "organic",
   },
   subgroup = "agriculture-products",
   order = "a[organic-products]-d[biosulfur]",
   auto_recycle = false,
   enabled = false,
   allow_productivity = true,
   energy_required = 2,
   ingredients = {
    {
     type = "item",
     name = "spoilage",
     amount = 5,
    },
    {
     type = "item",
     name = "bioflux",
     amount = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "sulfur",
     amount = 2,
    },
   },
   crafting_machine_tint = {
    primary = {
     r = 193,
     g = 164,
     b = 0,
     a = 1,
    },
    secondary = {
     r = 0.693,
     g = 0.449,
     b = 0,
     a = 1,
    },
   },
  },
  biolubricant = {
   type = "recipe",
   name = "biolubricant",
   icon = "__space-age__/graphics/icons/fluid/biolubricant.png",
   categories = {
    "organic",
   },
   subgroup = "agriculture-products",
   order = "a[organic-products]-b[biolubricant]",
   auto_recycle = false,
   energy_required = 3,
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "jelly",
     amount = 60,
    },
   },
   results = {
    {
     type = "fluid",
     name = "lubricant",
     amount = 20,
    },
   },
   allow_productivity = true,
   crafting_machine_tint = {
    primary = {
     r = 0,
     g = 1,
     b = 0,
     a = 1,
    },
    secondary = {
     r = 0.3,
     g = 1,
     b = 0.3,
     a = 1,
    },
   },
  },
  ["carbon-fiber"] = {
   type = "recipe",
   name = "carbon-fiber",
   categories = {
    "organic",
   },
   subgroup = "agriculture-products",
   order = "a[organic-products]-h[carbon-fiber]",
   auto_recycle = false,
   energy_required = 5,
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "yumako-mash",
     amount = 10,
    },
    {
     type = "item",
     name = "carbon",
     amount = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "carbon-fiber",
     amount = 1,
    },
   },
   allow_productivity = true,
   crafting_machine_tint = {
    primary = {
     r = 9,
     g = 0,
     b = 220,
     a = 1,
    },
    secondary = {
     r = 0,
     g = 0,
     b = 0,
     a = 1,
    },
   },
  },
  ["toolbelt-equipment"] = {
   type = "recipe",
   name = "toolbelt-equipment",
   enabled = false,
   energy_required = 10,
   ingredients = {
    {
     type = "item",
     name = "advanced-circuit",
     amount = 3,
    },
    {
     type = "item",
     name = "carbon-fiber",
     amount = 10,
    },
   },
   results = {
    {
     type = "item",
     name = "toolbelt-equipment",
     amount = 1,
    },
   },
  },
  ["battery-mk3-equipment"] = {
   type = "recipe",
   name = "battery-mk3-equipment",
   enabled = false,
   energy_required = 10,
   ingredients = {
    {
     type = "item",
     name = "battery-mk2-equipment",
     amount = 5,
    },
    {
     type = "item",
     name = "supercapacitor",
     amount = 10,
    },
   },
   results = {
    {
     type = "item",
     name = "battery-mk3-equipment",
     amount = 1,
    },
   },
  },
  ["space-platform-foundation"] = {
   type = "recipe",
   name = "space-platform-foundation",
   energy_required = 10,
   enabled = false,
   categories = {
    "crafting",
   },
   ingredients = {
    {
     type = "item",
     name = "steel-plate",
     amount = 20,
    },
    {
     type = "item",
     name = "copper-cable",
     amount = 20,
    },
   },
   results = {
    {
     type = "item",
     name = "space-platform-foundation",
     amount = 1,
    },
   },
  },
  ["stack-inserter"] = {
   type = "recipe",
   name = "stack-inserter",
   enabled = false,
   energy_required = 0.5,
   ingredients = {
    {
     type = "item",
     name = "bulk-inserter",
     amount = 1,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 1,
    },
    {
     type = "item",
     name = "carbon-fiber",
     amount = 2,
    },
    {
     type = "item",
     name = "jelly",
     amount = 10,
    },
   },
   results = {
    {
     type = "item",
     name = "stack-inserter",
     amount = 1,
    },
   },
  },
  ["rocket-turret"] = {
   type = "recipe",
   name = "rocket-turret",
   enabled = false,
   energy_required = 10,
   ingredients = {
    {
     type = "item",
     name = "rocket-launcher",
     amount = 4,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 4,
    },
    {
     type = "item",
     name = "carbon-fiber",
     amount = 20,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 20,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 20,
    },
   },
   results = {
    {
     type = "item",
     name = "rocket-turret",
     amount = 1,
    },
   },
  },
  ["infinity-chest"] = {
   type = "recipe",
   name = "infinity-chest",
   energy_required = 0.5,
   enabled = false,
   hidden = true,
   ingredients = {
    {
     type = "item",
     name = "steel-chest",
     amount = 1,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 5,
    },
   },
   results = {
    {
     type = "item",
     name = "infinity-chest",
     amount = 1,
    },
   },
  },
  ["infinity-pipe"] = {
   type = "recipe",
   name = "infinity-pipe",
   energy_required = 0.5,
   hidden = true,
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "pipe",
     amount = 1,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 5,
    },
   },
   results = {
    {
     type = "item",
     name = "infinity-pipe",
     amount = 1,
    },
   },
  },
  ["heat-interface"] = {
   type = "recipe",
   name = "heat-interface",
   energy_required = 0.5,
   hidden = true,
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "heat-pipe",
     amount = 1,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 5,
    },
   },
   results = {
    {
     type = "item",
     name = "heat-interface",
     amount = 1,
    },
   },
  },
  ["space-platform-starter-pack"] = {
   type = "recipe",
   name = "space-platform-starter-pack",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "space-platform-foundation",
     amount = 60,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 20,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 20,
    },
   },
   energy_required = 60,
   results = {
    {
     type = "item",
     name = "space-platform-starter-pack",
     amount = 1,
    },
   },
  },
  ["cargo-bay"] = {
   type = "recipe",
   name = "cargo-bay",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "steel-plate",
     amount = 20,
    },
    {
     type = "item",
     name = "low-density-structure",
     amount = 20,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 5,
    },
   },
   energy_required = 10,
   results = {
    {
     type = "item",
     name = "cargo-bay",
     amount = 1,
    },
   },
  },
  ["landing-pad-unloading-bay"] = {
   type = "recipe",
   name = "landing-pad-unloading-bay",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "cargo-bay",
     amount = 1,
    },
    {
     type = "item",
     name = "steel-chest",
     amount = 4,
    },
    {
     type = "item",
     name = "electric-engine-unit",
     amount = 15,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 8,
    },
   },
   energy_required = 10,
   results = {
    {
     type = "item",
     name = "landing-pad-unloading-bay",
     amount = 1,
    },
   },
  },
  ["asteroid-collector"] = {
   type = "recipe",
   name = "asteroid-collector",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "low-density-structure",
     amount = 20,
    },
    {
     type = "item",
     name = "electric-engine-unit",
     amount = 8,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 5,
    },
   },
   energy_required = 10,
   results = {
    {
     type = "item",
     name = "asteroid-collector",
     amount = 1,
    },
   },
  },
  crusher = {
   type = "recipe",
   name = "crusher",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "low-density-structure",
     amount = 20,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 10,
    },
    {
     type = "item",
     name = "electric-engine-unit",
     amount = 10,
    },
   },
   energy_required = 10,
   results = {
    {
     type = "item",
     name = "crusher",
     amount = 1,
    },
   },
  },
  thruster = {
   type = "recipe",
   name = "thruster",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "steel-plate",
     amount = 10,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 10,
    },
    {
     type = "item",
     name = "electric-engine-unit",
     amount = 5,
    },
   },
   energy_required = 10,
   results = {
    {
     type = "item",
     name = "thruster",
     amount = 1,
    },
   },
  },
  ["space-science-pack"] = {
   type = "recipe",
   name = "space-science-pack",
   icon = "__base__/graphics/icons/space-science-pack.png",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "iron-plate",
     amount = 2,
    },
    {
     type = "item",
     name = "carbon",
     amount = 1,
    },
    {
     type = "item",
     name = "ice",
     amount = 1,
    },
   },
   surface_conditions = {
    {
     property = "gravity",
     min = 0,
     max = 0,
    },
   },
   energy_required = 15,
   results = {
    {
     type = "item",
     name = "space-science-pack",
     amount = 5,
    },
   },
   allow_productivity = true,
   main_product = "space-science-pack",
  },
  ["metallurgic-science-pack"] = {
   type = "recipe",
   name = "metallurgic-science-pack",
   categories = {
    "metallurgy",
   },
   surface_conditions = {
    {
     property = "pressure",
     min = 4000,
     max = 4000,
    },
   },
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "tungsten-carbide",
     amount = 3,
    },
    {
     type = "item",
     name = "tungsten-plate",
     amount = 2,
    },
    {
     type = "fluid",
     name = "molten-copper",
     amount = 200,
    },
   },
   energy_required = 10,
   results = {
    {
     type = "item",
     name = "metallurgic-science-pack",
     amount = 1,
    },
   },
   allow_productivity = true,
  },
  ["agricultural-science-pack"] = {
   type = "recipe",
   name = "agricultural-science-pack",
   categories = {
    "organic",
   },
   subgroup = "science-pack",
   surface_conditions = {
    {
     property = "pressure",
     min = 2000,
     max = 2000,
    },
   },
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "bioflux",
     amount = 1,
    },
    {
     type = "item",
     name = "pentapod-egg",
     amount = 1,
    },
   },
   energy_required = 4,
   results = {
    {
     type = "item",
     name = "agricultural-science-pack",
     amount = 1,
    },
   },
   allow_productivity = true,
   crafting_machine_tint = {
    primary = {
     0.95,
     1,
     0,
     1,
    },
    secondary = {
     255,
     233,
     163,
     1,
    },
   },
  },
  ["electromagnetic-science-pack"] = {
   type = "recipe",
   name = "electromagnetic-science-pack",
   categories = {
    "electromagnetics",
   },
   surface_conditions = {
    {
     property = "magnetic-field",
     min = 99,
     max = 99,
    },
   },
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "supercapacitor",
     amount = 1,
    },
    {
     type = "item",
     name = "accumulator",
     amount = 1,
    },
    {
     type = "fluid",
     name = "electrolyte",
     amount = 25,
    },
    {
     type = "fluid",
     name = "holmium-solution",
     amount = 25,
    },
   },
   energy_required = 10,
   results = {
    {
     type = "item",
     name = "electromagnetic-science-pack",
     amount = 1,
    },
   },
   allow_productivity = true,
  },
  ["cryogenic-science-pack"] = {
   type = "recipe",
   name = "cryogenic-science-pack",
   categories = {
    "cryogenics",
   },
   surface_conditions = {
    {
     property = "pressure",
     min = 300,
     max = 300,
    },
   },
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "ice",
     amount = 3,
    },
    {
     type = "item",
     name = "lithium-plate",
     amount = 1,
    },
    {
     type = "fluid",
     name = "fluoroketone-cold",
     amount = 6,
     ignored_by_stats = 3,
    },
   },
   energy_required = 20,
   results = {
    {
     type = "item",
     name = "cryogenic-science-pack",
     amount = 1,
    },
    {
     type = "fluid",
     name = "fluoroketone-hot",
     amount = 3,
     ignored_by_stats = 3,
     ignored_by_productivity = 3,
    },
   },
   main_product = "cryogenic-science-pack",
   allow_productivity = true,
   crafting_machine_tint = {
    primary = {
     r = 0.04,
     g = 0.18599999999999997,
     b = 1,
     a = 1,
    },
    secondary = {
     r = 0.2,
     g = 0.4,
     b = 1,
     a = 1,
    },
    tertiary = {
     r = 0.6,
     g = 0.651,
     b = 1,
     a = 1,
    },
    quaternary = {
     r = 0.1,
     g = 0.3,
     b = 0.5,
     a = 1,
    },
   },
  },
  ["metallic-asteroid-crushing"] = {
   type = "recipe",
   name = "metallic-asteroid-crushing",
   icon = "__space-age__/graphics/icons/metallic-asteroid-crushing.png",
   categories = {
    "crushing",
   },
   subgroup = "space-crushing",
   order = "b-a-a",
   auto_recycle = false,
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "metallic-asteroid-chunk",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   energy_required = 2,
   results = {
    {
     type = "item",
     name = "iron-ore",
     amount = 20,
    },
    {
     type = "item",
     name = "metallic-asteroid-chunk",
     amount = 1,
     independent_probability = 0.3,
     ignored_by_stats = 1,
    },
   },
   allow_productivity = true,
   allow_decomposition = false,
  },
  ["carbonic-asteroid-crushing"] = {
   type = "recipe",
   name = "carbonic-asteroid-crushing",
   icon = "__space-age__/graphics/icons/carbonic-asteroid-crushing.png",
   categories = {
    "crushing",
   },
   subgroup = "space-crushing",
   order = "b-a-b",
   auto_recycle = false,
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "carbonic-asteroid-chunk",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   energy_required = 2,
   results = {
    {
     type = "item",
     name = "carbon",
     amount = 10,
    },
    {
     type = "item",
     name = "carbonic-asteroid-chunk",
     amount = 1,
     independent_probability = 0.3,
     ignored_by_stats = 1,
    },
   },
   allow_productivity = true,
   allow_decomposition = false,
  },
  ["oxide-asteroid-crushing"] = {
   type = "recipe",
   name = "oxide-asteroid-crushing",
   icon = "__space-age__/graphics/icons/oxide-asteroid-crushing.png",
   categories = {
    "crushing",
   },
   subgroup = "space-crushing",
   order = "b-a-c",
   auto_recycle = false,
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "oxide-asteroid-chunk",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   energy_required = 2,
   results = {
    {
     type = "item",
     name = "ice",
     amount = 5,
    },
    {
     type = "item",
     name = "oxide-asteroid-chunk",
     amount = 1,
     independent_probability = 0.3,
     ignored_by_stats = 1,
    },
   },
   allow_productivity = true,
   allow_decomposition = false,
  },
  ["advanced-metallic-asteroid-crushing"] = {
   type = "recipe",
   name = "advanced-metallic-asteroid-crushing",
   localised_name = {
    "recipe-name.advanced-metallic-asteroid-crushing",
   },
   icon = "__space-age__/graphics/icons/advanced-metallic-asteroid-crushing.png",
   categories = {
    "crushing",
   },
   subgroup = "space-crushing",
   order = "c-a-b",
   auto_recycle = false,
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "metallic-asteroid-chunk",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   energy_required = 5,
   results = {
    {
     type = "item",
     name = "iron-ore",
     amount = 10,
    },
    {
     type = "item",
     name = "copper-ore",
     amount = 4,
    },
    {
     type = "item",
     name = "metallic-asteroid-chunk",
     amount = 1,
     independent_probability = 0.1,
     ignored_by_stats = 1,
    },
   },
   allow_productivity = true,
   allow_decomposition = false,
  },
  ["advanced-carbonic-asteroid-crushing"] = {
   type = "recipe",
   name = "advanced-carbonic-asteroid-crushing",
   localised_name = {
    "recipe-name.advanced-carbonic-asteroid-crushing",
   },
   icon = "__space-age__/graphics/icons/advanced-carbonic-asteroid-crushing.png",
   categories = {
    "crushing",
   },
   subgroup = "space-crushing",
   order = "e[advanced-carbonic-asteroid-crushing]",
   auto_recycle = false,
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "carbonic-asteroid-chunk",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   energy_required = 5,
   results = {
    {
     type = "item",
     name = "carbon",
     amount = 5,
    },
    {
     type = "item",
     name = "sulfur",
     amount = 2,
    },
    {
     type = "item",
     name = "carbonic-asteroid-chunk",
     amount = 1,
     independent_probability = 0.1,
     ignored_by_stats = 1,
    },
   },
   allow_productivity = true,
   allow_decomposition = false,
  },
  ["advanced-oxide-asteroid-crushing"] = {
   type = "recipe",
   name = "advanced-oxide-asteroid-crushing",
   localised_name = {
    "recipe-name.advanced-oxide-asteroid-crushing",
   },
   icon = "__space-age__/graphics/icons/advanced-oxide-asteroid-crushing.png",
   categories = {
    "crushing",
   },
   subgroup = "space-crushing",
   order = "f[advanced-oxide-asteroid-crushing]",
   auto_recycle = false,
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "oxide-asteroid-chunk",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   energy_required = 5,
   results = {
    {
     type = "item",
     name = "ice",
     amount = 3,
    },
    {
     type = "item",
     name = "calcite",
     amount = 2,
    },
    {
     type = "item",
     name = "oxide-asteroid-chunk",
     amount = 1,
     independent_probability = 0.1,
     ignored_by_stats = 1,
    },
   },
   allow_productivity = true,
   allow_decomposition = false,
  },
  ["metallic-asteroid-reprocessing"] = {
   type = "recipe",
   name = "metallic-asteroid-reprocessing",
   icon = "__space-age__/graphics/icons/metallic-asteroid-reprocessing.png",
   categories = {
    "crushing",
   },
   subgroup = "space-crushing",
   order = "b-b-a",
   auto_recycle = false,
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "metallic-asteroid-chunk",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   energy_required = 2,
   results = {
    {
     type = "item",
     name = "metallic-asteroid-chunk",
     amount = 1,
     shared_probability = {
      min = 0,
      max = 0.4,
     },
     ignored_by_stats = 1,
    },
    {
     type = "item",
     name = "carbonic-asteroid-chunk",
     amount = 1,
     shared_probability = {
      min = 0.4,
      max = 0.6,
     },
    },
    {
     type = "item",
     name = "oxide-asteroid-chunk",
     amount = 1,
     shared_probability = {
      min = 0.6,
      max = 0.8,
     },
    },
   },
   allow_productivity = false,
   allow_quality = false,
   allow_decomposition = false,
  },
  ["carbonic-asteroid-reprocessing"] = {
   type = "recipe",
   name = "carbonic-asteroid-reprocessing",
   icon = "__space-age__/graphics/icons/carbonic-asteroid-reprocessing.png",
   categories = {
    "crushing",
   },
   subgroup = "space-crushing",
   order = "b-b-b",
   auto_recycle = false,
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "carbonic-asteroid-chunk",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   energy_required = 2,
   results = {
    {
     type = "item",
     name = "carbonic-asteroid-chunk",
     amount = 1,
     shared_probability = {
      min = 0,
      max = 0.4,
     },
     ignored_by_stats = 1,
    },
    {
     type = "item",
     name = "metallic-asteroid-chunk",
     amount = 1,
     shared_probability = {
      min = 0.4,
      max = 0.6,
     },
    },
    {
     type = "item",
     name = "oxide-asteroid-chunk",
     amount = 1,
     shared_probability = {
      min = 0.6,
      max = 0.8,
     },
    },
   },
   allow_productivity = false,
   allow_quality = false,
   allow_decomposition = false,
  },
  ["oxide-asteroid-reprocessing"] = {
   type = "recipe",
   name = "oxide-asteroid-reprocessing",
   icon = "__space-age__/graphics/icons/oxide-asteroid-reprocessing.png",
   categories = {
    "crushing",
   },
   subgroup = "space-crushing",
   order = "b-b-c",
   auto_recycle = false,
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "oxide-asteroid-chunk",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   energy_required = 1,
   results = {
    {
     type = "item",
     name = "oxide-asteroid-chunk",
     amount = 1,
     shared_probability = {
      min = 0,
      max = 0.4,
     },
     ignored_by_stats = 1,
    },
    {
     type = "item",
     name = "metallic-asteroid-chunk",
     amount = 1,
     shared_probability = {
      min = 0.4,
      max = 0.6,
     },
    },
    {
     type = "item",
     name = "carbonic-asteroid-chunk",
     amount = 1,
     shared_probability = {
      min = 0.6,
      max = 0.8,
     },
    },
   },
   allow_productivity = false,
   allow_quality = false,
   allow_decomposition = false,
  },
  ["thruster-fuel"] = {
   type = "recipe",
   name = "thruster-fuel",
   categories = {
    "chemistry",
   },
   subgroup = "space-processing",
   order = "a[thruster-fuel]",
   auto_recycle = false,
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "carbon",
     amount = 2,
    },
    {
     type = "fluid",
     name = "water",
     amount = 10,
    },
   },
   surface_conditions = {
    {
     property = "gravity",
     min = 0,
     max = 0,
    },
   },
   energy_required = 2,
   results = {
    {
     type = "fluid",
     name = "thruster-fuel",
     amount = 75,
    },
   },
   allow_productivity = true,
   crafting_machine_tint = {
    primary = {
     r = 0.881,
     g = 0.1,
     b = 0,
     a = 0.502,
    },
    secondary = {
     r = 0.93,
     g = 0.767,
     b = 0.605,
     a = 0.502,
    },
    tertiary = {
     r = 0.873,
     g = 0.649,
     b = 0.542,
     a = 0.502,
    },
    quaternary = {
     r = 0.629,
     g = 0.174,
     b = 0,
     a = 0.502,
    },
   },
  },
  ["thruster-oxidizer"] = {
   type = "recipe",
   name = "thruster-oxidizer",
   categories = {
    "chemistry",
   },
   subgroup = "space-processing",
   order = "c[thruster-oxidizer]",
   auto_recycle = false,
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "iron-ore",
     amount = 2,
    },
    {
     type = "fluid",
     name = "water",
     amount = 10,
    },
   },
   surface_conditions = {
    {
     property = "gravity",
     min = 0,
     max = 0,
    },
   },
   energy_required = 2,
   results = {
    {
     type = "fluid",
     name = "thruster-oxidizer",
     amount = 75,
    },
   },
   allow_productivity = true,
   crafting_machine_tint = {
    primary = {
     r = 0.08200000000000002,
     g = 0.396,
     b = 0.792,
     a = 0.502,
    },
    secondary = {
     r = 0.161,
     g = 0.553,
     b = 0.796,
     a = 0.502,
    },
    tertiary = {
     r = 0.059,
     g = 0.376,
     b = 0.545,
     a = 0.502,
    },
    quaternary = {
     r = 0.683,
     g = 0.915,
     b = 1,
     a = 0.502,
    },
   },
  },
  ["ice-melting"] = {
   type = "recipe",
   name = "ice-melting",
   icon = "__space-age__/graphics/icons/fluid/ice-melting.png",
   categories = {
    "chemistry",
   },
   subgroup = "fluid-recipes",
   order = "d[other-chemistry]-c[ice-melting]",
   auto_recycle = false,
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "ice",
     amount = 1,
    },
   },
   energy_required = 1,
   results = {
    {
     type = "fluid",
     name = "water",
     amount = 20,
    },
   },
   allow_productivity = true,
   allow_decomposition = false,
   crafting_machine_tint = {
    primary = {
     r = 0.433,
     g = 0.773,
     b = 1,
     a = 1,
    },
    secondary = {
     r = 0.591,
     g = 0.8560000000000001,
     b = 1,
     a = 1,
    },
    tertiary = {
     r = 0.381,
     g = 0.42800000000000005,
     b = 0.43600000000000005,
     a = 0.502,
    },
    quaternary = {
     r = 0.499,
     g = 0.797,
     b = 0.793,
     a = 0.733,
    },
   },
  },
  ["advanced-thruster-fuel"] = {
   type = "recipe",
   name = "advanced-thruster-fuel",
   icon = "__space-age__/graphics/icons/advanced-thruster-fuel.png",
   localised_name = {
    "recipe-name.advanced-thruster-fuel",
   },
   categories = {
    "chemistry",
   },
   subgroup = "space-processing",
   order = "b[advanced-thruster-fuel]",
   auto_recycle = false,
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "carbon",
     amount = 2,
    },
    {
     type = "item",
     name = "calcite",
     amount = 1,
    },
    {
     type = "fluid",
     name = "water",
     amount = 100,
    },
   },
   surface_conditions = {
    {
     property = "gravity",
     min = 0,
     max = 0,
    },
   },
   energy_required = 10,
   results = {
    {
     type = "fluid",
     name = "thruster-fuel",
     amount = 1500,
    },
   },
   allow_productivity = true,
   allow_decomposition = false,
   crafting_machine_tint = {
    primary = {
     r = 0.881,
     g = 0.1,
     b = 0,
     a = 0.502,
    },
    secondary = {
     r = 0.93,
     g = 0.767,
     b = 0.605,
     a = 0.502,
    },
    tertiary = {
     r = 0.873,
     g = 0.649,
     b = 0.542,
     a = 0.502,
    },
    quaternary = {
     r = 0.629,
     g = 0.174,
     b = 0,
     a = 0.502,
    },
   },
  },
  ["advanced-thruster-oxidizer"] = {
   type = "recipe",
   name = "advanced-thruster-oxidizer",
   icon = "__space-age__/graphics/icons/advanced-thruster-oxidizer.png",
   localised_name = {
    "recipe-name.advanced-thruster-oxidizer",
   },
   categories = {
    "chemistry",
   },
   subgroup = "space-processing",
   order = "d[advanced-thruster-oxydizer]",
   auto_recycle = false,
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "iron-ore",
     amount = 2,
    },
    {
     type = "item",
     name = "calcite",
     amount = 1,
    },
    {
     type = "fluid",
     name = "water",
     amount = 100,
    },
   },
   surface_conditions = {
    {
     property = "gravity",
     min = 0,
     max = 0,
    },
   },
   energy_required = 10,
   results = {
    {
     type = "fluid",
     name = "thruster-oxidizer",
     amount = 1500,
    },
   },
   allow_productivity = true,
   allow_decomposition = false,
   crafting_machine_tint = {
    primary = {
     r = 0.08200000000000002,
     g = 0.396,
     b = 0.792,
     a = 0.502,
    },
    secondary = {
     r = 0.161,
     g = 0.553,
     b = 0.796,
     a = 0.502,
    },
    tertiary = {
     r = 0.059,
     g = 0.376,
     b = 0.545,
     a = 0.502,
    },
    quaternary = {
     r = 0.683,
     g = 0.915,
     b = 1,
     a = 0.502,
    },
   },
  },
  ["acid-neutralisation"] = {
   type = "recipe",
   name = "acid-neutralisation",
   icon = "__space-age__/graphics/icons/fluid/acid-neutralisation.png",
   categories = {
    "chemistry",
    "cryogenics",
   },
   subgroup = "fluid-recipes",
   order = "d[other-chemistry]-a[acid-neutralisation]",
   auto_recycle = false,
   enabled = false,
   surface_conditions = {
    {
     property = "pressure",
     min = 4000,
     max = 4000,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "calcite",
     amount = 1,
    },
    {
     type = "fluid",
     name = "sulfuric-acid",
     amount = 100,
    },
   },
   energy_required = 0.5,
   results = {
    {
     type = "fluid",
     name = "steam",
     amount = 1000,
     temperature = 500,
    },
   },
   allow_productivity = false,
   allow_decomposition = false,
   crafting_machine_tint = {
    primary = {
     r = 1,
     g = 0.9120000000000001,
     b = 0.036,
     a = 1,
    },
    secondary = {
     r = 0.707,
     g = 0.797,
     b = 0.335,
     a = 1,
    },
    tertiary = {
     r = 0.681,
     g = 0.635,
     b = 0.48599999999999993,
     a = 1,
    },
    quaternary = {
     r = 1,
     g = 0.804,
     b = 0,
     a = 1,
    },
   },
  },
  ["steam-condensation"] = {
   type = "recipe",
   name = "steam-condensation",
   icon = "__space-age__/graphics/icons/fluid/steam-condensation.png",
   localised_name = {
    "recipe-name.steam-condensation",
   },
   categories = {
    "chemistry",
    "cryogenics",
   },
   subgroup = "fluid-recipes",
   order = "d[other-chemistry]-b[steam-condensation]",
   auto_recycle = false,
   enabled = false,
   ingredients = {
    {
     type = "fluid",
     name = "steam",
     amount = 1000,
    },
   },
   energy_required = 1,
   results = {
    {
     type = "fluid",
     name = "water",
     amount = 90,
    },
   },
   allow_decomposition = false,
   allow_quality = false,
   crafting_machine_tint = {
    primary = {
     r = 0.409,
     g = 0.694,
     b = 0.8949999999999999,
     a = 1,
    },
    secondary = {
     r = 1,
     g = 1,
     b = 1,
     a = 1,
    },
    tertiary = {
     r = 0.54,
     g = 0.52,
     b = 0.52,
     a = 1,
    },
    quaternary = {
     r = 0.75,
     g = 0.75,
     b = 0.75,
     a = 1,
    },
   },
  },
  carbon = {
   type = "recipe",
   name = "carbon",
   icon = "__space-age__/graphics/icons/carbon.png",
   categories = {
    "chemistry",
    "cryogenics",
   },
   subgroup = "raw-material",
   auto_recycle = false,
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "coal",
     amount = 2,
    },
    {
     type = "fluid",
     name = "sulfuric-acid",
     amount = 20,
    },
   },
   energy_required = 1,
   results = {
    {
     type = "item",
     name = "carbon",
     amount = 1,
    },
   },
   allow_productivity = true,
   allow_decomposition = false,
   crafting_machine_tint = {
    primary = {
     r = 0,
     g = 0,
     b = 0,
     a = 1,
    },
    secondary = {
     r = 0.293,
     g = 0.293,
     b = 0.293,
     a = 1,
    },
    tertiary = {
     r = 0.199,
     g = 0.179,
     b = 0.07,
     a = 1,
    },
    quaternary = {
     r = 0.293,
     g = 0.293,
     b = 0.293,
     a = 1,
    },
   },
  },
  ["tungsten-carbide"] = {
   type = "recipe",
   name = "tungsten-carbide",
   categories = {
    "crafting-with-fluid",
   },
   subgroup = "vulcanus-processes",
   order = "c[tungsten]-b[tungsten-carbide]",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "tungsten-ore",
     amount = 2,
    },
    {
     type = "fluid",
     name = "sulfuric-acid",
     amount = 10,
    },
    {
     type = "item",
     name = "carbon",
     amount = 1,
    },
   },
   energy_required = 1,
   results = {
    {
     type = "item",
     name = "tungsten-carbide",
     amount = 1,
    },
   },
   allow_productivity = true,
   auto_recycle = false,
  },
  foundry = {
   type = "recipe",
   name = "foundry",
   categories = {
    "metallurgy",
    "crafting-with-fluid",
   },
   surface_conditions = {
    {
     property = "pressure",
     min = 4000,
     max = 4000,
    },
   },
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "tungsten-carbide",
     amount = 50,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 50,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 30,
    },
    {
     type = "item",
     name = "refined-concrete",
     amount = 20,
    },
    {
     type = "fluid",
     name = "lubricant",
     amount = 20,
    },
   },
   energy_required = 10,
   results = {
    {
     type = "item",
     name = "foundry",
     amount = 1,
    },
   },
  },
  ["molten-iron-from-lava"] = {
   type = "recipe",
   name = "molten-iron-from-lava",
   icon = "__space-age__/graphics/icons/fluid/molten-iron-from-lava.png",
   categories = {
    "metallurgy",
   },
   subgroup = "vulcanus-processes",
   order = "a[melting]-a[lava-a]",
   auto_recycle = false,
   enabled = false,
   ingredients = {
    {
     type = "fluid",
     name = "lava",
     amount = 500,
    },
    {
     type = "item",
     name = "calcite",
     amount = 1,
    },
   },
   energy_required = 16,
   results = {
    {
     type = "fluid",
     name = "molten-iron",
     amount = 250,
    },
    {
     type = "item",
     name = "stone",
     amount = 10,
    },
   },
   allow_productivity = true,
  },
  ["molten-copper-from-lava"] = {
   type = "recipe",
   name = "molten-copper-from-lava",
   icon = "__space-age__/graphics/icons/fluid/molten-copper-from-lava.png",
   categories = {
    "metallurgy",
   },
   subgroup = "vulcanus-processes",
   order = "a[melting]-a[lava-b]",
   auto_recycle = false,
   enabled = false,
   ingredients = {
    {
     type = "fluid",
     name = "lava",
     amount = 500,
    },
    {
     type = "item",
     name = "calcite",
     amount = 1,
    },
   },
   energy_required = 16,
   results = {
    {
     type = "fluid",
     name = "molten-copper",
     amount = 250,
    },
    {
     type = "item",
     name = "stone",
     amount = 15,
    },
   },
   allow_productivity = true,
  },
  ["iron-ore-melting"] = {
   type = "recipe",
   name = "iron-ore-melting",
   localised_name = {
    "recipe-name.iron-ore-melting",
   },
   icon = "__space-age__/graphics/icons/iron-ore-melting.png",
   categories = {
    "metallurgy",
   },
   subgroup = "vulcanus-processes",
   order = "a[melting]-b[iron-ore-melting]",
   auto_recycle = false,
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "iron-ore",
     amount = 50,
    },
    {
     type = "item",
     name = "calcite",
     amount = 1,
    },
   },
   energy_required = 32,
   results = {
    {
     type = "fluid",
     name = "molten-iron",
     amount = 500,
    },
   },
   allow_productivity = true,
   hide_from_signal_gui = false,
   main_product = "molten-iron",
  },
  ["copper-ore-melting"] = {
   type = "recipe",
   name = "copper-ore-melting",
   localised_name = {
    "recipe-name.copper-ore-melting",
   },
   icon = "__space-age__/graphics/icons/copper-ore-melting.png",
   categories = {
    "metallurgy",
   },
   subgroup = "vulcanus-processes",
   order = "a[melting]-c[copper-ore-melting]",
   auto_recycle = false,
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "copper-ore",
     amount = 50,
    },
    {
     type = "item",
     name = "calcite",
     amount = 1,
    },
   },
   energy_required = 32,
   results = {
    {
     type = "fluid",
     name = "molten-copper",
     amount = 500,
    },
   },
   hide_from_signal_gui = false,
   allow_productivity = true,
   main_product = "molten-copper",
  },
  ["casting-iron"] = {
   type = "recipe",
   name = "casting-iron",
   categories = {
    "metallurgy",
   },
   subgroup = "vulcanus-processes",
   order = "b[casting]-a[casting-iron]",
   icon = "__space-age__/graphics/icons/casting-iron.png",
   enabled = false,
   ingredients = {
    {
     type = "fluid",
     name = "molten-iron",
     amount = 20,
     fluidbox_multiplier = 10,
    },
   },
   energy_required = 3.2,
   allow_decomposition = false,
   results = {
    {
     type = "item",
     name = "iron-plate",
     amount = 2,
    },
   },
   allow_productivity = true,
   auto_recycle = false,
  },
  ["casting-steel"] = {
   type = "recipe",
   name = "casting-steel",
   categories = {
    "metallurgy",
   },
   subgroup = "vulcanus-processes",
   order = "b[casting]-c[casting-steel]",
   icon = "__space-age__/graphics/icons/casting-steel.png",
   enabled = false,
   ingredients = {
    {
     type = "fluid",
     name = "molten-iron",
     amount = 30,
     fluidbox_multiplier = 10,
    },
   },
   energy_required = 3.2,
   allow_decomposition = false,
   results = {
    {
     type = "item",
     name = "steel-plate",
     amount = 1,
    },
   },
   allow_productivity = true,
   auto_recycle = false,
  },
  ["casting-copper"] = {
   type = "recipe",
   name = "casting-copper",
   categories = {
    "metallurgy",
   },
   subgroup = "vulcanus-processes",
   order = "b[casting]-b[casting-copper]",
   icon = "__space-age__/graphics/icons/casting-copper.png",
   enabled = false,
   ingredients = {
    {
     type = "fluid",
     name = "molten-copper",
     amount = 20,
     fluidbox_multiplier = 10,
    },
   },
   energy_required = 3.2,
   allow_decomposition = false,
   results = {
    {
     type = "item",
     name = "copper-plate",
     amount = 2,
    },
   },
   allow_productivity = true,
   auto_recycle = false,
  },
  ["casting-iron-gear-wheel"] = {
   type = "recipe",
   name = "casting-iron-gear-wheel",
   categories = {
    "metallurgy",
   },
   subgroup = "vulcanus-processes",
   order = "b[casting]-d[casting-iron-gear-wheel]",
   icon = "__space-age__/graphics/icons/casting-iron-gear-wheel.png",
   enabled = false,
   ingredients = {
    {
     type = "fluid",
     name = "molten-iron",
     amount = 10,
     fluidbox_multiplier = 10,
    },
   },
   energy_required = 1,
   allow_decomposition = false,
   results = {
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 1,
    },
   },
   allow_productivity = true,
   auto_recycle = false,
  },
  ["casting-iron-stick"] = {
   type = "recipe",
   name = "casting-iron-stick",
   categories = {
    "metallurgy",
   },
   subgroup = "vulcanus-processes",
   order = "b[casting]-e[casting-iron-stick]",
   icon = "__space-age__/graphics/icons/casting-iron-stick.png",
   enabled = false,
   ingredients = {
    {
     type = "fluid",
     name = "molten-iron",
     amount = 20,
     fluidbox_multiplier = 10,
    },
   },
   energy_required = 1,
   allow_decomposition = false,
   results = {
    {
     type = "item",
     name = "iron-stick",
     amount = 4,
    },
   },
   allow_productivity = true,
   auto_recycle = false,
  },
  ["casting-pipe"] = {
   type = "recipe",
   name = "casting-pipe",
   categories = {
    "metallurgy",
   },
   subgroup = "energy-pipe-distribution",
   order = "b[casting]-f[casting-pipe]",
   icon = "__space-age__/graphics/icons/casting-pipe.png",
   enabled = false,
   ingredients = {
    {
     type = "fluid",
     name = "molten-iron",
     amount = 10,
     fluidbox_multiplier = 10,
    },
   },
   energy_required = 1,
   allow_decomposition = false,
   results = {
    {
     type = "item",
     name = "pipe",
     amount = 1,
    },
   },
   allow_productivity = false,
   auto_recycle = false,
  },
  ["casting-pipe-to-ground"] = {
   type = "recipe",
   name = "casting-pipe-to-ground",
   categories = {
    "metallurgy",
   },
   subgroup = "energy-pipe-distribution",
   order = "b[casting]-g[casting-pipe-to-ground]",
   icon = "__space-age__/graphics/icons/casting-pipe-to-ground.png",
   enabled = false,
   ingredients = {
    {
     type = "fluid",
     name = "molten-iron",
     amount = 50,
     fluidbox_multiplier = 10,
    },
    {
     type = "item",
     name = "pipe",
     amount = 10,
    },
   },
   energy_required = 1,
   allow_decomposition = false,
   results = {
    {
     type = "item",
     name = "pipe-to-ground",
     amount = 2,
    },
   },
   allow_productivity = false,
   auto_recycle = false,
  },
  ["casting-low-density-structure"] = {
   type = "recipe",
   name = "casting-low-density-structure",
   categories = {
    "metallurgy",
   },
   subgroup = "vulcanus-processes",
   order = "b[casting]-f[low-density-structure]",
   icon = "__space-age__/graphics/icons/casting-low-density-structure.png",
   enabled = false,
   ingredients = {
    {
     type = "fluid",
     name = "molten-iron",
     amount = 80,
    },
    {
     type = "fluid",
     name = "molten-copper",
     amount = 250,
    },
    {
     type = "item",
     name = "plastic-bar",
     amount = 5,
    },
   },
   energy_required = 15,
   allow_decomposition = false,
   auto_recycle = false,
   results = {
    {
     type = "item",
     name = "low-density-structure",
     amount = 1,
    },
   },
   allow_productivity = true,
  },
  ["concrete-from-molten-iron"] = {
   type = "recipe",
   name = "concrete-from-molten-iron",
   categories = {
    "metallurgy",
   },
   subgroup = "vulcanus-processes",
   order = "b[casting]-g[concrete]",
   icon = "__space-age__/graphics/icons/concrete-from-molten-iron.png",
   enabled = false,
   ingredients = {
    {
     type = "fluid",
     name = "molten-iron",
     amount = 20,
    },
    {
     type = "fluid",
     name = "water",
     amount = 100,
    },
    {
     type = "item",
     name = "stone-brick",
     amount = 5,
    },
   },
   energy_required = 10,
   allow_decomposition = false,
   results = {
    {
     type = "item",
     name = "concrete",
     amount = 10,
    },
   },
   allow_productivity = true,
   auto_recycle = false,
  },
  ["casting-copper-cable"] = {
   type = "recipe",
   name = "casting-copper-cable",
   categories = {
    "metallurgy",
   },
   subgroup = "vulcanus-processes",
   order = "b[casting]-h[casting-copper-cable]",
   icon = "__space-age__/graphics/icons/casting-copper-cable.png",
   enabled = false,
   ingredients = {
    {
     type = "fluid",
     name = "molten-copper",
     amount = 5,
     fluidbox_multiplier = 5,
    },
   },
   energy_required = 1,
   allow_decomposition = false,
   results = {
    {
     type = "item",
     name = "copper-cable",
     amount = 2,
    },
   },
   allow_productivity = true,
   auto_recycle = false,
  },
  ["tungsten-plate"] = {
   type = "recipe",
   name = "tungsten-plate",
   categories = {
    "metallurgy",
   },
   subgroup = "vulcanus-processes",
   order = "c[tungsten]-c[tungsten-plate]",
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "tungsten-ore",
     amount = 4,
    },
    {
     type = "fluid",
     name = "molten-iron",
     amount = 10,
    },
   },
   energy_required = 10,
   results = {
    {
     type = "item",
     name = "tungsten-plate",
     amount = 1,
    },
   },
   allow_productivity = true,
   auto_recycle = false,
  },
  ["turbo-transport-belt"] = {
   type = "recipe",
   name = "turbo-transport-belt",
   categories = {
    "metallurgy",
   },
   surface_conditions = {
    {
     property = "pressure",
     min = 4000,
     max = 4000,
    },
   },
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "tungsten-plate",
     amount = 5,
    },
    {
     type = "item",
     name = "express-transport-belt",
     amount = 1,
    },
    {
     type = "fluid",
     name = "lubricant",
     amount = 20,
    },
   },
   results = {
    {
     type = "item",
     name = "turbo-transport-belt",
     amount = 1,
    },
   },
   auto_recycle = true,
  },
  ["turbo-underground-belt"] = {
   type = "recipe",
   name = "turbo-underground-belt",
   energy_required = 2,
   categories = {
    "metallurgy",
   },
   surface_conditions = {
    {
     property = "pressure",
     min = 4000,
     max = 4000,
    },
   },
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "tungsten-plate",
     amount = 40,
    },
    {
     type = "item",
     name = "express-underground-belt",
     amount = 2,
    },
    {
     type = "fluid",
     name = "lubricant",
     amount = 40,
    },
   },
   results = {
    {
     type = "item",
     name = "turbo-underground-belt",
     amount = 2,
    },
   },
   auto_recycle = true,
  },
  ["turbo-splitter"] = {
   type = "recipe",
   name = "turbo-splitter",
   categories = {
    "metallurgy",
   },
   surface_conditions = {
    {
     property = "pressure",
     min = 4000,
     max = 4000,
    },
   },
   enabled = false,
   energy_required = 2,
   ingredients = {
    {
     type = "item",
     name = "express-splitter",
     amount = 1,
    },
    {
     type = "item",
     name = "tungsten-plate",
     amount = 15,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 2,
    },
    {
     type = "fluid",
     name = "lubricant",
     amount = 80,
    },
   },
   results = {
    {
     type = "item",
     name = "turbo-splitter",
     amount = 1,
    },
   },
   auto_recycle = true,
  },
  ["turbo-loader"] = {
   type = "recipe",
   name = "turbo-loader",
   enabled = false,
   hidden = true,
   energy_required = 20,
   ingredients = {
    {
     type = "item",
     name = "turbo-transport-belt",
     amount = 5,
    },
    {
     type = "item",
     name = "express-loader",
     amount = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "turbo-loader",
     amount = 1,
    },
   },
  },
  ["big-mining-drill"] = {
   type = "recipe",
   name = "big-mining-drill",
   categories = {
    "metallurgy",
   },
   surface_conditions = {
    {
     property = "pressure",
     min = 4000,
     max = 4000,
    },
   },
   enabled = false,
   energy_required = 30,
   ingredients = {
    {
     type = "item",
     name = "electric-mining-drill",
     amount = 1,
    },
    {
     type = "fluid",
     name = "molten-iron",
     amount = 200,
    },
    {
     type = "item",
     name = "tungsten-carbide",
     amount = 20,
    },
    {
     type = "item",
     name = "electric-engine-unit",
     amount = 10,
    },
    {
     type = "item",
     name = "advanced-circuit",
     amount = 10,
    },
   },
   results = {
    {
     type = "item",
     name = "big-mining-drill",
     amount = 1,
    },
   },
   auto_recycle = true,
  },
  ["mech-armor"] = {
   type = "recipe",
   name = "mech-armor",
   enabled = false,
   energy_required = 60,
   ingredients = {
    {
     type = "item",
     name = "power-armor-mk2",
     amount = 1,
    },
    {
     type = "item",
     name = "holmium-plate",
     amount = 200,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 100,
    },
    {
     type = "item",
     name = "superconductor",
     amount = 50,
    },
    {
     type = "item",
     name = "supercapacitor",
     amount = 50,
    },
   },
   results = {
    {
     type = "item",
     name = "mech-armor",
     amount = 1,
    },
   },
  },
  railgun = {
   type = "recipe",
   name = "railgun",
   categories = {
    "cryogenics",
   },
   enabled = false,
   energy_required = 10,
   ingredients = {
    {
     type = "item",
     name = "tungsten-plate",
     amount = 10,
    },
    {
     type = "item",
     name = "superconductor",
     amount = 10,
    },
    {
     type = "item",
     name = "quantum-processor",
     amount = 20,
    },
    {
     type = "fluid",
     name = "fluoroketone-cold",
     amount = 10,
    },
   },
   results = {
    {
     type = "item",
     name = "railgun",
     amount = 1,
    },
   },
   crafting_machine_tint = {
    primary = {
     r = 0.504,
     g = 0.44800000000000006,
     b = 0.321,
     a = 1,
    },
    secondary = {
     r = 0.312,
     g = 0.519,
     b = 0.601,
     a = 1,
    },
    tertiary = {
     r = 0.402,
     g = 0.558,
     b = 0.8800000000000001,
     a = 1,
    },
    quaternary = {
     r = 0.246,
     g = 0.246,
     b = 0.246,
     a = 1,
    },
   },
   auto_recycle = true,
  },
  ["railgun-turret"] = {
   type = "recipe",
   name = "railgun-turret",
   categories = {
    "cryogenics",
   },
   enabled = false,
   energy_required = 10,
   ingredients = {
    {
     type = "item",
     name = "quantum-processor",
     amount = 100,
    },
    {
     type = "item",
     name = "tungsten-plate",
     amount = 30,
    },
    {
     type = "item",
     name = "superconductor",
     amount = 50,
    },
    {
     type = "item",
     name = "carbon-fiber",
     amount = 20,
    },
    {
     type = "fluid",
     name = "fluoroketone-cold",
     amount = 100,
    },
   },
   results = {
    {
     type = "item",
     name = "railgun-turret",
     amount = 1,
    },
   },
   crafting_machine_tint = {
    primary = {
     r = 0.504,
     g = 0.44800000000000006,
     b = 0.321,
     a = 1,
    },
    secondary = {
     r = 0.312,
     g = 0.519,
     b = 0.601,
     a = 1,
    },
    tertiary = {
     r = 0.402,
     g = 0.558,
     b = 0.8800000000000001,
     a = 1,
    },
    quaternary = {
     r = 0.246,
     g = 0.246,
     b = 0.246,
     a = 1,
    },
   },
   auto_recycle = true,
  },
  ["railgun-ammo"] = {
   type = "recipe",
   name = "railgun-ammo",
   enabled = false,
   energy_required = 25,
   ingredients = {
    {
     type = "item",
     name = "steel-plate",
     amount = 5,
    },
    {
     type = "item",
     name = "copper-cable",
     amount = 10,
    },
    {
     type = "item",
     name = "explosives",
     amount = 2,
    },
   },
   results = {
    {
     type = "item",
     name = "railgun-ammo",
     amount = 1,
    },
   },
  },
  ["agricultural-tower"] = {
   type = "recipe",
   name = "agricultural-tower",
   energy_required = 10,
   ingredients = {
    {
     type = "item",
     name = "steel-plate",
     amount = 10,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 3,
    },
    {
     type = "item",
     name = "spoilage",
     amount = 20,
    },
    {
     type = "item",
     name = "landfill",
     amount = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "agricultural-tower",
     amount = 1,
    },
   },
   enabled = false,
  },
  biochamber = {
   type = "recipe",
   name = "biochamber",
   categories = {
    "organic",
    "crafting",
   },
   surface_conditions = {
    {
     property = "pressure",
     min = 2000,
     max = 2000,
    },
   },
   energy_required = 20,
   ingredients = {
    {
     type = "item",
     name = "nutrients",
     amount = 5,
    },
    {
     type = "item",
     name = "pentapod-egg",
     amount = 1,
    },
    {
     type = "item",
     name = "iron-plate",
     amount = 20,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 5,
    },
    {
     type = "item",
     name = "landfill",
     amount = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "biochamber",
     amount = 1,
    },
   },
   enabled = false,
  },
  ["burnt-spoilage"] = {
   type = "recipe",
   name = "burnt-spoilage",
   icon = "__space-age__/graphics/icons/burnt-spoilage.png",
   categories = {
    "organic",
   },
   subgroup = "agriculture-products",
   order = "a[organic-products]-h[burnt-spoilage]",
   auto_recycle = false,
   energy_required = 12,
   ingredients = {
    {
     type = "item",
     name = "spoilage",
     amount = 6,
    },
   },
   results = {
    {
     type = "item",
     name = "carbon",
     amount = 1,
    },
   },
   allow_productivity = true,
   enabled = false,
   crafting_machine_tint = {
    primary = {
     r = 0.134,
     g = 0.009,
     b = 0.009,
     a = 1,
    },
    secondary = {
     r = 0.377,
     g = 0.255,
     b = 0.255,
     a = 1,
    },
   },
  },
  ["coal-synthesis"] = {
   type = "recipe",
   name = "coal-synthesis",
   categories = {
    "chemistry",
   },
   auto_recycle = false,
   energy_required = 2,
   ingredients = {
    {
     type = "item",
     name = "carbon",
     amount = 5,
    },
    {
     type = "item",
     name = "sulfur",
     amount = 1,
    },
    {
     type = "fluid",
     name = "water",
     amount = 10,
    },
   },
   results = {
    {
     type = "item",
     name = "coal",
     amount = 1,
    },
   },
   allow_productivity = true,
   enabled = false,
   icon = "__space-age__/graphics/icons/coal-synthesis.png",
   subgroup = "raw-material",
   order = "m",
   allow_decomposition = false,
   crafting_machine_tint = {
    primary = {
     r = 0.207,
     g = 0.177,
     b = 0.177,
     a = 1,
    },
    secondary = {
     r = 0.301,
     g = 0.276,
     b = 0.196,
     a = 1,
    },
    tertiary = {
     r = 0.79,
     g = 0.722,
     b = 0.4779999999999999,
     a = 1,
    },
    quaternary = {
     r = 0.554,
     g = 0.54,
     b = 0.54,
     a = 1,
    },
   },
  },
  ["capture-robot-rocket"] = {
   type = "recipe",
   name = "capture-robot-rocket",
   energy_required = 10,
   ingredients = {
    {
     type = "item",
     name = "flying-robot-frame",
     amount = 1,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 2,
    },
    {
     type = "item",
     name = "bioflux",
     amount = 20,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 2,
    },
   },
   results = {
    {
     type = "item",
     name = "capture-robot-rocket",
     amount = 1,
    },
   },
   enabled = false,
  },
  biolab = {
   type = "recipe",
   name = "biolab",
   energy_required = 10,
   ingredients = {
    {
     type = "item",
     name = "lab",
     amount = 1,
    },
    {
     type = "item",
     name = "biter-egg",
     amount = 10,
    },
    {
     type = "item",
     name = "refined-concrete",
     amount = 25,
    },
    {
     type = "item",
     name = "capture-robot-rocket",
     amount = 2,
    },
    {
     type = "item",
     name = "uranium-235",
     amount = 3,
    },
   },
   results = {
    {
     type = "item",
     name = "biolab",
     amount = 1,
    },
   },
   auto_recycle = false,
   enabled = false,
  },
  ["captive-biter-spawner"] = {
   type = "recipe",
   name = "captive-biter-spawner",
   categories = {
    "cryogenics",
   },
   energy_required = 10,
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "biter-egg",
     amount = 10,
    },
    {
     type = "item",
     name = "capture-robot-rocket",
     amount = 1,
    },
    {
     type = "item",
     name = "uranium-235",
     amount = 15,
    },
    {
     type = "fluid",
     name = "fluoroketone-cold",
     amount = 100,
    },
   },
   results = {
    {
     type = "item",
     name = "captive-biter-spawner",
     amount = 1,
     reset_freshness_on_craft = true,
    },
   },
   auto_recycle = false,
  },
  ["biter-egg"] = {
   type = "recipe",
   name = "biter-egg",
   icon = "__space-age__/graphics/icons/biter-egg.png",
   categories = {
    "captive-spawner-process",
   },
   order = "c[eggs]-a[biter-egg]",
   hide_from_player_crafting = true,
   auto_recycle = false,
   preserve_products_in_machine_output = true,
   energy_required = 10,
   ingredients = {},
   results = {
    {
     type = "item",
     name = "biter-egg",
     amount = 5,
    },
   },
   enabled = false,
  },
  ["fish-breeding"] = {
   type = "recipe",
   name = "fish-breeding",
   icon = "__space-age__/graphics/icons/fish-breeding.png",
   categories = {
    "organic",
    "chemistry",
   },
   subgroup = "nauvis-agriculture",
   order = "b[nauvis-agriculture]-b[fish-breeding]",
   auto_recycle = false,
   energy_required = 6,
   enabled = false,
   surface_conditions = {
    {
     property = "pressure",
     min = 1000,
     max = 1000,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "raw-fish",
     amount = 2,
     ignored_by_stats = 2,
    },
    {
     type = "item",
     name = "nutrients",
     amount = 100,
    },
    {
     type = "fluid",
     name = "water",
     amount = 100,
    },
   },
   results = {
    {
     type = "item",
     name = "raw-fish",
     amount = 3,
     ignored_by_stats = 2,
     ignored_by_productivity = 2,
     reset_freshness_on_craft = true,
    },
   },
   allow_productivity = false,
   allow_quality = false,
   crafting_machine_tint = {
    primary = {
     0,
     0,
     1,
     1,
    },
    secondary = {
     0,
     0,
     1,
     1,
    },
   },
  },
  ["nutrients-from-fish"] = {
   type = "recipe",
   name = "nutrients-from-fish",
   icon = "__space-age__/graphics/icons/nutrients-from-fish.png",
   categories = {
    "organic",
    "crafting",
   },
   subgroup = "nauvis-agriculture",
   order = "b[nauvis-agriculture]-c[nutrients-from-fish]",
   auto_recycle = false,
   enabled = false,
   energy_required = 2,
   ingredients = {
    {
     type = "item",
     name = "raw-fish",
     amount = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "nutrients",
     amount = 20,
    },
   },
   allow_productivity = false,
   allow_quality = false,
   crafting_machine_tint = {
    primary = {
     166,
     182,
     181,
     1,
    },
    secondary = {
     1,
     0,
     0,
     0.3,
    },
   },
  },
  ["nutrients-from-biter-egg"] = {
   type = "recipe",
   name = "nutrients-from-biter-egg",
   icon = "__space-age__/graphics/icons/nutrients-from-biter-egg.png",
   categories = {
    "organic",
    "crafting",
   },
   subgroup = "nauvis-agriculture",
   order = "b[nauvis-agriculture]-d[nutrients-from-biter-egg]",
   auto_recycle = false,
   enabled = false,
   energy_required = 2,
   ingredients = {
    {
     type = "item",
     name = "biter-egg",
     amount = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "nutrients",
     amount = 20,
    },
   },
   allow_productivity = true,
   allow_quality = false,
   crafting_machine_tint = {
    primary = {
     r = 130,
     g = 130,
     b = 120,
     a = 1,
    },
    secondary = {
     r = 194,
     g = 162,
     b = 117,
     a = 1,
    },
   },
  },
  ["scrap-recycling"] = {
   type = "recipe",
   name = "scrap-recycling",
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/scrap.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   categories = {
    "recycling",
    "hand-crafting",
   },
   subgroup = "fulgora-processes",
   order = "a[trash]-a[trash-recycling]",
   enabled = false,
   auto_recycle = false,
   energy_required = 0.2,
   ingredients = {
    {
     type = "item",
     name = "scrap",
     amount = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 1,
     shared_probability = {
      min = 0,
      max = 0.2,
     },
     show_details_in_recipe_tooltip = false,
    },
    {
     type = "item",
     name = "solid-fuel",
     amount = 1,
     shared_probability = {
      min = 0.2,
      max = 0.27,
     },
     show_details_in_recipe_tooltip = false,
    },
    {
     type = "item",
     name = "concrete",
     amount = 1,
     shared_probability = {
      min = 0.27,
      max = 0.33,
     },
     show_details_in_recipe_tooltip = false,
    },
    {
     type = "item",
     name = "ice",
     amount = 1,
     shared_probability = {
      min = 0.33,
      max = 0.38,
     },
     show_details_in_recipe_tooltip = false,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 1,
     shared_probability = {
      min = 0.38,
      max = 0.42000000000000004,
     },
     show_details_in_recipe_tooltip = false,
    },
    {
     type = "item",
     name = "battery",
     amount = 1,
     shared_probability = {
      min = 0.42000000000000004,
      max = 0.4600000000000001,
     },
     show_details_in_recipe_tooltip = false,
    },
    {
     type = "item",
     name = "stone",
     amount = 1,
     shared_probability = {
      min = 0.4600000000000001,
      max = 0.5,
     },
     show_details_in_recipe_tooltip = false,
    },
    {
     type = "item",
     name = "advanced-circuit",
     amount = 1,
     shared_probability = {
      min = 0.5,
      max = 0.53,
     },
     show_details_in_recipe_tooltip = false,
    },
    {
     type = "item",
     name = "copper-cable",
     amount = 1,
     shared_probability = {
      min = 0.53,
      max = 0.56,
     },
     show_details_in_recipe_tooltip = false,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 1,
     shared_probability = {
      min = 0.56,
      max = 0.58,
     },
     show_details_in_recipe_tooltip = false,
    },
    {
     type = "item",
     name = "low-density-structure",
     amount = 1,
     shared_probability = {
      min = 0.58,
      max = 0.59,
     },
     show_details_in_recipe_tooltip = false,
    },
    {
     type = "item",
     name = "holmium-ore",
     amount = 1,
     shared_probability = {
      min = 0.59,
      max = 0.6,
     },
     show_details_in_recipe_tooltip = false,
    },
   },
  },
  ["lightning-rod"] = {
   type = "recipe",
   name = "lightning-rod",
   categories = {
    "electromagnetics",
    "crafting",
   },
   surface_conditions = {
    {
     property = "magnetic-field",
     min = 99,
     max = 99,
    },
   },
   energy_required = 5,
   ingredients = {
    {
     type = "item",
     name = "copper-cable",
     amount = 12,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 8,
    },
    {
     type = "item",
     name = "stone-brick",
     amount = 4,
    },
   },
   results = {
    {
     type = "item",
     name = "lightning-rod",
     amount = 1,
    },
   },
   enabled = false,
  },
  ["holmium-solution"] = {
   type = "recipe",
   name = "holmium-solution",
   categories = {
    "chemistry",
   },
   subgroup = "fulgora-processes",
   order = "b[holmium]-b[holmium-solution]",
   auto_recycle = false,
   energy_required = 10,
   ingredients = {
    {
     type = "item",
     name = "holmium-ore",
     amount = 2,
    },
    {
     type = "item",
     name = "stone",
     amount = 1,
    },
    {
     type = "fluid",
     name = "water",
     amount = 10,
    },
   },
   results = {
    {
     type = "fluid",
     name = "holmium-solution",
     amount = 100,
    },
   },
   allow_productivity = true,
   main_product = "holmium-solution",
   enabled = false,
   crafting_machine_tint = {
    primary = {
     r = 0.598,
     g = 0.274,
     b = 0.501,
     a = 0.502,
    },
    secondary = {
     r = 0.524,
     g = 0.499,
     b = 0.521,
     a = 0.502,
    },
    tertiary = {
     r = 0.716,
     g = 0.716,
     b = 0.716,
     a = 0.502,
    },
    quaternary = {
     r = 0.768,
     g = 0.487,
     b = 0.684,
     a = 0.502,
    },
   },
  },
  ["holmium-plate"] = {
   type = "recipe",
   name = "holmium-plate",
   categories = {
    "crafting-with-fluid",
    "metallurgy",
   },
   subgroup = "fulgora-processes",
   auto_recycle = false,
   enabled = false,
   ingredients = {
    {
     type = "fluid",
     name = "holmium-solution",
     amount = 20,
     fluidbox_multiplier = 10,
    },
   },
   energy_required = 1,
   results = {
    {
     type = "item",
     name = "holmium-plate",
     amount = 1,
    },
   },
   allow_productivity = true,
  },
  ["electromagnetic-plant"] = {
   type = "recipe",
   name = "electromagnetic-plant",
   categories = {
    "electromagnetics",
    "advanced-crafting",
   },
   surface_conditions = {
    {
     property = "magnetic-field",
     min = 99,
    },
   },
   energy_required = 10,
   ingredients = {
    {
     type = "item",
     name = "holmium-plate",
     amount = 150,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 50,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 50,
    },
    {
     type = "item",
     name = "refined-concrete",
     amount = 50,
    },
   },
   results = {
    {
     type = "item",
     name = "electromagnetic-plant",
     amount = 1,
    },
   },
   enabled = false,
  },
  superconductor = {
   type = "recipe",
   name = "superconductor",
   categories = {
    "electromagnetics",
   },
   subgroup = "fulgora-processes",
   order = "b[holmium]-d[superconductor]",
   energy_required = 5,
   ingredients = {
    {
     type = "item",
     name = "holmium-plate",
     amount = 1,
    },
    {
     type = "item",
     name = "copper-plate",
     amount = 1,
    },
    {
     type = "item",
     name = "plastic-bar",
     amount = 1,
    },
    {
     type = "fluid",
     name = "light-oil",
     amount = 5,
    },
   },
   results = {
    {
     type = "item",
     name = "superconductor",
     amount = 2,
    },
   },
   allow_productivity = true,
   auto_recycle = false,
   enabled = false,
  },
  supercapacitor = {
   type = "recipe",
   name = "supercapacitor",
   categories = {
    "electromagnetics",
   },
   subgroup = "fulgora-processes",
   order = "b[holmium]-f[supercapacitor]",
   energy_required = 10,
   ingredients = {
    {
     type = "item",
     name = "holmium-plate",
     amount = 2,
    },
    {
     type = "item",
     name = "superconductor",
     amount = 2,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 4,
    },
    {
     type = "item",
     name = "battery",
     amount = 1,
    },
    {
     type = "fluid",
     name = "electrolyte",
     amount = 10,
    },
   },
   results = {
    {
     type = "item",
     name = "supercapacitor",
     amount = 1,
    },
   },
   allow_productivity = true,
   enabled = false,
  },
  electrolyte = {
   type = "recipe",
   name = "electrolyte",
   categories = {
    "electromagnetics",
   },
   subgroup = "fulgora-processes",
   order = "b[holmium]-e[electrolyte]",
   energy_required = 5,
   ingredients = {
    {
     type = "item",
     name = "stone",
     amount = 1,
    },
    {
     type = "fluid",
     name = "heavy-oil",
     amount = 10,
    },
    {
     type = "fluid",
     name = "holmium-solution",
     amount = 10,
    },
   },
   results = {
    {
     type = "fluid",
     name = "electrolyte",
     amount = 10,
    },
   },
   allow_productivity = true,
   enabled = false,
  },
  ["lightning-collector"] = {
   type = "recipe",
   name = "lightning-collector",
   categories = {
    "electromagnetics",
   },
   surface_conditions = {
    {
     property = "magnetic-field",
     min = 99,
     max = 99,
    },
   },
   energy_required = 5,
   ingredients = {
    {
     type = "item",
     name = "lightning-rod",
     amount = 1,
    },
    {
     type = "item",
     name = "supercapacitor",
     amount = 8,
    },
    {
     type = "item",
     name = "accumulator",
     amount = 1,
    },
    {
     type = "fluid",
     name = "electrolyte",
     amount = 80,
    },
   },
   results = {
    {
     type = "item",
     name = "lightning-collector",
     amount = 1,
    },
   },
   enabled = false,
  },
  teslagun = {
   type = "recipe",
   name = "teslagun",
   categories = {
    "electromagnetics",
   },
   energy_required = 30,
   ingredients = {
    {
     type = "item",
     name = "holmium-plate",
     amount = 10,
    },
    {
     type = "item",
     name = "superconductor",
     amount = 10,
    },
    {
     type = "item",
     name = "plastic-bar",
     amount = 30,
    },
    {
     type = "fluid",
     name = "electrolyte",
     amount = 100,
    },
   },
   results = {
    {
     type = "item",
     name = "teslagun",
     amount = 1,
    },
   },
   enabled = false,
  },
  ["tesla-turret"] = {
   type = "recipe",
   name = "tesla-turret",
   categories = {
    "electromagnetics",
   },
   energy_required = 30,
   ingredients = {
    {
     type = "item",
     name = "teslagun",
     amount = 1,
    },
    {
     type = "item",
     name = "supercapacitor",
     amount = 10,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 10,
    },
    {
     type = "item",
     name = "superconductor",
     amount = 50,
    },
    {
     type = "fluid",
     name = "electrolyte",
     amount = 500,
    },
   },
   results = {
    {
     type = "item",
     name = "tesla-turret",
     amount = 1,
    },
   },
   enabled = false,
  },
  ["tesla-ammo"] = {
   type = "recipe",
   name = "tesla-ammo",
   categories = {
    "electromagnetics",
   },
   energy_required = 30,
   ingredients = {
    {
     type = "item",
     name = "supercapacitor",
     amount = 1,
    },
    {
     type = "item",
     name = "plastic-bar",
     amount = 1,
    },
    {
     type = "fluid",
     name = "electrolyte",
     amount = 10,
    },
   },
   results = {
    {
     type = "item",
     name = "tesla-ammo",
     amount = 1,
    },
   },
   enabled = false,
  },
  ["heating-tower"] = {
   type = "recipe",
   name = "heating-tower",
   energy_required = 10,
   ingredients = {
    {
     type = "item",
     name = "boiler",
     amount = 2,
    },
    {
     type = "item",
     name = "heat-pipe",
     amount = 5,
    },
    {
     type = "item",
     name = "concrete",
     amount = 20,
    },
   },
   results = {
    {
     type = "item",
     name = "heating-tower",
     amount = 1,
    },
   },
   enabled = false,
  },
  lithium = {
   type = "recipe",
   name = "lithium",
   categories = {
    "chemistry",
    "cryogenics",
   },
   subgroup = "aquilo-processes",
   order = "c[lithium]-a[lithium]",
   auto_recycle = false,
   energy_required = 20,
   ingredients = {
    {
     type = "item",
     name = "holmium-plate",
     amount = 1,
    },
    {
     type = "fluid",
     name = "lithium-brine",
     amount = 50,
    },
    {
     type = "fluid",
     name = "ammonia",
     amount = 50,
    },
   },
   results = {
    {
     type = "item",
     name = "lithium",
     amount = 5,
    },
   },
   allow_productivity = true,
   enabled = false,
   crafting_machine_tint = {
    primary = {
     r = 0.45499999999999996,
     g = 0.837,
     b = 0.563,
     a = 1,
    },
    secondary = {
     r = 0.643,
     g = 0.668,
     b = 0.739,
     a = 1,
    },
    tertiary = {
     r = 0.591,
     g = 0.556,
     b = 0.556,
     a = 1,
    },
    quaternary = {
     r = 1,
     g = 1,
     b = 1,
     a = 1,
    },
   },
  },
  ["lithium-plate"] = {
   type = "recipe",
   name = "lithium-plate",
   categories = {
    "smelting",
   },
   subgroup = "aquilo-processes",
   order = "c[lithium]-b[lithium-plate]",
   auto_recycle = false,
   energy_required = 6.4,
   ingredients = {
    {
     type = "item",
     name = "lithium",
     amount = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "lithium-plate",
     amount = 1,
    },
   },
   allow_productivity = true,
   enabled = false,
  },
  fluoroketone = {
   type = "recipe",
   name = "fluoroketone",
   categories = {
    "cryogenics",
   },
   subgroup = "aquilo-processes",
   order = "b[fluoroketone]-a[fluoroketone]",
   auto_recycle = false,
   energy_required = 10,
   ingredients = {
    {
     type = "fluid",
     name = "fluorine",
     amount = 50,
    },
    {
     type = "fluid",
     name = "ammonia",
     amount = 50,
    },
    {
     type = "item",
     name = "solid-fuel",
     amount = 1,
    },
    {
     type = "item",
     name = "lithium",
     amount = 1,
    },
   },
   results = {
    {
     type = "fluid",
     name = "fluoroketone-hot",
     amount = 50,
     temperature = 180,
    },
   },
   allow_productivity = true,
   enabled = false,
   crafting_machine_tint = {
    primary = {
     r = 0.365,
     g = 0.8149999999999998,
     b = 0.334,
     a = 1,
    },
    secondary = {
     r = 0.772,
     g = 0.394,
     b = 0.394,
     a = 1,
    },
    tertiary = {
     r = 0.11600000000000002,
     g = 0.11600000000000002,
     b = 0.11100000000000002,
     a = 1,
    },
    quaternary = {
     r = 0.395,
     g = 0.717,
     b = 0.563,
     a = 1,
    },
   },
  },
  ["fluoroketone-cooling"] = {
   type = "recipe",
   name = "fluoroketone-cooling",
   icon = "__space-age__/graphics/icons/fluid/fluoroketone-cooling.png",
   localised_name = {
    "recipe-name.fluoroketone-cooling",
   },
   categories = {
    "cryogenics",
   },
   subgroup = "aquilo-processes",
   order = "b[fluoroketone]-b[fluoroketone-cooling]",
   auto_recycle = false,
   energy_required = 5,
   ingredients = {
    {
     type = "fluid",
     name = "fluoroketone-hot",
     amount = 10,
     ignored_by_stats = 10,
    },
   },
   results = {
    {
     type = "fluid",
     name = "fluoroketone-cold",
     amount = 10,
     temperature = -150,
     ignored_by_stats = 10,
    },
   },
   allow_productivity = false,
   enabled = false,
   crafting_machine_tint = {
    primary = {
     r = 0.45499999999999996,
     g = 0.837,
     b = 0.563,
     a = 1,
    },
    secondary = {
     r = 0.398,
     g = 0.732,
     b = 0.681,
     a = 1,
    },
    tertiary = {
     r = 0.337,
     g = 0.306,
     b = 0.306,
     a = 1,
    },
    quaternary = {
     r = 0.43600000000000005,
     g = 0.743,
     b = 0.711,
     a = 1,
    },
   },
  },
  ["cryogenic-plant"] = {
   type = "recipe",
   name = "cryogenic-plant",
   categories = {
    "cryogenics",
    "advanced-crafting",
   },
   surface_conditions = {
    {
     property = "pressure",
     min = 100,
     max = 600,
    },
   },
   energy_required = 10,
   ingredients = {
    {
     type = "item",
     name = "refined-concrete",
     amount = 40,
    },
    {
     type = "item",
     name = "superconductor",
     amount = 20,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 20,
    },
    {
     type = "item",
     name = "lithium-plate",
     amount = 20,
    },
   },
   results = {
    {
     type = "item",
     name = "cryogenic-plant",
     amount = 1,
    },
   },
   enabled = false,
   crafting_machine_tint = {
    primary = {
     r = 0.294,
     g = 0.368,
     b = 0.8619999999999999,
     a = 1,
    },
    secondary = {
     r = 0.42000000000000004,
     g = 0.851,
     b = 0.767,
     a = 1,
    },
    tertiary = {
     r = 0.26,
     g = 0.24500000000000002,
     b = 0.301,
     a = 1,
    },
    quaternary = {
     r = 0.566,
     g = 0.841,
     b = 0.769,
     a = 1,
    },
   },
  },
  ["quantum-processor"] = {
   type = "recipe",
   name = "quantum-processor",
   categories = {
    "electromagnetics",
   },
   subgroup = "aquilo-processes",
   surface_conditions = {
    {
     property = "pressure",
     max = 600,
    },
   },
   order = "c[lithium]-c[quantum-processor]",
   energy_required = 30,
   ingredients = {
    {
     type = "item",
     name = "tungsten-carbide",
     amount = 1,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 1,
    },
    {
     type = "item",
     name = "superconductor",
     amount = 1,
    },
    {
     type = "item",
     name = "carbon-fiber",
     amount = 1,
    },
    {
     type = "item",
     name = "lithium-plate",
     amount = 2,
    },
    {
     type = "fluid",
     name = "fluoroketone-cold",
     amount = 10,
     ignored_by_stats = 5,
    },
   },
   results = {
    {
     type = "item",
     name = "quantum-processor",
     amount = 1,
    },
    {
     type = "fluid",
     name = "fluoroketone-hot",
     amount = 5,
     temperature = 180,
     ignored_by_stats = 5,
     ignored_by_productivity = 5,
    },
   },
   allow_productivity = true,
   main_product = "quantum-processor",
   enabled = false,
   crafting_machine_tint = {
    primary = {
     r = 0.4600000000000001,
     g = 0.188,
     b = 0.649,
     a = 1,
    },
    secondary = {
     r = 0.489,
     g = 0.484,
     b = 0.381,
     a = 1,
    },
    tertiary = {
     r = 0.196,
     g = 0.101,
     b = 0.101,
     a = 1,
    },
    quaternary = {
     r = 0.518,
     g = 0.539,
     b = 0.993,
     a = 1,
    },
   },
  },
  ["ammoniacal-solution-separation"] = {
   type = "recipe",
   name = "ammoniacal-solution-separation",
   icon = "__space-age__/graphics/icons/fluid/ammoniacal-solution-separation.png",
   categories = {
    "chemistry",
    "cryogenics",
   },
   subgroup = "aquilo-processes",
   order = "a[ammonia]-a[ammoniacal-solution-separation]",
   auto_recycle = false,
   energy_required = 1,
   ingredients = {
    {
     type = "fluid",
     name = "ammoniacal-solution",
     amount = 50,
    },
   },
   results = {
    {
     type = "item",
     name = "ice",
     amount = 5,
    },
    {
     type = "fluid",
     name = "ammonia",
     amount = 50,
    },
   },
   allow_productivity = true,
   enabled = false,
   always_show_made_in = true,
   allow_decomposition = false,
   crafting_machine_tint = {
    primary = {
     r = 0.596,
     g = 0.764,
     b = 0.78,
     a = 1,
    },
    secondary = {
     r = 0.551,
     g = 0.762,
     b = 0.844,
     a = 1,
    },
    tertiary = {
     r = 0.596,
     g = 0.773,
     b = 0.8949999999999999,
     a = 1,
    },
    quaternary = {
     r = 0.29,
     g = 0.734,
     b = 1,
     a = 1,
    },
   },
  },
  ["fusion-reactor-equipment"] = {
   type = "recipe",
   name = "fusion-reactor-equipment",
   enabled = false,
   energy_required = 30,
   ingredients = {
    {
     type = "item",
     name = "fission-reactor-equipment",
     amount = 1,
    },
    {
     type = "item",
     name = "fusion-power-cell",
     amount = 10,
    },
    {
     type = "item",
     name = "tungsten-plate",
     amount = 250,
    },
    {
     type = "item",
     name = "carbon-fiber",
     amount = 100,
    },
    {
     type = "item",
     name = "supercapacitor",
     amount = 25,
    },
    {
     type = "item",
     name = "quantum-processor",
     amount = 250,
    },
   },
   results = {
    {
     type = "item",
     name = "fusion-reactor-equipment",
     amount = 1,
    },
   },
   crafting_machine_tint = {
    primary = {
     r = 0.298,
     g = 0.442,
     b = 0.518,
     a = 1,
    },
    secondary = {
     r = 0.8640000000000001,
     g = 0.706,
     b = 0.9019999999999999,
     a = 1,
    },
    tertiary = {
     r = 0.159,
     g = 0.136,
     b = 0.207,
     a = 1,
    },
    quaternary = {
     r = 0.945,
     g = 0.37,
     b = 1,
     a = 1,
    },
   },
  },
  ["fusion-power-cell"] = {
   type = "recipe",
   name = "fusion-power-cell",
   categories = {
    "cryogenics",
   },
   subgroup = "aquilo-processes",
   order = "c[lithium]-d[fusion-power-cell]",
   auto_recycle = false,
   energy_required = 10,
   ingredients = {
    {
     type = "item",
     name = "lithium-plate",
     amount = 5,
    },
    {
     type = "item",
     name = "holmium-plate",
     amount = 1,
    },
    {
     type = "fluid",
     name = "ammonia",
     amount = 100,
    },
   },
   results = {
    {
     type = "item",
     name = "fusion-power-cell",
     amount = 1,
    },
   },
   allow_productivity = true,
   enabled = false,
   crafting_machine_tint = {
    primary = {
     r = 0.054000000000000006,
     g = 0.897,
     b = 1,
     a = 1,
    },
    secondary = {
     r = 1,
     g = 0.779,
     b = 0.974,
     a = 1,
    },
    tertiary = {
     r = 0.497,
     g = 0.655,
     b = 0.757,
     a = 1,
    },
    quaternary = {
     r = 0.761,
     g = 0.312,
     b = 1,
     a = 1,
    },
   },
  },
  ["fusion-reactor"] = {
   type = "recipe",
   name = "fusion-reactor",
   categories = {
    "cryogenics",
   },
   surface_conditions = {
    {
     property = "pressure",
     min = 100,
     max = 600,
    },
   },
   energy_required = 60,
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "tungsten-plate",
     amount = 200,
    },
    {
     type = "item",
     name = "superconductor",
     amount = 200,
    },
    {
     type = "item",
     name = "quantum-processor",
     amount = 250,
    },
   },
   results = {
    {
     type = "item",
     name = "fusion-reactor",
     amount = 1,
    },
   },
   requester_paste_multiplier = 1,
   crafting_machine_tint = {
    primary = {
     r = 0.298,
     g = 0.442,
     b = 0.518,
     a = 1,
    },
    secondary = {
     r = 0.8640000000000001,
     g = 0.706,
     b = 0.9019999999999999,
     a = 1,
    },
    tertiary = {
     r = 0.159,
     g = 0.136,
     b = 0.207,
     a = 1,
    },
    quaternary = {
     r = 0.945,
     g = 0.37,
     b = 1,
     a = 1,
    },
   },
   auto_recycle = true,
  },
  ["fusion-generator"] = {
   type = "recipe",
   name = "fusion-generator",
   categories = {
    "cryogenics",
   },
   surface_conditions = {
    {
     property = "pressure",
     min = 100,
     max = 600,
    },
   },
   energy_required = 30,
   enabled = false,
   ingredients = {
    {
     type = "item",
     name = "tungsten-plate",
     amount = 100,
    },
    {
     type = "item",
     name = "superconductor",
     amount = 100,
    },
    {
     type = "item",
     name = "quantum-processor",
     amount = 50,
    },
   },
   results = {
    {
     type = "item",
     name = "fusion-generator",
     amount = 1,
    },
   },
   requester_paste_multiplier = 1,
   crafting_machine_tint = {
    primary = {
     r = 0.298,
     g = 0.442,
     b = 0.518,
     a = 1,
    },
    secondary = {
     r = 0.8640000000000001,
     g = 0.706,
     b = 0.9019999999999999,
     a = 1,
    },
    tertiary = {
     r = 0.159,
     g = 0.136,
     b = 0.207,
     a = 1,
    },
    quaternary = {
     r = 0.945,
     g = 0.37,
     b = 1,
     a = 1,
    },
   },
   auto_recycle = true,
  },
  ["ice-platform"] = {
   type = "recipe",
   name = "ice-platform",
   always_show_made_in = true,
   categories = {
    "crafting-with-fluid",
   },
   energy_required = 30,
   ingredients = {
    {
     type = "fluid",
     name = "ammonia",
     amount = 400,
    },
    {
     type = "item",
     name = "ice",
     amount = 50,
    },
   },
   results = {
    {
     type = "item",
     name = "ice-platform",
     amount = 1,
    },
   },
   enabled = false,
  },
  ["solid-fuel-from-ammonia"] = {
   type = "recipe",
   name = "solid-fuel-from-ammonia",
   icon = "__space-age__/graphics/icons/solid-fuel-from-ammonia.png",
   energy_required = 0.5,
   enabled = false,
   categories = {
    "chemistry",
    "cryogenics",
   },
   subgroup = "aquilo-processes",
   order = "a[ammonia]-b[solid-fuel-from-ammonia]",
   ingredients = {
    {
     type = "fluid",
     name = "ammonia",
     amount = 15,
    },
    {
     type = "fluid",
     name = "crude-oil",
     amount = 6,
    },
   },
   results = {
    {
     type = "item",
     name = "solid-fuel",
     amount = 1,
    },
   },
   allow_productivity = true,
   auto_recycle = false,
   crafting_machine_tint = {
    primary = {
     r = 0.22200000000000003,
     g = 0.188,
     b = 0.344,
     a = 1,
    },
    secondary = {
     r = 0.394,
     g = 0.481,
     b = 0.594,
     a = 1,
    },
    tertiary = {
     r = 0.37,
     g = 0.362,
     b = 0.362,
     a = 1,
    },
    quaternary = {
     r = 0.192,
     g = 0.21000000000000002,
     b = 0.308,
     a = 1,
    },
   },
  },
  ["ammonia-rocket-fuel"] = {
   type = "recipe",
   name = "ammonia-rocket-fuel",
   localised_name = {
    "recipe-name.ammonia-rocket-fuel",
   },
   icon = "__space-age__/graphics/icons/ammonia-rocket-fuel.png",
   energy_required = 10,
   enabled = false,
   categories = {
    "chemistry",
    "cryogenics",
   },
   subgroup = "aquilo-processes",
   order = "a[ammonia]-c[ammonia-rocket-fuel]",
   ingredients = {
    {
     type = "item",
     name = "solid-fuel",
     amount = 10,
    },
    {
     type = "fluid",
     name = "water",
     amount = 50,
    },
    {
     type = "fluid",
     name = "ammonia",
     amount = 500,
    },
   },
   results = {
    {
     type = "item",
     name = "rocket-fuel",
     amount = 1,
    },
   },
   allow_productivity = true,
   auto_recycle = false,
   crafting_machine_tint = {
    primary = {
     r = 0.9960000000000001,
     g = 0.742,
     b = 0.40800000000000003,
     a = 1,
    },
    secondary = {
     r = 0.446,
     g = 0.392,
     b = 0.168,
     a = 1,
    },
    tertiary = {
     r = 0.347,
     g = 0.388,
     b = 0.387,
     a = 1,
    },
    quaternary = {
     r = 0.656,
     g = 0.562,
     b = 0.264,
     a = 1,
    },
   },
  },
  foundation = {
   type = "recipe",
   name = "foundation",
   energy_required = 30,
   enabled = false,
   categories = {
    "crafting-with-fluid",
   },
   ingredients = {
    {
     type = "item",
     name = "tungsten-plate",
     amount = 4,
    },
    {
     type = "item",
     name = "lithium-plate",
     amount = 4,
    },
    {
     type = "item",
     name = "carbon-fiber",
     amount = 4,
    },
    {
     type = "item",
     name = "stone",
     amount = 20,
    },
    {
     type = "fluid",
     name = "fluoroketone-cold",
     amount = 20,
    },
   },
   results = {
    {
     type = "item",
     name = "foundation",
     amount = 1,
    },
   },
  },
  ["promethium-science-pack"] = {
   type = "recipe",
   name = "promethium-science-pack",
   energy_required = 5,
   surface_conditions = {
    {
     property = "gravity",
     min = 0,
     max = 0,
    },
   },
   enabled = false,
   allow_productivity = true,
   categories = {
    "cryogenics",
   },
   ingredients = {
    {
     type = "item",
     name = "promethium-asteroid-chunk",
     amount = 25,
    },
    {
     type = "item",
     name = "quantum-processor",
     amount = 1,
    },
    {
     type = "item",
     name = "biter-egg",
     amount = 10,
    },
   },
   results = {
    {
     type = "item",
     name = "promethium-science-pack",
     amount = 10,
    },
   },
   crafting_machine_tint = {
    primary = {
     r = 0,
     g = 0,
     b = 0.1,
     a = 1,
    },
    secondary = {
     r = 0,
     g = 0,
     b = 0.4,
     a = 1,
    },
    tertiary = {
     r = 0.1,
     g = 0.1,
     b = 0.4,
     a = 1,
    },
    quaternary = {
     r = 0,
     g = 0,
     b = 0.1,
     a = 1,
    },
   },
  },
  ["tree-seed"] = {
   type = "recipe",
   name = "tree-seed",
   categories = {
    "organic",
    "crafting",
   },
   subgroup = "nauvis-agriculture",
   order = "a[seeds]-a[tree-seed]",
   enabled = false,
   allow_productivity = true,
   energy_required = 2,
   ingredients = {
    {
     type = "item",
     name = "wood",
     amount = 2,
    },
   },
   surface_conditions = {
    {
     property = "pressure",
     min = 1000,
     max = 1000,
    },
   },
   results = {
    {
     type = "item",
     name = "tree-seed",
     amount = 1,
    },
   },
   auto_recycle = false,
   crafting_machine_tint = {
    primary = {
     r = 0.442,
     g = 0.205,
     b = 0.09,
     a = 1,
    },
    secondary = {
     r = 1,
     g = 0.5,
     b = 0,
     a = 1,
    },
   },
  },
  ["water-barrel"] = {
   type = "recipe",
   name = "water-barrel",
   localised_name = {
    "recipe-name.fill-barrel",
    {
     "fluid-name.water",
    },
   },
   categories = {
    "crafting-with-fluid",
   },
   energy_required = 0.2,
   subgroup = "fill-barrel",
   order = "a[fluid]-a[water]-a[water]",
   enabled = false,
   icons = {
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-fill.png",
     icon_size = 64,
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-fill-side-mask.png",
     icon_size = 64,
     tint = {
      r = 0,
      g = 0.34,
      b = 0.6,
      a = 0.75,
     },
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-fill-top-mask.png",
     icon_size = 64,
     tint = {
      r = 0.7,
      g = 0.7,
      b = 0.7,
      a = 0.75,
     },
    },
    {
     icon = "__base__/graphics/icons/fluid/water.png",
     icon_size = 64,
     scale = 0.25,
     shift = {
      -8,
      -8,
     },
    },
   },
   ingredients = {
    {
     type = "fluid",
     name = "water",
     amount = 50,
     ignored_by_stats = 50,
    },
    {
     type = "item",
     name = "barrel",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "water-barrel",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   allow_quality = false,
   allow_decomposition = false,
   hide_from_player_crafting = true,
   factoriopedia_alternative = "barrel",
   hide_from_signal_gui = false,
  },
  ["empty-water-barrel"] = {
   type = "recipe",
   name = "empty-water-barrel",
   localised_name = {
    "recipe-name.empty-filled-barrel",
    {
     "fluid-name.water",
    },
   },
   categories = {
    "crafting-with-fluid",
   },
   energy_required = 0.2,
   subgroup = "empty-barrel",
   auto_recycle = false,
   order = "a[fluid]-a[water]-a[water]",
   enabled = false,
   icons = {
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-empty.png",
     icon_size = 64,
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-empty-side-mask.png",
     icon_size = 64,
     tint = {
      r = 0,
      g = 0.34,
      b = 0.6,
      a = 0.75,
     },
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-empty-top-mask.png",
     icon_size = 64,
     tint = {
      r = 0.7,
      g = 0.7,
      b = 0.7,
      a = 0.75,
     },
    },
    {
     icon = "__base__/graphics/icons/fluid/water.png",
     icon_size = 64,
     scale = 0.25,
     shift = {
      7,
      8,
     },
    },
   },
   ingredients = {
    {
     type = "item",
     name = "water-barrel",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "fluid",
     name = "water",
     amount = 50,
     ignored_by_stats = 50,
    },
    {
     type = "item",
     name = "barrel",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   allow_quality = false,
   allow_decomposition = false,
   hide_from_player_crafting = true,
   factoriopedia_alternative = "barrel",
   hide_from_signal_gui = false,
   unlock_results = false,
  },
  ["sulfuric-acid-barrel"] = {
   type = "recipe",
   name = "sulfuric-acid-barrel",
   localised_name = {
    "recipe-name.fill-barrel",
    {
     "fluid-name.sulfuric-acid",
    },
   },
   categories = {
    "crafting-with-fluid",
   },
   energy_required = 0.2,
   subgroup = "fill-barrel",
   order = "a[fluid]-b[oil]-f[sulfuric-acid]",
   enabled = false,
   icons = {
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-fill.png",
     icon_size = 64,
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-fill-side-mask.png",
     icon_size = 64,
     tint = {
      r = 0.75,
      g = 0.65,
      b = 0.1,
      a = 0.75,
     },
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-fill-top-mask.png",
     icon_size = 64,
     tint = {
      r = 0.7,
      g = 1,
      b = 0.1,
      a = 0.75,
     },
    },
    {
     icon = "__base__/graphics/icons/fluid/sulfuric-acid.png",
     icon_size = 64,
     scale = 0.25,
     shift = {
      -8,
      -8,
     },
    },
   },
   ingredients = {
    {
     type = "fluid",
     name = "sulfuric-acid",
     amount = 50,
     ignored_by_stats = 50,
    },
    {
     type = "item",
     name = "barrel",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "sulfuric-acid-barrel",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   allow_quality = false,
   allow_decomposition = false,
   hide_from_player_crafting = true,
   factoriopedia_alternative = "barrel",
   hide_from_signal_gui = false,
  },
  ["empty-sulfuric-acid-barrel"] = {
   type = "recipe",
   name = "empty-sulfuric-acid-barrel",
   localised_name = {
    "recipe-name.empty-filled-barrel",
    {
     "fluid-name.sulfuric-acid",
    },
   },
   categories = {
    "crafting-with-fluid",
   },
   energy_required = 0.2,
   subgroup = "empty-barrel",
   auto_recycle = false,
   order = "a[fluid]-b[oil]-f[sulfuric-acid]",
   enabled = false,
   icons = {
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-empty.png",
     icon_size = 64,
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-empty-side-mask.png",
     icon_size = 64,
     tint = {
      r = 0.75,
      g = 0.65,
      b = 0.1,
      a = 0.75,
     },
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-empty-top-mask.png",
     icon_size = 64,
     tint = {
      r = 0.7,
      g = 1,
      b = 0.1,
      a = 0.75,
     },
    },
    {
     icon = "__base__/graphics/icons/fluid/sulfuric-acid.png",
     icon_size = 64,
     scale = 0.25,
     shift = {
      7,
      8,
     },
    },
   },
   ingredients = {
    {
     type = "item",
     name = "sulfuric-acid-barrel",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "fluid",
     name = "sulfuric-acid",
     amount = 50,
     ignored_by_stats = 50,
    },
    {
     type = "item",
     name = "barrel",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   allow_quality = false,
   allow_decomposition = false,
   hide_from_player_crafting = true,
   factoriopedia_alternative = "barrel",
   hide_from_signal_gui = false,
   unlock_results = false,
  },
  ["crude-oil-barrel"] = {
   type = "recipe",
   name = "crude-oil-barrel",
   localised_name = {
    "recipe-name.fill-barrel",
    {
     "fluid-name.crude-oil",
    },
   },
   categories = {
    "crafting-with-fluid",
   },
   energy_required = 0.2,
   subgroup = "fill-barrel",
   order = "a[fluid]-b[oil]-a[crude-oil]",
   enabled = false,
   icons = {
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-fill.png",
     icon_size = 64,
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-fill-side-mask.png",
     icon_size = 64,
     tint = {
      r = 0,
      g = 0,
      b = 0,
      a = 0.75,
     },
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-fill-top-mask.png",
     icon_size = 64,
     tint = {
      r = 0.5,
      g = 0.5,
      b = 0.5,
      a = 0.75,
     },
    },
    {
     icon = "__base__/graphics/icons/fluid/crude-oil.png",
     icon_size = 64,
     scale = 0.25,
     shift = {
      -8,
      -8,
     },
    },
   },
   ingredients = {
    {
     type = "fluid",
     name = "crude-oil",
     amount = 50,
     ignored_by_stats = 50,
    },
    {
     type = "item",
     name = "barrel",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "crude-oil-barrel",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   allow_quality = false,
   allow_decomposition = false,
   hide_from_player_crafting = true,
   factoriopedia_alternative = "barrel",
   hide_from_signal_gui = false,
  },
  ["empty-crude-oil-barrel"] = {
   type = "recipe",
   name = "empty-crude-oil-barrel",
   localised_name = {
    "recipe-name.empty-filled-barrel",
    {
     "fluid-name.crude-oil",
    },
   },
   categories = {
    "crafting-with-fluid",
   },
   energy_required = 0.2,
   subgroup = "empty-barrel",
   auto_recycle = false,
   order = "a[fluid]-b[oil]-a[crude-oil]",
   enabled = false,
   icons = {
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-empty.png",
     icon_size = 64,
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-empty-side-mask.png",
     icon_size = 64,
     tint = {
      r = 0,
      g = 0,
      b = 0,
      a = 0.75,
     },
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-empty-top-mask.png",
     icon_size = 64,
     tint = {
      r = 0.5,
      g = 0.5,
      b = 0.5,
      a = 0.75,
     },
    },
    {
     icon = "__base__/graphics/icons/fluid/crude-oil.png",
     icon_size = 64,
     scale = 0.25,
     shift = {
      7,
      8,
     },
    },
   },
   ingredients = {
    {
     type = "item",
     name = "crude-oil-barrel",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "fluid",
     name = "crude-oil",
     amount = 50,
     ignored_by_stats = 50,
    },
    {
     type = "item",
     name = "barrel",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   allow_quality = false,
   allow_decomposition = false,
   hide_from_player_crafting = true,
   factoriopedia_alternative = "barrel",
   hide_from_signal_gui = false,
   unlock_results = false,
  },
  ["heavy-oil-barrel"] = {
   type = "recipe",
   name = "heavy-oil-barrel",
   localised_name = {
    "recipe-name.fill-barrel",
    {
     "fluid-name.heavy-oil",
    },
   },
   categories = {
    "crafting-with-fluid",
   },
   energy_required = 0.2,
   subgroup = "fill-barrel",
   order = "a[fluid]-b[oil]-d[heavy-oil]",
   enabled = false,
   icons = {
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-fill.png",
     icon_size = 64,
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-fill-side-mask.png",
     icon_size = 64,
     tint = {
      r = 0.5,
      g = 0.13,
      b = 0,
      a = 0.75,
     },
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-fill-top-mask.png",
     icon_size = 64,
     tint = {
      r = 0.85,
      g = 0.6,
      b = 0.3,
      a = 0.75,
     },
    },
    {
     icon = "__base__/graphics/icons/fluid/heavy-oil.png",
     icon_size = 64,
     scale = 0.25,
     shift = {
      -8,
      -8,
     },
    },
   },
   ingredients = {
    {
     type = "fluid",
     name = "heavy-oil",
     amount = 50,
     ignored_by_stats = 50,
    },
    {
     type = "item",
     name = "barrel",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "heavy-oil-barrel",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   allow_quality = false,
   allow_decomposition = false,
   hide_from_player_crafting = true,
   factoriopedia_alternative = "barrel",
   hide_from_signal_gui = false,
  },
  ["empty-heavy-oil-barrel"] = {
   type = "recipe",
   name = "empty-heavy-oil-barrel",
   localised_name = {
    "recipe-name.empty-filled-barrel",
    {
     "fluid-name.heavy-oil",
    },
   },
   categories = {
    "crafting-with-fluid",
   },
   energy_required = 0.2,
   subgroup = "empty-barrel",
   auto_recycle = false,
   order = "a[fluid]-b[oil]-d[heavy-oil]",
   enabled = false,
   icons = {
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-empty.png",
     icon_size = 64,
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-empty-side-mask.png",
     icon_size = 64,
     tint = {
      r = 0.5,
      g = 0.13,
      b = 0,
      a = 0.75,
     },
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-empty-top-mask.png",
     icon_size = 64,
     tint = {
      r = 0.85,
      g = 0.6,
      b = 0.3,
      a = 0.75,
     },
    },
    {
     icon = "__base__/graphics/icons/fluid/heavy-oil.png",
     icon_size = 64,
     scale = 0.25,
     shift = {
      7,
      8,
     },
    },
   },
   ingredients = {
    {
     type = "item",
     name = "heavy-oil-barrel",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "fluid",
     name = "heavy-oil",
     amount = 50,
     ignored_by_stats = 50,
    },
    {
     type = "item",
     name = "barrel",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   allow_quality = false,
   allow_decomposition = false,
   hide_from_player_crafting = true,
   factoriopedia_alternative = "barrel",
   hide_from_signal_gui = false,
   unlock_results = false,
  },
  ["light-oil-barrel"] = {
   type = "recipe",
   name = "light-oil-barrel",
   localised_name = {
    "recipe-name.fill-barrel",
    {
     "fluid-name.light-oil",
    },
   },
   categories = {
    "crafting-with-fluid",
   },
   energy_required = 0.2,
   subgroup = "fill-barrel",
   order = "a[fluid]-b[oil]-c[light-oil]",
   enabled = false,
   icons = {
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-fill.png",
     icon_size = 64,
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-fill-side-mask.png",
     icon_size = 64,
     tint = {
      r = 0.57,
      g = 0.33,
      b = 0,
      a = 0.75,
     },
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-fill-top-mask.png",
     icon_size = 64,
     tint = {
      r = 1,
      g = 0.73,
      b = 0.07,
      a = 0.75,
     },
    },
    {
     icon = "__base__/graphics/icons/fluid/light-oil.png",
     icon_size = 64,
     scale = 0.25,
     shift = {
      -8,
      -8,
     },
    },
   },
   ingredients = {
    {
     type = "fluid",
     name = "light-oil",
     amount = 50,
     ignored_by_stats = 50,
    },
    {
     type = "item",
     name = "barrel",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "light-oil-barrel",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   allow_quality = false,
   allow_decomposition = false,
   hide_from_player_crafting = true,
   factoriopedia_alternative = "barrel",
   hide_from_signal_gui = false,
  },
  ["empty-light-oil-barrel"] = {
   type = "recipe",
   name = "empty-light-oil-barrel",
   localised_name = {
    "recipe-name.empty-filled-barrel",
    {
     "fluid-name.light-oil",
    },
   },
   categories = {
    "crafting-with-fluid",
   },
   energy_required = 0.2,
   subgroup = "empty-barrel",
   auto_recycle = false,
   order = "a[fluid]-b[oil]-c[light-oil]",
   enabled = false,
   icons = {
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-empty.png",
     icon_size = 64,
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-empty-side-mask.png",
     icon_size = 64,
     tint = {
      r = 0.57,
      g = 0.33,
      b = 0,
      a = 0.75,
     },
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-empty-top-mask.png",
     icon_size = 64,
     tint = {
      r = 1,
      g = 0.73,
      b = 0.07,
      a = 0.75,
     },
    },
    {
     icon = "__base__/graphics/icons/fluid/light-oil.png",
     icon_size = 64,
     scale = 0.25,
     shift = {
      7,
      8,
     },
    },
   },
   ingredients = {
    {
     type = "item",
     name = "light-oil-barrel",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "fluid",
     name = "light-oil",
     amount = 50,
     ignored_by_stats = 50,
    },
    {
     type = "item",
     name = "barrel",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   allow_quality = false,
   allow_decomposition = false,
   hide_from_player_crafting = true,
   factoriopedia_alternative = "barrel",
   hide_from_signal_gui = false,
   unlock_results = false,
  },
  ["petroleum-gas-barrel"] = {
   type = "recipe",
   name = "petroleum-gas-barrel",
   localised_name = {
    "recipe-name.fill-barrel",
    {
     "fluid-name.petroleum-gas",
    },
   },
   categories = {
    "crafting-with-fluid",
   },
   energy_required = 0.2,
   subgroup = "fill-barrel",
   order = "a[fluid]-b[oil]-b[petroleum-gas]",
   enabled = false,
   icons = {
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-fill.png",
     icon_size = 64,
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-fill-side-mask.png",
     icon_size = 64,
     tint = {
      r = 0.3,
      g = 0.1,
      b = 0.3,
      a = 0.75,
     },
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-fill-top-mask.png",
     icon_size = 64,
     tint = {
      r = 0.8,
      g = 0.8,
      b = 0.8,
      a = 0.75,
     },
    },
    {
     icon = "__base__/graphics/icons/fluid/petroleum-gas.png",
     icon_size = 64,
     scale = 0.25,
     shift = {
      -8,
      -8,
     },
    },
   },
   ingredients = {
    {
     type = "fluid",
     name = "petroleum-gas",
     amount = 50,
     ignored_by_stats = 50,
    },
    {
     type = "item",
     name = "barrel",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "petroleum-gas-barrel",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   allow_quality = false,
   allow_decomposition = false,
   hide_from_player_crafting = true,
   factoriopedia_alternative = "barrel",
   hide_from_signal_gui = false,
  },
  ["empty-petroleum-gas-barrel"] = {
   type = "recipe",
   name = "empty-petroleum-gas-barrel",
   localised_name = {
    "recipe-name.empty-filled-barrel",
    {
     "fluid-name.petroleum-gas",
    },
   },
   categories = {
    "crafting-with-fluid",
   },
   energy_required = 0.2,
   subgroup = "empty-barrel",
   auto_recycle = false,
   order = "a[fluid]-b[oil]-b[petroleum-gas]",
   enabled = false,
   icons = {
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-empty.png",
     icon_size = 64,
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-empty-side-mask.png",
     icon_size = 64,
     tint = {
      r = 0.3,
      g = 0.1,
      b = 0.3,
      a = 0.75,
     },
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-empty-top-mask.png",
     icon_size = 64,
     tint = {
      r = 0.8,
      g = 0.8,
      b = 0.8,
      a = 0.75,
     },
    },
    {
     icon = "__base__/graphics/icons/fluid/petroleum-gas.png",
     icon_size = 64,
     scale = 0.25,
     shift = {
      7,
      8,
     },
    },
   },
   ingredients = {
    {
     type = "item",
     name = "petroleum-gas-barrel",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "fluid",
     name = "petroleum-gas",
     amount = 50,
     ignored_by_stats = 50,
    },
    {
     type = "item",
     name = "barrel",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   allow_quality = false,
   allow_decomposition = false,
   hide_from_player_crafting = true,
   factoriopedia_alternative = "barrel",
   hide_from_signal_gui = false,
   unlock_results = false,
  },
  ["lubricant-barrel"] = {
   type = "recipe",
   name = "lubricant-barrel",
   localised_name = {
    "recipe-name.fill-barrel",
    {
     "fluid-name.lubricant",
    },
   },
   categories = {
    "crafting-with-fluid",
   },
   energy_required = 0.2,
   subgroup = "fill-barrel",
   order = "a[fluid]-b[oil]-e[lubricant]",
   enabled = false,
   icons = {
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-fill.png",
     icon_size = 64,
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-fill-side-mask.png",
     icon_size = 64,
     tint = {
      r = 0.15,
      g = 0.32,
      b = 0.03,
      a = 0.75,
     },
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-fill-top-mask.png",
     icon_size = 64,
     tint = {
      r = 0.43,
      g = 0.75,
      b = 0.31,
      a = 0.75,
     },
    },
    {
     icon = "__base__/graphics/icons/fluid/lubricant.png",
     icon_size = 64,
     scale = 0.25,
     shift = {
      -8,
      -8,
     },
    },
   },
   ingredients = {
    {
     type = "fluid",
     name = "lubricant",
     amount = 50,
     ignored_by_stats = 50,
    },
    {
     type = "item",
     name = "barrel",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "lubricant-barrel",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   allow_quality = false,
   allow_decomposition = false,
   hide_from_player_crafting = true,
   factoriopedia_alternative = "barrel",
   hide_from_signal_gui = false,
  },
  ["empty-lubricant-barrel"] = {
   type = "recipe",
   name = "empty-lubricant-barrel",
   localised_name = {
    "recipe-name.empty-filled-barrel",
    {
     "fluid-name.lubricant",
    },
   },
   categories = {
    "crafting-with-fluid",
   },
   energy_required = 0.2,
   subgroup = "empty-barrel",
   auto_recycle = false,
   order = "a[fluid]-b[oil]-e[lubricant]",
   enabled = false,
   icons = {
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-empty.png",
     icon_size = 64,
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-empty-side-mask.png",
     icon_size = 64,
     tint = {
      r = 0.15,
      g = 0.32,
      b = 0.03,
      a = 0.75,
     },
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-empty-top-mask.png",
     icon_size = 64,
     tint = {
      r = 0.43,
      g = 0.75,
      b = 0.31,
      a = 0.75,
     },
    },
    {
     icon = "__base__/graphics/icons/fluid/lubricant.png",
     icon_size = 64,
     scale = 0.25,
     shift = {
      7,
      8,
     },
    },
   },
   ingredients = {
    {
     type = "item",
     name = "lubricant-barrel",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "fluid",
     name = "lubricant",
     amount = 50,
     ignored_by_stats = 50,
    },
    {
     type = "item",
     name = "barrel",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   allow_quality = false,
   allow_decomposition = false,
   hide_from_player_crafting = true,
   factoriopedia_alternative = "barrel",
   hide_from_signal_gui = false,
   unlock_results = false,
  },
  ["fluoroketone-cold-barrel"] = {
   type = "recipe",
   name = "fluoroketone-cold-barrel",
   localised_name = {
    "recipe-name.fill-barrel",
    {
     "fluid-name.fluoroketone-cold",
    },
   },
   categories = {
    "crafting-with-fluid",
   },
   energy_required = 0.2,
   subgroup = "fill-barrel",
   order = "b[new-fluid]-e[aquilo]-e[fluoroketone-cold]",
   enabled = false,
   icons = {
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-fill.png",
     icon_size = 64,
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-fill-side-mask.png",
     icon_size = 64,
     tint = {
      r = 0,
      g = 0.3,
      b = 0.15,
      a = 0.75,
     },
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-fill-top-mask.png",
     icon_size = 64,
     tint = {
      r = 0.1,
      g = 0.7,
      b = 0.4,
      a = 0.75,
     },
    },
    {
     icon = "__space-age__/graphics/icons/fluid/fluoroketone-cold.png",
     icon_size = 64,
     scale = 0.25,
     shift = {
      -8,
      -8,
     },
    },
   },
   ingredients = {
    {
     type = "fluid",
     name = "fluoroketone-cold",
     amount = 50,
     ignored_by_stats = 50,
    },
    {
     type = "item",
     name = "barrel",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "fluoroketone-cold-barrel",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   allow_quality = false,
   allow_decomposition = false,
   hide_from_player_crafting = true,
   factoriopedia_alternative = "barrel",
   hide_from_signal_gui = false,
  },
  ["empty-fluoroketone-cold-barrel"] = {
   type = "recipe",
   name = "empty-fluoroketone-cold-barrel",
   localised_name = {
    "recipe-name.empty-filled-barrel",
    {
     "fluid-name.fluoroketone-cold",
    },
   },
   categories = {
    "crafting-with-fluid",
   },
   energy_required = 0.2,
   subgroup = "empty-barrel",
   auto_recycle = false,
   order = "b[new-fluid]-e[aquilo]-e[fluoroketone-cold]",
   enabled = false,
   icons = {
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-empty.png",
     icon_size = 64,
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-empty-side-mask.png",
     icon_size = 64,
     tint = {
      r = 0,
      g = 0.3,
      b = 0.15,
      a = 0.75,
     },
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-empty-top-mask.png",
     icon_size = 64,
     tint = {
      r = 0.1,
      g = 0.7,
      b = 0.4,
      a = 0.75,
     },
    },
    {
     icon = "__space-age__/graphics/icons/fluid/fluoroketone-cold.png",
     icon_size = 64,
     scale = 0.25,
     shift = {
      7,
      8,
     },
    },
   },
   ingredients = {
    {
     type = "item",
     name = "fluoroketone-cold-barrel",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "fluid",
     name = "fluoroketone-cold",
     amount = 50,
     ignored_by_stats = 50,
    },
    {
     type = "item",
     name = "barrel",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   allow_quality = false,
   allow_decomposition = false,
   hide_from_player_crafting = true,
   factoriopedia_alternative = "barrel",
   hide_from_signal_gui = false,
   unlock_results = false,
  },
  ["fluoroketone-hot-barrel"] = {
   type = "recipe",
   name = "fluoroketone-hot-barrel",
   localised_name = {
    "recipe-name.fill-barrel",
    {
     "fluid-name.fluoroketone-hot",
    },
   },
   categories = {
    "crafting-with-fluid",
   },
   energy_required = 0.2,
   subgroup = "fill-barrel",
   order = "b[new-fluid]-e[aquilo]-d[fluoroketone-hot]",
   enabled = false,
   icons = {
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-fill.png",
     icon_size = 64,
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-fill-side-mask.png",
     icon_size = 64,
     tint = {
      r = 0.3,
      g = 0.3,
      b = 0.1,
      a = 0.75,
     },
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-fill-top-mask.png",
     icon_size = 64,
     tint = {
      r = 0.4,
      g = 0.7,
      b = 0.35,
      a = 0.75,
     },
    },
    {
     icon = "__space-age__/graphics/icons/fluid/fluoroketone-hot.png",
     icon_size = 64,
     scale = 0.25,
     shift = {
      -8,
      -8,
     },
    },
   },
   ingredients = {
    {
     type = "fluid",
     name = "fluoroketone-hot",
     amount = 50,
     ignored_by_stats = 50,
    },
    {
     type = "item",
     name = "barrel",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "fluoroketone-hot-barrel",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   allow_quality = false,
   allow_decomposition = false,
   hide_from_player_crafting = true,
   factoriopedia_alternative = "barrel",
   hide_from_signal_gui = false,
  },
  ["empty-fluoroketone-hot-barrel"] = {
   type = "recipe",
   name = "empty-fluoroketone-hot-barrel",
   localised_name = {
    "recipe-name.empty-filled-barrel",
    {
     "fluid-name.fluoroketone-hot",
    },
   },
   categories = {
    "crafting-with-fluid",
   },
   energy_required = 0.2,
   subgroup = "empty-barrel",
   auto_recycle = false,
   order = "b[new-fluid]-e[aquilo]-d[fluoroketone-hot]",
   enabled = false,
   icons = {
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-empty.png",
     icon_size = 64,
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-empty-side-mask.png",
     icon_size = 64,
     tint = {
      r = 0.3,
      g = 0.3,
      b = 0.1,
      a = 0.75,
     },
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-empty-top-mask.png",
     icon_size = 64,
     tint = {
      r = 0.4,
      g = 0.7,
      b = 0.35,
      a = 0.75,
     },
    },
    {
     icon = "__space-age__/graphics/icons/fluid/fluoroketone-hot.png",
     icon_size = 64,
     scale = 0.25,
     shift = {
      7,
      8,
     },
    },
   },
   ingredients = {
    {
     type = "item",
     name = "fluoroketone-hot-barrel",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "fluid",
     name = "fluoroketone-hot",
     amount = 50,
     ignored_by_stats = 50,
    },
    {
     type = "item",
     name = "barrel",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   allow_quality = false,
   allow_decomposition = false,
   hide_from_player_crafting = true,
   factoriopedia_alternative = "barrel",
   hide_from_signal_gui = false,
   unlock_results = false,
  },
  ["speed-module-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "advanced-circuit",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 1,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "speed-module",
     amount = 1,
    },
   },
   energy_required = 0.9375,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "speed-module-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.speed-module",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/speed-module.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["speed-module-2-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "speed-module",
     amount = 1,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "advanced-circuit",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 1,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "speed-module-2",
     amount = 1,
    },
   },
   energy_required = 1.875,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "speed-module-2-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.speed-module-2",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/speed-module-2.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["speed-module-3-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "speed-module-2",
     amount = 1,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "advanced-circuit",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "tungsten-carbide",
     amount = 0,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "speed-module-3",
     amount = 1,
    },
   },
   energy_required = 3.75,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "speed-module-3-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.speed-module-3",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/speed-module-3.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["productivity-module-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "advanced-circuit",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 1,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "productivity-module",
     amount = 1,
    },
   },
   energy_required = 0.9375,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "productivity-module-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.productivity-module",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/productivity-module.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["productivity-module-2-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "productivity-module",
     amount = 1,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "advanced-circuit",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 1,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "productivity-module-2",
     amount = 1,
    },
   },
   energy_required = 1.875,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "productivity-module-2-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.productivity-module-2",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/productivity-module-2.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["productivity-module-3-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "productivity-module-2",
     amount = 1,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "advanced-circuit",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "biter-egg",
     amount = 0,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "productivity-module-3",
     amount = 1,
    },
   },
   energy_required = 3.75,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "productivity-module-3-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.productivity-module-3",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/productivity-module-3.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["efficiency-module-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "advanced-circuit",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 1,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "efficiency-module",
     amount = 1,
    },
   },
   energy_required = 0.9375,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "efficiency-module-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.efficiency-module",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/efficiency-module.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["efficiency-module-2-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "efficiency-module",
     amount = 1,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "advanced-circuit",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 1,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "efficiency-module-2",
     amount = 1,
    },
   },
   energy_required = 1.875,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "efficiency-module-2-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.efficiency-module-2",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/efficiency-module-2.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["efficiency-module-3-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "efficiency-module-2",
     amount = 1,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "advanced-circuit",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "spoilage",
     amount = 1,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "efficiency-module-3",
     amount = 1,
    },
   },
   energy_required = 3.75,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "efficiency-module-3-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.efficiency-module-3",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/efficiency-module-3.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["bulk-inserter-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 3,
     extra_count_fraction = 0.75,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 3,
     extra_count_fraction = 0.75,
    },
    {
     type = "item",
     name = "advanced-circuit",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "fast-inserter",
     amount = 0,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "bulk-inserter",
     amount = 1,
    },
   },
   energy_required = 0.03125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "bulk-inserter-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.bulk-inserter",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/bulk-inserter.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["barrel-recycling"] = {
   type = "recipe",
   subgroup = "intermediate-product",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "steel-plate",
     amount = 0,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "barrel",
     amount = 1,
    },
   },
   energy_required = 0.0625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "barrel-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.barrel",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/empty-barrel.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["night-vision-equipment-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "advanced-circuit",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 2,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "night-vision-equipment",
     amount = 1,
    },
   },
   energy_required = 0.625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "night-vision-equipment-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "equipment-name.night-vision-equipment",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/night-vision-equipment.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["belt-immunity-equipment-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "advanced-circuit",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 2,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "belt-immunity-equipment",
     amount = 1,
    },
   },
   energy_required = 0.625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "belt-immunity-equipment-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "equipment-name.belt-immunity-equipment",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/belt-immunity-equipment.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["energy-shield-equipment-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "advanced-circuit",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 2,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "energy-shield-equipment",
     amount = 1,
    },
   },
   energy_required = 0.625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "energy-shield-equipment-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "equipment-name.energy-shield-equipment",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/energy-shield-equipment.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["energy-shield-mk2-equipment-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "energy-shield-equipment",
     amount = 2,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "low-density-structure",
     amount = 1,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "energy-shield-mk2-equipment",
     amount = 1,
    },
   },
   energy_required = 0.625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "energy-shield-mk2-equipment-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "equipment-name.energy-shield-mk2-equipment",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/energy-shield-mk2-equipment.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["battery-equipment-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "battery",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 2,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "battery-equipment",
     amount = 1,
    },
   },
   energy_required = 0.625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "battery-equipment-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "equipment-name.battery-equipment",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/battery-equipment.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["battery-mk2-equipment-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "battery-equipment",
     amount = 2,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 3,
     extra_count_fraction = 0.75,
    },
    {
     type = "item",
     name = "low-density-structure",
     amount = 1,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "battery-mk2-equipment",
     amount = 1,
    },
   },
   energy_required = 0.625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "battery-mk2-equipment-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "equipment-name.battery-mk2-equipment",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/battery-mk2-equipment.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["solar-panel-equipment-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "solar-panel",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "advanced-circuit",
     amount = 0,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 1,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "solar-panel-equipment",
     amount = 1,
    },
   },
   energy_required = 0.625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "solar-panel-equipment-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "equipment-name.solar-panel-equipment",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/solar-panel-equipment.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["fission-reactor-equipment-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "processing-unit",
     amount = 50,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "low-density-structure",
     amount = 12,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "uranium-fuel-cell",
     amount = 1,
     extra_count_fraction = 0,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "fission-reactor-equipment",
     amount = 1,
    },
   },
   energy_required = 0.625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "fission-reactor-equipment-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "equipment-name.fission-reactor-equipment",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/fission-reactor-equipment.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["personal-laser-defense-equipment-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "processing-unit",
     amount = 5,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "low-density-structure",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "laser-turret",
     amount = 1,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "personal-laser-defense-equipment",
     amount = 1,
    },
   },
   energy_required = 0.625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "personal-laser-defense-equipment-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "equipment-name.personal-laser-defense-equipment",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/personal-laser-defense-equipment.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["discharge-defense-equipment-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "processing-unit",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 5,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "laser-turret",
     amount = 2,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "discharge-defense-equipment",
     amount = 1,
    },
   },
   energy_required = 0.625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "discharge-defense-equipment-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "equipment-name.discharge-defense-equipment",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/discharge-defense-equipment.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["exoskeleton-equipment-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "processing-unit",
     amount = 2,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "electric-engine-unit",
     amount = 7,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 5,
     extra_count_fraction = 0,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "exoskeleton-equipment",
     amount = 1,
    },
   },
   energy_required = 0.625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "exoskeleton-equipment-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "equipment-name.exoskeleton-equipment",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/exoskeleton-equipment.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["personal-roboport-equipment-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "advanced-circuit",
     amount = 2,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 10,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 5,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "battery",
     amount = 11,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "personal-roboport-equipment",
     amount = 1,
    },
   },
   energy_required = 0.625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "personal-roboport-equipment-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "equipment-name.personal-roboport-equipment",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/personal-roboport-equipment.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["personal-roboport-mk2-equipment-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "personal-roboport-equipment",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 12,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "superconductor",
     amount = 12,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "personal-roboport-mk2-equipment",
     amount = 1,
    },
   },
   energy_required = 1.25,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "personal-roboport-mk2-equipment-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "equipment-name.personal-roboport-mk2-equipment",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/personal-roboport-mk2-equipment.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["laser-turret-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "steel-plate",
     amount = 5,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 5,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "battery",
     amount = 3,
     extra_count_fraction = 0,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "laser-turret",
     amount = 1,
    },
   },
   energy_required = 1.25,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "laser-turret-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.laser-turret",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/laser-turret.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["flamethrower-turret-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "steel-plate",
     amount = 7,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 3,
     extra_count_fraction = 0.75,
    },
    {
     type = "item",
     name = "pipe",
     amount = 2,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "engine-unit",
     amount = 1,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "flamethrower-turret",
     amount = 1,
    },
   },
   energy_required = 1.25,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "flamethrower-turret-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.flamethrower-turret",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/flamethrower-turret.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["artillery-turret-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "tungsten-plate",
     amount = 15,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "refined-concrete",
     amount = 15,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 10,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 2,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "artillery-turret",
     amount = 1,
    },
   },
   energy_required = 2.5,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "artillery-turret-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.artillery-turret",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/artillery-turret.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["gun-turret-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 2,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "copper-plate",
     amount = 2,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "iron-plate",
     amount = 5,
     extra_count_fraction = 0,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "gun-turret",
     amount = 1,
    },
   },
   energy_required = 0.5,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "gun-turret-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.gun-turret",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/gun-turret.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["wooden-chest-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "wood",
     amount = 0,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "wooden-chest",
     amount = 1,
    },
   },
   energy_required = 0.03125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "wooden-chest-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.wooden-chest",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/wooden-chest.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["display-panel-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "iron-plate",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 0,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "display-panel",
     amount = 1,
    },
   },
   energy_required = 0.03125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "display-panel-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.display-panel",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/display-panel.png",
     icon_size = 64,
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["iron-stick-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "iron-plate",
     amount = 0,
     extra_count_fraction = 0.125,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "iron-stick",
     amount = 1,
    },
   },
   energy_required = 0.015625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "iron-stick-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.iron-stick",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/iron-stick.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["stone-furnace-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "stone",
     amount = 1,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "stone-furnace",
     amount = 1,
    },
   },
   energy_required = 0.03125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "stone-furnace-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.stone-furnace",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/stone-furnace.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["boiler-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "stone-furnace",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "pipe",
     amount = 1,
     extra_count_fraction = 0,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "boiler",
     amount = 1,
    },
   },
   energy_required = 0.03125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "boiler-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.boiler",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/boiler.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["steam-engine-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 2,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "pipe",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "iron-plate",
     amount = 2,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "steam-engine",
     amount = 1,
    },
   },
   energy_required = 0.03125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "steam-engine-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.steam-engine",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/steam-engine.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["iron-gear-wheel-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "iron-plate",
     amount = 0,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 1,
    },
   },
   energy_required = 0.03125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "iron-gear-wheel-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.iron-gear-wheel",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/iron-gear-wheel.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["electronic-circuit-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "iron-plate",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "copper-cable",
     amount = 0,
     extra_count_fraction = 0.75,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "electronic-circuit",
     amount = 1,
    },
   },
   energy_required = 0.03125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "electronic-circuit-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.electronic-circuit",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/electronic-circuit.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["transport-belt-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "iron-plate",
     amount = 0,
     extra_count_fraction = 0.125,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 0,
     extra_count_fraction = 0.125,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "transport-belt",
     amount = 1,
    },
   },
   energy_required = 0.015625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "transport-belt-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.transport-belt",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/transport-belt.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["electric-mining-drill-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "electronic-circuit",
     amount = 0,
     extra_count_fraction = 0.75,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "iron-plate",
     amount = 2,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "electric-mining-drill",
     amount = 1,
    },
   },
   energy_required = 0.125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "electric-mining-drill-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.electric-mining-drill",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/electric-mining-drill.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["burner-mining-drill-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 0,
     extra_count_fraction = 0.75,
    },
    {
     type = "item",
     name = "stone-furnace",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "iron-plate",
     amount = 0,
     extra_count_fraction = 0.75,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "burner-mining-drill",
     amount = 1,
    },
   },
   energy_required = 0.125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "burner-mining-drill-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.burner-mining-drill",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/burner-mining-drill.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["inserter-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "electronic-circuit",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "iron-plate",
     amount = 0,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "inserter",
     amount = 1,
    },
   },
   energy_required = 0.03125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "inserter-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.inserter",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/inserter.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["fast-inserter-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "electronic-circuit",
     amount = 0,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "iron-plate",
     amount = 0,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "inserter",
     amount = 0,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "fast-inserter",
     amount = 1,
    },
   },
   energy_required = 0.03125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "fast-inserter-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.fast-inserter",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/fast-inserter.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["long-handed-inserter-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "iron-plate",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "inserter",
     amount = 0,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "long-handed-inserter",
     amount = 1,
    },
   },
   energy_required = 0.03125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "long-handed-inserter-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.long-handed-inserter",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/long-handed-inserter.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["burner-inserter-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "iron-plate",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 0,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "burner-inserter",
     amount = 1,
    },
   },
   energy_required = 0.03125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "burner-inserter-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.burner-inserter",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/burner-inserter.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["pipe-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "iron-plate",
     amount = 0,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "pipe",
     amount = 1,
    },
   },
   energy_required = 0.03125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "pipe-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.pipe",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/pipe.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["offshore-pump-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "pipe",
     amount = 0,
     extra_count_fraction = 0.75,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 0,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "offshore-pump",
     amount = 1,
    },
   },
   energy_required = 0.03125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "offshore-pump-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.offshore-pump",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/offshore-pump.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["copper-cable-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "copper-plate",
     amount = 0,
     extra_count_fraction = 0.125,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "copper-cable",
     amount = 1,
    },
   },
   energy_required = 0.015625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "copper-cable-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.copper-cable",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/copper-cable.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["small-electric-pole-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "wood",
     amount = 0,
     extra_count_fraction = 0.125,
    },
    {
     type = "item",
     name = "copper-cable",
     amount = 0,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "small-electric-pole",
     amount = 1,
    },
   },
   energy_required = 0.015625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "small-electric-pole-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.small-electric-pole",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/small-electric-pole.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["submachine-gun-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 2,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "copper-plate",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "iron-plate",
     amount = 2,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "submachine-gun",
     amount = 1,
    },
   },
   energy_required = 0.625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "submachine-gun-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.submachine-gun",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/submachine-gun.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["firearm-magazine-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "iron-plate",
     amount = 1,
     extra_count_fraction = 0,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "firearm-magazine",
     amount = 1,
    },
   },
   energy_required = 0.0625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "firearm-magazine-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.firearm-magazine",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/firearm-magazine.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["light-armor-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "iron-plate",
     amount = 10,
     extra_count_fraction = 0,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "light-armor",
     amount = 1,
    },
   },
   energy_required = 0.1875,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "light-armor-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.light-armor",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/light-armor.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["radar-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "electronic-circuit",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "iron-plate",
     amount = 2,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "radar",
     amount = 1,
    },
   },
   energy_required = 0.03125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "radar-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.radar",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/radar.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["small-lamp-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "electronic-circuit",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "copper-cable",
     amount = 0,
     extra_count_fraction = 0.75,
    },
    {
     type = "item",
     name = "iron-plate",
     amount = 0,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "small-lamp",
     amount = 1,
    },
   },
   energy_required = 0.03125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "small-lamp-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.small-lamp",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/small-lamp.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["pipe-to-ground-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "pipe",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "iron-plate",
     amount = 0,
     extra_count_fraction = 0.625,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "pipe-to-ground",
     amount = 1,
    },
   },
   energy_required = 0.015625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "pipe-to-ground-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.pipe-to-ground",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/pipe-to-ground.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["assembling-machine-1-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "electronic-circuit",
     amount = 0,
     extra_count_fraction = 0.75,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "iron-plate",
     amount = 2,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "assembling-machine-1",
     amount = 1,
    },
   },
   energy_required = 0.03125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "assembling-machine-1-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.assembling-machine-1",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/assembling-machine-1.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["repair-pack-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "electronic-circuit",
     amount = 0,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 0,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "repair-pack",
     amount = 1,
    },
   },
   energy_required = 0.03125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "repair-pack-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.repair-pack",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/repair-pack.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["lab-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "electronic-circuit",
     amount = 2,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 2,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "transport-belt",
     amount = 1,
     extra_count_fraction = 0,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "lab",
     amount = 1,
    },
   },
   energy_required = 0.125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "lab-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.lab",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/lab.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["stone-wall-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "stone-brick",
     amount = 1,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "stone-wall",
     amount = 1,
    },
   },
   energy_required = 0.03125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "stone-wall-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.stone-wall",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/wall.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["assembling-machine-2-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "steel-plate",
     amount = 0,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 0,
     extra_count_fraction = 0.75,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "assembling-machine-1",
     amount = 0,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "assembling-machine-2",
     amount = 1,
    },
   },
   energy_required = 0.03125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "assembling-machine-2-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.assembling-machine-2",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/assembling-machine-2.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["splitter-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "electronic-circuit",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "iron-plate",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "transport-belt",
     amount = 1,
     extra_count_fraction = 0,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "splitter",
     amount = 1,
    },
   },
   energy_required = 0.0625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "splitter-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.splitter",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/splitter.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["underground-belt-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "iron-plate",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "transport-belt",
     amount = 0,
     extra_count_fraction = 0.625,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "underground-belt",
     amount = 1,
    },
   },
   energy_required = 0.03125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "underground-belt-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.underground-belt",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/underground-belt.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["loader-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "inserter",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "iron-plate",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "transport-belt",
     amount = 1,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "loader",
     amount = 1,
    },
   },
   energy_required = 0.0625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "loader-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.loader",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/loader.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["car-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "engine-unit",
     amount = 2,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "iron-plate",
     amount = 5,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 1,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "car",
     amount = 1,
    },
   },
   energy_required = 0.125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "car-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.car",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/car.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["engine-unit-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "steel-plate",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "pipe",
     amount = 0,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "engine-unit",
     amount = 1,
    },
   },
   energy_required = 0.625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "engine-unit-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.engine-unit",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/engine-unit.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["iron-chest-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "iron-plate",
     amount = 2,
     extra_count_fraction = 0,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "iron-chest",
     amount = 1,
    },
   },
   energy_required = 0.03125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "iron-chest-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.iron-chest",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/iron-chest.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["big-electric-pole-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "iron-stick",
     amount = 2,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "copper-cable",
     amount = 1,
     extra_count_fraction = 0,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "big-electric-pole",
     amount = 1,
    },
   },
   energy_required = 0.03125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "big-electric-pole-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.big-electric-pole",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/big-electric-pole.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["medium-electric-pole-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "iron-stick",
     amount = 1,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 0,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "copper-cable",
     amount = 0,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "medium-electric-pole",
     amount = 1,
    },
   },
   energy_required = 0.03125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "medium-electric-pole-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.medium-electric-pole",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/medium-electric-pole.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["shotgun-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "iron-plate",
     amount = 3,
     extra_count_fraction = 0.75,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "copper-plate",
     amount = 2,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "wood",
     amount = 1,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "shotgun",
     amount = 1,
    },
   },
   energy_required = 0.625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "shotgun-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.shotgun",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/shotgun.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["shotgun-shell-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "copper-plate",
     amount = 0,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "iron-plate",
     amount = 0,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "shotgun-shell",
     amount = 1,
    },
   },
   energy_required = 0.1875,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "shotgun-shell-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.shotgun-shell",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/shotgun-shell.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["piercing-rounds-magazine-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "firearm-magazine",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 0,
     extra_count_fraction = 0.125,
    },
    {
     type = "item",
     name = "copper-plate",
     amount = 0,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "piercing-rounds-magazine",
     amount = 1,
    },
   },
   energy_required = 0.1875,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "piercing-rounds-magazine-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.piercing-rounds-magazine",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/piercing-rounds-magazine.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["grenade-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "iron-plate",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "coal",
     amount = 2,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "grenade",
     amount = 1,
    },
   },
   energy_required = 0.5,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "grenade-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.grenade",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/grenade.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["steel-furnace-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "steel-plate",
     amount = 1,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "stone-brick",
     amount = 2,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "steel-furnace",
     amount = 1,
    },
   },
   energy_required = 0.1875,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "steel-furnace-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.steel-furnace",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/steel-furnace.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["gate-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "stone-wall",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 0,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 0,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "gate",
     amount = 1,
    },
   },
   energy_required = 0.03125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "gate-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.gate",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/gate.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["heavy-armor-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "copper-plate",
     amount = 25,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 12,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "heavy-armor",
     amount = 1,
    },
   },
   energy_required = 0.5,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "heavy-armor-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.heavy-armor",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/heavy-armor.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["steel-chest-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "steel-plate",
     amount = 2,
     extra_count_fraction = 0,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "steel-chest",
     amount = 1,
    },
   },
   energy_required = 0.03125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "steel-chest-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.steel-chest",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/steel-chest.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["fast-underground-belt-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 5,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "underground-belt",
     amount = 0,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "fast-underground-belt",
     amount = 1,
    },
   },
   energy_required = 0.0625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "fast-underground-belt-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.fast-underground-belt",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/fast-underground-belt.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["fast-splitter-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "splitter",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 2,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 2,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "fast-splitter",
     amount = 1,
    },
   },
   energy_required = 0.125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "fast-splitter-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.fast-splitter",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/fast-splitter.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["concrete-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "stone-brick",
     amount = 0,
     extra_count_fraction = 0.125,
    },
    {
     type = "item",
     name = "iron-ore",
     amount = 0,
     extra_count_fraction = 0.025,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "concrete",
     amount = 1,
    },
   },
   energy_required = 0.0625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "concrete-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.concrete",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/concrete.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.85,
     0.85,
     0.85,
    },
    quaternary = {
     0,
     0.34,
     0.6,
    },
   },
  },
  ["hazard-concrete-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "stone-brick",
     amount = 0,
     extra_count_fraction = 0.125,
    },
    {
     type = "item",
     name = "iron-ore",
     amount = 0,
     extra_count_fraction = 0.025,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "hazard-concrete",
     amount = 1,
    },
   },
   energy_required = 0.0625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "hazard-concrete-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.hazard-concrete",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/hazard-concrete.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.85,
     0.85,
     0.85,
    },
    quaternary = {
     0,
     0.34,
     0.6,
    },
   },
  },
  ["refined-concrete-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "concrete",
     amount = 0,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "iron-stick",
     amount = 0,
     extra_count_fraction = 0.2,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 0,
     extra_count_fraction = 0.025,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "refined-concrete",
     amount = 1,
    },
   },
   energy_required = 0.09375,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "refined-concrete-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.refined-concrete",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/refined-concrete.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.85,
     0.85,
     0.85,
    },
    quaternary = {
     0,
     0.34,
     0.6,
    },
   },
  },
  ["refined-hazard-concrete-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "concrete",
     amount = 0,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "iron-stick",
     amount = 0,
     extra_count_fraction = 0.2,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 0,
     extra_count_fraction = 0.025,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "refined-hazard-concrete",
     amount = 1,
    },
   },
   energy_required = 0.09375,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "refined-hazard-concrete-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.refined-hazard-concrete",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/refined-hazard-concrete.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.85,
     0.85,
     0.85,
    },
    quaternary = {
     0,
     0.34,
     0.6,
    },
   },
  },
  ["fast-transport-belt-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "transport-belt",
     amount = 0,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "fast-transport-belt",
     amount = 1,
    },
   },
   energy_required = 0.03125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "fast-transport-belt-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.fast-transport-belt",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/fast-transport-belt.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["solar-panel-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "steel-plate",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 3,
     extra_count_fraction = 0.75,
    },
    {
     type = "item",
     name = "copper-plate",
     amount = 1,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "solar-panel",
     amount = 1,
    },
   },
   energy_required = 0.625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "solar-panel-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.solar-panel",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/solar-panel.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["rail-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "stone",
     amount = 0,
     extra_count_fraction = 0.125,
    },
    {
     type = "item",
     name = "iron-stick",
     amount = 0,
     extra_count_fraction = 0.125,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 0,
     extra_count_fraction = 0.125,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "rail",
     amount = 1,
    },
   },
   energy_required = 0.015625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "rail-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.rail",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/rail.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["locomotive-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "engine-unit",
     amount = 5,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 2,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 7,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "locomotive",
     amount = 1,
    },
   },
   energy_required = 0.25,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "locomotive-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.locomotive",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/locomotive.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["cargo-wagon-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 2,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "iron-plate",
     amount = 5,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 5,
     extra_count_fraction = 0,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "cargo-wagon",
     amount = 1,
    },
   },
   energy_required = 0.0625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "cargo-wagon-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.cargo-wagon",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/cargo-wagon.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["rail-signal-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "electronic-circuit",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "iron-plate",
     amount = 1,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "rail-signal",
     amount = 1,
    },
   },
   energy_required = 0.03125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "rail-signal-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.rail-signal",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/rail-signal.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["rail-chain-signal-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "electronic-circuit",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "iron-plate",
     amount = 1,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "rail-chain-signal",
     amount = 1,
    },
   },
   energy_required = 0.03125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "rail-chain-signal-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.rail-chain-signal",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/rail-chain-signal.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["train-stop-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "electronic-circuit",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "iron-plate",
     amount = 1,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "iron-stick",
     amount = 1,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 0,
     extra_count_fraction = 0.75,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "train-stop",
     amount = 1,
    },
   },
   energy_required = 0.03125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "train-stop-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.train-stop",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/train-stop.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["arithmetic-combinator-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "copper-cable",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 1,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "arithmetic-combinator",
     amount = 1,
    },
   },
   energy_required = 0.03125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "arithmetic-combinator-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.arithmetic-combinator",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/arithmetic-combinator.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["decider-combinator-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "copper-cable",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 1,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "decider-combinator",
     amount = 1,
    },
   },
   energy_required = 0.03125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "decider-combinator-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.decider-combinator",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/decider-combinator.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["constant-combinator-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "copper-cable",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 0,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "constant-combinator",
     amount = 1,
    },
   },
   energy_required = 0.03125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "constant-combinator-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.constant-combinator",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/constant-combinator.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["selector-combinator-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "advanced-circuit",
     amount = 0,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "decider-combinator",
     amount = 1,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "selector-combinator",
     amount = 1,
    },
   },
   energy_required = 0.03125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "selector-combinator-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.selector-combinator",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/selector-combinator.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["power-switch-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "iron-plate",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "copper-cable",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 0,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "power-switch",
     amount = 1,
    },
   },
   energy_required = 0.125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "power-switch-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.power-switch",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/power-switch.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["programmable-speaker-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "iron-plate",
     amount = 0,
     extra_count_fraction = 0.75,
    },
    {
     type = "item",
     name = "iron-stick",
     amount = 1,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "copper-cable",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 1,
     extra_count_fraction = 0,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "programmable-speaker",
     amount = 1,
    },
   },
   energy_required = 0.125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "programmable-speaker-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.programmable-speaker",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/programmable-speaker.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["poison-capsule-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "steel-plate",
     amount = 0,
     extra_count_fraction = 0.75,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 0,
     extra_count_fraction = 0.75,
    },
    {
     type = "item",
     name = "coal",
     amount = 2,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "poison-capsule",
     amount = 1,
    },
   },
   energy_required = 0.5,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "poison-capsule-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.poison-capsule",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/poison-capsule.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["slowdown-capsule-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "steel-plate",
     amount = 0,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 0,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "coal",
     amount = 1,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "slowdown-capsule",
     amount = 1,
    },
   },
   energy_required = 0.5,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "slowdown-capsule-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.slowdown-capsule",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/slowdown-capsule.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["cluster-grenade-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "grenade",
     amount = 1,
     extra_count_fraction = 0.75,
    },
    {
     type = "item",
     name = "explosives",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 1,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "cluster-grenade",
     amount = 1,
    },
   },
   energy_required = 0.5,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "cluster-grenade-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.cluster-grenade",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/cluster-grenade.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["defender-capsule-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "piercing-rounds-magazine",
     amount = 0,
     extra_count_fraction = 0.75,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 0,
     extra_count_fraction = 0.75,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 0,
     extra_count_fraction = 0.75,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "defender-capsule",
     amount = 1,
    },
   },
   energy_required = 0.5,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "defender-capsule-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.defender-capsule",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/defender-capsule.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["distractor-capsule-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "defender-capsule",
     amount = 1,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "advanced-circuit",
     amount = 0,
     extra_count_fraction = 0.75,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "distractor-capsule",
     amount = 1,
    },
   },
   energy_required = 0.9375,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "distractor-capsule-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.distractor-capsule",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/distractor-capsule.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["destroyer-capsule-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "distractor-capsule",
     amount = 1,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 1,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 0,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "destroyer-capsule",
     amount = 1,
    },
   },
   energy_required = 0.9375,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "destroyer-capsule-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.destroyer-capsule",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/destroyer-capsule.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["cliff-explosives-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "explosives",
     amount = 2,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "calcite",
     amount = 2,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "grenade",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "barrel",
     amount = 0,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "cliff-explosives",
     amount = 1,
    },
   },
   energy_required = 0.5,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "cliff-explosives-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.cliff-explosives",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/cliff-explosives.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["uranium-rounds-magazine-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "piercing-rounds-magazine",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "uranium-238",
     amount = 0,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "uranium-rounds-magazine",
     amount = 1,
    },
   },
   energy_required = 0.625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "uranium-rounds-magazine-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.uranium-rounds-magazine",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/uranium-rounds-magazine.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["rocket-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "explosives",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "iron-plate",
     amount = 0,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "rocket",
     amount = 1,
    },
   },
   energy_required = 0.25,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "rocket-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.rocket",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/rocket.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["explosive-rocket-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "rocket",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "explosives",
     amount = 0,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "explosive-rocket",
     amount = 1,
    },
   },
   energy_required = 0.5,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "explosive-rocket-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.explosive-rocket",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/explosive-rocket.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["atomic-bomb-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "processing-unit",
     amount = 2,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "explosives",
     amount = 2,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "uranium-235",
     amount = 25,
     extra_count_fraction = 0,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "atomic-bomb",
     amount = 1,
    },
   },
   energy_required = 3.125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "atomic-bomb-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.atomic-bomb",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/atomic-bomb.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["piercing-shotgun-shell-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "shotgun-shell",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "copper-plate",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 0,
     extra_count_fraction = 0.125,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "piercing-shotgun-shell",
     amount = 1,
    },
   },
   energy_required = 0.25,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "piercing-shotgun-shell-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.piercing-shotgun-shell",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/piercing-shotgun-shell.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["cannon-shell-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "steel-plate",
     amount = 0,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "plastic-bar",
     amount = 0,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "explosives",
     amount = 0,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "cannon-shell",
     amount = 1,
    },
   },
   energy_required = 0.5,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "cannon-shell-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.cannon-shell",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/cannon-shell.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["explosive-cannon-shell-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "steel-plate",
     amount = 0,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "plastic-bar",
     amount = 0,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "explosives",
     amount = 0,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "explosive-cannon-shell",
     amount = 1,
    },
   },
   energy_required = 0.5,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "explosive-cannon-shell-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.explosive-cannon-shell",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/explosive-cannon-shell.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["uranium-cannon-shell-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "cannon-shell",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "uranium-238",
     amount = 0,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "uranium-cannon-shell",
     amount = 1,
    },
   },
   energy_required = 0.75,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "uranium-cannon-shell-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.uranium-cannon-shell",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/uranium-cannon-shell.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["explosive-uranium-cannon-shell-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "explosive-cannon-shell",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "uranium-238",
     amount = 0,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "explosive-uranium-cannon-shell",
     amount = 1,
    },
   },
   energy_required = 0.75,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "explosive-uranium-cannon-shell-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.explosive-uranium-cannon-shell",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/explosive-uranium-cannon-shell.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["artillery-shell-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "radar",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "calcite",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "tungsten-plate",
     amount = 1,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "explosives",
     amount = 2,
     extra_count_fraction = 0,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "artillery-shell",
     amount = 1,
    },
   },
   energy_required = 0.9375,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "artillery-shell-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.artillery-shell",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/artillery-shell.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["express-transport-belt-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 2,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "fast-transport-belt",
     amount = 0,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "express-transport-belt",
     amount = 1,
    },
   },
   energy_required = 0.03125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "express-transport-belt-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.express-transport-belt",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/express-transport-belt.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.7150000000000001,
     0.875,
     0.655,
    },
    quaternary = {
     0.15,
     0.32,
     0.03,
    },
   },
  },
  ["assembling-machine-3-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "assembling-machine-2",
     amount = 0,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "speed-module",
     amount = 1,
     extra_count_fraction = 0,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "assembling-machine-3",
     amount = 1,
    },
   },
   energy_required = 0.03125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "assembling-machine-3-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.assembling-machine-3",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/assembling-machine-3.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["tank-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "engine-unit",
     amount = 8,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 12,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 3,
     extra_count_fraction = 0.75,
    },
    {
     type = "item",
     name = "advanced-circuit",
     amount = 2,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "tank",
     amount = 1,
    },
   },
   energy_required = 0.3125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "tank-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.tank",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/tank.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["spidertron-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "exoskeleton-equipment",
     amount = 1,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "fission-reactor-equipment",
     amount = 0,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "rocket-turret",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "radar",
     amount = 0,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "raw-fish",
     amount = 0,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "spidertron",
     amount = 1,
    },
   },
   energy_required = 0.625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "spidertron-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.spidertron",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/spidertron.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["fluid-wagon-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 2,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 4,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "pipe",
     amount = 2,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "storage-tank",
     amount = 0,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "fluid-wagon",
     amount = 1,
    },
   },
   energy_required = 0.09375,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "fluid-wagon-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.fluid-wagon",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/fluid-wagon.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["artillery-wagon-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "engine-unit",
     amount = 15,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "tungsten-plate",
     amount = 15,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "refined-concrete",
     amount = 15,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 10,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 2,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "artillery-wagon",
     amount = 1,
    },
   },
   energy_required = 0.25,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "artillery-wagon-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.artillery-wagon",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/artillery-wagon.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["modular-armor-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "advanced-circuit",
     amount = 7,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 12,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "modular-armor",
     amount = 1,
    },
   },
   energy_required = 0.9375,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "modular-armor-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.modular-armor",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/modular-armor.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["power-armor-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "processing-unit",
     amount = 10,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "electric-engine-unit",
     amount = 5,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 10,
     extra_count_fraction = 0,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "power-armor",
     amount = 1,
    },
   },
   energy_required = 1.25,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "power-armor-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.power-armor",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/power-armor.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["power-armor-mk2-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "efficiency-module",
     amount = 25,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "speed-module",
     amount = 25,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 15,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "electric-engine-unit",
     amount = 10,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "low-density-structure",
     amount = 7,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "power-armor-mk2",
     amount = 1,
    },
   },
   energy_required = 1.5625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "power-armor-mk2-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.power-armor-mk2",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/power-armor-mk2.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["flamethrower-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "steel-plate",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 2,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "flamethrower",
     amount = 1,
    },
   },
   energy_required = 0.625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "flamethrower-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.flamethrower",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/flamethrower.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["land-mine-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "steel-plate",
     amount = 0,
     extra_count_fraction = 0.0625,
    },
    {
     type = "item",
     name = "explosives",
     amount = 0,
     extra_count_fraction = 0.125,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "land-mine",
     amount = 1,
    },
   },
   energy_required = 0.078125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "land-mine-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.land-mine",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/land-mine.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["rocket-launcher-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "iron-plate",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 1,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "rocket-launcher",
     amount = 1,
    },
   },
   energy_required = 0.625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "rocket-launcher-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.rocket-launcher",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/rocket-launcher.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["combat-shotgun-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "steel-plate",
     amount = 3,
     extra_count_fraction = 0.75,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "copper-plate",
     amount = 2,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "wood",
     amount = 2,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "combat-shotgun",
     amount = 1,
    },
   },
   energy_required = 0.625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "combat-shotgun-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.combat-shotgun",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/combat-shotgun.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["express-underground-belt-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 10,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "fast-underground-belt",
     amount = 0,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "express-underground-belt",
     amount = 1,
    },
   },
   energy_required = 0.0625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "express-underground-belt-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.express-underground-belt",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/express-underground-belt.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.7150000000000001,
     0.875,
     0.655,
    },
    quaternary = {
     0.15,
     0.32,
     0.03,
    },
   },
  },
  ["fast-loader-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "fast-transport-belt",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "loader",
     amount = 0,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "fast-loader",
     amount = 1,
    },
   },
   energy_required = 0.1875,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "fast-loader-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.fast-loader",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/fast-loader.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["express-loader-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "express-transport-belt",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "fast-loader",
     amount = 0,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "express-loader",
     amount = 1,
    },
   },
   energy_required = 0.625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "express-loader-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.express-loader",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/express-loader.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["express-splitter-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "fast-splitter",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 2,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "advanced-circuit",
     amount = 2,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "express-splitter",
     amount = 1,
    },
   },
   energy_required = 0.125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "express-splitter-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.express-splitter",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/express-splitter.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.7150000000000001,
     0.875,
     0.655,
    },
    quaternary = {
     0.15,
     0.32,
     0.03,
    },
   },
  },
  ["advanced-circuit-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "electronic-circuit",
     amount = 0,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "plastic-bar",
     amount = 0,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "copper-cable",
     amount = 1,
     extra_count_fraction = 0,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "advanced-circuit",
     amount = 1,
    },
   },
   energy_required = 0.375,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "advanced-circuit-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.advanced-circuit",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/advanced-circuit.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["processing-unit-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "electronic-circuit",
     amount = 5,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "advanced-circuit",
     amount = 0,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "processing-unit",
     amount = 1,
    },
   },
   energy_required = 0.625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "processing-unit-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.processing-unit",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/processing-unit.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.85,
     1,
     0.55,
    },
    quaternary = {
     0.75,
     0.65,
     0.1,
    },
   },
  },
  ["logistic-robot-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "flying-robot-frame",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "advanced-circuit",
     amount = 0,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "logistic-robot",
     amount = 1,
    },
   },
   energy_required = 0.03125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "logistic-robot-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.logistic-robot",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/logistic-robot.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["construction-robot-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "flying-robot-frame",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 0,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "construction-robot",
     amount = 1,
    },
   },
   energy_required = 0.03125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "construction-robot-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.construction-robot",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/construction-robot.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["passive-provider-chest-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "steel-chest",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 0,
     extra_count_fraction = 0.75,
    },
    {
     type = "item",
     name = "advanced-circuit",
     amount = 0,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "passive-provider-chest",
     amount = 1,
    },
   },
   energy_required = 0.03125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "passive-provider-chest-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.passive-provider-chest",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/passive-provider-chest.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["active-provider-chest-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "steel-chest",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 0,
     extra_count_fraction = 0.75,
    },
    {
     type = "item",
     name = "advanced-circuit",
     amount = 0,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "active-provider-chest",
     amount = 1,
    },
   },
   energy_required = 0.03125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "active-provider-chest-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.active-provider-chest",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/active-provider-chest.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["storage-chest-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "steel-chest",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 0,
     extra_count_fraction = 0.75,
    },
    {
     type = "item",
     name = "advanced-circuit",
     amount = 0,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "storage-chest",
     amount = 1,
    },
   },
   energy_required = 0.03125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "storage-chest-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.storage-chest",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/storage-chest.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["buffer-chest-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "steel-chest",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 0,
     extra_count_fraction = 0.75,
    },
    {
     type = "item",
     name = "advanced-circuit",
     amount = 0,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "buffer-chest",
     amount = 1,
    },
   },
   energy_required = 0.03125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "buffer-chest-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.buffer-chest",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/buffer-chest.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["requester-chest-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "steel-chest",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 0,
     extra_count_fraction = 0.75,
    },
    {
     type = "item",
     name = "advanced-circuit",
     amount = 0,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "requester-chest",
     amount = 1,
    },
   },
   energy_required = 0.03125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "requester-chest-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.requester-chest",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/requester-chest.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["rocket-silo-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "steel-plate",
     amount = 250,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "concrete",
     amount = 250,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "pipe",
     amount = 25,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 50,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "electric-engine-unit",
     amount = 50,
     extra_count_fraction = 0,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "rocket-silo",
     amount = 1,
    },
   },
   energy_required = 1.875,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "rocket-silo-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.rocket-silo",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/rocket-silo.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["cargo-landing-pad-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "concrete",
     amount = 50,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 6,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 2,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "cargo-landing-pad",
     amount = 1,
    },
   },
   energy_required = 1.875,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "cargo-landing-pad-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.cargo-landing-pad",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/cargo-landing-pad.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["roboport-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "steel-plate",
     amount = 11,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 11,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "advanced-circuit",
     amount = 11,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "roboport",
     amount = 1,
    },
   },
   energy_required = 0.3125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "roboport-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.roboport",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/roboport.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["substation-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "steel-plate",
     amount = 2,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "advanced-circuit",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "copper-cable",
     amount = 1,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "substation",
     amount = 1,
    },
   },
   energy_required = 0.03125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "substation-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.substation",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/substation.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["accumulator-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "iron-plate",
     amount = 0,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "battery",
     amount = 1,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "accumulator",
     amount = 1,
    },
   },
   energy_required = 0.625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "accumulator-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.accumulator",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/accumulator.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["electric-furnace-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "steel-plate",
     amount = 2,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "advanced-circuit",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "stone-brick",
     amount = 2,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "electric-furnace",
     amount = 1,
    },
   },
   energy_required = 0.3125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "electric-furnace-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.electric-furnace",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/electric-furnace.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["beacon-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "electronic-circuit",
     amount = 5,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "advanced-circuit",
     amount = 5,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 2,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "copper-cable",
     amount = 2,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "beacon",
     amount = 1,
    },
   },
   energy_required = 0.9375,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "beacon-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.beacon",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/beacon.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["pumpjack-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "steel-plate",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 2,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "pipe",
     amount = 2,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "pumpjack",
     amount = 1,
    },
   },
   energy_required = 0.3125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "pumpjack-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.pumpjack",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/pumpjack.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["oil-refinery-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "steel-plate",
     amount = 3,
     extra_count_fraction = 0.75,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 2,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "stone-brick",
     amount = 2,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 2,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "pipe",
     amount = 2,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "oil-refinery",
     amount = 1,
    },
   },
   energy_required = 0.5,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "oil-refinery-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.oil-refinery",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/oil-refinery.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["electric-engine-unit-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "engine-unit",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 0,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "electric-engine-unit",
     amount = 1,
    },
   },
   energy_required = 0.625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "electric-engine-unit-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.electric-engine-unit",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/electric-engine-unit.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.7150000000000001,
     0.875,
     0.655,
    },
    quaternary = {
     0.15,
     0.32,
     0.03,
    },
   },
  },
  ["flying-robot-frame-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "electric-engine-unit",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "battery",
     amount = 0,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 0,
     extra_count_fraction = 0.75,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "flying-robot-frame",
     amount = 1,
    },
   },
   energy_required = 1.25,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "flying-robot-frame-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.flying-robot-frame",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/flying-robot-frame.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["battery-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "iron-plate",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "copper-plate",
     amount = 0,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "battery",
     amount = 1,
    },
   },
   energy_required = 0.25,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "battery-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.battery",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/battery.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.85,
     1,
     0.55,
    },
    quaternary = {
     0.75,
     0.65,
     0.1,
    },
   },
  },
  ["storage-tank-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "iron-plate",
     amount = 5,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 1,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "storage-tank",
     amount = 1,
    },
   },
   energy_required = 0.1875,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "storage-tank-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.storage-tank",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/storage-tank.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["pump-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "engine-unit",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "pipe",
     amount = 0,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "pump",
     amount = 1,
    },
   },
   energy_required = 0.125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "pump-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.pump",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/pump.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["chemical-plant-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "steel-plate",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "pipe",
     amount = 1,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "chemical-plant",
     amount = 1,
    },
   },
   energy_required = 0.3125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "chemical-plant-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.chemical-plant",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/chemical-plant.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["low-density-structure-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "steel-plate",
     amount = 0,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "copper-plate",
     amount = 5,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "plastic-bar",
     amount = 1,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "low-density-structure",
     amount = 1,
    },
   },
   energy_required = 0.9375,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "low-density-structure-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.low-density-structure",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/low-density-structure.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["rocket-fuel-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "solid-fuel",
     amount = 2,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "rocket-fuel",
     amount = 1,
    },
   },
   energy_required = 0.9375,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "rocket-fuel-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.rocket-fuel",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/rocket-fuel.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     1,
     0.865,
     0.5349999999999999,
    },
    quaternary = {
     0.57,
     0.33,
     0,
    },
   },
  },
  ["nuclear-reactor-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "concrete",
     amount = 125,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 125,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "advanced-circuit",
     amount = 125,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "copper-plate",
     amount = 125,
     extra_count_fraction = 0,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "nuclear-reactor",
     amount = 1,
    },
   },
   energy_required = 0.5,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "nuclear-reactor-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.nuclear-reactor",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/nuclear-reactor.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["centrifuge-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "concrete",
     amount = 25,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 12,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "advanced-circuit",
     amount = 25,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 25,
     extra_count_fraction = 0,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "centrifuge",
     amount = 1,
    },
   },
   energy_required = 0.25,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "centrifuge-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.centrifuge",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/centrifuge.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["nuclear-fuel-recycling"] = {
   type = "recipe",
   subgroup = "uranium-processing",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "uranium-235",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "rocket-fuel",
     amount = 0,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "nuclear-fuel",
     amount = 1,
    },
   },
   energy_required = 5.625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "nuclear-fuel-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.nuclear-fuel",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/nuclear-fuel.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["heat-exchanger-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "steel-plate",
     amount = 2,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "copper-plate",
     amount = 25,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "pipe",
     amount = 2,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "heat-exchanger",
     amount = 1,
    },
   },
   energy_required = 0.1875,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "heat-exchanger-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.heat-exchanger",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/heat-boiler.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["heat-pipe-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "steel-plate",
     amount = 2,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "copper-plate",
     amount = 5,
     extra_count_fraction = 0,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "heat-pipe",
     amount = 1,
    },
   },
   energy_required = 0.0625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "heat-pipe-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.heat-pipe",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/heat-pipe.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["steam-turbine-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 12,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "copper-plate",
     amount = 12,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "pipe",
     amount = 5,
     extra_count_fraction = 0,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "steam-turbine",
     amount = 1,
    },
   },
   energy_required = 0.1875,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "steam-turbine-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.steam-turbine",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/steam-turbine.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["rail-support-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "refined-concrete",
     amount = 5,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 2,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "rail-support",
     amount = 1,
    },
   },
   energy_required = 0.03125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "rail-support-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.rail-support",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__elevated-rails__/graphics/icons/rail-support.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["rail-ramp-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "refined-concrete",
     amount = 25,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "rail",
     amount = 2,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 2,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "rail-ramp",
     amount = 1,
    },
   },
   energy_required = 0.03125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "rail-ramp-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.rail-ramp",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__elevated-rails__/graphics/icons/rail-ramp.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["recycler-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "processing-unit",
     amount = 1,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 5,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 10,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "concrete",
     amount = 5,
     extra_count_fraction = 0,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "recycler",
     amount = 1,
    },
   },
   energy_required = 0.1875,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "recycler-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.recycler",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__recycler__/graphics/icons/recycler.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["artificial-yumako-soil-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "yumako-seed",
     amount = 0,
     extra_count_fraction = 0.05,
    },
    {
     type = "item",
     name = "nutrients",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "landfill",
     amount = 0,
     extra_count_fraction = 0.125,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "artificial-yumako-soil",
     amount = 1,
    },
   },
   energy_required = 0.0125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "artificial-yumako-soil-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.artificial-yumako-soil",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/artificial-yumako-soil.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["overgrowth-yumako-soil-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "artificial-yumako-soil",
     amount = 0,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "yumako-seed",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "biter-egg",
     amount = 2,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "spoilage",
     amount = 12,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "overgrowth-yumako-soil",
     amount = 1,
    },
   },
   energy_required = 0.625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "overgrowth-yumako-soil-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.overgrowth-yumako-soil",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/overgrowth-yumako-soil.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.85,
     0.85,
     0.85,
    },
    quaternary = {
     0,
     0.34,
     0.6,
    },
   },
  },
  ["artificial-jellynut-soil-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "jellynut-seed",
     amount = 0,
     extra_count_fraction = 0.05,
    },
    {
     type = "item",
     name = "nutrients",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "landfill",
     amount = 0,
     extra_count_fraction = 0.125,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "artificial-jellynut-soil",
     amount = 1,
    },
   },
   energy_required = 0.0125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "artificial-jellynut-soil-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.artificial-jellynut-soil",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/artificial-jellynut-soil.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["overgrowth-jellynut-soil-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "artificial-jellynut-soil",
     amount = 0,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "jellynut-seed",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "biter-egg",
     amount = 2,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "spoilage",
     amount = 12,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "overgrowth-jellynut-soil",
     amount = 1,
    },
   },
   energy_required = 0.625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "overgrowth-jellynut-soil-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.overgrowth-jellynut-soil",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/overgrowth-jellynut-soil.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.85,
     0.85,
     0.85,
    },
    quaternary = {
     0,
     0.34,
     0.6,
    },
   },
  },
  ["nutrients-recycling"] = {
   type = "recipe",
   subgroup = "agriculture-processes",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "spoilage",
     amount = 2,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "nutrients",
     amount = 1,
    },
   },
   energy_required = 0.125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "nutrients-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.nutrients",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/nutrients.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["toolbelt-equipment-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "advanced-circuit",
     amount = 0,
     extra_count_fraction = 0.75,
    },
    {
     type = "item",
     name = "carbon-fiber",
     amount = 2,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "toolbelt-equipment",
     amount = 1,
    },
   },
   energy_required = 0.625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "toolbelt-equipment-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "equipment-name.toolbelt-equipment",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/toolbelt-equipment.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["battery-mk3-equipment-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "battery-mk2-equipment",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "supercapacitor",
     amount = 2,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "battery-mk3-equipment",
     amount = 1,
    },
   },
   energy_required = 0.625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "battery-mk3-equipment-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "equipment-name.battery-mk3-equipment",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/battery-mk3-equipment.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["space-platform-foundation-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "steel-plate",
     amount = 5,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "copper-cable",
     amount = 5,
     extra_count_fraction = 0,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "space-platform-foundation",
     amount = 1,
    },
   },
   energy_required = 0.625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "space-platform-foundation-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.space-platform-foundation",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/space-platform-foundation.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["stack-inserter-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "bulk-inserter",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "carbon-fiber",
     amount = 0,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "jelly",
     amount = 2,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "stack-inserter",
     amount = 1,
    },
   },
   energy_required = 0.03125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "stack-inserter-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.stack-inserter",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/stack-inserter.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["rocket-turret-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "rocket-launcher",
     amount = 1,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 1,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "carbon-fiber",
     amount = 5,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 5,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "iron-gear-wheel",
     amount = 5,
     extra_count_fraction = 0,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "rocket-turret",
     amount = 1,
    },
   },
   energy_required = 0.625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "rocket-turret-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.rocket-turret",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/rocket-turret.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["infinity-chest-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "steel-chest",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 1,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "infinity-chest",
     amount = 1,
    },
   },
   energy_required = 0.03125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "infinity-chest-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.infinity-chest",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/infinity-chest.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["infinity-pipe-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "pipe",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 1,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "infinity-pipe",
     amount = 1,
    },
   },
   energy_required = 0.03125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "infinity-pipe-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.infinity-pipe",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/pipe.png",
     tint = {
      r = 0.5,
      g = 0.5,
      b = 1,
     },
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["heat-interface-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "heat-pipe",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 1,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "heat-interface",
     amount = 1,
    },
   },
   energy_required = 0.03125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "heat-interface-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.heat-interface",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/heat-interface.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["space-platform-starter-pack-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "space-platform-foundation",
     amount = 15,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 5,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 5,
     extra_count_fraction = 0,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "space-platform-starter-pack",
     amount = 1,
    },
   },
   energy_required = 3.75,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "space-platform-starter-pack-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.space-platform-starter-pack",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/space-platform-starter-pack.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["cargo-bay-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "steel-plate",
     amount = 5,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "low-density-structure",
     amount = 5,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 1,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "cargo-bay",
     amount = 1,
    },
   },
   energy_required = 0.625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "cargo-bay-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.cargo-bay",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/cargo-bay.png",
     icon_size = 64,
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["landing-pad-unloading-bay-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "cargo-bay",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "steel-chest",
     amount = 1,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "electric-engine-unit",
     amount = 3,
     extra_count_fraction = 0.75,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 2,
     extra_count_fraction = 0,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "landing-pad-unloading-bay",
     amount = 1,
    },
   },
   energy_required = 0.625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "landing-pad-unloading-bay-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.landing-pad-unloading-bay",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/cargo-unloading-bay.png",
     icon_size = 64,
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["asteroid-collector-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "low-density-structure",
     amount = 5,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "electric-engine-unit",
     amount = 2,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 1,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "asteroid-collector",
     amount = 1,
    },
   },
   energy_required = 0.625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "asteroid-collector-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.asteroid-collector",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/asteroid-collector.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["crusher-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "low-density-structure",
     amount = 5,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 2,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "electric-engine-unit",
     amount = 2,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "crusher",
     amount = 1,
    },
   },
   energy_required = 0.625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "crusher-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.crusher",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/crusher.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["thruster-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "steel-plate",
     amount = 2,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 2,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "electric-engine-unit",
     amount = 1,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "thruster",
     amount = 1,
    },
   },
   energy_required = 0.625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "thruster-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.thruster",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/thruster.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["foundry-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "tungsten-carbide",
     amount = 12,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 12,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 7,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "refined-concrete",
     amount = 5,
     extra_count_fraction = 0,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "foundry",
     amount = 1,
    },
   },
   energy_required = 0.625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "foundry-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.foundry",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/foundry.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.7150000000000001,
     0.875,
     0.655,
    },
    quaternary = {
     0.15,
     0.32,
     0.03,
    },
   },
  },
  ["turbo-transport-belt-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "tungsten-plate",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "express-transport-belt",
     amount = 0,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "turbo-transport-belt",
     amount = 1,
    },
   },
   energy_required = 0.03125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "turbo-transport-belt-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.turbo-transport-belt",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/turbo-transport-belt.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.7150000000000001,
     0.875,
     0.655,
    },
    quaternary = {
     0.15,
     0.32,
     0.03,
    },
   },
  },
  ["turbo-underground-belt-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "tungsten-plate",
     amount = 5,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "express-underground-belt",
     amount = 0,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "turbo-underground-belt",
     amount = 1,
    },
   },
   energy_required = 0.0625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "turbo-underground-belt-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.turbo-underground-belt",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/turbo-underground-belt.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.7150000000000001,
     0.875,
     0.655,
    },
    quaternary = {
     0.15,
     0.32,
     0.03,
    },
   },
  },
  ["turbo-splitter-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "express-splitter",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "tungsten-plate",
     amount = 3,
     extra_count_fraction = 0.75,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 0,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "turbo-splitter",
     amount = 1,
    },
   },
   energy_required = 0.125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "turbo-splitter-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.turbo-splitter",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/turbo-splitter.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.7150000000000001,
     0.875,
     0.655,
    },
    quaternary = {
     0.15,
     0.32,
     0.03,
    },
   },
  },
  ["turbo-loader-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "turbo-transport-belt",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "express-loader",
     amount = 0,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "turbo-loader",
     amount = 1,
    },
   },
   energy_required = 1.25,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "turbo-loader-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.turbo-loader",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/turbo-loader.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["big-mining-drill-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "electric-mining-drill",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "tungsten-carbide",
     amount = 5,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "electric-engine-unit",
     amount = 2,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "advanced-circuit",
     amount = 2,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "big-mining-drill",
     amount = 1,
    },
   },
   energy_required = 1.875,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "big-mining-drill-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.big-mining-drill",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/big-mining-drill.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.6000000000000001,
     0.8400000000000001,
     0.9650000000000001,
    },
    quaternary = {
     0,
     0.1,
     0.53,
    },
   },
  },
  ["mech-armor-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "power-armor-mk2",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "holmium-plate",
     amount = 50,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 25,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "superconductor",
     amount = 12,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "supercapacitor",
     amount = 12,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "mech-armor",
     amount = 1,
    },
   },
   energy_required = 3.75,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "mech-armor-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.mech-armor",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/mech-armor.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["railgun-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "tungsten-plate",
     amount = 2,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "superconductor",
     amount = 2,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "quantum-processor",
     amount = 5,
     extra_count_fraction = 0,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "railgun",
     amount = 1,
    },
   },
   energy_required = 0.625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "railgun-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.railgun",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/railgun.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.55,
     0.85,
     0.7,
    },
    quaternary = {
     0,
     0.3,
     0.15,
    },
   },
  },
  ["railgun-turret-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "quantum-processor",
     amount = 25,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "tungsten-plate",
     amount = 7,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "superconductor",
     amount = 12,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "carbon-fiber",
     amount = 5,
     extra_count_fraction = 0,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "railgun-turret",
     amount = 1,
    },
   },
   energy_required = 0.625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "railgun-turret-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.railgun-turret",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/railgun-turret.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.55,
     0.85,
     0.7,
    },
    quaternary = {
     0,
     0.3,
     0.15,
    },
   },
  },
  ["railgun-ammo-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "steel-plate",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "copper-cable",
     amount = 2,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "explosives",
     amount = 0,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "railgun-ammo",
     amount = 1,
    },
   },
   energy_required = 1.5625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "railgun-ammo-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.railgun-ammo",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/railgun-ammo.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["agricultural-tower-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "steel-plate",
     amount = 2,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 0,
     extra_count_fraction = 0.75,
    },
    {
     type = "item",
     name = "spoilage",
     amount = 5,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "landfill",
     amount = 0,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "agricultural-tower",
     amount = 1,
    },
   },
   energy_required = 0.625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "agricultural-tower-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.agricultural-tower",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/agricultural-tower.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["biochamber-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "nutrients",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "pentapod-egg",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "iron-plate",
     amount = 5,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "landfill",
     amount = 0,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "biochamber",
     amount = 1,
    },
   },
   energy_required = 1.25,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "biochamber-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.biochamber",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/biochamber.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["capture-robot-rocket-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "flying-robot-frame",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 0,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "bioflux",
     amount = 5,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 0,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "capture-robot-rocket",
     amount = 1,
    },
   },
   energy_required = 0.625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "capture-robot-rocket-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.capture-robot-rocket",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/capture-bot.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["lightning-rod-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "copper-cable",
     amount = 3,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 2,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "stone-brick",
     amount = 1,
     extra_count_fraction = 0,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "lightning-rod",
     amount = 1,
    },
   },
   energy_required = 0.3125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "lightning-rod-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.lightning-rod",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/lightning-rod.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["electromagnetic-plant-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "holmium-plate",
     amount = 37,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "steel-plate",
     amount = 12,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 12,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "refined-concrete",
     amount = 12,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "electromagnetic-plant",
     amount = 1,
    },
   },
   energy_required = 0.625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "electromagnetic-plant-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.electromagnetic-plant",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/electromagnetic-plant.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["supercapacitor-recycling"] = {
   type = "recipe",
   subgroup = "fulgora-processes",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "holmium-plate",
     amount = 0,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "superconductor",
     amount = 0,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "electronic-circuit",
     amount = 1,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "battery",
     amount = 0,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "supercapacitor",
     amount = 1,
    },
   },
   energy_required = 0.625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "supercapacitor-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.supercapacitor",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/supercapacitor.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.9949999999999999,
     0.505,
     0.6499999999999999,
    },
    quaternary = {
     0.8,
     0.01,
     0.2,
    },
   },
  },
  ["lightning-collector-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "lightning-rod",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "supercapacitor",
     amount = 2,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "accumulator",
     amount = 0,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "lightning-collector",
     amount = 1,
    },
   },
   energy_required = 0.3125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "lightning-collector-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.lightning-collector",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/lightning-collector.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.9949999999999999,
     0.505,
     0.6499999999999999,
    },
    quaternary = {
     0.8,
     0.01,
     0.2,
    },
   },
  },
  ["teslagun-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "holmium-plate",
     amount = 2,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "superconductor",
     amount = 2,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "plastic-bar",
     amount = 7,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "teslagun",
     amount = 1,
    },
   },
   energy_required = 1.875,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "teslagun-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.teslagun",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/teslagun.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.9949999999999999,
     0.505,
     0.6499999999999999,
    },
    quaternary = {
     0.8,
     0.01,
     0.2,
    },
   },
  },
  ["tesla-turret-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "teslagun",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "supercapacitor",
     amount = 2,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 2,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "superconductor",
     amount = 12,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "tesla-turret",
     amount = 1,
    },
   },
   energy_required = 1.875,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "tesla-turret-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.tesla-turret",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/tesla-turret.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.9949999999999999,
     0.505,
     0.6499999999999999,
    },
    quaternary = {
     0.8,
     0.01,
     0.2,
    },
   },
  },
  ["tesla-ammo-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "supercapacitor",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "plastic-bar",
     amount = 0,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "tesla-ammo",
     amount = 1,
    },
   },
   energy_required = 1.875,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "tesla-ammo-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.tesla-ammo",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/tesla-ammo.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.9949999999999999,
     0.505,
     0.6499999999999999,
    },
    quaternary = {
     0.8,
     0.01,
     0.2,
    },
   },
  },
  ["heating-tower-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "boiler",
     amount = 0,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "heat-pipe",
     amount = 1,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "concrete",
     amount = 5,
     extra_count_fraction = 0,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "heating-tower",
     amount = 1,
    },
   },
   energy_required = 0.625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "heating-tower-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.heating-tower",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/heating-tower.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["cryogenic-plant-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "refined-concrete",
     amount = 10,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "superconductor",
     amount = 5,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 5,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "lithium-plate",
     amount = 5,
     extra_count_fraction = 0,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "cryogenic-plant",
     amount = 1,
    },
   },
   energy_required = 0.625,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "cryogenic-plant-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.cryogenic-plant",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/cryogenic-plant.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["quantum-processor-recycling"] = {
   type = "recipe",
   subgroup = "aquilo-processes",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "tungsten-carbide",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "processing-unit",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "superconductor",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "carbon-fiber",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "lithium-plate",
     amount = 0,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "quantum-processor",
     amount = 1,
    },
   },
   energy_required = 1.875,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "quantum-processor-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.quantum-processor",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/quantum-processor.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.55,
     0.85,
     0.7,
    },
    quaternary = {
     0,
     0.3,
     0.15,
    },
   },
  },
  ["fusion-reactor-equipment-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "fission-reactor-equipment",
     amount = 0,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "fusion-power-cell",
     amount = 2,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "tungsten-plate",
     amount = 62,
     extra_count_fraction = 0.5,
    },
    {
     type = "item",
     name = "carbon-fiber",
     amount = 25,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "supercapacitor",
     amount = 6,
     extra_count_fraction = 0.25,
    },
    {
     type = "item",
     name = "quantum-processor",
     amount = 62,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "fusion-reactor-equipment",
     amount = 1,
    },
   },
   energy_required = 1.875,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "fusion-reactor-equipment-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "equipment-name.fusion-reactor-equipment",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/fusion-reactor-equipment.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["fusion-reactor-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "tungsten-plate",
     amount = 50,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "superconductor",
     amount = 50,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "quantum-processor",
     amount = 62,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "fusion-reactor",
     amount = 1,
    },
   },
   energy_required = 3.75,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "fusion-reactor-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.fusion-reactor",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/fusion-reactor.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["fusion-generator-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "tungsten-plate",
     amount = 25,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "superconductor",
     amount = 25,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "quantum-processor",
     amount = 12,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "fusion-generator",
     amount = 1,
    },
   },
   energy_required = 1.875,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "fusion-generator-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.fusion-generator",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/fusion-generator.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    quaternary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
   },
  },
  ["ice-platform-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "ice",
     amount = 12,
     extra_count_fraction = 0.5,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "ice-platform",
     amount = 1,
    },
   },
   energy_required = 1.875,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "ice-platform-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.ice-platform",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/ice-platform.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.5,
     0.5,
     0.85,
    },
    quaternary = {
     0,
     0,
     0.6,
    },
   },
  },
  ["foundation-recycling"] = {
   type = "recipe",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "tungsten-plate",
     amount = 1,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "lithium-plate",
     amount = 1,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "carbon-fiber",
     amount = 1,
     extra_count_fraction = 0,
    },
    {
     type = "item",
     name = "stone",
     amount = 5,
     extra_count_fraction = 0,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "foundation",
     amount = 1,
    },
   },
   energy_required = 1.875,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "foundation-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.foundation",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/foundation.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.55,
     0.85,
     0.7,
    },
    quaternary = {
     0,
     0.3,
     0.15,
    },
   },
  },
  ["water-barrel-recycling"] = {
   type = "recipe",
   subgroup = "fill-barrel",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "barrel",
     amount = 0,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "water-barrel",
     amount = 1,
    },
   },
   energy_required = 0.0125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "water-barrel-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.filled-barrel",
     {
      "fluid-name.water",
     },
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/empty-barrel.png",
     scale = 0.4,
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-side-mask.png",
     icon_size = 64,
     tint = {
      r = 0,
      g = 0.34,
      b = 0.6,
      a = 0.75,
     },
     scale = 0.4,
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-hoop-top-mask.png",
     icon_size = 64,
     tint = {
      r = 0.7,
      g = 0.7,
      b = 0.7,
      a = 0.75,
     },
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.85,
     0.85,
     0.85,
    },
    quaternary = {
     0,
     0.34,
     0.6,
    },
   },
  },
  ["sulfuric-acid-barrel-recycling"] = {
   type = "recipe",
   subgroup = "fill-barrel",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "barrel",
     amount = 0,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "sulfuric-acid-barrel",
     amount = 1,
    },
   },
   energy_required = 0.0125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "sulfuric-acid-barrel-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.filled-barrel",
     {
      "fluid-name.sulfuric-acid",
     },
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/empty-barrel.png",
     scale = 0.4,
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-side-mask.png",
     icon_size = 64,
     tint = {
      r = 0.75,
      g = 0.65,
      b = 0.1,
      a = 0.75,
     },
     scale = 0.4,
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-hoop-top-mask.png",
     icon_size = 64,
     tint = {
      r = 0.7,
      g = 1,
      b = 0.1,
      a = 0.75,
     },
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.85,
     1,
     0.55,
    },
    quaternary = {
     0.75,
     0.65,
     0.1,
    },
   },
  },
  ["crude-oil-barrel-recycling"] = {
   type = "recipe",
   subgroup = "fill-barrel",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "barrel",
     amount = 0,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "crude-oil-barrel",
     amount = 1,
    },
   },
   energy_required = 0.0125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "crude-oil-barrel-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.filled-barrel",
     {
      "fluid-name.crude-oil",
     },
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/empty-barrel.png",
     scale = 0.4,
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-side-mask.png",
     icon_size = 64,
     tint = {
      r = 0,
      g = 0,
      b = 0,
      a = 0.75,
     },
     scale = 0.4,
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-hoop-top-mask.png",
     icon_size = 64,
     tint = {
      r = 0.5,
      g = 0.5,
      b = 0.5,
      a = 0.75,
     },
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.75,
     0.75,
     0.75,
    },
    quaternary = {
     0,
     0,
     0,
    },
   },
  },
  ["heavy-oil-barrel-recycling"] = {
   type = "recipe",
   subgroup = "fill-barrel",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "barrel",
     amount = 0,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "heavy-oil-barrel",
     amount = 1,
    },
   },
   energy_required = 0.0125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "heavy-oil-barrel-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.filled-barrel",
     {
      "fluid-name.heavy-oil",
     },
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/empty-barrel.png",
     scale = 0.4,
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-side-mask.png",
     icon_size = 64,
     tint = {
      r = 0.5,
      g = 0.13,
      b = 0,
      a = 0.75,
     },
     scale = 0.4,
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-hoop-top-mask.png",
     icon_size = 64,
     tint = {
      r = 0.85,
      g = 0.6,
      b = 0.3,
      a = 0.75,
     },
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.925,
     0.8,
     0.6499999999999999,
    },
    quaternary = {
     0.5,
     0.13,
     0,
    },
   },
  },
  ["light-oil-barrel-recycling"] = {
   type = "recipe",
   subgroup = "fill-barrel",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "barrel",
     amount = 0,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "light-oil-barrel",
     amount = 1,
    },
   },
   energy_required = 0.0125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "light-oil-barrel-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.filled-barrel",
     {
      "fluid-name.light-oil",
     },
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/empty-barrel.png",
     scale = 0.4,
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-side-mask.png",
     icon_size = 64,
     tint = {
      r = 0.57,
      g = 0.33,
      b = 0,
      a = 0.75,
     },
     scale = 0.4,
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-hoop-top-mask.png",
     icon_size = 64,
     tint = {
      r = 1,
      g = 0.73,
      b = 0.07,
      a = 0.75,
     },
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     1,
     0.865,
     0.5349999999999999,
    },
    quaternary = {
     0.57,
     0.33,
     0,
    },
   },
  },
  ["petroleum-gas-barrel-recycling"] = {
   type = "recipe",
   subgroup = "fill-barrel",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "barrel",
     amount = 0,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "petroleum-gas-barrel",
     amount = 1,
    },
   },
   energy_required = 0.0125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "petroleum-gas-barrel-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.filled-barrel",
     {
      "fluid-name.petroleum-gas",
     },
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/empty-barrel.png",
     scale = 0.4,
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-side-mask.png",
     icon_size = 64,
     tint = {
      r = 0.3,
      g = 0.1,
      b = 0.3,
      a = 0.75,
     },
     scale = 0.4,
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-hoop-top-mask.png",
     icon_size = 64,
     tint = {
      r = 0.8,
      g = 0.8,
      b = 0.8,
      a = 0.75,
     },
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.9,
     0.9,
     0.9,
    },
    quaternary = {
     0.3,
     0.1,
     0.3,
    },
   },
  },
  ["lubricant-barrel-recycling"] = {
   type = "recipe",
   subgroup = "fill-barrel",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "barrel",
     amount = 0,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "lubricant-barrel",
     amount = 1,
    },
   },
   energy_required = 0.0125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "lubricant-barrel-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.filled-barrel",
     {
      "fluid-name.lubricant",
     },
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/empty-barrel.png",
     scale = 0.4,
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-side-mask.png",
     icon_size = 64,
     tint = {
      r = 0.15,
      g = 0.32,
      b = 0.03,
      a = 0.75,
     },
     scale = 0.4,
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-hoop-top-mask.png",
     icon_size = 64,
     tint = {
      r = 0.43,
      g = 0.75,
      b = 0.31,
      a = 0.75,
     },
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.7150000000000001,
     0.875,
     0.655,
    },
    quaternary = {
     0.15,
     0.32,
     0.03,
    },
   },
  },
  ["fluoroketone-cold-barrel-recycling"] = {
   type = "recipe",
   subgroup = "fill-barrel",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "barrel",
     amount = 0,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "fluoroketone-cold-barrel",
     amount = 1,
    },
   },
   energy_required = 0.0125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "fluoroketone-cold-barrel-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.filled-barrel",
     {
      "fluid-name.fluoroketone-cold",
     },
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/empty-barrel.png",
     scale = 0.4,
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-side-mask.png",
     icon_size = 64,
     tint = {
      r = 0,
      g = 0.3,
      b = 0.15,
      a = 0.75,
     },
     scale = 0.4,
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-hoop-top-mask.png",
     icon_size = 64,
     tint = {
      r = 0.1,
      g = 0.7,
      b = 0.4,
      a = 0.75,
     },
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.55,
     0.85,
     0.7,
    },
    quaternary = {
     0,
     0.3,
     0.15,
    },
   },
  },
  ["fluoroketone-hot-barrel-recycling"] = {
   type = "recipe",
   subgroup = "fill-barrel",
   categories = {
    "recycling",
   },
   enabled = false,
   results = {
    {
     type = "item",
     name = "barrel",
     amount = 0,
     extra_count_fraction = 0.25,
    },
   },
   ingredients = {
    {
     type = "item",
     name = "fluoroketone-hot-barrel",
     amount = 1,
    },
   },
   energy_required = 0.0125,
   hidden = true,
   allow_decomposition = false,
   unlock_results = false,
   name = "fluoroketone-hot-barrel-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.filled-barrel",
     {
      "fluid-name.fluoroketone-hot",
     },
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/empty-barrel.png",
     scale = 0.4,
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-side-mask.png",
     icon_size = 64,
     tint = {
      r = 0.3,
      g = 0.3,
      b = 0.1,
      a = 0.75,
     },
     scale = 0.4,
    },
    {
     icon = "__base__/graphics/icons/fluid/barreling/barrel-hoop-top-mask.png",
     icon_size = 64,
     tint = {
      r = 0.4,
      g = 0.7,
      b = 0.35,
      a = 0.75,
     },
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   crafting_machine_tint = {
    primary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    secondary = {
     0.5,
     0.5,
     0.5,
     0.5,
    },
    tertiary = {
     0.7,
     0.85,
     0.675,
    },
    quaternary = {
     0.3,
     0.3,
     0.1,
    },
   },
  },
  ["flamethrower-ammo-recycling"] = {
   type = "recipe",
   name = "flamethrower-ammo-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.flamethrower-ammo",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/flamethrower-ammo.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "ammo",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "flamethrower-ammo",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "flamethrower-ammo",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.375,
   crafting_machine_tint = {
    primary = {
     r = 1,
     g = 0.735,
     b = 0.643,
     a = 1,
    },
    secondary = {
     r = 0.749,
     g = 0.557,
     b = 0.49000000000000005,
     a = 1,
    },
    tertiary = {
     r = 0.637,
     g = 0.637,
     b = 0.637,
     a = 1,
    },
    quaternary = {
     r = 0.283,
     g = 0.283,
     b = 0.283,
     a = 1,
    },
   },
  },
  ["blueprint-recycling"] = {
   type = "recipe",
   name = "blueprint-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.blueprint",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/blueprint.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "tool",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "blueprint",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "blueprint",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.03125,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["blueprint-book-recycling"] = {
   type = "recipe",
   name = "blueprint-book-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.blueprint-book",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/blueprint-book.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "tool",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "blueprint-book",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "blueprint-book",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.03125,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["raw-fish-recycling"] = {
   type = "recipe",
   name = "raw-fish-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.raw-fish",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/fish.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "raw-resource",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "raw-fish",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "raw-fish",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.03125,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["yumako-recycling"] = {
   type = "recipe",
   name = "yumako-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.yumako",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/yumako.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "agriculture-processes",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "yumako",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "yumako",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.03125,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["jellynut-recycling"] = {
   type = "recipe",
   name = "jellynut-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.jellynut",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/jellynut.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "agriculture-processes",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "jellynut",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "jellynut",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.03125,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["yumako-mash-recycling"] = {
   type = "recipe",
   name = "yumako-mash-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.yumako-mash",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/yumako-mash.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "agriculture-products",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "yumako-mash",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "yumako-mash",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.03125,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["jelly-recycling"] = {
   type = "recipe",
   name = "jelly-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.jelly",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/jelly.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "agriculture-products",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "jelly",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "jelly",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.03125,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["bioflux-recycling"] = {
   type = "recipe",
   name = "bioflux-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.bioflux",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/bioflux.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "agriculture-products",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "bioflux",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "bioflux",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.09375,
   crafting_machine_tint = {
    primary = {
     r = 0.3,
     g = 0.9,
     b = 0.8,
     a = 1,
    },
    secondary = {
     r = 0.8,
     g = 0.5,
     b = 0.3,
     a = 1,
    },
   },
  },
  ["deconstruction-planner-recycling"] = {
   type = "recipe",
   name = "deconstruction-planner-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.deconstruction-planner",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/deconstruction-planner.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "tool",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "deconstruction-planner",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "deconstruction-planner",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.03125,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["pistol-recycling"] = {
   type = "recipe",
   name = "pistol-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.pistol",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/pistol.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "gun",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "pistol",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "pistol",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.3125,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["item-unknown-recycling"] = {
   type = "recipe",
   name = "item-unknown-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.item-unknown",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__core__/graphics/icons/unknown.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "item-unknown",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "item-unknown",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.03125,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["stone-brick-recycling"] = {
   type = "recipe",
   name = "stone-brick-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.stone-brick",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/stone-brick.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "terrain",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "stone-brick",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "stone-brick",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.2,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["wood-recycling"] = {
   type = "recipe",
   name = "wood-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.wood",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/wood.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "raw-resource",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "wood",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "wood",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.03125,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["coal-recycling"] = {
   type = "recipe",
   name = "coal-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.coal",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/coal.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "raw-resource",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "coal",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "coal",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.03125,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["stone-recycling"] = {
   type = "recipe",
   name = "stone-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.stone",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/stone.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "raw-resource",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "stone",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "stone",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.03125,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["iron-ore-recycling"] = {
   type = "recipe",
   name = "iron-ore-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.iron-ore",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/iron-ore.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "raw-resource",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "iron-ore",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "iron-ore",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.03125,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["copper-ore-recycling"] = {
   type = "recipe",
   name = "copper-ore-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.copper-ore",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/copper-ore.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "raw-resource",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "copper-ore",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "copper-ore",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.03125,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["iron-plate-recycling"] = {
   type = "recipe",
   name = "iron-plate-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.iron-plate",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/iron-plate.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "raw-material",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "iron-plate",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "iron-plate",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.2,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["copper-plate-recycling"] = {
   type = "recipe",
   name = "copper-plate-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.copper-plate",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/copper-plate.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "raw-material",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "copper-plate",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "copper-plate",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.2,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["automation-science-pack-recycling"] = {
   type = "recipe",
   name = "automation-science-pack-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.automation-science-pack",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/automation-science-pack.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "science-pack",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "automation-science-pack",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "automation-science-pack",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.3125,
   crafting_machine_tint = {
    primary = {
     r = 1,
     g = 0,
     b = 0,
     a = 1,
    },
    secondary = {
     r = 1,
     g = 0,
     b = 0,
     a = 1,
    },
   },
  },
  ["logistic-science-pack-recycling"] = {
   type = "recipe",
   name = "logistic-science-pack-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.logistic-science-pack",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/logistic-science-pack.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "science-pack",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "logistic-science-pack",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "logistic-science-pack",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.375,
   crafting_machine_tint = {
    primary = {
     r = 0,
     g = 1,
     b = 0,
     a = 1,
    },
    secondary = {
     r = 0,
     g = 1,
     b = 0,
     a = 1,
    },
   },
  },
  ["steel-plate-recycling"] = {
   type = "recipe",
   name = "steel-plate-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.steel-plate",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/steel-plate.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "raw-material",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "steel-plate",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "steel-plate",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 1,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["solid-fuel-recycling"] = {
   type = "recipe",
   name = "solid-fuel-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.solid-fuel",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/solid-fuel.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "raw-material",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "solid-fuel",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "solid-fuel",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.03125,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["landfill-recycling"] = {
   type = "recipe",
   name = "landfill-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.landfill",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/landfill.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "terrain",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "landfill",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "landfill",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.03125,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["uranium-ore-recycling"] = {
   type = "recipe",
   name = "uranium-ore-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.uranium-ore",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/uranium-ore.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "raw-resource",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "uranium-ore",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "uranium-ore",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.03125,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["chemical-science-pack-recycling"] = {
   type = "recipe",
   name = "chemical-science-pack-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.chemical-science-pack",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/chemical-science-pack.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "science-pack",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "chemical-science-pack",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "chemical-science-pack",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.75,
   crafting_machine_tint = {
    primary = {
     r = 0,
     g = 0.8,
     b = 1,
     a = 1,
    },
    secondary = {
     r = 0,
     g = 0.8,
     b = 1,
     a = 1,
    },
   },
  },
  ["military-science-pack-recycling"] = {
   type = "recipe",
   name = "military-science-pack-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.military-science-pack",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/military-science-pack.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "science-pack",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "military-science-pack",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "military-science-pack",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.3125,
   crafting_machine_tint = {
    primary = {
     r = 0.3,
     g = 0.3,
     b = 0.3,
     a = 1,
    },
    secondary = {
     r = 0.3,
     g = 0.3,
     b = 0.3,
     a = 1,
    },
   },
  },
  ["production-science-pack-recycling"] = {
   type = "recipe",
   name = "production-science-pack-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.production-science-pack",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/production-science-pack.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "science-pack",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "production-science-pack",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "production-science-pack",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.4375,
   crafting_machine_tint = {
    primary = {
     r = 0.8,
     g = 0,
     b = 1,
     a = 1,
    },
    secondary = {
     r = 0.8,
     g = 0,
     b = 1,
     a = 1,
    },
   },
  },
  ["utility-science-pack-recycling"] = {
   type = "recipe",
   name = "utility-science-pack-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.utility-science-pack",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/utility-science-pack.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "science-pack",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "utility-science-pack",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "utility-science-pack",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.4375,
   crafting_machine_tint = {
    primary = {
     r = 1,
     g = 0.8,
     b = 0,
     a = 1,
    },
    secondary = {
     r = 1,
     g = 0.8,
     b = 0,
     a = 1,
    },
   },
  },
  ["space-science-pack-recycling"] = {
   type = "recipe",
   name = "space-science-pack-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.space-science-pack",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/space-science-pack.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "science-pack",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "space-science-pack",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "space-science-pack",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.1875,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["lane-splitter-recycling"] = {
   type = "recipe",
   name = "lane-splitter-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.lane-splitter",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/splitter.png",
     scale = 0.4,
    },
    {
     icon = "__base__/graphics/icons/signal/signal_1.png",
     scale = 0.2,
     shift = {
      6.4,
      -6.4,
     },
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "other",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "lane-splitter",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "lane-splitter",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.03125,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["coin-recycling"] = {
   type = "recipe",
   name = "coin-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.coin",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/coin.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "science-pack",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "coin",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "coin",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.03125,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["sulfur-recycling"] = {
   type = "recipe",
   name = "sulfur-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.sulfur",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/sulfur.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "raw-material",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "sulfur",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "sulfur",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.03125,
   crafting_machine_tint = {
    primary = {
     r = 1,
     g = 0.9949999999999999,
     b = 0.08899999999999998,
     a = 1,
    },
    secondary = {
     r = 1,
     g = 0.974,
     b = 0.691,
     a = 1,
    },
    tertiary = {
     r = 0.723,
     g = 0.638,
     b = 0.714,
     a = 1,
    },
    quaternary = {
     r = 0.954,
     g = 1,
     b = 0.35,
     a = 1,
    },
   },
  },
  ["plastic-bar-recycling"] = {
   type = "recipe",
   name = "plastic-bar-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.plastic-bar",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/plastic-bar.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "raw-material",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "plastic-bar",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "plastic-bar",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.03125,
   crafting_machine_tint = {
    primary = {
     r = 1,
     g = 1,
     b = 1,
     a = 1,
    },
    secondary = {
     r = 0.771,
     g = 0.771,
     b = 0.771,
     a = 1,
    },
    tertiary = {
     r = 0.768,
     g = 0.665,
     b = 0.762,
     a = 1,
    },
    quaternary = {
     r = 0,
     g = 0,
     b = 0,
     a = 1,
    },
   },
  },
  ["explosives-recycling"] = {
   type = "recipe",
   name = "explosives-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.explosives",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/explosives.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "raw-material",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "explosives",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "explosives",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.125,
   crafting_machine_tint = {
    primary = {
     r = 0.968,
     g = 0.381,
     b = 0.259,
     a = 1,
    },
    secondary = {
     r = 0.892,
     g = 0.664,
     b = 0.534,
     a = 1,
    },
    tertiary = {
     r = 1,
     g = 0.978,
     b = 0.513,
     a = 1,
    },
    quaternary = {
     r = 0.21000000000000002,
     g = 0.17,
     b = 0.013000000000000001,
     a = 1,
    },
   },
  },
  ["electric-energy-interface-recycling"] = {
   type = "recipe",
   name = "electric-energy-interface-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.electric-energy-interface",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/accumulator.png",
     tint = {
      1,
      0.8,
      1,
      1,
     },
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "other",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "electric-energy-interface",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "electric-energy-interface",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.03125,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["uranium-235-recycling"] = {
   type = "recipe",
   name = "uranium-235-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.uranium-235",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/uranium-235.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "uranium-processing",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "uranium-235",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "uranium-235",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.03125,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["uranium-238-recycling"] = {
   type = "recipe",
   name = "uranium-238-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.uranium-238",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/uranium-238.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "uranium-processing",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "uranium-238",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "uranium-238",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.03125,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["uranium-fuel-cell-recycling"] = {
   type = "recipe",
   name = "uranium-fuel-cell-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.uranium-fuel-cell",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/uranium-fuel-cell.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "uranium-processing",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "uranium-fuel-cell",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "uranium-fuel-cell",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.0625,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["depleted-uranium-fuel-cell-recycling"] = {
   type = "recipe",
   name = "depleted-uranium-fuel-cell-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.depleted-uranium-fuel-cell",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/depleted-uranium-fuel-cell.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "uranium-processing",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "depleted-uranium-fuel-cell",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "depleted-uranium-fuel-cell",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.03125,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["simple-entity-with-force-recycling"] = {
   type = "recipe",
   name = "simple-entity-with-force-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.simple-entity-with-force",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/steel-chest.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "other",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "simple-entity-with-force",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "simple-entity-with-force",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.03125,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["simple-entity-with-owner-recycling"] = {
   type = "recipe",
   name = "simple-entity-with-owner-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.simple-entity-with-owner",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/wooden-chest.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "other",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "simple-entity-with-owner",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "simple-entity-with-owner",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.03125,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["infinity-cargo-wagon-recycling"] = {
   type = "recipe",
   name = "infinity-cargo-wagon-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.infinity-cargo-wagon",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/cargo-wagon.png",
     tint = {
      r = 0.5,
      g = 0.5,
      b = 1,
     },
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "other",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "infinity-cargo-wagon",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "infinity-cargo-wagon",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.03125,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["burner-generator-recycling"] = {
   type = "recipe",
   name = "burner-generator-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.burner-generator",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/steam-engine.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "other",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "burner-generator",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "burner-generator",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.03125,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["linked-chest-recycling"] = {
   type = "recipe",
   name = "linked-chest-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.linked-chest",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/linked-chest-icon.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "other",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "linked-chest",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "linked-chest",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.03125,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["proxy-container-recycling"] = {
   type = "recipe",
   name = "proxy-container-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.proxy-container",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/linked-chest-icon.png",
     tint = {
      0.8,
      0.1,
      0.3,
     },
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "other",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "proxy-container",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "proxy-container",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.03125,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["bottomless-chest-recycling"] = {
   type = "recipe",
   name = "bottomless-chest-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.bottomless-chest",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/steel-chest.png",
     tint = {
      0.4,
      0.4,
      0.4,
     },
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "other",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "bottomless-chest",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "bottomless-chest",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.03125,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["linked-belt-recycling"] = {
   type = "recipe",
   name = "linked-belt-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.linked-belt",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/linked-belt.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "other",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "linked-belt",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "linked-belt",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.03125,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["one-way-valve-recycling"] = {
   type = "recipe",
   name = "one-way-valve-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.one-way-valve",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/entity/one-way-valve/one-way-valve-east.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "other",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "one-way-valve",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "one-way-valve",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.03125,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["overflow-valve-recycling"] = {
   type = "recipe",
   name = "overflow-valve-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.overflow-valve",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/entity/overflow-valve/overflow-valve-east.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "other",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "overflow-valve",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "overflow-valve",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.03125,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["top-up-valve-recycling"] = {
   type = "recipe",
   name = "top-up-valve-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.top-up-valve",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/entity/top-up-valve/top-up-valve-east.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "other",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "top-up-valve",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "top-up-valve",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.03125,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["empty-module-slot-recycling"] = {
   type = "recipe",
   name = "empty-module-slot-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.empty-module-slot",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__core__/graphics/icons/mip/empty-module-slot.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "module",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "empty-module-slot",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "empty-module-slot",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.03125,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["electric-energy-interface-equipment-recycling"] = {
   type = "recipe",
   name = "electric-energy-interface-equipment-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "equipment-name.electric-energy-interface-equipment",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/fission-reactor-equipment.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "other",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "electric-energy-interface-equipment",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "electric-energy-interface-equipment",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.03125,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["science-recycling"] = {
   type = "recipe",
   name = "science-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.science",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/science.png",
     icon_size = 64,
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "science-pack",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "science",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "science",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.03125,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["metallurgic-science-pack-recycling"] = {
   type = "recipe",
   name = "metallurgic-science-pack-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.metallurgic-science-pack",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/metallurgic-science-pack.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "science-pack",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "metallurgic-science-pack",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "metallurgic-science-pack",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.625,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["agricultural-science-pack-recycling"] = {
   type = "recipe",
   name = "agricultural-science-pack-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.agricultural-science-pack",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/agricultural-science-pack.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "science-pack",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "agricultural-science-pack",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "agricultural-science-pack",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.25,
   crafting_machine_tint = {
    primary = {
     0.95,
     1,
     0,
     1,
    },
    secondary = {
     255,
     233,
     163,
     1,
    },
   },
  },
  ["electromagnetic-science-pack-recycling"] = {
   type = "recipe",
   name = "electromagnetic-science-pack-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.electromagnetic-science-pack",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/electromagnetic-science-pack.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "science-pack",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "electromagnetic-science-pack",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "electromagnetic-science-pack",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.625,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["cryogenic-science-pack-recycling"] = {
   type = "recipe",
   name = "cryogenic-science-pack-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.cryogenic-science-pack",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/cryogenic-science-pack.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "science-pack",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "cryogenic-science-pack",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "cryogenic-science-pack",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 1.25,
   crafting_machine_tint = {
    primary = {
     r = 0.04,
     g = 0.18599999999999997,
     b = 1,
     a = 1,
    },
    secondary = {
     r = 0.2,
     g = 0.4,
     b = 1,
     a = 1,
    },
    tertiary = {
     r = 0.6,
     g = 0.651,
     b = 1,
     a = 1,
    },
    quaternary = {
     r = 0.1,
     g = 0.3,
     b = 0.5,
     a = 1,
    },
   },
  },
  ["promethium-science-pack-recycling"] = {
   type = "recipe",
   name = "promethium-science-pack-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.promethium-science-pack",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/promethium-science-pack.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "science-pack",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "promethium-science-pack",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "promethium-science-pack",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.03125,
   crafting_machine_tint = {
    primary = {
     r = 0,
     g = 0,
     b = 0.1,
     a = 1,
    },
    secondary = {
     r = 0,
     g = 0,
     b = 0.4,
     a = 1,
    },
    tertiary = {
     r = 0.1,
     g = 0.1,
     b = 0.4,
     a = 1,
    },
    quaternary = {
     r = 0,
     g = 0,
     b = 0.1,
     a = 1,
    },
   },
  },
  ["metallic-asteroid-chunk-recycling"] = {
   type = "recipe",
   name = "metallic-asteroid-chunk-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.metallic-asteroid-chunk",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/metallic-asteroid-chunk.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "space-material",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "metallic-asteroid-chunk",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "metallic-asteroid-chunk",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.03125,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["carbonic-asteroid-chunk-recycling"] = {
   type = "recipe",
   name = "carbonic-asteroid-chunk-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.carbonic-asteroid-chunk",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/carbonic-asteroid-chunk.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "space-material",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "carbonic-asteroid-chunk",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "carbonic-asteroid-chunk",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.03125,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["oxide-asteroid-chunk-recycling"] = {
   type = "recipe",
   name = "oxide-asteroid-chunk-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.oxide-asteroid-chunk",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/oxide-asteroid-chunk.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "space-material",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "oxide-asteroid-chunk",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "oxide-asteroid-chunk",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.03125,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["promethium-asteroid-chunk-recycling"] = {
   type = "recipe",
   name = "promethium-asteroid-chunk-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.promethium-asteroid-chunk",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/promethium-asteroid-chunk.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "space-material",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "promethium-asteroid-chunk",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "promethium-asteroid-chunk",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.03125,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["ice-recycling"] = {
   type = "recipe",
   name = "ice-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.ice",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/ice.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "raw-resource",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "ice",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "ice",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.03125,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["carbon-recycling"] = {
   type = "recipe",
   name = "carbon-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.carbon",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/carbon.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "raw-material",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "carbon",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "carbon",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.0625,
   crafting_machine_tint = {
    primary = {
     r = 0,
     g = 0,
     b = 0,
     a = 1,
    },
    secondary = {
     r = 0.293,
     g = 0.293,
     b = 0.293,
     a = 1,
    },
    tertiary = {
     r = 0.199,
     g = 0.179,
     b = 0.07,
     a = 1,
    },
    quaternary = {
     r = 0.293,
     g = 0.293,
     b = 0.293,
     a = 1,
    },
   },
  },
  ["calcite-recycling"] = {
   type = "recipe",
   name = "calcite-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.calcite",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/calcite.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "vulcanus-processes",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "calcite",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "calcite",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.03125,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["tungsten-ore-recycling"] = {
   type = "recipe",
   name = "tungsten-ore-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.tungsten-ore",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/tungsten-ore.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "vulcanus-processes",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "tungsten-ore",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "tungsten-ore",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.03125,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["tungsten-plate-recycling"] = {
   type = "recipe",
   name = "tungsten-plate-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.tungsten-plate",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/tungsten-plate.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "vulcanus-processes",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "tungsten-plate",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "tungsten-plate",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.625,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["tungsten-carbide-recycling"] = {
   type = "recipe",
   name = "tungsten-carbide-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.tungsten-carbide",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/tungsten-carbide.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "vulcanus-processes",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "tungsten-carbide",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "tungsten-carbide",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.0625,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["copper-bacteria-recycling"] = {
   type = "recipe",
   name = "copper-bacteria-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.copper-bacteria",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/copper-bacteria.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "agriculture-processes",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "copper-bacteria",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "copper-bacteria",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.0625,
   crafting_machine_tint = {
    primary = {
     r = 1,
     g = 0.457,
     b = 0,
     a = 1,
    },
    secondary = {
     r = 1,
     g = 0.196,
     b = 0,
     a = 1,
    },
   },
  },
  ["iron-bacteria-recycling"] = {
   type = "recipe",
   name = "iron-bacteria-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.iron-bacteria",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/iron-bacteria.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "agriculture-processes",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "iron-bacteria",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "iron-bacteria",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.0625,
   crafting_machine_tint = {
    primary = {
     r = 0,
     g = 0.5,
     b = 1,
     a = 1,
    },
    secondary = {
     r = 0.095,
     g = 0.41200000000000003,
     b = 0.8219999999999998,
     a = 1,
    },
   },
  },
  ["yumako-seed-recycling"] = {
   type = "recipe",
   name = "yumako-seed-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.yumako-seed",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/yumako-seed.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "agriculture-processes",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "yumako-seed",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "yumako-seed",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.03125,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["jellynut-seed-recycling"] = {
   type = "recipe",
   name = "jellynut-seed-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.jellynut-seed",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/jellynut-seed.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "agriculture-processes",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "jellynut-seed",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "jellynut-seed",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.03125,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["biolab-recycling"] = {
   type = "recipe",
   name = "biolab-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.biolab",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/biolab.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "production-machine",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "biolab",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "biolab",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.625,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["captive-biter-spawner-recycling"] = {
   type = "recipe",
   name = "captive-biter-spawner-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.captive-biter-spawner",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/captive-biter-spawner.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "agriculture",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "captive-biter-spawner",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "captive-biter-spawner",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.625,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["biter-egg-recycling"] = {
   type = "recipe",
   name = "biter-egg-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.biter-egg",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/biter-egg.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "agriculture-products",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "biter-egg",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "biter-egg",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.125,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["pentapod-egg-recycling"] = {
   type = "recipe",
   name = "pentapod-egg-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.pentapod-egg",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/pentapod-egg.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "agriculture-products",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "pentapod-egg",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "pentapod-egg",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.46875,
   crafting_machine_tint = {
    primary = {
     r = 45,
     g = 129,
     b = 86,
     a = 1,
    },
    secondary = {
     r = 122,
     g = 75,
     b = 156,
     a = 1,
    },
   },
  },
  ["carbon-fiber-recycling"] = {
   type = "recipe",
   name = "carbon-fiber-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.carbon-fiber",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/carbon-fiber.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "agriculture-products",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "carbon-fiber",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "carbon-fiber",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.3125,
   crafting_machine_tint = {
    primary = {
     r = 9,
     g = 0,
     b = 220,
     a = 1,
    },
    secondary = {
     r = 0,
     g = 0,
     b = 0,
     a = 1,
    },
   },
  },
  ["holmium-ore-recycling"] = {
   type = "recipe",
   name = "holmium-ore-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.holmium-ore",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/holmium-ore.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "fulgora-processes",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "holmium-ore",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "holmium-ore",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.03125,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["holmium-plate-recycling"] = {
   type = "recipe",
   name = "holmium-plate-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.holmium-plate",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/holmium-plate.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "fulgora-processes",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "holmium-plate",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "holmium-plate",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.0625,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["lithium-recycling"] = {
   type = "recipe",
   name = "lithium-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.lithium",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/lithium.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "aquilo-processes",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "lithium",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "lithium",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.25,
   crafting_machine_tint = {
    primary = {
     r = 0.45499999999999996,
     g = 0.837,
     b = 0.563,
     a = 1,
    },
    secondary = {
     r = 0.643,
     g = 0.668,
     b = 0.739,
     a = 1,
    },
    tertiary = {
     r = 0.591,
     g = 0.556,
     b = 0.556,
     a = 1,
    },
    quaternary = {
     r = 1,
     g = 1,
     b = 1,
     a = 1,
    },
   },
  },
  ["lithium-plate-recycling"] = {
   type = "recipe",
   name = "lithium-plate-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.lithium-plate",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/lithium-plate.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "aquilo-processes",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "lithium-plate",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "lithium-plate",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.4,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["superconductor-recycling"] = {
   type = "recipe",
   name = "superconductor-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.superconductor",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/superconductor.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "fulgora-processes",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "superconductor",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "superconductor",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.15625,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["fusion-power-cell-recycling"] = {
   type = "recipe",
   name = "fusion-power-cell-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.fusion-power-cell",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/fusion-power-cell.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "aquilo-processes",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "fusion-power-cell",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "fusion-power-cell",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.625,
   crafting_machine_tint = {
    primary = {
     r = 0.054000000000000006,
     g = 0.897,
     b = 1,
     a = 1,
    },
    secondary = {
     r = 1,
     g = 0.779,
     b = 0.974,
     a = 1,
    },
    tertiary = {
     r = 0.497,
     g = 0.655,
     b = 0.757,
     a = 1,
    },
    quaternary = {
     r = 0.761,
     g = 0.312,
     b = 1,
     a = 1,
    },
   },
  },
  ["spoilage-recycling"] = {
   type = "recipe",
   name = "spoilage-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.spoilage",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/spoilage.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "agriculture-processes",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "spoilage",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "spoilage",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.03125,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["space-platform-hub-recycling"] = {
   type = "recipe",
   name = "space-platform-hub-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "entity-name.space-platform-hub",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/space-platform-hub.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "space-related",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "space-platform-hub",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "space-platform-hub",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.03125,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["tree-seed-recycling"] = {
   type = "recipe",
   name = "tree-seed-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.tree-seed",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__space-age__/graphics/icons/tree-seed.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "nauvis-agriculture",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "tree-seed",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "tree-seed",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.125,
   crafting_machine_tint = {
    primary = {
     r = 0.442,
     g = 0.205,
     b = 0.09,
     a = 1,
    },
    secondary = {
     r = 1,
     g = 0.5,
     b = 0,
     a = 1,
    },
   },
  },
  ["selection-tool-recycling"] = {
   type = "recipe",
   name = "selection-tool-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.selection-tool",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/blueprint.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "other",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "selection-tool",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "selection-tool",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.03125,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
  ["upgrade-planner-recycling"] = {
   type = "recipe",
   name = "upgrade-planner-recycling",
   localised_name = {
    "recipe-name.recycling",
    {
     "item-name.upgrade-planner",
    },
   },
   icons = {
    {
     icon = "__recycler__/graphics/icons/recycling.png",
    },
    {
     icon = "__base__/graphics/icons/upgrade-planner.png",
     scale = 0.4,
    },
    {
     icon = "__recycler__/graphics/icons/recycling-top.png",
    },
   },
   subgroup = "tool",
   categories = {
    "recycling",
   },
   hidden = true,
   enabled = false,
   unlock_results = false,
   ingredients = {
    {
     type = "item",
     name = "upgrade-planner",
     amount = 1,
     ignored_by_stats = 1,
    },
   },
   results = {
    {
     type = "item",
     name = "upgrade-planner",
     amount = 1,
     independent_probability = 0.25,
     ignored_by_stats = 1,
    },
   },
   energy_required = 0.03125,
   crafting_machine_tint = {
    primary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    secondary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    tertiary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
    quaternary = {
     0.125,
     0.125,
     0.125,
     0.125,
    },
   },
  },
 },
 technology = {
  ["steam-power"] = {
   type = "technology",
   name = "steam-power",
   icon = "__base__/graphics/technology/steam-power.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "pipe",
    },
    {
     type = "unlock-recipe",
     recipe = "pipe-to-ground",
    },
    {
     type = "unlock-recipe",
     recipe = "offshore-pump",
    },
    {
     type = "unlock-recipe",
     recipe = "boiler",
    },
    {
     type = "unlock-recipe",
     recipe = "steam-engine",
    },
   },
   research_trigger = {
    type = "craft-item",
    item = "iron-plate",
    count = 50,
   },
  },
  electronics = {
   type = "technology",
   name = "electronics",
   icon = "__base__/graphics/technology/electronics.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "copper-cable",
    },
    {
     type = "unlock-recipe",
     recipe = "electronic-circuit",
    },
    {
     type = "unlock-recipe",
     recipe = "lab",
    },
    {
     type = "unlock-recipe",
     recipe = "inserter",
    },
    {
     type = "unlock-recipe",
     recipe = "small-electric-pole",
    },
   },
   research_trigger = {
    type = "craft-item",
    item = "copper-plate",
    count = 10,
   },
  },
  ["automation-science-pack"] = {
   type = "technology",
   name = "automation-science-pack",
   icon = "__base__/graphics/technology/automation-science-pack.png",
   icon_size = 256,
   essential = true,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "automation-science-pack",
    },
   },
   prerequisites = {
    "steam-power",
    "electronics",
   },
   research_trigger = {
    type = "craft-item",
    item = "lab",
   },
  },
  ["electric-mining-drill"] = {
   type = "technology",
   name = "electric-mining-drill",
   icon = "__base__/graphics/technology/electric-mining-drill.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "electric-mining-drill",
    },
   },
   prerequisites = {
    "automation-science-pack",
   },
   unit = {
    count = 25,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
    },
    time = 10,
   },
  },
  ["repair-pack"] = {
   type = "technology",
   name = "repair-pack",
   icon = "__base__/graphics/technology/repair-pack.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "repair-pack",
    },
   },
   prerequisites = {
    "automation-science-pack",
   },
   unit = {
    count = 25,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
    },
    time = 10,
   },
  },
  radar = {
   type = "technology",
   name = "radar",
   icon = "__base__/graphics/technology/radar.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "radar",
    },
   },
   prerequisites = {
    "automation-science-pack",
   },
   unit = {
    count = 20,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
    },
    time = 10,
   },
  },
  ["physical-projectile-damage-1"] = {
   type = "technology",
   name = "physical-projectile-damage-1",
   icons = {
    {
     icon = "__base__/graphics/technology/physical-projectile-damage-1.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-damage.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "ammo-damage",
     ammo_category = "bullet",
     modifier = 0.1,
    },
    {
     type = "turret-attack",
     turret_id = "gun-turret",
     modifier = 0.1,
    },
    {
     type = "ammo-damage",
     ammo_category = "shotgun-shell",
     modifier = 0.1,
    },
   },
   prerequisites = {
    "military",
   },
   unit = {
    count = 100,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
    },
    time = 30,
   },
   upgrade = true,
  },
  ["physical-projectile-damage-2"] = {
   type = "technology",
   name = "physical-projectile-damage-2",
   icons = {
    {
     icon = "__base__/graphics/technology/physical-projectile-damage-1.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-damage.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "ammo-damage",
     ammo_category = "bullet",
     modifier = 0.1,
    },
    {
     type = "turret-attack",
     turret_id = "gun-turret",
     modifier = 0.1,
    },
    {
     type = "ammo-damage",
     ammo_category = "shotgun-shell",
     modifier = 0.1,
    },
   },
   prerequisites = {
    "physical-projectile-damage-1",
    "logistic-science-pack",
   },
   unit = {
    count = 200,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
    },
    time = 30,
   },
   upgrade = true,
  },
  ["weapon-shooting-speed-1"] = {
   type = "technology",
   name = "weapon-shooting-speed-1",
   icons = {
    {
     icon = "__base__/graphics/technology/weapon-shooting-speed-1.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-speed.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "gun-speed",
     ammo_category = "bullet",
     modifier = 0.1,
    },
    {
     type = "gun-speed",
     ammo_category = "shotgun-shell",
     modifier = 0.1,
    },
   },
   prerequisites = {
    "military",
   },
   unit = {
    count = 100,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
    },
    time = 30,
   },
   upgrade = true,
  },
  ["weapon-shooting-speed-2"] = {
   type = "technology",
   name = "weapon-shooting-speed-2",
   icons = {
    {
     icon = "__base__/graphics/technology/weapon-shooting-speed-1.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-speed.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "gun-speed",
     ammo_category = "bullet",
     modifier = 0.2,
    },
    {
     type = "gun-speed",
     ammo_category = "shotgun-shell",
     modifier = 0.2,
    },
   },
   prerequisites = {
    "weapon-shooting-speed-1",
    "logistic-science-pack",
   },
   unit = {
    count = 200,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
    },
    time = 30,
   },
   upgrade = true,
  },
  ["stronger-explosives-1"] = {
   type = "technology",
   name = "stronger-explosives-1",
   icons = {
    {
     icon = "__base__/graphics/technology/stronger-explosives-1.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-damage.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "ammo-damage",
     ammo_category = "grenade",
     modifier = 0.25,
    },
   },
   prerequisites = {
    "military-2",
   },
   unit = {
    count = 100,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
    },
    time = 30,
   },
   upgrade = true,
  },
  ["physical-projectile-damage-3"] = {
   type = "technology",
   name = "physical-projectile-damage-3",
   icons = {
    {
     icon = "__base__/graphics/technology/physical-projectile-damage-1.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-damage.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "ammo-damage",
     ammo_category = "bullet",
     modifier = 0.2,
    },
    {
     type = "turret-attack",
     turret_id = "gun-turret",
     modifier = 0.2,
    },
    {
     type = "ammo-damage",
     ammo_category = "shotgun-shell",
     modifier = 0.2,
    },
   },
   prerequisites = {
    "physical-projectile-damage-2",
    "military-science-pack",
   },
   unit = {
    count = 300,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
    },
    time = 60,
   },
   upgrade = true,
  },
  ["physical-projectile-damage-4"] = {
   type = "technology",
   name = "physical-projectile-damage-4",
   icons = {
    {
     icon = "__base__/graphics/technology/physical-projectile-damage-1.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-damage.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "ammo-damage",
     ammo_category = "bullet",
     modifier = 0.2,
    },
    {
     type = "turret-attack",
     turret_id = "gun-turret",
     modifier = 0.2,
    },
    {
     type = "ammo-damage",
     ammo_category = "shotgun-shell",
     modifier = 0.2,
    },
   },
   prerequisites = {
    "physical-projectile-damage-3",
   },
   unit = {
    count = 400,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
    },
    time = 60,
   },
   upgrade = true,
  },
  ["physical-projectile-damage-5"] = {
   type = "technology",
   name = "physical-projectile-damage-5",
   icons = {
    {
     icon = "__base__/graphics/technology/physical-projectile-damage-2.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-damage.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "ammo-damage",
     ammo_category = "bullet",
     modifier = 0.2,
    },
    {
     type = "turret-attack",
     turret_id = "gun-turret",
     modifier = 0.2,
    },
    {
     type = "ammo-damage",
     ammo_category = "shotgun-shell",
     modifier = 0.2,
    },
    {
     type = "ammo-damage",
     ammo_category = "cannon-shell",
     modifier = 0.9,
    },
   },
   prerequisites = {
    "physical-projectile-damage-4",
    "chemical-science-pack",
   },
   unit = {
    count = 500,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
    },
    time = 60,
   },
   upgrade = true,
  },
  ["physical-projectile-damage-6"] = {
   type = "technology",
   name = "physical-projectile-damage-6",
   icons = {
    {
     icon = "__base__/graphics/technology/physical-projectile-damage-2.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-damage.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "ammo-damage",
     ammo_category = "bullet",
     modifier = 0.2,
    },
    {
     type = "turret-attack",
     turret_id = "gun-turret",
     modifier = 0.2,
    },
    {
     type = "ammo-damage",
     ammo_category = "shotgun-shell",
     modifier = 0.4,
    },
    {
     type = "ammo-damage",
     ammo_category = "cannon-shell",
     modifier = 1.3,
    },
   },
   prerequisites = {
    "physical-projectile-damage-5",
    "utility-science-pack",
   },
   unit = {
    count = 600,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
    },
    time = 60,
   },
   upgrade = true,
  },
  ["physical-projectile-damage-7"] = {
   type = "technology",
   name = "physical-projectile-damage-7",
   icons = {
    {
     icon = "__base__/graphics/technology/physical-projectile-damage-2.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-damage.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "ammo-damage",
     ammo_category = "bullet",
     modifier = 0.2,
    },
    {
     type = "turret-attack",
     turret_id = "gun-turret",
     modifier = 0.2,
    },
    {
     type = "ammo-damage",
     ammo_category = "shotgun-shell",
     modifier = 0.4,
    },
    {
     type = "ammo-damage",
     ammo_category = "cannon-shell",
     modifier = 1,
    },
   },
   prerequisites = {
    "physical-projectile-damage-6",
    "space-science-pack",
   },
   unit = {
    count_formula = "2^(L-7)*1000",
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
    },
    time = 60,
   },
   max_level = "infinite",
   upgrade = true,
  },
  ["stronger-explosives-2"] = {
   type = "technology",
   name = "stronger-explosives-2",
   icons = {
    {
     icon = "__base__/graphics/technology/stronger-explosives-2.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-damage.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "ammo-damage",
     ammo_category = "grenade",
     modifier = 0.2,
    },
    {
     type = "ammo-damage",
     ammo_category = "landmine",
     modifier = 0.2,
    },
   },
   prerequisites = {
    "stronger-explosives-1",
    "military-science-pack",
   },
   unit = {
    count = 200,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
    },
    time = 30,
   },
   upgrade = true,
  },
  ["stronger-explosives-3"] = {
   type = "technology",
   name = "stronger-explosives-3",
   icons = {
    {
     icon = "__base__/graphics/technology/stronger-explosives-3.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-damage.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "ammo-damage",
     ammo_category = "rocket",
     modifier = 0.3,
    },
    {
     type = "ammo-damage",
     ammo_category = "grenade",
     modifier = 0.2,
    },
    {
     type = "ammo-damage",
     ammo_category = "landmine",
     modifier = 0.2,
    },
   },
   prerequisites = {
    "stronger-explosives-2",
    "chemical-science-pack",
   },
   unit = {
    count = 300,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
    },
    time = 60,
   },
   upgrade = true,
  },
  ["stronger-explosives-4"] = {
   type = "technology",
   name = "stronger-explosives-4",
   icons = {
    {
     icon = "__base__/graphics/technology/stronger-explosives-3.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-damage.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "ammo-damage",
     ammo_category = "rocket",
     modifier = 0.4,
    },
    {
     type = "ammo-damage",
     ammo_category = "grenade",
     modifier = 0.2,
    },
    {
     type = "ammo-damage",
     ammo_category = "landmine",
     modifier = 0.2,
    },
   },
   prerequisites = {
    "stronger-explosives-3",
    "utility-science-pack",
   },
   unit = {
    count = 400,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
    },
    time = 60,
   },
   upgrade = true,
  },
  ["stronger-explosives-5"] = {
   type = "technology",
   name = "stronger-explosives-5",
   icons = {
    {
     icon = "__base__/graphics/technology/stronger-explosives-3.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-damage.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "ammo-damage",
     ammo_category = "rocket",
     modifier = 0.5,
    },
    {
     type = "ammo-damage",
     ammo_category = "grenade",
     modifier = 0.2,
    },
    {
     type = "ammo-damage",
     ammo_category = "landmine",
     modifier = 0.2,
    },
   },
   prerequisites = {
    "stronger-explosives-4",
    "space-science-pack",
   },
   unit = {
    count = 500,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
    },
    time = 60,
   },
   upgrade = true,
  },
  ["stronger-explosives-6"] = {
   type = "technology",
   name = "stronger-explosives-6",
   icons = {
    {
     icon = "__base__/graphics/technology/stronger-explosives-3.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-damage.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "ammo-damage",
     ammo_category = "rocket",
     modifier = 0.6,
    },
    {
     type = "ammo-damage",
     ammo_category = "grenade",
     modifier = 0.2,
    },
    {
     type = "ammo-damage",
     ammo_category = "landmine",
     modifier = 0.2,
    },
   },
   prerequisites = {
    "stronger-explosives-5",
   },
   unit = {
    count = 600,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
    },
    time = 60,
   },
   upgrade = true,
  },
  ["stronger-explosives-7"] = {
   type = "technology",
   name = "stronger-explosives-7",
   icons = {
    {
     icon = "__base__/graphics/technology/stronger-explosives-3.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-damage.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "ammo-damage",
     ammo_category = "rocket",
     modifier = 0.5,
    },
    {
     type = "ammo-damage",
     ammo_category = "grenade",
     modifier = 0.2,
    },
    {
     type = "ammo-damage",
     ammo_category = "landmine",
     modifier = 0.2,
    },
   },
   prerequisites = {
    "stronger-explosives-6",
    "agricultural-science-pack",
   },
   unit = {
    count_formula = "2^(L-7)*1000",
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
     {
      "agricultural-science-pack",
      1,
     },
    },
    time = 60,
   },
   max_level = "infinite",
   upgrade = true,
  },
  ["refined-flammables-1"] = {
   type = "technology",
   name = "refined-flammables-1",
   icons = {
    {
     icon = "__base__/graphics/technology/refined-flammables.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-damage.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "ammo-damage",
     ammo_category = "flamethrower",
     modifier = 0.2,
    },
    {
     type = "turret-attack",
     turret_id = "flamethrower-turret",
     modifier = 0.2,
    },
   },
   prerequisites = {
    "flamethrower",
   },
   unit = {
    count = 100,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
    },
    time = 30,
   },
   upgrade = true,
  },
  ["refined-flammables-2"] = {
   type = "technology",
   name = "refined-flammables-2",
   icons = {
    {
     icon = "__base__/graphics/technology/refined-flammables.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-damage.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "ammo-damage",
     ammo_category = "flamethrower",
     modifier = 0.2,
    },
    {
     type = "turret-attack",
     turret_id = "flamethrower-turret",
     modifier = 0.2,
    },
   },
   prerequisites = {
    "refined-flammables-1",
   },
   unit = {
    count = 200,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
    },
    time = 30,
   },
   upgrade = true,
  },
  ["refined-flammables-3"] = {
   type = "technology",
   name = "refined-flammables-3",
   icons = {
    {
     icon = "__base__/graphics/technology/refined-flammables.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-damage.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "ammo-damage",
     ammo_category = "flamethrower",
     modifier = 0.2,
    },
    {
     type = "turret-attack",
     turret_id = "flamethrower-turret",
     modifier = 0.2,
    },
   },
   prerequisites = {
    "refined-flammables-2",
    "chemical-science-pack",
   },
   unit = {
    count = 300,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
    },
    time = 60,
   },
   upgrade = true,
  },
  ["refined-flammables-4"] = {
   type = "technology",
   name = "refined-flammables-4",
   icons = {
    {
     icon = "__base__/graphics/technology/refined-flammables.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-damage.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "ammo-damage",
     ammo_category = "flamethrower",
     modifier = 0.3,
    },
    {
     type = "turret-attack",
     turret_id = "flamethrower-turret",
     modifier = 0.3,
    },
   },
   prerequisites = {
    "refined-flammables-3",
    "utility-science-pack",
   },
   unit = {
    count = 400,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
    },
    time = 60,
   },
   upgrade = true,
  },
  ["refined-flammables-5"] = {
   type = "technology",
   name = "refined-flammables-5",
   icons = {
    {
     icon = "__base__/graphics/technology/refined-flammables.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-damage.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "ammo-damage",
     ammo_category = "flamethrower",
     modifier = 0.3,
    },
    {
     type = "turret-attack",
     turret_id = "flamethrower-turret",
     modifier = 0.3,
    },
   },
   prerequisites = {
    "refined-flammables-4",
   },
   unit = {
    count = 500,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
    },
    time = 60,
   },
   upgrade = true,
  },
  ["refined-flammables-6"] = {
   type = "technology",
   name = "refined-flammables-6",
   icons = {
    {
     icon = "__base__/graphics/technology/refined-flammables.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-damage.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "ammo-damage",
     ammo_category = "flamethrower",
     modifier = 0.4,
    },
    {
     type = "turret-attack",
     turret_id = "flamethrower-turret",
     modifier = 0.4,
    },
   },
   prerequisites = {
    "refined-flammables-5",
    "space-science-pack",
   },
   unit = {
    count = 600,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
    },
    time = 60,
   },
   upgrade = true,
  },
  ["refined-flammables-7"] = {
   type = "technology",
   name = "refined-flammables-7",
   icons = {
    {
     icon = "__base__/graphics/technology/refined-flammables.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-damage.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "ammo-damage",
     ammo_category = "flamethrower",
     modifier = 0.2,
    },
    {
     type = "turret-attack",
     turret_id = "flamethrower-turret",
     modifier = 0.2,
    },
   },
   prerequisites = {
    "refined-flammables-6",
    "agricultural-science-pack",
   },
   unit = {
    count_formula = "2^(L-7)*1000",
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
     {
      "agricultural-science-pack",
      1,
     },
    },
    time = 60,
   },
   max_level = "infinite",
   upgrade = true,
  },
  ["laser-weapons-damage-1"] = {
   type = "technology",
   name = "laser-weapons-damage-1",
   icons = {
    {
     icon = "__base__/graphics/technology/laser-weapons-damage.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-damage.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "ammo-damage",
     ammo_category = "laser",
     modifier = 0.2,
    },
   },
   prerequisites = {
    "laser",
    "military-science-pack",
   },
   unit = {
    count = 100,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
    },
    time = 30,
   },
   upgrade = true,
  },
  ["laser-weapons-damage-2"] = {
   type = "technology",
   name = "laser-weapons-damage-2",
   icons = {
    {
     icon = "__base__/graphics/technology/laser-weapons-damage.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-damage.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "ammo-damage",
     ammo_category = "laser",
     modifier = 0.2,
    },
   },
   prerequisites = {
    "laser-weapons-damage-1",
   },
   unit = {
    count = 200,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
    },
    time = 30,
   },
   upgrade = true,
  },
  ["laser-weapons-damage-3"] = {
   type = "technology",
   name = "laser-weapons-damage-3",
   icons = {
    {
     icon = "__base__/graphics/technology/laser-weapons-damage.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-damage.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "ammo-damage",
     ammo_category = "laser",
     modifier = 0.3,
    },
   },
   prerequisites = {
    "laser-weapons-damage-2",
   },
   unit = {
    count = 300,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
    },
    time = 60,
   },
   upgrade = true,
  },
  ["laser-weapons-damage-4"] = {
   type = "technology",
   name = "laser-weapons-damage-4",
   icons = {
    {
     icon = "__base__/graphics/technology/laser-weapons-damage.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-damage.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "ammo-damage",
     ammo_category = "laser",
     modifier = 0.4,
    },
   },
   prerequisites = {
    "laser-weapons-damage-3",
   },
   unit = {
    count = 400,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
    },
    time = 60,
   },
   upgrade = true,
  },
  ["laser-weapons-damage-5"] = {
   type = "technology",
   name = "laser-weapons-damage-5",
   icons = {
    {
     icon = "__base__/graphics/technology/laser-weapons-damage.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-damage.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     ammo_category = "laser",
     modifier = 0.5,
     type = "ammo-damage",
    },
   },
   prerequisites = {
    "laser-weapons-damage-4",
    "utility-science-pack",
   },
   unit = {
    count = 500,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
    },
    time = 60,
   },
   upgrade = true,
  },
  ["laser-weapons-damage-6"] = {
   type = "technology",
   name = "laser-weapons-damage-6",
   icons = {
    {
     icon = "__base__/graphics/technology/laser-weapons-damage.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-damage.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     ammo_category = "laser",
     modifier = 0.7,
     type = "ammo-damage",
    },
   },
   prerequisites = {
    "laser-weapons-damage-5",
   },
   unit = {
    count = 600,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
    },
    time = 60,
   },
   upgrade = true,
  },
  ["laser-weapons-damage-7"] = {
   type = "technology",
   name = "laser-weapons-damage-7",
   icons = {
    {
     icon = "__base__/graphics/technology/laser-weapons-damage.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-damage.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     ammo_category = "laser",
     modifier = 0.7,
     type = "ammo-damage",
    },
   },
   prerequisites = {
    "laser-weapons-damage-6",
    "space-science-pack",
   },
   unit = {
    count_formula = "2^(L-7)*1000",
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
    },
    time = 60,
   },
   max_level = "infinite",
   upgrade = true,
  },
  ["weapon-shooting-speed-3"] = {
   type = "technology",
   name = "weapon-shooting-speed-3",
   icons = {
    {
     icon = "__base__/graphics/technology/weapon-shooting-speed-2.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-speed.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "gun-speed",
     ammo_category = "bullet",
     modifier = 0.2,
    },
    {
     type = "gun-speed",
     ammo_category = "shotgun-shell",
     modifier = 0.2,
    },
    {
     type = "gun-speed",
     ammo_category = "rocket",
     modifier = 0.5,
    },
   },
   prerequisites = {
    "weapon-shooting-speed-2",
    "military-science-pack",
   },
   unit = {
    count = 300,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
    },
    time = 60,
   },
   upgrade = true,
  },
  ["weapon-shooting-speed-4"] = {
   type = "technology",
   name = "weapon-shooting-speed-4",
   icons = {
    {
     icon = "__base__/graphics/technology/weapon-shooting-speed-2.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-speed.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "gun-speed",
     ammo_category = "bullet",
     modifier = 0.3,
    },
    {
     type = "gun-speed",
     ammo_category = "shotgun-shell",
     modifier = 0.3,
    },
    {
     type = "gun-speed",
     ammo_category = "rocket",
     modifier = 0.7,
    },
   },
   prerequisites = {
    "weapon-shooting-speed-3",
   },
   unit = {
    count = 400,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
    },
    time = 60,
   },
   upgrade = true,
  },
  ["weapon-shooting-speed-5"] = {
   type = "technology",
   name = "weapon-shooting-speed-5",
   icons = {
    {
     icon = "__base__/graphics/technology/weapon-shooting-speed-3.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-speed.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "gun-speed",
     ammo_category = "bullet",
     modifier = 0.3,
    },
    {
     type = "gun-speed",
     ammo_category = "shotgun-shell",
     modifier = 0.4,
    },
    {
     type = "gun-speed",
     ammo_category = "cannon-shell",
     modifier = 0.8,
    },
    {
     type = "gun-speed",
     ammo_category = "rocket",
     modifier = 0.9,
    },
   },
   prerequisites = {
    "weapon-shooting-speed-4",
    "chemical-science-pack",
   },
   unit = {
    count = 500,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
    },
    time = 60,
   },
   upgrade = true,
  },
  ["weapon-shooting-speed-6"] = {
   type = "technology",
   name = "weapon-shooting-speed-6",
   icons = {
    {
     icon = "__base__/graphics/technology/weapon-shooting-speed-3.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-speed.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "gun-speed",
     ammo_category = "bullet",
     modifier = 0.4,
    },
    {
     type = "gun-speed",
     ammo_category = "shotgun-shell",
     modifier = 0.4,
    },
    {
     type = "gun-speed",
     ammo_category = "cannon-shell",
     modifier = 1.5,
    },
    {
     type = "gun-speed",
     ammo_category = "rocket",
     modifier = 1.3,
    },
   },
   prerequisites = {
    "weapon-shooting-speed-5",
    "utility-science-pack",
   },
   unit = {
    count = 600,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
    },
    time = 60,
   },
   upgrade = true,
  },
  ["laser-shooting-speed-1"] = {
   type = "technology",
   name = "laser-shooting-speed-1",
   icons = {
    {
     icon = "__base__/graphics/technology/laser-shooting-speed.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-speed.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "gun-speed",
     ammo_category = "laser",
     modifier = 0.1,
    },
   },
   prerequisites = {
    "laser",
    "military-science-pack",
   },
   unit = {
    count = 50,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
    },
    time = 30,
   },
   upgrade = true,
  },
  ["laser-shooting-speed-2"] = {
   type = "technology",
   name = "laser-shooting-speed-2",
   icons = {
    {
     icon = "__base__/graphics/technology/laser-shooting-speed.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-speed.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "gun-speed",
     ammo_category = "laser",
     modifier = 0.2,
    },
   },
   prerequisites = {
    "laser-shooting-speed-1",
   },
   unit = {
    count = 100,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
    },
    time = 30,
   },
   upgrade = true,
  },
  ["laser-shooting-speed-3"] = {
   type = "technology",
   name = "laser-shooting-speed-3",
   icons = {
    {
     icon = "__base__/graphics/technology/laser-shooting-speed.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-speed.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "gun-speed",
     ammo_category = "laser",
     modifier = 0.3,
    },
   },
   prerequisites = {
    "laser-shooting-speed-2",
   },
   unit = {
    count = 200,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
    },
    time = 60,
   },
   upgrade = true,
  },
  ["laser-shooting-speed-4"] = {
   type = "technology",
   name = "laser-shooting-speed-4",
   icons = {
    {
     icon = "__base__/graphics/technology/laser-shooting-speed.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-speed.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "gun-speed",
     ammo_category = "laser",
     modifier = 0.3,
    },
   },
   prerequisites = {
    "laser-shooting-speed-3",
   },
   unit = {
    count = 200,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
    },
    time = 60,
   },
   upgrade = true,
  },
  ["laser-shooting-speed-5"] = {
   type = "technology",
   name = "laser-shooting-speed-5",
   icons = {
    {
     icon = "__base__/graphics/technology/laser-shooting-speed.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-speed.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "gun-speed",
     ammo_category = "laser",
     modifier = 0.4,
    },
   },
   prerequisites = {
    "laser-shooting-speed-4",
    "utility-science-pack",
   },
   unit = {
    count = 200,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
    },
    time = 60,
   },
   upgrade = true,
  },
  ["laser-shooting-speed-6"] = {
   type = "technology",
   name = "laser-shooting-speed-6",
   icons = {
    {
     icon = "__base__/graphics/technology/laser-shooting-speed.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-speed.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "gun-speed",
     ammo_category = "laser",
     modifier = 0.4,
    },
   },
   prerequisites = {
    "laser-shooting-speed-5",
   },
   unit = {
    count = 350,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
    },
    time = 60,
   },
   upgrade = true,
  },
  ["laser-shooting-speed-7"] = {
   type = "technology",
   name = "laser-shooting-speed-7",
   icons = {
    {
     icon = "__base__/graphics/technology/laser-shooting-speed.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-speed.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "gun-speed",
     ammo_category = "laser",
     modifier = 0.5,
    },
   },
   prerequisites = {
    "laser-shooting-speed-6",
   },
   unit = {
    count = 450,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
    },
    time = 60,
   },
   upgrade = true,
  },
  ["artillery-shell-range-1"] = {
   type = "technology",
   name = "artillery-shell-range-1",
   icons = {
    {
     icon = "__base__/graphics/technology/artillery-range.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-range.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "artillery-range",
     modifier = 0.3,
    },
   },
   prerequisites = {
    "artillery",
   },
   unit = {
    count_formula = "2^(L-1)*1000",
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
     {
      "metallurgic-science-pack",
      1,
     },
    },
    time = 60,
   },
   max_level = "infinite",
  },
  ["artillery-shell-speed-1"] = {
   type = "technology",
   name = "artillery-shell-speed-1",
   icons = {
    {
     icon = "__base__/graphics/technology/artillery-speed.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-speed.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "gun-speed",
     ammo_category = "artillery-shell",
     icon = "__base__/graphics/icons/artillery-shell.png",
     modifier = 1,
    },
   },
   prerequisites = {
    "artillery",
   },
   unit = {
    count_formula = "2^(L-1)*1000",
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
     {
      "metallurgic-science-pack",
      1,
     },
    },
    time = 60,
   },
   max_level = "infinite",
  },
  ["follower-robot-count-1"] = {
   type = "technology",
   name = "follower-robot-count-1",
   icons = {
    {
     icon = "__base__/graphics/technology/follower-robots.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-count.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "maximum-following-robots-count",
     modifier = 5,
    },
   },
   prerequisites = {
    "defender",
   },
   unit = {
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
    },
    time = 30,
    count = 100,
   },
   upgrade = true,
  },
  ["follower-robot-count-2"] = {
   type = "technology",
   name = "follower-robot-count-2",
   icons = {
    {
     icon = "__base__/graphics/technology/follower-robots.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-count.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "maximum-following-robots-count",
     modifier = 10,
    },
   },
   prerequisites = {
    "follower-robot-count-1",
   },
   unit = {
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
    },
    time = 30,
    count = 200,
   },
   upgrade = true,
  },
  ["follower-robot-count-3"] = {
   type = "technology",
   name = "follower-robot-count-3",
   icons = {
    {
     icon = "__base__/graphics/technology/follower-robots.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-count.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "maximum-following-robots-count",
     modifier = 10,
    },
   },
   prerequisites = {
    "follower-robot-count-2",
    "chemical-science-pack",
   },
   unit = {
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
    },
    time = 30,
    count = 300,
   },
   upgrade = true,
  },
  ["follower-robot-count-4"] = {
   type = "technology",
   name = "follower-robot-count-4",
   icons = {
    {
     icon = "__base__/graphics/technology/follower-robots.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-count.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "maximum-following-robots-count",
     modifier = 20,
    },
   },
   prerequisites = {
    "follower-robot-count-3",
    "destroyer",
   },
   unit = {
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
    },
    time = 30,
    count = 400,
   },
   upgrade = true,
  },
  ["follower-robot-count-5"] = {
   type = "technology",
   name = "follower-robot-count-5",
   icons = {
    {
     icon = "__base__/graphics/technology/follower-robots.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-count.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "maximum-following-robots-count",
     modifier = 25,
    },
   },
   prerequisites = {
    "follower-robot-count-4",
    "space-science-pack",
    "production-science-pack",
   },
   unit = {
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
     {
      "production-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
    },
    time = 30,
    count_formula = "1000*(L-4)",
   },
   max_level = "infinite",
   upgrade = true,
  },
  ["bulk-inserter"] = {
   type = "technology",
   name = "bulk-inserter",
   icon = "__base__/graphics/technology/bulk-inserter.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "bulk-inserter",
    },
    {
     type = "bulk-inserter-capacity-bonus",
     modifier = 1,
    },
   },
   prerequisites = {
    "fast-inserter",
    "logistics-2",
    "advanced-circuit",
   },
   unit = {
    count = 150,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
    },
    time = 30,
   },
  },
  ["inserter-capacity-bonus-1"] = {
   type = "technology",
   name = "inserter-capacity-bonus-1",
   icons = {
    {
     icon = "__base__/graphics/technology/inserter-capacity.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-capacity.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "bulk-inserter-capacity-bonus",
     modifier = 1,
    },
   },
   prerequisites = {
    "bulk-inserter",
   },
   unit = {
    count = 200,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
    },
    time = 30,
   },
   upgrade = true,
  },
  ["inserter-capacity-bonus-2"] = {
   type = "technology",
   name = "inserter-capacity-bonus-2",
   icons = {
    {
     icon = "__base__/graphics/technology/inserter-capacity.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-capacity.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "inserter-stack-size-bonus",
     modifier = 1,
    },
    {
     type = "bulk-inserter-capacity-bonus",
     modifier = 1,
    },
   },
   prerequisites = {
    "inserter-capacity-bonus-1",
   },
   unit = {
    count = 250,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
    },
    time = 30,
   },
   upgrade = true,
  },
  ["inserter-capacity-bonus-3"] = {
   type = "technology",
   name = "inserter-capacity-bonus-3",
   icons = {
    {
     icon = "__base__/graphics/technology/inserter-capacity.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-capacity.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "bulk-inserter-capacity-bonus",
     modifier = 1,
    },
   },
   prerequisites = {
    "inserter-capacity-bonus-2",
    "chemical-science-pack",
   },
   unit = {
    count = 250,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
    },
    time = 30,
   },
   upgrade = true,
  },
  ["inserter-capacity-bonus-4"] = {
   type = "technology",
   name = "inserter-capacity-bonus-4",
   icons = {
    {
     icon = "__base__/graphics/technology/inserter-capacity.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-capacity.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "bulk-inserter-capacity-bonus",
     modifier = 1,
    },
   },
   prerequisites = {
    "inserter-capacity-bonus-3",
    "production-science-pack",
   },
   unit = {
    count = 250,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "production-science-pack",
      1,
     },
    },
    time = 30,
   },
   upgrade = true,
  },
  ["inserter-capacity-bonus-5"] = {
   type = "technology",
   name = "inserter-capacity-bonus-5",
   icons = {
    {
     icon = "__base__/graphics/technology/inserter-capacity.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-capacity.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "bulk-inserter-capacity-bonus",
     modifier = 2,
    },
   },
   prerequisites = {
    "inserter-capacity-bonus-4",
   },
   unit = {
    count = 300,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "production-science-pack",
      1,
     },
    },
    time = 30,
   },
   upgrade = true,
  },
  ["inserter-capacity-bonus-6"] = {
   type = "technology",
   name = "inserter-capacity-bonus-6",
   icons = {
    {
     icon = "__base__/graphics/technology/inserter-capacity.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-capacity.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "bulk-inserter-capacity-bonus",
     modifier = 2,
    },
   },
   prerequisites = {
    "inserter-capacity-bonus-5",
   },
   unit = {
    count = 400,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "production-science-pack",
      1,
     },
    },
    time = 30,
   },
   upgrade = true,
  },
  ["inserter-capacity-bonus-7"] = {
   type = "technology",
   name = "inserter-capacity-bonus-7",
   icons = {
    {
     icon = "__base__/graphics/technology/inserter-capacity.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-capacity.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "inserter-stack-size-bonus",
     modifier = 1,
    },
    {
     type = "bulk-inserter-capacity-bonus",
     modifier = 2,
    },
   },
   prerequisites = {
    "inserter-capacity-bonus-6",
    "utility-science-pack",
   },
   unit = {
    count = 600,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "production-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
    },
    time = 30,
   },
   upgrade = true,
  },
  automation = {
   type = "technology",
   name = "automation",
   icon = "__base__/graphics/technology/automation-1.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "assembling-machine-1",
    },
    {
     type = "unlock-recipe",
     recipe = "long-handed-inserter",
    },
   },
   prerequisites = {
    "automation-science-pack",
   },
   unit = {
    count = 10,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
    },
    time = 10,
   },
   ignore_tech_cost_multiplier = true,
  },
  ["automation-2"] = {
   type = "technology",
   name = "automation-2",
   icon = "__base__/graphics/technology/automation-2.png",
   icon_size = 256,
   localised_description = {
    "technology-description.automation-2",
   },
   effects = {
    {
     type = "unlock-recipe",
     recipe = "assembling-machine-2",
    },
   },
   prerequisites = {
    "automation",
    "steel-processing",
    "logistic-science-pack",
   },
   unit = {
    count = 40,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
    },
    time = 15,
   },
  },
  ["logistic-science-pack"] = {
   type = "technology",
   name = "logistic-science-pack",
   localised_name = {
    "technology-name.logistic-science-pack",
   },
   localised_description = {
    "technology-description.logistic-science-pack",
   },
   icon = "__base__/graphics/technology/logistic-science-pack.png",
   icon_size = 256,
   essential = true,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "logistic-science-pack",
    },
   },
   prerequisites = {
    "automation-science-pack",
   },
   unit = {
    count = 75,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
    },
    time = 5,
   },
  },
  ["steel-processing"] = {
   type = "technology",
   name = "steel-processing",
   icon = "__base__/graphics/technology/steel-processing.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "steel-plate",
    },
    {
     type = "unlock-recipe",
     recipe = "steel-chest",
    },
   },
   prerequisites = {
    "automation-science-pack",
   },
   unit = {
    count = 50,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
    },
    time = 5,
   },
  },
  ["steel-axe"] = {
   type = "technology",
   name = "steel-axe",
   icon = "__base__/graphics/technology/steel-axe.png",
   icon_size = 256,
   effects = {
    {
     type = "character-mining-speed",
     modifier = 1,
    },
   },
   prerequisites = {
    "steel-processing",
   },
   research_trigger = {
    type = "craft-item",
    item = "steel-plate",
    count = 50,
   },
  },
  military = {
   type = "technology",
   name = "military",
   icon = "__base__/graphics/technology/military.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "submachine-gun",
    },
    {
     type = "unlock-recipe",
     recipe = "shotgun",
    },
    {
     type = "unlock-recipe",
     recipe = "shotgun-shell",
    },
   },
   prerequisites = {
    "automation-science-pack",
   },
   unit = {
    count = 10,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
    },
    time = 15,
   },
  },
  ["military-2"] = {
   type = "technology",
   name = "military-2",
   icon = "__base__/graphics/technology/military.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "piercing-rounds-magazine",
    },
    {
     type = "unlock-recipe",
     recipe = "grenade",
    },
   },
   prerequisites = {
    "military",
    "steel-processing",
    "logistic-science-pack",
   },
   unit = {
    count = 20,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
    },
    time = 15,
   },
  },
  ["fast-inserter"] = {
   type = "technology",
   name = "fast-inserter",
   icon = "__base__/graphics/technology/fast-inserter.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "fast-inserter",
    },
   },
   prerequisites = {
    "automation-science-pack",
   },
   unit = {
    count = 30,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
    },
    time = 15,
   },
  },
  logistics = {
   type = "technology",
   name = "logistics",
   icon = "__base__/graphics/technology/logistics-1.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "underground-belt",
    },
    {
     type = "unlock-recipe",
     recipe = "splitter",
    },
   },
   prerequisites = {
    "automation-science-pack",
   },
   unit = {
    count = 20,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
    },
    time = 15,
   },
  },
  railway = {
   type = "technology",
   name = "railway",
   icon = "__base__/graphics/technology/railway.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "rail",
    },
    {
     type = "unlock-recipe",
     recipe = "locomotive",
    },
    {
     type = "unlock-recipe",
     recipe = "cargo-wagon",
    },
    {
     type = "unlock-recipe",
     recipe = "iron-stick",
    },
   },
   prerequisites = {
    "logistics-2",
    "engine",
   },
   unit = {
    count = 75,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
    },
    time = 30,
   },
  },
  ["automated-rail-transportation"] = {
   type = "technology",
   name = "automated-rail-transportation",
   icon = "__base__/graphics/technology/automated-rail-transportation.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "train-stop",
    },
    {
     type = "unlock-recipe",
     recipe = "rail-signal",
    },
    {
     type = "unlock-recipe",
     recipe = "rail-chain-signal",
    },
   },
   prerequisites = {
    "railway",
   },
   unit = {
    count = 200,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
    },
    time = 30,
   },
  },
  automobilism = {
   type = "technology",
   name = "automobilism",
   icon = "__base__/graphics/technology/automobilism.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "car",
    },
   },
   prerequisites = {
    "logistics-2",
    "engine",
   },
   unit = {
    count = 100,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
    },
    time = 30,
   },
  },
  lamp = {
   type = "technology",
   name = "lamp",
   icon = "__base__/graphics/technology/lamp.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "small-lamp",
    },
   },
   prerequisites = {
    "automation-science-pack",
   },
   unit = {
    count = 10,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
    },
    time = 15,
   },
  },
  ["solar-energy"] = {
   type = "technology",
   name = "solar-energy",
   icon = "__base__/graphics/technology/solar-energy.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "solar-panel",
    },
   },
   prerequisites = {
    "steel-processing",
    "logistic-science-pack",
   },
   unit = {
    count = 250,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
    },
    time = 30,
   },
  },
  ["heavy-armor"] = {
   type = "technology",
   name = "heavy-armor",
   icon = "__base__/graphics/technology/heavy-armor.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "heavy-armor",
    },
   },
   prerequisites = {
    "military",
    "steel-processing",
   },
   unit = {
    count = 30,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
    },
    time = 30,
   },
  },
  ["gun-turret"] = {
   type = "technology",
   name = "gun-turret",
   icon = "__base__/graphics/technology/gun-turret.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "gun-turret",
    },
   },
   prerequisites = {
    "automation-science-pack",
   },
   unit = {
    count = 10,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
    },
    time = 10,
   },
  },
  ["research-speed-1"] = {
   type = "technology",
   name = "research-speed-1",
   icons = {
    {
     icon = "__base__/graphics/technology/research-speed.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-speed.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "laboratory-speed",
     modifier = 0.2,
    },
   },
   prerequisites = {
    "automation-2",
   },
   unit = {
    count = 100,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
    },
    time = 30,
   },
   upgrade = true,
  },
  ["research-speed-2"] = {
   type = "technology",
   name = "research-speed-2",
   icons = {
    {
     icon = "__base__/graphics/technology/research-speed.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-speed.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "laboratory-speed",
     modifier = 0.3,
    },
   },
   prerequisites = {
    "research-speed-1",
   },
   unit = {
    count = 200,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
    },
    time = 30,
   },
   upgrade = true,
  },
  ["electric-energy-distribution-1"] = {
   type = "technology",
   name = "electric-energy-distribution-1",
   icon = "__base__/graphics/technology/electric-energy-distribution-1.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "medium-electric-pole",
    },
    {
     type = "unlock-recipe",
     recipe = "big-electric-pole",
    },
    {
     type = "unlock-recipe",
     recipe = "iron-stick",
    },
   },
   prerequisites = {
    "steel-processing",
    "logistic-science-pack",
   },
   unit = {
    count = 120,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
    },
    time = 30,
   },
  },
  ["advanced-material-processing"] = {
   type = "technology",
   name = "advanced-material-processing",
   icon = "__base__/graphics/technology/advanced-material-processing.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "steel-furnace",
    },
   },
   prerequisites = {
    "steel-processing",
    "logistic-science-pack",
   },
   unit = {
    count = 75,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
    },
    time = 30,
   },
  },
  concrete = {
   type = "technology",
   name = "concrete",
   icon = "__base__/graphics/technology/concrete.png",
   icon_size = 256,
   prerequisites = {
    "advanced-material-processing",
    "automation-2",
   },
   unit = {
    count = 250,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
    },
    time = 30,
   },
   effects = {
    {
     type = "unlock-recipe",
     recipe = "concrete",
    },
    {
     type = "unlock-recipe",
     recipe = "hazard-concrete",
    },
    {
     type = "unlock-recipe",
     recipe = "refined-concrete",
    },
    {
     type = "unlock-recipe",
     recipe = "refined-hazard-concrete",
    },
    {
     type = "unlock-recipe",
     recipe = "iron-stick",
    },
   },
  },
  engine = {
   type = "technology",
   name = "engine",
   icon = "__base__/graphics/technology/engine.png",
   icon_size = 256,
   prerequisites = {
    "steel-processing",
    "logistic-science-pack",
   },
   unit = {
    count = 100,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
    },
    time = 15,
   },
   effects = {
    {
     type = "unlock-recipe",
     recipe = "engine-unit",
    },
   },
  },
  landfill = {
   type = "technology",
   name = "landfill",
   icon = "__base__/graphics/technology/landfill.png",
   icon_size = 256,
   prerequisites = {
    "logistic-science-pack",
   },
   unit = {
    count = 50,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
    },
    time = 30,
   },
   effects = {
    {
     type = "unlock-recipe",
     recipe = "landfill",
    },
   },
  },
  ["logistics-2"] = {
   type = "technology",
   name = "logistics-2",
   icon = "__base__/graphics/technology/logistics-2.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "fast-transport-belt",
    },
    {
     type = "unlock-recipe",
     recipe = "fast-underground-belt",
    },
    {
     type = "unlock-recipe",
     recipe = "fast-splitter",
    },
   },
   prerequisites = {
    "logistics",
    "logistic-science-pack",
   },
   unit = {
    count = 200,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
    },
    time = 30,
   },
  },
  toolbelt = {
   type = "technology",
   name = "toolbelt",
   icons = {
    {
     icon = "__base__/graphics/technology/toolbelt.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-capacity.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   prerequisites = {
    "logistic-science-pack",
   },
   effects = {
    {
     type = "character-inventory-slots-bonus",
     modifier = 10,
    },
   },
   unit = {
    count = 100,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
    },
    time = 30,
   },
  },
  ["stone-wall"] = {
   type = "technology",
   name = "stone-wall",
   icon = "__base__/graphics/technology/stone-wall.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "stone-wall",
    },
   },
   prerequisites = {
    "automation-science-pack",
   },
   unit = {
    count = 10,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
    },
    time = 10,
   },
  },
  gate = {
   type = "technology",
   name = "gate",
   localised_description = {
    "technology-description.gates",
   },
   icon = "__base__/graphics/technology/gate.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "gate",
    },
   },
   prerequisites = {
    "stone-wall",
    "military-2",
   },
   unit = {
    count = 100,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
    },
    time = 30,
   },
  },
  ["chemical-science-pack"] = {
   type = "technology",
   name = "chemical-science-pack",
   localised_name = {
    "technology-name.chemical-science-pack",
   },
   localised_description = {
    "technology-description.chemical-science-pack",
   },
   icon = "__base__/graphics/technology/chemical-science-pack.png",
   icon_size = 256,
   essential = true,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "chemical-science-pack",
    },
   },
   unit = {
    count = 75,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
    },
    time = 10,
   },
   prerequisites = {
    "advanced-circuit",
    "sulfur-processing",
   },
  },
  ["military-science-pack"] = {
   type = "technology",
   name = "military-science-pack",
   icon = "__base__/graphics/technology/military-science-pack.png",
   icon_size = 256,
   essential = true,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "military-science-pack",
    },
   },
   unit = {
    count = 30,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
    },
    time = 15,
   },
   prerequisites = {
    "military-2",
    "stone-wall",
   },
  },
  ["production-science-pack"] = {
   type = "technology",
   name = "production-science-pack",
   icon = "__base__/graphics/technology/production-science-pack.png",
   icon_size = 256,
   essential = true,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "production-science-pack",
    },
   },
   unit = {
    count = 100,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
    },
    time = 30,
   },
   prerequisites = {
    "productivity-module",
    "advanced-material-processing-2",
    "railway",
   },
  },
  ["utility-science-pack"] = {
   type = "technology",
   name = "utility-science-pack",
   icon = "__base__/graphics/technology/utility-science-pack.png",
   icon_size = 256,
   essential = true,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "utility-science-pack",
    },
   },
   unit = {
    count = 100,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
    },
    time = 30,
   },
   prerequisites = {
    "robotics",
    "processing-unit",
    "low-density-structure",
   },
  },
  ["space-science-pack"] = {
   type = "technology",
   name = "space-science-pack",
   icon = "__base__/graphics/technology/space-science-pack.png",
   icon_size = 256,
   essential = true,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "space-science-pack",
    },
   },
   research_trigger = {
    type = "build-entity",
    entity = "asteroid-collector",
   },
   prerequisites = {
    "space-platform",
   },
   localised_description = {
    "technology-description.space-science-pack-space-age",
   },
  },
  ["military-3"] = {
   type = "technology",
   name = "military-3",
   icon = "__base__/graphics/technology/military.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "poison-capsule",
    },
    {
     type = "unlock-recipe",
     recipe = "slowdown-capsule",
    },
    {
     type = "unlock-recipe",
     recipe = "piercing-shotgun-shell",
    },
   },
   prerequisites = {
    "chemical-science-pack",
    "military-science-pack",
   },
   unit = {
    count = 100,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
    },
    time = 30,
   },
  },
  ["military-4"] = {
   type = "technology",
   name = "military-4",
   icon = "__base__/graphics/technology/military.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "cluster-grenade",
    },
    {
     type = "unlock-recipe",
     recipe = "combat-shotgun",
    },
   },
   prerequisites = {
    "military-3",
    "utility-science-pack",
    "explosives",
   },
   unit = {
    count = 150,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
    },
    time = 45,
   },
  },
  ["uranium-ammo"] = {
   type = "technology",
   name = "uranium-ammo",
   icon = "__base__/graphics/technology/uranium-ammo.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "uranium-rounds-magazine",
    },
    {
     type = "unlock-recipe",
     recipe = "uranium-cannon-shell",
    },
    {
     type = "unlock-recipe",
     recipe = "explosive-uranium-cannon-shell",
    },
   },
   prerequisites = {
    "uranium-processing",
    "military-4",
    "tank",
   },
   unit = {
    count = 1000,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
    },
    time = 45,
   },
  },
  ["atomic-bomb"] = {
   type = "technology",
   name = "atomic-bomb",
   icon = "__base__/graphics/technology/atomic-bomb.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "atomic-bomb",
    },
   },
   prerequisites = {
    "military-4",
    "kovarex-enrichment-process",
    "rocketry",
   },
   unit = {
    count = 5000,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
    },
    time = 45,
   },
  },
  ["automation-3"] = {
   type = "technology",
   name = "automation-3",
   icon = "__base__/graphics/technology/automation-3.png",
   icon_size = 256,
   localised_description = {
    "technology-description.automation-3",
   },
   effects = {
    {
     type = "unlock-recipe",
     recipe = "assembling-machine-3",
    },
   },
   prerequisites = {
    "speed-module",
    "production-science-pack",
    "electric-engine",
   },
   unit = {
    count = 500,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "production-science-pack",
      1,
     },
    },
    time = 60,
   },
  },
  explosives = {
   type = "technology",
   name = "explosives",
   icon = "__base__/graphics/technology/explosives.png",
   icon_size = 256,
   prerequisites = {
    "sulfur-processing",
   },
   unit = {
    count = 100,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
    },
    time = 15,
   },
   effects = {
    {
     type = "unlock-recipe",
     recipe = "explosives",
    },
   },
  },
  ["cliff-explosives"] = {
   type = "technology",
   name = "cliff-explosives",
   icon = "__base__/graphics/technology/cliff-explosives.png",
   icon_size = 256,
   prerequisites = {
    "explosives",
    "military-science-pack",
    "metallurgic-science-pack",
   },
   unit = {
    count = 500,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
     {
      "metallurgic-science-pack",
      1,
     },
    },
    time = 30,
   },
   effects = {
    {
     type = "unlock-recipe",
     recipe = "cliff-explosives",
    },
    {
     type = "cliff-deconstruction-enabled",
     modifier = true,
    },
   },
  },
  flammables = {
   type = "technology",
   name = "flammables",
   icon = "__base__/graphics/technology/flammables.png",
   icon_size = 256,
   prerequisites = {
    "oil-processing",
   },
   unit = {
    count = 50,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
    },
    time = 30,
   },
  },
  ["land-mine"] = {
   type = "technology",
   name = "land-mine",
   icon = "__base__/graphics/technology/land-mine.png",
   icon_size = 256,
   localised_description = {
    "technology-description.land-mine",
   },
   effects = {
    {
     type = "unlock-recipe",
     recipe = "land-mine",
    },
   },
   prerequisites = {
    "explosives",
    "military-science-pack",
   },
   unit = {
    count = 100,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
    },
    time = 30,
   },
  },
  flamethrower = {
   type = "technology",
   name = "flamethrower",
   icon = "__base__/graphics/technology/flamethrower.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "flamethrower",
    },
    {
     type = "unlock-recipe",
     recipe = "flamethrower-ammo",
    },
    {
     type = "unlock-recipe",
     recipe = "flamethrower-turret",
    },
   },
   prerequisites = {
    "flammables",
    "military-science-pack",
   },
   unit = {
    count = 50,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
    },
    time = 30,
   },
  },
  ["advanced-circuit"] = {
   type = "technology",
   name = "advanced-circuit",
   icon = "__base__/graphics/technology/advanced-circuit.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "advanced-circuit",
    },
   },
   prerequisites = {
    "plastics",
   },
   unit = {
    count = 200,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
    },
    time = 15,
   },
  },
  ["processing-unit"] = {
   type = "technology",
   name = "processing-unit",
   icon = "__base__/graphics/technology/processing-unit.png",
   icon_size = 256,
   prerequisites = {
    "chemical-science-pack",
   },
   effects = {
    {
     type = "unlock-recipe",
     recipe = "processing-unit",
    },
   },
   unit = {
    count = 300,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
    },
    time = 30,
   },
  },
  ["fluid-wagon"] = {
   type = "technology",
   name = "fluid-wagon",
   icon = "__base__/graphics/technology/fluid-wagon.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "fluid-wagon",
    },
   },
   prerequisites = {
    "railway",
    "fluid-handling",
   },
   unit = {
    count = 200,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
    },
    time = 30,
   },
  },
  ["braking-force-1"] = {
   type = "technology",
   name = "braking-force-1",
   icons = {
    {
     icon = "__base__/graphics/technology/braking-force.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-braking-force.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "train-braking-force-bonus",
     modifier = 0.1,
    },
   },
   prerequisites = {
    "railway",
    "chemical-science-pack",
   },
   unit = {
    count = 100,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
    },
    time = 30,
   },
   upgrade = true,
  },
  ["braking-force-2"] = {
   type = "technology",
   name = "braking-force-2",
   icons = {
    {
     icon = "__base__/graphics/technology/braking-force.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-braking-force.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "train-braking-force-bonus",
     modifier = 0.15,
    },
   },
   prerequisites = {
    "braking-force-1",
   },
   unit = {
    count = 200,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
    },
    time = 30,
   },
   upgrade = true,
  },
  ["braking-force-3"] = {
   type = "technology",
   name = "braking-force-3",
   icons = {
    {
     icon = "__base__/graphics/technology/braking-force.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-braking-force.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "train-braking-force-bonus",
     modifier = 0.15,
    },
   },
   prerequisites = {
    "braking-force-2",
    "production-science-pack",
   },
   unit = {
    count = 250,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "production-science-pack",
      1,
     },
    },
    time = 30,
   },
   upgrade = true,
  },
  ["braking-force-4"] = {
   type = "technology",
   name = "braking-force-4",
   icons = {
    {
     icon = "__base__/graphics/technology/braking-force.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-braking-force.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "train-braking-force-bonus",
     modifier = 0.15,
    },
   },
   prerequisites = {
    "braking-force-3",
   },
   unit = {
    count = 350,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "production-science-pack",
      1,
     },
    },
    time = 30,
   },
   upgrade = true,
  },
  ["braking-force-5"] = {
   type = "technology",
   name = "braking-force-5",
   icons = {
    {
     icon = "__base__/graphics/technology/braking-force.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-braking-force.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "train-braking-force-bonus",
     modifier = 0.15,
    },
   },
   prerequisites = {
    "braking-force-4",
   },
   unit = {
    count = 450,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "production-science-pack",
      1,
     },
    },
    time = 35,
   },
   upgrade = true,
  },
  ["braking-force-6"] = {
   type = "technology",
   name = "braking-force-6",
   icons = {
    {
     icon = "__base__/graphics/technology/braking-force.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-braking-force.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "train-braking-force-bonus",
     modifier = 0.15,
    },
   },
   prerequisites = {
    "braking-force-5",
    "utility-science-pack",
   },
   unit = {
    count = 550,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "production-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
    },
    time = 45,
   },
   upgrade = true,
  },
  ["braking-force-7"] = {
   type = "technology",
   name = "braking-force-7",
   icons = {
    {
     icon = "__base__/graphics/technology/braking-force.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-braking-force.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "train-braking-force-bonus",
     modifier = 0.15,
    },
   },
   prerequisites = {
    "braking-force-6",
   },
   unit = {
    count = 650,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "production-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
    },
    time = 60,
   },
   upgrade = true,
  },
  tank = {
   type = "technology",
   name = "tank",
   icon = "__base__/graphics/technology/tank.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "tank",
    },
    {
     type = "unlock-recipe",
     recipe = "cannon-shell",
    },
    {
     type = "unlock-recipe",
     recipe = "explosive-cannon-shell",
    },
   },
   prerequisites = {
    "automobilism",
    "military-3",
    "explosives",
   },
   unit = {
    count = 250,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
    },
    time = 30,
   },
  },
  ["logistics-3"] = {
   type = "technology",
   name = "logistics-3",
   icon = "__base__/graphics/technology/logistics-3.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "express-transport-belt",
    },
    {
     type = "unlock-recipe",
     recipe = "express-underground-belt",
    },
    {
     type = "unlock-recipe",
     recipe = "express-splitter",
    },
   },
   prerequisites = {
    "production-science-pack",
    "lubricant",
   },
   unit = {
    count = 300,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "production-science-pack",
      1,
     },
    },
    time = 15,
   },
  },
  laser = {
   type = "technology",
   name = "laser",
   icon = "__base__/graphics/technology/laser.png",
   icon_size = 256,
   prerequisites = {
    "battery",
    "chemical-science-pack",
   },
   unit = {
    count = 100,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
    },
    time = 30,
   },
  },
  rocketry = {
   type = "technology",
   name = "rocketry",
   icon = "__base__/graphics/technology/rocketry.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "rocket-launcher",
    },
    {
     type = "unlock-recipe",
     recipe = "rocket",
    },
   },
   prerequisites = {
    "explosives",
    "flammables",
    "military-science-pack",
   },
   unit = {
    count = 120,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
    },
    time = 15,
   },
  },
  ["explosive-rocketry"] = {
   type = "technology",
   name = "explosive-rocketry",
   icon = "__base__/graphics/technology/explosive-rocketry.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "explosive-rocket",
    },
   },
   prerequisites = {
    "rocketry",
    "military-3",
   },
   unit = {
    count = 100,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
    },
    time = 30,
   },
  },
  ["modular-armor"] = {
   type = "technology",
   name = "modular-armor",
   icon = "__base__/graphics/technology/armor-making.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "modular-armor",
    },
   },
   prerequisites = {
    "heavy-armor",
    "advanced-circuit",
   },
   unit = {
    count = 100,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
    },
    time = 30,
   },
  },
  ["power-armor"] = {
   type = "technology",
   name = "power-armor",
   icon = "__base__/graphics/technology/power-armor.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "power-armor",
    },
   },
   prerequisites = {
    "modular-armor",
    "electric-engine",
    "processing-unit",
   },
   unit = {
    count = 200,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
    },
    time = 30,
   },
  },
  ["power-armor-mk2"] = {
   type = "technology",
   name = "power-armor-mk2",
   icon = "__base__/graphics/technology/power-armor-mk2.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "power-armor-mk2",
    },
   },
   prerequisites = {
    "power-armor",
    "military-4",
    "speed-module",
    "efficiency-module",
   },
   unit = {
    count = 400,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
    },
    time = 30,
   },
  },
  ["laser-turret"] = {
   type = "technology",
   name = "laser-turret",
   icon = "__base__/graphics/technology/laser-turret.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "laser-turret",
    },
   },
   prerequisites = {
    "laser",
    "military-science-pack",
   },
   unit = {
    count = 150,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
    },
    time = 30,
   },
  },
  robotics = {
   type = "technology",
   name = "robotics",
   icon = "__base__/graphics/technology/robotics.png",
   icon_size = 256,
   prerequisites = {
    "electric-engine",
    "battery",
   },
   unit = {
    count = 75,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
    },
    time = 30,
   },
   effects = {
    {
     type = "unlock-recipe",
     recipe = "flying-robot-frame",
    },
   },
  },
  ["rocket-fuel"] = {
   type = "technology",
   name = "rocket-fuel",
   icon = "__base__/graphics/technology/rocket-fuel.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "rocket-fuel",
    },
   },
   prerequisites = {
    "flammables",
    "advanced-oil-processing",
   },
   unit = {
    count = 300,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
    },
    time = 45,
   },
  },
  ["low-density-structure"] = {
   type = "technology",
   name = "low-density-structure",
   icon = "__base__/graphics/technology/low-density-structure.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "low-density-structure",
    },
   },
   prerequisites = {
    "advanced-material-processing",
    "chemical-science-pack",
   },
   unit = {
    count = 300,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
    },
    time = 45,
   },
  },
  ["rocket-silo"] = {
   type = "technology",
   name = "rocket-silo",
   icon = "__base__/graphics/technology/rocket-silo.png",
   icon_size = 256,
   essential = true,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "rocket-silo",
    },
    {
     type = "unlock-recipe",
     recipe = "rocket-part",
    },
    {
     type = "unlock-recipe",
     recipe = "cargo-landing-pad",
    },
    {
     type = "unlock-space-platforms",
     modifier = true,
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "space-platform-starter-pack",
    },
    {
     type = "unlock-recipe",
     recipe = "space-platform-foundation",
    },
   },
   prerequisites = {
    "concrete",
    "rocket-fuel",
    "processing-unit",
    "logistic-robotics",
    "low-density-structure",
    "advanced-material-processing-2",
   },
   unit = {
    count = 1000,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
    },
    time = 60,
   },
  },
  ["research-speed-3"] = {
   type = "technology",
   name = "research-speed-3",
   icons = {
    {
     icon = "__base__/graphics/technology/research-speed.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-speed.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "laboratory-speed",
     modifier = 0.4,
    },
   },
   prerequisites = {
    "research-speed-2",
    "chemical-science-pack",
   },
   unit = {
    count = 250,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
    },
    time = 30,
   },
   upgrade = true,
  },
  ["research-speed-4"] = {
   type = "technology",
   name = "research-speed-4",
   icons = {
    {
     icon = "__base__/graphics/technology/research-speed.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-speed.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "laboratory-speed",
     modifier = 0.5,
    },
   },
   prerequisites = {
    "research-speed-3",
   },
   unit = {
    count = 500,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
    },
    time = 30,
   },
   upgrade = true,
  },
  ["research-speed-5"] = {
   type = "technology",
   name = "research-speed-5",
   icons = {
    {
     icon = "__base__/graphics/technology/research-speed.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-speed.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "laboratory-speed",
     modifier = 0.5,
    },
   },
   prerequisites = {
    "research-speed-4",
    "production-science-pack",
   },
   unit = {
    count = 500,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "production-science-pack",
      1,
     },
    },
    time = 30,
   },
   upgrade = true,
  },
  ["research-speed-6"] = {
   type = "technology",
   name = "research-speed-6",
   icons = {
    {
     icon = "__base__/graphics/technology/research-speed.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-speed.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "laboratory-speed",
     modifier = 0.6,
    },
   },
   prerequisites = {
    "research-speed-5",
    "utility-science-pack",
   },
   unit = {
    count = 500,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "production-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
    },
    time = 30,
   },
   upgrade = true,
  },
  ["electric-energy-distribution-2"] = {
   type = "technology",
   name = "electric-energy-distribution-2",
   icon = "__base__/graphics/technology/electric-energy-distribution-2.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "substation",
    },
   },
   prerequisites = {
    "electric-energy-distribution-1",
    "chemical-science-pack",
   },
   unit = {
    count = 100,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
    },
    time = 45,
   },
  },
  ["electric-energy-accumulators"] = {
   type = "technology",
   name = "electric-energy-accumulators",
   icon = "__base__/graphics/technology/electric-energy-acumulators.png",
   icon_size = 256,
   localised_name = {
    "technology-name.electric-energy-accumulators-1",
   },
   effects = {
    {
     type = "unlock-recipe",
     recipe = "accumulator",
    },
   },
   prerequisites = {
    "electric-energy-distribution-1",
    "battery",
   },
   unit = {
    count = 150,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
    },
    time = 30,
   },
  },
  ["advanced-material-processing-2"] = {
   type = "technology",
   name = "advanced-material-processing-2",
   icon = "__base__/graphics/technology/advanced-material-processing-2.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "electric-furnace",
    },
   },
   prerequisites = {
    "advanced-material-processing",
    "chemical-science-pack",
   },
   unit = {
    count = 250,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
    },
    time = 30,
   },
  },
  ["effect-transmission"] = {
   type = "technology",
   name = "effect-transmission",
   icon = "__base__/graphics/technology/effect-transmission.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "beacon",
    },
   },
   prerequisites = {
    "processing-unit",
    "production-science-pack",
   },
   unit = {
    count = 75,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "production-science-pack",
      1,
     },
    },
    time = 30,
   },
  },
  lubricant = {
   type = "technology",
   name = "lubricant",
   icon = "__base__/graphics/technology/lubricant.png",
   icon_size = 256,
   prerequisites = {
    "advanced-oil-processing",
   },
   unit = {
    count = 50,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
    },
    time = 30,
   },
   effects = {
    {
     type = "unlock-recipe",
     recipe = "lubricant",
    },
   },
  },
  ["electric-engine"] = {
   type = "technology",
   name = "electric-engine",
   icon = "__base__/graphics/technology/electric-engine.png",
   icon_size = 256,
   prerequisites = {
    "lubricant",
   },
   unit = {
    count = 50,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
    },
    time = 30,
   },
   effects = {
    {
     type = "unlock-recipe",
     recipe = "electric-engine-unit",
    },
   },
  },
  battery = {
   type = "technology",
   name = "battery",
   icon = "__base__/graphics/technology/battery.png",
   icon_size = 256,
   prerequisites = {
    "sulfur-processing",
   },
   unit = {
    count = 150,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
    },
    time = 30,
   },
   effects = {
    {
     type = "unlock-recipe",
     recipe = "battery",
    },
   },
  },
  ["construction-robotics"] = {
   type = "technology",
   name = "construction-robotics",
   icon = "__base__/graphics/technology/construction-robotics.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "roboport",
    },
    {
     type = "unlock-recipe",
     recipe = "passive-provider-chest",
    },
    {
     type = "unlock-recipe",
     recipe = "storage-chest",
    },
    {
     type = "unlock-recipe",
     recipe = "construction-robot",
    },
    {
     type = "create-ghost-on-entity-death",
     modifier = true,
    },
    {
     type = "unlock-logistic-network",
     modifier = true,
     hidden = true,
    },
   },
   prerequisites = {
    "robotics",
   },
   unit = {
    count = 100,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
    },
    time = 30,
   },
  },
  ["logistic-robotics"] = {
   type = "technology",
   name = "logistic-robotics",
   icon = "__base__/graphics/technology/logistic-robotics.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "roboport",
    },
    {
     type = "unlock-recipe",
     recipe = "passive-provider-chest",
    },
    {
     type = "unlock-recipe",
     recipe = "storage-chest",
    },
    {
     type = "unlock-recipe",
     recipe = "logistic-robot",
    },
    {
     type = "character-logistic-requests",
     modifier = true,
    },
    {
     type = "character-logistic-trash-slots",
     modifier = 30,
    },
    {
     type = "unlock-logistic-network",
     modifier = true,
     hidden = true,
    },
   },
   prerequisites = {
    "robotics",
   },
   unit = {
    count = 250,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
    },
    time = 30,
   },
  },
  ["logistic-system"] = {
   type = "technology",
   name = "logistic-system",
   icon = "__base__/graphics/technology/logistic-system.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "active-provider-chest",
    },
    {
     type = "unlock-recipe",
     recipe = "requester-chest",
    },
    {
     type = "unlock-recipe",
     recipe = "buffer-chest",
    },
    {
     type = "vehicle-logistics",
     modifier = true,
    },
   },
   prerequisites = {
    "space-science-pack",
   },
   unit = {
    count = 500,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
    },
    time = 30,
   },
  },
  ["worker-robots-speed-1"] = {
   type = "technology",
   name = "worker-robots-speed-1",
   icons = {
    {
     icon = "__base__/graphics/technology/worker-robots-speed.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-movement-speed.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "worker-robot-speed",
     modifier = 0.35,
    },
   },
   prerequisites = {
    "robotics",
   },
   unit = {
    count = 50,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
    },
    time = 30,
   },
   upgrade = true,
  },
  ["worker-robots-speed-2"] = {
   type = "technology",
   name = "worker-robots-speed-2",
   icons = {
    {
     icon = "__base__/graphics/technology/worker-robots-speed.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-movement-speed.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "worker-robot-speed",
     modifier = 0.4,
    },
   },
   prerequisites = {
    "worker-robots-speed-1",
   },
   unit = {
    count = 100,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
    },
    time = 30,
   },
   upgrade = true,
  },
  ["worker-robots-speed-3"] = {
   type = "technology",
   name = "worker-robots-speed-3",
   icons = {
    {
     icon = "__base__/graphics/technology/worker-robots-speed.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-movement-speed.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "worker-robot-speed",
     modifier = 0.45,
    },
   },
   prerequisites = {
    "worker-robots-speed-2",
    "utility-science-pack",
   },
   unit = {
    count = 150,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
    },
    time = 60,
   },
   upgrade = true,
  },
  ["worker-robots-speed-4"] = {
   type = "technology",
   name = "worker-robots-speed-4",
   icons = {
    {
     icon = "__base__/graphics/technology/worker-robots-speed.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-movement-speed.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "worker-robot-speed",
     modifier = 0.55,
    },
   },
   prerequisites = {
    "worker-robots-speed-3",
   },
   unit = {
    count = 250,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
    },
    time = 60,
   },
   upgrade = true,
  },
  ["worker-robots-speed-5"] = {
   type = "technology",
   name = "worker-robots-speed-5",
   icons = {
    {
     icon = "__base__/graphics/technology/worker-robots-speed.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-movement-speed.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "worker-robot-speed",
     modifier = 0.65,
    },
   },
   prerequisites = {
    "worker-robots-speed-4",
    "production-science-pack",
   },
   unit = {
    count = 500,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "production-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
    },
    time = 60,
   },
   upgrade = true,
  },
  ["worker-robots-speed-6"] = {
   type = "technology",
   name = "worker-robots-speed-6",
   icons = {
    {
     icon = "__base__/graphics/technology/worker-robots-speed.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-movement-speed.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "worker-robot-speed",
     modifier = 0.65,
    },
   },
   prerequisites = {
    "worker-robots-speed-5",
    "space-science-pack",
   },
   unit = {
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "production-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
    },
    time = 60,
    count = 1000,
   },
   upgrade = true,
   order = "c-k-f-f",
  },
  ["worker-robots-storage-1"] = {
   type = "technology",
   name = "worker-robots-storage-1",
   icons = {
    {
     icon = "__base__/graphics/technology/worker-robots-storage.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-capacity.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "worker-robot-storage",
     modifier = 1,
    },
   },
   prerequisites = {
    "robotics",
   },
   unit = {
    count = 200,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
    },
    time = 30,
   },
   upgrade = true,
  },
  ["worker-robots-storage-2"] = {
   type = "technology",
   name = "worker-robots-storage-2",
   icons = {
    {
     icon = "__base__/graphics/technology/worker-robots-storage.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-capacity.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "worker-robot-storage",
     modifier = 1,
    },
   },
   prerequisites = {
    "worker-robots-storage-1",
    "production-science-pack",
   },
   unit = {
    count = 300,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "production-science-pack",
      1,
     },
    },
    time = 60,
   },
   upgrade = true,
  },
  ["worker-robots-storage-3"] = {
   type = "technology",
   name = "worker-robots-storage-3",
   icons = {
    {
     icon = "__base__/graphics/technology/worker-robots-storage.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-capacity.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "worker-robot-storage",
     modifier = 1,
    },
   },
   prerequisites = {
    "worker-robots-storage-2",
    "utility-science-pack",
   },
   unit = {
    count = 450,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "production-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
    },
    time = 60,
   },
   upgrade = true,
  },
  ["energy-shield-equipment"] = {
   type = "technology",
   name = "energy-shield-equipment",
   icons = {
    {
     icon = "__base__/graphics/technology/energy-shield-equipment.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-equipment.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   prerequisites = {
    "solar-panel-equipment",
    "military-science-pack",
   },
   effects = {
    {
     type = "unlock-recipe",
     recipe = "energy-shield-equipment",
    },
   },
   unit = {
    count = 150,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
    },
    time = 15,
   },
  },
  ["night-vision-equipment"] = {
   type = "technology",
   name = "night-vision-equipment",
   icons = {
    {
     icon = "__base__/graphics/technology/night-vision-equipment.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-equipment.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   prerequisites = {
    "solar-panel-equipment",
   },
   effects = {
    {
     type = "unlock-recipe",
     recipe = "night-vision-equipment",
    },
   },
   unit = {
    count = 50,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
    },
    time = 15,
   },
  },
  ["belt-immunity-equipment"] = {
   type = "technology",
   name = "belt-immunity-equipment",
   icons = {
    {
     icon = "__base__/graphics/technology/belt-immunity-equipment.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-equipment.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   prerequisites = {
    "solar-panel-equipment",
   },
   effects = {
    {
     type = "unlock-recipe",
     recipe = "belt-immunity-equipment",
    },
   },
   unit = {
    count = 50,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
    },
    time = 15,
   },
  },
  ["energy-shield-mk2-equipment"] = {
   type = "technology",
   name = "energy-shield-mk2-equipment",
   icons = {
    {
     icon = "__base__/graphics/technology/energy-shield-mk2-equipment.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-equipment.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   prerequisites = {
    "energy-shield-equipment",
    "military-4",
    "electromagnetic-science-pack",
    "power-armor",
   },
   effects = {
    {
     type = "unlock-recipe",
     recipe = "energy-shield-mk2-equipment",
    },
   },
   unit = {
    count = 750,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
     {
      "electromagnetic-science-pack",
      1,
     },
    },
    time = 30,
   },
  },
  ["battery-equipment"] = {
   type = "technology",
   name = "battery-equipment",
   icons = {
    {
     icon = "__base__/graphics/technology/battery-equipment.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-equipment.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   prerequisites = {
    "battery",
    "solar-panel-equipment",
   },
   effects = {
    {
     type = "unlock-recipe",
     recipe = "battery-equipment",
    },
   },
   unit = {
    count = 50,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
    },
    time = 15,
   },
  },
  ["battery-mk2-equipment"] = {
   type = "technology",
   name = "battery-mk2-equipment",
   icons = {
    {
     icon = "__base__/graphics/technology/battery-mk2-equipment.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-equipment.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   prerequisites = {
    "battery-equipment",
    "power-armor",
    "utility-science-pack",
   },
   effects = {
    {
     type = "unlock-recipe",
     recipe = "battery-mk2-equipment",
    },
   },
   unit = {
    count = 100,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
    },
    time = 30,
   },
  },
  ["solar-panel-equipment"] = {
   type = "technology",
   name = "solar-panel-equipment",
   icons = {
    {
     icon = "__base__/graphics/technology/solar-panel-equipment.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-equipment.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   prerequisites = {
    "modular-armor",
    "solar-energy",
   },
   effects = {
    {
     type = "unlock-recipe",
     recipe = "solar-panel-equipment",
    },
   },
   unit = {
    count = 100,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
    },
    time = 15,
   },
  },
  ["personal-laser-defense-equipment"] = {
   type = "technology",
   name = "personal-laser-defense-equipment",
   icons = {
    {
     icon = "__base__/graphics/technology/personal-laser-defense-equipment.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-equipment.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   prerequisites = {
    "laser-turret",
    "military-3",
    "low-density-structure",
    "power-armor",
    "solar-panel-equipment",
   },
   effects = {
    {
     type = "unlock-recipe",
     recipe = "personal-laser-defense-equipment",
    },
   },
   unit = {
    count = 100,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
    },
    time = 30,
   },
  },
  ["discharge-defense-equipment"] = {
   type = "technology",
   name = "discharge-defense-equipment",
   icons = {
    {
     icon = "__base__/graphics/technology/discharge-defense-equipment.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-equipment.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   prerequisites = {
    "laser-turret",
    "military-3",
    "power-armor",
    "solar-panel-equipment",
   },
   effects = {
    {
     type = "unlock-recipe",
     recipe = "discharge-defense-equipment",
    },
   },
   unit = {
    count = 100,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
    },
    time = 30,
   },
  },
  ["fission-reactor-equipment"] = {
   type = "technology",
   name = "fission-reactor-equipment",
   icons = {
    {
     icon = "__base__/graphics/technology/fission-reactor-equipment.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-equipment.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   prerequisites = {
    "utility-science-pack",
    "power-armor",
    "military-science-pack",
    "nuclear-power",
   },
   effects = {
    {
     type = "unlock-recipe",
     recipe = "fission-reactor-equipment",
    },
   },
   unit = {
    count = 200,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
    },
    time = 30,
   },
  },
  ["exoskeleton-equipment"] = {
   type = "technology",
   name = "exoskeleton-equipment",
   icons = {
    {
     icon = "__base__/graphics/technology/exoskeleton-equipment.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-equipment.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   prerequisites = {
    "processing-unit",
    "electric-engine",
    "solar-panel-equipment",
   },
   effects = {
    {
     type = "unlock-recipe",
     recipe = "exoskeleton-equipment",
    },
   },
   unit = {
    count = 50,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
    },
    time = 30,
   },
  },
  ["personal-roboport-equipment"] = {
   type = "technology",
   name = "personal-roboport-equipment",
   icons = {
    {
     icon = "__base__/graphics/technology/personal-roboport-equipment.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-equipment.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "unlock-recipe",
     recipe = "personal-roboport-equipment",
    },
   },
   prerequisites = {
    "construction-robotics",
    "solar-panel-equipment",
   },
   unit = {
    count = 50,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
    },
    time = 30,
   },
  },
  ["personal-roboport-mk2-equipment"] = {
   type = "technology",
   name = "personal-roboport-mk2-equipment",
   icons = {
    {
     icon = "__base__/graphics/technology/personal-roboport-mk2-equipment.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-equipment.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "unlock-recipe",
     recipe = "personal-roboport-mk2-equipment",
    },
   },
   prerequisites = {
    "personal-roboport-equipment",
    "electromagnetic-science-pack",
    "utility-science-pack",
   },
   unit = {
    count = 750,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
     {
      "electromagnetic-science-pack",
      1,
     },
    },
    time = 30,
   },
  },
  ["fluid-handling"] = {
   type = "technology",
   name = "fluid-handling",
   icon = "__base__/graphics/technology/fluid-handling.png",
   icon_size = 256,
   prerequisites = {
    "automation-2",
    "engine",
   },
   effects = {
    {
     type = "unlock-recipe",
     recipe = "storage-tank",
    },
    {
     type = "unlock-recipe",
     recipe = "pump",
    },
    {
     type = "unlock-recipe",
     recipe = "barrel",
    },
    {
     type = "unlock-recipe",
     recipe = "water-barrel",
    },
    {
     type = "unlock-recipe",
     recipe = "empty-water-barrel",
    },
    {
     type = "unlock-recipe",
     recipe = "sulfuric-acid-barrel",
    },
    {
     type = "unlock-recipe",
     recipe = "empty-sulfuric-acid-barrel",
    },
    {
     type = "unlock-recipe",
     recipe = "crude-oil-barrel",
    },
    {
     type = "unlock-recipe",
     recipe = "empty-crude-oil-barrel",
    },
    {
     type = "unlock-recipe",
     recipe = "heavy-oil-barrel",
    },
    {
     type = "unlock-recipe",
     recipe = "empty-heavy-oil-barrel",
    },
    {
     type = "unlock-recipe",
     recipe = "light-oil-barrel",
    },
    {
     type = "unlock-recipe",
     recipe = "empty-light-oil-barrel",
    },
    {
     type = "unlock-recipe",
     recipe = "petroleum-gas-barrel",
    },
    {
     type = "unlock-recipe",
     recipe = "empty-petroleum-gas-barrel",
    },
    {
     type = "unlock-recipe",
     recipe = "lubricant-barrel",
    },
    {
     type = "unlock-recipe",
     recipe = "empty-lubricant-barrel",
    },
    {
     type = "unlock-recipe",
     recipe = "fluoroketone-cold-barrel",
    },
    {
     type = "unlock-recipe",
     recipe = "empty-fluoroketone-cold-barrel",
    },
    {
     type = "unlock-recipe",
     recipe = "fluoroketone-hot-barrel",
    },
    {
     type = "unlock-recipe",
     recipe = "empty-fluoroketone-hot-barrel",
    },
   },
   unit = {
    count = 50,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
    },
    time = 15,
   },
  },
  ["oil-gathering"] = {
   type = "technology",
   name = "oil-gathering",
   icon = "__base__/graphics/technology/oil-gathering.png",
   icon_size = 256,
   prerequisites = {
    "fluid-handling",
   },
   effects = {
    {
     type = "unlock-recipe",
     recipe = "pumpjack",
    },
   },
   unit = {
    count = 100,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
    },
    time = 30,
   },
  },
  ["oil-processing"] = {
   type = "technology",
   name = "oil-processing",
   icon = "__base__/graphics/technology/oil-processing.png",
   icon_size = 256,
   prerequisites = {
    "oil-gathering",
   },
   effects = {
    {
     type = "unlock-recipe",
     recipe = "oil-refinery",
    },
    {
     type = "unlock-recipe",
     recipe = "chemical-plant",
    },
    {
     type = "unlock-recipe",
     recipe = "basic-oil-processing",
    },
    {
     type = "unlock-recipe",
     recipe = "solid-fuel-from-petroleum-gas",
    },
   },
   research_trigger = {
    type = "mine-entity",
    entities = {
     "crude-oil",
    },
   },
  },
  ["advanced-oil-processing"] = {
   type = "technology",
   name = "advanced-oil-processing",
   icon = "__base__/graphics/technology/advanced-oil-processing.png",
   icon_size = 256,
   prerequisites = {
    "chemical-science-pack",
   },
   effects = {
    {
     type = "unlock-recipe",
     recipe = "advanced-oil-processing",
    },
    {
     type = "unlock-recipe",
     recipe = "heavy-oil-cracking",
    },
    {
     type = "unlock-recipe",
     recipe = "light-oil-cracking",
    },
    {
     type = "unlock-recipe",
     recipe = "solid-fuel-from-heavy-oil",
    },
    {
     type = "unlock-recipe",
     recipe = "solid-fuel-from-light-oil",
    },
   },
   unit = {
    count = 75,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
    },
    time = 30,
   },
  },
  ["coal-liquefaction"] = {
   type = "technology",
   name = "coal-liquefaction",
   icon = "__base__/graphics/technology/coal-liquefaction.png",
   icon_size = 256,
   prerequisites = {
    "metallurgic-science-pack",
   },
   effects = {
    {
     type = "unlock-recipe",
     recipe = "coal-liquefaction",
    },
   },
   unit = {
    count = 500,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
     {
      "metallurgic-science-pack",
      1,
     },
    },
    time = 30,
   },
  },
  ["sulfur-processing"] = {
   type = "technology",
   name = "sulfur-processing",
   icon = "__base__/graphics/technology/sulfur-processing.png",
   icon_size = 256,
   prerequisites = {
    "oil-processing",
   },
   effects = {
    {
     type = "unlock-recipe",
     recipe = "sulfuric-acid",
    },
    {
     type = "unlock-recipe",
     recipe = "sulfur",
    },
   },
   unit = {
    count = 150,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
    },
    time = 30,
   },
  },
  plastics = {
   type = "technology",
   name = "plastics",
   icon = "__base__/graphics/technology/plastics.png",
   icon_size = 256,
   prerequisites = {
    "oil-processing",
   },
   effects = {
    {
     type = "unlock-recipe",
     recipe = "plastic-bar",
    },
   },
   unit = {
    count = 200,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
    },
    time = 30,
   },
  },
  modules = {
   type = "technology",
   name = "modules",
   icon = "__base__/graphics/technology/module.png",
   icon_size = 256,
   prerequisites = {
    "advanced-circuit",
   },
   unit = {
    count = 100,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
    },
    time = 30,
   },
  },
  ["speed-module"] = {
   type = "technology",
   name = "speed-module",
   icon = "__base__/graphics/technology/speed-module-1.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "speed-module",
    },
   },
   prerequisites = {
    "modules",
   },
   unit = {
    count = 50,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
    },
    time = 30,
   },
   upgrade = true,
  },
  ["speed-module-2"] = {
   type = "technology",
   name = "speed-module-2",
   icon = "__base__/graphics/technology/speed-module-2.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "speed-module-2",
    },
   },
   prerequisites = {
    "speed-module",
    "space-science-pack",
   },
   unit = {
    count = 200,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
    },
    time = 30,
   },
   upgrade = true,
  },
  ["speed-module-3"] = {
   type = "technology",
   name = "speed-module-3",
   icon = "__base__/graphics/technology/speed-module-3.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "speed-module-3",
    },
   },
   prerequisites = {
    "speed-module-2",
    "metallurgic-science-pack",
   },
   unit = {
    count = 2000,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
     {
      "metallurgic-science-pack",
      1,
     },
    },
    time = 60,
   },
   upgrade = true,
  },
  ["productivity-module"] = {
   type = "technology",
   name = "productivity-module",
   icon = "__base__/graphics/technology/productivity-module-1.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "productivity-module",
    },
   },
   prerequisites = {
    "modules",
   },
   unit = {
    count = 50,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
    },
    time = 30,
   },
   upgrade = true,
  },
  ["productivity-module-2"] = {
   type = "technology",
   name = "productivity-module-2",
   icon = "__base__/graphics/technology/productivity-module-2.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "productivity-module-2",
    },
   },
   prerequisites = {
    "productivity-module",
    "space-science-pack",
   },
   unit = {
    count = 200,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
    },
    time = 30,
   },
   upgrade = true,
  },
  ["productivity-module-3"] = {
   type = "technology",
   name = "productivity-module-3",
   icon = "__base__/graphics/technology/productivity-module-3.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "productivity-module-3",
    },
   },
   prerequisites = {
    "productivity-module-2",
    "biter-egg-handling",
   },
   unit = {
    count = 300,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
     {
      "agricultural-science-pack",
      1,
     },
    },
    time = 60,
   },
   upgrade = true,
  },
  ["efficiency-module"] = {
   type = "technology",
   name = "efficiency-module",
   icon = "__base__/graphics/technology/efficiency-module-1.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "efficiency-module",
    },
   },
   prerequisites = {
    "modules",
   },
   unit = {
    count = 50,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
    },
    time = 30,
   },
   upgrade = true,
  },
  ["efficiency-module-2"] = {
   type = "technology",
   name = "efficiency-module-2",
   icon = "__base__/graphics/technology/efficiency-module-2.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "efficiency-module-2",
    },
   },
   prerequisites = {
    "efficiency-module",
    "space-science-pack",
   },
   unit = {
    count = 200,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
    },
    time = 30,
   },
   upgrade = true,
  },
  ["efficiency-module-3"] = {
   type = "technology",
   name = "efficiency-module-3",
   icon = "__base__/graphics/technology/efficiency-module-3.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "efficiency-module-3",
    },
   },
   prerequisites = {
    "efficiency-module-2",
    "agricultural-science-pack",
   },
   unit = {
    count = 300,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
     {
      "agricultural-science-pack",
      1,
     },
    },
    time = 60,
   },
   upgrade = true,
  },
  defender = {
   type = "technology",
   name = "defender",
   icon = "__base__/graphics/technology/defender.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "defender-capsule",
    },
    {
     type = "maximum-following-robots-count",
     modifier = 4,
    },
   },
   prerequisites = {
    "military-science-pack",
   },
   unit = {
    count = 100,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
    },
    time = 30,
   },
  },
  distractor = {
   type = "technology",
   name = "distractor",
   icon = "__base__/graphics/technology/distractor.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "distractor-capsule",
    },
   },
   prerequisites = {
    "defender",
    "military-3",
    "laser",
   },
   unit = {
    count = 200,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
    },
    time = 30,
   },
  },
  destroyer = {
   type = "technology",
   name = "destroyer",
   icon = "__base__/graphics/technology/destroyer.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "destroyer-capsule",
    },
   },
   prerequisites = {
    "military-4",
    "distractor",
    "speed-module",
   },
   unit = {
    count = 300,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
    },
    time = 30,
   },
  },
  ["uranium-mining"] = {
   type = "technology",
   name = "uranium-mining",
   icon = "__base__/graphics/technology/uranium-mining.png",
   icon_size = 256,
   effects = {
    {
     type = "mining-with-fluid",
     modifier = true,
    },
   },
   prerequisites = {
    "chemical-science-pack",
    "concrete",
   },
   unit = {
    count = 100,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
    },
    time = 30,
   },
  },
  ["uranium-processing"] = {
   type = "technology",
   name = "uranium-processing",
   icon = "__base__/graphics/technology/uranium-processing.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "centrifuge",
    },
    {
     type = "unlock-recipe",
     recipe = "uranium-processing",
    },
   },
   prerequisites = {
    "uranium-mining",
   },
   research_trigger = {
    type = "mine-entity",
    entities = {
     "uranium-ore",
    },
   },
  },
  ["nuclear-power"] = {
   type = "technology",
   name = "nuclear-power",
   icon = "__base__/graphics/technology/nuclear-power.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "nuclear-reactor",
    },
    {
     type = "unlock-recipe",
     recipe = "heat-exchanger",
    },
    {
     type = "unlock-recipe",
     recipe = "heat-pipe",
    },
    {
     type = "unlock-recipe",
     recipe = "steam-turbine",
    },
    {
     type = "unlock-recipe",
     recipe = "uranium-fuel-cell",
    },
   },
   prerequisites = {
    "uranium-processing",
   },
   unit = {
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
    },
    time = 30,
    count = 800,
   },
  },
  ["kovarex-enrichment-process"] = {
   type = "technology",
   name = "kovarex-enrichment-process",
   icon = "__base__/graphics/technology/kovarex-enrichment-process.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "kovarex-enrichment-process",
    },
    {
     type = "unlock-recipe",
     recipe = "nuclear-fuel",
    },
   },
   prerequisites = {
    "uranium-processing",
    "space-science-pack",
   },
   unit = {
    count = 1000,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
    },
    time = 30,
   },
  },
  ["nuclear-fuel-reprocessing"] = {
   type = "technology",
   name = "nuclear-fuel-reprocessing",
   icon = "__base__/graphics/technology/nuclear-fuel-reprocessing.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "nuclear-fuel-reprocessing",
    },
   },
   prerequisites = {
    "nuclear-power",
    "production-science-pack",
   },
   unit = {
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "production-science-pack",
      1,
     },
    },
    time = 30,
    count = 50,
   },
  },
  ["mining-productivity-1"] = {
   type = "technology",
   name = "mining-productivity-1",
   icons = {
    {
     icon = "__base__/graphics/technology/mining-productivity.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-mining-productivity.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "mining-drill-productivity-bonus",
     modifier = 0.1,
    },
   },
   prerequisites = {
    "advanced-circuit",
   },
   unit = {
    count = 250,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
    },
    time = 60,
   },
   upgrade = true,
  },
  ["mining-productivity-2"] = {
   type = "technology",
   name = "mining-productivity-2",
   icons = {
    {
     icon = "__base__/graphics/technology/mining-productivity.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-mining-productivity.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "mining-drill-productivity-bonus",
     modifier = 0.1,
    },
   },
   prerequisites = {
    "mining-productivity-1",
    "chemical-science-pack",
   },
   unit = {
    count = 500,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
    },
    time = 60,
   },
   upgrade = true,
  },
  ["mining-productivity-3"] = {
   type = "technology",
   name = "mining-productivity-3",
   icons = {
    {
     icon = "__base__/graphics/technology/mining-productivity.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-mining-productivity.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "mining-drill-productivity-bonus",
     modifier = 0.1,
    },
   },
   prerequisites = {
    "mining-productivity-2",
    "production-science-pack",
   },
   unit = {
    count_formula = "1000*(L - 2)",
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "production-science-pack",
      1,
     },
    },
    time = 60,
   },
   upgrade = true,
   max_level = "infinite",
  },
  artillery = {
   type = "technology",
   name = "artillery",
   icon = "__base__/graphics/technology/artillery.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "artillery-wagon",
    },
    {
     type = "unlock-recipe",
     recipe = "artillery-turret",
    },
    {
     type = "unlock-recipe",
     recipe = "artillery-shell",
    },
   },
   prerequisites = {
    "military-4",
    "metallurgic-science-pack",
    "radar",
   },
   unit = {
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
     {
      "metallurgic-science-pack",
      1,
     },
    },
    time = 30,
    count = 1500,
   },
  },
  spidertron = {
   type = "technology",
   name = "spidertron",
   icon = "__base__/graphics/technology/spidertron.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "spidertron",
    },
   },
   prerequisites = {
    "rocket-turret",
    "exoskeleton-equipment",
    "fission-reactor-equipment",
    "military-4",
    "production-science-pack",
    "radar",
   },
   unit = {
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "production-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
     {
      "agricultural-science-pack",
      1,
     },
    },
    time = 30,
    count = 2500,
   },
   order = "d-e-h",
  },
  ["circuit-network"] = {
   type = "technology",
   name = "circuit-network",
   icon = "__base__/graphics/technology/circuit-network.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-circuit-network",
     modifier = true,
    },
    {
     type = "unlock-recipe",
     recipe = "arithmetic-combinator",
    },
    {
     type = "unlock-recipe",
     recipe = "decider-combinator",
    },
    {
     type = "unlock-recipe",
     recipe = "constant-combinator",
    },
    {
     type = "unlock-recipe",
     recipe = "power-switch",
    },
    {
     type = "unlock-recipe",
     recipe = "programmable-speaker",
    },
    {
     type = "unlock-recipe",
     recipe = "display-panel",
    },
    {
     type = "unlock-recipe",
     recipe = "iron-stick",
    },
   },
   prerequisites = {
    "logistic-science-pack",
   },
   unit = {
    count = 100,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
    },
    time = 15,
   },
  },
  ["advanced-combinators"] = {
   type = "technology",
   name = "advanced-combinators",
   icon = "__base__/graphics/technology/advanced-combinators.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "selector-combinator",
    },
   },
   prerequisites = {
    "circuit-network",
    "chemical-science-pack",
   },
   unit = {
    count = 50,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
    },
    time = 30,
   },
  },
  ["elevated-rail"] = {
   type = "technology",
   name = "elevated-rail",
   icon = "__elevated-rails__/graphics/technology/elevated-rail.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "rail-support",
    },
    {
     type = "unlock-recipe",
     recipe = "rail-ramp",
    },
    {
     type = "rail-planner-allow-elevated-rails",
     modifier = true,
    },
   },
   prerequisites = {
    "concrete",
    "production-science-pack",
   },
   unit = {
    count = 100,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "production-science-pack",
      1,
     },
    },
    time = 30,
   },
  },
  recycling = {
   type = "technology",
   name = "recycling",
   icon = "__recycler__/graphics/technology/recycling.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "recycler",
    },
    {
     type = "unlock-recipe",
     recipe = "scrap-recycling",
    },
    {
     type = "unlock-recipe",
     recipe = "speed-module-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "speed-module-2-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "speed-module-3-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "productivity-module-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "productivity-module-2-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "productivity-module-3-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "efficiency-module-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "efficiency-module-2-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "efficiency-module-3-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "bulk-inserter-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "barrel-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "night-vision-equipment-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "belt-immunity-equipment-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "energy-shield-equipment-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "energy-shield-mk2-equipment-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "battery-equipment-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "battery-mk2-equipment-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "solar-panel-equipment-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "fission-reactor-equipment-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "personal-laser-defense-equipment-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "discharge-defense-equipment-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "exoskeleton-equipment-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "personal-roboport-equipment-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "personal-roboport-mk2-equipment-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "laser-turret-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "flamethrower-turret-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "artillery-turret-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "gun-turret-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "wooden-chest-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "display-panel-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "iron-stick-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "stone-furnace-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "boiler-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "steam-engine-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "iron-gear-wheel-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "electronic-circuit-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "transport-belt-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "electric-mining-drill-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "burner-mining-drill-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "inserter-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "fast-inserter-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "long-handed-inserter-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "burner-inserter-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "pipe-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "offshore-pump-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "copper-cable-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "small-electric-pole-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "submachine-gun-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "firearm-magazine-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "light-armor-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "radar-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "small-lamp-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "pipe-to-ground-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "assembling-machine-1-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "repair-pack-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "lab-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "stone-wall-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "assembling-machine-2-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "splitter-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "underground-belt-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "loader-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "car-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "engine-unit-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "iron-chest-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "big-electric-pole-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "medium-electric-pole-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "shotgun-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "shotgun-shell-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "piercing-rounds-magazine-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "grenade-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "steel-furnace-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "gate-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "heavy-armor-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "steel-chest-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "fast-underground-belt-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "fast-splitter-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "concrete-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "hazard-concrete-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "refined-concrete-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "refined-hazard-concrete-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "fast-transport-belt-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "solar-panel-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "rail-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "locomotive-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "cargo-wagon-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "rail-signal-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "rail-chain-signal-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "train-stop-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "arithmetic-combinator-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "decider-combinator-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "constant-combinator-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "selector-combinator-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "power-switch-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "programmable-speaker-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "poison-capsule-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "slowdown-capsule-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "cluster-grenade-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "defender-capsule-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "distractor-capsule-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "destroyer-capsule-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "cliff-explosives-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "uranium-rounds-magazine-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "rocket-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "explosive-rocket-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "atomic-bomb-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "piercing-shotgun-shell-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "cannon-shell-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "explosive-cannon-shell-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "uranium-cannon-shell-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "explosive-uranium-cannon-shell-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "artillery-shell-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "express-transport-belt-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "assembling-machine-3-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "tank-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "spidertron-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "fluid-wagon-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "artillery-wagon-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "modular-armor-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "power-armor-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "power-armor-mk2-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "flamethrower-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "land-mine-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "rocket-launcher-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "combat-shotgun-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "express-underground-belt-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "fast-loader-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "express-loader-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "express-splitter-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "advanced-circuit-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "processing-unit-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "logistic-robot-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "construction-robot-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "passive-provider-chest-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "active-provider-chest-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "storage-chest-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "buffer-chest-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "requester-chest-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "rocket-silo-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "cargo-landing-pad-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "roboport-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "substation-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "accumulator-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "electric-furnace-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "beacon-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "pumpjack-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "oil-refinery-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "electric-engine-unit-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "flying-robot-frame-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "battery-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "storage-tank-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "pump-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "chemical-plant-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "low-density-structure-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "rocket-fuel-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "nuclear-reactor-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "centrifuge-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "nuclear-fuel-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "heat-exchanger-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "heat-pipe-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "steam-turbine-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "rail-support-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "rail-ramp-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "recycler-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "artificial-yumako-soil-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "overgrowth-yumako-soil-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "artificial-jellynut-soil-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "overgrowth-jellynut-soil-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "nutrients-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "toolbelt-equipment-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "battery-mk3-equipment-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "space-platform-foundation-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "stack-inserter-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "rocket-turret-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "infinity-chest-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "infinity-pipe-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "heat-interface-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "space-platform-starter-pack-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "cargo-bay-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "landing-pad-unloading-bay-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "asteroid-collector-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "crusher-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "thruster-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "foundry-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "turbo-transport-belt-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "turbo-underground-belt-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "turbo-splitter-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "turbo-loader-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "big-mining-drill-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "mech-armor-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "railgun-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "railgun-turret-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "railgun-ammo-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "agricultural-tower-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "biochamber-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "capture-robot-rocket-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "lightning-rod-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "electromagnetic-plant-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "supercapacitor-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "lightning-collector-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "teslagun-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "tesla-turret-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "tesla-ammo-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "heating-tower-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "cryogenic-plant-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "quantum-processor-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "fusion-reactor-equipment-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "fusion-reactor-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "fusion-generator-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "ice-platform-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "foundation-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "water-barrel-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "sulfuric-acid-barrel-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "crude-oil-barrel-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "heavy-oil-barrel-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "light-oil-barrel-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "petroleum-gas-barrel-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "lubricant-barrel-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "fluoroketone-cold-barrel-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "fluoroketone-hot-barrel-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "flamethrower-ammo-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "blueprint-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "blueprint-book-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "raw-fish-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "yumako-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "jellynut-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "yumako-mash-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "jelly-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "bioflux-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "deconstruction-planner-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "pistol-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "item-unknown-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "stone-brick-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "wood-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "coal-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "stone-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "iron-ore-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "copper-ore-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "iron-plate-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "copper-plate-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "automation-science-pack-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "logistic-science-pack-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "steel-plate-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "solid-fuel-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "landfill-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "uranium-ore-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "chemical-science-pack-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "military-science-pack-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "production-science-pack-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "utility-science-pack-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "space-science-pack-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "lane-splitter-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "coin-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "sulfur-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "plastic-bar-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "explosives-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "electric-energy-interface-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "uranium-235-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "uranium-238-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "uranium-fuel-cell-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "depleted-uranium-fuel-cell-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "simple-entity-with-force-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "simple-entity-with-owner-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "infinity-cargo-wagon-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "burner-generator-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "linked-chest-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "proxy-container-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "bottomless-chest-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "linked-belt-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "one-way-valve-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "overflow-valve-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "top-up-valve-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "empty-module-slot-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "electric-energy-interface-equipment-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "science-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "metallurgic-science-pack-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "agricultural-science-pack-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "electromagnetic-science-pack-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "cryogenic-science-pack-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "promethium-science-pack-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "metallic-asteroid-chunk-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "carbonic-asteroid-chunk-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "oxide-asteroid-chunk-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "promethium-asteroid-chunk-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "ice-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "carbon-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "calcite-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "tungsten-ore-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "tungsten-plate-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "tungsten-carbide-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "copper-bacteria-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "iron-bacteria-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "yumako-seed-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "jellynut-seed-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "biolab-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "captive-biter-spawner-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "biter-egg-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "pentapod-egg-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "carbon-fiber-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "holmium-ore-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "holmium-plate-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "lithium-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "lithium-plate-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "superconductor-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "fusion-power-cell-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "spoilage-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "space-platform-hub-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "tree-seed-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "selection-tool-recycling",
     hidden = true,
    },
    {
     type = "unlock-recipe",
     recipe = "upgrade-planner-recycling",
     hidden = true,
    },
   },
   prerequisites = {
    "planet-discovery-fulgora",
   },
   research_trigger = {
    type = "mine-entity",
    entities = {
     "fulgoran-ruin-vault",
    },
   },
  },
  ["space-platform"] = {
   type = "technology",
   name = "space-platform",
   icon = "__space-age__/graphics/technology/space-platform.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "asteroid-collector",
    },
    {
     type = "unlock-recipe",
     recipe = "crusher",
    },
    {
     type = "unlock-recipe",
     recipe = "metallic-asteroid-crushing",
    },
    {
     type = "unlock-recipe",
     recipe = "carbonic-asteroid-crushing",
    },
    {
     type = "unlock-recipe",
     recipe = "oxide-asteroid-crushing",
    },
    {
     type = "unlock-recipe",
     recipe = "cargo-bay",
    },
   },
   prerequisites = {
    "rocket-silo",
   },
   research_trigger = {
    type = "create-space-platform",
   },
  },
  ["landing-pad-unloading-bay"] = {
   type = "technology",
   name = "landing-pad-unloading-bay",
   icon = "__space-age__/graphics/technology/cargo-unloading-bay.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "landing-pad-unloading-bay",
    },
    {
     type = "max-cargo-bay-unloading-distance",
     modifier = 59,
    },
   },
   prerequisites = {
    "space-science-pack",
   },
   unit = {
    count = 750,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
    },
    time = 60,
   },
  },
  ["electric-weapons-damage-1"] = {
   type = "technology",
   name = "electric-weapons-damage-1",
   icons = {
    {
     icon = "__space-age__/graphics/technology/electric-weapons-damage.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-damage.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "ammo-damage",
     ammo_category = "beam",
     modifier = 0.3,
    },
   },
   prerequisites = {
    "destroyer",
   },
   unit = {
    count = 250,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
    },
    time = 30,
   },
   upgrade = true,
  },
  ["electric-weapons-damage-2"] = {
   type = "technology",
   name = "electric-weapons-damage-2",
   icons = {
    {
     icon = "__space-age__/graphics/technology/electric-weapons-damage.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-damage.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "ammo-damage",
     ammo_category = "beam",
     modifier = 0.4,
    },
   },
   prerequisites = {
    "electric-weapons-damage-1",
    "space-science-pack",
   },
   unit = {
    count = 500,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
    },
    time = 60,
   },
   upgrade = true,
  },
  ["electric-weapons-damage-3"] = {
   type = "technology",
   name = "electric-weapons-damage-3",
   icons = {
    {
     icon = "__space-age__/graphics/technology/electric-weapons-damage.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-damage.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "ammo-damage",
     ammo_category = "tesla",
     modifier = 0.7,
    },
    {
     type = "ammo-damage",
     ammo_category = "electric",
     modifier = 0.7,
    },
    {
     type = "ammo-damage",
     ammo_category = "beam",
     modifier = 0.6,
    },
   },
   prerequisites = {
    "electric-weapons-damage-2",
    "tesla-weapons",
   },
   unit = {
    count = 1000,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
     {
      "electromagnetic-science-pack",
      1,
     },
    },
    time = 60,
   },
   upgrade = true,
  },
  ["electric-weapons-damage-4"] = {
   type = "technology",
   name = "electric-weapons-damage-4",
   icons = {
    {
     icon = "__space-age__/graphics/technology/electric-weapons-damage.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-damage.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "ammo-damage",
     ammo_category = "tesla",
     modifier = 0.7,
    },
    {
     type = "ammo-damage",
     ammo_category = "electric",
     modifier = 0.7,
    },
    {
     type = "ammo-damage",
     ammo_category = "beam",
     modifier = 0.3,
    },
   },
   prerequisites = {
    "electric-weapons-damage-3",
   },
   unit = {
    count_formula = "2^(L-3)*1000",
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
     {
      "electromagnetic-science-pack",
      1,
     },
    },
    time = 60,
   },
   max_level = "infinite",
   upgrade = true,
  },
  ["artillery-shell-damage-1"] = {
   type = "technology",
   name = "artillery-shell-damage-1",
   icons = {
    {
     icon = "__space-age__/graphics/technology/artillery-damage.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-damage.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "ammo-damage",
     ammo_category = "artillery-shell",
     modifier = 0.1,
    },
   },
   prerequisites = {
    "artillery",
   },
   unit = {
    count_formula = "2^(L-1)*1000",
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
     {
      "metallurgic-science-pack",
      1,
     },
    },
    time = 60,
   },
   max_level = "infinite",
  },
  ["railgun-shooting-speed-1"] = {
   type = "technology",
   name = "railgun-shooting-speed-1",
   icons = {
    {
     icon = "__space-age__/graphics/technology/railgun-shooting-speed.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-speed.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "gun-speed",
     ammo_category = "railgun",
     icon = "__space-age__/graphics/icons/railgun-ammo.png",
     icon_size = 64,
     modifier = 0.15,
    },
   },
   prerequisites = {
    "railgun",
   },
   unit = {
    count_formula = "2^(L-1)*1000",
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
     {
      "electromagnetic-science-pack",
      1,
     },
     {
      "cryogenic-science-pack",
      1,
     },
    },
    time = 60,
   },
   max_level = "infinite",
  },
  ["railgun-damage-1"] = {
   type = "technology",
   name = "railgun-damage-1",
   icons = {
    {
     icon = "__space-age__/graphics/technology/railgun-damage.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-damage.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "ammo-damage",
     ammo_category = "railgun",
     modifier = 0.4,
    },
   },
   prerequisites = {
    "railgun",
   },
   unit = {
    count_formula = "2^(L-1)*1000",
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
     {
      "metallurgic-science-pack",
      1,
     },
     {
      "agricultural-science-pack",
      1,
     },
    },
    time = 60,
   },
   max_level = "infinite",
  },
  ["space-platform-thruster"] = {
   type = "technology",
   name = "space-platform-thruster",
   icon = "__space-age__/graphics/technology/space-platform-thruster.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "thruster",
    },
    {
     type = "unlock-recipe",
     recipe = "ice-melting",
    },
    {
     type = "unlock-recipe",
     recipe = "thruster-fuel",
    },
    {
     type = "unlock-recipe",
     recipe = "thruster-oxidizer",
    },
   },
   prerequisites = {
    "space-science-pack",
   },
   unit = {
    count = 500,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
    },
    time = 60,
   },
  },
  ["planet-discovery-vulcanus"] = {
   type = "technology",
   name = "planet-discovery-vulcanus",
   icons = {
    {
     icon = "__space-age__/graphics/technology/vulcanus.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-planet.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   icon_size = 256,
   essential = true,
   effects = {
    {
     type = "unlock-space-location",
     space_location = "vulcanus",
     use_icon_overlay_constant = true,
    },
    {
     type = "unlock-travel-to-space-platforms",
     modifier = true,
    },
   },
   prerequisites = {
    "space-platform-thruster",
   },
   unit = {
    count = 1000,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
    },
    time = 60,
   },
  },
  ["planet-discovery-gleba"] = {
   type = "technology",
   name = "planet-discovery-gleba",
   icons = {
    {
     icon = "__space-age__/graphics/technology/gleba.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-planet.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   icon_size = 256,
   essential = true,
   effects = {
    {
     type = "unlock-space-location",
     space_location = "gleba",
     use_icon_overlay_constant = true,
    },
    {
     type = "unlock-travel-to-space-platforms",
     modifier = true,
    },
   },
   prerequisites = {
    "space-platform-thruster",
    "landfill",
   },
   unit = {
    count = 1000,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
    },
    time = 60,
   },
  },
  ["planet-discovery-fulgora"] = {
   type = "technology",
   name = "planet-discovery-fulgora",
   icons = {
    {
     icon = "__space-age__/graphics/technology/fulgora.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-planet.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   icon_size = 256,
   essential = true,
   effects = {
    {
     type = "unlock-space-location",
     space_location = "fulgora",
     use_icon_overlay_constant = true,
    },
    {
     type = "unlock-travel-to-space-platforms",
     modifier = true,
    },
    {
     type = "unlock-recipe",
     recipe = "lightning-rod",
    },
   },
   prerequisites = {
    "space-platform-thruster",
    "electric-energy-accumulators",
   },
   unit = {
    count = 1000,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
    },
    time = 60,
   },
  },
  ["planet-discovery-aquilo"] = {
   type = "technology",
   name = "planet-discovery-aquilo",
   icons = {
    {
     icon = "__space-age__/graphics/technology/aquilo.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-planet.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   icon_size = 256,
   essential = true,
   effects = {
    {
     type = "unlock-space-location",
     space_location = "aquilo",
     use_icon_overlay_constant = true,
    },
    {
     type = "unlock-recipe",
     recipe = "ammoniacal-solution-separation",
    },
    {
     type = "unlock-recipe",
     recipe = "solid-fuel-from-ammonia",
    },
    {
     type = "unlock-recipe",
     recipe = "ammonia-rocket-fuel",
    },
    {
     type = "unlock-recipe",
     recipe = "ice-platform",
    },
   },
   prerequisites = {
    "rocket-turret",
    "advanced-asteroid-processing",
    "heating-tower",
    "asteroid-reprocessing",
    "electromagnetic-science-pack",
   },
   unit = {
    count = 3000,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "production-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
     {
      "metallurgic-science-pack",
      1,
     },
     {
      "agricultural-science-pack",
      1,
     },
     {
      "electromagnetic-science-pack",
      1,
     },
    },
    time = 60,
   },
  },
  ["worker-robots-speed-7"] = {
   type = "technology",
   name = "worker-robots-speed-7",
   icons = {
    {
     icon = "__base__/graphics/technology/worker-robots-speed.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-movement-speed.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "worker-robot-speed",
     modifier = 0.65,
    },
   },
   prerequisites = {
    "worker-robots-speed-6",
    "electromagnetic-science-pack",
   },
   unit = {
    count_formula = "2^(L-6)*1000",
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "production-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
     {
      "electromagnetic-science-pack",
      1,
     },
    },
    time = 60,
   },
   max_level = "infinite",
   upgrade = true,
  },
  ["battery-mk3-equipment"] = {
   type = "technology",
   name = "battery-mk3-equipment",
   icons = {
    {
     icon = "__space-age__/graphics/technology/battery-mk3-equipment.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-equipment.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   prerequisites = {
    "battery-mk2-equipment",
    "electromagnetic-science-pack",
   },
   effects = {
    {
     type = "unlock-recipe",
     recipe = "battery-mk3-equipment",
    },
   },
   unit = {
    count = 500,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
     {
      "electromagnetic-science-pack",
      1,
     },
    },
    time = 60,
   },
  },
  ["rocket-turret"] = {
   type = "technology",
   name = "rocket-turret",
   icon = "__space-age__/graphics/technology/rocket-turret.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "rocket-turret",
    },
   },
   prerequisites = {
    "rocketry",
    "carbon-fiber",
    "stronger-explosives-2",
   },
   unit = {
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
     {
      "agricultural-science-pack",
      1,
     },
    },
    time = 30,
    count = 1000,
   },
  },
  ["toolbelt-equipment"] = {
   type = "technology",
   name = "toolbelt-equipment",
   icons = {
    {
     icon = "__space-age__/graphics/technology/toolbelt-equipment.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-equipment.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   prerequisites = {
    "power-armor",
    "toolbelt",
    "carbon-fiber",
   },
   effects = {
    {
     type = "unlock-recipe",
     recipe = "toolbelt-equipment",
    },
   },
   unit = {
    count = 300,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
     {
      "agricultural-science-pack",
      1,
     },
    },
    time = 30,
   },
  },
  ["calcite-processing"] = {
   type = "technology",
   name = "calcite-processing",
   icon = "__space-age__/graphics/technology/calcite-processing.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "acid-neutralisation",
    },
    {
     type = "unlock-recipe",
     recipe = "steam-condensation",
    },
    {
     type = "unlock-recipe",
     recipe = "simple-coal-liquefaction",
    },
   },
   prerequisites = {
    "planet-discovery-vulcanus",
   },
   research_trigger = {
    type = "mine-entity",
    entities = {
     "calcite",
    },
   },
  },
  ["tungsten-carbide"] = {
   type = "technology",
   name = "tungsten-carbide",
   icon = "__space-age__/graphics/technology/tungsten-carbide.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "carbon",
    },
    {
     type = "unlock-recipe",
     recipe = "tungsten-carbide",
    },
   },
   prerequisites = {
    "planet-discovery-vulcanus",
   },
   research_trigger = {
    type = "mine-entity",
    entities = {
     "big-volcanic-rock",
     "big-volcanic-rock-hot",
     "huge-volcanic-rock",
     "huge-volcanic-rock-hot",
     "small-demolisher-corpse",
     "medium-demolisher-corpse",
     "big-demolisher-corpse",
    },
   },
  },
  ["big-mining-drill"] = {
   type = "technology",
   name = "big-mining-drill",
   icon = "__space-age__/graphics/technology/big-mining-drill.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "big-mining-drill",
    },
   },
   prerequisites = {
    "foundry",
    "electric-mining-drill",
   },
   research_trigger = {
    type = "craft-item",
    item = "foundry",
   },
  },
  foundry = {
   type = "technology",
   name = "foundry",
   icon = "__space-age__/graphics/technology/foundry.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "foundry",
    },
    {
     type = "unlock-recipe",
     recipe = "molten-iron-from-lava",
    },
    {
     type = "unlock-recipe",
     recipe = "molten-copper-from-lava",
    },
    {
     type = "unlock-recipe",
     recipe = "concrete-from-molten-iron",
    },
    {
     type = "unlock-recipe",
     recipe = "casting-low-density-structure",
    },
    {
     type = "unlock-recipe",
     recipe = "iron-ore-melting",
    },
    {
     type = "unlock-recipe",
     recipe = "copper-ore-melting",
    },
    {
     type = "unlock-recipe",
     recipe = "casting-iron",
    },
    {
     type = "unlock-recipe",
     recipe = "casting-steel",
    },
    {
     type = "unlock-recipe",
     recipe = "casting-copper",
    },
    {
     type = "unlock-recipe",
     recipe = "casting-iron-gear-wheel",
    },
    {
     type = "unlock-recipe",
     recipe = "casting-iron-stick",
    },
    {
     type = "unlock-recipe",
     recipe = "casting-pipe",
    },
    {
     type = "unlock-recipe",
     recipe = "casting-pipe-to-ground",
    },
    {
     type = "unlock-recipe",
     recipe = "casting-copper-cable",
    },
   },
   prerequisites = {
    "calcite-processing",
    "tungsten-carbide",
   },
   research_trigger = {
    type = "craft-item",
    item = "tungsten-carbide",
   },
  },
  ["tungsten-steel"] = {
   type = "technology",
   name = "tungsten-steel",
   icon = "__space-age__/graphics/technology/tungsten-steel.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "tungsten-plate",
    },
   },
   prerequisites = {
    "big-mining-drill",
   },
   research_trigger = {
    type = "craft-item",
    item = "big-mining-drill",
   },
  },
  ["turbo-transport-belt"] = {
   type = "technology",
   name = "turbo-transport-belt",
   icon = "__space-age__/graphics/technology/turbo-transport-belt.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "turbo-transport-belt",
    },
    {
     type = "unlock-recipe",
     recipe = "turbo-underground-belt",
    },
    {
     type = "unlock-recipe",
     recipe = "turbo-splitter",
    },
   },
   prerequisites = {
    "metallurgic-science-pack",
    "logistics-3",
   },
   unit = {
    count = 500,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "production-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
     {
      "metallurgic-science-pack",
      1,
     },
    },
    time = 60,
   },
  },
  ["metallurgic-science-pack"] = {
   type = "technology",
   name = "metallurgic-science-pack",
   icon = "__space-age__/graphics/technology/metallurgic-science-pack.png",
   icon_size = 256,
   essential = true,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "metallurgic-science-pack",
    },
   },
   prerequisites = {
    "tungsten-steel",
   },
   research_trigger = {
    type = "craft-item",
    item = "tungsten-plate",
   },
  },
  railgun = {
   type = "technology",
   name = "railgun",
   icon = "__space-age__/graphics/technology/railgun.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "railgun",
    },
    {
     type = "unlock-recipe",
     recipe = "railgun-turret",
    },
    {
     type = "unlock-recipe",
     recipe = "railgun-ammo",
    },
   },
   prerequisites = {
    "quantum-processor",
   },
   unit = {
    count = 2000,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
     {
      "metallurgic-science-pack",
      1,
     },
     {
      "electromagnetic-science-pack",
      1,
     },
     {
      "agricultural-science-pack",
      1,
     },
     {
      "cryogenic-science-pack",
      1,
     },
    },
    time = 60,
   },
  },
  ["mech-armor"] = {
   type = "technology",
   name = "mech-armor",
   icon = "__space-age__/graphics/technology/mech-armor.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "mech-armor",
    },
   },
   prerequisites = {
    "electromagnetic-science-pack",
    "power-armor-mk2",
   },
   unit = {
    count = 5000,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
     {
      "electromagnetic-science-pack",
      1,
     },
    },
    time = 60,
   },
  },
  agriculture = {
   type = "technology",
   name = "agriculture",
   icon = "__space-age__/graphics/technology/agriculture.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "agricultural-tower",
    },
    {
     type = "unlock-recipe",
     recipe = "nutrients-from-spoilage",
    },
   },
   prerequisites = {
    "planet-discovery-gleba",
   },
   research_trigger = {
    type = "mine-entity",
    entities = {
     "iron-stromatolite",
    },
   },
  },
  yumako = {
   type = "technology",
   name = "yumako",
   icon = "__space-age__/graphics/technology/yumako.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "yumako-processing",
    },
    {
     type = "unlock-recipe",
     recipe = "copper-bacteria",
    },
   },
   prerequisites = {
    "agriculture",
   },
   research_trigger = {
    type = "mine-entity",
    entities = {
     "yumako-tree",
    },
   },
  },
  biochamber = {
   type = "technology",
   name = "biochamber",
   icon = "__space-age__/graphics/technology/biochamber.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "biochamber",
    },
    {
     type = "unlock-recipe",
     recipe = "nutrients-from-yumako-mash",
    },
    {
     type = "unlock-recipe",
     recipe = "burnt-spoilage",
    },
    {
     type = "unlock-recipe",
     recipe = "pentapod-egg",
    },
   },
   prerequisites = {
    "yumako",
    "jellynut",
   },
   research_trigger = {
    type = "craft-item",
    item = "nutrients",
    count = 10,
   },
  },
  jellynut = {
   type = "technology",
   name = "jellynut",
   icon = "__space-age__/graphics/technology/jellynut.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "jellynut-processing",
    },
    {
     type = "unlock-recipe",
     recipe = "iron-bacteria",
    },
   },
   prerequisites = {
    "agriculture",
   },
   research_trigger = {
    type = "mine-entity",
    entities = {
     "jellystem",
    },
   },
  },
  bioflux = {
   type = "technology",
   name = "bioflux",
   icon = "__space-age__/graphics/technology/bioflux.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "bioflux",
    },
    {
     type = "unlock-recipe",
     recipe = "nutrients-from-bioflux",
    },
   },
   prerequisites = {
    "biochamber",
   },
   research_trigger = {
    type = "craft-item",
    item = "biochamber",
   },
  },
  ["artificial-soil"] = {
   type = "technology",
   name = "artificial-soil",
   icon = "__space-age__/graphics/technology/artificial-soil.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "artificial-yumako-soil",
    },
    {
     type = "unlock-recipe",
     recipe = "artificial-jellynut-soil",
    },
   },
   research_trigger = {
    type = "craft-item",
    item = "nutrients",
    count = 500,
   },
   prerequisites = {
    "yumako",
    "jellynut",
   },
  },
  ["bacteria-cultivation"] = {
   type = "technology",
   name = "bacteria-cultivation",
   icon = "__space-age__/graphics/technology/bacteria-cultivation.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "copper-bacteria-cultivation",
    },
    {
     type = "unlock-recipe",
     recipe = "iron-bacteria-cultivation",
    },
   },
   prerequisites = {
    "bioflux",
   },
   research_trigger = {
    type = "craft-item",
    item = "bioflux",
   },
  },
  ["bioflux-processing"] = {
   type = "technology",
   name = "bioflux-processing",
   icon = "__space-age__/graphics/technology/bioflux-processing.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "bioplastic",
    },
    {
     type = "unlock-recipe",
     recipe = "rocket-fuel-from-jelly",
    },
    {
     type = "unlock-recipe",
     recipe = "biosulfur",
    },
    {
     type = "unlock-recipe",
     recipe = "biolubricant",
    },
    {
     type = "unlock-recipe",
     recipe = "coal-synthesis",
    },
   },
   prerequisites = {
    "bioflux",
   },
   research_trigger = {
    type = "craft-item",
    item = "bioflux",
    count = 25,
   },
  },
  ["agricultural-science-pack"] = {
   type = "technology",
   name = "agricultural-science-pack",
   icon = "__space-age__/graphics/technology/agricultural-science-pack.png",
   icon_size = 256,
   essential = true,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "agricultural-science-pack",
    },
   },
   prerequisites = {
    "bioflux-processing",
    "bacteria-cultivation",
    "artificial-soil",
   },
   research_trigger = {
    type = "craft-item",
    item = "bioflux",
    count = 100,
   },
  },
  ["tree-seeding"] = {
   type = "technology",
   name = "tree-seeding",
   icon = "__space-age__/graphics/technology/tree-seeding.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "tree-seed",
    },
   },
   prerequisites = {
    "agricultural-science-pack",
   },
   unit = {
    count = 50,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
     {
      "agricultural-science-pack",
      1,
     },
    },
    time = 60,
   },
  },
  ["stack-inserter"] = {
   type = "technology",
   name = "stack-inserter",
   icon = "__space-age__/graphics/technology/stack-inserter.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "stack-inserter",
    },
    {
     type = "belt-stack-size-bonus",
     modifier = 1,
    },
   },
   prerequisites = {
    "carbon-fiber",
    "production-science-pack",
    "utility-science-pack",
    "bulk-inserter",
   },
   unit = {
    count = 1000,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "production-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
     {
      "agricultural-science-pack",
      1,
     },
    },
    time = 60,
   },
  },
  ["transport-belt-capacity-1"] = {
   type = "technology",
   name = "transport-belt-capacity-1",
   localised_description = {
    "technology-description.belt-capacity",
   },
   icons = {
    {
     icon = "__space-age__/graphics/technology/transport-belt-capacity.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-capacity.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "belt-stack-size-bonus",
     modifier = 1,
    },
   },
   prerequisites = {
    "stack-inserter",
   },
   unit = {
    count = 2000,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "production-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
     {
      "agricultural-science-pack",
      1,
     },
    },
    time = 60,
   },
   upgrade = true,
  },
  ["transport-belt-capacity-2"] = {
   type = "technology",
   name = "transport-belt-capacity-2",
   localised_description = {
    "technology-description.belt-capacity",
   },
   icons = {
    {
     icon = "__space-age__/graphics/technology/transport-belt-capacity.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-capacity.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "belt-stack-size-bonus",
     modifier = 1,
    },
    {
     type = "inserter-stack-size-bonus",
     modifier = 1,
    },
   },
   prerequisites = {
    "transport-belt-capacity-1",
    "inserter-capacity-bonus-7",
   },
   unit = {
    count = 3000,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "production-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
     {
      "agricultural-science-pack",
      1,
     },
    },
    time = 60,
   },
   upgrade = true,
  },
  captivity = {
   type = "technology",
   name = "captivity",
   icon = "__space-age__/graphics/technology/captivity.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "capture-robot-rocket",
    },
   },
   prerequisites = {
    "agricultural-science-pack",
    "military-3",
    "rocketry",
   },
   unit = {
    count = 1000,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
     {
      "agricultural-science-pack",
      1,
     },
    },
    time = 60,
   },
  },
  biolab = {
   type = "technology",
   name = "biolab",
   icon = "__space-age__/graphics/technology/biolab.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "biolab",
    },
   },
   prerequisites = {
    "biter-egg-handling",
    "production-science-pack",
    "utility-science-pack",
    "uranium-processing",
   },
   unit = {
    count = 1000,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
     {
      "production-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
     {
      "agricultural-science-pack",
      1,
     },
    },
    time = 60,
   },
  },
  ["biter-egg-handling"] = {
   type = "technology",
   name = "biter-egg-handling",
   icon = "__space-age__/graphics/technology/biter-egg-handling.png",
   icon_size = 256,
   prerequisites = {
    "captivity",
   },
   research_trigger = {
    type = "capture-spawner",
   },
   effects = {
    {
     type = "unlock-recipe",
     recipe = "biter-egg",
    },
    {
     type = "unlock-recipe",
     recipe = "nutrients-from-biter-egg",
    },
   },
  },
  ["overgrowth-soil"] = {
   type = "technology",
   name = "overgrowth-soil",
   icon = "__space-age__/graphics/technology/overgrowth-soil.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "overgrowth-yumako-soil",
    },
    {
     type = "unlock-recipe",
     recipe = "overgrowth-jellynut-soil",
    },
   },
   prerequisites = {
    "biter-egg-handling",
    "production-science-pack",
    "utility-science-pack",
   },
   unit = {
    count = 2000,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "production-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
     {
      "agricultural-science-pack",
      1,
     },
    },
    time = 60,
   },
  },
  ["carbon-fiber"] = {
   type = "technology",
   name = "carbon-fiber",
   icon = "__space-age__/graphics/technology/carbon-fiber.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "carbon-fiber",
    },
   },
   prerequisites = {
    "agricultural-science-pack",
   },
   unit = {
    count = 500,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
     {
      "agricultural-science-pack",
      1,
     },
    },
    time = 60,
   },
  },
  health = {
   type = "technology",
   name = "health",
   icon = "__space-age__/graphics/technology/health.png",
   icon_size = 256,
   effects = {
    {
     type = "character-health-bonus",
     modifier = 50,
    },
   },
   prerequisites = {
    "agricultural-science-pack",
    "utility-science-pack",
   },
   unit = {
    count_formula = "2^L*50",
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
     {
      "agricultural-science-pack",
      1,
     },
    },
    time = 60,
   },
   max_level = "infinite",
  },
  ["fish-breeding"] = {
   type = "technology",
   name = "fish-breeding",
   icon = "__space-age__/graphics/technology/fish-breeding.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "fish-breeding",
    },
    {
     type = "unlock-recipe",
     recipe = "nutrients-from-fish",
    },
   },
   prerequisites = {
    "tree-seeding",
   },
   unit = {
    count = 500,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
     {
      "agricultural-science-pack",
      1,
     },
    },
    time = 60,
   },
  },
  ["holmium-processing"] = {
   type = "technology",
   name = "holmium-processing",
   icon = "__space-age__/graphics/technology/holmium-processing.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "holmium-solution",
    },
    {
     type = "unlock-recipe",
     recipe = "holmium-plate",
    },
   },
   prerequisites = {
    "recycling",
   },
   research_trigger = {
    type = "craft-item",
    item = "holmium-ore",
   },
  },
  ["electromagnetic-plant"] = {
   type = "technology",
   name = "electromagnetic-plant",
   icon = "__space-age__/graphics/technology/electromagnetic-plant.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "electromagnetic-plant",
    },
    {
     type = "unlock-recipe",
     recipe = "superconductor",
    },
    {
     type = "unlock-recipe",
     recipe = "supercapacitor",
    },
    {
     type = "unlock-recipe",
     recipe = "electrolyte",
    },
   },
   prerequisites = {
    "holmium-processing",
   },
   research_trigger = {
    type = "craft-item",
    item = "holmium-plate",
    count = 50,
   },
  },
  ["electromagnetic-science-pack"] = {
   type = "technology",
   name = "electromagnetic-science-pack",
   icon = "__space-age__/graphics/technology/electromagnetic-science-pack.png",
   icon_size = 256,
   essential = true,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "electromagnetic-science-pack",
    },
   },
   prerequisites = {
    "electromagnetic-plant",
   },
   research_trigger = {
    type = "craft-item",
    item = "supercapacitor",
   },
  },
  ["lightning-collector"] = {
   type = "technology",
   name = "lightning-collector",
   icon = "__space-age__/graphics/technology/lightning-collector.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "lightning-collector",
    },
   },
   prerequisites = {
    "electromagnetic-science-pack",
   },
   unit = {
    count = 1000,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
     {
      "electromagnetic-science-pack",
      1,
     },
    },
    time = 60,
   },
  },
  ["rail-support-foundations"] = {
   type = "technology",
   name = "rail-support-foundations",
   icon = "__space-age__/graphics/technology/rail-support-foundations.png",
   icon_size = 256,
   effects = {
    {
     type = "rail-support-on-deep-oil-ocean",
     modifier = true,
    },
   },
   prerequisites = {
    "electromagnetic-science-pack",
    "utility-science-pack",
    "metallurgic-science-pack",
    "elevated-rail",
   },
   unit = {
    count = 2000,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "production-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
     {
      "metallurgic-science-pack",
      1,
     },
     {
      "electromagnetic-science-pack",
      1,
     },
    },
    time = 30,
   },
  },
  ["tesla-weapons"] = {
   type = "technology",
   name = "tesla-weapons",
   icon = "__space-age__/graphics/technology/tesla-weapons.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "teslagun",
    },
    {
     type = "unlock-recipe",
     recipe = "tesla-turret",
    },
    {
     type = "unlock-recipe",
     recipe = "tesla-ammo",
    },
   },
   prerequisites = {
    "electromagnetic-science-pack",
    "military-4",
   },
   unit = {
    count = 1500,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
     {
      "electromagnetic-science-pack",
      1,
     },
    },
    time = 60,
   },
  },
  ["heating-tower"] = {
   type = "technology",
   name = "heating-tower",
   icon = "__space-age__/graphics/technology/heating-tower.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "heating-tower",
    },
    {
     type = "unlock-recipe",
     recipe = "heat-pipe",
    },
    {
     type = "unlock-recipe",
     recipe = "heat-exchanger",
    },
    {
     type = "unlock-recipe",
     recipe = "steam-turbine",
    },
   },
   prerequisites = {
    "planet-discovery-gleba",
   },
   research_trigger = {
    type = "mine-entity",
    entities = {
     "copper-stromatolite",
    },
   },
  },
  ["lithium-processing"] = {
   type = "technology",
   name = "lithium-processing",
   icon = "__space-age__/graphics/technology/lithium-processing.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "lithium",
    },
    {
     type = "unlock-recipe",
     recipe = "lithium-plate",
    },
   },
   prerequisites = {
    "planet-discovery-aquilo",
   },
   research_trigger = {
    type = "mine-entity",
    entities = {
     "lithium-iceberg-big",
     "lithium-iceberg-huge",
    },
   },
  },
  ["cryogenic-plant"] = {
   type = "technology",
   name = "cryogenic-plant",
   icon = "__space-age__/graphics/technology/cryogenic-plant.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "cryogenic-plant",
    },
    {
     type = "unlock-recipe",
     recipe = "fluoroketone",
    },
    {
     type = "unlock-recipe",
     recipe = "fluoroketone-cooling",
    },
   },
   prerequisites = {
    "lithium-processing",
   },
   research_trigger = {
    type = "craft-item",
    item = "lithium-plate",
   },
  },
  ["asteroid-reprocessing"] = {
   type = "technology",
   name = "asteroid-reprocessing",
   icon = "__space-age__/graphics/technology/asteroid-reprocessing.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "metallic-asteroid-reprocessing",
    },
    {
     type = "unlock-recipe",
     recipe = "oxide-asteroid-reprocessing",
    },
    {
     type = "unlock-recipe",
     recipe = "carbonic-asteroid-reprocessing",
    },
   },
   prerequisites = {
    "metallurgic-science-pack",
   },
   unit = {
    count = 500,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
     {
      "metallurgic-science-pack",
      1,
     },
    },
    time = 60,
   },
  },
  ["advanced-asteroid-processing"] = {
   type = "technology",
   name = "advanced-asteroid-processing",
   icon = "__space-age__/graphics/technology/advanced-asteroid-processing.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "advanced-metallic-asteroid-crushing",
    },
    {
     type = "unlock-recipe",
     recipe = "advanced-carbonic-asteroid-crushing",
    },
    {
     type = "unlock-recipe",
     recipe = "advanced-oxide-asteroid-crushing",
    },
    {
     type = "unlock-recipe",
     recipe = "advanced-thruster-fuel",
    },
    {
     type = "unlock-recipe",
     recipe = "advanced-thruster-oxidizer",
    },
   },
   prerequisites = {
    "agricultural-science-pack",
    "production-science-pack",
    "utility-science-pack",
   },
   unit = {
    count = 2000,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "production-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
     {
      "agricultural-science-pack",
      1,
     },
    },
    time = 60,
   },
  },
  ["quantum-processor"] = {
   type = "technology",
   name = "quantum-processor",
   icon = "__space-age__/graphics/technology/quantum-processor.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "quantum-processor",
    },
   },
   prerequisites = {
    "cryogenic-science-pack",
   },
   unit = {
    count = 500,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "production-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
     {
      "metallurgic-science-pack",
      1,
     },
     {
      "agricultural-science-pack",
      1,
     },
     {
      "electromagnetic-science-pack",
      1,
     },
     {
      "cryogenic-science-pack",
      1,
     },
    },
    time = 60,
   },
  },
  ["cryogenic-science-pack"] = {
   type = "technology",
   name = "cryogenic-science-pack",
   icon = "__space-age__/graphics/technology/cryogenic-science-pack.png",
   icon_size = 256,
   essential = true,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "cryogenic-science-pack",
    },
   },
   prerequisites = {
    "cryogenic-plant",
   },
   research_trigger = {
    type = "craft-item",
    item = "cryogenic-plant",
   },
  },
  ["fusion-reactor"] = {
   type = "technology",
   name = "fusion-reactor",
   icon = "__space-age__/graphics/technology/fusion-reactor.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "fusion-reactor",
    },
    {
     type = "unlock-recipe",
     recipe = "fusion-generator",
    },
    {
     type = "unlock-recipe",
     recipe = "fusion-power-cell",
    },
   },
   prerequisites = {
    "quantum-processor",
   },
   unit = {
    count = 2000,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "production-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
     {
      "metallurgic-science-pack",
      1,
     },
     {
      "agricultural-science-pack",
      1,
     },
     {
      "electromagnetic-science-pack",
      1,
     },
     {
      "cryogenic-science-pack",
      1,
     },
    },
    time = 60,
   },
  },
  ["fusion-reactor-equipment"] = {
   type = "technology",
   name = "fusion-reactor-equipment",
   icons = {
    {
     icon = "__space-age__/graphics/technology/fusion-reactor-equipment.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-equipment.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "fusion-reactor-equipment",
    },
   },
   prerequisites = {
    "fusion-reactor",
    "fission-reactor-equipment",
   },
   unit = {
    count = 1000,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "production-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
     {
      "metallurgic-science-pack",
      1,
     },
     {
      "agricultural-science-pack",
      1,
     },
     {
      "electromagnetic-science-pack",
      1,
     },
     {
      "cryogenic-science-pack",
      1,
     },
    },
    time = 60,
   },
  },
  ["captive-biter-spawner"] = {
   type = "technology",
   name = "captive-biter-spawner",
   icon = "__space-age__/graphics/technology/captive-biter-spawner.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "captive-biter-spawner",
    },
   },
   prerequisites = {
    "cryogenic-science-pack",
    "biter-egg-handling",
    "kovarex-enrichment-process",
   },
   unit = {
    count = 3000,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
     {
      "production-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
     {
      "metallurgic-science-pack",
      1,
     },
     {
      "agricultural-science-pack",
      1,
     },
     {
      "electromagnetic-science-pack",
      1,
     },
     {
      "cryogenic-science-pack",
      1,
     },
    },
    time = 60,
   },
  },
  ["stellar-discovery-solar-system-edge"] = {
   type = "technology",
   name = "stellar-discovery-solar-system-edge",
   icons = {
    {
     icon = "__space-age__/graphics/technology/solar-system-edge.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-planet.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   icon_size = 256,
   essential = true,
   effects = {
    {
     type = "unlock-space-location",
     space_location = "solar-system-edge",
     use_icon_overlay_constant = true,
    },
   },
   prerequisites = {
    "fusion-reactor",
    "railgun",
   },
   unit = {
    count = 1000,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "production-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
     {
      "metallurgic-science-pack",
      1,
     },
     {
      "agricultural-science-pack",
      1,
     },
     {
      "electromagnetic-science-pack",
      1,
     },
     {
      "cryogenic-science-pack",
      1,
     },
    },
    time = 60,
   },
  },
  ["promethium-science-pack"] = {
   type = "technology",
   name = "promethium-science-pack",
   icon = "__space-age__/graphics/technology/promethium-science-pack.png",
   icon_size = 256,
   essential = true,
   effects = {
    {
     type = "unlock-space-location",
     space_location = "shattered-planet",
    },
    {
     type = "unlock-recipe",
     recipe = "promethium-science-pack",
    },
   },
   prerequisites = {
    "biter-egg-handling",
    "stellar-discovery-solar-system-edge",
   },
   unit = {
    count = 1000,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "production-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
     {
      "metallurgic-science-pack",
      1,
     },
     {
      "agricultural-science-pack",
      1,
     },
     {
      "electromagnetic-science-pack",
      1,
     },
     {
      "cryogenic-science-pack",
      1,
     },
    },
    time = 60,
   },
  },
  foundation = {
   type = "technology",
   name = "foundation",
   icon = "__space-age__/graphics/technology/foundation.png",
   icon_size = 256,
   effects = {
    {
     type = "unlock-recipe",
     recipe = "foundation",
    },
   },
   prerequisites = {
    "cryogenic-science-pack",
   },
   unit = {
    count = 2000,
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "production-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
     {
      "metallurgic-science-pack",
      1,
     },
     {
      "agricultural-science-pack",
      1,
     },
     {
      "electromagnetic-science-pack",
      1,
     },
     {
      "cryogenic-science-pack",
      1,
     },
    },
    time = 60,
   },
  },
  ["asteroid-productivity"] = {
   type = "technology",
   name = "asteroid-productivity",
   icons = {
    {
     icon = "__space-age__/graphics/technology/asteroid-productivity.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-mining-productivity.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   effects = {
    {
     type = "change-recipe-productivity",
     recipe = "carbonic-asteroid-crushing",
     change = 0.1,
    },
    {
     type = "change-recipe-productivity",
     recipe = "oxide-asteroid-crushing",
     change = 0.1,
    },
    {
     type = "change-recipe-productivity",
     recipe = "metallic-asteroid-crushing",
     change = 0.1,
    },
    {
     type = "change-recipe-productivity",
     recipe = "advanced-carbonic-asteroid-crushing",
     change = 0.1,
    },
    {
     type = "change-recipe-productivity",
     recipe = "advanced-oxide-asteroid-crushing",
     change = 0.1,
    },
    {
     type = "change-recipe-productivity",
     recipe = "advanced-metallic-asteroid-crushing",
     change = 0.1,
    },
   },
   prerequisites = {
    "advanced-asteroid-processing",
   },
   unit = {
    count_formula = "1.5^L*1000",
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "production-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
     {
      "agricultural-science-pack",
      1,
     },
    },
    time = 60,
   },
   max_level = "infinite",
   upgrade = true,
  },
  ["research-productivity"] = {
   type = "technology",
   name = "research-productivity",
   icon = "__space-age__/graphics/technology/research-productivity.png",
   icon_size = 256,
   effects = {
    {
     type = "laboratory-productivity",
     modifier = 0.1,
    },
   },
   prerequisites = {
    "promethium-science-pack",
   },
   unit = {
    count_formula = "1.2^L*1000",
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "military-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "production-science-pack",
      1,
     },
     {
      "utility-science-pack",
      1,
     },
     {
      "space-science-pack",
      1,
     },
     {
      "metallurgic-science-pack",
      1,
     },
     {
      "electromagnetic-science-pack",
      1,
     },
     {
      "agricultural-science-pack",
      1,
     },
     {
      "cryogenic-science-pack",
      1,
     },
     {
      "promethium-science-pack",
      1,
     },
    },
    time = 120,
   },
   max_level = "infinite",
   upgrade = true,
  },
  ["processing-unit-productivity"] = {
   type = "technology",
   name = "processing-unit-productivity",
   icons = {
    {
     icon = "__space-age__/graphics/technology/processing-unit-productivity.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-recipe-productivity.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   icon_size = 256,
   effects = {
    {
     type = "change-recipe-productivity",
     recipe = "processing-unit",
     change = 0.1,
    },
   },
   prerequisites = {
    "electromagnetic-science-pack",
    "production-science-pack",
   },
   unit = {
    count_formula = "1.5^L*1000",
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "production-science-pack",
      1,
     },
     {
      "electromagnetic-science-pack",
      1,
     },
    },
    time = 60,
   },
   max_level = "infinite",
   upgrade = true,
  },
  ["scrap-recycling-productivity"] = {
   type = "technology",
   name = "scrap-recycling-productivity",
   icons = {
    {
     icon = "__space-age__/graphics/technology/scrap-recycling-productivity.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-recipe-productivity.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   icon_size = 256,
   effects = {
    {
     type = "change-recipe-productivity",
     recipe = "scrap-recycling",
     change = 0.1,
    },
   },
   prerequisites = {
    "electromagnetic-science-pack",
    "production-science-pack",
   },
   unit = {
    count_formula = "1.5^L*500",
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "production-science-pack",
      1,
     },
     {
      "electromagnetic-science-pack",
      1,
     },
    },
    time = 60,
   },
   max_level = "infinite",
   upgrade = true,
  },
  ["steel-plate-productivity"] = {
   type = "technology",
   name = "steel-plate-productivity",
   icons = {
    {
     icon = "__space-age__/graphics/technology/steel-plate-productivity.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-recipe-productivity.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   icon_size = 256,
   effects = {
    {
     type = "change-recipe-productivity",
     recipe = "steel-plate",
     change = 0.1,
    },
    {
     type = "change-recipe-productivity",
     recipe = "casting-steel",
     change = 0.1,
    },
   },
   prerequisites = {
    "production-science-pack",
   },
   unit = {
    count_formula = "1.5^L*1000",
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "production-science-pack",
      1,
     },
    },
    time = 60,
   },
   max_level = "infinite",
   upgrade = true,
  },
  ["low-density-structure-productivity"] = {
   type = "technology",
   name = "low-density-structure-productivity",
   icons = {
    {
     icon = "__space-age__/graphics/technology/low-density-structure-productivity.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-recipe-productivity.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   icon_size = 256,
   effects = {
    {
     type = "change-recipe-productivity",
     recipe = "low-density-structure",
     change = 0.1,
    },
    {
     type = "change-recipe-productivity",
     recipe = "casting-low-density-structure",
     change = 0.1,
    },
   },
   prerequisites = {
    "production-science-pack",
    "metallurgic-science-pack",
   },
   unit = {
    count_formula = "1.5^L*1000",
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "production-science-pack",
      1,
     },
     {
      "metallurgic-science-pack",
      1,
     },
    },
    time = 60,
   },
   max_level = "infinite",
   upgrade = true,
  },
  ["plastic-bar-productivity"] = {
   type = "technology",
   name = "plastic-bar-productivity",
   icons = {
    {
     icon = "__space-age__/graphics/technology/plastics-productivity.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-recipe-productivity.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   icon_size = 256,
   effects = {
    {
     type = "change-recipe-productivity",
     recipe = "plastic-bar",
     change = 0.1,
    },
    {
     type = "change-recipe-productivity",
     recipe = "bioplastic",
     change = 0.1,
    },
   },
   prerequisites = {
    "agricultural-science-pack",
    "production-science-pack",
   },
   unit = {
    count_formula = "1.5^L*1000",
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "production-science-pack",
      1,
     },
     {
      "agricultural-science-pack",
      1,
     },
    },
    time = 60,
   },
   max_level = "infinite",
   upgrade = true,
  },
  ["rocket-fuel-productivity"] = {
   type = "technology",
   name = "rocket-fuel-productivity",
   icons = {
    {
     icon = "__space-age__/graphics/technology/rocket-fuel-productivity.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-recipe-productivity.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   icon_size = 256,
   effects = {
    {
     type = "change-recipe-productivity",
     recipe = "rocket-fuel",
     change = 0.1,
    },
    {
     type = "change-recipe-productivity",
     recipe = "rocket-fuel-from-jelly",
     change = 0.1,
    },
    {
     type = "change-recipe-productivity",
     recipe = "ammonia-rocket-fuel",
     change = 0.1,
    },
   },
   prerequisites = {
    "agricultural-science-pack",
    "production-science-pack",
   },
   unit = {
    count_formula = "1.5^L*1000",
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "production-science-pack",
      1,
     },
     {
      "agricultural-science-pack",
      1,
     },
    },
    time = 60,
   },
   max_level = "infinite",
   upgrade = true,
  },
  ["rocket-part-productivity"] = {
   type = "technology",
   name = "rocket-part-productivity",
   icons = {
    {
     icon = "__space-age__/graphics/technology/rocket-part-productivity.png",
     icon_size = 256,
    },
    {
     icon = "__core__/graphics/icons/technology/constants/constant-recipe-productivity.png",
     icon_size = 128,
     scale = 0.5,
     shift = {
      50,
      50,
     },
     floating = true,
    },
   },
   icon_size = 256,
   effects = {
    {
     type = "change-recipe-productivity",
     recipe = "rocket-part",
     change = 0.1,
    },
   },
   prerequisites = {
    "cryogenic-science-pack",
   },
   unit = {
    count_formula = "1.5^L*2000",
    ingredients = {
     {
      "automation-science-pack",
      1,
     },
     {
      "logistic-science-pack",
      1,
     },
     {
      "chemical-science-pack",
      1,
     },
     {
      "production-science-pack",
      1,
     },
     {
      "cryogenic-science-pack",
      1,
     },
    },
    time = 60,
   },
   max_level = "infinite",
   upgrade = true,
  },
 },
}
