#!/usr/bin/env python3
"""
check_trees.py : valide les sprites de generate_crystal_trees.py et compose une planche
(ombre + tronc + cristaux, comme dans le jeu) SANS lancer Factorio. Pillow uniquement.

  python check_trees.py graphics/trees                    # validation + sheet.png
  python check_trees.py graphics/trees --ground 60,48,56  # autre couleur de sol
  python check_trees.py graphics/trees --stage dead       # étape finale : tronc + ombre du tronc

Vérifie : fichiers présents, calques de même taille que le manifest (sinon le `shift` commun
serait faux), calques non vides, contenu qui ne touche pas le bord (rognage), arbre dont le pied
est bien à l'origine. Code retour 1 s'il y a un FAIL.
"""
import argparse
import json
import math
import sys
from pathlib import Path

from PIL import Image, ImageDraw


def bbox_alpha(img, thr=8):
    return img.getchannel("A").point(lambda v: 255 if v > thr else 0).getbbox()


def validate(d, man):
    res = []
    add = lambda lvl, n, m: res.append((lvl, n, m))
    for t in man["trees"]:
        w, h = t["width"], t["height"]
        for layer in ("trunk", "leaves", "shadow", "shadow_trunk"):
            p = d / t["files"][layer]
            if not p.exists():
                add("FAIL", t["name"], f"{layer} : fichier manquant")
                continue
            im = Image.open(p).convert("RGBA")
            if im.size != (w, h):
                add("FAIL", t["name"], f"{layer} : {im.size[0]}x{im.size[1]} au lieu de {w}x{h}")
                continue
            bb = bbox_alpha(im)
            if bb is None:
                add("FAIL" if layer in ("trunk", "leaves", "shadow") else "WARN", t["name"], f"{layer} : vide")
            elif bb[0] <= 0 or bb[1] <= 0 or bb[2] >= w or bb[3] >= h:
                add("FAIL", t["name"], f"{layer} : touche le bord du canvas (rogné)")
            elif layer == "trunk":
                # le pied de l'arbre (origine) doit se trouver sous le tronc : x ~ centre - shift
                ox = w / 2 - t["shift"][0] * man["ppt"]
                oy = h / 2 - t["shift"][1] * man["ppt"]
                if not (bb[0] - 4 <= ox <= bb[2] + 4 and bb[1] <= oy <= bb[3] + 12):
                    add("WARN", t["name"], f"pied attendu en ({ox:.0f},{oy:.0f}), hors du tronc {bb}")
    if not any(r[0] != "OK" for r in res):
        add("OK", "tous", f"{len(man['trees'])} arbres cohérents")
    return res


def compose(d, t, ground, stage):
    w, h = t["width"], t["height"]
    img = Image.new("RGBA", (w, h), ground + (255,))
    sh_file = t["files"]["shadow"] if stage == "alive" else t["files"]["shadow_trunk"]
    sh = Image.open(d / sh_file).convert("RGBA")
    a = sh.getchannel("A").point(lambda v: int(v * 0.55))      # l'ombre Factorio est un noir semi-transparent
    img.alpha_composite(Image.merge("RGBA", (*(Image.new("L", (w, h), 0),) * 3, a)))
    img.alpha_composite(Image.open(d / t["files"]["trunk"]).convert("RGBA"))
    if stage == "alive":
        img.alpha_composite(Image.open(d / t["files"]["leaves"]).convert("RGBA"))
    return img


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("path", help="dossier contenant manifest.json")
    ap.add_argument("--ground", default="52,44,50", help="couleur du sol r,g,b")
    ap.add_argument("--stage", choices=["alive", "dead"], default="alive")
    ap.add_argument("--cols", type=int, default=4)
    ap.add_argument("--out")
    args = ap.parse_args()

    d = Path(args.path)
    man = json.loads((d / "manifest.json").read_text(encoding="utf-8"))
    res = validate(d, man)
    for lvl, n, m in res:
        print(f"  [{lvl:<4}] {n:<12} {m}")
    fails = sum(1 for r in res if r[0] == "FAIL")

    if not fails:
        ground = tuple(int(v) for v in args.ground.split(","))
        trees = man["trees"]
        cw, ch = max(t["width"] for t in trees), max(t["height"] for t in trees)
        cols = min(args.cols, len(trees))
        rows = math.ceil(len(trees) / cols)
        sheet = Image.new("RGBA", (cols * cw, rows * (ch + 14)), ground + (255,))
        for i, t in enumerate(trees):
            im = compose(d, t, ground, args.stage)
            x, y = (i % cols) * cw, (i // cols) * (ch + 14)
            # chaque arbre est posé en bas de sa cellule
            sheet.alpha_composite(im, (int(x + (cw - t["width"]) / 2), int(y + 14 + (ch - t["height"]))))
            ImageDraw.Draw(sheet).text((x + 4, y + 2), f"{t['name']} {t['style']}/{t['palette']}", fill=(220, 220, 220))
        out = Path(args.out) if args.out else d / "sheet.png"
        sheet.convert("RGB").save(out)
        print(f"\nPlanche : {out}")
    sys.exit(1 if fails else 0)


if __name__ == "__main__":
    main()
