


local effects={}
for name,sp in pairs(data.raw["space-location"]) do
    table.insert(effects,{
        type = "unlock-space-location",
        space_location = name,
        use_icon_overlay_constant = true
      })

end
for name,sp in pairs(data.raw["planet"]) do
    table.insert(effects,{
        type = "unlock-space-location",
        space_location = name,
        use_icon_overlay_constant = true
      })

end

data:extend({
  {
    type = "technology",
    name = "planet-discovery-gptotal",
    icons = util.technology_icon_constant_planet("__space-age__/graphics/technology/vulcanus.png"),
    icon_size = 256,
    essential = true,
    effects =effects,
    prerequisites = {"space-platform-thruster"},
    unit =
    {
      count = 10,
      ingredients =
      {
        {"automation-science-pack", 1},
      },
      time = 60
    }
  },
})