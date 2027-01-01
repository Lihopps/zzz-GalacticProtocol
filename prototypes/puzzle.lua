local sounds = require("__base__.prototypes.entity.sounds")
local seed = settings.startup["gp-universe-seed"].value
local gen = mwc(seed)
local SOLUTION_SIZE = 6
local COLUMN = 10
local NB_INDICE = gen:random(10, 15)
local path = "__zzz-GalacticProtocol__/graphics/utility/"
local wreck_flags =
{
  "placeable-player",
  "player-creation",
  "not-rotatable",
  "placeable-off-grid",
  "not-blueprintable",
  "not-deconstructable"
}



local picture = {
    layers = {
        {
            filename = "__zzz-GalacticProtocol__/graphics/entity/crash-site-spaceship/space-library.png",
            width = 448,
            height = 448,
            scale = 0.5,
            shift = { 0, -1.05 }
        },
        {
            filename = "__zzz-GalacticProtocol__/graphics/entity/crash-site-spaceship/space-library-shadow.png",
            width = 704,
            height = 704,
            scale = 0.5,
            shift = { 0, -1.05 },
            draw_as_shadow = true
        },
    },
}

gp_puzzle.location = require("script.terminal").collect_locations(gen)

local terminal = table.deepcopy(data.raw["constant-combinator"]["constant-combinator"])
terminal.name = "gp-ancient-terminal"
terminal.minable = nil
terminal.hidden = true
terminal.icon="__zzz-GalacticProtocol__/graphics/entity/crash-site-spaceship/space-observatory-icon.png"
terminal.sprites = {
    layers = {
        {
            filename = "__zzz-GalacticProtocol__/graphics/entity/crash-site-spaceship/space-observatory.png",
            width = 384, 
            height = 384, 
            scale = 0.5,
            shift = {0, -0.35} 
        },
        {
            filename = "__zzz-GalacticProtocol__/graphics/entity/crash-site-spaceship/space-observatory-shadow.png",
            width = 576, 
            height = 576, 
            scale = 0.5,
            shift = {0, -0.35}, 
            draw_as_shadow = true,
        },
    },
}
terminal.collision_box = { { -1.2, -1.2 }, { 1.2, 1.2 } }
terminal.selection_box = { { -1.5, -1.5 }, { 1.5, 1.5 } }
terminal.localised_name = { "entity-name.gp-ancient-terminal" }
data:extend({ terminal,
    {
        type = "container",
        name = "gp_ancient_crash_site",
        icon = "__zzz-GalacticProtocol__/graphics/entity/crash-site-spaceship/alien-spaceship-icon.png",
        flags = wreck_flags,
        hidden = true,
        map_color = { r = 0, g = 0.365, b = 0.58, a = 1 },
        max_health = 600,
        alert_when_damaged = false,
        allow_copy_paste = false,
        default_status = "broken",
        open_sound = sounds.metal_large_open,
        close_sound = sounds.metal_large_close,
        resistances =
        {
            { type = "fire", percent = 100 }
        },
        inventory_size = 5,
        inventory_type = "normal",
        minable =
        {
            mining_time = 2.3
        },
        collision_box = { { -8.7, -3.3 }, { 6.9, 4.5 } },
        selection_box = { { -8.7, -3.3 }, { 6.9, 4.5 } },
        --collision_box = {{-0.35, -0.35}, {0.35, 0.35}},
        --selection_box = {{-0.5, -0.5}, {0.5, 0.5}},
        collision_mask={layers={}},
        dying_explosion = "nuke-explosion",
        integration_patch_render_layer = "decals",
        integration_patch =
        {
            filename = "__zzz-GalacticProtocol__/graphics/entity/crash-site-spaceship/alien-spaceship-ground.png",
            priority = "very-low",
            width = 1750,
            height = 786,
            shift = util.by_pixel(-50, 61),
            dice_x = 4,
            dice_y = 3,
            scale = 0.5
        },
        autoplace={
            default_enabled=false,
            probability_expression="1000*gp_ancient_crash_site",
            order="a"
        },
        picture =
        {
            layers =
            {
                {
                    filename = "__zzz-GalacticProtocol__/graphics/entity/crash-site-spaceship/alien-spaceship.png",
                    priority = "very-low",
                    width = 1228,
                    height = 790,
                    shift = util.by_pixel(-13, 34),
                    dice_x = 4,
                    dice_y = 3,
                    scale = 0.5
                },
                {
                    filename = "__zzz-GalacticProtocol__/graphics/entity/crash-site-spaceship/alien-spaceship-shadow.png",
                    priority = "very-low",
                    width = 1340,
                    height = 842,
                    shift = util.by_pixel(-23, 50),
                    scale = 0.5,
                    dice_x = 5,
                    dice_y = 4,
                    draw_as_shadow = true
                }
            }
        },
        created_effect = { 
            type = "direct", 
            probability = 1, 
            action_delivery = { 
                type = "instant", 
                target_effects = { 
                    type = "script", 
                    effect_id = "gp_ancient_crash_site" 
                } 
            } 
        }
    },
})
local snow_ship=table.deepcopy(data.raw["container"]["gp_ancient_crash_site"])
snow_ship.name=snow_ship.name.."_snow"
snow_ship.picture.layers[1].filename="__zzz-GalacticProtocol__/graphics/entity/crash-site-spaceship/alien-spaceship-snow.png"
snow_ship.integration_patch.filename="__zzz-GalacticProtocol__/graphics/entity/crash-site-spaceship/alien-spaceship-ground-snow.png"
data:extend({snow_ship})



--pick SOLUTION_SIZE symbols
local cells = {}
for c = 1, #gp_puzzle.location do cells[#cells + 1] = c end
gen:shuffle(cells)
local sol = {}
for i = 1, SOLUTION_SIZE do sol[cells[i]] = true end
-- sol={
--     [1]=true,
--     [2]=true,
--     [3]=true,
--     [4]=true,
--     [5]=true,
--     [6]=true
-- }
gp_puzzle.solution = {
    index = sol,
    names = {}
}
for i, _ in pairs(gp_puzzle.solution.index) do
    table.insert(gp_puzzle.solution.names, gp_puzzle.location[i].name)
end



--create sprite indice
local sprites = {}
for i = 1, NB_INDICE do
    sprites[i] = table.deepcopy(gp_puzzle.solution.index)
end
for i = 1, #gp_puzzle.location do
    if not gp_puzzle.solution.index[i] then
        for k = 1, gen:random(1, 5) do
            local j = gen:random(1, NB_INDICE)
            sprites[j][i] = true
        end
    end
end


for i = 1, NB_INDICE do
    local totline = math.floor((#gp_puzzle.location - 1) / 10) + 1
    local W, H = 32 * COLUMN, 32 * totline

    local layers = {
        { filename = path .. "white_base.png", width = W, height = H, shift = { 0, 0 } }
    }

    for j = 1, #gp_puzzle.location do
        local col = (j - 1) % COLUMN
        local row = math.floor((j - 1) / COLUMN)
        local name = sprites[i][j] and "glyphes/glyph_101" or "glyphes/glyph_" .. string.format("%03d", gen:random(1, 100))

        table.insert(layers, {
            filename = path .. name .. ".png",
            width = 32,
            height = 32,
            shift = { -W / 2 + 16 + col * 32, -H / 2 + 16 + row * 32 },
        })
    end
    local library = table.deepcopy(data.raw["constant-combinator"]["constant-combinator"])
    library.name = "gp-ancient-library-" .. i
    library.minable = {mining_time = 1, result = "gp-ancient-library-" .. i}
    library.hidden = true
    library.icon="__zzz-GalacticProtocol__/graphics/entity/crash-site-spaceship/space-library-icon.png"
    library.is_military_target = false
    library.sprites = picture
    library.collision_box = { { -1.2, -1.2 }, { 1.2, 1.2 } }
    library.selection_box = { { -1.5, -1.5 }, { 1.5, 1.5 } }
    library.localised_name = { "entity-name.gp-ancient-library",tostring(i) }
    library.autoplace = {
        default_enabled = false,
        probability_expression = "1",
        order = "a"
    }
    library.max_health = 1000000
    library.healing_per_tick = 1000000
    data:extend({ 
        library, 
        { 
            type = "sprite", 
            name = "gp-ancient-library-" .. i, 
            layers = layers 
        },
        {
            type = "item",
            name = "gp-ancient-library-" .. i,
            icon="__zzz-GalacticProtocol__/graphics/entity/crash-site-spaceship/space-library-icon.png",
            icon_size = 64,
            hidden=true,
            hidden_in_factoriopedia=true,
            place_result = "gp-ancient-library-" .. i,
            stack_size =  1
        },
    })
end

--rosette

cells = {}
for c = 0, 9 do cells[#cells + 1] = c end
gen:shuffle(cells)
sol = {}
for i = 1, 10 do
    sol["glyph_" .. string.format("%03d", i)] = cells[i]
    data:extend({
        {
            type = "sprite",
            name = "gp_glyph_" .. string.format("%03d", i),
            filename = path .. "glyphes/glyph_" .. string.format("%03d", i) .. ".png",
            width = 32,
            height = 32,
        }
    })
end
gp_puzzle.rosette = table.deepcopy(sol)
gp_puzzle.rosette_r = {}
for name, index in pairs(sol) do
    gp_puzzle.rosette_r[index] = name
end
local location = table.deepcopy(gp_puzzle.location)
local index = gen:random(1, #location)


location[index].gp_custom_info = location[index].gp_custom_info or {}
if location[index].type == "space-location" or gen:random() < 0.5 then
    location[index].gp_custom_info.puzzle = "on_space"
else
    location[index].gp_custom_info.puzzle = "on_land"
end

gp_puzzle.rosette_code = {
    {
        index = 1,
        key = tostring(cells[1]) .. tostring(cells[2]) .. tostring(cells[3]), --il faut absolument que se soit les 3 premiers
        value = location[index],
    }
}
table.remove(location, index)

for i = 2, NB_INDICE do
    local a = (gen:random(0, 9))
    local b = (gen:random(0, 9))
    local c = (gen:random(0, 9))
    index = gen:random(1, #location)
    location[index].gp_custom_info = location[index].gp_custom_info or {}
    if location[index].type == "space-location" or gen:random() < 0.8 then
        location[index].gp_custom_info.puzzle = "on_space"
    else
        location[index].gp_custom_info.puzzle = "on_land"
    end
    table.insert(gp_puzzle.rosette_code, {
        index = i,
        key = tostring(a) .. tostring(b) .. tostring(c),
        value = location[index],
    })
    table.remove(location, index)
end

--gp_puzzle.site_to_librairy={}
--ici fonction pour le spanw sur les rosettes
for _, dt in pairs(gp_puzzle.rosette_code) do
    if dt.value.gp_custom_info.puzzle == "on_land" then
        data.raw.planet[dt.value.name].map_gen_settings.autoplace_settings.entity=data.raw.planet[dt.value.name].map_gen_settings.autoplace_settings.entity or {settings={},treat_missing_as_default=false}
        data.raw.planet[dt.value.name].map_gen_settings.property_expression_names=data.raw.planet[dt.value.name].map_gen_settings.property_expression_names or {}
        if not data.raw.planet[dt.value.name].entities_require_heating then
            data.raw.planet[dt.value.name].map_gen_settings.autoplace_settings.entity.settings["gp_ancient_crash_site"] = {}
            data.raw.planet[dt.value.name].map_gen_settings.property_expression_names["entity:gp_ancient_crash_site:probability"]="gp_ancient_crash_site"
        else
            data.raw.planet[dt.value.name].map_gen_settings.autoplace_settings.entity.settings["gp_ancient_crash_site_snow"] = {}
            data.raw.planet[dt.value.name].map_gen_settings.property_expression_names["entity:gp_ancient_crash_site_snow:probability"]="gp_ancient_crash_site"
        end
    end
    --gp_puzzle.site_to_librairy[dt.value.name]=dt.index
end


--de la plus petite value a la plus grande
local standard={
  ["gpstar-Calidus"]=1,
  vulcanus=2,
  nauvis=3,
  gleba=4,
  fulgora=5,
  aquilo=6
}
local secret={}
for i,name in ipairs(gp_puzzle.solution.names) do
    secret[name]=i
end

local gp_coord={
  ["standard"]=helpers.encode_string(helpers.table_to_json(standard)),
  ["secret"]=helpers.encode_string(helpers.table_to_json(secret))
}

data:extend({
  {
    type = "mod-data",
    data = gp_coord,
    name = "gp_coord"
  }
})
