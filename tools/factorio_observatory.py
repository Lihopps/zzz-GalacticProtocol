"""
Observatoire orbital futuriste 3x3 pour mod Factorio (thème spatial)
====================================================================
Utilisation (PowerShell) :
    & "C:\\Program Files\\Blender Foundation\\Blender 4.3\\blender.exe" --background --python factorio_observatory.py
ou Blender > onglet Scripting > Open > Run Script (RENDER = False pour juste voir la scène).

Echelle : 1 unité Blender = 1 tile Factorio. Empreinte : disque de rayon 1.45.
Sorties dans ./output/ :
    space-observatory.png         le sprite
    space-observatory-shadow.png  l'ombre (draw_as_shadow = true)
Les valeurs à mettre dans le prototype Lua sont affichées à la fin.
"""
import bpy
import bmesh
import math
import os
from mathutils import Vector, Euler

# ----------------------------------------------------------------------------
# PARAMETRES
# ----------------------------------------------------------------------------
RENDER = True
PX_PER_TILE = 64            # 64 px/tile => scale = 0.5 dans le prototype
CANVAS_TILES = 6            # canvas du sprite (en tiles)
SHADOW_CANVAS_TILES = 9     # canvas de l'ombre
CAMERA_TILT_DEG = 30        # angle depuis la verticale (30 => 60° d'élévation)
TARGET_Z = 0.7              # hauteur visée par la caméra
SUN_ROT = (40, 0, -120)     # direction du soleil : ombre vers la droite / le bas
SAMPLES = 64
OUT_DIR = os.path.join(os.getcwd(), "output")
NAME = "space-observatory"


# ----------------------------------------------------------------------------
# OUTILS
# ----------------------------------------------------------------------------
def clear_scene():
    bpy.ops.object.select_all(action="SELECT")
    bpy.ops.object.delete()
    for block in (bpy.data.meshes, bpy.data.materials, bpy.data.lights, bpy.data.cameras):
        for item in list(block):
            block.remove(item)


def make_material(name, color, metallic=0.0, roughness=0.5, emit=None, strength=0.0):
    m = bpy.data.materials.new(name)
    m.use_nodes = True
    bsdf = m.node_tree.nodes["Principled BSDF"]
    bsdf.inputs["Base Color"].default_value = (*color, 1.0)
    bsdf.inputs["Metallic"].default_value = metallic
    bsdf.inputs["Roughness"].default_value = roughness
    if emit is not None:
        key = "Emission Color" if "Emission Color" in bsdf.inputs else "Emission"
        bsdf.inputs[key].default_value = (*emit, 1.0)
        if "Emission Strength" in bsdf.inputs:
            bsdf.inputs["Emission Strength"].default_value = strength
    return m


def _finish(obj, name, mat, smooth=False):
    obj.name = name
    obj.data.materials.append(mat)
    if smooth:
        bpy.ops.object.shade_smooth()
    return obj


def box(name, size, loc, mat, bevel=0.02, rot=(0, 0, 0)):
    """Boîte. loc = (x, y, z_bas) : x,y = centre ; z = BAS de la boîte."""
    sx, sy, sz = size
    x, y, z = loc
    bpy.ops.mesh.primitive_cube_add(size=1, location=(x, y, z + sz / 2))
    o = bpy.context.active_object
    o.scale = (sx, sy, sz)
    bpy.ops.object.transform_apply(scale=True)
    o.rotation_euler = tuple(math.radians(a) for a in rot)
    b = min(bevel, min(size) / 2.2)
    if b > 0.004:
        mod = o.modifiers.new("Bevel", "BEVEL")
        mod.width = b
        mod.segments = 2
    return _finish(o, name, mat)


def cyl(name, radius, depth, loc, mat, rot=(0, 0, 0), vertices=32):
    """Cylindre. loc = centre."""
    bpy.ops.mesh.primitive_cylinder_add(radius=radius, depth=depth, vertices=vertices, location=loc)
    o = bpy.context.active_object
    o.rotation_euler = tuple(math.radians(a) for a in rot)
    return _finish(o, name, mat)


def cyl_dir(name, radius, depth, start, direction, mat, vertices=24):
    """Cylindre qui part du point `start` et s'étend de `depth` dans `direction`."""
    d = Vector(direction).normalized()
    center = Vector(start) + d * depth / 2
    bpy.ops.mesh.primitive_cylinder_add(radius=radius, depth=depth, vertices=vertices, location=center)
    o = bpy.context.active_object
    o.rotation_euler = d.to_track_quat("Z", "Y").to_euler()
    return _finish(o, name, mat)


def torus(name, major, minor, loc, mat, rot=(0, 0, 0)):
    bpy.ops.mesh.primitive_torus_add(major_radius=major, minor_radius=minor,
                                     major_segments=64, minor_segments=12, location=loc)
    o = bpy.context.active_object
    o.rotation_euler = tuple(math.radians(a) for a in rot)
    return _finish(o, name, mat, smooth=True)


def sphere(name, radius, loc, mat):
    bpy.ops.mesh.primitive_uv_sphere_add(radius=radius, location=loc, segments=32, ring_count=16)
    return _finish(bpy.context.active_object, name, mat, smooth=True)


def dome(name, radius, loc, mat, mat_inner=None, thickness=0.0, scale_z=1.0):
    """Demi-sphère (moitié haute). Avec `thickness` : coque épaisse (solidify)."""
    bpy.ops.mesh.primitive_uv_sphere_add(radius=radius, location=loc, segments=48, ring_count=24)
    o = bpy.context.active_object
    bm = bmesh.new()
    bm.from_mesh(o.data)
    low = [v for v in bm.verts if v.co.z < -1e-4]
    bmesh.ops.delete(bm, geom=low, context="VERTS")
    bm.to_mesh(o.data)
    bm.free()
    o.scale = (1, 1, scale_z)
    o.name = name
    o.data.materials.append(mat)
    if mat_inner is not None:
        o.data.materials.append(mat_inner)
    bpy.ops.object.shade_smooth()
    if thickness > 0:
        mod = o.modifiers.new("Thick", "SOLIDIFY")
        mod.thickness = thickness
        mod.offset = -1
        if mat_inner is not None:
            mod.material_offset = 1
    return o


# ----------------------------------------------------------------------------
# CONSTRUCTION
# ----------------------------------------------------------------------------
class Mats:
    pass


def make_materials():
    M = Mats()
    M.hull = make_material("Hull", (0.06, 0.07, 0.09), metallic=0.9, roughness=0.35)
    M.hull_light = make_material("HullLight", (0.35, 0.38, 0.43), metallic=0.85, roughness=0.40)
    M.dark = make_material("Dark", (0.012, 0.014, 0.02), metallic=0.3, roughness=0.25)
    M.accent = make_material("Accent", (0.85, 0.30, 0.04), metallic=0.5, roughness=0.45)
    M.screen = make_material("Screen", (0.05, 0.4, 0.6), emit=(0.1, 0.8, 1.0), strength=4.0)
    M.cyan = make_material("Cyan", (0.1, 0.8, 1.0), emit=(0.1, 0.8, 1.0), strength=6.0)
    M.green = make_material("LedGreen", (0.2, 1, 0.3), emit=(0.2, 1.0, 0.3), strength=6.0)
    M.orange = make_material("LedOrange", (1, 0.5, 0.1), emit=(1.0, 0.5, 0.1), strength=6.0)
    M.core = make_material("Core", (0.3, 0.6, 1.0), emit=(0.3, 0.6, 1.0), strength=12.0)
    M.solar = make_material("Solar", (0.02, 0.05, 0.16), metallic=0.8, roughness=0.2)
    return M


def panel_array(M, center, rot_deg):
    """Deux panneaux solaires côte à côte, groupés sur un 'empty' pour les orienter ensemble."""
    rig = bpy.data.objects.new("PanelRig", None)
    bpy.context.collection.objects.link(rig)
    rig.location = center
    rig.rotation_euler = tuple(math.radians(a) for a in rot_deg)
    parts = []
    for ox in (-0.33, 0.33):
        parts.append((box("Panel", (0.62, 0.04, 0.50), (0, 0, 0), M.solar, bevel=0.01), (ox, 0, 0)))
        for lx in (-0.15, 0.15):
            parts.append((box("PanelGrid", (0.012, 0.045, 0.50), (0, 0, 0), M.cyan, bevel=0), (ox + lx, 0, 0)))
        parts.append((box("PanelGridH", (0.62, 0.045, 0.012), (0, 0, 0), M.cyan, bevel=0), (ox, 0, 0)))
    for obj, local in parts:
        obj.parent = rig
        obj.location = local


def orbit(center, radius, tilt_deg, ring_mat, planets):
    """Anneau d'orbite incliné avec des planètes : planets = [(angle_deg, rayon_planète, matériau)]."""
    torus("OrbitRing", radius, 0.018, center, ring_mat, rot=tilt_deg)
    eul = Euler(tuple(math.radians(a) for a in tilt_deg), "XYZ")
    for ang, pr, pm in planets:
        a = math.radians(ang)
        v = Vector((radius * math.cos(a), radius * math.sin(a), 0))
        v.rotate(eul)
        sphere("Planet", pr, Vector(center) + v, pm)


def build_observatory():
    M = make_materials()

    # --- Plateforme ronde --------------------------------------------------
    cyl("Base", 1.45, 0.20, (0, 0, 0.10), M.hull_light, vertices=64)
    torus("BaseRing", 1.40, 0.022, (0, 0, 0.205), M.cyan)

    # --- Tambour (corps cylindrique) ---------------------------------------
    cyl("Drum", 1.15, 0.90, (0, 0, 0.65), M.hull, vertices=64)
    torus("DrumBandTop", 1.16, 0.035, (0, 0, 1.06), M.accent)
    torus("DrumBandLow", 1.16, 0.02, (0, 0, 0.28), M.cyan)

    # fenêtres lumineuses réparties autour (en évitant la porte à -90°)
    for k in range(8):
        a = 22.5 + k * 45
        ar = math.radians(a)
        rz = a - 90
        box(f"WinFrame_{k}", (0.28, 0.03, 0.30), (1.145 * math.cos(ar), 1.145 * math.sin(ar), 0.30),
            M.dark, bevel=0.01, rot=(0, 0, rz))
        box(f"Win_{k}", (0.22, 0.035, 0.24), (1.152 * math.cos(ar), 1.152 * math.sin(ar), 0.33),
            M.screen, bevel=0, rot=(0, 0, rz))

    # porte d'accès
    box("DoorFrame", (0.58, 0.05, 0.80), (0, -1.145, 0.2), M.cyan, bevel=0)
    box("Door", (0.50, 0.05, 0.74), (0, -1.16, 0.2), M.dark, bevel=0.01)
    box("DoorLamp", (0.22, 0.03, 0.04), (0, -1.16, 1.00), M.orange, bevel=0)

    # réservoirs / modules à l'avant
    for sx in (-1, 1):
        cyl(f"Tank_{sx}", 0.15, 0.55, (sx * 0.85, -1.0, 0.475), M.hull_light, vertices=24)
        cyl(f"TankBand_{sx}", 0.16, 0.06, (sx * 0.85, -1.0, 0.55), M.accent, vertices=24)
        box(f"TankLight_{sx}", (0.05, 0.03, 0.05), (sx * 0.85, -1.15, 0.28), M.green, bevel=0)

    # --- Dôme avec fente + télescope --------------------------------------
    DOME_Z = 1.10
    cyl("DomeFloor", 0.98, 0.04, (0, 0, DOME_Z), M.dark, vertices=48)
    d = dome("Dome", 1.0, (0, 0, DOME_Z), M.hull_light, mat_inner=M.dark, thickness=0.05)

    # fente découpée (cutter invisible au rendu)
    cutter = box("SlitCutter", (0.56, 1.3, 1.2), (0, -0.55, DOME_Z + 0.3), M.dark, bevel=0)
    cutter.hide_render = True
    cutter.display_type = "WIRE"
    bm_mod = d.modifiers.new("Slit", "BOOLEAN")
    bm_mod.operation = "DIFFERENCE"
    bm_mod.object = cutter

    torus("DomeRim", 1.0, 0.05, (0, 0, DOME_Z), M.hull_light)
    torus("DomeRib", 0.98, 0.015, (0, 0, DOME_Z + 0.2), M.accent)

    # pilier + télescope orienté vers l'avant / haut à travers la fente
    cyl("Pier", 0.12, 0.40, (0, 0, DOME_Z + 0.20), M.hull_light)
    sphere("TelescopeJoint", 0.15, (0, 0, DOME_Z + 0.40), M.accent)
    base = Vector((0, 0, DOME_Z + 0.40))
    tdir = Vector((0, -math.sin(math.radians(50)), math.cos(math.radians(50))))
    cyl_dir("TelescopeBarrel", 0.13, 1.00, base, tdir, M.hull_light)
    cyl_dir("TelescopeBand", 0.145, 0.06, base + tdir * 0.55, tdir, M.accent)
    cyl_dir("TelescopeHood", 0.18, 0.30, base + tdir * 0.85, tdir, M.dark)
    cyl_dir("TelescopeLens", 0.14, 0.02, base + tdir * 1.17, tdir, M.cyan)

    # --- Antenne parabolique (arrière gauche) ------------------------------
    cyl("DishMast", 0.045, 1.25, (-1.0, 0.75, 0.825), M.hull_light, vertices=16)
    sphere("DishJoint", 0.07, (-1.0, 0.75, 1.45), M.accent)
    opening = Vector((0.24, -0.52, 0.82)).normalized()
    dish = dome("Dish", 0.45, (-1.0, 0.75, 1.55), M.hull_light, scale_z=0.4)
    dish.rotation_euler = (-opening).to_track_quat("Z", "Y").to_euler()
    feed = Vector((-1.0, 0.75, 1.55)) + opening * 0.38
    cyl_dir("DishFeed", 0.015, 0.30, Vector((-1.0, 0.75, 1.55)), opening, M.hull_light, vertices=8)
    sphere("DishFeedTip", 0.04, feed + opening * 0.02, M.orange)

    # --- Panneaux solaires (arrière droit) ---------------------------------
    cyl("SolarMast", 0.05, 1.30, (1.0, 0.75, 0.85), M.hull_light, vertices=16)
    panel_array(M, (1.0, 0.75, 1.55), (-35, 0, 127))

    # --- Orrery holographique au-dessus du dôme ----------------------------
    C = Vector((0, 0.35, 2.95))
    cyl("OrreryBeam", 0.015, 0.90, (0, 0.35, 2.50), M.cyan, vertices=12)
    sphere("OrreryStar", 0.13, C, M.core)
    orbit(C, 0.90, (12, 0, 0), M.cyan, [(40, 0.09, M.orange), (200, 0.06, M.green)])
    orbit(C, 0.55, (-18, 0, 30), M.accent, [(120, 0.07, M.core)])


# ----------------------------------------------------------------------------
# CAMERA / LUMIERE / RENDU
# ----------------------------------------------------------------------------
def setup_render():
    scene = bpy.context.scene

    world = scene.world or bpy.data.worlds.new("World")
    scene.world = world
    world.use_nodes = True
    bg = world.node_tree.nodes["Background"]
    bg.inputs["Color"].default_value = (0.5, 0.55, 0.65, 1)
    bg.inputs["Strength"].default_value = 0.35

    tilt = math.radians(CAMERA_TILT_DEG)
    dist = 30
    cam_data = bpy.data.cameras.new("Cam")
    cam_data.type = "ORTHO"
    cam_data.ortho_scale = CANVAS_TILES
    cam_data.clip_end = 200
    cam = bpy.data.objects.new("Cam", cam_data)
    bpy.context.collection.objects.link(cam)
    cam.location = (0, -dist * math.sin(tilt), TARGET_Z + dist * math.cos(tilt))
    cam.rotation_euler = (tilt, 0, 0)
    scene.camera = cam

    sun_data = bpy.data.lights.new("Sun", "SUN")
    sun_data.energy = 4.0
    sun_data.angle = math.radians(5)
    sun = bpy.data.objects.new("Sun", sun_data)
    bpy.context.collection.objects.link(sun)
    sun.rotation_euler = tuple(math.radians(a) for a in SUN_ROT)

    scene.render.engine = "CYCLES"
    scene.cycles.samples = SAMPLES
    scene.cycles.use_denoising = True
    scene.render.film_transparent = True
    res = int(CANVAS_TILES * PX_PER_TILE)
    scene.render.resolution_x = res
    scene.render.resolution_y = res
    scene.render.resolution_percentage = 100
    scene.render.image_settings.file_format = "PNG"
    scene.render.image_settings.color_mode = "RGBA"


def render_shadow():
    """Ombre seule : objets invisibles à la caméra (mais ils projettent toujours
    une ombre) + sol 'shadow catcher' + lumière ambiante coupée."""
    scene = bpy.context.scene
    for o in scene.objects:
        if o.type == "MESH":
            o.visible_camera = False

    bpy.ops.mesh.primitive_plane_add(size=80, location=(0, 0, 0))
    ground = bpy.context.active_object
    ground.name = "ShadowGround"
    ground.is_shadow_catcher = True

    scene.world.node_tree.nodes["Background"].inputs["Strength"].default_value = 0.0

    scene.camera.data.ortho_scale = SHADOW_CANVAS_TILES
    res = int(SHADOW_CANVAS_TILES * PX_PER_TILE)
    scene.render.resolution_x = res
    scene.render.resolution_y = res

    scene.render.filepath = os.path.join(OUT_DIR, f"{NAME}-shadow.png")
    bpy.ops.render.render(write_still=True)
    print("Ombre exportée :", scene.render.filepath)


def render_all():
    os.makedirs(OUT_DIR, exist_ok=True)
    scene = bpy.context.scene

    scene.render.filepath = os.path.join(OUT_DIR, f"{NAME}.png")
    bpy.ops.render.render(write_still=True)
    bpy.ops.wm.save_as_mainfile(filepath=os.path.join(OUT_DIR, f"{NAME}.blend"))
    print("Sprite exporté :", scene.render.filepath)

    render_shadow()

    shift_y = -TARGET_Z * math.sin(math.radians(CAMERA_TILT_DEG))
    spx = int(CANVAS_TILES * PX_PER_TILE)
    shpx = int(SHADOW_CANVAS_TILES * PX_PER_TILE)
    print("\n=== A COPIER DANS LE PROTOTYPE LUA ===")
    print(f"""picture = {{
  layers = {{
    {{ filename = "__mon-mod__/graphics/{NAME}.png",
      width = {spx}, height = {spx}, scale = {32 / PX_PER_TILE},
      shift = {{0, {shift_y:.2f}}} }},
    {{ filename = "__mon-mod__/graphics/{NAME}-shadow.png",
      width = {shpx}, height = {shpx}, scale = {32 / PX_PER_TILE},
      shift = {{0, {shift_y:.2f}}}, draw_as_shadow = true }},
  }},
}},""")


# ----------------------------------------------------------------------------
if __name__ == "__main__":
    clear_scene()
    build_observatory()
    setup_render()
    if RENDER:
        render_all()
