"""
generate_gas_giant.py : calques de géante gazeuse en niveaux de gris (RGBA, PNG).

Usage :
    blender -b -P generate_gas_giant.py -- --seed 42 --out out --size 512

Nécessite blender_common.py dans le même dossier.

Sortie : out/gas_0042/
    bands_1.png      bandes de nuages de base (opaque, turbulences)
    bands_2.png      2e système de bandes (alpha partiel) -> 2e couleur en Lua
    storms.png       tempêtes / vortex (alpha) -> couleur d'accent (grande tache...)
    atmosphere.png   halo épais, plus lumineux côté soleil
    rings.png        anneaux (canvas plus grand, même échelle px/unité)
    manifest.json

Tout est déterministe pour un seed donné.
"""
import os
import sys
import math
import random
import argparse

sys.path.insert(0, os.path.dirname(os.path.abspath(sys.argv[sys.argv.index("-P") + 1]))
                if "-P" in sys.argv else os.getcwd())
import bpy                                    # noqa: E402
from mathutils import Vector                  # noqa: E402
import blender_common as bc                   # noqa: E402
from blender_common import (N, L, M, VS, VV, vscale, sep_xyz, mapping, noise,   # noqa: E402
                            ramp, map_range, with_alpha, new_mat, add_sphere)

ap = argparse.ArgumentParser()
ap.add_argument("--seed", type=int, default=1)
ap.add_argument("--out", default="out")
ap.add_argument("--size", type=int, default=512, help="px du canvas planète")
ap.add_argument("--samples", type=int, default=96)
ap.add_argument("--storms", type=int, default=-1, help="nombre de tempêtes (-1 = aléatoire 2-5, 0 = aucune)")
ap.add_argument("--no-rings", action="store_true")
args = ap.parse_args(bc.script_args())

CANVAS = 2.6              # unités du canvas planète (rayon planète = 1)
ATM_R = 1.22              # rayon extérieur de l'atmosphère
RING_CANVAS = 4.6         # canvas des anneaux (rayon extérieur max ~2.1)
PX_PER_UNIT = args.size / CANVAS
RING_PX = int(round(RING_CANVAS * PX_PER_UNIT))
if (RING_PX - args.size) % 2:
    RING_PX += 1
RING_CANVAS_EFF = RING_PX / PX_PER_UNIT

rng = random.Random(args.seed)


def rnd_off():
    return tuple(rng.uniform(0, 100) for _ in range(3))


def band_params(zfreq=(5, 11), lo=(0.30, 0.45), hi=(0.80, 0.95)):
    return dict(warp_off=rnd_off(), warp_scale=rng.uniform(1.2, 2.2), warp_amt=rng.uniform(0.15, 0.40),
                off=rnd_off(), sxy=rng.uniform(0.4, 0.9), sz=rng.uniform(*zfreq),
                detail=rng.uniform(3, 6), rough=rng.uniform(0.45, 0.6), dist=rng.uniform(0.0, 0.6),
                lo=rng.uniform(*lo), hi=rng.uniform(*hi))


def make_storm(existing):
    """Tempête elliptique sur l'hémisphère visible (caméra regarde vers +Y)."""
    for _ in range(60):
        lat = math.radians(rng.uniform(-50, 50))
        lon = math.radians(rng.uniform(-65, 65))
        a = rng.uniform(0.12, 0.34)
        c = Vector((math.sin(lon) * math.cos(lat), -math.cos(lon) * math.cos(lat), math.sin(lat)))
        if all(math.acos(max(-1, min(1, c.dot(Vector(s["c"]))))) > (a + s["a"]) * 1.4 for s in existing):
            e = Vector((-c.y, c.x, 0)).normalized()          # est (z x c)
            n = c.cross(e)                                   # nord
            return dict(c=tuple(c), e=tuple(e), n=tuple(n), a=a, b=a * rng.uniform(0.5, 0.8),
                        arms=rng.choice([2, 3]), twist=rng.uniform(3, 7))
    return None


# Paramètres communs à tous les calques d'un même jeu
P = {
    "b1": band_params(),
    "b2": band_params(zfreq=(8, 16), lo=(0.25, 0.4), hi=(0.85, 1.0)),
    "b2_thr": rng.uniform(0.46, 0.56),
    "ring": dict(tilt=math.radians(rng.uniform(12, 28)),
                 roll=math.radians(rng.uniform(-30, 30)),
                 inner=rng.uniform(1.4, 1.6), outer=rng.uniform(1.85, 2.15),
                 freq=rng.uniform(30, 55), noise_y=rng.uniform(0, 100)),
}
n_storms = args.storms if args.storms >= 0 else rng.randint(2, 5)
P["storms"] = []
for _ in range(n_storms):
    s = make_storm(P["storms"])
    if s:
        P["storms"].append(s)


# --------------------------------------------------------------------------- champs de texture
def band_field(nt, obj, B):
    """Bandes de latitude déformées : coordonnées + bruit, puis bruit étiré en z."""
    warp = noise(nt, mapping(nt, obj, B["warp_off"]), B["warp_scale"], detail=5.0, rough=0.55)
    d = vscale(nt, VV(nt, "SUBTRACT", warp.outputs["Color"], (0.5, 0.5, 0.5)), B["warp_amt"])
    wp = VV(nt, "ADD", obj, d)
    sc = mapping(nt, wp, B["off"], (B["sxy"], B["sxy"], B["sz"]))
    return noise(nt, sc, 1.0, detail=B["detail"], rough=B["rough"], distortion=B["dist"]).outputs["Fac"]


def storm_nodes(nt, obj, S):
    """-> (masque 0..1, gris) d'une tempête elliptique avec spirale."""
    de = VS(nt, "DOT_PRODUCT", obj, S["e"])
    dn = VS(nt, "DOT_PRODUCT", obj, S["n"])
    dc = VS(nt, "DOT_PRODUCT", obj, S["c"])
    x = M(nt, "DIVIDE", de, S["a"])
    y = M(nt, "DIVIDE", dn, S["b"])
    r = M(nt, "SQRT", M(nt, "ADD", M(nt, "MULTIPLY", x, x), M(nt, "MULTIPLY", y, y)))
    front = M(nt, "GREATER_THAN", dc, 0.0)

    edge = ramp(nt, [(0, 1), (0.7, 1), (1.0, 0)])
    L(nt, r, edge.inputs[0])
    mask = M(nt, "MULTIPLY", edge.outputs[0], front)

    ang = M(nt, "ARCTAN2", y, x)
    phase = M(nt, "ADD", M(nt, "MULTIPLY", ang, float(S["arms"])), M(nt, "MULTIPLY", r, S["twist"]))
    s01 = M(nt, "ADD", M(nt, "MULTIPLY", M(nt, "SINE", phase), 0.5), 0.5)
    base = ramp(nt, [(0, 0.88), (0.55, 0.70), (0.85, 0.55), (1.0, 0.75)])
    L(nt, r, base.inputs[0])
    grey = M(nt, "ADD", base.outputs[0], M(nt, "MULTIPLY", M(nt, "SUBTRACT", s01, 0.5), 0.28), clamp=True)
    return mask, grey


# --------------------------------------------------------------------------- calques
def layer_bands(sc, path, second):
    sphere = add_sphere()
    m, nt, out = new_mat("bands")
    obj = N(nt, "ShaderNodeTexCoord").outputs["Object"]
    B1 = P["b1"]
    f1 = band_field(nt, obj, B1)
    diff = N(nt, "ShaderNodeBsdfDiffuse")

    if not second:
        L(nt, map_range(nt, f1, 0.30, 0.70, B1["lo"], B1["hi"]), diff.inputs["Color"])
        L(nt, diff.outputs[0], out.inputs["Surface"])
    else:
        B2 = P["b2"]
        f2 = band_field(nt, obj, B2)
        thr = P["b2_thr"]
        mask = ramp(nt, [(0, 0), (thr - 0.05, 0), (thr + 0.05, 1), (1, 1)])
        L(nt, f2, mask.inputs[0])
        L(nt, map_range(nt, f2, 0.30, 0.70, B2["lo"], B2["hi"]), diff.inputs["Color"])
        with_alpha(nt, out, diff.outputs[0], mask.outputs[0])

    sphere.data.materials.append(m)
    bc.render(sc, path)


def layer_storms(sc, path):
    sphere = add_sphere()
    m, nt, out = new_mat("storms")
    obj = N(nt, "ShaderNodeTexCoord").outputs["Object"]
    grey = M(nt, "ADD", 0.6, 0.0)
    alpha = M(nt, "ADD", 0.0, 0.0)
    for S in P["storms"]:
        mask, g = storm_nodes(nt, obj, S)
        grey = M(nt, "ADD", grey, M(nt, "MULTIPLY", M(nt, "SUBTRACT", g, grey), mask))
        alpha = M(nt, "MAXIMUM", alpha, mask)
    diff = N(nt, "ShaderNodeBsdfDiffuse")
    L(nt, grey, diff.inputs["Color"])
    with_alpha(nt, out, diff.outputs[0], alpha)
    sphere.data.materials.append(m)
    bc.render(sc, path)


def layer_atmosphere(sc, path):
    tp = 1.0 / ATM_R
    bc.halo_layer(sc, path, ATM_R,
                  [(0, 0), (0.5, 0.03), (tp - 0.08, 0.22), (tp, 0.75),
                   (tp + 0.45 * (1 - tp), 0.30), (1.0, 0)],
                  day_min=0.30)


# --------------------------------------------------------------------------- main
def main():
    out_dir = os.path.abspath(os.path.join(args.out, f"gas_{args.seed:04d}"))
    os.makedirs(out_dir, exist_ok=True)
    files, order = {}, []

    def path(n):
        files[n] = f"{n}.png"
        order.append(n)
        return os.path.join(out_dir, f"{n}.png")

    def fresh():
        return bc.setup_scene(CANVAS, args.size, args.samples)

    layer_bands(fresh(), path("bands_1"), False)
    layer_bands(fresh(), path("bands_2"), True)
    if P["storms"]:
        layer_storms(fresh(), path("storms"))
    layer_atmosphere(fresh(), path("atmosphere"))
    if not args.no_rings:
        sc = bc.setup_scene(RING_CANVAS_EFF, RING_PX, args.samples)
        bc.rings_layer(sc, path("rings"), P["ring"])

    has_rings = "rings" in files
    bc.write_manifest(out_dir, {
        "kind": "gas_giant",
        "seed": args.seed,
        "order": order,
        "files": files,
        "planet_px": args.size,
        "ring_px": RING_PX if has_rings else args.size,
        "canvas_px": RING_PX if has_rings else args.size,
        "disc_fraction": math.pi / CANVAS ** 2,
        "note": "Même échelle px/unité pour tous les calques : scale 1.0, shift {0,0}.",
        "params": {"b1": P["b1"], "b2": P["b2"], "b2_thr": P["b2_thr"],
                   "storms": P["storms"], "ring": P["ring"] if has_rings else None},
    })
    print("OK ->", out_dir)


main()
