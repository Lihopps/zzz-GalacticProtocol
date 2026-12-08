---@param chest LuaEntity  entité coffre (ou tout conteneur avec inventaire)
---@param pod LuaEntity surface depuis laquel a été lancé le pod qui envoi les recettes
---@return table crafts    nombre de crafts effectués par index de recette
local function start_factory(chest, pod)
    local recipes = storage.mod_data.star_recipe
    if not (chest and chest.valid) then return {} end

    local inv = chest.get_inventory(defines.inventory.chest)
    if not inv then return {} end

    local done = {}

    for i, recipe in ipairs(recipes) do
        --ici mettre test si la recipe est debloqué
        if chest.force.recipes[recipe.name].enabled then
        
            -- 1. Nombre max de crafts limité par les ingrédients disponibles
            local max_crafts = math.huge
            for item, qty in pairs(recipe.ingredients) do
                local available = inv.get_item_count(item)
                max_crafts = math.min(max_crafts, math.floor(available / qty))
                if max_crafts == 0 then break end
            end

            if max_crafts > 0 and max_crafts ~= math.huge then
                -- 2. Limite par la place disponible pour les produits
                --    (on simule l'insertion après retrait des ingrédients)
                local function can_fit(n)
                    for item, qty in pairs(recipe.products) do
                        if not inv.can_insert { name = item, count = qty * n } then
                            return false
                        end
                    end
                    return true
                end

                -- Retirer d'abord les ingrédients libère de la place : on le fait
                -- puis on ajuste n par dichotomie si les produits ne rentrent pas.
                local n = max_crafts
                -- retrait provisoire
                for item, qty in pairs(recipe.ingredients) do
                    inv.remove { name = item, count = qty * n }
                end

                if not can_fit(n) then
                    local lo, hi = 0, n
                    while lo < hi do
                        local mid = math.ceil((lo + hi) / 2)
                        if can_fit(mid) then lo = mid else hi = mid - 1 end
                    end
                    -- on rend les ingrédients non consommés
                    local refund = n - lo
                    for item, qty in pairs(recipe.ingredients) do
                        inv.insert { name = item, count = qty * refund }
                    end
                    n = lo
                end

                -- 3. Insertion des produits
                if n > 0 then
                    --c'est ici si on fait le retour
                    local cargo = pod.surface.create_entity({ name = "cargo-pod", position = pod.position })
                    cargo.cargo_pod_destination = {
                        type = defines.cargo_destination.station,
                        station = pod.surface.platform.hub
                    }
                    local cargo_inv = cargo.get_inventory(defines.inventory.cargo_unit)
                    for item, qty in pairs(recipe.products) do
                        cargo_inv.insert { name = item, count = qty * n }
                    end
                end

                done[i] = n
            else
                done[i] = 0
            end
        end
    end



    return done
end


local star_factory = {}

function star_factory.init()
    local surf = game.create_surface("gp-star-factory")
    surf.create_global_electric_network()
    surf.generate_with_lab_tiles = true
    surf.always_day = true
    local elec = surf.create_entity({ name = "electric-energy-interface", position = { 0, 0 } })
    if not storage.star then storage.star = {} end
    local f_index = 0
    for f_name, force in pairs(game.forces) do
        force.set_surface_hidden(surf, true)
        if f_name ~= "enemy" and f_name ~= "neutral" then
            if not storage.star[f_name] then storage.star[f_name] = {} end
            local index = 5
            for name, _ in pairs(storage.mod_data.gp_star_list) do
                local chest = surf.create_entity({ name = "gp-star-chest", position = { f_index, index }, force = f_name })
                local radar = surf.create_entity({ name = "radar", position = { f_index + 5, index }, force = f_name })
                radar.get_or_create_control_behavior().mode = defines.control_behavior.radar.mode.universe
                radar.get_or_create_control_behavior().universe_channel = { type = "space-location", name = name }
                chest.get_or_create_control_behavior().read_contents = true
                chest.get_or_create_control_behavior().read_empty_slots = true
                chest.get_or_create_control_behavior().empty_slots_signal = { type = "virtual", name =
                "signal-battery-low" }
                chest.get_wire_connector(defines.wire_connector_id.circuit_red, true).connect_to(radar
                .get_wire_connector(defines.wire_connector_id.circuit_red, true))
                chest.get_wire_connector(defines.wire_connector_id.circuit_green, true).connect_to(radar
                .get_wire_connector(defines.wire_connector_id.circuit_green, true))
                storage.star[f_name][name] = chest.unit_number
                index = index + 5
            end
            f_index = f_index + 20
        end
    end
end

function star_factory.to_star_factory(pod, item)
    if not pod.surface.platform then return end
    local space_location = pod.surface.platform.space_location and pod.surface.platform.space_location.name or nil
    if storage.mod_data.space_location_info[space_location] then
        -- si c'est une etoile
        if storage.mod_data.space_location_info[space_location].starfield then
            if storage.mod_data.star_ingredient[item.name] then
                local chest = game.get_entity_by_unit_number(storage.star[pod.force.name][space_location])
                if chest and chest.valid then
                    local chest_inv = chest.get_inventory(defines.inventory.chest)
                    if chest_inv and item.name=="gp-hyrogen-bomb" then
                        chest_inv.insert(item)
                        start_factory(chest, pod)
                    elseif chest_inv and not item.name=="gp-hyrogen-bomb" then
                        chest_inv.clear()
                    end
                end
            end
        end
    end
end

return star_factory
