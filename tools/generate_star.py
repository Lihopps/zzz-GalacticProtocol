"""
generate_star.py : calques d'étoile en niveaux de gris (RGBA, PNG). Rendu émissif
(pas d'éclairage : l'étoile est sa propre lumière).

Usage :
    blender -b -P generate_star.py -- --seed 42 --out out --size 512

Nécessite blender_common.py dans le même dossier.

Sortie : out/star_0042/   (ordre de superposition = ordre de la liste ci-dessous)
    corona.png    halo diffus autour de l'étoile (alpha, irrégulier)
    rays.png      spikes de diffraction / rayons (alpha)
    surface.png   photosphère : granulation + assombrissement au limbe (opaque)
    spots.png     taches sombres (alpha), à teinter plus sombre que la surface
    manifest.json

Tous les calques ont la même taille : le canvas contient l'étoile (rayon 1) et sa couronne.
"""
import os
import sys
import math
import random
import argparse

sys.path.insert(0, os.path.dirname(os.path.abspath(sys.argv[sys.argv.index("-P") + 1]))
                if "-P" in sys.argv else os.getcwd())
import bpy                                    # noqa: E402
import blender_common as bc                   # noqa: E402
from blender_common import (N, L, M, VS, sep_xyz, mapping, noise, ramp,   # noqa: E402
                            map_range, with_alpha, new_mat, add_sphere)

ap = argparse.ArgumentParser()
ap.add_argument("--seed", type=int, default=1)
ap.add_argument("--out", default="out")
ap.add_argument("--size", type=int, default=512, help="px du canvas (l'étoile en occupe ~28%)")
ap.add_argument("--samples", type=int, default=64)
ap.add_argument("--no-spots", action="store_true")
ap.add_argument("--no-rays", action="store_true")
args = ap.parse_args(bc.script_args())

CANVAS = 3.6                  # unités du canvas (rayon de l'étoile = 1)
EXTENT = CANVAS / 2           # rayon du plan des halos = demi-canvas
TP = 1.0 / EXTENT             # position du bord de l'étoile dans les rampes (0..1)

rng = random.Random(args.seed)


def rnd_off():
    return tuple(rng.uniform(0, 100) for _ in range(3))


P = {
    "off": rnd_off(),
    "cell_scale": rng.uniform(7, 12),
    "mottle_scale": rng.uniform(1.8, 3.2),
    "spot_off": rnd_off(),
    "spot_scale": rng.uniform(1.6, 2.6),
    "spot_thr": rng.uniform(0.58, 0.66),
    "corona_seed": rng.uniform(0, 100),
    "corona_lumpy": rng.uniform(0.25, 0.5),
    "rays": {
        "lines": rng.choice([2, 2, 3]),
        "base_angle": rng.uniform(0, math.pi),
        "width": rng.uniform(0.012, 0.025),
        "strengths": [1.0, rng.uniform(0.5, 0.8), rng.uniform(0.3, 0.5)],
    },
}


def limb(nt, obj):
    """Assombrissement au limbe : 0.45 au bord, 1.0 au centre (face à la caméra = -y objet)."""
    _, y, _ = sep_xyz(nt, obj)
    facing = M(nt, "MULTIPLY", y, -1.0, clamp=True)
    return M(nt, "ADD", M(nt, "MULTIPLY", M(nt, "SQRT", facing), 0.55), 0.45)


# --------------------------------------------------------------------------- calques
def layer_surface(sc, path):
    sphere = add_sphere()
    m, nt, out = new_mat("surface")
    obj = N(nt, "ShaderNodeTexCoord").outputs["Object"]

    # granulation : cellules de Voronoi (centres clairs, bords sombres) + marbrure large
    vor = N(nt, "ShaderNodeTexVoronoi")
    vor.voronoi_dimensions = "3D"
    vor.feature = "F1"
    vor.inputs["Scale"].default_value = P["cell_scale"]
    L(nt, mapping(nt, obj, P["off"]), vor.inputs["Vector"])
    gran = ramp(nt, [(0.0, 1.0), (0.9, 0.5)])
    L(nt, vor.outputs["Distance"], gran.inputs[0])

    mott_n = noise(nt, mapping(nt, obj, P["off"]), P["mottle_scale"], detail=3.0)
    mott = ramp(nt, [(0.3, 0.0), (0.7, 1.0)])
    L(nt, mott_n.outputs["Fac"], mott.inputs[0])

    g = M(nt, "ADD", M(nt, "MULTIPLY", gran.outputs[0], 0.7), M(nt, "MULTIPLY", mott.outputs[0], 0.3))
    g = M(nt, "ADD", M(nt, "MULTIPLY", g, 0.38), 0.62)           # plage 0.62 .. 1.0
    final = M(nt, "MULTIPLY", g, limb(nt, obj), clamp=True)

    emit = N(nt, "ShaderNodeEmission")
    emit.inputs["Strength"].default_value = 1.0
    L(nt, final, emit.inputs["Color"])
    L(nt, emit.outputs[0], out.inputs["Surface"])
    sphere.data.materials.append(m)
    bc.render(sc, path)


def layer_spots(sc, path):
    sphere = add_sphere()
    m, nt, out = new_mat("spots")
    obj = N(nt, "ShaderNodeTexCoord").outputs["Object"]

    nz = noise(nt, mapping(nt, obj, P["spot_off"]), P["spot_scale"], detail=2.0)
    thr = P["spot_thr"]
    blobs = ramp(nt, [(0, 0), (thr, 0), (thr + 0.05, 1), (1, 1)])
    L(nt, nz.outputs["Fac"], blobs.inputs[0])

    _, _, z = sep_xyz(nt, obj)                                   # taches surtout près de l'équateur
    lat = ramp(nt, [(0, 1), (0.55, 1), (0.8, 0)])
    L(nt, M(nt, "ABSOLUTE", z), lat.inputs[0])
    alpha = M(nt, "MULTIPLY", M(nt, "MULTIPLY", blobs.outputs[0], lat.outputs[0]), 0.9)

    emit = N(nt, "ShaderNodeEmission")
    emit.inputs["Strength"].default_value = 1.0
    L(nt, M(nt, "MULTIPLY", 0.55, limb(nt, obj)), emit.inputs["Color"])
    with_alpha(nt, out, emit.outputs[0], alpha)
    sphere.data.materials.append(m)
    bc.render(sc, path)


def layer_corona(sc, path):
    bc.halo_layer(sc, path, EXTENT,
                  [(0, 0.90), (TP, 0.85), (TP + 0.05, 0.50), (TP + 0.15, 0.25),
                   (TP + 0.27, 0.10), (0.97, 0.0), (1.0, 0.0)],
                  lumpy=P["corona_lumpy"], lumpy_scale=3.0, seed_off=P["corona_seed"])


def layer_rays(sc, path):
    bpy.ops.mesh.primitive_plane_add(size=2)
    plane = bpy.context.object
    plane.rotation_euler = (math.pi / 2, 0, 0)
    plane.scale = (EXTENT,) * 3

    m, nt, out = new_mat("rays")
    obj = N(nt, "ShaderNodeTexCoord").outputs["Object"]
    x, y, _ = sep_xyz(nt, obj)
    r = VS(nt, "LENGTH", obj)                                    # 0..1 (bord du canvas)
    # intensité 1 au bord de l'étoile, 0 au bord du canvas
    radial = M(nt, "POWER", M(nt, "DIVIDE", M(nt, "SUBTRACT", 1.0, r, clamp=True), 1.0 - TP, clamp=True), 1.2)
    width = M(nt, "MAXIMUM", M(nt, "MULTIPLY", M(nt, "SUBTRACT", 1.15, r), P["rays"]["width"] * 4), 0.01)

    alpha = M(nt, "ADD", 0.0, 0.0)
    R = P["rays"]
    for i in range(R["lines"]):
        a = R["base_angle"] + i * math.pi / R["lines"]
        perp = M(nt, "SUBTRACT", M(nt, "MULTIPLY", x, math.sin(a)), M(nt, "MULTIPLY", y, math.cos(a)))
        t = M(nt, "DIVIDE", M(nt, "ABSOLUTE", perp), width)
        spike = M(nt, "POWER", M(nt, "SUBTRACT", 1.0, t, clamp=True), 2.0)
        alpha = M(nt, "MAXIMUM", alpha, M(nt, "MULTIPLY", spike, R["strengths"][i % 3]))
    alpha = M(nt, "MULTIPLY", alpha, radial)

    emit = N(nt, "ShaderNodeEmission")
    emit.inputs["Strength"].default_value = 1.0
    with_alpha(nt, out, emit.outputs[0], alpha)
    plane.data.materials.append(m)
    bc.render(sc, path)


# --------------------------------------------------------------------------- main
def main():
    out_dir = os.path.abspath(os.path.join(args.out, f"star_{args.seed:04d}"))
    os.makedirs(out_dir, exist_ok=True)
    files, order = {}, []

    def path(n):
        files[n] = f"{n}.png"
        order.append(n)
        return os.path.join(out_dir, f"{n}.png")

    def fresh():
        return bc.setup_scene(CANVAS, args.size, args.samples, sun_energy=0, ambient=0.0)

    layer_corona(fresh(), path("corona"))
    if not args.no_rays:
        layer_rays(fresh(), path("rays"))
    layer_surface(fresh(), path("surface"))
    if not args.no_spots:
        layer_spots(fresh(), path("spots"))

    bc.write_manifest(out_dir, {
        "kind": "star",
        "seed": args.seed,
        "order": order,
        "files": files,
        "planet_px": args.size,
        "canvas_px": args.size,
        "disc_fraction": math.pi / CANVAS ** 2,
        "note": "Tous les calques ont la même taille (canvas) : scale 1.0, shift {0,0}.",
        "params": P,
    })
    print("OK ->", out_dir)


main()
