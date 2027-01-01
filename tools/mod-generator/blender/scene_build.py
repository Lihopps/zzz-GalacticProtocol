"""Construction de scène partagée : icônes (render.py) et entités (render_entity.py)."""
import math

import bpy
import bmesh
from mathutils import Euler, Matrix, Vector

import primitives
import materials

NO_BEVEL = {"rock", "sphere", "torus", "coil", "path", "arc"}   # sauf si "bevel" explicite dans la part
FLAT_BY_DEFAULT = {"rock", "crystal"}
BEVEL_MIN_ANGLE = math.radians(30)   # arêtes plus vives que ça sont biseautées
SHARP_ANGLE = math.radians(40)       # au-delà : ombrage dur
AXES = {"x": (1, 0, 0), "y": (0, 1, 0), "z": (0, 0, 1)}


def bevel_mesh(bm, width):
    sharp = [e for e in bm.edges
             if (a := e.calc_face_angle(None)) is not None and a > BEVEL_MIN_ANGLE]
    if not sharp or width <= 0:
        return
    try:
        bmesh.ops.bevel(bm, geom=sharp, offset=width, offset_type="OFFSET",
                        segments=2, profile=0.5, affect="EDGES",
                        clamp_overlap=True, loop_slide=True)
    except Exception as e:  # un biseau raté ne doit pas faire échouer le rendu
        print(f"[warn] bevel ignoré: {e}")


def shade_mesh(bm, mesh, mode):
    if mode == "flat":
        for f in bm.faces:
            f.smooth = False
        return
    for f in bm.faces:
        f.smooth = True
    if mode == "auto":
        for e in bm.edges:
            a = e.calc_face_angle(None)
            if a is not None and a > SHARP_ANGLE:
                e.smooth = False
    if hasattr(mesh, "use_auto_smooth"):      # Blender < 4.1
        mesh.use_auto_smooth = True
        mesh.auto_smooth_angle = math.pi


def anim_matrix(anim, t):
    """Mouvement d'une pièce à l'instant t (0..1 sur la boucle). M = ... T · R · Anim(t) · S"""
    if not anim:
        return Matrix.Identity(4)
    ph = t + float(anim.get("phase", 0.0))
    ax = anim.get("axis", "z")
    if anim.get("type") == "rotate":
        return Matrix.Rotation(math.tau * anim.get("turns", 1) * ph, 4, ax.upper())
    if anim.get("type") == "slide":
        d = float(anim.get("amp", 0.2)) * math.sin(math.tau * anim.get("cycles", 1) * ph)
        return Matrix.Translation(Vector(AXES[ax]) * d)
    return Matrix.Identity(4)


def pulse_factor(anim, t):
    if anim and anim.get("type") == "pulse":
        mn = float(anim.get("min", 0.3))
        ph = t + float(anim.get("phase", 0.0))
        return mn + (1 - mn) * (0.5 + 0.5 * math.sin(math.tau * anim.get("cycles", 1) * ph))
    return 1.0


def build_objects(spec, scene):
    """Crée les objets. Retourne (objects, instances, infos).

    instances : une par objet, avec pre (groupe/array/radial) et base (pos·rot) -> matrix_world = pre @ base @ Anim
    infos     : une par pièce du spec (mesh, matériau, émission de repos)
    """
    global_bevel = float(spec.get("bevel", 0.03))
    grot = Euler([math.radians(a) for a in spec.get("rotate", [0, 0, 0])], "XYZ").to_matrix().to_4x4()
    objects, instances, infos = [], [], []

    groups = {}
    for gname, g in (spec.get("groups") or {}).items():
        rl = Euler([math.radians(a) for a in g.get("rot", [0, 0, 0])], "XYZ").to_matrix().to_4x4()
        groups[gname] = Matrix.Translation(Vector(g.get("pos", [0, 0, 0]))) @ rl

    for i, part in enumerate(spec["parts"]):
        prim = part["prim"]
        sx, sy, sz = part.get("scale", [1, 1, 1])
        bm = primitives.BUILDERS[prim](part.get("params", {}))
        bm.transform(Matrix.Diagonal((sx, sy, sz, 1.0)))

        bevel = part.get("bevel", 0.0 if prim in NO_BEVEL else global_bevel)
        if bevel > 0:
            dims = [abs(d) for d in (sx, sy, sz) if abs(d) > 1e-6]
            bevel_mesh(bm, min(bevel, 0.2 * min(dims)))

        mode = part.get("shade", "flat" if prim in FLAT_BY_DEFAULT else "auto")
        mesh = bpy.data.meshes.new(f"{prim}_{i}")
        shade_mesh(bm, mesh, mode)
        bm.to_mesh(mesh)
        bm.free()

        anim = part.get("anim")
        pulse = bool(anim and anim.get("type") == "pulse")
        emit = part.get("emit")
        if emit is None and pulse:
            emit = 1.0                      # une pièce qui pulse doit pouvoir briller
        mat = materials.get_material(part.get("mat", "metal"), part.get("color", "#888888"), emit, unique=pulse)
        mesh.materials.append(mat)
        infos.append({"part": part, "mesh": mesh, "mat": mat, "emit_base": float(mat.get("emit_base", 0.0))})

        base = Matrix.Translation(Vector(part.get("pos", [0, 0, 0]))) @ \
            Euler([math.radians(a) for a in part.get("rot", [0, 0, 0])], "XYZ").to_matrix().to_4x4()
        gm = groups.get(part.get("group"), Matrix.Identity(4))
        n_rad = int(part.get("radial", 1))
        arr = part.get("array")
        cnt = int(arr["count"]) if arr else 1
        off = Vector(arr.get("offset", [0, 0, 0])) if arr else Vector((0, 0, 0))

        k = 0
        for a in range(cnt):
            for r in range(n_rad):
                pre = grot @ gm @ Matrix.Translation(off * a) @ Matrix.Rotation(math.tau * r / n_rad, 4, "Z")
                obj = bpy.data.objects.new(f"{prim}_{i}_{k}", mesh)
                scene.collection.objects.link(obj)
                obj.matrix_world = pre @ base
                objects.append(obj)
                instances.append({"obj": obj, "part": part, "pre": pre, "base": base})
                k += 1
    return objects, instances, infos


def configure_render(scene, width, height, samples, out_path):
    r = scene.render
    r.engine = "CYCLES"
    scene.cycles.device = "CPU"
    scene.cycles.samples = samples
    try:
        scene.cycles.use_denoising = True
    except Exception:
        pass
    r.resolution_x, r.resolution_y = width, height
    r.resolution_percentage = 100
    r.film_transparent = True
    r.image_settings.file_format = "PNG"
    r.image_settings.color_mode = "RGBA"
    r.image_settings.color_depth = "8"
    r.filepath = out_path
    scene.view_settings.view_transform = "Standard"
    scene.view_settings.look = "None"
    scene.display_settings.display_device = "sRGB"
