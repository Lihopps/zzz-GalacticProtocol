data:extend({
  {
    name = "gp-satellite-disco",
    type = "recipe",
    energy_required = 5,
    enabled = lihop_debug,
    categories = { "crafting" },
    ingredients =
    {
      { type = "item", name = "low-density-structure", amount = 100 },
      { type = "item", name = "solar-panel",           amount = 100 },
      { type = "item", name = "accumulator",           amount = 100 },
      { type = "item", name = "radar",                 amount = 5 },
      { type = "item", name = "processing-unit",       amount = 100 },
      { type = "item", name = "rocket-fuel",           amount = 50 }
    },
    results = { { type = "item", name = "gp-satellite-disco", amount = 1 } },
    requester_paste_multiplier = 1
  },
  {
    name = "gp-platform-rocket-silo",
    type = "recipe",
    energy_required = 5,
    enabled = lihop_debug,
    subgroup = "space-interactors",
    order = "a[rocket-silo]-a[platform-rocket-silo]",
    categories = { "crafting" },
    ingredients =
    {
      { type = "item", name = "low-density-structure", amount = 100 },
      { type = "item", name = "solar-panel",           amount = 100 },
      
    },
    results = { { type = "item", name = "gp-platform-rocket-silo", amount = 1 } },
    requester_paste_multiplier = 1
  },
  {
    name = "gp-satellite-gas",
    type = "recipe",
    energy_required = 5,
    enabled = lihop_debug,
    categories = { "crafting" },
    ingredients =
    {
      { type = "item", name = "low-density-structure", amount = 100 },
      { type = "item", name = "solar-panel",           amount = 100 },
      { type = "item", name = "accumulator",           amount = 100 },
      { type = "item", name = "radar",                 amount = 5 },
      { type = "item", name = "processing-unit",       amount = 100 },
      { type = "item", name = "rocket-fuel",           amount = 50 }
    },
    results = { { type = "item", name = "gp-satellite-gas", amount = 1 } },
    requester_paste_multiplier = 1
  },
  {
    name = "gp-crystal-seed",
    type = "recipe",
    enabled = lihop_debug,
    categories = { "crafting-with-fluid" },
    energy_required = 2,
    ingredients =
    {
      { type = "fluid", name = "ammonia",    amount = 50 },
      { type = "item",  name = "tree-seed",  amount = 1 },
      { type = "item",  name = "gp-crystal", amount = 5 },
      --{ type = "item", name = "gp-electronic-circuit", amount = 100}
    },
    results = { { type = "item", name = "gp-crystal-seed", amount = 1, independent_probability = 0.7 } }
  },
  {
    type = "recipe",
    name = "gp-advanced-oil-processing",
    categories = { "oil-processing" },
    enabled = lihop_debug,
    energy_required = 5,
    ingredients =
    {
      { type = "fluid", name = "gp-hydrogen", amount = 50 },
      { type = "fluid", name = "crude-oil",   amount = 100 }
    },
    results =
    {
      { type = "fluid", name = "heavy-oil",     amount = 25 * 2 },
      { type = "fluid", name = "light-oil",     amount = 45 * 2 },
      { type = "fluid", name = "petroleum-gas", amount = 55 * 2 }
    },
    allow_productivity = true,
    icon = "__zzz-GalacticProtocol__/graphics/icons/gp-advanced-oil-processing.png",
    subgroup = "fluid-recipes",
    order = "e",
    crafting_machine_tint =
    {
      primary = { r = 0.996, g = 0.454, b = 0.061, a = 1.000 }, -- #fd730fff
    }
  },
  {
    type = "recipe",
    name = "gp-heavy-oil-cracking",
    categories = { "chemistry" },
    auto_recycle = false,
    enabled = lihop_debug,
    energy_required = 2,
    ingredients =
    {
      { type = "fluid", name = "gp-hydrogen", amount = 30 },
      { type = "fluid", name = "heavy-oil",   amount = 40 }
    },
    results =
    {
      { type = "fluid", name = "light-oil", amount = 30 * 2 }
    },
    allow_productivity = true,
    main_product = "",
    icon = "__zzz-GalacticProtocol__/graphics/icons/gp-heavy-oil-cracking.png",
    subgroup = "fluid-recipes",
    order = "ea",
    crafting_machine_tint =
    {
      primary = { r = 1.000, g = 0.642, b = 0.261, a = 1.000 },  -- #ffa342ff
      secondary = { r = 1.000, g = 0.722, b = 0.376, a = 1.000 }, -- #ffb85fff
      tertiary = { r = 0.854, g = 0.659, b = 0.576, a = 1.000 }, -- #d9a892ff
      quaternary = { r = 1.000, g = 0.494, b = 0.271, a = 1.000 }, -- #ff7e45ff
    }
  },
  {
    type = "recipe",
    name = "gp-light-oil-cracking",
    categories = { "chemistry" },
    auto_recycle = false,
    enabled = lihop_debug,
    energy_required = 2,
    ingredients =
    {
      { type = "fluid", name = "gp-hydrogen", amount = 30 },
      { type = "fluid", name = "light-oil",   amount = 30 }
    },
    results =
    {
      { type = "fluid", name = "petroleum-gas", amount = 20 * 2 }
    },
    allow_productivity = true,
    main_product = "",
    icon = "__zzz-GalacticProtocol__/graphics/icons/gp-light-oil-cracking.png",
    subgroup = "fluid-recipes",
    order = "eb",
    crafting_machine_tint =
    {
      primary = { r = 0.764, g = 0.596, b = 0.780, a = 1.000 },  -- #c298c6ff
      secondary = { r = 0.762, g = 0.551, b = 0.844, a = 1.000 }, -- #c28cd7ff
      tertiary = { r = 0.895, g = 0.773, b = 0.596, a = 1.000 }, -- #e4c597ff
      quaternary = { r = 1.000, g = 0.734, b = 0.290, a = 1.000 }, -- #ffbb49ff
    }
  },
  {
    type = "recipe",
    name = "gp-gazeous-field-processing",
    categories = { "oil-processing" },
    enabled = lihop_debug,
    energy_required = 5,
    subgroup = "gp-item",
    order = "a",
    ingredients =
    {
      { type = "fluid", name = "gp-gazeous-field", amount = 100 }
    },
    results =
    {
      { type = "fluid", name = "gp-hydrogen", amount = 50 },
      { type = "fluid", name = "gp-helium",   amount = 10 },

    },
    allow_productivity = true,
    icon = "__zzz-GalacticProtocol__/graphics/icons/harvesting-s.png",
    crafting_machine_tint =
    {
      primary = { 142, 42, 181 },
    }
  },
  {
    type = "recipe",
    name = "gp-gazeous-field-advanced-processing",
    categories = { "oil-processing" },
    enabled = lihop_debug,
    energy_required = 5,
    subgroup = "gp-item",
    order = "aa",
    ingredients =
    {
      { type = "item",  name = "ice",              amount = 5 },
      { type = "fluid", name = "gp-gazeous-field", amount = 100 }
    },
    results =
    {
      { type = "fluid", name = "gp-hydrogen", amount = 70 },
      { type = "fluid", name = "gp-helium",   amount = 20 },
      { type = "fluid", name = "ammonia",     amount = 10 }
    },
    allow_productivity = true,
    icon = "__zzz-GalacticProtocol__/graphics/icons/harvesting.png",
    crafting_machine_tint =
    {
      primary = { 142, 42, 181 },
    }
  },
  {
    name = "gp-helium-liquefaction",
    type = "recipe",
    enabled = lihop_debug,
    categories = { "cryogenics" },
    allow_productivity = true,
    energy_required = 5,
    subgroup="gp-item",
    order="e",
    ingredients =
    {
      { type = "fluid", name = "gp-helium", amount = 20 },
    },
    results = {
      { type = "fluid", name = "gp-helium-liquid", amount = 10 } }
  },
  {
    name = "gp-hydrogen-slush",
    type = "recipe",
    enabled = lihop_debug,
    categories = { "cryogenics" },
    allow_productivity = false,
    energy_required = 8,
    main_product = "gp-hydrogen-slush",
    subgroup="gp-item",
    order="e",
    ingredients =
    {
      { type = "fluid", name = "gp-hydrogen",      amount = 50 },
      { type = "fluid", name = "gp-helium-liquid", amount = 10 },

    },
    results = {
      { type = "fluid", name = "gp-hydrogen-slush", amount = 20 },
      { type = "fluid", name = "gp-helium",    amount = 10 },
    }
  },
  {
    name = "gp-ammonia-cracking",
    type = "recipe",
    enabled = lihop_debug,
    categories = { "chemistry" },
    energy_required = 5,
    main_product = "",
    subgroup = "gp-item",
    order = "ee",
    surface_conditions =
    {
      {
        property = "gravity",
        min = 0,
        max = 100
      }
    },
    icon = "__zzz-GalacticProtocol__/graphics/icons/ammonia-cracking.png",
    ingredients =
    {
      { type = "fluid", name = "ammonia", amount = 20 },
      { type = "fluid", name = "water",   amount = 10 },
    },
    results = {
      { type = "fluid", name = "petroleum-gas", amount = 20 },
      { type = "item",  name = "carbon",        amount = 2 },
    }
  },
  {
    name = "gp-fluoroketone-recooling",
    type = "recipe",
    enabled = lihop_debug,
    categories = { "cryogenics" },
    energy_required = 6,
    main_product = "",
    subgroup = "gp-item",
    order = "eee",
    icon = "__zzz-GalacticProtocol__/graphics/icons/fluoroketone-recooling.png",
    allow_productivity = false,
    ingredients =
    {
      { type = "fluid", name = "fluoroketone-hot", amount = 40 },
      { type = "fluid", name = "gp-helium-liquid", amount = 10 },
    },
    results = {
      { type = "fluid", name = "fluoroketone-cold", amount = 40 },
      { type = "fluid", name = "gp-helium",    amount = 10 },
    }
  },
  {
    name = "gp-titanium-slag-processing",
    type = "recipe",
    enabled = lihop_debug,
    categories = { "chemistry" },
    main_product = "",
    subgroup = "gp-item",
    order = "y",
    icon = "__zzz-GalacticProtocol__/graphics/icons/titanium-slag-processing.png",
    energy_required = 6,
    ingredients =
    {
      { type = "item",  name = "gp-titanium-slag", amount = 10 },
      { type = "fluid", name = "gp-helium-liquid",   amount = 5 },
    },
    results = {
      { type = "item",  name = "gp-titan-ore", amount = 3 },
      { type = "item",  name = "stone",        amount = 2 },
      { type = "fluid", name = "gp-helium",    amount = 5,  ignored_by_productivity = 5 },
    }
  },
  {
    name = "gp-titanium-foil",
    type = "recipe",
    enabled = lihop_debug,
    categories = { "crafting" },
    energy_required = 3,
    ingredients =
    {
      { type = "item", name = "gp-titanium-plate", amount = 2 },

    },
    results = {
      { type = "item", name = "gp-titanium-foil", amount = 6 },
    }
  },
  {
    name = "gp-titanium-hybride",
    type = "recipe",
    enabled = lihop_debug,
    categories = { "chemistry" },
    energy_required = 8,
    ingredients =
    {
      { type = "item",  name = "gp-titanium-plate", amount = 5 },
      { type = "fluid", name = "gp-hydrogen",       amount = 100 },

    },
    results = {
      { type = "item", name = "gp-titanium-hybride", amount = 5 },
    }
  },
  {
    name = "gp-titanium-hybride-cryo",
    type = "recipe",
    enabled = lihop_debug,
    categories = { "chemistry" },
    energy_required = 6,
    main_product = "",
    subgroup = "gp-item",
    order = "ff",
    icon = "__zzz-GalacticProtocol__/graphics/icons/titanium-hybride-cryo.png",
    ingredients =
    {
      { type = "item",  name = "gp-titanium-plate", amount = 5 },
      { type = "fluid", name = "gp-hydrogen-slush", amount = 10 },

    },
    results = {
      { type = "item",  name = "gp-titanium-hybride", amount = 10 },
      { type = "fluid", name = "gp-hydrogen",         amount = 5, ignored_by_productivity = 5 },
    }
  },
  {
    name = "gp-refractory-ceramic",
    type = "recipe",
    enabled = lihop_debug,
    categories = { "crafting-with-fluid" },
    energy_required = 6,
    main_product = "gp-refractory-ceramic",
    ingredients =
    {
      { type = "item",  name = "gp-titanium-slag",  amount = 3 },
      { type = "item",  name = "gp-crystal-dust",   amount = 2 },
      { type = "item",  name = "carbon",            amount = 1 },
      { type = "fluid", name = "fluoroketone-cold", amount = 10 },

    },
    results = {
      { type = "item",  name = "gp-refractory-ceramic", amount = 2 },
      { type = "fluid", name = "fluoroketone-hot",      amount = 10, ignored_by_productivity = 10 },
    }
  },
  {
    name = "gp-copper-clad-foil",
    type = "recipe",
    enabled = lihop_debug,
    categories = { "metallurgy" },
    energy_required = 8,
    ingredients =
    {
      { type = "item",  name = "gp-titanium-foil", amount = 8 },
      { type = "fluid", name = "molten-copper",    amount = 30 },

    },
    results = {
      { type = "item", name = "gp-copper-clad-foil", amount = 4 },
    }
  },
  {
    name = "gp-composite-panel",
    type = "recipe",
    enabled = lihop_debug,
    categories = { "crafting" },
    energy_required = 8,
    ingredients =
    {
      { type = "item", name = "carbon-fiber",     amount = 4 },
      { type = "item", name = "plastic-bar",      amount = 4 },
      { type = "item", name = "gp-titanium-foil", amount = 2 },
    },
    results = {
      { type = "item", name = "gp-composite-panel", amount = 2 },
    }
  },
  {
    name = "gp-dyson-structure",
    type = "recipe",
    enabled = lihop_debug,
    categories = { "metallurgy" },
    energy_required = 30,
    main_product = "gp-dyson-structure",
    ingredients =
    {
      { type = "item", name = "gp-titanium-truss",     amount = 4 },
      { type = "item", name = "gp-titanium-hybride",   amount = 4 },
      { type = "item", name = "tungsten-carbide",      amount = 2 },
      { type = "item", name = "low-density-structure", amount = 2 },
      { type = "item", name = "gp-refractory-ceramic", amount = 4 },
      { type = "item", name = "gp-composite-panel",    amount = 2 },
    },
    results = {
      { type = "item",  name = "gp-dyson-structure", amount = 1 },
      { type = "fluid", name = "gp-hydrogen",        amount = 25, ignored_by_productivity = 50 },
      { type = "item",  name = "gp-titanium-slag",   amount = 2 },
    }
  },
  {
    name = "gp-crystal-resin",
    type = "recipe",
    enabled = lihop_debug,
    categories = { "organic" },
    energy_required = 6,
    main_product = "gp-crystal-resin",
    ingredients =
    {
      { type = "item",  name = "gp-crystal-seed", amount = 1 },
      { type = "fluid", name = "ammonia",         amount = 20 },
    },
    results = {
      { type = "item",  name = "gp-crystal-dust",  amount = 1, ignored_by_productivity = 1 },
      { type = "fluid", name = "gp-crystal-resin", amount = 20 },
    }
  },
  {
    name = "gp-crystal-dust-compaction",
    type = "recipe",
    enabled = lihop_debug,
    categories = { "centrifuging" },
    energy_required = 5,
    main_product = "",
    subgroup = "gp-item",
    order = "ef",
    icon = "__zzz-GalacticProtocol__/graphics/icons/crystal-dust-compaction.png",
    ingredients =
    {
      { type = "item", name = "gp-crystal-dust", amount = 10 },

    },
    results = {
      { type = "item", name = "gp-crystal", amount = 2 },

    }
  },
  {
    name = "gp-crystal-seed-to-nutrients",
    type = "recipe",
    enabled = lihop_debug,
    categories = { "organic" },
    main_product="",
    icon="__zzz-GalacticProtocol__/graphics/icons/crystal-nutrient.png",
    energy_required = 3,
    subgroup="gp-item",
    order="da",
    ingredients =
    {
      { type = "item",  name = "gp-crystal-seed", amount = 1 },
      { type = "fluid", name = "sulfuric-acid",   amount = 10 },

    },
    results = {
      { type = "item", name = "nutrients", amount = 30 },
    }
  },
  {
    name = "gp-crystal-wafer",
    type = "recipe",
    enabled = lihop_debug,
    categories = { "electromagnetics" },
    energy_required = 10,
    main_product = "gp-crystal-wafer",
    ingredients =
    {
      { type = "item",  name = "gp-crystal",        amount = 3 },
      { type = "item",  name = "holmium-plate",     amount = 1 },
      { type = "fluid", name = "gp-helium-liquid",  amount = 10 },
      { type = "fluid", name = "fluoroketone-cold", amount = 5 },

    },
    results = {
      { type = "item",  name = "gp-crystal-wafer", amount = 2 },
      { type = "item",  name = "gp-crystal-dust",  amount = 1 },
      { type = "fluid", name = "gp-helium",   amount = 10, ignored_by_productivity = 10 },
      { type = "fluid", name = "fluoroketone-hot", amount = 5,  ignored_by_productivity = 5 },
    }
  },
  {
    name = "gp-crystal-lens",
    type = "recipe",
    enabled = lihop_debug,
    categories = { "crafting-with-fluid" },
    energy_required = 5,
    ingredients =
    {
      { type = "item",  name = "gp-doped-crystal", amount = 2 },
      { type = "fluid", name = "gp-crystal-resin", amount = 10 },
    },
    results = {
      { type = "item", name = "gp-crystal-lens", amount = 2 },
    }
  },
  {
    name = "gp-photon-lattice",
    type = "recipe",
    enabled = lihop_debug,
    categories = { "electromagnetics" },
    energy_required = 20,
    main_product = "gp-photon-lattice",
    ingredients =
    {
      { type = "item",  name = "gp-crystal-wafer", amount = 4 },
      { type = "item",  name = "gp-doped-crystal", amount = 2 },
      { type = "item",  name = "holmium-plate",    amount = 2 },
      { type = "item",  name = "superconductor",   amount = 1 },
      { type = "item",  name = "lithium-plate",    amount = 2 },
      { type = "fluid", name = "gp-helium-liquid", amount = 20 },
    },
    results = {
      { type = "item",  name = "gp-photon-lattice", amount = 1 },
      { type = "fluid", name = "gp-helium",    amount = 10, ignored_by_productivity = 10 },
    }
  },
  {
    name = "gp-radiator-fin",
    type = "recipe",
    enabled = lihop_debug,
    categories = { "electromagnetics" },
    energy_required = 6,
    ingredients =
    {
      { type = "item",  name = "gp-copper-clad-foil", amount = 6 },
      { type = "fluid", name = "gp-crystal-resin",    amount = 5 },
      { type = "fluid", name = "gp-hydrogen-slush",   amount = 10 },
    },
    results = {
      { type = "item", name = "gp-radiator-fin", amount = 2 },
      --{ type = "fluid", name = "gp-hyrogen",    amount = 10,ignored_by_productivity=10},
    }
  },
  {
    name = "gp-crystal-doping",
    type = "recipe",
    enabled = lihop_debug,
    categories = { "electromagnetics" },
    energy_required = 12,
    main_product = "",
    subgroup="gp-item",
    order="z",
    icon = "__zzz-GalacticProtocol__/graphics/icons/crystal-doping.png",
    ingredients =
    {
      { type = "item",  name = "gp-crystal",       amount = 4 },
      { type = "fluid", name = "holmium-solution", amount = 5 },
      { type = "fluid", name = "electrolyte",      amount = 10 },
    },
    results = {
      { type = "item",  name = "gp-doped-crystal", amount = 3 },
      { type = "fluid", name = "electrolyte",      amount = 5, ignored_by_productivity = 5 },
    }
  },
  {
    name = "gp-energy-absorber",
    type = "recipe",
    enabled = lihop_debug,
    categories = { "electromagnetics" },
    energy_required = 30,
    main_product = "gp-energy-absorber",
    ingredients =
    {
      { type = "item", name = "gp-photon-lattice", amount = 2 },
      { type = "item", name = "gp-radiator-fin",   amount = 3 },
      { type = "item", name = "gp-crystal-lens",   amount = 1 },
      { type = "item", name = "gp-titanium-foil",  amount = 4 },
      { type = "item", name = "gp-titanium-truss", amount = 2 },
      { type = "item", name = "gp-crystal-wafer",  amount = 2 },
      { type = "item", name = "supercapacitor",    amount = 1 },
      { type = "item", name = "quantum-processor", amount = 1 },

    },
    results = {
      { type = "item",  name = "gp-energy-absorber", amount = 3 },
      { type = "fluid", name = "gp-helium",     amount = 5, ignored_by_productivity = 5 },
    }
  },
  {
    name = "gp-plasma-pipe",
    type = "recipe",
    enabled = lihop_debug,
    categories = { "electromagnetics" },
    energy_required = 30,
    ingredients =
    {
      { type = "item", name = "gp-photon-lattice", amount = 2 },
      { type = "item", name = "gp-radiator-fin",   amount = 3 },
      { type = "item", name = "gp-crystal-lens",   amount = 1 },
      { type = "item", name = "gp-titanium-foil",  amount = 4 },
      { type = "item", name = "gp-titanium-truss", amount = 2 },
      { type = "item", name = "gp-crystal-wafer",  amount = 2 },
      { type = "item", name = "supercapacitor",    amount = 1 },
      { type = "item", name = "quantum-processor", amount = 1 },

    },
    results = {
      { type = "item",  name = "gp-plasma-pipe", amount = 1 },
    }
  },
  {
    name = "gp-plasma-tank",
    type = "recipe",
    enabled = lihop_debug,
    categories = { "electromagnetics" },
    energy_required = 30,
    ingredients =
    {
      { type = "item", name = "gp-photon-lattice", amount = 2 },
      { type = "item", name = "gp-radiator-fin",   amount = 3 },
      { type = "item", name = "gp-crystal-lens",   amount = 1 },
      { type = "item", name = "gp-titanium-foil",  amount = 4 },
      { type = "item", name = "gp-titanium-truss", amount = 2 },
      { type = "item", name = "gp-crystal-wafer",  amount = 2 },
      { type = "item", name = "supercapacitor",    amount = 1 },
      { type = "item", name = "quantum-processor", amount = 1 },

    },
    results = {
      { type = "item",  name = "gp-plasma-tank", amount = 1 },
    }
  },
   {
    name = "gp-plasma-thruster",
    type = "recipe",
    enabled = lihop_debug,
    categories = { "electromagnetics" },
    energy_required = 30,
    ingredients =
    {
      { type = "item", name = "gp-photon-lattice", amount = 2 },
      { type = "item", name = "gp-radiator-fin",   amount = 3 },
      { type = "item", name = "gp-crystal-lens",   amount = 1 },
      { type = "item", name = "gp-titanium-foil",  amount = 4 },
      { type = "item", name = "gp-titanium-truss", amount = 2 },
      { type = "item", name = "gp-crystal-wafer",  amount = 2 },
      { type = "item", name = "supercapacitor",    amount = 1 },
      { type = "item", name = "quantum-processor", amount = 1 },

    },
    results = {
      { type = "item",  name = "gp-plasma-thruster", amount = 1 },
    }
  },
  {
    name = "gp-oxygene-bottle-empty",
    type = "recipe",
    enabled = lihop_debug,
    categories = { "crafting" },
    energy_required = 30,
    ingredients =
    {
      { type = "item", name = "gp-photon-lattice", amount = 2 },
    },
    results = {
      { type = "item",  name = "gp-oxygene-bottle-empty", amount = 1 },
    }
  },
  {
    name = "gp-oxygene-bottle",
    type = "recipe",
    enabled = lihop_debug,
    categories = { "chemistry" },
    energy_required = 30,
    ingredients =
    {
      { type = "item", name = "gp-oxygene-bottle-empty", amount = 2 },
    },
    results = {
      { type = "item",  name = "gp-oxygene-bottle", amount = 1 },
    }
  },
  {
    name = "gp-fog-lens",
    type = "recipe",
    enabled = lihop_debug,
    categories = { "electromagnetics" },
    energy_required = 30,
    ingredients =
    {
      { type = "item", name = "gp-oxygene-bottle", amount = 2 },
    },
    results = {
      { type = "item",  name = "gp-fog-lens", amount = 1 },
    }
  },
  {
    name = "gp-radiation-shield",
    type = "recipe",
    enabled = lihop_debug,
    categories = { "crafting" },
    energy_required = 30,
    ingredients =
    {
      { type = "item", name = "gp-oxygene-bottle", amount = 2 },
    },
    results = {
      { type = "item",  name = "gp-radiation-shield", amount = 1 },
    }
  },
  {
    name = "gp-thermal-suit",
    type = "recipe",
    enabled = lihop_debug,
    categories = { "crafting" },
    energy_required = 30,
    ingredients =
    {
      { type = "item", name = "gp-oxygene-bottle", amount = 2 },
    },
    results = {
      { type = "item",  name = "gp-thermal-suit", amount = 1 },
    }
  },
  {
    name = "gp-respirator-equipment",
    type = "recipe",
    enabled = lihop_debug,
    categories = { "crafting" },
    energy_required = 30,
    ingredients =
    {
      { type = "item", name = "gp-oxygene-bottle", amount = 2 },
    },
    results = {
      { type = "item",  name = "gp-respirator-equipment", amount = 1 },
    }
  },
   {
    name = "gp-hydrogen-bomb",
    type = "recipe",
    enabled = lihop_debug,
    categories = { "crafting" },
    energy_required = 30,
    ingredients =
    {
      { type = "item", name = "gp-oxygene-bottle", amount = 2 },
    },
    results = {
      { type = "item",  name = "gp-hydrogen-bomb", amount = 1 },
    }
  },
  {
    name = "gp-crystal-soil",
    type = "recipe",
    enabled = lihop_debug,
    categories = { "crafting" },
    energy_required = 30,
    ingredients =
    {
      { type = "item", name = "gp-crystal-seed", amount = 2 },
      { type = "item", name = "gp-crystal", amount = 20 },
      { type = "item", name = "promethium-asteroid-chunk", amount = 10 },
      { type = "item", name = "landfill", amount = 10 },
    },
    results = {
      { type = "item",  name = "gp-crystal-soil", amount = 1 },
    }
  },
})
--------------------------------------------------------------------------------------------------------
-------------------------------------------- STAR FACTORY ----------------------------------------------
--------------------------------------------------------------------------------------------------------

data:extend({
  {
    name = "gp-star-factory-proxy",
    type = "recipe",
    enabled = lihop_debug,
    hidden=true,
    hidden_in_factoriopedia=true,
    hide_from_player_crafting = true,
    categories = { "crafting" },
    energy_required = 1,
    ingredients =
    {},
    results = {
      { type = "item",  name = "gp-star-factory-proxy", amount = 1 },
    }
  },
  {
    name = "gp-titanium-smelting",
    type = "recipe",
    enabled = lihop_debug,
    gp_star_factory_recipe = true,
    categories = { "star-factory-crafting" },
    energy_required = 1,
    main_product = "gp-titanium-plate",

    ingredients =
    {
      { type = "item", name = "gp-titan-ore", amount = 10 },
      { type = "item", name = "calcite",      amount = 5 },
    },
    results = {
      { type = "item", name = "gp-titanium-plate", amount = 5 },
      { type = "item", name = "gp-titanium-slag",  amount = 4 },
    }
  },
  {
    name = "gp-titanium-hydrogen-reduction",
    type = "recipe",
    enabled = lihop_debug,
    gp_star_factory_recipe = true,
    categories = { "star-factory-crafting" },
    energy_required = 1,
    main_product = "gp-titanium-plate",
    ingredients =
    {
      { type = "item", name = "gp-titan-ore",       amount = 10 },
      { type = "item", name = "calcite",            amount = 2 },
      { type = "item", name = "gp-hydrogen-barrel", amount = 1 },
    },
    results = {
      { type = "item", name = "gp-titanium-plate", amount = 8 },
      { type = "item", name = "gp-titanium-slag",  amount = 2 },
    }
  },
  {
    name = "gp-titanium-truss",
    type = "recipe",
    enabled = lihop_debug,
    gp_star_factory_recipe = true,
    categories = { "star-factory-crafting" },
    energy_required = 1,
    ingredients =
    {
      { type = "item", name = "gp-titanium-alloy", amount = 2 },
      { type = "item", name = "steel-plate",       amount = 2 },
    },
    results = {
      { type = "item", name = "gp-titanium-truss", amount = 3 },
    }
  },
  {
    name = "gp-titanium-alloy",
    type = "recipe",
    enabled = lihop_debug,
    gp_star_factory_recipe = true,
    categories = { "star-factory-crafting" },
    energy_required = 1,
    main_product = "gp-titanium-alloy",
    ingredients =
    {
      { type = "item", name = "gp-titanium-plate", amount = 4 },
      { type = "item", name = "tungsten-plate",    amount = 5 },
      { type = "item", name = "iron-plate",        amount = 20 },
    },
    results = {
      { type = "item", name = "gp-titanium-alloy", amount = 4 },
      { type = "item", name = "gp-titanium-slag",  amount = 2 },
    }
  },
  {
    name = "gp-dyson-part",
    type = "recipe",
    enabled = lihop_debug,
    gp_star_factory_recipe = true,
    categories = { "star-factory-crafting" },
    energy_required = 1,
    ingredients =
    {
      { type = "item", name = "gp-dyson-structure",        amount = 1 },
      { type = "item", name = "gp-energy-absorber",        amount = 2 },
      { type = "item", name = "space-platform-foundation", amount = 20 },
    },
    results = {
      { type = "item", name = "gp-dyson-part", amount = 2 },
    }
  },
})
