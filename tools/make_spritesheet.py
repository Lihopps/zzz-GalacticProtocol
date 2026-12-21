#!/usr/bin/env python3
"""
make_spritesheet.py -- assemble les rendus par couches en atlas Factorio + Lua.

Entrée  : dossier produit par  build_cannon.py -- --render   (plan.json + <couche>/*.png)
Sortie  : <couche>.png (un atlas par couche, rogné au plus juste)
          orbital_cannon_graphics.lua  (graphics_set complet avec working_visualisations)
          preview_pasN.png (optionnel) : recomposition d'un pas de l'animation

Usage :
  pip install pillow numpy
  python3 make_spritesheet.py --out ./out --dest ./graphics \\
      --mod-path "__MON_MOD__/graphics/orbital-cannon/" --preview 1,150,221,225

Plage de pas : si le rendu a été fait avec  build_cannon.py --steps A-B , plan.json décrit
une animation de B-A+1 pas ; ce script en déduit seul la longueur, la durée et les séquences.
Dans ce cas, --preview 1 = premier pas de la plage.

Limites Factorio respectées (doc API 2.1) :
  * fichier source <= 8192 px par côté  -> line_length calculé pour ne pas dépasser
  * une image (frame) <= 4096 px
  * animation <= 255 pas (longueur de frame_sequence)
"""

import argparse
import json
import math
import os
import sys

import numpy as np
from PIL import Image

MAX_ATLAS_PX = 8192
PAD = 2


def to_shadow(im):
    """Ombre : noir pur, la transparence porte l'intensité."""
    a = np.array(im.getchannel("A"))
    a = np.where(a >= 6, a, 0).astype(np.uint8)          # coupe le bruit du receveur d'ombre
    z = Image.new("L", im.size, 0)
    return Image.merge("RGBA", (z, z, z, Image.fromarray(a, "L")))


def to_glow(im):
    """Couche lumineuse : l'alpha vient de la luminosité (le noir devient transparent)."""
    a = np.array(im.convert("RGBA")).astype(np.uint8)
    lum = a[..., :3].max(axis=2)
    lum = np.where((a[..., 3] > 0) & (lum >= 6), lum, 0)     # coupe le bruit et la zone hors rendu
    a[..., 3] = lum
    return Image.fromarray(a, "RGBA")


def load_layer(out, layer, size, allow_missing):
    n = len(layer["keys"])
    frames = []
    for i in range(1, n + 1):
        path = os.path.join(out, layer["name"], f"{layer['name']}_{i:03d}.png")
        if not os.path.exists(path):
            if not allow_missing:
                sys.exit(f"Image manquante : {path}\n(relance le rendu complet, ou --allow-missing pour un test)")
            im = Image.new("RGBA", (size, size), (0, 0, 0, 0))
        else:
            im = Image.open(path).convert("RGBA")
        if layer["kind"] == "shadow":
            im = to_shadow(im)
        elif layer["kind"] == "glow":
            im = to_glow(im)
        frames.append(im)
    return frames


def union_bbox(frames):
    box = None
    for im in frames:
        b = im.getchannel("A").getbbox()
        if b is None:
            continue
        box = b if box is None else (min(box[0], b[0]), min(box[1], b[1]), max(box[2], b[2]), max(box[3], b[3]))
    return box


def lua_list(values, per_line=40):
    return ",\n".join("  " + ", ".join(str(v) for v in values[i:i + per_line])
                      for i in range(0, len(values), per_line))


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--out", default="./out")
    ap.add_argument("--dest", default="./graphics")
    ap.add_argument("--mod-path", default="__MON_MOD__/graphics/orbital-cannon/")
    ap.add_argument("--allow-missing", action="store_true", help="images absentes = transparent (test)")
    ap.add_argument("--preview", default="", help="pas à recomposer, ex: 1,150,221,225")
    args = ap.parse_args()

    with open(os.path.join(args.out, "plan.json"), encoding="utf-8") as fh:
        plan = json.load(fh)

    px, tile = plan["frame_px"], plan["tile_px"]
    steps, step_ticks = plan["total_steps"], plan["step_ticks"]
    if steps > 255:
        sys.exit("frame_sequence > 255 : limite Factorio dépassée")
    if px > 4096:
        sys.exit("image > 4096 px : limite Factorio dépassée")
    cx_shift, cy_shift = plan["canvas_shift"]
    scale = 32.0 / tile                       # 64 px/tile -> 0.5 ; 128 px/tile -> 0.25
    os.makedirs(args.dest, exist_ok=True)

    info = {}
    total_bytes = 0
    for layer in plan["layers"]:
        frames = load_layer(args.out, layer, px, args.allow_missing)
        box = union_bbox(frames)
        if box is None:
            print(f"  ! couche '{layer['name']}' vide, ignorée")
            continue
        x0, y0 = max(0, box[0] - PAD), max(0, box[1] - PAD)
        x1, y1 = min(px, box[2] + PAD), min(px, box[3] + PAD)
        w, h = x1 - x0, y1 - y0
        crops = [im.crop((x0, y0, x1, y1)) for im in frames]
        n = len(crops)
        line_length = max(1, min(n, MAX_ATLAS_PX // w))
        rows = math.ceil(n / line_length)
        if rows * h > MAX_ATLAS_PX:
            sys.exit(f"atlas '{layer['name']}' trop grand ({line_length * w}x{rows * h})")
        atlas = Image.new("RGBA", (line_length * w, rows * h), (0, 0, 0, 0))
        for i, c in enumerate(crops):
            atlas.paste(c, ((i % line_length) * w, (i // line_length) * h))
        atlas.save(os.path.join(args.dest, f"{layer['name']}.png"), optimize=True)
        total_bytes += w * h * 4 * n
        # centre du rognage par rapport au centre du canevas, en tiles (y vers le bas)
        shift = ((x0 + x1) / 2 - px / 2) / tile + cx_shift, ((y0 + y1) / 2 - px / 2) / tile + cy_shift
        info[layer["name"]] = dict(layer=layer, w=w, h=h, n=n, line_length=line_length,
                                   shift=shift, box=(x0, y0, x1, y1), frames=crops)
        print(f"  {layer['name']:8s} {n:3d} état(s) de {w}x{h}px  (atlas {line_length * w}x{rows * h})")

    print(f"Mémoire vidéo estimée : {total_bytes / 1e6:.1f} Mo")

    # ------------------------------------------------------------------ Lua --
    speed_expr = "ANIMATION_SPEED"

    def anim_block(name, extra="", with_sequence=True, indent="    "):
        d = info[name]
        seq = f"{indent}  frame_sequence = seq_{name},\n" if with_sequence and d["n"] > 1 else ""
        return (f"{indent}{{\n"
                f"{indent}  filename = ROOT .. \"{name}.png\",\n"
                f"{indent}  width = {d['w']}, height = {d['h']},\n"
                f"{indent}  frame_count = {d['n']},\n"
                f"{indent}  line_length = {d['line_length']},\n"
                f"{seq}"
                f"{indent}  animation_speed = {speed_expr},\n"
                f"{indent}  scale = SCALE,\n"
                f"{indent}  shift = {{ {d['shift'][0]:.5f} * K, {d['shift'][1]:.5f} * K }},\n"
                f"{extra}"
                f"{indent}  priority = \"high\",\n"
                f"{indent}}}")

    seq_defs = []
    for name, d in info.items():
        if d["n"] > 1:
            seq_defs.append(f"local seq_{name} = {{\n{lua_list(d['layer']['sequence'])}\n}}\n")

    if "base" not in info:
        sys.exit("Couche 'base' absente : rends toutes les couches (--layers all) avant d'assembler.")
    static_layers = [anim_block("base", with_sequence=False)]
    if "shadow" in info:
        static_layers.append(anim_block("shadow", extra="      draw_as_shadow = true,\n", with_sequence=False))

    visualisations = []
    for name, d in info.items():
        if name in ("base", "shadow"):
            continue
        extra = ""
        if d["layer"]["kind"] == "glow":
            extra = "      draw_as_glow = true,\n      blend_mode = \"additive\",\n"
        order = max(1, int(d["layer"]["order"]))
        visualisations.append(
            f"  {{ -- {name}\n"
            f"    always_draw = true,\n"
            f"    constant_speed = true,\n"
            f"    secondary_draw_order = {order},\n"
            f"    animation =\n{anim_block(name, extra=extra, indent='    ')},\n"
            f"  }}")

    fire_s = plan["fire_seconds"]
    lua = f"""-- orbital_cannon_graphics.lua  (généré par make_spritesheet.py -- ne pas éditer à la main)
--
-- Animation de {steps} pas x {step_ticks} ticks = {steps * step_ticks} ticks = {fire_s:g} s, découpée en COUCHES :
--   * le socle (base + ombre) = UNE image haute définition (animation / idle_animation)
--   * chaque pièce mobile = un working_visualisation avec SA frame_sequence
--     (constant_speed = true : vitesse fixe, indépendante de la vitesse de la machine)
-- => la recette doit durer {fire_s:g} s (energy_required = {fire_s:g}).
--
-- Utilisation dans le prototype du canon :
--   local G = require("orbital_cannon_graphics")
--   cannon.graphics_set = {{
--     animation = G.animation,
--     idle_animation = G.idle_animation,
--     working_visualisations = G.working_visualisations,
--   }}
--
-- CALIBRATION (à faire une fois en jeu) : lance un tir avec un chronomètre.
-- Si le cycle dure T secondes au lieu de {fire_s:g}, mets  CALIBRATION = T / {fire_s:g}  (>1 = plus rapide).
-- SPEED_DIVISOR = 1 : animation_speed = 1 <=> 1 image par tick (60 images/s). Mets 2 si le jeu
-- divise la vitesse par 2 pour les crafting machines (cycle deux fois trop long).

local ROOT = "{args.mod_path}"

-- REDIMENSIONNER LE CANON : change UNIQUEMENT SCALE. Les "shift" sont en tiles (ils ne suivent pas
-- scale) et chaque couche se redimensionne autour de son propre centre : il faut donc multiplier
-- tous les shift par le même facteur K pour que les couches restent alignées (c'est fait ci-dessous).
local BASE_SCALE = {scale:g}      -- échelle du rendu : 32 / pixels par tile ({tile} px/tile)
local SCALE = BASE_SCALE
local K = SCALE / BASE_SCALE

local STEP_TICKS = {step_ticks}
local SPEED_DIVISOR = 1
local CALIBRATION = 1.0
local ANIMATION_SPEED = (SPEED_DIVISOR / STEP_TICKS) * CALIBRATION

{chr(10).join(seq_defs)}
-- Socle statique : 1 seule image (la même à l'arrêt et en marche)
local static_animation = {{
  layers = {{
{(","+chr(10)).join(static_layers)},
  }},
}}

-- Pièces mobiles : dessinées même à l'arrêt (always_draw)
local working_visualisations = {{
{(","+chr(10)).join(visualisations)},
}}

return {{
  animation = static_animation,
  idle_animation = static_animation,
  working_visualisations = working_visualisations,
}}
"""
    with open(os.path.join(args.dest, "orbital_cannon_graphics.lua"), "w", encoding="utf-8") as fh:
        fh.write(lua)

    # -------------------------------------------------------------- aperçus --
    for token in [t for t in args.preview.split(",") if t.strip()]:
        step = int(token)
        bg = Image.new("RGBA", (px, px), (58, 52, 60, 255))
        for layer in plan["layers"]:
            name = layer["name"]
            if name not in info:
                continue
            d = info[name]
            idx = 0 if d["n"] == 1 else layer["sequence"][step - 1] - 1
            x0, y0, _, _ = d["box"]
            canvas = Image.new("RGBA", (px, px), (0, 0, 0, 0))
            canvas.paste(d["frames"][idx], (x0, y0))
            bg = Image.alpha_composite(bg, canvas)
        bg.save(os.path.join(args.dest, f"preview_pas{step:03d}.png"))
        print(f"  aperçu : preview_pas{step:03d}.png")

    print(f"écrit : {args.dest}/<couche>.png et orbital_cannon_graphics.lua")


if __name__ == "__main__":
    main()
