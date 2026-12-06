--TODO : supprimer ce qui est ajouté par d'autre mod ?
if data.raw["utility-sprites"] and data.raw["utility-sprites"]["default"] then
    data.raw["utility-sprites"]["default"]["starmap_star"].layers = { {
        type = "sprite",
        filename = "__core__/graphics/empty.png",
        priority = "extra-high-no-scale",
        size = 64,

    } }
end

--On ajoute (settings car couteux en memoire)
if settings.startup["gp-universe-font"].value then
    data.raw["gui-style"]["default"].universe_frame.graphical_set = {
        base = {
            filename = "__zzz-GalacticProtocol__/graphics/starmap/starmap_background.png",
            size = { 2048, 1280 }
        }
    }
end
