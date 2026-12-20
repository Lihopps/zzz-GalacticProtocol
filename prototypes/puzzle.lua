local seed = settings.startup["gp-universe-seed"].value
local gen = mwc(seed)
local SOLUTION_SIZE = 6
local COLUMN = 10
local NB_INDICE = gen:random(10, 15)
local path = "__zzz-GalacticProtocol__/graphics/utility/"

local picture = {
  layers = {
    { filename = "__zzz-GalacticProtocol__/graphics/entity/crash-site-spaceship/space-library.png",
      width = 448, height = 448, scale = 0.5,
      shift = {0, -1.05} },
    { filename = "__zzz-GalacticProtocol__/graphics/entity/crash-site-spaceship/space-library-shadow.png",
      width = 704, height = 704, scale = 0.5,
      shift = {0, -1.05}, draw_as_shadow = true },
  },
}

gp_puzzle.location = require("script.terminal").collect_locations(gen)

local terminal = table.deepcopy(data.raw["constant-combinator"]["constant-combinator"])
terminal.name = "gp-ancient-terminal"
terminal.minable = nil
terminal.hidden=true
terminal.sprites=picture
terminal.collision_box = {{-1.2, -1.2}, {1.2, 1.2}}
terminal.selection_box = {{-1.5, -1.5}, {1.5, 1.5}}
terminal.localised_name={"entity-name.gp-ancient-library"}
data:extend({ terminal,
{
    type = "simple-entity",
    name = "gp-ancient-crash-site",
    icon = "__base__/graphics/icons/big-rock.png",
    icon_size = 64,
    hidden=true,
    flags = {"placeable-neutral", "not-on-map"},
    collision_box = {{-1.4, -1.4}, {1.4, 1.4}},
    selection_box = {{-1.5, -1.5}, {1.5, 1.5}},
    pictures = {
      { filename = "__zzz-GalacticProtocol__/graphics/entity/solar-factory/assembling.png",
        size=140 }
    },
    autoplace = {
      probability_expression = "gp_ancient_crash_site"
    },
    collision_mask = {layers={}},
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
  }
})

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
        for k=1,gen:random(1,5) do
            local j = gen:random(1, NB_INDICE)
            sprites[j][i] = true
        end
    end
end


for i = 1, NB_INDICE do
    local totline = math.floor((#gp_puzzle.location - 1) / 10) + 1
    local W, H = 32 * COLUMN, 32 * totline

    local layers = {
        { filename = path .. "white_base.png", width = W, height = H, shift = {0, 0} }
    }
    
    for j = 1, #gp_puzzle.location do
        local col = (j - 1) % COLUMN
        local row = math.floor((j - 1) / COLUMN)
        local name = sprites[i][j] and "glyphes/glyph_101" or "glyphes/glyph_"..string.format("%03d",gen:random(1,100))

        table.insert(layers, {
            filename = path .. name .. ".png",
            width = 32,
            height = 32,
            shift = { -W/2 + 16 + col * 32, -H/2 + 16 + row * 32 },
        })
    end
    local library = table.deepcopy(data.raw["constant-combinator"]["constant-combinator"])
    library.name = "gp-ancient-library-"..i
    library.minable = nil
    library.hidden=true
    library.is_military_target=false
    library.sprites=picture
    library.collision_box = {{-1.2, -1.2}, {1.2, 1.2}}
    library.selection_box = {{-1.5, -1.5}, {1.5, 1.5}}
    library.localised_name={"entity-name.gp-ancient-library"}
    data:extend({library,{ type = "sprite", name = "gp-ancient-library-" .. i, layers = layers }})
end

--rosette

cells = {}
for c = 0, 9 do cells[#cells+1] = c end
gen:shuffle(cells)
sol = {}
for i = 1, 10 do 
    sol["glyph_"..string.format("%03d",i)] = cells[i] 
    data:extend({
        {
            type="sprite",
            name="gp_glyph_"..string.format("%03d",i),
            filename = path .. "glyphes/glyph_"..string.format("%03d",i) .. ".png",
            width = 32,
            height = 32,
        }
    })
end
gp_puzzle.rosette=table.deepcopy(sol)
gp_puzzle.rosette_r={}
for name,index in pairs(sol) do
    gp_puzzle.rosette_r[index]=name
end
local location=table.deepcopy(gp_puzzle.location)
local index=gen:random(1,#location)

gp_puzzle.rosette_code={
    {
        index=1,
        key=tostring(cells[1])..tostring(cells[2])..tostring(cells[3]),
        value=location[index]
    }
}


table.remove(location,index)

for i=2,NB_INDICE do
    local a=(gen:random(0,9))
    local b=(gen:random(0,9))
    local c=(gen:random(0,9))
    index=gen:random(1,#location)
    table.insert(gp_puzzle.rosette_code,{
        index=i,
        key=tostring(a)..tostring(b)..tostring(c),
        value=location[index]
    })
    table.remove(location,index)
end

--ici fonction pour le spanw sur les rosettes
for _,dt in pairs(gp_puzzle.rosette_code) do
    if dt.value.type=="planet" then
        data.raw.planet[dt.value.name].map_gen_settings.autoplace_settings.entity.settings["gp-ancient-crash-site"]={}
    end
end