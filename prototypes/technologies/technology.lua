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
        type = "unlock-recipe",
        recipe = "gp-harvester"
      },
    },
    prerequisites = { "gp-gazeous-harvesting-1" },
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
    prerequisites = { "agriculture", "gp-gazeous-harvesting-1" },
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
    prerequisites = { "cryogenic-plant", "gp-gazeous-harvesting-1" },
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
    icons = util.technology_icon_constant_recipe_productivity("__zzz-GalacticProtocol__/graphics/technology/gp-orbital-elevator.png"),
    icon_size = 256,
    effects = {
      { type = "nothing", effect_description = { "technology-effect.space-limit" } },
    },
    prerequisites = { "explosives", "military-2" },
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
    name = "gp-dyson-building",
    icon = "__zzz-GalacticProtocol__/graphics/technology/gp-dyson-sphere-realisation.png",
    icon_size = 256,
    effects = {
      { type = "nothing", effect_description = { "technology-effect.victory" },icon = "__base__/graphics/icons/signal/signal-star.png", },
    },
    prerequisites = { "explosives", "military-2" },
    research_trigger={type="scripted"}
  },
})
