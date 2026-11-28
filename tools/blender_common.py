"""
blender_common.py : fonctions partagées par generate_gas_giant.py et generate_star.py.
À placer dans le MÊME dossier que ces scripts. Ne se lance pas seul.
"""
import bpy
import sys
import os
import math
import json
from mathutils import Vector

# Soleil en haut à gauche, côté caméra (direction vers la lumière)
TO_LIGHT = Vector((-0.5, -0.6, 0.6)).normalized()


def script_args():
    return sys.argv[sys.argv.index("--") + 1:] if "--" in sys.argv else []


# --------------------------------------------------------------------------- scène
def setup_scene(canvas_units, px, samples, sun_energy=3.5, ambient=0.05):
    bpy.ops.wm.read_factory_settings(use_empty=True)
    sc = bpy.context.scene
    sc.render.engine = "CYCLES"
    sc.cycles.samples = samples
    sc.cycles.use_denoise = False
    sc.render.film_transparent = True
    sc.render.resolution_x = sc.render.resolution_y = px
    sc.render.resolution_percentage = 100
    sc.render.image_settings.file_format = "PNG"
    sc.render.image_settings.color_mode = "RGBA"
    sc.render.image_settings.color_depth = "8"
    sc.view_settings.view_transform = "Standard"
    sc.view_settings.look = "None"

    world = bpy.data.worlds.new("world")
    sc.world = world
    world.use_nodes = True
    world.node_tree.nodes["Background"].inputs[0].default_value = (ambient, ambient, ambient, 1)

    # Caméra orthographique, regarde vers +Y, haut = +Z
    bpy.ops.object.camera_add(location=(0, -10, 0), rotation=(math.pi / 2, 0, 0))
    cam = bpy.context.object
    cam.data.type = "ORTHO"
    cam.data.ortho_scale = canvas_units
    sc.camera = cam

    if sun_energy > 0:
        bpy.ops.object.light_add(type="SUN")
        sun = bpy.context.object
        sun.data.energy = sun_energy
        sun.rotation_euler = (-TO_LIGHT).to_track_quat("-Z", "Y").to_euler()
    return sc


def add_sphere(radius=1.0):
    bpy.ops.mesh.primitive_uv_sphere_add(segments=128, ring_count=64, radius=radius)
    bpy.ops.object.shade_smooth()
    return bpy.context.object


def render(sc, path):
    sc.render.filepath = path
    bpy.ops.render.render(write_still=True)


# --------------------------------------------------------------------------- nodes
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


def _set(nt, sock_in, v):
    """v = socket (lien) ou valeur constante."""
    if isinstance(v, bpy.types.NodeSocket):
        L(nt, v, sock_in)
    else:
        sock_in.default_value = v


def M(nt, op, a, b=None, clamp=False):
    """Math node -> socket de sortie. a, b : socket ou float."""
    n = N(nt, "ShaderNodeMath", operation=op)
    n.use_clamp = clamp
    _set(nt, n.inputs[0], a)
    if b is not None:
        _set(nt, n.inputs[1], b)
    return n.outputs[0]


def VS(nt, op, a, b=None):
    """Vector Math -> sortie scalaire (DOT_PRODUCT, LENGTH...). b : socket ou tuple."""
    n = N(nt, "ShaderNodeVectorMath", operation=op)
    _set(nt, n.inputs[0], a)
    if b is not None:
        _set(nt, n.inputs[1], b)
    return n.outputs[1]


def VV(nt, op, a, b=None):
    """Vector Math -> sortie vectorielle."""
    n = N(nt, "ShaderNodeVectorMath", operation=op)
    _set(nt, n.inputs[0], a)
    if b is not None:
        _set(nt, n.inputs[1], b)
    return n.outputs[0]


def vscale(nt, vec, s):
    n = N(nt, "ShaderNodeVectorMath", operation="SCALE")
    L(nt, vec, n.inputs[0])
    n.inputs[3].default_value = s
    return n.outputs[0]


def sep_xyz(nt, vec):
    n = N(nt, "ShaderNodeSeparateXYZ")
    L(nt, vec, n.inputs[0])
    return n.outputs["X"], n.outputs["Y"], n.outputs["Z"]


def mapping(nt, vec, loc=(0, 0, 0), scale=(1, 1, 1)):
    mp = N(nt, "ShaderNodeMapping")
    mp.inputs["Location"].default_value = loc
    mp.inputs["Scale"].default_value = scale
    L(nt, vec, mp.inputs["Vector"])
    return mp.outputs["Vector"]


def noise(nt, vec, scale, detail=4.0, rough=0.5, distortion=0.0):
    nz = N(nt, "ShaderNodeTexNoise")
    nz.noise_dimensions = "3D"
    nz.inputs["Scale"].default_value = scale
    nz.inputs["Detail"].default_value = detail
    nz.inputs["Roughness"].default_value = rough
    if distortion:
        nz.inputs["Distortion"].default_value = distortion
    L(nt, vec, nz.inputs["Vector"])
    return nz


def ramp(nt, stops, interp="LINEAR"):
    """ColorRamp en niveaux de gris. stops = [(position, valeur), ...] (>= 2)."""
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


def with_alpha(nt, out, shader, alpha):
    """Surface = mix(transparent, shader, alpha)"""
    tr = N(nt, "ShaderNodeBsdfTransparent")
    mix = N(nt, "ShaderNodeMixShader")
    L(nt, alpha, mix.inputs[0])
    L(nt, tr.outputs[0], mix.inputs[1])
    L(nt, shader, mix.inputs[2])
    L(nt, mix.outputs[0], out.inputs["Surface"])


# --------------------------------------------------------------------------- calques communs
def halo_layer(sc, path, extent, stops, day_min=None, lumpy=0.0, lumpy_scale=3.0, seed_off=0.0):
    """
    Halo radial émissif (atmosphère, couronne...). Un plan face caméra de rayon `extent`
    (unités Blender) ; position 0..1 des `stops` = distance au centre / extent.
    day_min : si défini, halo plus lumineux côté soleil (de day_min à 1).
    lumpy   : 0..1, irrégularité du halo (bruit).
    """
    bpy.ops.mesh.primitive_plane_add(size=2)
    plane = bpy.context.object
    plane.rotation_euler = (math.pi / 2, 0, 0)    # face caméra ; y objet = z monde
    plane.scale = (extent, extent, extent)

    m, nt, out = new_mat("halo")
    tc = N(nt, "ShaderNodeTexCoord")
    obj = tc.outputs["Object"]
    halo = ramp(nt, stops)
    L(nt, VS(nt, "LENGTH", obj), halo.inputs[0])
    alpha = halo.outputs[0]

    if day_min is not None:
        nrm = VV(nt, "NORMALIZE", obj)
        sl = Vector((TO_LIGHT.x, TO_LIGHT.z, 0)).normalized()
        dot = VS(nt, "DOT_PRODUCT", nrm, (sl.x, sl.y, 0))
        day = map_range(nt, dot, -1.0, 1.0, day_min, 1.0)
        alpha = M(nt, "MULTIPLY", alpha, day)

    if lumpy > 0:
        nz = noise(nt, mapping(nt, obj, (seed_off, 0, 0), (lumpy_scale,) * 3), 1.0, detail=3.0)
        alpha = M(nt, "MULTIPLY", alpha, map_range(nt, nz.outputs["Fac"], 0.3, 0.7, 1 - lumpy, 1.0))

    emit = N(nt, "ShaderNodeEmission")
    emit.inputs["Strength"].default_value = 1.0
    with_alpha(nt, out, emit.outputs[0], alpha)
    plane.data.materials.append(m)
    render(sc, path)


def rings_layer(sc, path, R):
    """
    Anneaux inclinés avec bandes radiales. R = dict(tilt, roll, inner, outer, freq, noise_y).
    La planète sert de holdout : elle masque la partie arrière des anneaux.
    """
    planet = add_sphere()
    planet.is_holdout = True

    bpy.ops.mesh.primitive_plane_add(size=2)
    ring = bpy.context.object
    ring.rotation_euler = (R["tilt"], R["roll"], 0)
    ring.scale = (R["outer"],) * 3

    m, nt, out = new_mat("rings")
    tc = N(nt, "ShaderNodeTexCoord")
    dist = VS(nt, "LENGTH", tc.outputs["Object"])          # 0..1 (1 = bord extérieur)

    comb = N(nt, "ShaderNodeCombineXYZ")
    comb.inputs["Y"].default_value = R["noise_y"]
    L(nt, M(nt, "MULTIPLY", dist, R["freq"]), comb.inputs["X"])
    nz = noise(nt, comb.outputs[0], 1.0, detail=3.0, rough=0.6)
    band = ramp(nt, [(0.30, 0.0), (0.70, 1.0)])
    L(nt, nz.outputs["Fac"], band.inputs[0])

    inner = R["inner"] / R["outer"]
    edge = ramp(nt, [(0, 0), (inner - 0.006, 0), (inner, 1), (0.985, 1), (1.0, 0)])
    L(nt, dist, edge.inputs[0])

    dens = map_range(nt, band.outputs[0], 0.0, 1.0, 0.10, 1.0)
    alpha = M(nt, "MULTIPLY", edge.outputs[0], dens)

    grey = map_range(nt, band.outputs[0], 0.0, 1.0, 0.45, 0.95)
    diff = N(nt, "ShaderNodeBsdfDiffuse")
    trans = N(nt, "ShaderNodeBsdfTranslucent")            # face non éclairée visible aussi
    L(nt, grey, diff.inputs["Color"])
    L(nt, grey, trans.inputs["Color"])
    mix = N(nt, "ShaderNodeMixShader")
    mix.inputs[0].default_value = 0.5
    L(nt, diff.outputs[0], mix.inputs[1])
    L(nt, trans.outputs[0], mix.inputs[2])

    with_alpha(nt, out, mix.outputs[0], alpha)
    ring.data.materials.append(m)
    render(sc, path)


def write_manifest(out_dir, data):
    with open(os.path.join(out_dir, "manifest.json"), "w") as f:
        json.dump(data, f, indent=2)
