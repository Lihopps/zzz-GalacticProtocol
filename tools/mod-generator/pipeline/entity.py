"""Entités : paramètres, job Blender, assemblage des planches d'animation, Lua graphique, aperçu GIF.

Conventions (identiques à celles de l'artefact « Générateur de specs »)
  largeur d'une image  = (cases_L + 2*marge) * pixels_par_case
  hauteur d'une image  = (cases_H + 2*marge + hauteur_en_plus) * pixels_par_case
  scale Lua            = 32 / pixels_par_case
  shift Lua            = [0, -hauteur_en_plus / 2]   (le centre du sprite est au-dessus du centre de l'entité)
Le sol est carré (comme dans Factorio) : la caméra est inclinée puis l'image est étirée verticalement de 1/sin(élévation).
"""
import json
import math
from pathlib import Path

import numpy as np
from PIL import Image

from . import postprocess as pp
from .vocab import MATERIALS

LUA_TYPES = ("assembling-machine", "furnace", "lab")   # formats graphiques vérifiés dans la doc 2.1
DIRS = {"north": 0, "east": -90, "south": -180, "west": -270}   # rotation Z (horaire vue de dessus)
GLOW_MIN = 0.5


# ------------------------------------------------------------------- lecture du spec
def spec_type(spec):
    return spec.get("type") or (spec.get("entity") or {}).get("type") or "item"


def is_entity(spec):
    return spec_type(spec) != "item"


def has_anim(spec):
    return any(p.get("anim") for p in spec.get("parts", []))


def has_glow_parts(spec):
    for p in spec.get("parts", []):
        emit = p.get("emit", MATERIALS.get(p.get("mat", "metal"), {}).get("emit", 0.0))
        pulse = (p.get("anim") or {}).get("type") == "pulse"
        if emit >= GLOW_MIN or pulse:
            return True
    return False


def params(spec, cfg):
    """Tout ce qui se déduit du spec + config pour une entité."""
    e = spec.get("entity") or {}
    tiles = e.get("tiles", [3, 3])
    ppt, pad, extra = e.get("ppt", 64), float(e.get("pad", 0.5)), float(e.get("extra", 1.0))
    typ = spec_type(spec)
    warnings = []

    animated = bool(e.get("animate", False))
    if animated and not has_anim(spec):
        warnings.append("animation demandée mais aucune pièce n'a de mouvement (« anim ») : une seule image sera générée")
        animated = False
    frames = int(e.get("frames", 32)) if animated else 1

    orient = 4 if e.get("orient", 1) == 4 else 1
    if orient == 4 and tiles[0] != tiles[1]:
        warnings.append("4 orientations avec une emprise non carrée : l'emprise des directions est/ouest est fausse")
    glow = bool(e.get("glow", has_glow_parts(spec)))
    if glow and not has_glow_parts(spec):
        warnings.append("lueur demandée mais aucune pièce émissive : calque glow ignoré")
        glow = False
    if typ not in LUA_TYPES:
        warnings.append(f"type « {typ} » : sprites générés, mais pas de Lua graphique pour l'instant (formats vérifiés : {', '.join(LUA_TYPES)})")

    W = round((tiles[0] + 2 * pad) * ppt)
    H = round((tiles[1] + 2 * pad + extra) * ppt)
    k, elev = cfg["supersample"], cfg["elevation"]
    raw = (round(W * k), max(1, round(H * math.sin(math.radians(elev)) * k)))
    cols = min(frames, cfg["sheet_columns"])

    states = ["working"] + (["off"] if typ == "lab" else [])
    dirs = list(DIRS) if orient == 4 else [None]
    return {"type": typ, "name": None, "tiles": tiles, "ppt": ppt, "pad": pad, "extra": extra, "animated": animated,
            "frames": frames, "speed": float(e.get("speed", 0.5)), "orient": orient, "shadow": bool(e.get("shadow", True)),
            "glow": glow, "W": W, "H": H, "raw": raw, "cols": cols, "rows": -(-frames // cols),
            "states": states, "dirs": dirs, "warnings": warnings}


def layers_for(p, state):
    ls = ["main"]
    if p["glow"] and state == "working":
        ls.append("glow")
    if p["shadow"]:
        ls.append("shadow")
    return ls


def build_job(spec_path, out_dir, p, cfg):
    renders = []
    for state in p["states"]:
        for d in p["dirs"]:
            if state == "working":
                times = [i / p["frames"] for i in range(p["frames"])] if p["animated"] else [0.5]
                scale = 1.0
            else:
                times, scale = [0.5], cfg["off_emit"]          # lab éteint : image figée, lueurs réduites
            renders.append({"state": state, "dir": d or "single", "rot_z": DIRS[d] if d else 0,
                            "times": times, "emit_scale": scale, "layers": layers_for(p, state)})
    return {"spec": str(spec_path), "out_dir": str(out_dir), "tiles": p["tiles"], "pad": p["pad"], "extra": p["extra"],
            "elevation": cfg["elevation"], "azimuth": cfg["azimuth"], "fill": cfg["fill"], "raw_size": list(p["raw"]),
            "samples": cfg["samples"], "glow_samples": cfg["glow_samples"], "shadow_samples": cfg["shadow_samples"],
            "glow_gain": cfg["glow_gain"], "use_anim": True, "renders": renders}


# ------------------------------------------------------------------- planches
def sprite_name(name, state, d, layer):
    return f"{name}-{state}" + (f"-{d}" if d else "") + ("" if layer == "main" else f"-{layer}") + ".png"


def assemble(raw_dir, dest_dir, name, p, post_cfg, cfg):
    """Étire + réduit chaque image brute, applique l'étalonnage, assemble les planches. Retourne (fichiers, avertissements)."""
    dest_dir = Path(dest_dir)
    dest_dir.mkdir(parents=True, exist_ok=True)
    W, H = p["W"], p["H"]
    files, warnings = [], []
    for state in p["states"]:
        n = p["frames"] if state == "working" else 1
        cols = p["cols"] if state == "working" else 1
        rows = -(-n // cols)
        for d in p["dirs"]:
            for layer in layers_for(p, state):
                sheet = Image.new("RGBA", (cols * W, rows * H), (0, 0, 0, 0))
                for i in range(n):
                    src = Path(raw_dir) / state / (d or "single") / layer / f"{i:03d}.png"
                    img = pp.resize_premult(Image.open(src).convert("RGBA"), (W, H))   # étirement vertical + réduction
                    if layer == "main":
                        img = pp.sharpen(pp.grade(img, post_cfg), post_cfg["sharpen"])
                        a = np.asarray(img.getchannel("A"))
                        if i == 0 and d in (None, "north") and (a[0].max() > 24 or a[-1].max() > 24 or a[:, 0].max() > 24 or a[:, -1].max() > 24):
                            warnings.append(f"sprite {state} coupé au bord : augmente « hauteur en plus » ou la marge")
                    elif layer == "shadow":
                        a = np.asarray(img.getchannel("A"), dtype=np.float32) * cfg["shadow_opacity"]
                        img = Image.fromarray(np.dstack([np.zeros((H, W, 3), np.uint8), a.astype(np.uint8)]))
                    sheet.paste(img, ((i % cols) * W, (i // cols) * H))
                out = dest_dir / sprite_name(name, state, d, layer)
                sheet.save(out)
                files.append(out)
    return files, warnings


# ------------------------------------------------------------------- Lua graphique
def _lua(v, ind=0):
    sp, sp2 = "  " * ind, "  " * (ind + 1)
    if isinstance(v, bool):
        return "true" if v else "false"
    if isinstance(v, str):
        return json.dumps(v)
    if isinstance(v, (int, float)):
        return str(int(v)) if float(v).is_integer() else str(round(v, 4))
    if isinstance(v, list):
        if any(isinstance(x, dict) for x in v):
            return "{\n" + ",\n".join(sp2 + _lua(x, ind + 1) for x in v) + "\n" + sp + "}"
        return "{" + ", ".join(_lua(x) for x in v) + "}"
    return "{\n" + ",\n".join(f"{sp2}{k} = {_lua(x, ind + 1)}" for k, x in v.items()) + "\n" + sp + "}"


def lua_text(name, p, cfg):
    """Partie graphique uniquement : graphics_set (machines, fours) ou on/off_animation (labo)."""
    mod = cfg["mod"]
    base = lambda state, d: f"__{mod}__/graphics/entity/{name}/{name}-{state}" + (f"-{d}" if d else "")
    shift = [0, -p["extra"] / 2]
    files = []

    def layers(state, d):
        still = state != "working"
        fc, cols = (1, 1) if still else (p["frames"], p["cols"])
        common = {"priority": "high", "width": p["W"], "height": p["H"], "frame_count": fc, "line_length": cols,
                  "scale": 32 / p["ppt"], "shift": shift}
        b = base(state, d)
        first = {"filename": b + ".png", **common}
        if not still and p["animated"]:
            first["animation_speed"] = p["speed"]
        out = [first]
        files.append(b + ".png")
        if "glow" in layers_for(p, state):
            out.append({"filename": b + "-glow.png", **common, "draw_as_glow": True, "blend_mode": "additive"})
            files.append(b + "-glow.png")
        if p["shadow"]:
            out.append({"filename": b + "-shadow.png", **common, "draw_as_shadow": True})
            files.append(b + "-shadow.png")
        return {"layers": out}

    if p["type"] == "lab":
        body = {"on_animation": layers("working", None), "off_animation": layers("off", None)}
    elif p["type"] in ("assembling-machine", "furnace"):
        anim = ({d: layers("working", d) for d in DIRS} if p["orient"] == 4 else layers("working", None))
        body = {"graphics_set": {"animation": anim}}
    else:
        return None
    head = (f"-- Partie graphique uniquement (Factorio 2.1) : entité « {name} » ({p['type']}), générée par mod-generator.\n"
            f"-- À fusionner dans le prototype. Planches : {p['frames']} image(s), {p['cols']} par ligne, image {p['W']}x{p['H']} px.\n")
    return head + ",\n".join(f"{k} = {_lua(v)}" for k, v in body.items()) + "\n"


# ------------------------------------------------------------------- aperçu GIF
def make_gif(dest_dir, name, p, cfg, out_path):
    d = "north" if p["orient"] == 4 else None
    main = Image.open(Path(dest_dir) / sprite_name(name, "working", d, "main")).convert("RGBA")
    shadow = Path(dest_dir) / sprite_name(name, "working", d, "shadow")
    shadow = Image.open(shadow).convert("RGBA") if p["shadow"] and shadow.exists() else None
    glow = Path(dest_dir) / sprite_name(name, "working", d, "glow")
    glow = Image.open(glow).convert("RGBA") if p["glow"] and glow.exists() else None
    W, H, cols = p["W"], p["H"], p["cols"]
    bg = tuple(cfg["gif_background"])
    frames = []
    for i in range(p["frames"]):
        box = ((i % cols) * W, (i // cols) * H, (i % cols) * W + W, (i // cols) * H + H)
        canvas = Image.new("RGBA", (W, H), bg + (255,))
        for layer in (shadow, main):
            if layer is not None:
                canvas = Image.alpha_composite(canvas, layer.crop(box))
        if glow is not None:                       # la lueur s'ajoute (draw_as_glow)
            c = np.asarray(canvas, np.float32)
            g = np.asarray(glow.crop(box), np.float32)
            c[..., :3] = np.clip(c[..., :3] + g[..., :3] * (g[..., 3:4] / 255.0), 0, 255)
            canvas = Image.fromarray(c.astype(np.uint8))
        frames.append(canvas.convert("RGB"))
    ms = max(20, int(1000 / (60 * max(p["speed"], 0.05))))
    frames[0].save(out_path, save_all=True, append_images=frames[1:], duration=ms, loop=0, optimize=False)
