"""Mesures comparatives entre icônes vanilla (reference/) et icônes générées.

Utilisé par `python build.py calibrate`. Tout est calculé sur les pixels opaques
(alpha > 0.6), donc indépendant du fond.
"""
from pathlib import Path

import numpy as np
from PIL import Image

W = np.array([0.299, 0.587, 0.114], dtype=np.float32)
METRICS = [
    ("fill",  "remplissage du cadre (max w/h / taille)"),
    ("lum",   "luminosité moyenne (0-255)"),
    ("std",   "contraste (écart-type de la luminosité)"),
    ("p5",    "noirs profonds (percentile 5)"),
    ("p95",   "hautes lumières (percentile 95)"),
    ("sat",   "saturation moyenne (0-1)"),
    ("dark",  "part de pixels très sombres (< 45)"),
    ("rg",    "chaleur : rouge / vert"),
    ("bg",    "chaleur : bleu / vert"),
]


def icon_stats(path):
    im = Image.open(path).convert("RGBA")
    if im.width > im.height:                       # bande de mipmaps -> on garde le niveau 1
        im = im.crop((0, 0, im.height, im.height))
    a = np.asarray(im, dtype=np.float32) / 255.0
    solid = a[..., 3] > 0.6
    if solid.sum() < 20:
        return None
    ys, xs = np.where(solid)
    px = a[..., :3][solid]
    lum = px @ W * 255
    mx, mn = px.max(1), px.min(1)
    sat = np.where(mx > 0, (mx - mn) / np.maximum(mx, 1e-3), 0)
    return {
        "fill": max(xs.max() - xs.min() + 1, ys.max() - ys.min() + 1) / im.height,
        "lum": lum.mean(), "std": lum.std(),
        "p5": np.percentile(lum, 5), "p95": np.percentile(lum, 95),
        "sat": sat.mean(), "dark": (lum < 45).mean(),
        "rg": px[:, 0].mean() / max(px[:, 1].mean(), 1e-3),
        "bg": px[:, 2].mean() / max(px[:, 1].mean(), 1e-3),
    }


def mean_stats(paths):
    stats = [s for s in (icon_stats(p) for p in paths) if s]
    if not stats:
        return None, 0
    return {k: float(np.mean([s[k] for s in stats])) for k in stats[0]}, len(stats)


def suggestions(ref, ours, post):
    """Valeurs proposées pour config.json > post (et pistes d'éclairage)."""
    clamp = lambda v, lo, hi: round(float(min(max(v, lo), hi)), 2)
    out, notes = {}, []
    if abs(ref["fill"] / ours["fill"] - 1) > 0.04:
        out["fill"] = clamp(post["fill"] * ref["fill"] / ours["fill"], 0.6, 0.98)
    if abs(ref["sat"] / max(ours["sat"], 1e-3) - 1) > 0.10:
        out["saturation"] = clamp(post["saturation"] * ref["sat"] / ours["sat"], 0.2, 1.3)
    if abs(ref["std"] / ours["std"] - 1) > 0.06:
        out["curve"] = clamp(post.get("curve", 0.0) + (ref["std"] / ours["std"] - 1) * 3.0, 0.0, 0.8)
    if abs(ref["lum"] / ours["lum"] - 1) > 0.06:
        out["gain"] = clamp(post["gain"] * ref["lum"] / ours["lum"], 0.7, 1.4)
    if ours["p95"] < ref["p95"] - 12:
        notes.append("hautes lumières trop faibles : augmente KEY['energy'] dans blender/rig.py")
    if ours["p5"] > ref["p5"] + 8:
        notes.append("ombres trop claires : baisse FILL['energy'] ou WORLD['strength'] dans blender/rig.py")
    if ours["rg"] < ref["rg"] - 0.10:
        notes.append("rendu plus froid que vanilla : ajuste 'tint' (rouge +, bleu -) dans config.json")
    return out, notes
