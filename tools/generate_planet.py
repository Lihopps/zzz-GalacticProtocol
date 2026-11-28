"""
generate_planet.py : génère les calques d'une planète en niveaux de gris (RGBA, PNG).

Usage (headless) :
    blender -b -P generate_planet.py -- --seed 42 --out out --size 512

Sortie : out/planet_0042/
    territory_1.png   sol de base (opaque, relief)
    territory_2..N    patches de biome (alpha partiel), chacun avec son propre
                      bruit -> une couleur par calque en Lua (N = --territories, 4 par défaut)
    ocean.png         eau/lave/etc. (alpha = zones sous le niveau de la mer)
    atmosphere.png    halo (alpha), plus lumineux côté soleil
    rings.png         anneaux, canvas plus grand, MÊME échelle px/unité que les autres
    manifest.json     paramètres utilisés + tailles

Les calques planète partagent exactement le même bruit : l'océan épouse donc
les continents du territoire. Tout est déterministe pour un seed donné.
"""
import bpy
import sys
import os
import math
import json
import random
import argparse
from mathutils import Vector

# --------------------------------------------------------------------------- args
argv = sys.argv[sys.argv.index("--") + 1:] if "--" in sys.argv else []
ap = argparse.ArgumentParser()
ap.add_argument("--seed", type=int, default=1)
ap.add_argument("--out", default="out")
ap.add_argument("--size", type=int, default=512, help="px du canvas planète")
ap.add_argument("--samples", type=int, default=96)
ap.add_argument("--sea", type=float, default=None, help="niveau de la mer 0.40-0.60 (sinon aléatoire)")
ap.add_argument("--territories", type=int, default=4,
                help="nombre de calques territory (1 = sol seul, max 8)")
ap.add_argument("--no-rings", action="store_true")
args = ap.parse_args(argv)
args.territories = max(1, min(8, args.territories))
MAX_TERRITORIES = 8

# --------------------------------------------------------------------------- constantes
PLANET_CANVAS = 2.4          # unités Blender couvertes par le canvas planète (rayon planète = 1)
RING_CANVAS = 4.0            # canvas des anneaux (rayon extérieur max ~1.95)
ATM_R = 1.15                 # rayon extérieur de l'atmosphère
PX_PER_UNIT = args.size / PLANET_CANVAS
RING_PX = int(round(RING_CANVAS * PX_PER_UNIT))
if (RING_PX - args.size) % 2:     # même parité que le canvas planète -> centrage au pixel près
    RING_PX += 1
RING_CANVAS_EFF = RING_PX / PX_PER_UNIT   # unités réellement couvertes (échelle px/unité identique)

# Soleil en haut à gauche, côté caméra (direction vers la lumière)
TO_LIGHT = Vector((-0.5, -0.6, 0.6)).normalized()

rng = random.Random(args.seed)


def rnd_offset():
    return tuple(rng.uniform(0, 100) for _ in range(3))


# Paramètres communs à tous les calques d'un même jeu
P = {
    "land": dict(offset=rnd_offset(), scale=rng.uniform(1.3, 2.4),
                 detail=rng.uniform(5, 9), rough=rng.uniform(0.5, 0.62)),
    "patch": dict(offset=rnd_offset(), scale=rng.uniform(0.8, 1.5),
                  detail=4.0, rough=0.5),
    "sea": args.sea if args.sea is not None else rng.uniform(0.46, 0.54),
    "relief": rng.uniform(0.6, 1.2),
    "ring": dict(tilt=math.radians(rng.uniform(14, 30)),
                 roll=math.radians(rng.uniform(-35, 35)),
                 inner=rng.uniform(1.25, 1.4),
                 outer=rng.uniform(1.65, 1.95),
                 freq=rng.uniform(25, 45),
                 noise_y=rng.uniform(0, 100)),
}

# Patches de biome supplémentaires (territory_3, 4, ...). Générés après les autres
# paramètres : les territory_1/2, océan, anneaux d'un seed existant ne changent pas.
P["patch"].update(thr=0.50, lo=0.30, hi=0.95)
P["patches"] = [P["patch"]]
for _ in range(MAX_TERRITORIES - 2):
    P["patches"].append(dict(offset=rnd_offset(), scale=rng.uniform(0.8, 2.0),
                             detail=4.0, rough=0.5,
                             thr=rng.uniform(0.47, 0.55),
                             lo=rng.uniform(0.20, 0.35), hi=rng.uniform(0.80, 1.0)))


# --------------------------------------------------------------------------- helpers scène
def setup_scene(canvas_units, px):
    bpy.ops.wm.read_factory_settings(use_empty=True)
    sc = bpy.context.scene
    sc.render.engine = "CYCLES"
    sc.cycles.samples = args.samples
    sc.cycles.use_denoise = False
    sc.render.film_transparent = True
    sc.render.resolution_x = sc.render.resolution_y = px
    sc.render.resolution_percentage = 100
    sc.render.image_settings.file_format = "PNG"
    sc.render.image_settings.color_mode = "RGBA"
    sc.render.image_settings.color_depth = "8"
    sc.view_settings.view_transform = "Standard"
    sc.view_settings.look = "None"

    # Légère lumière ambiante pour ne pas avoir une face nuit totalement noire
    world = bpy.data.worlds.new("world")
    sc.world = world
    world.use_nodes = True
    world.node_tree.nodes["Background"].inputs[0].default_value = (0.05, 0.05, 0.05, 1)

    # Caméra orthographique, regarde vers +Y, haut = +Z
    bpy.ops.object.camera_add(location=(0, -10, 0), rotation=(math.pi / 2, 0, 0))
    cam = bpy.context.object
    cam.data.type = "ORTHO"
    cam.data.ortho_scale = canvas_units
    sc.camera = cam

    # Soleil
    bpy.ops.object.light_add(type="SUN")
    sun = bpy.context.object
    sun.data.energy = 3.5
    sun.rotation_euler = (-TO_LIGHT).to_track_quat("-Z", "Y").to_euler()
    return sc


def add_sphere(radius=1.0):
    bpy.ops.mesh.primitive_uv_sphere_add(segments=128, ring_count=64, radius=radius)
    bpy.ops.object.shade_smooth()
    return bpy.context.object


def render(sc, path):
    sc.render.filepath = path
    bpy.ops.render.render(write_still=True)


# --------------------------------------------------------------------------- helpers nodes
def new_mat(name):
    m = bpy.data.materials.new(name)
    m.use_nodes = True
    nt = m.node_tree
    nt.nodes.clear()
    out = nt.nodes.new("ShaderNodeOutputMaterial")
    return m, nt, out


def N(nt, kind, **props):
    node = nt.nodes.new(kind)
    for k, v in props.items():
        setattr(node, k, v)
    return node


def L(nt, a, b):
    nt.links.new(a, b)


def ramp(nt, stops, interp="LINEAR"):
    """ColorRamp en niveaux de gris. stops = [(position, valeur), ...]"""
    node = N(nt, "ShaderNodeValToRGB")
    cr = node.color_ramp
    cr.interpolation = interp
    e0, e1 = cr.elements[0], cr.elements[1]
    e1.position = stops[-1][0]
    e1.color = (stops[-1][1],) * 3 + (1,)
    e0.position = stops[0][0]
    e0.color = (stops[0][1],) * 3 + (1,)
    for pos, val in stops[1:-1]:
        e = cr.elements.new(pos)
        e.color = (val,) * 3 + (1,)
    return node


def map_range(nt, src, fmin, fmax, tmin, tmax):
    n = N(nt, "ShaderNodeMapRange")
    n.clamp = True
    n.inputs[1].default_value = fmin
    n.inputs[2].default_value = fmax
    n.inputs[3].default_value = tmin
    n.inputs[4].default_value = tmax
    L(nt, src, n.inputs[0])
    return n.outputs[0]


def height_node(nt, p):
    """Bruit 3D partagé (coordonnées objet de la sphère) -> hauteur 0..1"""
    tc = N(nt, "ShaderNodeTexCoord")
    mp = N(nt, "ShaderNodeMapping")
    mp.inputs["Location"].default_value = p["offset"]
    nz = N(nt, "ShaderNodeTexNoise")
    nz.noise_dimensions = "3D"
    nz.inputs["Scale"].default_value = p["scale"]
    nz.inputs["Detail"].default_value = p["detail"]
    nz.inputs["Roughness"].default_value = p["rough"]
    L(nt, tc.outputs["Object"], mp.inputs["Vector"])
    L(nt, mp.outputs["Vector"], nz.inputs["Vector"])
    return nz.outputs["Fac"]


def with_alpha(nt, out, shader, alpha):
    """Surface = mix(transparent, shader, alpha)"""
    tr = N(nt, "ShaderNodeBsdfTransparent")
    mix = N(nt, "ShaderNodeMixShader")
    L(nt, alpha, mix.inputs[0])
    L(nt, tr.outputs[0], mix.inputs[1])
    L(nt, shader, mix.inputs[2])
    L(nt, mix.outputs[0], out.inputs["Surface"])


# --------------------------------------------------------------------------- calques
def layer_territory(sc, path, idx):
    """idx 0 = sol de base ; idx >= 1 = patch de biome numéro idx (territory_{idx+1})"""
    sphere = add_sphere()
    m, nt, out = new_mat("territory")
    h = height_node(nt, P["land"])

    diff = N(nt, "ShaderNodeBsdfDiffuse")
    bump = N(nt, "ShaderNodeBump")
    bump.inputs["Strength"].default_value = P["relief"]
    bump.inputs["Distance"].default_value = 0.08
    L(nt, h, bump.inputs["Height"])
    L(nt, bump.outputs["Normal"], diff.inputs["Normal"])

    if idx == 0:
        grey = map_range(nt, h, 0.25, 0.75, 0.22, 0.90)
        L(nt, grey, diff.inputs["Color"])
        L(nt, diff.outputs[0], out.inputs["Surface"])
    else:
        # Patches de biome : masque issu d'un bruit propre à ce calque, grisé différemment
        pp = P["patches"][idx - 1]
        hp = height_node(nt, pp)
        mask = ramp(nt, [(0, 0), (pp["thr"] - 0.04, 0), (pp["thr"] + 0.04, 1), (1, 1)])
        L(nt, hp, mask.inputs[0])
        grey = map_range(nt, h, 0.25, 0.75, pp["lo"], pp["hi"])
        L(nt, grey, diff.inputs["Color"])
        with_alpha(nt, out, diff.outputs[0], mask.outputs[0])

    sphere.data.materials.append(m)
    render(sc, path)


def layer_ocean(sc, path):
    sphere = add_sphere()
    m, nt, out = new_mat("ocean")
    h = height_node(nt, P["land"])           # même bruit que le territoire
    sea = P["sea"]

    # alpha : opaque sous le niveau de la mer, bord adouci pour l'anti-aliasing
    mask = ramp(nt, [(0, 1), (sea - 0.008, 1), (sea, 0), (1, 0)])
    L(nt, h, mask.inputs[0])

    # gris : plus clair près de la côte, plus sombre en profondeur
    grey = map_range(nt, h, sea - 0.2, sea, 0.35, 0.85)
    bsdf = N(nt, "ShaderNodeBsdfPrincipled")
    bsdf.inputs["Roughness"].default_value = 0.25
    L(nt, grey, bsdf.inputs["Base Color"])

    with_alpha(nt, out, bsdf.outputs[0], mask.outputs[0])
    sphere.data.materials.append(m)
    render(sc, path)


def layer_atmosphere(sc, path):
    bpy.ops.mesh.primitive_plane_add(size=2)
    plane = bpy.context.object
    plane.rotation_euler = (math.pi / 2, 0, 0)   # face caméra ; y objet = z monde
    plane.scale = (ATM_R, ATM_R, ATM_R)

    m, nt, out = new_mat("atmosphere")
    tc = N(nt, "ShaderNodeTexCoord")
    length = N(nt, "ShaderNodeVectorMath", operation="LENGTH")
    L(nt, tc.outputs["Object"], length.inputs[0])
    r = length.outputs[1]                         # 0 = centre, 1 = bord extérieur

    tp = 1.0 / ATM_R                              # bord de la planète
    halo = ramp(nt, [(0, 0), (0.55, 0.03), (tp - 0.06, 0.20), (tp, 0.70),
                     (tp + 0.4 * (1 - tp), 0.25), (1.0, 0)])
    L(nt, r, halo.inputs[0])

    # Plus lumineux côté soleil (direction du soleil projetée à l'écran)
    nrm = N(nt, "ShaderNodeVectorMath", operation="NORMALIZE")
    L(nt, tc.outputs["Object"], nrm.inputs[0])
    dot = N(nt, "ShaderNodeVectorMath", operation="DOT_PRODUCT")
    sl = Vector((TO_LIGHT.x, TO_LIGHT.z, 0)).normalized()
    dot.inputs[1].default_value = (sl.x, sl.y, 0)
    L(nt, nrm.outputs[0], dot.inputs[0])
    day = map_range(nt, dot.outputs[1], -1.0, 1.0, 0.30, 1.0)

    alpha = N(nt, "ShaderNodeMath", operation="MULTIPLY")
    L(nt, halo.outputs[0], alpha.inputs[0])
    L(nt, day, alpha.inputs[1])

    emit = N(nt, "ShaderNodeEmission")
    emit.inputs["Strength"].default_value = 1.0
    with_alpha(nt, out, emit.outputs[0], alpha.outputs[0])
    plane.data.materials.append(m)
    render(sc, path)


def layer_rings(sc, path):
    R = P["ring"]
    # La planète sert de "holdout" : elle masque la partie arrière des anneaux
    planet = add_sphere()
    planet.is_holdout = True

    bpy.ops.mesh.primitive_plane_add(size=2)
    ring = bpy.context.object
    ring.rotation_euler = (R["tilt"], R["roll"], 0)
    ring.scale = (R["outer"],) * 3

    m, nt, out = new_mat("rings")
    tc = N(nt, "ShaderNodeTexCoord")
    length = N(nt, "ShaderNodeVectorMath", operation="LENGTH")
    L(nt, tc.outputs["Object"], length.inputs[0])
    dist = length.outputs[1]                      # 0..1 (1 = bord extérieur)

    # Bandes radiales : bruit 3D lu le long du rayon
    mul = N(nt, "ShaderNodeMath", operation="MULTIPLY")
    mul.inputs[1].default_value = R["freq"]
    L(nt, dist, mul.inputs[0])
    comb = N(nt, "ShaderNodeCombineXYZ")
    comb.inputs["Y"].default_value = R["noise_y"]
    L(nt, mul.outputs[0], comb.inputs["X"])
    nz = N(nt, "ShaderNodeTexNoise")
    nz.noise_dimensions = "3D"
    nz.inputs["Scale"].default_value = 1.0
    nz.inputs["Detail"].default_value = 3.0
    nz.inputs["Roughness"].default_value = 0.6
    L(nt, comb.outputs[0], nz.inputs["Vector"])
    band = ramp(nt, [(0.30, 0.0), (0.70, 1.0)])
    L(nt, nz.outputs["Fac"], band.inputs[0])

    # Masque annulaire
    inner = R["inner"] / R["outer"]
    edge = ramp(nt, [(0, 0), (inner - 0.006, 0), (inner, 1), (0.985, 1), (1.0, 0)])
    L(nt, dist, edge.inputs[0])

    dens = map_range(nt, band.outputs[0], 0.0, 1.0, 0.10, 1.0)
    alpha = N(nt, "ShaderNodeMath", operation="MULTIPLY")
    L(nt, edge.outputs[0], alpha.inputs[0])
    L(nt, dens, alpha.inputs[1])

    grey = map_range(nt, band.outputs[0], 0.0, 1.0, 0.45, 0.95)
    diff = N(nt, "ShaderNodeBsdfDiffuse")
    trans = N(nt, "ShaderNodeBsdfTranslucent")    # face non éclairée visible aussi
    L(nt, grey, diff.inputs["Color"])
    L(nt, grey, trans.inputs["Color"])
    mix = N(nt, "ShaderNodeMixShader")
    mix.inputs[0].default_value = 0.5
    L(nt, diff.outputs[0], mix.inputs[1])
    L(nt, trans.outputs[0], mix.inputs[2])

    with_alpha(nt, out, mix.outputs[0], alpha.outputs[0])
    ring.data.materials.append(m)
    render(sc, path)


# --------------------------------------------------------------------------- main
def main():
    out_dir = os.path.abspath(os.path.join(args.out, f"planet_{args.seed:04d}"))
    os.makedirs(out_dir, exist_ok=True)
    files = {}

    def path(n):
        files[n] = f"{n}.png"
        return os.path.join(out_dir, f"{n}.png")

    sc = setup_scene(PLANET_CANVAS, args.size)
    layer_territory(sc, path("territory_1"), 0)

    for i in range(1, args.territories):
        sc = setup_scene(PLANET_CANVAS, args.size)
        layer_territory(sc, path(f"territory_{i + 1}"), i)

    sc = setup_scene(PLANET_CANVAS, args.size)
    layer_ocean(sc, path("ocean"))

    sc = setup_scene(PLANET_CANVAS, args.size)
    layer_atmosphere(sc, path("atmosphere"))

    if not args.no_rings:
        sc = setup_scene(RING_CANVAS_EFF, RING_PX)
        layer_rings(sc, path("rings"))

    manifest = {
        "seed": args.seed,
        "territories": args.territories,
        "files": files,
        "planet_px": args.size,
        "ring_px": RING_PX,
        "note": "Tous les calques ont la même échelle px/unité : scale identique "
                "(1.0) dans icons, centrés (shift {0,0}).",
        "params": {
            "sea_level": P["sea"],
            "relief": P["relief"],
            "land": P["land"],
            "patches": P["patches"][:args.territories - 1],
            "ring": {k: (v if not isinstance(v, float) else round(v, 4))
                     for k, v in P["ring"].items()},
        },
    }
    with open(os.path.join(out_dir, "manifest.json"), "w") as f:
        json.dump(manifest, f, indent=2)
    print("OK ->", out_dir)


main()
