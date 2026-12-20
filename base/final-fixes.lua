data.raw.recipe["empty-gp-gazeous-field-barrel"].results = {
    { type = "fluid", name = "gp-gazeous-field", amount = 50 }
}
data.raw.recipe["gp-gazeous-field-barrel"] = nil
data.raw.item["gp-gazeous-field-barrel"].spoil_ticks = 2 * 60 * 60
gp_freezing_blacklist["gp-gazeous-field-barrel"] = true

--data.raw["space-location"]["space-location-unknown"]=nil
data.raw["space-location"]["solar-system-edge"] = nil
data.raw["space-location"]["shattered-planet"] = nil
data.raw["space-connection"]["aquilo-solar-system-edge"] = nil
data.raw["space-connection"]["solar-system-edge-shattered-planet"] = nil

data.raw["space-connection-distance-traveled-achievement"]["shattered-planet-1"] = nil
data.raw["space-connection-distance-traveled-achievement"]["shattered-planet-2"] = nil
data.raw["space-connection-distance-traveled-achievement"]["shattered-planet-3"] = nil

data.raw["technology"]["planet-discovery-solar-system-edge"] = nil
data.raw["technology"]["stellar-discovery-solar-system-edge"] = nil
data.raw["technology"]["planet-discovery-shattered-planet"] = nil

data.raw["technology"]["promethium-science-pack"] = nil
data.raw["technology"]["promethium-science-pack-gp"].research_trigger = {
    type = "scripted",
    trigger_description = { "star.promethium" }
}
data.raw["technology"]["promethium-science-pack-gp"].unit = nil

for type, _ in pairs(data.raw) do
    for name, proto in pairs(data.raw[type]) do
        if proto.surface_conditions then
            for name, value in pairs(proto.surface_conditions) do
                if ((value.min or 0) == (value.max or 0)) then
                    local value_t = value.min and value.min or value.max
                    value.min = value_t * 0.9
                    value.max = value_t * 1.1
                end
            end
        end
    end
end

table.insert(data.raw["equipment-grid"]["huge-equipment-grid"].equipment_categories, "gp-respirator")

data.raw.planet["aquilo"].custom_tooltip_fields = data.raw.planet["aquilo"].custom_tooltip_fields or {}
table.insert(data.raw.planet["aquilo"].custom_tooltip_fields, {
    name = { "star.hazard" },
    value = { "hazard.cold" }
})

table.insert(data.raw["technology"]["uranium-processing"].effects, {
    type = "unlock-recipe",
    recipe = "gp-radiation-shield"
})
table.insert(data.raw["technology"]["heating-tower"].effects, {
    type = "unlock-recipe",
    recipe = "gp-thermal-suit"
})

data.raw["space-platform-hub"]["space-platform-hub"].is_military_target=false