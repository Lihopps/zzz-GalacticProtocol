local star_chest=table.deepcopy(data.raw.container["steel-chest"])
star_chest.name="gp-star-chest"
star_chest.inventory_size=100
star_chest.hidden=true
star_chest.hidden_in_factoriopedia=true
star_chest.flags=star_chest.flags or {}
table.insert(star_chest.flags, "get-by-unit-number")
data:extend({star_chest})

local star_assembler=table.deepcopy(data.raw["assembling-machine"]["assembling-machine-1"])
star_assembler.name="gp-star-factory-proxy"
star_assembler.crafting_categories = {"star-factory-crafting"}
star_assembler.hidden=false
star_assembler.next_upgrade=nil
star_assembler.subgroup="production-machine"
star_assembler.icon = "__zzz-GalacticProtocol__/graphics/icons/gp-star-factory.png"
star_assembler.icon_size = 64
star_assembler.order="c[gp-star-factory]"
star_assembler.hidden_in_factoriopedia=false
star_assembler.minable={ mining_time = 1, result = "gp-star-factory-proxy" }
star_assembler.crafting_speed=10000
star_assembler.resistances=nil
star_assembler.energy_source={type="void"}
star_assembler.heating_energy="0W"
star_assembler.graphics_set={
    always_draw_idle_animation=true,
    idle_animation={
        filename="__zzz-GalacticProtocol__/graphics/entity/solar-factory/assembling.png",
        frame_count=1,
        size=140
    }
}
data:extend({star_assembler,
{
    type = "item",
    name = "gp-star-factory-proxy",
    icon = "__zzz-GalacticProtocol__/graphics/icons/gp-star-factory.png",
    hidden=true,
    hidden_in_factoriopedia=true,
    place_result = "gp-star-factory-proxy",
    stack_size = 1,
    weight = 1 * tons,
  },
})

