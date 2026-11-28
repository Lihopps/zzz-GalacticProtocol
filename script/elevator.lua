local NAME       = "gp-orbital-elevator"
local TECH       = "gp-space-limit"
local BASE_LIMIT = 1 -- nombre autorisé sans aucun niveau de space-limit

-- Limite actuelle de la force : BASE_LIMIT + 1 par niveau recherché.
-- Le nombre de niveaux est lu dynamiquement (space-limit-1, -2, ... tant qu'ils existent).
local function get_limit(force)
    return force.technologies["gp-space-limit"].level + BASE_LIMIT
end

-- Nombre d'AUTRES ascenseurs (réels, + fantômes si l'entité posée est un fantôme)
local function count_others(entity)
    local surface, force = entity.surface, entity.force
    local n = surface.count_entities_filtered { name = NAME, force = force }
    if entity.name == "entity-ghost" then
        n = n + surface.count_entities_filtered {
            name = "entity-ghost", ghost_name = NAME, force = force }
    end
    return n - 1 -- on retire l'entité qui vient d'être posée
end

local function refuse(event, entity, limit)
    local msg = { "orbital-elevator.limit-reached", limit }

    if entity.name == "entity-ghost" then
        entity.destroy()
        return
    end

    local surface, pos, force = entity.surface, entity.position, entity.force
    local player = event.player_index and game.get_player(event.player_index)
    local inv = player and player.get_main_inventory()

    -- Joueur : l'item retourne dans son inventaire
    if inv and entity.mine { inventory = inv, force = true, raise_destroyed = false } then
        player.create_local_flying_text { text = msg, position = pos }
        return
    end

    -- Robot / script / inventaire plein : l'item tombe au sol
    entity.destroy { raise_destroy = false }
    surface.spill_item_stack {
        position = pos, stack = { name = NAME, count = 1 },
        enable_looted = true, force = force,
    }
    if player then player.create_local_flying_text { text = msg, position = pos } end
end

local function on_built(event)
    local entity = event.entity
    if not (entity and entity.valid) then return end
    local limit = get_limit(entity.force)
    if count_others(entity) >= limit then refuse(event, entity, limit) end
end

local elevator = {}

elevator.events = {
    [defines.events.on_built_entity] = on_built,
    [defines.events.on_robot_built_entity] = on_built,
    [defines.events.script_raised_built] = on_built,
    [defines.events.script_raised_revive] = on_built,
}

return elevator
