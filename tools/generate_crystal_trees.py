"""
generate_crystal_trees.py : génère des sprites d'arbres de cristal pour Factorio (Blender, Cycles).

Usage (headless) :
    blender -b -P generate_crystal_trees.py -- --count 8 --seed 1 --out graphics/trees

Chaque arbre est construit procéduralement (colonnes de cristal hexagonales pointues : tronc +
branches + éclats au sol) avec un style, une palette, une taille et une structure aléatoires.
Même --seed = mêmes arbres.

Sortie pour l'arbre n (calques alignés : même taille, même `shift`) :
    crystal_NN_trunk.png         tronc + éclats au sol (sombre)
    crystal_NN_leaves.png        cristaux des branches (lumineux)  -> `leaves` de TreeVariation
    crystal_NN_shadow.png        ombre de tout l'arbre
    crystal_NN_shadow_trunk.png  ombre du tronc seul                -> dernière frame (étape sans feuilles)
    crystal_NN_preview.png       aperçu composé sur un sol sombre (pas utilisé par le jeu)
    manifest.json                tailles, shift, scale, palette, style... de chaque arbre
    trees.lua                    table `variations` prête à coller (voir les notes dedans)

Rendu : caméra orthographique inclinée, le sol n'est pas écrasé (comme Factorio) ; lumière en haut
à gauche, ombre vers la droite. Le sprite est cadré au plus juste (arbre + ombre).
"""
import bpy
import bmesh
import sys
import os
import math
import json
import random
import argparse
from mathutils import Vector, Matrix

argv = sys.argv[sys.argv.index("--") + 1:] if "--" in sys.argv else []
ap = argparse.ArgumentParser()
ap.add_argument("--count", type=int, default=8, help="nombre d'arbres à générer")
ap.add_argument("--seed", type=int, default=1)
ap.add_argument("--out", default="out/crystal_trees")
ap.add_argument("--start", type=int, default=1, help="numéro du premier arbre (noms de fichiers)")
ap.add_argument("--ppt", type=int, default=64, help="pixels par tile dans l'image (64 => scale 0.5)")
ap.add_argument("--pitch", type=float, default=50.0, help="inclinaison de la caméra en degrés (90 = vue du dessus)")
ap.add_argument("--vscale", type=float, default=0.9, help="hauteur à l'écran d'une unité verticale (en tiles)")
ap.add_argument("--min-height", type=float, default=2.2, help="hauteur mini du tronc (tiles)")
ap.add_argument("--max-height", type=float, default=4.2, help="hauteur maxi du tronc (tiles)")
ap.add_argument("--palette", default="random", help="random | cyan | magenta | violet | green | amber | ice")
ap.add_argument("--style", default="random", help="random | spire | candelabra | cluster")
ap.add_argument("--glow", type=float, default=1.0, help="intensité de l'émission des cristaux")
ap.add_argument("--samples", type=int, default=48)
ap.add_argument("--no-preview", action="store_true")
ap.add_argument("--lua-dir", default="__mon_mod__/graphics/trees/",
                help="chemin Factorio des images, utilisé dans trees.lua")
args = ap.parse_args(argv)

# lumière principale : en haut à gauche, ombre vers la droite (et un peu vers le bas)
KEY = Vector((-0.35, 0.06, 0.93)).normalized()   # assez haute : l'axe vertical est étiré, ça garde des ombres courtes
FILL = Vector((0.4, -0.9, 0.4)).normalized()
PITCH = math.radians(max(20.0, min(89.0, args.pitch)))
SY = 1.0 / math.sin(PITCH)                       # compense l'écrasement du sol
SZ = args.vscale / math.cos(PITCH)               # hauteur apparente voulue
SCALE_MAT = Matrix.Diagonal((1.0, SY, SZ, 1.0))

# (base, milieu, pointe, tronc) en couleurs linéaires approximatives
PALETTES = {
    "cyan":    ((0.03, 0.12, 0.20), (0.10, 0.55, 0.80), (0.60, 1.00, 1.00), (0.08, 0.10, 0.16)),
    "magenta": ((0.18, 0.02, 0.20), (0.70, 0.12, 0.60), (1.00, 0.55, 0.95), (0.15, 0.07, 0.15)),
    "violet":  ((0.08, 0.04, 0.25), (0.35, 0.20, 0.80), (0.80, 0.70, 1.00), (0.10, 0.08, 0.16)),
    "green":   ((0.02, 0.15, 0.08), (0.10, 0.70, 0.30), (0.65, 1.00, 0.70), (0.07, 0.12, 0.09)),
    "amber":   ((0.25, 0.08, 0.01), (0.90, 0.45, 0.05), (1.00, 0.90, 0.40), (0.16, 0.10, 0.07)),
    "ice":     ((0.10, 0.18, 0.30), (0.50, 0.75, 1.00), (0.95, 1.00, 1.00), (0.14, 0.16, 0.20)),
}

# paramètres par style : (nb troncs, nb branches, élévation branches (deg), longueur relative des branches)
STYLES = {
    "spire":      dict(trunks=(1, 1), branches=(5, 9), elev=(40, 75), blen=(0.20, 0.42), hmul=1.15, clutter=(2, 5)),
    "candelabra": dict(trunks=(1, 2), branches=(8, 14), elev=(18, 55), blen=(0.30, 0.55), hmul=1.0, clutter=(3, 6)),
    "cluster":    dict(trunks=(2, 3), branches=(5, 10), elev=(25, 70), blen=(0.25, 0.50), hmul=0.8, clutter=(4, 8)),
}


# --------------------------------------------------------------------------- géométrie
def add_crystal(bm, base, direction, length, radius, rng, sides=6, tip=0.28, taper=0.7):
    """Colonne facettée à pointe : anneau de base, anneau haut (resserré, légèrement tordu), apex."""
    d = Vector(direction).normalized()
    helper = Vector((0, 0, 1)) if abs(d.z) < 0.9 else Vector((1, 0, 0))
    u = d.cross(helper).normalized()
    v = d.cross(u).normalized()
    shaft = length * (1.0 - tip)
    twist = rng.uniform(-0.35, 0.35)
    base = Vector(base)

    def ring(origin, r, phase):
        pts = []
        for i in range(sides):
            a = 2 * math.pi * i / sides + phase
            rr = r * rng.uniform(0.88, 1.12)                   # facettes irrégulières
            pts.append(bm.verts.new(origin + (u * math.cos(a) + v * math.sin(a)) * rr))
        return pts

    r0 = ring(base, radius, 0.0)
    r1 = ring(base + d * shaft, radius * taper, twist)
    apex = bm.verts.new(base + d * length + u * rng.uniform(-0.03, 0.03) * length)
    for i in range(sides):
        j = (i + 1) % sides
        bm.faces.new([r0[i], r0[j], r1[j], r1[i]])
        bm.faces.new([r1[i], r1[j], apex])
    bm.faces.new(list(reversed(r0)))


def build_tree(rng):
    style_name = rng.choice(list(STYLES)) if args.style == "random" else args.style
    S = STYLES[style_name]
    pal_name = rng.choice(list(PALETTES)) if args.palette == "random" else args.palette

    bm_trunk, bm_leaf = bmesh.new(), bmesh.new()
    trunks = []
    for k in range(rng.randint(*S["trunks"])):
        tilt = math.radians(rng.uniform(0, 6 if k == 0 else 15))
        az = rng.uniform(0, 2 * math.pi)
        d = (math.sin(tilt) * math.cos(az), math.sin(tilt) * math.sin(az), math.cos(tilt))
        base = (rng.uniform(-0.12, 0.12) * (k > 0), rng.uniform(-0.12, 0.12) * (k > 0), -0.05)
        length = rng.uniform(args.min_height, args.max_height) * S["hmul"] * (1.0 if k == 0 else 0.7)
        radius = rng.uniform(0.20, 0.34)
        tip = 0.28
        add_crystal(bm_trunk, base, d, length, radius, rng, sides=rng.choice([5, 6, 6, 7]),
                    tip=tip, taper=rng.uniform(0.6, 0.8))
        trunks.append((Vector(base), Vector(d), length, tip))

    for _ in range(rng.randint(*S["branches"])):
        base, d, L, tip = rng.choice(trunks)
        t = rng.uniform(0.25, 0.85)
        p = base + d * (L * (1 - tip) * t)
        az = rng.uniform(0, 2 * math.pi)
        el = math.radians(rng.uniform(*S["elev"]))
        bd = (math.cos(el) * math.cos(az), math.cos(el) * math.sin(az), math.sin(el))
        bl = L * rng.uniform(*S["blen"]) * (1.15 - 0.6 * t)
        br = rng.uniform(0.07, 0.15)
        add_crystal(bm_leaf, p, bd, bl, br, rng, sides=rng.choice([5, 6]), tip=0.32, taper=0.6)
        if rng.random() < 0.55:                                    # petits cristaux sur la branche
            for _j in range(rng.randint(1, 2)):
                p2 = p + Vector(bd) * (bl * 0.7 * rng.uniform(0.4, 0.85))
                az2 = az + rng.uniform(-1.2, 1.2)
                el2 = math.radians(rng.uniform(30, 80))
                d2 = (math.cos(el2) * math.cos(az2), math.cos(el2) * math.sin(az2), math.sin(el2))
                add_crystal(bm_leaf, p2, d2, bl * rng.uniform(0.35, 0.6), br * 0.6, rng,
                            sides=5, tip=0.35, taper=0.55)

    for _ in range(rng.randint(*S["clutter"])):                   # éclats au sol (restent au stade final)
        az = rng.uniform(0, 2 * math.pi)
        rad = rng.uniform(0.25, 0.65)
        el = math.radians(rng.uniform(15, 45))
        d = (math.cos(el) * math.cos(az), math.cos(el) * math.sin(az), math.sin(el))
        add_crystal(bm_trunk, (math.cos(az) * rad, math.sin(az) * rad, -0.03), d,
                    rng.uniform(0.3, 0.8), rng.uniform(0.05, 0.12), rng, sides=5, tip=0.35, taper=0.6)

    for bm in (bm_trunk, bm_leaf):
        bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
        bmesh.ops.transform(bm, matrix=SCALE_MAT, verts=bm.verts)  # compense pitch + hauteur apparente
    return bm_trunk, bm_leaf, style_name, pal_name


# --------------------------------------------------------------------------- matériaux
def _n(nt, kind, **props):
    node = nt.nodes.new(kind)
    for k, v in props.items():
        setattr(node, k, v)
    return node


def crystal_material(name, colors, height, glow, emit_scale, rough):
    """Dégradé par altitude (base sombre -> pointe claire) + émission qui augmente vers la pointe."""
    base, mid, tip = colors
    m = bpy.data.materials.new(name)
    m.use_nodes = True
    nt = m.node_tree
    nt.nodes.clear()
    out = _n(nt, "ShaderNodeOutputMaterial")
    geo = _n(nt, "ShaderNodeNewGeometry")
    sep = _n(nt, "ShaderNodeSeparateXYZ")
    nt.links.new(geo.outputs["Position"], sep.inputs[0])

    rng_ = _n(nt, "ShaderNodeMapRange")                       # altitude -> 0..1
    rng_.clamp = True
    rng_.inputs[1].default_value = 0.0
    rng_.inputs[2].default_value = max(height, 0.01)
    rng_.inputs[3].default_value = 0.0
    rng_.inputs[4].default_value = 1.0
    nt.links.new(sep.outputs["Z"], rng_.inputs[0])

    ramp = _n(nt, "ShaderNodeValToRGB")
    cr = ramp.color_ramp
    e0, e1 = cr.elements[0], cr.elements[1]
    e1.position, e1.color = 1.0, tuple(tip) + (1,)
    e0.position, e0.color = 0.0, tuple(base) + (1,)
    em = cr.elements.new(0.5)
    em.color = tuple(mid) + (1,)
    nt.links.new(rng_.outputs[0], ramp.inputs[0])

    bsdf = _n(nt, "ShaderNodeBsdfPrincipled")
    bsdf.inputs["Roughness"].default_value = rough
    nt.links.new(ramp.outputs[0], bsdf.inputs["Base Color"])

    strength = _n(nt, "ShaderNodeMapRange")                   # émission : faible à la base, forte à la pointe
    strength.clamp = True
    strength.inputs[1].default_value = 0.0
    strength.inputs[2].default_value = 1.0
    strength.inputs[3].default_value = 0.05 * emit_scale
    strength.inputs[4].default_value = 1.4 * glow * emit_scale
    nt.links.new(rng_.outputs[0], strength.inputs[0])
    emit = _n(nt, "ShaderNodeEmission")
    nt.links.new(ramp.outputs[0], emit.inputs["Color"])
    nt.links.new(strength.outputs[0], emit.inputs["Strength"])

    add = _n(nt, "ShaderNodeAddShader")
    nt.links.new(bsdf.outputs[0], add.inputs[0])
    nt.links.new(emit.outputs[0], add.inputs[1])
    nt.links.new(add.outputs[0], out.inputs["Surface"])
    return m


def flat_material(name, color):
    m = bpy.data.materials.new(name)
    m.use_nodes = True
    nt = m.node_tree
    nt.nodes.clear()
    out = _n(nt, "ShaderNodeOutputMaterial")
    d = _n(nt, "ShaderNodeBsdfDiffuse")
    d.inputs["Color"].default_value = tuple(color) + (1,)
    nt.links.new(d.outputs[0], out.inputs["Surface"])
    return m


# --------------------------------------------------------------------------- scène
def setup_scene():
    bpy.ops.wm.read_factory_settings(use_empty=True)
    sc = bpy.context.scene
    sc.render.engine = "CYCLES"
    sc.cycles.samples = args.samples
    sc.cycles.use_denoise = False
    sc.render.film_transparent = True
    sc.render.resolution_percentage = 100
    sc.render.image_settings.file_format = "PNG"
    sc.render.image_settings.color_mode = "RGBA"
    sc.render.image_settings.color_depth = "8"
    sc.view_settings.view_transform = "Standard"
    sc.view_settings.look = "None"
    world = bpy.data.worlds.new("world")
    sc.world = world
    world.use_nodes = True
    world.node_tree.nodes["Background"].inputs[0].default_value = (0.22, 0.22, 0.25, 1)

    bpy.ops.object.light_add(type="SUN")
    key = bpy.context.object
    key.data.energy = 4.0
    key.data.angle = math.radians(2.5)                        # ombres légèrement douces
    key.rotation_euler = (-KEY).to_track_quat("-Z", "Y").to_euler()
    bpy.ops.object.light_add(type="SUN")
    fill = bpy.context.object
    fill.data.energy = 1.2
    fill.data.angle = math.radians(20)
    fill.rotation_euler = (-FILL).to_track_quat("-Z", "Y").to_euler()
    return sc, fill


def make_mesh_object(name, bm, material):
    mesh = bpy.data.meshes.new(name)
    bm.to_mesh(mesh)
    bm.free()
    obj = bpy.data.objects.new(name, mesh)
    bpy.context.scene.collection.objects.link(obj)
    mesh.materials.append(material)
    return obj


def set_visibility(obj, camera, shadow):
    try:
        obj.visible_camera = camera
        obj.visible_shadow = shadow
    except AttributeError:                                    # Blender < 3.0
        obj.cycles_visibility.camera = camera
        obj.cycles_visibility.shadow = shadow


def project(p):
    """Coordonnées écran (x, y vers le haut), en tiles, d'un point du monde déjà mis à l'échelle."""
    return p.x, p.y * math.sin(PITCH) + p.z * math.cos(PITCH)


def shadow_point(p):
    """Point au sol où l'ombre de p tombe (lumière KEY)."""
    return p - KEY * (p.z / KEY.z)


def frame_bbox(points):
    xs, ys = [], []
    for p in points:
        for q in (p, shadow_point(p)):
            x, y = project(q)
            xs.append(x)
            ys.append(y)
    pad = 0.15
    return min(xs) - pad, max(xs) + pad, min(ys) - pad, max(ys) + pad


def make_camera(sc, bbox):
    xmin, xmax, ymin, ymax = bbox
    w = int(math.ceil((xmax - xmin) * args.ppt))
    h = int(math.ceil((ymax - ymin) * args.ppt))
    w += w % 2
    h += h % 2
    cx, cy = (xmin + xmax) / 2, (ymin + ymax) / 2
    d = Vector((0, math.cos(PITCH), -math.sin(PITCH)))
    right = Vector((1, 0, 0))
    up = Vector((0, math.sin(PITCH), math.cos(PITCH)))
    target = right * cx + up * cy
    bpy.ops.object.camera_add(location=tuple(target - d * 30))
    cam = bpy.context.object
    cam.rotation_euler = d.to_track_quat("-Z", "Y").to_euler()
    cam.data.type = "ORTHO"
    cam.data.ortho_scale = max(w, h) / args.ppt
    sc.camera = cam
    sc.render.resolution_x, sc.render.resolution_y = w, h
    return w, h, cx, cy


def render(sc, path):
    sc.render.filepath = path
    bpy.ops.render.render(write_still=True)


# --------------------------------------------------------------------------- un arbre
def make_tree(index, rng, out_dir):
    sc, fill = setup_scene()
    bm_trunk, bm_leaf, style, pal = build_tree(rng)
    points = [v.co.copy() for v in bm_trunk.verts] + [v.co.copy() for v in bm_leaf.verts]
    height = max(p.z for p in points)
    base, mid, tip, trunk_col = PALETTES[pal]

    trunk = make_mesh_object("trunk", bm_trunk,
                             crystal_material("trunk", (trunk_col, tuple(c * 1.6 for c in trunk_col), mid),
                                              height, args.glow, 0.25, 0.4))
    leaves = make_mesh_object("leaves", bm_leaf,
                              crystal_material("leaves", (base, mid, tip), height, args.glow, 1.0, 0.12))
    w, h, cx, cy = make_camera(sc, frame_bbox(points))

    bpy.ops.mesh.primitive_plane_add(size=80)
    ground = bpy.context.object
    ground.data.materials.append(flat_material("ground", (0.10, 0.075, 0.085)))
    ground.hide_render = True

    name = f"crystal_{index:02d}"
    p = lambda suffix: os.path.join(out_dir, f"{name}_{suffix}.png")

    # 1) tronc seul (les cristaux ne projettent pas d'ombre dessus : le stade final doit rester propre)
    set_visibility(trunk, True, True)
    set_visibility(leaves, False, False)
    render(sc, p("trunk"))

    # 2) cristaux seuls (le tronc leur projette son ombre mais n'apparaît pas)
    set_visibility(trunk, False, True)
    set_visibility(leaves, True, True)
    render(sc, p("leaves"))

    # 3) ombres : sol "shadow catcher", objets invisibles mais qui projettent
    ground.hide_render = False
    try:
        ground.is_shadow_catcher = True
    except AttributeError:
        ground.cycles.is_shadow_catcher = True
    fill.hide_render = True
    set_visibility(trunk, False, True)
    set_visibility(leaves, False, True)
    render(sc, p("shadow"))
    set_visibility(leaves, False, False)
    render(sc, p("shadow_trunk"))

    # 4) aperçu composé sur un sol opaque
    if not args.no_preview:
        try:
            ground.is_shadow_catcher = False
        except AttributeError:
            ground.cycles.is_shadow_catcher = False
        fill.hide_render = False
        sc.render.film_transparent = False
        set_visibility(trunk, True, True)
        set_visibility(leaves, True, True)
        render(sc, p("preview"))

    return {
        "name": name,
        "seed": index,
        "style": style,
        "palette": pal,
        "width": w,
        "height": h,
        "height_tiles": round(height * math.cos(PITCH), 2),   # hauteur apparente à l'écran
        "shift": [round(cx, 4), round(-cy, 4)],          # centre du sprite par rapport au pied de l'arbre
        "scale": 32.0 / args.ppt,
        "files": {"trunk": f"{name}_trunk.png", "leaves": f"{name}_leaves.png",
                  "shadow": f"{name}_shadow.png", "shadow_trunk": f"{name}_shadow_trunk.png",
                  "preview": f"{name}_preview.png"},
    }


# --------------------------------------------------------------------------- Lua
def lua_variations(entries, rel):
    lines = [
        "-- Généré par generate_crystal_trees.py. À adapter à ton TreePrototype :",
        "--   * frames : `leaves` a N frames, `shadow` N+1 (la dernière = étape sans feuilles).",
        "--     Ici N = 1 : leaves = 1 frame, trunk et shadow = 2 frames (via `stripes`).",
        "--   * leaf_generation / branch_generation sont obligatoires : remplace particle_name",
        "--     par une de tes particules (éclats de cristal).",
        f'local dir = "{rel}"',
        "",
        "local function anim(files, w, h, shift, scale)",
        "  local stripes = {}",
        "  for _, f in ipairs(files) do",
        "    stripes[#stripes + 1] = { filename = dir .. f, width_in_frames = 1, height_in_frames = 1 }",
        "  end",
        "  return { width = w, height = h, frame_count = #files, stripes = stripes, shift = shift, scale = scale }",
        "end",
        "",
        "local particles = {",
        '  type = "create-particle", repeat_count = 15, particle_name = "REPLACE_ME",',
        "  initial_height = 2.0, initial_height_deviation = 2.0,",
        "  offset_deviation = { { -0.5, -0.5 }, { 0.5, 0.5 } },",
        "  speed_from_center = 0.01, speed_from_center_deviation = 0.03,",
        "}",
        "",
        "return {",
    ]
    for e in entries:
        f, s = e["files"], e["shift"]
        sh = f"{{ {s[0]}, {s[1]} }}"
        lines += [
            "  { -- " + f"{e['name']} ({e['style']}, {e['palette']})",
            f"    trunk  = anim({{ \"{f['trunk']}\", \"{f['trunk']}\" }}, {e['width']}, {e['height']}, {sh}, {e['scale']}),",
            f"    leaves = anim({{ \"{f['leaves']}\" }}, {e['width']}, {e['height']}, {sh}, {e['scale']}),",
            f"    shadow = anim({{ \"{f['shadow']}\", \"{f['shadow_trunk']}\" }}, {e['width']}, {e['height']}, {sh}, {e['scale']}),",
            "    leaf_generation = particles,",
            "    branch_generation = particles,",
            "  },",
        ]
    lines.append("}")
    return "\n".join(lines) + "\n"


def main():
    out_dir = os.path.abspath(args.out)
    os.makedirs(out_dir, exist_ok=True)
    entries = []
    for i in range(args.count):
        index = args.start + i
        rng = random.Random(args.seed * 100003 + index)
        entries.append(make_tree(index, rng, out_dir))
        print(f"[{i + 1}/{args.count}] {entries[-1]['name']} : {entries[-1]['style']}, "
              f"{entries[-1]['palette']}, {entries[-1]['width']}x{entries[-1]['height']}px")
    with open(os.path.join(out_dir, "manifest.json"), "w") as f:
        json.dump({"ppt": args.ppt, "pitch": args.pitch, "vscale": args.vscale, "trees": entries}, f, indent=2)
    rel = args.lua_dir if args.lua_dir.endswith("/") else args.lua_dir + "/"
    with open(os.path.join(out_dir, "trees.lua"), "w", encoding="utf-8") as f:
        f.write(lua_variations(entries, rel))
    print("OK ->", out_dir)


main()
