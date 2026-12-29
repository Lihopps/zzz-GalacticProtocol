local item_sounds = require("__base__.prototypes.item_sounds")
local item_tints = require("__base__.prototypes.item-tints")
local sounds = require("__base__.prototypes.entity.sounds")
data:extend({
  {
    type = "sprite",
    name = "gp-hazard-fog-overlay",
    filename = "__zzz-GalacticProtocol__/graphics/terrain/gp-hazard-fog-overlay.png",
    width = 1024,
    height = 1024,
    flags = { "no-crop" },
  },
  {
    type = "virtual-signal",
    name = "signal-hazard-no-oxygen",
    icon = "__zzz-GalacticProtocol__/graphics/icons/signal-no-oxygen.png",
    icon_size = 64,
    subgroup = "virtual-signal",
    order = "z[hazard]-a[no-oxygen]",
  },
  {
    type = "virtual-signal",
    name = "signal-hazard-fog",
    icon = "__zzz-GalacticProtocol__/graphics/icons/signal-fog.png",
    icon_size = 64,
    subgroup = "virtual-signal",
    order = "z[hazard]-b[fog]",
  },
   {
    type = "virtual-signal",
    name = "signal-orbit-hop",
    icon = "__zzz-GalacticProtocol__/graphics/icons/signal-orbit-hop.png",
    icon_size = 64,
    subgroup = "virtual-signal",
    order = "z[orbit-hop]",
  },
  {
    type = "virtual-signal",
    name = "signal-gp-on-land",
    icon = "__zzz-GalacticProtocol__/graphics/icons/on-land.png",
    icon_size = 64,
    subgroup = "virtual-signal",
    order = "z[orbit-hop]-a[on-land]",
  },
  {
    type = "virtual-signal",
    name = "signal-gp-on-space",
    icon = "__zzz-GalacticProtocol__/graphics/icons/on-space.png",
    icon_size = 64,
    subgroup = "virtual-signal",
    order = "z[orbit-hop]-a[on-space]",
  },
})

data:extend({
  {
    type = "item",
    name = "gp-platform-rocket-silo",
    icon = "__base__/graphics/icons/rocket-silo.png",
    subgroup = "space-interactors",
    order = "a[rocket-silo]-a[platform-rocket-silo]",
    inventory_move_sound = item_sounds.mechanical_large_inventory_move,
    pick_sound = item_sounds.mechanical_large_inventory_pickup,
    drop_sound = item_sounds.mechanical_large_inventory_move,
    place_result = "gp-platform-rocket-silo",
    weight = 5 * tons,
    stack_size = 1
  },
  {
    type = "item",
    name = "gp-satellite-disco",
    icon = "__base__/graphics/icons/satellite.png",
    subgroup = "space-related",
    order = "d[rocket-parts]-e[satellite]",
    inventory_move_sound = item_sounds.mechanical_inventory_move,
    pick_sound = item_sounds.mechanical_inventory_pickup,
    drop_sound = item_sounds.mechanical_inventory_move,
    stack_size = 1,
    weight = 1 * tons,
    --rocket_launch_products = {{type = "item", name = "space-science-pack", amount = 1000}},
    send_to_orbit_mode = "automated"
  },
  {
    type = "item",
    name = "gp-satellite-gas",
    icon = "__zzz-GalacticProtocol__/graphics/icons/gp-satellite-gas.png",
    subgroup = "space-related",
    order = "d[rocket-parts]-e[satellite]",
    inventory_move_sound = item_sounds.mechanical_inventory_move,
    pick_sound = item_sounds.mechanical_inventory_pickup,
    drop_sound = item_sounds.mechanical_inventory_move,
    stack_size = 1,
    weight = 1 * tons,
    rocket_launch_products = {{type = "item", name = "gp-gazeous-field-barrel", amount = 10}},
    send_to_orbit_mode = "automated"
},
{
  type="item",
  name="gp-titanium-plate",
  icon="__zzz-GalacticProtocol__/graphics/icons/gp-titanium-bar.png",
  icon_size=64,
  subgroup="gp-item",
  order="z",
  stack_size=100
},
{
  type="item",
  name="gp-titanium-slag",
  icon = "__zzz-GalacticProtocol__/graphics/icons/gp-titanium-slag.png",
        pictures =
        {
            {size = 64, filename = "__zzz-GalacticProtocol__/graphics/icons/gp-titanium-slag-1.png", scale = 0.5, mipmap_count = 4},
            {size = 64, filename = "__zzz-GalacticProtocol__/graphics/icons/gp-titanium-slag-2.png", scale = 0.5, mipmap_count = 4},
       },
  icon_size=64,
  subgroup="gp-item",
  order="z",
  stack_size=100
},
{
  type="item",
  name="gp-titanium-foil",
   icon = "__zzz-GalacticProtocol__/graphics/icons/gp-titanium-foil.png",
  icon_size=64,
  subgroup="gp-item",
  order="z",
  stack_size=100
},
{
  type="item",
  name="gp-titanium-truss",
  icon="__zzz-GalacticProtocol__/graphics/icons/gp-titanium-truss.png",
  icon_size=64,
  subgroup="gp-item",
  order="z",
  stack_size=100
},
{
  type="item",
  name="gp-titanium-hybride",
  icon="__zzz-GalacticProtocol__/graphics/icons/gp-titanium-hybride.png",
  icon_size=64,
  subgroup="gp-item",
  order="z",
  stack_size=100
},
{
  type="item",
  name="gp-refractory-ceramic",
  icon="__zzz-GalacticProtocol__/graphics/icons/gp-refractory-ceramic.png",
  icon_size=64,
  subgroup="gp-item",
  order="z",
  stack_size=100
},
{
  type="item",
  name="gp-titanium-alloy",
  icon="__zzz-GalacticProtocol__/graphics/icons/gp-titanium-alloy.png",
  icon_size=64,
  subgroup="gp-item",
  order="z",
  stack_size=100
},
{
  type="item",
  name="gp-copper-clad-foil",
  icon="__zzz-GalacticProtocol__/graphics/icons/gp-copper-clad-foil.png",
  icon_size=64,
  subgroup="gp-item",
  order="z",
  stack_size=100
},
{
  type="item",
  name="gp-composite-panel",
  icon="__zzz-GalacticProtocol__/graphics/icons/gp-composite-panel.png",
  icon_size=64,
  subgroup="gp-item",
  order="z",
  stack_size=100
},
{
    type = "item",
    name = "gp-crystal",
    subgroup = "gp-item",
    order="aa",
    icon = "__zzz-GalacticProtocol__/graphics/icons/crystal-2.png",
    pictures =
    {
      {size = 64, filename = "__zzz-GalacticProtocol__/graphics/icons/crystal-1.png", scale = 0.5, mipmap_count = 4},
      {size = 64, filename = "__zzz-GalacticProtocol__/graphics/icons/crystal-2.png", scale = 0.5, mipmap_count = 4},
      {size = 64, filename = "__zzz-GalacticProtocol__/graphics/icons/crystal-3.png", scale = 0.5, mipmap_count = 4},
      {size = 64, filename = "__zzz-GalacticProtocol__/graphics/icons/crystal-4.png", scale = 0.5, mipmap_count = 4}
    },
    color_hint = { text = "I" },
    inventory_move_sound = item_sounds.resource_inventory_move,
    pick_sound = item_sounds.resource_inventory_pickup,
    drop_sound = item_sounds.resource_inventory_move,
    stack_size = 50,
    weight = 2 * kg,
  },
  {
    type = "item",
    name = "gp-crystal-seed",
    subgroup = "gp-item",
    order="c",
    icon = "__zzz-GalacticProtocol__/graphics/icons/crystal-seed.png",
    color_hint = { text = "I" },
    plant_result = "gp-crystal-tree",
    place_result = "gp-crystal-tree",
    inventory_move_sound = item_sounds.resource_inventory_move,
    pick_sound = item_sounds.resource_inventory_pickup,
    drop_sound = item_sounds.resource_inventory_move,
    stack_size = 10,
    weight = 10 * kg
  },
  {
  type="item",
  name="gp-crystal-dust",
  icon="__zzz-GalacticProtocol__/graphics/icons/gp-crystal-dust.png",
  pictures =
        {
            {size = 64, filename = "__zzz-GalacticProtocol__/graphics/icons/gp-crystal-dust-1.png", scale = 0.5, mipmap_count = 4},
            {size = 64, filename = "__zzz-GalacticProtocol__/graphics/icons/gp-crystal-dust-2.png", scale = 0.5, mipmap_count = 4},
        },
  icon_size=64,
  subgroup="gp-item",
  order="z",
  stack_size=100
},
{
  type="item",
  name="gp-crystal-wafer",
  icon="__zzz-GalacticProtocol__/graphics/icons/gp-crystal-wafer.png",
  icon_size=64,
  subgroup="gp-item",
  order="z",
  stack_size=100
},
{
  type="item",
  name="gp-crystal-lens",
  icon="__zzz-GalacticProtocol__/graphics/icons/gp-crystal-lens.png",
  icon_size=64,
  subgroup="gp-item",
  order="z",
  stack_size=100
},
{
  type="item",
  name="gp-doped-crystal",
  icon="__zzz-GalacticProtocol__/graphics/icons/gp-doped-crystal.png",
  icon_size=64,
  subgroup="gp-item",
  order="z",
  stack_size=100
},
{
  type="item",
  name="gp-photon-lattice",
  icon="__zzz-GalacticProtocol__/graphics/icons/gp-photon-lattice.png",
  icon_size=64,
  subgroup="gp-item",
  order="z",
  stack_size=100
},
{
  type="item",
  name="gp-radiator-fin",
  icon="__zzz-GalacticProtocol__/graphics/icons/gp-radiator-fin.png",
  icon_size=64,
  subgroup="gp-item",
  order="z",
  stack_size=100
}, 
  {
    type = "item",
    name = "gp-crystal-soil",
    subgroup = "terrain",
    order="c[landfill]-h[crystal-soil]",
    icon = "__zzz-GalacticProtocol__/graphics/icons/crystal-soil.png",
    inventory_move_sound = item_sounds.landfill_inventory_move,
    pick_sound = item_sounds.landfill_inventory_pickup,
    drop_sound = item_sounds.landfill_inventory_move,
    stack_size = 50,
    weight=1000/50,
    place_as_tile =
    {
      result = "gp-crystal-tree-tile",
      condition_size = 1,
      condition = {layers={water_tile=true}}
    }
  },
  {
        type = "item",
        name = "gp-titan-ore",
        subgroup = "gp-item",
        order="a",
        icon = "__zzz-GalacticProtocol__/graphics/icons/titan-ore.png",
        pictures =
        {
            {size = 64, filename = "__zzz-GalacticProtocol__/graphics/icons/titan-ore.png", scale = 0.5, mipmap_count = 4},
            {size = 64, filename = "__zzz-GalacticProtocol__/graphics/icons/titan-ore-1.png", scale = 0.5, mipmap_count = 4},
            {size = 64, filename = "__zzz-GalacticProtocol__/graphics/icons/titan-ore-2.png", scale = 0.5, mipmap_count = 4},
        },
        icon_size = 64,
        stack_size = 100,
        weight = 1*kg,
    },
  {
    type = "item",
    name = "gp-dyson-structure",
    icon = "__zzz-GalacticProtocol__/graphics/icons/gp-dyson-structure.png",
    subgroup = "planets",
    order = "b",
    inventory_move_sound = item_sounds.mechanical_inventory_move,
    pick_sound = item_sounds.mechanical_inventory_pickup,
    drop_sound = item_sounds.mechanical_inventory_move,
    stack_size = 10,
    weight = 1 * tons/10,
  },
  {
    type = "item",
    name = "gp-dyson-part",
    icon = "__zzz-GalacticProtocol__/graphics/icons/gp-dyson-part.png",
    subgroup = "planets",
    order = "d",
    place_as_tile={
      result="gp-dyson-part",
      condition_size=1,
      condition={layers={

      }},
      tile_condition={"gp-empty-space-inner"}
    },
    inventory_move_sound = item_sounds.mechanical_inventory_move,
    pick_sound = item_sounds.mechanical_inventory_pickup,
    drop_sound = item_sounds.mechanical_inventory_move,
    stack_size = 4,
    weight = 1 * tons,
  },
   {
    type = "item",
    name = "gp-energy-absorber",
    icon = "__zzz-GalacticProtocol__/graphics/icons/gp-energy-absorber.png",
    subgroup = "planets",
    order = "c",
    inventory_move_sound = item_sounds.mechanical_inventory_move,
    pick_sound = item_sounds.mechanical_inventory_pickup,
    drop_sound = item_sounds.mechanical_inventory_move,
    stack_size = 1,
    weight = 1 * tons,
  },
   {
    type = "item",
    name = "gp-oxygene-bottle",
    icon = "__zzz-GalacticProtocol__/graphics/icons/gp-oxygene-bottle.png",
    subgroup = "capsule",
    flags={"excluded-from-character-lift-weight"},
    order = "g",
    inventory_move_sound = item_sounds.mechanical_inventory_move,
    pick_sound = item_sounds.mechanical_inventory_pickup,
    drop_sound = item_sounds.mechanical_inventory_move,
    stack_size = 50,
    weight=10*kg,
    burnt_result="gp-oxygene-bottle-empty",
    fuel_categories={"gp-atmos"},
    fuel_value="300W"
  },
  {
    type = "item",
    name = "gp-oxygene-bottle-empty",
    icon = "__zzz-GalacticProtocol__/graphics/icons/gp-oxygene-bottle-empty.png",
    subgroup = "capsule",
    order = "ga",
    inventory_move_sound = item_sounds.mechanical_inventory_move,
    pick_sound = item_sounds.mechanical_inventory_pickup,
    drop_sound = item_sounds.mechanical_inventory_move,
    stack_size = 50,
  },
  {
    type = "item",
    name = "gp-respirator-equipment",
    icon = "__zzz-GalacticProtocol__/graphics/icons/gp-respirator-equipment.png",
    subgroup = "military-equipment",
    order="cb",
    inventory_move_sound = item_sounds.mechanical_inventory_move,
    pick_sound = item_sounds.mechanical_inventory_pickup,
    drop_sound = item_sounds.mechanical_inventory_move,
    stack_size = 1,
    place_as_equipment_result="gp-respirator-equipment"
  },
  {
    type = "item",
    name = "gp-radiation-shield",
    icon = "__zzz-GalacticProtocol__/graphics/icons/gp-radiation-shield.png",
    subgroup = "military-equipment",
    order="c",
    inventory_move_sound = item_sounds.mechanical_inventory_move,
    pick_sound = item_sounds.mechanical_inventory_pickup,
    drop_sound = item_sounds.mechanical_inventory_move,
    stack_size = 5,
    place_as_equipment_result="gp-radiation-shield"
  },
  {
    type = "item",
    name = "gp-thermal-suit",
    icon = "__zzz-GalacticProtocol__/graphics/icons/gp-thermal-suit.png",
    subgroup = "military-equipment",
    order="ca",
    inventory_move_sound = item_sounds.mechanical_inventory_move,
    pick_sound = item_sounds.mechanical_inventory_pickup,
    drop_sound = item_sounds.mechanical_inventory_move,
    stack_size = 5,
    place_as_equipment_result="gp-thermal-suit"
  },
  {
    type = "item",
    name = "gp-fog-lens",
    icon = "__zzz-GalacticProtocol__/graphics/icons/gp-fog-lens.png",
    subgroup = "military-equipment",
    order="cc",
    inventory_move_sound = item_sounds.mechanical_inventory_move,
    pick_sound = item_sounds.mechanical_inventory_pickup,
    drop_sound = item_sounds.mechanical_inventory_move,
    stack_size = 5,
    place_as_equipment_result="gp-fog-lens"
  },
  {
    type = "item",
    name = "gp-plasma-pipe",
    icon = "__zzz-GalacticProtocol__/graphics/entity/plasma-pipe/plasma-pipe-icon.png",
    icon_size = 64,
    subgroup = "energy",
    order = "h",
    inventory_move_sound = item_sounds.metal_small_inventory_move,
    pick_sound = item_sounds.metal_small_inventory_pickup,
    drop_sound = item_sounds.metal_small_inventory_move,
    place_result = "gp-plasma-pipe",
    stack_size = 100,
    weight = 5 * kg,
    random_tint_color = item_tints.iron_rust
  },
  {
    type = "item",
    name = "gp-plasma-tank",
    icon = "__zzz-GalacticProtocol__/graphics/entity/tank/plasma-tank-icon.png",
    icon_size = 64,
    subgroup = "energy",
    order = "ha",
    inventory_move_sound = item_sounds.metal_large_inventory_move,
    pick_sound = item_sounds.metal_large_inventory_pickup,
    drop_sound = item_sounds.metal_large_inventory_move,
    place_result = "gp-plasma-tank",
    stack_size =  5
  },
  {
    type = "ammo",
    name = "gp-hydrogen-bomb",
    icon = "__zzz-GalacticProtocol__/graphics/icons/gp-hydrogen-bomb.png",
    pictures =
    {
      layers =
      {
        {
          size = 64,
          filename = "__zzz-GalacticProtocol__/graphics/icons/gp-hydrogen-bomb.png",
          scale = 0.5,
          mipmap_count = 4
        },
        {
          draw_as_light = true,
          size = 64,
          filename = "__base__/graphics/icons/atomic-bomb-light.png",
          scale = 0.5
        }
      }
    },
    ammo_category = "rocket",
    ammo_type =
    {
      range_modifier = 1.5,
      cooldown_modifier = 10,
      target_type = "position",
      action =
      {
        type = "direct",
        action_delivery =
        {
          type = "projectile",
          projectile = "gp-hydrogen-bomb-rocket",
          starting_speed = 0.05,
          inherit_speed = true,
          source_effects =
          {
            type = "create-entity",
            entity_name = "explosion-hit"
          }
        }
      }
    },
    subgroup = "ammo",
    order = "d[rocket-launcher]-d[atomic-bomb]",
    inventory_move_sound = item_sounds.atomic_bomb_inventory_move,
    pick_sound = item_sounds.atomic_bomb_inventory_pickup,
    drop_sound = item_sounds.atomic_bomb_inventory_move,
    stack_size = 1,
    weight = 1 * tons
  },
   -----------------------------------------------------------------------
  -- Rocket PROJECTILE
  -----------------------------------------------------------------------
  {
    type = "projectile",
    name = "gp-hydrogen-bomb-rocket",
    flags = {"not-on-map"},
    hidden = true,
    acceleration = 0.005,
    turn_speed = 0.003,
    turning_speed_increases_exponentially_with_projectile_speed = true,
    action =
    {
      type = "direct",
      action_delivery =
      {
        type = "instant",
        target_effects =
        {
          { -- Destroy cliffs before changing tiles (so the cliff achievement works)
            type = "destroy-cliffs",
            radius = 12,
            explosion_at_trigger = "explosion"
          },
          -- Explosion entities for other surface-specific effects are added here
          {
            type = "create-entity",
            check_buildability = true,
            -- This entity can have surface conditions
            entity_name = "nuke-effects-nauvis"
          },
          {
            type = "create-entity",
            entity_name = "nuke-explosion"
          },
          {
            type = "camera-effect",
            duration = 60,
            ease_in_duration = 5,
            ease_out_duration = 60,
            delay = 0,
            strength = 6,
            full_strength_max_distance = 200,
            max_distance = 800
          },
          {
            type = "play-sound",
            sound = sounds.nuclear_explosion(0.9),
            play_on_target_position = false,
            max_distance = 1200,
          },
          {
            type = "play-sound",
            sound = sounds.nuclear_explosion_aftershock(0.4),
            play_on_target_position = false,
            max_distance = 1200,
          },
          {
            type = "damage",
            damage = {amount = 800, type = "explosion"}
          },
          {
            type = "create-entity",
            entity_name = "huge-scorchmark",
            offsets = {{ 0, -0.5 }},
            check_buildability = true
          },
          {
            type = "invoke-tile-trigger",
            repeat_count = 1
          },
          {
            type = "destroy-decoratives",
            include_soft_decoratives = true, -- soft decoratives are decoratives with grows_through_rail_path = true
            include_decals = true,
            invoke_decorative_trigger = true,
            decoratives_with_trigger_only = false, -- if true, destroys only decoratives that have trigger_effect set
            radius = 14 -- large radius for demostrative purposes
          },
          {
            type = "create-decorative",
            decorative = "nuclear-ground-patch",
            spawn_min_radius = 11.5,
            spawn_max_radius = 12.5,
            spawn_min = 30,
            spawn_max = 40,
            apply_projection = true,
            spread_evenly = true
          },
          {
            type = "nested-result",
            action =
            {
              type = "area",
              target_entities = false,
              trigger_from_target = true,
              repeat_count = 1000,
              radius = 7,
              action_delivery =
              {
                type = "projectile",
                projectile = "atomic-bomb-ground-zero-projectile",
                starting_speed = 0.6 * 0.8,
                starting_speed_deviation = nuke_shockwave_starting_speed_deviation
              }
            }
          },
          {
            type = "nested-result",
            action =
            {
              type = "area",
              target_entities = false,
              trigger_from_target = true,
              repeat_count = 1000,
              radius = 35,
              action_delivery =
              {
                type = "projectile",
                projectile = "atomic-bomb-wave",
                starting_speed = 0.5 * 0.7,
                starting_speed_deviation = nuke_shockwave_starting_speed_deviation
              }
            }
          },
          {
            type = "nested-result",
            action =
            {
              type = "area",
              show_in_tooltip = false,
              target_entities = false,
              trigger_from_target = true,
              repeat_count = 1000,
              radius = 26,
              action_delivery =
              {
                type = "projectile",
                projectile = "atomic-bomb-wave-spawns-cluster-nuke-explosion",
                starting_speed = 0.5 * 0.7,
                starting_speed_deviation = nuke_shockwave_starting_speed_deviation
              }
            }
          },
          {
            type = "nested-result",
            action =
            {
              type = "area",
              show_in_tooltip = false,
              target_entities = false,
              trigger_from_target = true,
              repeat_count = 700,
              radius = 4,
              action_delivery =
              {
                type = "projectile",
                projectile = "atomic-bomb-wave-spawns-fire-smoke-explosion",
                starting_speed = 0.5 * 0.65,
                starting_speed_deviation = nuke_shockwave_starting_speed_deviation
              }
            }
          },
          {
            type = "nested-result",
            action =
            {
              type = "area",
              show_in_tooltip = false,
              target_entities = false,
              trigger_from_target = true,
              repeat_count = 1000,
              radius = 8,
              action_delivery =
              {
                type = "projectile",
                projectile = "atomic-bomb-wave-spawns-nuke-shockwave-explosion",
                starting_speed = 0.5 * 0.65,
                starting_speed_deviation = nuke_shockwave_starting_speed_deviation
              }
            }
          },
          {
            type = "nested-result",
            action =
            {
              type = "area",
              show_in_tooltip = false,
              target_entities = false,
              trigger_from_target = true,
              repeat_count = 300,
              radius = 26,
              action_delivery =
              {
                type = "projectile",
                projectile = "atomic-bomb-wave-spawns-nuclear-smoke",
                starting_speed = 0.5 * 0.65,
                starting_speed_deviation = nuke_shockwave_starting_speed_deviation
              }
            }
          },
          {
            type = "nested-result",
            action =
            {
              type = "area",
              show_in_tooltip = false,
              target_entities = false,
              trigger_from_target = true,
              repeat_count = 10,
              radius = 8,
              action_delivery =
              {
                type = "instant",
                target_effects =
                {
                  {
                    type = "create-entity",
                    entity_name = "nuclear-smouldering-smoke-source",
                    tile_collision_mask = {layers={water_tile=true}}
                  }
                }
              }
            }
          }
        }
      }
    },
    --light = {intensity = 0.8, size = 15},
    animation = require("__base__.prototypes.entity.rocket-projectile-pictures").animation({0.3, 1, 0.3}),
    shadow = require("__base__.prototypes.entity.rocket-projectile-pictures").shadow,
    smoke = require("__base__.prototypes.entity.rocket-projectile-pictures").smoke,
  }
})