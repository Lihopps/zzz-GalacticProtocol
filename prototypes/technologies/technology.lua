data:extend({
  {
    name = "gp-satellite", --gp-disco
    type = "technology",
    icon = "__zzz-GalacticProtocol__/graphics/technology/gp-disco.png",
    icon_size = 256,
    essential = true,
    effects =
    {
      {
        type = "unlock-recipe",
        recipe = "gp-satellite-disco"
      },
    },
    prerequisites = { "space-science-pack" },
    unit =
    {
      count = 500,
      ingredients =
      {
        { "automation-science-pack", 1 },
        { "logistic-science-pack",   1 },
        { "chemical-science-pack",   1 },
        { "space-science-pack",      1 }
      },
      time = 60
    }
  },
  {
    name = "gp-platform-silo", --gp-disco
    type = "technology",
    icon = "__zzz-GalacticProtocol__/graphics/technology/platform-silo.png",
    icon_size = 256,
    essential = true,
    effects =
    {
      {
        type = "unlock-recipe",
        recipe = "gp-platform-rocket-silo"
      },
      {
        type = "unlock-recipe",
        recipe = "gp-respirator-equipment"
      },
      {
        type = "unlock-recipe",
        recipe = "gp-oxygene-bottle-empty"
      },
      {
        type = "unlock-recipe",
        recipe = "gp-oxygene-bottle"
      },
    },
    prerequisites = { "space-science-pack", "quantum-processor" },
    unit =
    {
      count = 3000,
      ingredients =
      {
        { "automation-science-pack", 1 },
        { "logistic-science-pack",   1 },
        { "chemical-science-pack",   1 },
        { "space-science-pack",      1 },
        { "cryogenic-science-pack",  1 }
      },
      time = 60
    }
  },
  {
    name = "gp-gazeous-harvesting-1",
    type = "technology",

    icon = "__zzz-GalacticProtocol__/graphics/technology/gp-satellite-harvester.png",
    icon_size = 256,
    effects =
    {
      {
        type = "unlock-recipe",
        recipe = "gp-satellite-gas"
      },
      {
        type = "unlock-recipe",
        recipe = "gp-gazeous-field-processing"
      },
      {
        type = "unlock-recipe",
        recipe = "empty-gp-gazeous-field-barrel"
      },
    },
    prerequisites = { "space-platform-thruster" },
    research_trigger = {
      type = "scripted",
      trigger_description = { "star.harvesting" }
    }
  },
  {
    name = "gp-gazeous-harvesting-2",
    type = "technology",

    icon = "__zzz-GalacticProtocol__/graphics/technology/gp-harvester-l.png",
    icon_size = 256,
    effects =
    {
      {
        type = "unlock-recipe",
        recipe = "gp-harvester"
      },
      {
        type = "unlock-recipe",
        recipe = "gp-gazeous-field-advanced-processing"
      },
    },
    prerequisites = { "gp-gazeous-harvesting-1" },
    research_trigger = {
      type = "scripted",
      trigger_description = "une super descriot"
    }
  },
  {
    name = "gp-titanium-raffinage",
    type = "technology",

    icon = "__zzz-GalacticProtocol__/graphics/technology/gp-titanium-raffinage.png",
    icon_size = 256,
    effects =
    {
      {
        type = "nothing",
        effect_description = {"technology-description.gp-titanium-raffinage-effect"},
      }
    },
    prerequisites = { "space-platform-thruster" },
    research_trigger = {
      type = "mine-entity",
      entities = { "gp-titan-ore" }
    }
  },
  {
    name = "gp-crystal",
    type = "technology",

    icon = "__zzz-GalacticProtocol__/graphics/technology/crystal-seed.png",
    icon_size = 256,
    effects =
    {
      {
        type = "unlock-recipe",
        recipe = "gp-crystal-seed"
      },
    },
    prerequisites = { "agriculture", "space-platform-thruster" },
    research_trigger = {
      type = "mine-entity",
      entities = { "gp-crystal-tree" }
    }
  },
  {
    name = "gp-freezing",
    type = "technology",

    icon = "__zzz-GalacticProtocol__/graphics/technology/gp-freezing.png",
    icon_size = 256,
    effects =
    {
    },
    prerequisites = { "cryogenic-plant", "gp-helium-liquefaction" },
    unit =
    {
      count = 5000,
      ingredients =
      {
        { "automation-science-pack",   1 },
        { "logistic-science-pack",     1 },
        { "chemical-science-pack",     1 },
        { "military-science-pack",     1 },
        { "utility-science-pack",      1 },
        { "space-science-pack",        1 },
        { "agricultural-science-pack", 1 },
        { "cryogenic-science-pack",    1 }
      },
      time = 60
    }
  },
  {
    type = "technology",
    name = "gp-space-limit",
    upgrade = true,
    max_level = 9,
    show_levels_info = true,
    icons = util.technology_icon_constant_recipe_productivity(
    "__zzz-GalacticProtocol__/graphics/technology/gp-orbital-elevator.png"),
    icon_size = 256,
    effects = {
      { type = "nothing", effect_description = { "technology-effect.space-limit" } },
    },
    prerequisites = { "gp-space-elevator" },
    unit = {
      count_formula = "L*100000",
      time = 60,
      ingredients =
      {
        { "automation-science-pack", 1 },
        { "logistic-science-pack",   1 },
        { "chemical-science-pack",   1 },
        { "production-science-pack", 1 },
        { "utility-science-pack",    1 },
        { "space-science-pack",      1 }
      },
    },
  },
  {
    type = "technology",
    name = "gp-space-elevator",
    icon = "__zzz-GalacticProtocol__/graphics/technology/gp-orbital-elevator.png",
    icon_size = 256,
    effects = {
      {
        type = "unlock-recipe",
        recipe = "gp-orbital-elevator"
      },
      {
        type = "unlock-recipe",
        recipe = "gp-orbital-elevator-part"
      },
    },
    prerequisites = { "explosives", "military-2" },
    unit = {
      count = 10000,
      time = 60,
      ingredients =
      {
        { "automation-science-pack", 5 },
        { "logistic-science-pack",   5 },
        { "chemical-science-pack",   5 },
        { "production-science-pack", 5 },
        { "utility-science-pack",    5 },
        { "space-science-pack",      5 }
      },
    },
  },
  {
    name = "gp-advanced-oil-processing",
    type = "technology",

    icon = "__zzz-GalacticProtocol__/graphics/technology/advanced-oil-processing.png",
    icon_size = 256,
    effects =
    {
      {
        type = "unlock-recipe",
        recipe = "gp-advanced-oil-processing"
      },
    },
    order = "a",
    prerequisites = { "gp-gazeous-harvesting-1", "advanced-oil-processing" },
    unit =
    {
      count = 5000,
      ingredients =
      {
        { "automation-science-pack",  1 },
        { "logistic-science-pack",    1 },
        { "chemical-science-pack",    1 },
        { "military-science-pack",    1 },
        { "utility-science-pack",     1 },
        { "space-science-pack",       1 },
        { "metallurgic-science-pack", 1 },
        { "cryogenic-science-pack",   1 }
      },
      time = 60
    }
  },
  {
    name = "gp-heavy-oil-cracking",
    type = "technology",

    icon = "__zzz-GalacticProtocol__/graphics/technology/heavy-oil-cracking.png",
    icon_size = 256,
    effects =
    {
      {
        type = "unlock-recipe",
        recipe = "gp-heavy-oil-cracking"
      },
    },
    order = "b",
    prerequisites = { "gp-gazeous-harvesting-1", "advanced-oil-processing" },
    unit =
    {
      count = 4500,
      ingredients =
      {
        { "automation-science-pack",  1 },
        { "logistic-science-pack",    1 },
        { "chemical-science-pack",    1 },
        { "military-science-pack",    1 },
        { "utility-science-pack",     1 },
        { "space-science-pack",       1 },
        { "metallurgic-science-pack", 1 },
        { "cryogenic-science-pack",   1 }
      },
      time = 60
    }
  },
  {
    name = "gp-light-oil-cracking",
    type = "technology",

    icon = "__zzz-GalacticProtocol__/graphics/technology/light-oil-cracking.png",
    icon_size = 256,
    effects =
    {
      {
        type = "unlock-recipe",
        recipe = "gp-light-oil-cracking"
      },
    },
    order = "c",
    prerequisites = { "gp-gazeous-harvesting-1", "advanced-oil-processing" },
    unit =
    {
      count = 4500,
      ingredients =
      {
        { "automation-science-pack",  1 },
        { "logistic-science-pack",    1 },
        { "chemical-science-pack",    1 },
        { "military-science-pack",    1 },
        { "utility-science-pack",     1 },
        { "space-science-pack",       1 },
        { "metallurgic-science-pack", 1 },
        { "cryogenic-science-pack",   1 }
      },
      time = 60
    }
  },
  {
    name = "gp-helium-liquefaction",
    type = "technology",

    icon = "__zzz-GalacticProtocol__/graphics/technology/helium-liquefaction.png",
    icon_size = 256,
    effects =
    {
      {
        type = "unlock-recipe",
        recipe = "gp-helium-liquefaction"
      },
    },
    prerequisites = { "gp-gazeous-harvesting-1", "cryogenic-plant" },
    unit =
    {
      count = 4500,
      ingredients =
      {
        { "automation-science-pack",  1 },
        { "logistic-science-pack",    1 },
        { "chemical-science-pack",    1 },
        { "military-science-pack",    1 },
        { "utility-science-pack",     1 },
        { "space-science-pack",       1 },
        { "metallurgic-science-pack", 1 },
        { "cryogenic-science-pack",   1 }
      },
      time = 60
    }
  },
  {
    name = "gp-hydrogen-slush",
    type = "technology",

    icon = "__zzz-GalacticProtocol__/graphics/technology/hydogen-slush.png",
    icon_size = 256,
    effects =
    {
      {
        type = "unlock-recipe",
        recipe = "gp-hydrogen-slush"
      },
    },
    prerequisites = { "gp-helium-liquefaction", "cryogenic-plant" },
    unit =
    {
      count = 7000,
      ingredients =
      {
        { "automation-science-pack",  1 },
        { "logistic-science-pack",    1 },
        { "chemical-science-pack",    1 },
        { "military-science-pack",    1 },
        { "utility-science-pack",     1 },
        { "space-science-pack",       1 },
        { "metallurgic-science-pack", 1 },
        { "cryogenic-science-pack",   1 }
      },
      time = 60
    }
  },
  {
    name = "gp-ammonia-cracking",
    type = "technology",

    icon = "__zzz-GalacticProtocol__/graphics/technology/ammonia-cracking.png",
    icon_size = 256,
    effects =
    {
      {
        type = "unlock-recipe",
        recipe = "gp-ammonia-cracking"
      },
    },
    prerequisites = { "gp-helium-liquefaction", "cryogenic-plant" },
    unit =
    {
      count = 7000,
      ingredients =
      {
        { "automation-science-pack",  1 },
        { "logistic-science-pack",    1 },
        { "chemical-science-pack",    1 },
        { "military-science-pack",    1 },
        { "utility-science-pack",     1 },
        { "space-science-pack",       1 },
        { "metallurgic-science-pack", 1 },
        { "cryogenic-science-pack",   1 }
      },
      time = 60
    }
  },
  {
    name = "gp-fluoroketone-recooling",
    type = "technology",

    icon = "__zzz-GalacticProtocol__/graphics/technology/fluoroketone-recooling.png",
    icon_size = 256,
    effects =
    {
      {
        type = "unlock-recipe",
        recipe = "gp-fluoroketone-recooling"
      },
    },
    prerequisites = { "cryogenic-plant", "gp-helium-liquefaction" },
    unit =
    {
      count = 7000,
      ingredients =
      {
        { "automation-science-pack",  1 },
        { "logistic-science-pack",    1 },
        { "chemical-science-pack",    1 },
        { "military-science-pack",    1 },
        { "utility-science-pack",     1 },
        { "space-science-pack",       1 },
        { "metallurgic-science-pack", 1 },
        { "cryogenic-science-pack",   1 }
      },
      time = 60
    }
  },
  {
    name = "gp-star-factory-1",
    type = "technology",

    icon = "__zzz-GalacticProtocol__/graphics/technology/star-factory.png",
    icon_size = 256,
    effects =
    {
      {
        type = "unlock-recipe",
        recipe = "gp-star-factory-proxy"
      },
      {
        type = "unlock-recipe",
        recipe = "gp-titanium-smelting"
      },
      {
        type = "unlock-recipe",
        recipe = "gp-titanium-alloy"
      },
    },

    prerequisites = { "space-platform-thruster", "gp-titanium-raffinage" },
    research_trigger = { type = "scripted", trigger_description = "la suepr description" }

  },
  {
    name = "gp-star-factory-2",
    type = "technology",

    icon = "__zzz-GalacticProtocol__/graphics/technology/star-factory-2.png",
    icon_size = 256,
    effects =
    {
      {
        type = "unlock-recipe",
        recipe = "gp-titanium-hydrogen-reduction"
      },
      {
        type = "unlock-recipe",
        recipe = "gp-titanium-truss"
      },
      {
        type = "unlock-recipe",
        recipe = "gp-titanium-alloy"
      },
    },

    prerequisites = { "gp-star-factory-1" },
    unit =
    {
      count = 8000,
      ingredients =
      {
        { "automation-science-pack",  1 },
        { "logistic-science-pack",    1 },
        { "chemical-science-pack",    1 },
        { "utility-science-pack",     1 },
        { "space-science-pack",       10 },
        { "metallurgic-science-pack", 10 },
      },
      time = 120
    }
  },
  {
    name = "gp-dyson-part",
    type = "technology",

    icon = "__zzz-GalacticProtocol__/graphics/technology/gp-dyson-sphere-realisation.png",
    icon_size = 256,
    effects =
    {
      {
        type = "unlock-recipe",
        recipe = "gp-dyson-structure"
      },
      {
        type = "unlock-recipe",
        recipe = "gp-energy-absorber"
      },
      {
        type = "unlock-recipe",
        recipe = "gp-dyson-part"
      },
    },

    prerequisites = { "gp-star-factory-2" },
    unit =
    {
      count = 10000,
      ingredients =
      {
        { "automation-science-pack",  10 },
        { "logistic-science-pack",    10 },
        { "chemical-science-pack",    10 },
        { "utility-science-pack",     10 },
        { "space-science-pack",       10 },
        { "metallurgic-science-pack", 10 },
      },
      time = 150
    }
  },
  {
    name = "gp-titanium-slag-processing",
    type = "technology",

    icon = "__zzz-GalacticProtocol__/graphics/technology/titanium-slag-processing.png",
    icon_size = 256,
    effects =
    {
      {
        type = "unlock-recipe",
        recipe = "gp-titanium-slag-processing"
      },
    },

    prerequisites = { "gp-star-factory-1" },
    unit =
    {
      count = 10000,
      ingredients =
      {
        { "automation-science-pack",  1 },
        { "logistic-science-pack",    1 },
        { "chemical-science-pack",    1 },
        { "utility-science-pack",     1 },
        { "space-science-pack",       1 },
        { "metallurgic-science-pack", 1 },
      },
      time = 60
    }
  },
  {
    name = "gp-titanium-processing-1",
    type = "technology",

    icon = "__zzz-GalacticProtocol__/graphics/technology/titanium-processing-1.png",
    icon_size = 256,
    effects =
    {
      {
        type = "unlock-recipe",
        recipe = "gp-titanium-foil"
      },
      {
        type = "unlock-recipe",
        recipe = "gp-titanium-hybride"
      },
    },

    prerequisites = { "gp-star-factory-1" },
    unit =
    {
      count = 5000,
      ingredients =
      {
        { "automation-science-pack",  1 },
        { "logistic-science-pack",    1 },
        { "chemical-science-pack",    1 },
        { "utility-science-pack",     1 },
        { "space-science-pack",       1 },
        { "metallurgic-science-pack", 1 },
      },
      time = 60
    }
  },
  {
    name = "gp-titanium-hybride-cryo",
    type = "technology",

    icon = "__zzz-GalacticProtocol__/graphics/technology/titanium-hybride-cryo.png",
    icon_size = 256,
    effects =
    {
      {
        type = "unlock-recipe",
        recipe = "gp-titanium-hybride-cryo"
      },
    },

    prerequisites = { "gp-titanium-processing-1", "gp-hydrogen-slush" },
    unit =
    {
      count = 5000,
      ingredients =
      {
        { "automation-science-pack",  1 },
        { "logistic-science-pack",    1 },
        { "chemical-science-pack",    1 },
        { "utility-science-pack",     1 },
        { "space-science-pack",       1 },
        { "metallurgic-science-pack", 1 },
      },
      time = 60
    }
  },
  {
    name = "gp-titanium-processing-2",
    type = "technology",

    icon = "__zzz-GalacticProtocol__/graphics/technology/titanium-processing-2.png",
    icon_size = 256,
    effects =
    {
      {
        type = "unlock-recipe",
        recipe = "gp-copper-clad-foil"
      },
      {
        type = "unlock-recipe",
        recipe = "gp-composite-panel"
      },
      {
        type = "unlock-recipe",
        recipe = "gp-refractory-ceramic"
      },
    },

    prerequisites = { "gp-titanium-processing-1" },
    unit =
    {
      count = 5000,
      ingredients =
      {
        { "automation-science-pack",  1 },
        { "logistic-science-pack",    1 },
        { "chemical-science-pack",    1 },
        { "utility-science-pack",     1 },
        { "space-science-pack",       1 },
        { "metallurgic-science-pack", 1 },
      },
      time = 60
    }
  },
  {
    name = "gp-crystal-processing",
    type = "technology",

    icon = "__zzz-GalacticProtocol__/graphics/technology/crystal-processing.png",
    icon_size = 256,
    effects =
    {
      {
        type = "unlock-recipe",
        recipe = "gp-crystal-resin"
      },
      {
        type = "unlock-recipe",
        recipe = "gp-crystal-seed-to-nutrients"
      },
      {
        type = "unlock-recipe",
        recipe = "gp-crystal-dust-compaction"
      },
    },

    prerequisites = { "gp-crystal", "electromagnetic-plant" },
    unit =
    {
      count = 5000,
      ingredients =
      {
        { "automation-science-pack",      1 },
        { "logistic-science-pack",        1 },
        { "chemical-science-pack",        1 },
        { "utility-science-pack",         1 },
        { "space-science-pack",           1 },
        { "agricultural-science-pack",    1 },
        { "electromagnetic-science-pack", 1 },
      },
      time = 60
    }
  },
  {
    name = "gp-advanced-crystal-processing-1",
    type = "technology",

    icon = "__zzz-GalacticProtocol__/graphics/technology/advanced-crystal-processing-1.png",
    icon_size = 256,
    effects =
    {
      {
        type = "unlock-recipe",
        recipe = "gp-crystal-wafer"
      },
      {
        type = "unlock-recipe",
        recipe = "gp-crystal-lens"
      },
      {
        type = "unlock-recipe",
        recipe = "gp-crystal-doping"
      },
    },

    prerequisites = { "gp-crystal-processing" },
    unit =
    {
      count = 5000,
      ingredients =
      {
        { "automation-science-pack",      1 },
        { "logistic-science-pack",        1 },
        { "chemical-science-pack",        1 },
        { "utility-science-pack",         1 },
        { "space-science-pack",           1 },
        { "agricultural-science-pack",    1 },
        { "electromagnetic-science-pack", 1 },
      },
      time = 60
    }
  },
  {
    name = "gp-advanced-crystal-processing-2",
    type = "technology",

    icon = "__zzz-GalacticProtocol__/graphics/technology/advanced-crystal-processing-2.png",
    icon_size = 256,
    effects =
    {
      {
        type = "unlock-recipe",
        recipe = "gp-photon-lattice"
      },
      {
        type = "unlock-recipe",
        recipe = "gp-radiator-fin"
      },
    },

    prerequisites = { "gp-advanced-crystal-processing-1" },
    unit =
    {
      count = 5000,
      ingredients =
      {
        { "automation-science-pack",      1 },
        { "logistic-science-pack",        1 },
        { "chemical-science-pack",        1 },
        { "utility-science-pack",         1 },
        { "space-science-pack",           1 },
        { "agricultural-science-pack",    1 },
        { "electromagnetic-science-pack", 1 },
      },
      time = 60
    }
  },
  {
    name = "gp-plasma-exploitation",
    type = "technology",

    icon = "__zzz-GalacticProtocol__/graphics/technology/lihop-harvester-h.png",
    icon_size = 256,
    effects =
    {
      {
        type = "unlock-recipe",
        recipe = "gp-plasma-pipe"
      },
      {
        type = "unlock-recipe",
        recipe = "gp-plasma-tank"
      },
      {
        type = "unlock-recipe",
        recipe = "gp-plasma-thruster"
      },
    },

    prerequisites = { "gp-advanced-crystal-processing-1", "gp-gazeous-harvesting-2" },
    unit =
    {
      count = 5000,
      ingredients =
      {
        { "automation-science-pack",      1 },
        { "logistic-science-pack",        1 },
        { "chemical-science-pack",        1 },
        { "utility-science-pack",         1 },
        { "space-science-pack",           1 },
        { "agricultural-science-pack",    1 },
        { "electromagnetic-science-pack", 1 },
      },
      time = 60
    }
  },
   {
    name = "gp-hydrogen-bomb",
    type = "technology",

    icon = "__zzz-GalacticProtocol__/graphics/technology/hydrogen-bomb.png",
    icon_size = 256,
    effects =
    {
      {
        type = "unlock-recipe",
        recipe = "gp-hydrogen-bomb"
      },
    },

    prerequisites = { "gp-star-factory-2" },
    unit =
    {
      count = 5000,
      ingredients =
      {
        { "automation-science-pack",      1 },
        { "logistic-science-pack",        1 },
        { "chemical-science-pack",        1 },
        { "utility-science-pack",         1 },
        { "space-science-pack",           1 },
        { "agricultural-science-pack",    1 },
        { "electromagnetic-science-pack", 1 },
      },
      time = 60
    }
  },
  {
    name = "gp-crystal-soil",
    type = "technology",

    icon = "__zzz-GalacticProtocol__/graphics/technology/crystal-soil.png",
    icon_size = 256,
    effects =
    {
      {
        type = "unlock-recipe",
        recipe = "gp-crystal-soil"
      },
    },

    prerequisites = { "gp-crystal-processing","promethium-science-pack-gp" },
    unit =
    {
      count = 1000,
      ingredients =
      {
        { "automation-science-pack",      1 },
        { "logistic-science-pack",        1 },
        { "chemical-science-pack",        1 },
        { "utility-science-pack",         1 },
        { "space-science-pack",           1 },
        { "agricultural-science-pack",    1 },
        { "promethium-science-pack",      1 },
      },
      time = 60
    }
  },
})
