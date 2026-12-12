data:extend({
  {
    type = "bool-setting",
    name = "gp-universe-font",
    setting_type = "startup",
    default_value = true,
    order = "a",
    --localised_name = {"mod-setting-name.galaxy-background-enabled"},
    --localised_description = {"mod-setting-description.galaxy-background-enabled"}
  },
  {
    type = "int-setting",
    name = "gp-universe-seed",
    setting_type = "startup",
    minimum_value = 1,
    default_value = 42,
    order = "b",
    --localised_name = {"mod-setting-name.galaxy-background-enabled"},
    --localised_description = {"mod-setting-description.galaxy-background-enabled"}
  },
   {
    type = "int-setting",
    name = "gp-universe-min-system",
    setting_type = "startup",
    minimum_value = 5,
    default_value = 15,
    order = "c",
    --localised_name = {"mod-setting-name.galaxy-background-enabled"},
    --localised_description = {"mod-setting-description.galaxy-background-enabled"}
  },
  {
    type = "int-setting",
    name = "gp-universe-max-system",
    setting_type = "startup",
    minimum_value = 5,
    default_value = 25,
    order = "d",
    --localised_name = {"mod-setting-name.galaxy-background-enabled"},
    --localised_description = {"mod-setting-description.galaxy-background-enabled"}
  },
  {
    type = "int-setting",
    name = "gp-universe-min-planet",
    setting_type = "startup",
    minimum_value = 1,
    default_value = 2,
    order = "e",
    --localised_name = {"mod-setting-name.galaxy-background-enabled"},
    --localised_description = {"mod-setting-description.galaxy-background-enabled"}
  },
  {
    type = "int-setting",
    name = "gp-universe-max-planet",
    setting_type = "startup",
    minimum_value = 1,
    default_value = 8,
    order = "f",
    --localised_name = {"mod-setting-name.galaxy-background-enabled"},
    --localised_description = {"mod-setting-description.galaxy-background-enabled"}
  },
})