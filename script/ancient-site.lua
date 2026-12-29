local FOUNDATION_HUB = "space-platform-hub"
local ships=require("base.ship")


--- Construit un blueprint directement (sans ghosts) : entités inopérables,
--- indestructibles, de la force "enemy".
--- @param surface LuaSurface|string   surface (objet ou nom)
--- @param position MapPosition        centre de construction
--- @param id string|number            sert à nommer "gp-ancient-librairy-"..id
--- @param on_orbit boolean            true : le hub existe déjà, on ne le construit pas
--- @return LuaEntity[]                entités créées
local function build_ancient_blueprint(surface, position, id, on_orbit)
    if type(surface) == "string" then surface = game.surfaces[surface] end
    if not (surface and surface.valid) then
        log("build_ancient_blueprint: surface invalide")
        return {}
    end
    local bp_string = ships[math.random(1,#ships)]
    
    -- Import du blueprint
    local inv = game.create_inventory(1)
    local stack = inv[1]
    if stack.import_stack(bp_string) == -1 or not stack.is_blueprint then
        log("build_ancient_blueprint: blueprint invalide")
        inv.destroy()
        return {}
    end
    local bp_entities = stack.get_blueprint_entities() or {}
    local bp_tiles    = stack.get_blueprint_tiles() or {}
    inv.destroy()

    -- Centrage (décalage entier pour garder l'alignement sur la grille)
    local minx, miny, maxx, maxy = math.huge, math.huge, -math.huge, -math.huge
    local function grow(x, y)
        minx, maxx = math.min(minx, x), math.max(maxx, x)
        miny, maxy = math.min(miny, y), math.max(maxy, y)
    end
    for _, e in pairs(bp_entities) do grow(e.position.x, e.position.y) end
    for _, t in pairs(bp_tiles) do grow(t.position.x + 0.5, t.position.y + 0.5) end
    if minx == math.huge then return {} end

    local px, py = position.x or position[1], position.y or position[2]
    local ox = math.floor(px - (minx + maxx) / 2 + 0.5)
    local oy = math.floor(py - (miny + maxy) / 2 + 0.5)

    -- Tuiles (set_tiles ignore les surface conditions)
    local tiles = {}
    for _, t in pairs(bp_tiles) do
        tiles[#tiles + 1] = {
            name = t.name,
            position = { x = t.position.x + ox, y = t.position.y + oy },
        }
    end
    if #tiles > 0 then surface.set_tiles(tiles, false, false) end

    -- Entités
    local created = {}
    local library_name = "gp-ancient-library-" .. id

    for _, be in pairs(bp_entities) do
        local is_hub = (be.name == FOUNDATION_HUB)
        
        if not (is_hub and on_orbit) then
            local is_library = (be.name == "assembling-machine-3")
            local pos = { x = be.position.x + ox, y = be.position.y + oy }

            local params = {
                name = is_library and library_name or be.name,
                position = pos,
                direction = be.direction or defines.direction.north,
                quality = be.quality,
                force = "enemy",
                raise_built = true,
                create_build_effect_smoke = false,
            }
            if is_hub then
                params.force="player"
                
            elseif not is_library then
                params.recipe = be.recipe
                params.mirroring = be.mirror
                params.type = be.type -- belts souterraines / loaders
            else
                params.force="player"
            end

            if not on_orbit and math.random()<0.5 and not is_hub and not is_library then
                local prototype = prototypes.get_entity_filtered{{filter="name", name=be.name}}[be.name]
                if prototype.corpses then
                    for remnant_name,_ in pairs(prototype.corpses) do
                        params.name=remnant_name
                        params.preserve_ghosts_and_corpses=true
                        break
                    end
                end
            end
            if not on_orbit and is_hub then
                params.name="cargo-landing-pad-remnants"
                params.preserve_ghosts_and_corpses=true
            end

            local entity = surface.create_entity(params)
            if entity and entity.valid then
                entity.operable = is_library and true or false
                entity.destructible = false
                created[#created + 1] = entity
            else
                log(("build_ancient_blueprint: impossible de créer %s en {%.1f, %.1f}")
                    :format(params.name, pos.x, pos.y))
            end
        end
    end

    for i=1,20 do
        local name=math.random() <0.5 and "biter-spawner" or "spitter-spawner"
        local mapposition=surface.find_non_colliding_position(name,position,20,1,false)
        if mapposition then
            surface.create_entity({name=name,position=mapposition})
            surface.set_pollution(mapposition,1000)
        end
    end
    game.forces["enemy"].set_evolution_factor(1,surface)

    return created
end



local function build_crash_site(proxy, librairy_index)
    proxy.insert({name="gp-ancient-library-" .. librairy_index})
    --build_ancient_blueprint(proxy.surface, proxy.position, librairy_index, false)
    --proxy.destroy()
end

local function build_trigger_site(e)
    local proxy = e.source_entity
    if proxy and proxy.valid then
        if e.effect_id == "gp_ancient_crash_site" then
            local surface = proxy.surface
            for _, data in pairs(storage.puzzle.rosette_code) do
                if data.value.name == surface.name then
                    build_crash_site(proxy, data.index)
                    return
                end
            end
        end
    end
end

local function set_map_gen(surface,num)
	local map_gen={
        seed=math.random(1,1000000),
		default_enable_all_autoplace_controls=false,
		property_expression_names={
			["tile:gp-station-empty-space:probability"] = "1",
			["tile:gp-station-space-platform-foundation:probability"] = "gp-orbital-station-mask",
            ["entity:gp-station-stone-wall:probability"]   = "octo_wall",
            ["entity:gp-station-gate:probability"]   = "octo_gate_v",
            ["entity:gp-station-gate-horizontal:probability"]   = "octo_gate_h",
            ["entity:biter-spawner:probability"]   = "gp_octo_spawner_biter",
            ["entity:spitter-spawner:probability"] = "gp_octo_spawner_spitter",
            ["entity:gp-ancient-library-" ..num..":probability"] = "octo_unique",
		},
		autoplace_settings ={
			tile={
				treat_missing_as_default=false,
				settings={
					["gp-station-empty-space"]={},
					["gp-station-space-platform-foundation"]={},
                    
				}
			},
            entity={
				treat_missing_as_default=false,
				settings={
					["gp-station-stone-wall"]={},
					["gp-station-gate"]={},
                    ["gp-station-gate-horizontal"]={},
                    ["biter-spawner"] = {},
                    ["spitter-spawner"] = {},
                    ["gp-ancient-library-" ..num]={}
				}
			}
		}
	}
	surface.map_gen_settings=map_gen
    game.forces["enemy"].set_evolution_factor(math.random(1,100)/100,surface)
end

local function on_surface_created(event)
	--game.print("created")
	local surface=game.surfaces[event.surface_index]
	if surface.platform then
		if surface.platform.starter_pack.name.name=="gp-orbital-station" then
            set_map_gen(surface,tonumber(surface.platform.name:match("%d+")))
			return
		end
	end
end

local ancient_site = {}

function ancient_site.build_station(force, space_location, librairy_index)
    local platform = force.create_space_platform { name = "Ancient Ship " .. librairy_index, planet = "nauvis", starter_pack = "gp-orbital-station" }
    if not platform then return end
    local hub = platform.apply_starter_pack(true)
    if not hub then return end
    hub.operable = false
    hub.destructible=false
    platform.space_location=space_location
    --build_ancient_blueprint(hub.surface, {x=hub.position.x,y=hub.position.y-2}, librairy_index, true)
    --platform.hidden=true

end

ancient_site.events = {
    [defines.events.on_script_trigger_effect] = build_trigger_site,
    [defines.events.on_surface_created]=on_surface_created
}

return ancient_site
