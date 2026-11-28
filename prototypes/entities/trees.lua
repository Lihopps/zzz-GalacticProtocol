local trees_gen = require("graphics.entity.crystal_trees.trees")
local tree_flags = { "placeable-neutral", "placeable-off-grid"}


local simulation={
  hide_factoriopedia_gradient = true,
  init =
  [[
    game.simulation.camera_zoom = 1.4
    game.simulation.camera_position = {-0.5, 0}
    for x = -10, 9, 1 do
      for y = -4, 4 do
        game.surfaces[1].set_tiles{{position = {x, y}, name = "gp-crystal-tree-tile"}}
      end
    end

    game.surfaces[1].create_entity{name = "gp-crystal-tree", position = {-5.5, 2},tick_grown=1}
    game.surfaces[1].create_entity{name = "gp-crystal-tree", position = {-4, 0},tick_grown=1}
    game.surfaces[1].create_entity{name = "gp-crystal-tree", position = {-2.5, 1},tick_grown=1}
    game.surfaces[1].create_entity{name = "gp-crystal-tree", position = {-3, 2.5},tick_grown=1}
    game.surfaces[1].create_entity{name = "gp-crystal-tree", position = {0, 0.5},tick_grown=1}
    game.surfaces[1].create_entity{name = "gp-crystal-tree", position = {-0.5, 3},tick_grown=1}
    game.surfaces[1].create_entity{name = "gp-crystal-tree", position = {2.5, 1},tick_grown=1}
    game.surfaces[1].create_entity{name = "gp-crystal-tree", position = {2, 3},tick_grown=1}
    game.surfaces[1].create_entity{name = "gp-crystal-tree", position = {4.5, 0.5},tick_grown=1}
    game.surfaces[1].create_entity{name = "gp-crystal-tree", position = {4.5, 2.5},tick_grown=1}
  ]]
}

data:extend(
    {
        {
            type = "plant",
            name = "gp-crystal-tree",
            icon = "__zzz-GalacticProtocol__/graphics/icons/crystal-tree.png",
            flags = tree_flags,
            factoriopedia_simulation=simulation,
            growth_ticks=20 * 60*60,
            minable =
            {
                mining_time = 5,
                results = {
                    {type="item", name="gp-crystal",amount_min=2,amount_max=10}
                },
            },
            max_health = 500,
            map_generator_bounding_box = { { -0.8, -0.8 }, { 0.8, 0.8 } },
            collision_box = { { -0.4, -0.4 }, { 0.4, 0.4 } },
            selection_box = { { -0.9, -2.2 }, { 0.9, 0.6 } },
            drawing_box_vertical_extension = 1.8,
            subgroup = "trees",
            --order = "a[tree]-a[nauvis]-a[regular]-" .. order,
            impact_category = "tree",
            autoplace={
                probability_expression="0",
                tile_restriction={"gp-crystal-tree-tile"},
            },
            variations = trees_gen,
            map_color={39,242,245},
            colors =
            {

                { r = 156, g = 255, b = 224 },
                { r = 118, g = 243, b = 152 },
                { r = 116, g = 215, b = 227 },
                { r = 221, g = 209, b = 80 },
                { r = 131, g = 242, b = 90 },
                { r = 83,  g = 185, b = 138 },
                { r = 71,  g = 224, b = 74 },
                { r = 230, g = 242, b = 41 }
            },
            darkness_of_burnt_tree = 0.5,
            
        }
    })
