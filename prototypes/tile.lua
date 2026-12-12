local empty_tile = table.deepcopy(data.raw.tile["empty-space"])
    empty_tile.name = "gp-empty-space"
    empty_tile.autoplace = {
        probability_expression = 1
    }
    empty_tile.layer_group = nil
    empty_tile.collision_mask =
    {
        layers =
        {
            ground_tile = true,
            water_tile = true,
            resource = true,
            floor = true,
            item = true,
            object = true,
            player = true,
            doodad = true,
            out_of_map = true
        },
    }

data:extend({ empty_tile })

local crystal_tile=table.deepcopy(data.raw.tile["concrete"])
crystal_tile.name="gp-crystal-tree-tile"
crystal_tile.autoplace={probability_expression="gp_crystal_tree_prob_2*1000"}
crystal_tile.map_color={245, 39, 245}
crystal_tile.minable = {mining_time = 0.5, result = "gp-crystal-soil"}
crystal_tile.decorative_removal_probability=100
crystal_tile.trigger_effect=nil
crystal_tile.is_foundation=false
crystal_tile.collision_mask = { layers = { ground_tile = true } }
crystal_tile.variants=tile_variations_template_with_transitions_and_effect_map(
      "__zzz-GalacticProtocol__/graphics/terrain/crystal-soil_2.png",
      "__space-age__/graphics/terrain/effect-maps/water-gleba-mask.png",
      {
        max_size = 4,
        [1] = { weights = {0.085, 0.085, 0.085, 0.085, 0.087, 0.085, 0.065, 0.085, 0.045, 0.045, 0.045, 0.045, 0.005, 0.025, 0.045, 0.045 } },
        [2] = { probability = 1, weights = {0.018, 0.020, 0.015, 0.025, 0.015, 0.020, 0.025, 0.015, 0.025, 0.025, 0.010, 0.025, 0.020, 0.025, 0.025, 0.010 }, },
        [4] = { probability = 0.1, weights = {0.018, 0.020, 0.015, 0.025, 0.015, 0.020, 0.025, 0.015, 0.025, 0.025, 0.010, 0.025, 0.020, 0.025, 0.025, 0.010 }, },
      }
    )
crystal_tile.transitions=nil
crystal_tile.transitions_between_transitions=nil
crystal_tile.walking_speed_modifier=nil
data:extend({crystal_tile})


local dyson_tile=table.deepcopy(data.raw.tile["space-platform-foundation"])
dyson_tile.name="gp-dyson-part"
dyson_tile.minable=nil
dyson_tile.placeable_by={item="gp-dyson-part",count=1}
dyson_tile.allows_being_covered=false
dyson_tile.autoplace={
    probability_expression="if(distance < 20, 2, 0)+if(distance > planet_size-2 , 2, 0)+space_circle_fill",
    default_enabled=false
}

local empty_tile_inner=table.deepcopy(empty_tile)
empty_tile_inner.name="gp-empty-space-inner"
empty_tile_inner.autoplace = {
        default_enabled=false,
        probability_expression = "1"
    }
empty_tile_inner.layer_group = nil
empty_tile_inner.collision_mask =
    {
        layers =
        {
            ground_tile = true,
            water_tile = true,
            resource = true,
            floor = true,
            item = true,
            object = true,
            player = true,
            doodad = true,
            out_of_map = true
        },
    }

data:extend({dyson_tile,empty_tile_inner})


