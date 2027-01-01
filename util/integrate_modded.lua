local item_complexity = require("util.item_complexity")

local CHEMIN = "__zzz-GalacticProtocol__/graphics/icons/catalyseur/"

local FORMES = { "plaque", "circuit", "processeur", "rouleau", "bloc", "supraconducteur", "condensateur" }
local MOTIFS = { "diagonal", "points", "barres", "noyau" }

-- Ajouter une matière change l'apparence des catalyseurs existants.
local MATIERES = {
    { nom = "ferrite", teinte = { 0.60, 0.65, 0.72 } },
    { nom = "cuprite", teinte = { 0.95, 0.50, 0.22 } },
    { nom = "aurite",  teinte = { 1.00, 0.82, 0.15 } },
    { nom = "xenon",   teinte = { 0.65, 0.35, 0.95 } },
    { nom = "helium3", teinte = { 0.25, 0.85, 0.95 } },
    { nom = "plasma",  teinte = { 0.98, 0.25, 0.55 } },
    { nom = "olivine", teinte = { 0.40, 0.80, 0.25 } },
    { nom = "cobalt",  teinte = { 0.20, 0.40, 0.95 } },
    { nom = "carbone", teinte = { 0.25, 0.25, 0.28 } },
    { nom = "glace",   teinte = { 0.95, 0.98, 1.00 } },
}

local NB_PAIRES = #MATIERES * (#MATIERES - 1)
local TOTAL = #FORMES * #MOTIFS * NB_PAIRES
-- PAS doit être premier avec TOTAL (2520) : aucune répétition,
-- et deux numéros voisins ne se ressemblent pas.
local PAS = 1087
local CATEGORIES = { "crafting", "electromagnetics", "metallurgy", "cryogenics","organic" }



local function couleur(t)
    return { r = t[1], g = t[2], b = t[3], a = 1 }
end

local int_mod = {}

local function create_recipe(gen_switch, index, ingredients)
    data:extend({
        int_mod.assembler(index),
        {
            type = "recipe",
            name = "gp-catalyseur-" .. index,
            ingredients = ingredients,
            enabled = lihop_debug,
            categories = { CATEGORIES[gen_switch:random(1, #CATEGORIES)] },
            energy_required = gen_switch:random(3, 12),
            results = {
                {
                    type = "item", name = "gp-catalyseur-" .. index, amount = gen_switch:random(1, 2)
                }
            },
            order = string.format("c[%04d]", index),
            subgroup = "other"
        }
    })
end

-- Composition du catalyseur-n : toujours la même pour un n donné.
function int_mod.composition(n)
    assert(n >= 1 and n <= TOTAL and n % 1 == 0, "numéro de catalyseur invalide : " .. n)
    local i = ((n - 1) * PAS) % TOTAL
    local forme = FORMES[i % #FORMES + 1]
    i = math.floor(i / #FORMES)
    local motif = MOTIFS[i % #MOTIFS + 1]
    local paire = math.floor(i / #MOTIFS)
    local a = paire % #MATIERES
    local b = (a + 1 + math.floor(paire / #MATIERES)) % #MATIERES -- toujours différent de a
    return forme, motif, MATIERES[a + 1], MATIERES[b + 1]
end

-- Fonction d'assemblage : renvoie le prototype complet du catalyseur-n.
function int_mod.assembler(n)
    local forme, motif, matrice, renfort = int_mod.composition(n)
    return {
        type = "item",
        name = "gp-catalyseur-" .. n,
        localised_name = { "item-name.gp-catalyseur", tostring(n) },
        localised_description = { "item-description.gp-catalyseur"},
        icons = {
            { icon = CHEMIN .. forme .. "-base.png",            icon_size = 64, tint = couleur(matrice.teinte) },
            { icon = CHEMIN .. forme .. "-" .. motif .. ".png", icon_size = 64, tint = couleur(renfort.teinte) },
            { icon = CHEMIN .. forme .. "-details.png",         icon_size = 64 }, -- pièces métalliques, sans teinte
        },
        subgroup = "other",
        order = string.format("c[%04d]", n),
        stack_size = 50,
        weight = 1000/50 * kg
    }
end

-- function int_mod.creer(quantite)
--   local prototypes = {
--     { type = "item-subgroup", name = "catalyseurs", group = "intermediate-products", order = "z" },
--   }
--   for n = 1, quantite do
--     prototypes[#prototypes + 1] = M.assembler(n)
--   end
--   data:extend(prototypes)
-- end

function int_mod.decouper(n)
    local resultat = {}
    while n > 5 do
        resultat[#resultat + 1] = 4
        n = n - 4
    end
    if n == 5 then
        resultat[#resultat + 1] = 3
        resultat[#resultat + 1] = 2
    elseif n > 0 then
        resultat[#resultat + 1] = n
    end
    return resultat
end

function int_mod.create_catalyseur(gen_switch)
    -- obtenir la liste des derniers items de chaque mod ajouté qui ont une planet
    local items = {}
    for mod_name, protos in pairs(gp_mod_prototypes) do
        if protos.planet or protos["space-location"] or protos["space-connection"] then
            local item = item_complexity(protos) -- item peut etre un fluid aussi
            if item then
                items[#items + 1] = { mod_name = mod_name, item = item }
            end
        end
    end

    --faire la lsite de nb d'ingredient
    local list_ingredient = int_mod.decouper(#items)

    --creer les recipes+catalyseur
    local index = 1
    for i = 1, #list_ingredient do
        local ingredients = {}
        for j = 1, list_ingredient[i] do
            ingredients[#ingredients + 1] = { type = items[index].item.type, name = items[index].item.name, amount = gen_switch:random(1, 3) }
            index = index + 1
        end

        create_recipe(gen_switch, i, ingredients)
        --ajouter au tech
        table.insert(data.raw["technology"]["gp-dyson-part"].effects,{
            type="unlock-recipe",
            recipe="gp-catalyseur-"..i
        })
        table.insert(data.raw["recipe"]["gp-dyson-part"].ingredients,{
            type="item",name="gp-catalyseur-"..i,amount=gen_switch:random(1,2)
        })

    end


   
end

return int_mod
