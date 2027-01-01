# mod-generator — icônes d'items Factorio

```
specs/nom.json  →  Blender (rig fixe)  →  renders/nom.png  →  post-traitement  →  out/graphics/icons/nom.png
```

## Installation

- Python 3.9+ et Blender 3.6+ (testé en conception pour 3.6 → 4.x)
- `pip install pillow numpy`
- Si Blender n'est pas détecté automatiquement, renseigne son chemin dans `config.json` (clé `"blender"`),
  par ex. `"C:\\Program Files\\Blender Foundation\\Blender 4.2\\blender.exe"`.

## Utilisation

```
python build.py check                 # valide toutes les specs (sans Blender)
python build.py build                 # rend + post-traite ce qui a changé
python build.py build kyrite-shard    # un seul item
python build.py build --samples 32    # rendu rapide pour itérer
python build.py build --blend         # sauvegarde renders/<nom>.blend (pour inspecter la scène dans Blender)
python build.py post                  # refait uniquement le post-traitement (sans Blender)
python build.py preview               # planche de contrôle out/preview.png
python build.py list                  # état de chaque item
python build.py import bundle.json    # éclate un bundle de specs (artefact) dans specs/ (--overwrite pour remplacer)
python build.py calibrate             # compare tes icônes aux vanilla de reference/ et propose des réglages
```

**Cache à deux niveaux** : changer une spec re-rend uniquement cet item ; changer `config.json > post`
ne relance que le post-traitement (instantané). Modifier un fichier de `blender/` re-rend tout.

## Sorties

| Dossier | Contenu |
|---|---|
| `renders/` | PNG bruts 256×256 de Blender (fond transparent) |
| `out/graphics/icons/` | bande de mipmaps 120×64 (64+32+16+8) → `icon_size = 64, icon_mipmaps = 4` |
| `out/graphics/icons_64/` | icône 64×64 seule |
| `out/preview.png` | planche de contrôle (2×, 1×, 0.5×) |

## Format d'une spec

```json
{
  "rotate": [0, 0, 0],
  "bevel": 0.03,
  "view": {"elevation": 40, "azimuth": 25},
  "groups": {"engine": {"pos": [0, 0, -0.2], "rot": [0, 0, 0]}},
  "parts": [
    {"prim": "crystal", "pos": [0,0,0], "scale": [1,1,1], "rot": [0,0,0],
     "mat": "crystal", "color": "#9b5de5", "emit": 0.5,
     "params": {"tip": 0.3}, "radial": 1, "array": {"count": 1, "offset": [0,0,0]},
     "bevel": 0.02, "shade": "auto", "group": "engine"}
  ]
}
```

Convention : Z vers le haut, un objet tient dans ~[-1, 1]. Chaque primitive fait ~1 unité (rayon 0.5, hauteur 1) avant `scale`.

- **Haut niveau** : `rotate` (rotation en degrés de tout l'objet autour de X, Y, Z ; toujours en première clé) · `bevel` (largeur de biseau, déf. 0.03) · `view` (déf. 40° / 25°) · `groups` (sous-ensembles : `{nom: {pos, rot}}`)
- **Par pièce** : `radial` = N copies tournées autour de Z · `array` = copies décalées · `shade` = `auto`|`flat`|`smooth` · `bevel` = surcharge (0 = aucun) · `group` = nom d'un groupe : la pièce est exprimée dans le repère de ce groupe

### Primitives (`prim`) et `params`

| prim | params |
|---|---|
| `box`, `plate` | — |
| `cylinder` | `segments` (32) — mettre 6 pour un prisme hexagonal |
| `cone` | `segments`, `tip_radius` (0) |
| `sphere` | `segments` (32) |
| `torus` | `minor` (0.12) rayon du tube, `segments`, `sides` |
| `gear` | `teeth` (12), `root` (0.42) rayon de fond, `hole` (0) rayon du trou |
| `pipe` | `inner` (0.35) rayon intérieur, `segments` |
| `rock` | `seed` (1), `amp` (0.30), `freq` (2.2), `subdiv` (2) |
| `coil` | `turns` (6), `wire` (0.05) |
| `crystal` | `sides` (6), `tip` (0.3) hauteur de la pointe, `bottom_tip` (0), `taper` (1) |
| `dome` | `segments` — demi-sphère, base plate en z=0, sommet en z=0.5 |
| `capsule` | `cap` (0.25) hauteur des calottes, `segments` — cylindre à bouts arrondis, hauteur totale 1 |
| `frustum` | `top` ([0.6, 0.6]) — boîte qui se resserre vers +Z (lingots, trémies) |
| `wedge` | `top` (0) — prisme triangulaire (rampe, aileron) ; `top` > 0 donne un trapèze |
| `arc` | `angle` (90), `minor` (0.1), `sides` — tuyau coudé, centre de l'anneau à l'origine, de +X vers +Y |
| `lathe` | `profile` [[r, z], …] (r dans [0, 0.5], z dans [-0.5, 0.5]), `segments` — révolution d'un profil : bouteilles, tuyères, moteurs. Une boucle fermée donne une paroi épaisse |
| `extrude` | `points` [[x, y], …] dans [-0.5, 0.5] — silhouette plane extrudée selon Z (le scale Z = épaisseur) : coques, ailes, supports |
| `path` | `points` [[x, y, z], …], `radius` (0.05), `closed`, `sides` — tube lisse (Catmull-Rom) : câbles, tuyaux. Laisser `scale` à [1,1,1] |

### Matériaux (`mat`)

`metal`, `dark_metal`, `rusty_metal`, `plastic`, `rubber`, `rock`, `crystal`, `glass`, `energy`
(`emit` = force d'émission, surcharge la valeur du preset). Définis dans `pipeline/vocab.py`.

## Calibrer le style Factorio

Les réglages livrés (`config.json > post` et `blender/rig.py`) sont un **preset calibré** sur 4 icônes vanilla
(assembling-machine-1, cargo-landing-pad, iron-chest, stone-brick) comparées à 5 icônes générées :

| Mesure | Vanilla | Avant | Preset (simulé) |
|---|---|---|---|
| Remplissage du cadre | 0.94 | 0.78 | ≈ 0.92 (`fill`) |
| Saturation | 0.26 | 0.41 | ≈ 0.30 (`saturation` 0.60) |
| Noirs profonds (p5) | 19 | 25 | ≈ 18 (`curve` 0.32) |
| Hautes lumières (p95) | 215 | 192 | ≈ 197 post + éclairage `KEY` 4.6 (à vérifier au re-rendu) |

Pour refaire ou affiner la calibration :

1. Copie 3-4 icônes **vanilla** (64 px, ou bande de mipmaps) dans `reference/`.
2. `python build.py calibrate` : tableau vanilla vs toi, et valeurs proposées pour `config.json > post`.
3. `python build.py post` (instantané) puis `python build.py preview` pour juger à l'œil (les vanilla sont marquées `[ref]`).
4. Ajuste dans cet ordre :
   - **Ton** : `config.json > post` (`saturation`, `contrast`, `curve`, `gain`, `tint`) → instantané
   - **Contour / ombre / cadrage** : `outline_*`, `shadow_*`, `fill` dans `post` → instantané
   - **Éclairage** : `blender/rig.py` (`KEY`, `FILL`, `RIM`, `WORLD`) → re-rend tout. `calibrate` indique quand il faut le toucher

Note : `curve` est une courbe en S (0 = aucune) qui assombrit les noirs et éclaircit les hautes lumières sans changer la luminosité moyenne.

## Ajouter une primitive ou un matériau

- Matériau : une ligne dans `MATERIALS` de `pipeline/vocab.py`.
- Primitive : une fonction dans `blender/primitives.py` (retourne un `bmesh`), l'ajouter à `BUILDERS`
  et à `PRIMS` dans `pipeline/vocab.py`.

## Brancher l'IA (étape suivante)

L'IA n'a qu'une seule sortie à produire : un fichier JSON déposé dans `specs/`. Le reste est automatique.
L'artefact « Générateur de specs » produit ces fichiers (`rotate` toujours en première clé) : télécharge une spec seule (`nom.json`, à mettre dans `specs/`)
ou le bundle de toute la session (`python build.py import specs_bundle.json`).


## Entités (machines animées) — nouveau

Une spec avec `"type": "assembling-machine"` (ou `furnace`, `lab`, …) est traitée comme une **entité** :
`python build.py build` produit des planches d'animation et le **Lua graphique** (rien d'autre : pas d'énergie, de recette, etc.).

```
specs/ma-machine.json ──► Blender (render_entity.py) ──► renders/ma-machine/<état>/<direction>/<calque>/NNN.png
                                     └─► étirement + réduction + étalonnage ──► out/graphics/entity/ma-machine/*.png
                                                                              ├─► out/lua/ma-machine-graphics.lua
                                                                              └─► out/preview/ma-machine.gif
```

### Clés de la spec

```json
{
  "rotate": [0, 0, 0],
  "type": "assembling-machine",
  "meta": {"description": "...", "context": "...", "detail": "14-20", "prompt": "...", "history": ["plus pointu"], "anim_wish": "...", "guide": "v5"},
  "entity": {"tiles": [3, 3], "ppt": 64, "pad": 0.5, "extra": 1, "orient": 1, "shadow": true, "glow": true,
             "animate": true, "frames": 32, "speed": 0.5, "validated": true},
  "parts": [{"prim": "gear", "anim": {"type": "rotate", "axis": "z", "turns": 2}}, ...]
}
```

- `meta` : le **prompt IA** (description, contexte, niveau de détail, prompt envoyé, retouches successives, souhait d'animation, version du guide). Il sert à reprendre une spec plus tard ; il **n'influence jamais le rendu** (modifier `meta` ne relance rien).
- `entity` : `tiles` [L, H] · `ppt` pixels par case (32 ou 64) · `pad` marge en cases · `extra` hauteur en plus en cases · `orient` 1 ou 4 · `shadow` · `glow` · `animate` · `frames` · `speed` (= `animation_speed`, 1 = 60 images/s) · `validated`.
- `anim` (par pièce) : `rotate {axis, turns}` (tours entiers par boucle) · `slide {axis, amp, cycles}` (va-et-vient ±amp) · `pulse {min, cycles}` (la lueur pulse). `axis` est dans le repère local de la pièce, `phase` (0-1) est facultatif. Mouvement : `M = groupe · T · R · Anim(t) · S`.

### Ce que fait le rendu
- L'objet est **mis à l'échelle pour remplir l'emprise** (`entity.fill` = 94 %), posé sur le sol (z = 0) et centré.
- Caméra orthographique inclinée (`entity.elevation` = 60°), puis image **étirée verticalement de 1/sin(élévation)** : le sol est carré comme dans Factorio. Largeur d'une image = (L + 2·pad) × ppt ; hauteur = (H + 2·pad + extra) × ppt.
- Trois **calques** par image : `main` (machine), `glow` (uniquement les pièces émissives, `emit` ≥ 0,5 ou pulsation, ajouté en additif) et `shadow` (ombre projetée au sol, noire, opacité `shadow_opacity`).
- `orient: 4` : 4 directions (rotation de 90° autour du centre, sens horaire vu de dessus) — emprise **carrée** seulement.
- `lab` : état `off` supplémentaire (image figée, lueurs réduites à `off_emit`).
- Planches : `sheet_columns` images par ligne.

### Lua généré
- `assembling-machine`, `furnace` → `graphics_set.animation` (une table `north/east/south/west` si 4 orientations).
- `lab` → `on_animation` et `off_animation`.
- Chaque calque : `filename`, `width`, `height`, `frame_count`, `line_length`, `scale = 32 / ppt`, `shift = {0, -extra/2}`, et `draw_as_glow` / `draw_as_shadow` pour les calques correspondants. `animation_speed` est sur le premier calque.
- Le dossier du mod pour les chemins `__mod__/...` se règle dans `config.json > entity > mod`.
- Autres types (`generator`, `beacon`, `radar`, `mining-drill`, `container`) : les sprites sont générés, **pas le Lua** (format à vérifier dans la doc avant de l'écrire).

### Cache
- Changer la spec (hors `meta`, `speed`, `validated`) ou le rig → re-rendu de l'entité.
- Changer `config.json > post` ou `entity.shadow_opacity`, `sheet_columns`, `mod` → ré-assemblage seul, sans Blender (`python build.py post`).
- `python build.py build --samples 16` accélère un rendu d'essai (qualité du calque `main`).

### Avertissements affichés
animation demandée sans mouvement · 4 orientations sur emprise non carrée · lueur sans pièce émissive · type sans Lua · **sprite coupé au bord** (augmente `extra` ou `pad`).

### À valider en jeu
Le décalage `shift`, l'alignement du sol sur la grille et la position de l'ombre n'ont pas pu être testés dans Factorio : valide-les sur une première machine, puis ajuste `elevation`, `fill`, `pad`, `extra`.
