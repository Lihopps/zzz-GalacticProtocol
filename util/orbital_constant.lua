local function get_projectile()
  local projectiles={}
  if data then
    for name,proto in pairs(data.raw.ammo) do
      if proto.ammo_category=="rocket" or proto.ammo_category=="artillery-shell" then
        projectiles[name]=proto.ammo_type.action.action_delivery.projectile
      end
    end
  else
    for name,proto in pairs(prototypes.item) do
      if proto.ammo_category then
        if proto.ammo_category.name=="rocket" or proto.ammo_category.name=="artillery-shell" then
          local action=proto.get_ammo_type().action
          projectiles[name]=action[1].action_delivery[1].projectile
        end
      end
    end
  end

  return projectiles
end

return {
  ---------------------------------------------------------------------------
  -- Cannon : ORBITAL CANNON
  ---------------------------------------------------------------------------

  -- Noms de prototypes
  CANNON   = "orbital-artillery-cannon",       -- le furnace (le canon)
  CATEGORY = "orbital-artillery-firing",       -- catégorie de recette dédiée
  RECIPE   = "orbital-artillery-",         -- recette "tirer un obus"
  DUMMY    = "orbital-artillery-dummy",        -- produit factice (vidé par le script)
  TOOL     = "orbital-targeting-tool",         -- outil de sélection (mode manuel)
  INPUT    = "orbital-targeting-tool-input",   -- raccourci clavier

  -- Munitions
  --SHELL = "artillery-shell",
  --DEFAULT_PROJECTILE = "artillery-projectile",
  -- item d'obus -> projectile créé sur la planète (ajouter les obus spéciaux ici)
  SHELL_PROJECTILES = get_projectile(),
  -- {
  --   ["artillery-shell"] = "artillery-projectile",
  --   ["atomic-bomb"]="atomic-rocket",
  --   ["gp-hydrogen-bomb"]="gp-hydrogen-bomb-rocket",

  -- },

  -- Tir
  FIRE_TIME = 15,          -- s : durée de la recette = durée de l'animation 
  LAUNCH_DISTANCE = 120,  -- tiles : d'où "arrive" le projectile 
  PROJECTILE_SPEED = 1,   -- tiles/tick
  FIRE_TIMEOUT = 60 * 40, -- ticks : abandon si le craft ne finit pas (pas d'obus / énergie)
  ORDER_TIMEOUT = 60 * 60,-- ticks : durée de vie d'un ordre manuel non servi

  -- Mode auto
  TARGET_TYPES = { "unit-spawner", "turret" }, -- nids + vers/tourelles ennemies

  ---------------------------------------------------------------------------
  -- Radar : ORBITAL RADAR
  ---------------------------------------------------------------------------

  RADAR="orbital-radar",
  RADAR_CATEGORY="orbital-scanning",
  RADAR_TIME=5,
  RECIPE_RADAR="orbital-scanning"



}