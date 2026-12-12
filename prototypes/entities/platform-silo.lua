local scale=0.55
local silo=table.deepcopy(data.raw["rocket-silo"]["rocket-silo"])
silo.name="gp-platform-rocket-silo"
silo.rocket_entity = "gp-platform-rocket-silo-rocket"
--silo.rocket_entity = "rocket-silo-rocket"
silo.minable = {mining_time = 1, result = "gp-platform-rocket-silo"}
silo.rocket_parts_required = 20
silo.corpse = nil
silo.subgroup = "space-interactors"
silo.order = "a[rocket-silo]-b[platform-rocket-silo]"
silo.dying_explosion = nil
silo.launch_to_space_platforms=false
silo.to_be_inserted_to_rocket_inventory_size = 1
silo.logistic_trash_inventory_size = 0
silo.collision_box = {{-4.20*scale, -4.20*scale}, {4.20*scale, 4.20*scale}}
silo.selection_box = {{-4.5*scale, -4.5*scale}, {4.5*scale, 4.5*scale}}
silo.hole_clipping_box = { {-2.75*scale, -1.15*scale}, {2.75*scale, 2.25*scale} }
silo.module_slots = 2
silo.icon_draw_specification = {shift = {0, 2*scale}}
silo.icons_positioning =
    {
      {inventory_index = defines.inventory.crafter_modules, shift = {0, 3.3*scale}}
    }
--silo.cargo_station_parameters.is_input_station=true
silo.can_launch_without_landing_pads=true
for _,d in pairs(silo.graphics_set.working_visualisations) do
    if d.animation then
        d.animation.scale=d.animation.scale*scale
        d.animation.shift={ d.animation.shift[1]*scale,d.animation.shift[2]*scale}
    end
end

for _,name in pairs({"robot_door","base_front_sprite","arm_03_front_animation","arm_02_right_animation","arm_01_back_animation","shadow_sprite","hole_sprite","hole_light_sprite","rocket_shadow_overlay_sprite","rocket_glow_overlay_sprite","door_back_sprite","door_front_sprite","base_day_sprite","red_lights_back_sprites","red_lights_front_sprites","satellite_animation"}) do
    if name=="robot_door" then
        silo[name].animation.scale=silo[name].animation.scale*scale
        silo[name].animation.shift={ silo[name].animation.shift[1]*scale,silo[name].animation.shift[2]*scale}
    elseif silo[name].layers then
        for _,layer in pairs(silo[name].layers) do
            layer.scale=layer.scale*scale
            layer.shift={ layer.shift[1]*scale,layer.shift[2]*scale}
        end
    else
        silo[name].scale=silo[name].scale*scale
        silo[name].shift={ silo[name].shift[1]*scale,silo[name].shift[2]*scale}
    end
end
silo.surface_conditions =
{
  {
    property = "gravity",
    min = 0,
    max = 1
  }
}
for _,connection in pairs(silo.circuit_connector) do

    --points
    for _,name in pairs({"shadow","wire"}) do
        for _,typ in pairs({"green","red"}) do
            connection.points[name][typ]={connection.points[name][typ][1]*scale,connection.points[name][typ][2]*scale}
        end
    end

    --sprite
    for _,name in pairs({"led_blue","led_green","led_red","connector_main","connector_shadow","led_blue_off","wire_pins","wire_pins_shadow"}) do
        connection.sprites[name].scale=connection.sprites[name].scale*scale
    end

end


data:extend({silo})

local rocket=table.deepcopy(data.raw["rocket-silo-rocket"]["rocket-silo-rocket"])
rocket.name="gp-platform-rocket-silo-rocket"
rocket.collision_box = {{-2*scale, -7*scale}, {2*scale, 4*scale}}
rocket.selection_box = {{0, 0}, {0, 0}}
rocket.dying_explosion = nil
rocket.shadow_slave_entity = "rocket-silo-rocket-shadow"
rocket.glow_light.shift = {0, 1.5*scale}
for _,name in pairs({"rocket_sprite","rocket_shadow_sprite","rocket_glare_overlay_sprite","rocket_smoke_top1_animation","rocket_smoke_top2_animation","rocket_smoke_top3_animation","rocket_smoke_bottom1_animation","rocket_smoke_bottom2_animation","rocket_flame_animation"}) do
    if rocket[name].layers then
        for _,layer in pairs(rocket[name].layers) do
            layer.scale=(layer.scale or 1)*scale
            layer.shift={ layer.shift[1]*scale,layer.shift[2]*scale}
        end
    else
        rocket[name].scale=(rocket[name].scale or 1)*scale
        rocket[name].shift={ rocket[name].shift[1]*scale,rocket[name].shift[2]*scale}
    end
end

rocket.rocket_flame_left_rotation = 0.0611*scale
rocket.rocket_flame_right_rotation = 0.952*scale
rocket.rocket_initial_offset = {0, 3.5*scale}
rocket.rocket_rise_offset = {0, -2.8*scale}
rocket.rocket_launch_offset = {0, -256*scale}
rocket.cargo_attachment_offset = {rocket.cargo_attachment_offset[1]*scale,rocket.cargo_attachment_offset[2]*scale}
rocket.rocket_render_layer_switch_distance = 9.5*scale
rocket.full_render_layer_switch_distance = 11*scale
rocket.effects_fade_in_start_distance = 4.5*scale
rocket.effects_fade_in_end_distance = 7.5*scale
rocket.shadow_fade_out_start_ratio = 0.25*scale
rocket.shadow_fade_out_end_ratio = 0.75*scale
rocket.rocket_visible_distance_from_center = 2.75*scale
rocket.rocket_above_wires_slice_offset_from_center = -3*scale
rocket.rocket_air_object_slice_offset_from_center = -6*scale

data:extend({rocket})
