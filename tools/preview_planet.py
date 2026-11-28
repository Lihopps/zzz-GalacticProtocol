#!/usr/bin/env python3
"""
preview_planet.py : valide et prévisualise les calques générés par generate_planet.py,
generate_gas_giant.py et generate_star.py, sans lancer Factorio.
Python 3 + Pillow uniquement (pip install pillow).

Exemples :
  # une planète / géante / étoile : validation + aperçu composé (+ miniatures 128/64/32 px)
  python preview_planet.py graphics/planets/planet_0042 --preset hot
  python preview_planet.py graphics/planets/gas_0007 --preset jupiter
  python preview_planet.py graphics/planets/star_0003 --preset blue

  # avec des teintes précises (celles de ton Lua)
  python preview_planet.py graphics/planets/planet_0042 --tints tints.json

  # chaque calque séparé + le résultat
  python preview_planet.py graphics/planets/planet_0042 --explode

  # planche contact de tous les jeux d'un dossier (planètes, géantes, étoiles mélangées)
  python preview_planet.py graphics/planets

  # à côté d'une image de référence (ex : planète vanilla)
  python preview_planet.py graphics/planets/planet_0042 --ref nauvis.png

Presets :
  planet     : temperate, hot, cold, hyper_cold, toxic
  gas_giant  : jupiter, saturn, neptune, toxic
  star       : yellow, red, blue, white

tints.json : {"<nom_du_calque>": [r, g, b(, a)], ...}  (0-1 ou 0-255 ; alpha = 4e valeur)
  ex : {"territory_1": [0.42,0.52,0.28], "ocean": [0.2,0.4,0.8], "atmosphere": [0.5,0.7,1,0.9]}

Le tint Factorio multiplie la couleur et l'alpha du calque : c'est ce qui est reproduit ici,
puis alpha-composite dans l'ordre des `icons`. Code retour : 1 si au moins un FAIL.
"""
import argparse
import json
import math
import random
import sys
from pathlib import Path

from PIL import Image, ImageChops, ImageDraw

# --------------------------------------------------------------------------- presets
PLANET_PRESETS = {
    "temperate": dict(
        territory=[(0.42, 0.52, 0.28), (0.55, 0.45, 0.30), (0.35, 0.50, 0.38), (0.62, 0.58, 0.36)],
        ocean=(0.20, 0.40, 0.80), atmosphere=(0.50, 0.70, 1.00, 0.9), rings=(0.80, 0.75, 0.65)),
    "hot": dict(
        territory=[(0.62, 0.35, 0.20), (0.45, 0.28, 0.18), (0.75, 0.50, 0.25), (0.35, 0.22, 0.20)],
        ocean=(1.00, 0.35, 0.10), atmosphere=(1.00, 0.55, 0.25, 0.8), rings=(0.70, 0.55, 0.45)),
    "cold": dict(
        territory=[(0.45, 0.55, 0.65), (0.55, 0.60, 0.55), (0.35, 0.45, 0.55), (0.70, 0.75, 0.80)],
        ocean=(0.25, 0.45, 0.70), atmosphere=(0.60, 0.80, 1.00, 0.8), rings=(0.75, 0.80, 0.85)),
    "hyper_cold": dict(
        territory=[(0.75, 0.82, 0.90), (0.60, 0.70, 0.82), (0.88, 0.92, 0.96), (0.50, 0.60, 0.75)],
        ocean=(0.75, 0.90, 1.00), atmosphere=(0.70, 0.85, 1.00, 0.6), rings=(0.85, 0.90, 0.95)),
    "toxic": dict(
        territory=[(0.40, 0.50, 0.20), (0.50, 0.30, 0.55), (0.30, 0.45, 0.25), (0.60, 0.55, 0.20)],
        ocean=(0.45, 0.80, 0.20), atmosphere=(0.55, 0.85, 0.30, 0.8), rings=(0.65, 0.60, 0.40)),
}
GAS_PRESETS = {
    "jupiter": dict(bands_1=(0.80, 0.65, 0.48), bands_2=(0.60, 0.38, 0.25), storms=(0.80, 0.30, 0.20),
                    atmosphere=(0.90, 0.75, 0.55, 0.7), rings=(0.70, 0.62, 0.50)),
    "saturn": dict(bands_1=(0.88, 0.80, 0.55), bands_2=(0.75, 0.62, 0.40), storms=(0.95, 0.88, 0.70),
                   atmosphere=(0.95, 0.88, 0.65, 0.6), rings=(0.85, 0.78, 0.62)),
    "neptune": dict(bands_1=(0.30, 0.45, 0.90), bands_2=(0.45, 0.65, 1.00), storms=(0.15, 0.25, 0.60),
                    atmosphere=(0.40, 0.60, 1.00, 0.8), rings=(0.60, 0.70, 0.85)),
    "toxic": dict(bands_1=(0.55, 0.75, 0.25), bands_2=(0.70, 0.55, 0.30), storms=(0.85, 0.80, 0.20),
                  atmosphere=(0.65, 0.85, 0.35, 0.7), rings=(0.60, 0.60, 0.40)),
}
STAR_PRESETS = {
    "yellow": dict(corona=(1.00, 0.80, 0.35, 0.8), rays=(1.00, 0.92, 0.65, 0.9),
                   surface=(1.00, 0.85, 0.45), spots=(0.55, 0.30, 0.10)),
    "red": dict(corona=(1.00, 0.35, 0.15, 0.8), rays=(1.00, 0.55, 0.35, 0.8),
                surface=(1.00, 0.45, 0.20), spots=(0.40, 0.10, 0.05)),
    "blue": dict(corona=(0.45, 0.65, 1.00, 0.8), rays=(0.75, 0.88, 1.00, 0.9),
                 surface=(0.70, 0.82, 1.00), spots=(0.15, 0.25, 0.55)),
    "white": dict(corona=(0.95, 0.95, 1.00, 0.7), rays=(1.00, 1.00, 1.00, 0.9),
                  surface=(1.00, 1.00, 1.00), spots=(0.45, 0.45, 0.55)),
}
KIND_PRESETS = {"planet": PLANET_PRESETS, "gas_giant": GAS_PRESETS, "star": STAR_PRESETS}

# --------------------------------------------------------------------------- rôles des calques
BASE = ("territory_1", "bands_1", "surface")
HALO = ("atmosphere", "corona")
PATCH_MIN = {"storms": 0.005, "spots": 0.003}           # couverture minimale (fraction du disque)
TAIL_ORDER = ["ocean", "atmosphere", "rings"]             # ordre pour les anciens manifests (sans "order")
DISC_FRACTION_DEFAULT = math.pi / (2.4 ** 2)


def is_patch(name):
    return (name.startswith("territory_") and name != "territory_1") or name in ("bands_2", "storms", "spots")


# --------------------------------------------------------------------------- couleurs
def norm_color(c):
    """Accepte [r,g,b(,a)] ou {r,g,b,a}, en 0-1 ou 0-255 -> (r,g,b,a) en 0-1."""
    if isinstance(c, dict):
        c = [c.get("r", 0), c.get("g", 0), c.get("b", 0)] + ([c["a"]] if "a" in c else [])
    c = list(c)
    has_alpha = len(c) >= 4
    if max(c[:3]) > 1:
        c = [v / 255 for v in c[:3]] + ([c[3] / 255] if has_alpha else [])
    return (c[0], c[1], c[2], c[3] if has_alpha else 1.0)


def kind_of(man):
    return man.get("kind", "planet")


def build_tints(man, preset_name, tints_file):
    kind = kind_of(man)
    presets = KIND_PRESETS[kind]
    if preset_name is None:
        preset_name = next(iter(presets))
    if preset_name not in presets:
        sys.exit(f"Preset '{preset_name}' inconnu pour un type '{kind}'. Choix : {', '.join(presets)}")
    p = presets[preset_name]
    tints = {}
    if kind == "planet":
        n = len([k for k in man["files"] if k.startswith("territory_")])
        for i in range(1, n + 1):
            tints[f"territory_{i}"] = norm_color(p["territory"][(i - 1) % len(p["territory"])])
        for k in ("ocean", "atmosphere", "rings"):
            tints[k] = norm_color(p[k])
    else:
        tints = {k: norm_color(v) for k, v in p.items()}
    if tints_file:
        for k, v in json.loads(Path(tints_file).read_text(encoding="utf-8")).items():
            tints[k] = norm_color(v)
    return tints


def tint_layer(layer, tint):
    r, g, b, a = layer.convert("RGBA").split()
    r = r.point(lambda v: min(255, int(v * tint[0] + 0.5)))
    g = g.point(lambda v: min(255, int(v * tint[1] + 0.5)))
    b = b.point(lambda v: min(255, int(v * tint[2] + 0.5)))
    a = a.point(lambda v: min(255, int(v * tint[3] + 0.5)))
    return Image.merge("RGBA", (r, g, b, a))


# --------------------------------------------------------------------------- chargement
def load_manifest(pdir):
    return json.loads((pdir / "manifest.json").read_text(encoding="utf-8"))


def layer_names(man):
    files = man["files"]
    if "order" in man:
        return [n for n in man["order"] if n in files]
    names = sorted((k for k in files if k.startswith("territory_")), key=lambda s: int(s.split("_")[1]))
    return names + [k for k in TAIL_ORDER if k in files]


def canvas_px(man):
    if "canvas_px" in man:
        return man["canvas_px"]
    return man.get("ring_px") if "rings" in man["files"] else man["planet_px"]


def expected_size(man, name):
    return man.get("ring_px", man["planet_px"]) if name == "rings" else man["planet_px"]


def compose(pdir, man, tints, bg, only=None):
    """Compose les calques teintés sur le fond, au canvas natif."""
    canvas = canvas_px(man)
    img = Image.new("RGBA", (canvas, canvas), tuple(bg) + (255,))
    for name in layer_names(man):
        if only and name not in only:
            continue
        layer = Image.open(pdir / man["files"][name]).convert("RGBA")
        tinted = tint_layer(layer, tints.get(name, (1, 1, 1, 1)))
        tmp = Image.new("RGBA", (canvas, canvas), (0, 0, 0, 0))
        tmp.paste(tinted, ((canvas - layer.width) // 2, (canvas - layer.height) // 2))
        img = Image.alpha_composite(img, tmp)
    return img


# --------------------------------------------------------------------------- validation
def coverage(alpha):
    h = alpha.histogram()
    total = sum(h)
    return 1 - h[0] / total if total else 0.0


def touches_border(bbox, w, h):
    return bbox is not None and (bbox[0] <= 0 or bbox[1] <= 0 or bbox[2] >= w or bbox[3] >= h)


def validate(pdir):
    """Retourne [(niveau, calque, message)], niveau in OK/WARN/FAIL."""
    res = []
    add = lambda lvl, name, msg: res.append((lvl, name, msg))
    if not (pdir / "manifest.json").exists():
        add("FAIL", "manifest", "manifest.json introuvable")
        return res
    man = load_manifest(pdir)
    disc = man.get("disc_fraction", DISC_FRACTION_DEFAULT)
    ppx, rpx = man["planet_px"], man.get("ring_px", man["planet_px"])
    if "rings" in man["files"] and (rpx - ppx) % 2:
        add("WARN", "rings", f"parité différente ({rpx} vs {ppx}) : décalage d'un demi-pixel au centrage")

    for name in layer_names(man):
        path = pdir / man["files"][name]
        if not path.exists():
            add("FAIL", name, f"fichier manquant : {path.name}")
            continue
        img = Image.open(path)
        if img.mode not in ("RGBA", "LA"):
            add("WARN", name, f"pas de canal alpha (mode {img.mode})")
        img = img.convert("RGBA")
        expected = expected_size(man, name)
        if img.size != (expected, expected):
            add("FAIL", name, f"taille {img.size[0]}x{img.size[1]}, attendu {expected}x{expected}")
            continue

        r, g, b, a = img.split()
        gray_err = max(ImageChops.difference(r, g).getextrema()[1], ImageChops.difference(g, b).getextrema()[1])
        bbox = a.point(lambda v: 255 if v > 8 else 0).getbbox()      # ignore l'alpha quasi nul
        cov = coverage(a)
        info = f"{expected}x{expected}, {path.stat().st_size / 1024:.0f} Ko"
        problems = []

        if gray_err > 3:
            problems.append(("WARN", f"pas en niveaux de gris (écart max {gray_err}) : le tint sera faussé"))
        if bbox is None:
            problems.append(("FAIL", "calque entièrement transparent"))
        else:
            if name in BASE or name in HALO or name == "rays":
                cx, cy = (bbox[0] + bbox[2]) / 2, (bbox[1] + bbox[3]) / 2
                if abs(cx - expected / 2) > 1.5 or abs(cy - expected / 2) > 1.5:
                    problems.append(("WARN", f"décentré de {cx - expected / 2:+.1f},{cy - expected / 2:+.1f} px"))
            if touches_border(bbox, expected, expected):
                problems.append(("FAIL" if (name == "rings" or name in BASE) else "WARN",
                                 "le contenu touche le bord du canvas (rogné ?)"))
            ratio = cov / disc
            if name in BASE:
                info += f", couvre {ratio * 100:.0f}% du disque"
                if ratio < 0.9:
                    problems.append(("FAIL", "le disque n'est pas plein : trous dans la sphère"))
                elif ratio > 1.1:
                    problems.append(("WARN", "disque plus grand qu'attendu"))
            elif name == "ocean":
                info += f", {ratio * 100:.0f}% du disque"
                if ratio < 0.03:
                    problems.append(("WARN", "presque pas d'océan"))
                elif ratio > 0.97:
                    problems.append(("WARN", "planète entièrement océan (plus de terre visible)"))
            elif is_patch(name):
                info += f", {ratio * 100:.1f}% du disque"
                if ratio < PATCH_MIN.get(name, 0.03):
                    problems.append(("WARN", "calque quasi invisible"))
                elif ratio > 0.97 and name != "spots":
                    problems.append(("WARN", "calque quasi total : recouvre le précédent"))
            elif name in HALO or name == "rays":
                info += f", alpha max {a.getextrema()[1]}"
                if a.getextrema()[1] < 20:
                    problems.append(("WARN", "calque presque invisible"))
            elif name == "rings":
                info += f", {cov * 100:.0f}% du canvas"

        if not problems:
            add("OK", name, info)
        for lvl, msg in problems:
            add(lvl, name, f"{info} : {msg}")
    return res


def print_report(title, res, quiet_ok=False):
    print(f"\n== {title}")
    for lvl, name, msg in res:
        if quiet_ok and lvl == "OK":
            continue
        print(f"  [{lvl:<4}] {name:<12} {msg}")
    fails = sum(1 for r in res if r[0] == "FAIL")
    warns = sum(1 for r in res if r[0] == "WARN")
    print(f"  -> {fails} FAIL, {warns} WARN")
    return fails


# --------------------------------------------------------------------------- mise en page
def label(img, text, xy, fill=(210, 210, 210)):
    ImageDraw.Draw(img).text(xy, text, fill=fill)


def single_view(pdir, man, tints, bg, size, ref_path):
    comp = compose(pdir, man, tints, bg)
    main = comp.resize((size, size), Image.LANCZOS)
    thumbs, col_w = [128, 64, 32], 140
    ref = None
    if ref_path:
        ref = Image.open(ref_path).convert("RGBA")
        ref = ref.resize((size, int(ref.height * size / ref.width)), Image.LANCZOS)
    width = size + col_w + (ref.width + 10 if ref else 0)
    sheet = Image.new("RGBA", (width, size + 18), tuple(bg) + (255,))
    sheet.alpha_composite(main, (0, 18))
    label(sheet, f"{kind_of(man)} seed {man['seed']}  (canvas {comp.width}px, affiche {size}px)", (4, 3))
    y = 18
    for t in thumbs:
        sheet.alpha_composite(comp.resize((t, t), Image.LANCZOS), (size + 6, y))
        label(sheet, f"{t}px", (size + 6, y + t + 1))
        y += t + 16
    if ref:
        sheet.alpha_composite(ref, (size + col_w + 10, 18))
        label(sheet, "reference", (size + col_w + 14, 3))
    return sheet


def explode_view(pdir, man, tints, bg, cell=256):
    items = [("resultat", None)] + [(n, [n]) for n in layer_names(man)]
    sheet = Image.new("RGBA", (cell * len(items), cell + 18), tuple(bg) + (255,))
    for i, (title, only) in enumerate(items):
        im = compose(pdir, man, tints, bg, only=only).resize((cell, cell), Image.LANCZOS)
        sheet.alpha_composite(im, (i * cell, 18))
        label(sheet, title, (i * cell + 4, 3))
    return sheet


def contact_sheet(dirs, args, bg):
    thumb, cols = args.thumb, args.cols
    rows = math.ceil(len(dirs) / cols)
    sheet = Image.new("RGBA", (cols * thumb, rows * (thumb + 16)), tuple(bg) + (255,))
    for i, d in enumerate(dirs):
        man = load_manifest(d)
        presets = KIND_PRESETS[kind_of(man)]
        preset = args.preset if args.preset in presets else random.Random(man["seed"]).choice(list(presets))
        tints = build_tints(man, preset, args.tints)
        im = compose(d, man, tints, bg).resize((thumb, thumb), Image.LANCZOS)
        x, y = (i % cols) * thumb, (i // cols) * (thumb + 16)
        sheet.alpha_composite(im, (x, y + 16))
        label(sheet, f"{d.name} [{preset}]", (x + 4, y + 2))
    return sheet


# --------------------------------------------------------------------------- main
def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("path", help="dossier d'un jeu de calques (avec manifest.json) ou dossier parent (planche contact)")
    ap.add_argument("--preset", default=None, help="palette de départ (voir la liste en tête de fichier)")
    ap.add_argument("--tints", help="fichier JSON de teintes (écrase le preset)")
    ap.add_argument("--out", help="image de sortie")
    ap.add_argument("--size", type=int, default=512, help="taille d'affichage de l'aperçu")
    ap.add_argument("--bg", default="12,12,20", help="couleur de fond r,g,b (0-255)")
    ap.add_argument("--ref", help="image de référence à afficher à côté")
    ap.add_argument("--explode", action="store_true", help="afficher chaque calque séparément")
    ap.add_argument("--thumb", type=int, default=256, help="taille des vignettes (planche contact)")
    ap.add_argument("--cols", type=int, default=4, help="colonnes (planche contact)")
    ap.add_argument("--no-validate", action="store_true")
    args = ap.parse_args()

    bg = tuple(int(v) for v in args.bg.split(","))
    root = Path(args.path)
    fails = 0

    if (root / "manifest.json").exists():
        man = load_manifest(root)
        if not args.no_validate:
            res = validate(root)
            fails += print_report(root.name, res)
            if any(r[0] == "FAIL" and r[1] in ("manifest",) for r in res):
                sys.exit(1)
        tints = build_tints(man, args.preset, args.tints)
        if args.explode:
            img = explode_view(root, man, tints, bg)
            out = Path(args.out) if args.out else root / "preview_layers.png"
        else:
            img = single_view(root, man, tints, bg, args.size, args.ref)
            out = Path(args.out) if args.out else root / "preview.png"
        img.convert("RGB").save(out)
        print(f"\nAperçu : {out}")
    else:
        dirs = sorted(d for d in root.iterdir() if d.is_dir() and (d / "manifest.json").exists())
        if not dirs:
            sys.exit(f"Aucun manifest.json trouvé dans {root} ni dans ses sous-dossiers.")
        if not args.no_validate:
            for d in dirs:
                fails += print_report(d.name, validate(d), quiet_ok=True)
        out = Path(args.out) if args.out else root / "sheet.png"
        contact_sheet(dirs, args, bg).convert("RGB").save(out)
        print(f"\nPlanche contact ({len(dirs)} jeux) : {out}")

    sys.exit(1 if fails else 0)


if __name__ == "__main__":
    main()
