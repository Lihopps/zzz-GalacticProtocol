"""
build_cannon.py  --  Canon orbital industriel pour Factorio (Blender 4.x)

Construit la scène, l'animation de tir de 30 s (timeline du .blend) et sait rendre
les sprites PAR COUCHES pour Factorio (WorkingVisualisations) :

  base    socle + parties fixes          1 image, pleine définition
  barrel  tube, anneau, porte, recul     petites découpes, ~35 états
  loader  chargeur + obus                petites découpes, ~26 états
  caps / leds / beacon / flash           lumières (émission seule), minuscules
  shadow  ombre                          1 image

Chaque couche a sa propre frame_sequence (225 pas x 8 ticks = 30 s) : on ne rend que
les états DISTINCTS, donc on peut doubler la résolution sans exploser la mémoire.

Usage :
  # 1) fichier .blend seul (timeline animée, pose de repos à l'image 1)
  blender -b -P build_cannon.py

  # 2) rendu de test : 3 états par couche
  blender -b -P build_cannon.py -- --render --limit 3 --out ./out

  # 3) rendu complet (toutes couches, tous les états distincts)
  blender -b -P build_cannon.py -- --render --out ./out --samples 96 --denoise
  python3 make_spritesheet.py --out ./out --dest ./graphics

  # 4) générer UNIQUEMENT les pas 206 à 220, comme si l'animation n'avait que ces 15 pas :
  #    états distincts, découpes, frame_sequence et durée sont recalculés sur la plage,
  #    et toutes les couches sont rerendues (utilise un dossier --out dédié)
  blender -b -P build_cannon.py -- --render --steps 206-220 --out ./out_206_220 --samples 96 --denoise
  python3 make_spritesheet.py --out ./out_206_220 --dest ./graphics_206_220

Options : --tile-px 64|128 (défaut 128), --layers base,barrel,... , --samples N,
          --steps A-B (plage traitée comme une animation complète), --limit N (test)

Repère : 1 unité Blender = 1 tile Factorio. +X = est, +Y = nord (haut de l'écran).
Le canon est orienté à 10h30 (nord-ouest), culasse vers le sud-est.
"""

import argparse
import json
import math
import os
import sys

import bmesh
import bpy
from bpy_extras.object_utils import world_to_camera_view
from mathutils import Matrix, Vector


def _parse_args():
    argv = sys.argv[sys.argv.index("--") + 1:] if "--" in sys.argv else []
    here = os.path.dirname(os.path.abspath(__file__)) if "__file__" in globals() else os.getcwd()
    ap = argparse.ArgumentParser()
    ap.add_argument("--render", action="store_true")
    ap.add_argument("--layers", default="all", help="'all' ou liste : base,barrel,loader,caps,leds,beacon,flash,shadow")
    ap.add_argument("--limit", type=int, default=0, help="max d'états rendus par couche (test), 0 = tous")
    ap.add_argument("--steps", default="", help="génère uniquement cette plage de pas comme une animation complète, ex: 206-220")
    ap.add_argument("--out", default=os.path.join(here, "out"))
    ap.add_argument("--samples", type=int, default=64)
    ap.add_argument("--denoise", action="store_true", help="active OpenImageDenoise si disponible")
    ap.add_argument("--tile-px", dest="tile_px", type=int, default=128, help="pixels par tile (64 = vanilla)")
    ap.add_argument("--blend", default=os.path.join(here, "orbital_cannon.blend"))
    return ap.parse_args(argv)


ARGS = _parse_args()

# =============================================================================
# PARAMÈTRES (tout se règle ici)
# =============================================================================
# --- Sprite / Factorio -------------------------------------------------------
CANVAS_TILES = 5.0      # le canevas de rendu couvre 5 x 5 tiles
TILE_PX = ARGS.tile_px  # pixels par tile : 64 = résolution vanilla 2.x, 128 = 2x (défaut)
FRAME_PX = int(CANVAS_TILES * TILE_PX)
CAM_ELEV_DEG = 45.0     # inclinaison caméra (orthographique), valeur communautaire
CAM_TARGET_Z = 1.55     # hauteur du point visé : décale le canevas vers le haut

# --- Animation ---------------------------------------------------------------
FIRE_SECONDS = 30.0     # durée de la recette = durée de l'animation
TOTAL_STEPS = 225       # longueur de frame_sequence (max Factorio : 255)
STEP_TICKS = 8          # ticks par pas : 225 pas x 8 ticks = 1800 ticks = 30 s
F_FIRE = 221            # pas où part le coup (flash + recul maximal)
RECOIL_PROFILE = [1.0, 0.72, 0.42, 0.16]   # recul aux pas F_FIRE.. (puis 0 = repos)

# --- Géométrie ---------------------------------------------------------------
YAW_DEG = 135.0         # 10h30 : nord-ouest (0° = est, 90° = nord)
PITCH_DEG = 32.0        # élévation du tube
RECOIL_DIST = 0.45      # course du recul (tiles)
PIVOT_Z = 1.15          # hauteur de l'axe de tourillon au-dessus de la platine

# --- Éclairage ---------------------------------------------------------------
SUN_AZIMUTH_DEG = -45.0  # lumière venant du nord-ouest -> ombres vers le sud-est
SUN_ELEVATION_DEG = 50.0

HERE = os.path.dirname(os.path.abspath(__file__)) if "__file__" in globals() else os.getcwd()


# =============================================================================
# OUTILS
# =============================================================================
def clamp(x, a=0.0, b=1.0):
    return max(a, min(b, x))


def smoothstep(x):
    x = clamp(x)
    return x * x * (3 - 2 * x)


def clear_scene():
    for ob in list(bpy.data.objects):
        bpy.data.objects.remove(ob, do_unlink=True)
    for coll in (bpy.data.meshes, bpy.data.materials, bpy.data.lights,
                 bpy.data.cameras, bpy.data.actions, bpy.data.node_groups):
        for item in list(coll):
            coll.remove(item)


def make_mat(name, color, metallic=0.0, roughness=0.5, emission=None, strength=0.0):
    m = bpy.data.materials.new(name)
    m.use_nodes = True
    b = m.node_tree.nodes["Principled BSDF"]
    b.inputs["Base Color"].default_value = (*color, 1.0)
    b.inputs["Metallic"].default_value = metallic
    b.inputs["Roughness"].default_value = roughness
    if emission is not None:
        b.inputs["Emission Color"].default_value = (*emission, 1.0)
        b.inputs["Emission Strength"].default_value = strength
    return m


def emission_socket(mat):
    return mat.node_tree.nodes["Principled BSDF"].inputs["Emission Strength"]


def _smooth(bm, angle=math.radians(35)):
    for f in bm.faces:
        f.smooth = True
    for e in bm.edges:
        if len(e.link_faces) == 2 and e.calc_face_angle(0.0) > angle:
            e.smooth = False


def _finish(name, bm, mat, coll, parent, loc, rot):
    me = bpy.data.meshes.new(name)
    bm.to_mesh(me)
    bm.free()
    ob = bpy.data.objects.new(name, me)
    coll.objects.link(ob)
    if mat is not None:
        ob.data.materials.append(mat)
    ob.parent = parent
    ob.location = loc
    ob.rotation_euler = rot
    return ob


def box(name, size, mat, loc=(0, 0, 0), rot=(0, 0, 0), parent=None, bevel=0.012):
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= size[0]
        v.co.y *= size[1]
        v.co.z *= size[2]
    ob = _finish(name, bm, mat, COLL, parent, loc, rot)
    if bevel:
        m = ob.modifiers.new("bevel", "BEVEL")
        m.width = bevel
        m.segments = 2
        m.limit_method = "ANGLE"
    return ob


def cyl(name, r, length, axis, mat, loc=(0, 0, 0), parent=None, seg=28, r2=None, rot=(0, 0, 0)):
    """Cylindre (ou cône si r2) dont l'axe est 'X', 'Y' ou 'Z'."""
    bm = bmesh.new()
    bmesh.ops.create_cone(bm, cap_ends=True, cap_tris=False, segments=seg,
                          radius1=r, radius2=(r if r2 is None else r2), depth=length)
    if axis == "X":
        bmesh.ops.transform(bm, matrix=Matrix.Rotation(math.radians(90), 4, "Y"), verts=bm.verts)
    elif axis == "Y":
        bmesh.ops.transform(bm, matrix=Matrix.Rotation(math.radians(-90), 4, "X"), verts=bm.verts)
    _smooth(bm)
    return _finish(name, bm, mat, COLL, parent, loc, rot)


def cyl_between(name, p1, p2, r, mat, parent=None, seg=16):
    p1, p2 = Vector(p1), Vector(p2)
    d = p2 - p1
    bm = bmesh.new()
    bmesh.ops.create_cone(bm, cap_ends=True, cap_tris=False, segments=seg,
                          radius1=r, radius2=r, depth=d.length)
    _smooth(bm)
    ob = _finish(name, bm, mat, COLL, parent, (p1 + p2) / 2, (0, 0, 0))
    ob.rotation_mode = "QUATERNION"
    ob.rotation_quaternion = Vector((0, 0, 1)).rotation_difference(d)
    return ob


def empty(name, loc=(0, 0, 0), rot=(0, 0, 0), parent=None):
    ob = bpy.data.objects.new(name, None)
    COLL.objects.link(ob)
    ob.parent = parent
    ob.location = loc
    ob.rotation_euler = rot
    return ob


# =============================================================================
# SCÈNE
# =============================================================================
if "bpy" in sys.modules and bpy.app.background:
    bpy.ops.wm.read_factory_settings(use_empty=True)
clear_scene()

scene = bpy.context.scene
scene.name = "OrbitalCannon"
COLL = bpy.data.collections.new("Cannon")
scene.collection.children.link(COLL)

# --- Matériaux (palette industrielle) ----------------------------------------
M_DARK = make_mat("steel_dark", (0.075, 0.08, 0.09), 0.85, 0.48)
M_MID = make_mat("steel_mid", (0.30, 0.32, 0.35), 0.80, 0.40)
M_CHROME = make_mat("chrome", (0.75, 0.77, 0.80), 1.0, 0.22)
M_YELLOW = make_mat("paint_yellow", (0.80, 0.55, 0.04), 0.15, 0.55)
M_ORANGE = make_mat("paint_orange", (0.75, 0.22, 0.03), 0.15, 0.55)
M_BLACK = make_mat("rubber_black", (0.02, 0.02, 0.02), 0.0, 0.8)
M_COPPER = make_mat("copper", (0.72, 0.40, 0.17), 1.0, 0.32)
M_CAP = make_mat("cap_glow", (0.02, 0.07, 0.09), 0.3, 0.35, (0.15, 0.75, 1.0), 0.03)
M_LED = make_mat("led_glow", (0.02, 0.08, 0.02), 0.0, 0.3, (0.25, 1.0, 0.35), 0.15)
M_BEACON = make_mat("beacon_glow", (0.10, 0.05, 0.0), 0.0, 0.2, (1.0, 0.55, 0.08), 0.1)
M_FLASH = make_mat("flash_glow", (1, 0.8, 0.4), 0.0, 0.5, (1.0, 0.62, 0.22), 14.0)
M_GROUND = make_mat("ground", (0.25, 0.2, 0.15), 0.0, 1.0)

root = empty("CANNON_ROOT")

# --- Platine (socle) ----------------------------------------------------------
box("plinth", (2.8, 2.8, 0.18), M_DARK, (0, 0, 0.09), parent=root, bevel=0.03)
box("plinth_top", (2.5, 2.5, 0.04), M_MID, (0, 0, 0.20), parent=root, bevel=0.01)

# Cadre jaune + dents noires (zone de danger)
for sgn in (-1, 1):
    box(f"hazard_y{sgn}", (2.76, 0.11, 0.025), M_YELLOW, (0, sgn * 1.325, 0.19), parent=root, bevel=0.004)
    box(f"hazard_x{sgn}", (0.11, 2.54, 0.025), M_YELLOW, (sgn * 1.325, 0, 0.19), parent=root, bevel=0.004)
for i in range(-6, 7):
    t = i * 0.2
    for sgn in (-1, 1):
        box(f"dash_y{sgn}_{i}", (0.09, 0.115, 0.03), M_BLACK, (t, sgn * 1.325, 0.195), parent=root, bevel=0)
        if abs(t) < 1.2:
            box(f"dash_x{sgn}_{i}", (0.115, 0.09, 0.03), M_BLACK, (sgn * 1.325, t, 0.195), parent=root, bevel=0)

# Équerres + boulons aux angles
for sx in (-1, 1):
    for sy in (-1, 1):
        box(f"bracket_{sx}_{sy}", (0.34, 0.34, 0.05), M_YELLOW, (sx * 1.18, sy * 1.18, 0.225), parent=root, bevel=0.01)
        cyl(f"bolt_{sx}_{sy}", 0.075, 0.06, "Z", M_CHROME, (sx * 1.18, sy * 1.18, 0.275), parent=root, seg=6)

# Évents sur le bord sud (visibles de la caméra)
for i in range(6):
    box(f"vent_{i}", (0.16, 0.05, 0.10), M_BLACK, (-0.9 + i * 0.22, -1.26, 0.25), parent=root, bevel=0.005)

# --- Couronne d'orientation (tourelle fixe, mais crédible) --------------------
cyl("turntable_base", 0.98, 0.20, "Z", M_DARK, (0, 0, 0.32), parent=root, seg=48)
cyl("turntable_ring", 0.88, 0.08, "Z", M_MID, (0, 0, 0.46), parent=root, seg=48)
for i in range(28):
    a = i * (2 * math.pi / 28)
    box(f"tooth_{i}", (0.09, 0.07, 0.12), M_MID,
        (math.cos(a) * 1.0, math.sin(a) * 1.0, 0.32), (0, 0, a), parent=root, bevel=0.005)

# --- Bancs de condensateurs (fixes) -------------------------------------------
def capacitor_bank(tag, cx, cy):
    box(f"bank_{tag}", (0.62, 0.95, 0.62), M_DARK, (cx, cy, 0.53), parent=root, bevel=0.02)
    box(f"bank_cap_{tag}", (0.66, 0.99, 0.06), M_YELLOW, (cx, cy, 0.87), parent=root, bevel=0.01)
    for k in range(3):                                        # 3 condensateurs verticaux
        cyl(f"capcell_{tag}_{k}", 0.15, 0.30, "Z", M_MID, (cx, cy - 0.3 + k * 0.3, 0.99), parent=root, seg=20)
        cyl(f"capterm_{tag}_{k}", 0.05, 0.08, "Z", M_COPPER, (cx, cy - 0.3 + k * 0.3, 1.18), parent=root, seg=10)
    # bandes lumineuses : face sud + dessus
    for k in range(3):
        box(f"glow_s_{tag}_{k}", (0.40, 0.025, 0.07), M_CAP, (cx, cy - 0.485, 0.40 + k * 0.14), parent=root, bevel=0)
    box(f"glow_t_{tag}", (0.44, 0.60, 0.02), M_CAP, (cx, cy, 0.905), parent=root, bevel=0)


capacitor_bank("NE", 0.95, 0.85)
capacitor_bank("SW", -0.95, -0.55)

# --- Balise d'avertissement + LED d'état --------------------------------------
cyl("beacon_post", 0.06, 0.28, "Z", M_DARK, (-1.17, 0.85, 0.36), parent=root, seg=10)
cyl("beacon_lens", 0.10, 0.14, "Z", M_BEACON, (-1.17, 0.85, 0.54), parent=root, seg=16)
cyl("beacon_cap", 0.11, 0.025, "Z", M_DARK, (-1.17, 0.85, 0.625), parent=root, seg=16)
for i in range(3):
    cyl(f"led_{i}", 0.035, 0.03, "Y", M_LED, (-0.15 + i * 0.12, -1.29, 0.33), parent=root, seg=10)

# =============================================================================
# CANON (orienté à 10h30)
# =============================================================================
yaw = empty("yaw", (0, 0, 0.50), (0, 0, math.radians(YAW_DEG)), parent=root)

# Embase + flasques de tourillon
box("mount_base", (1.1, 1.6, 0.28), M_YELLOW, (-0.05, 0, 0.14), parent=yaw, bevel=0.02)
box("mount_skirt", (1.2, 1.7, 0.08), M_DARK, (-0.05, 0, 0.04), parent=yaw, bevel=0.02)
for sy in (-1, 1):
    box(f"trunnion_plate_{sy}", (0.85, 0.14, PIVOT_Z - 0.2), M_YELLOW,
        (0, sy * 0.54, 0.28 + (PIVOT_Z - 0.2) / 2), parent=yaw, bevel=0.015)
    cyl(f"trunnion_cap_{sy}", 0.425, 0.14, "Y", M_YELLOW, (0, sy * 0.54, PIVOT_Z), parent=yaw, seg=32)
    cyl(f"trunnion_hub_{sy}", 0.24, 0.07, "Y", M_DARK, (0, sy * 0.63, PIVOT_Z), parent=yaw, seg=24)
    cyl(f"trunnion_bolt_{sy}", 0.09, 0.05, "Y", M_CHROME, (0, sy * 0.675, PIVOT_Z), parent=yaw, seg=6)
    for k in range(4):                                    # rivets
        a = math.radians(30 + k * 40)
        cyl(f"rivet_{sy}_{k}", 0.025, 0.03, "Y", M_CHROME,
            (math.cos(a) * 0.35, sy * 0.62, PIVOT_Z + math.sin(a) * 0.35), parent=yaw, seg=6)

# Poste de support du chargeur (au sol, sous l'arrière du tube)
box("loader_post", (0.16, 0.5, 0.55), M_MID, (-1.30, 0, 0.275), parent=yaw, bevel=0.012)
box("loader_post_foot", (0.36, 0.7, 0.05), M_YELLOW, (-1.30, 0, 0.025), parent=yaw, bevel=0.01)

# Groupe d'élévation
pitch = empty("pitch", (0, 0, PIVOT_Z), (0, -math.radians(PITCH_DEG), 0), parent=yaw)

# Berceau fixe + vérins de recul (corps)
box("cradle", (1.25, 0.78, 0.62), M_MID, (0.25, 0, 0), parent=pitch, bevel=0.02)
box("cradle_band_a", (0.10, 0.80, 0.66), M_YELLOW, (-0.28, 0, 0), parent=pitch, bevel=0.01)
box("cradle_band_b", (0.10, 0.80, 0.66), M_YELLOW, (0.78, 0, 0), parent=pitch, bevel=0.01)
for sy in (-1, 1):
    cyl(f"recoil_cyl_{sy}", 0.095, 1.05, "X", M_DARK, (0.62, sy * 0.29, 0.40), parent=pitch, seg=20)
    cyl(f"recoil_cap_{sy}", 0.11, 0.07, "X", M_ORANGE, (0.10, sy * 0.29, 0.40), parent=pitch, seg=20)

# Chargeur : rail fixe + tige mobile (animée)
box("loader_rail", (0.62, 0.36, 0.30), M_DARK, (-1.62, 0, -0.02), parent=pitch, bevel=0.015)
box("loader_head", (0.14, 0.44, 0.40), M_YELLOW, (-1.98, 0, -0.02), parent=pitch, bevel=0.015)
loader_rod = cyl("loader_rod", 0.085, 0.80, "X", M_CHROME, (-1.62, 0, 0.0), parent=pitch, seg=16)
loader_shell = cyl("loader_shell", 0.075, 0.28, "X", M_COPPER, (-1.31, 0, 0.0), parent=loader_rod, seg=16)
loader_shell.location = (0.55, 0, 0)    # obus au bout de la tige

# Groupe "canon" (recule)
barrel = empty("barrel", (0, 0, 0), parent=pitch)
box("breech_block", (0.58, 0.52, 0.52), M_DARK, (-0.56, 0, 0), parent=barrel, bevel=0.025)
box("breech_plate", (0.08, 0.40, 0.40), M_ORANGE, (-0.88, 0, 0), parent=barrel, bevel=0.01)
cyl("tube", 0.15, 2.25, "X", M_DARK, (0.775, 0, 0), parent=barrel, seg=32)
cyl("jacket", 0.215, 1.05, "X", M_MID, (0.55, 0, 0), parent=barrel, seg=32)
cyl("band_yellow", 0.225, 0.07, "X", M_YELLOW, (0.08, 0, 0), parent=barrel, seg=32)
for k in range(5):
    cyl(f"cooling_ring_{k}", 0.19, 0.04, "X", M_MID, (1.12 + k * 0.13, 0, 0), parent=barrel, seg=28)
cyl("muzzle_brake", 0.235, 0.42, "X", M_DARK, (2.10, 0, 0), parent=barrel, seg=32)
for k in range(3):
    cyl(f"brake_fin_{k}", 0.275, 0.045, "X", M_MID, (1.96 + k * 0.13, 0, 0), parent=barrel, seg=32)
cyl("muzzle_ring", 0.25, 0.03, "X", M_ORANGE, (2.32, 0, 0), parent=barrel, seg=32)
for sy in (-1, 1):                                          # tiges de recul (mobiles)
    cyl(f"recoil_rod_{sy}", 0.05, 0.62, "X", M_CHROME, (1.05, sy * 0.29, 0.40), parent=barrel, seg=14)
    box(f"rod_bracket_{sy}", (0.10, 0.11, 0.26), M_YELLOW, (1.36, sy * 0.29, 0.30), parent=barrel, bevel=0.008)

# Anneau de bobine (tourne autour de l'axe du tube)
ring = empty("coil_ring", (-0.05, 0, 0), parent=barrel)
cyl("coil_body", 0.31, 0.16, "X", M_COPPER, (0, 0, 0), parent=ring, seg=36)
N_TEETH = 12
for k in range(N_TEETH):
    a = k * (2 * math.pi / N_TEETH)
    box(f"coil_tooth_{k}", (0.17, 0.07, 0.10), M_YELLOW if k % 2 == 0 else M_DARK,
        (0, math.cos(a) * 0.33, math.sin(a) * 0.33), (a, 0, 0), parent=ring, bevel=0.006)

# Porte de culasse (charnière en haut, bascule vers l'arrière)
door_pivot = empty("door_pivot", (-0.90, 0, 0.27), parent=barrel)
box("breech_door", (0.07, 0.50, 0.42), M_YELLOW, (0, 0, -0.21), parent=door_pivot, bevel=0.01)
box("door_handle", (0.05, 0.20, 0.05), M_BLACK, (-0.05, 0, -0.30), parent=door_pivot, bevel=0.004)

# Flash de bouche (animé en échelle)
flash = empty("muzzle_flash", (2.42, 0, 0), parent=barrel)
bm = bmesh.new()
bmesh.ops.create_icosphere(bm, subdivisions=2, radius=0.28)
flash_core = _finish("flash_core", bm, M_FLASH, COLL, flash, (0, 0, 0), (0, 0, 0))
cyl("flash_cone", 0.30, 0.70, "X", M_FLASH, (0.40, 0, 0), parent=flash, seg=20, r2=0.0)
cyl("flash_back", 0.32, 0.35, "X", M_FLASH, (-0.22, 0, 0), parent=flash, seg=20, r2=0.0)

# Lumière dynamique du tir
flash_light_data = bpy.data.lights.new("flash_light", "POINT")
flash_light_data.energy = 0.0
flash_light_data.shadow_soft_size = 0.3
flash_light_data.color = (1.0, 0.7, 0.35)
flash_light = bpy.data.objects.new("flash_light", flash_light_data)
COLL.objects.link(flash_light)
flash_light.parent = barrel
flash_light.location = (2.8, 0, 0.2)

# Câbles / conduits (banc -> embase)
cyl_between("conduit_NE_a", (0.78, 0.60, 0.70), (0.30, 0.45, 0.55), 0.05, M_BLACK, parent=root)
cyl_between("conduit_NE_b", (0.78, 0.74, 0.70), (0.30, 0.60, 0.50), 0.035, M_COPPER, parent=root)
cyl_between("conduit_SW_a", (-0.78, -0.40, 0.70), (-0.30, -0.30, 0.55), 0.05, M_BLACK, parent=root)
cyl_between("conduit_SW_b", (-0.78, -0.26, 0.70), (-0.30, -0.15, 0.50), 0.035, M_COPPER, parent=root)

# --- Sol invisible (réception de l'ombre + rebond de lumière) ------------------
bm = bmesh.new()
bmesh.ops.create_grid(bm, x_segments=1, y_segments=1, size=7.0)
ground = _finish("ground", bm, M_GROUND, COLL, None, (0, 0, 0), (0, 0, 0))

MODEL_OBJECTS = [o for o in COLL.objects if o.type in {"MESH", "LIGHT"} and o != ground]

# =============================================================================
# CAMÉRA + LUMIÈRES + RENDU
# =============================================================================
elev = math.radians(CAM_ELEV_DEG)
target = Vector((0, 0, CAM_TARGET_Z))
cam_data = bpy.data.cameras.new("cam")
cam_data.type = "ORTHO"
cam_data.ortho_scale = CANVAS_TILES
cam_data.clip_start, cam_data.clip_end = 0.1, 200
cam = bpy.data.objects.new("cam", cam_data)
scene.collection.objects.link(cam)
cam.rotation_euler = (math.radians(90.0 - CAM_ELEV_DEG), 0, 0)
cam.location = target + Vector((0, -math.cos(elev), math.sin(elev))) * 30.0
scene.camera = cam

sun_d = Vector((math.cos(math.radians(SUN_AZIMUTH_DEG)) * math.cos(math.radians(SUN_ELEVATION_DEG)),
                math.sin(math.radians(SUN_AZIMUTH_DEG)) * math.cos(math.radians(SUN_ELEVATION_DEG)),
                -math.sin(math.radians(SUN_ELEVATION_DEG))))
sun_data = bpy.data.lights.new("sun", "SUN")
sun_data.energy = 3.2
sun_data.angle = math.radians(4)
sun = bpy.data.objects.new("sun", sun_data)
scene.collection.objects.link(sun)
sun.rotation_euler = sun_d.to_track_quat("-Z", "Y").to_euler()

fill_data = bpy.data.lights.new("fill", "SUN")
fill_data.energy = 0.9
fill_data.color = (0.75, 0.85, 1.0)
fill = bpy.data.objects.new("fill", fill_data)
scene.collection.objects.link(fill)
fill.rotation_euler = Vector((0.35, 0.8, -0.55)).to_track_quat("-Z", "Y").to_euler()

WORLD_STRENGTH = 0.055
world = bpy.data.worlds.new("world")
world.use_nodes = True
bg = world.node_tree.nodes["Background"]
bg.inputs[0].default_value = (1, 1, 1, 1)
bg.inputs[1].default_value = WORLD_STRENGTH
scene.world = world

r = scene.render
r.engine = "CYCLES"
r.resolution_x = r.resolution_y = FRAME_PX
r.resolution_percentage = 100
r.film_transparent = True
r.image_settings.file_format = "PNG"
r.image_settings.color_mode = "RGBA"
r.image_settings.color_depth = "8"
scene.cycles.device = "CPU"
scene.cycles.samples = ARGS.samples
scene.cycles.use_denoising = False
scene.cycles.filter_width = 1.0
scene.cycles.max_bounces = 4
scene.cycles.sample_clamp_indirect = 2.0
scene.view_settings.view_transform = "Standard"
scene.view_settings.look = "None"
scene.view_settings.exposure = -0.15
scene.frame_start, scene.frame_end = 1, TOTAL_STEPS
scene.render.fps = 15
scene.render.fps_base = 2.0     # 7,5 pas/s (1 pas = 8 ticks)

# =============================================================================
# ANIMATION : une pose par pas (1 image Blender = 1 pas de la séquence)
# =============================================================================
CAP_REST, CAP_MAX = 0.03, 2.5        # force d'émission des condensateurs
LED_REST, LED_MAX = 0.15, 2.6
BEACON_REST, BEACON_MAX = 0.10, 3.0


def seconds(f):
    return (f - 1) * FIRE_SECONDS / TOTAL_STEPS


S_FIRE = seconds(F_FIRE)
CHARGE_START = 6.0
RING_TOTAL_DEG = 540.0           # multiple de 30° : l'anneau revient identique (12 dents)


def pose(f):
    """Paramètres normalisés au pas f (niveaux lumineux entre 0 et 1)."""
    s = seconds(f)
    k = f - F_FIRE                # >= 0 : phase de tir
    p = {}

    p["recoil"] = RECOIL_PROFILE[k] if 0 <= k < len(RECOIL_PROFILE) else 0.0

    # Chargeur : entre 1 s et 5 s, se rétracte entre 5 s et 6 s
    if s < 1.0:
        load = 0.0
    elif s < 5.0:
        load = smoothstep((s - 1.0) / 4.0)
    elif s < 6.0:
        load = 1.0 - smoothstep(s - 5.0)
    else:
        load = 0.0
    p["loader"] = load
    p["shell_visible"] = 1.0 if (1.0 <= s < 6.0) else 0.0

    # Porte de culasse : ouverte au repos, ferme de 5 s à 6 s, rouvre après le tir
    if s < 5.0:
        door = 1.0
    elif s < 6.0:
        door = 1.0 - smoothstep(s - 5.0)
    elif k < 2:
        door = 0.0
    elif k < 4:
        door = smoothstep((k - 1) / 3.0)
    else:
        door = 1.0
    p["door"] = door

    # Condensateurs : montée en charge de 6 s au tir, puis retombée
    u = clamp((s - CHARGE_START) / (S_FIRE - CHARGE_START))
    if k < 0:
        glow = u ** 1.6
    else:
        glow = [0.7, 0.35, 0.12, 0.0][k] if k < 4 else 0.0
    p["cap"] = glow

    # Anneau de bobine : accélère jusqu'au tir
    p["ring"] = math.radians(RING_TOTAL_DEG) * (u ** 3) if k < 0 else math.radians(RING_TOTAL_DEG)

    # LED d'état
    p["led"] = smoothstep(s / 2.0) if k < 0 else 1.0 - clamp(k / 3.0)

    # Balise : clignote pendant les 6 dernières secondes
    p["beacon"] = 1.0 if (f >= F_FIRE - 45 and k < 0 and ((f - (F_FIRE - 45)) // 3) % 2 == 0) else 0.0

    # Flash de bouche
    p["flash"] = 1.0 if k == 0 else (0.45 if k == 1 else 0.0)
    p["flash_energy"] = 900.0 if k == 0 else (250.0 if k == 1 else 0.0)
    return p


def neutral():
    """Pose de repos : tout éteint, porte ouverte, canon en batterie."""
    return dict(recoil=0.0, loader=0.0, shell_visible=0.0, door=1.0, cap=0.0, ring=0.0,
                led=0.0, beacon=0.0, flash=0.0, flash_energy=0.0)


def apply_pose(p, rest=True):
    barrel.location.x = -RECOIL_DIST * p["recoil"]
    loader_rod.location.x = -1.62 + 0.55 * p["loader"]
    sv = max(p["shell_visible"], 1e-4)
    loader_shell.scale = (sv, sv, sv)
    door_pivot.rotation_euler.y = math.radians(75.0) * p["door"]
    ring.rotation_euler.x = p["ring"]
    fl = max(p["flash"], 1e-4)
    flash.scale = (fl, fl, fl)
    flash_light_data.energy = p["flash_energy"]
    # rest=False (couches lumineuses) : aucune émission de repos, seul le canal demandé s'allume
    emission_socket(M_CAP).default_value = (CAP_REST if rest else 0.0) + CAP_MAX * p["cap"]
    emission_socket(M_LED).default_value = (LED_REST if rest else 0.0) + LED_MAX * p["led"]
    emission_socket(M_BEACON).default_value = (BEACON_REST if rest else 0.0) + BEACON_MAX * p["beacon"]


def build_animation():
    """Keyframes sur la timeline : le .blend se visualise en faisant défiler la ligne de temps."""
    for f in range(1, TOTAL_STEPS + 1):
        apply_pose(pose(f))
        barrel.keyframe_insert("location", index=0, frame=f)
        loader_rod.keyframe_insert("location", index=0, frame=f)
        loader_shell.keyframe_insert("scale", frame=f)
        door_pivot.keyframe_insert("rotation_euler", index=1, frame=f)
        ring.keyframe_insert("rotation_euler", index=0, frame=f)
        flash.keyframe_insert("scale", frame=f)
        flash_light_data.keyframe_insert("energy", frame=f)
        for mat in (M_CAP, M_LED, M_BEACON):
            emission_socket(mat).keyframe_insert("default_value", frame=f)


def clear_animation():
    for ob in bpy.data.objects:
        ob.animation_data_clear()
    for m in bpy.data.materials:
        if m.node_tree:
            m.node_tree.animation_data_clear()
    for l in bpy.data.lights:
        l.animation_data_clear()


build_animation()
apply_pose(neutral())
scene.frame_set(1)

# =============================================================================
# COUCHES (une couche = un WorkingVisualisation côté Factorio)
# =============================================================================
# Chaque couche a sa propre liste d'états distincts et sa propre frame_sequence.
# Seules les pièces mobiles sont rendues en images multiples, en petites découpes :
# le socle (le plus gros sprite) n'existe qu'en UNE image haute définition.


def descendants(root):
    out = []
    for c in root.children:
        out.append(c)
        out.extend(descendants(c))
    return out


ALL_MESHES = [o for o in COLL.objects if o.type == "MESH" and o != ground]
FLASH_MESHES = [o for o in descendants(flash) if o.type == "MESH"]
BARREL_BODY = [o for o in descendants(barrel) if o.type == "MESH" and o not in FLASH_MESHES]
LOADER_MESHES = [loader_rod] + [o for o in descendants(loader_rod) if o.type == "MESH"]
MOVING = set(FLASH_MESHES + BARREL_BODY + LOADER_MESHES)
STATIC_MESHES = [o for o in ALL_MESHES if o not in MOVING]
GLOW_CAPS = [o for o in STATIC_MESHES if o.name.startswith("glow_")]
GLOW_LEDS = [o for o in STATIC_MESHES if o.name.startswith("led_")]
GLOW_BEACON = [o for o in STATIC_MESHES if o.name == "beacon_lens"]


def q_ring(p):
    return int(round((math.degrees(p["ring"]) % 30.0) / 2.0)) % 15


def q_flash(p):
    return 0 if p["flash"] <= 0 else (1 if p["flash"] < 0.9 else 2)


LAYER_DEFS = [
    # --- couches "normales" (couleur) ----------------------------------------
    dict(name="base", kind="main", visible=STATIC_MESHES, holdout=[], bounds=STATIC_MESHES,
         order=0, key=lambda p: (), pose=lambda k: {}),
    dict(name="barrel", kind="main", visible=BARREL_BODY, holdout=STATIC_MESHES, bounds=BARREL_BODY,
         order=1,
         key=lambda p: (q_ring(p), int(round(p["door"] * 10)), round(p["recoil"], 2), int(p["flash_energy"])),
         pose=lambda k: dict(ring=math.radians(k[0] * 2.0), door=k[1] / 10.0, recoil=k[2],
                             flash_energy=float(k[3]))),
    dict(name="loader", kind="main", visible=LOADER_MESHES, holdout=STATIC_MESHES + BARREL_BODY,
         bounds=LOADER_MESHES, order=2,
         key=lambda p: (int(round(p["loader"] * 24)), 1 if p["shell_visible"] > 0 else 0),
         pose=lambda k: dict(loader=k[0] / 24.0, shell_visible=float(k[1]))),
    # --- couches lumineuses (émission seule, ajoutées en additif) ------------
    dict(name="caps", kind="glow", visible=STATIC_MESHES + BARREL_BODY + LOADER_MESHES, holdout=[],
         bounds=GLOW_CAPS, order=3,
         key=lambda p: (int(round(p["cap"] * 20)),),
         pose=lambda k: dict(cap=k[0] / 20.0)),
    dict(name="leds", kind="glow", visible=STATIC_MESHES + BARREL_BODY + LOADER_MESHES, holdout=[],
         bounds=GLOW_LEDS, order=4,
         key=lambda p: (int(round(p["led"] * 8)),),
         pose=lambda k: dict(led=k[0] / 8.0)),
    dict(name="beacon", kind="glow", visible=STATIC_MESHES + BARREL_BODY + LOADER_MESHES, holdout=[],
         bounds=GLOW_BEACON, order=5,
         key=lambda p: (1 if p["beacon"] > 0 else 0,),
         pose=lambda k: dict(beacon=float(k[0]))),
    dict(name="flash", kind="glow",
         visible=STATIC_MESHES + BARREL_BODY + LOADER_MESHES + FLASH_MESHES, holdout=[],
         bounds=FLASH_MESHES, order=6,
         key=lambda p: (q_flash(p), round(p["recoil"], 2) if q_flash(p) else 0.0),
         pose=lambda k: dict(flash=[0.0, 0.45, 1.0][k[0]], recoil=k[1])),
    # --- ombre (une image, canon au repos) -----------------------------------
    dict(name="shadow", kind="shadow", visible=ALL_MESHES, holdout=[], bounds=ALL_MESHES,
         order=-1, key=lambda p: (), pose=lambda k: {}),
]


def step_range():
    """Plage de pas rendue : toute l'animation, ou --steps A-B traité comme une animation à part."""
    return parse_steps(ARGS.steps) or (1, TOTAL_STEPS)


def plan_layers():
    out = {}
    first, last = step_range()
    for L in LAYER_DEFS:
        keys, seq = [], []
        for f in range(first, last + 1):
            k = L["key"](pose(f))
            if k not in keys:
                keys.append(k)
            seq.append(keys.index(k) + 1)
        out[L["name"]] = dict(kind=L["kind"], order=L["order"], keys=[list(k) for k in keys],
                              sequence=seq)
    return out


# --- modes de rendu ----------------------------------------------------------
_ORIG_MAT = {}


def set_glow_materials(glow):
    """Mode émission seule : tout est noir sauf ce qui émet."""
    for m in bpy.data.materials:
        if not m.node_tree or "Principled BSDF" not in m.node_tree.nodes:
            continue
        b = m.node_tree.nodes["Principled BSDF"]
        if m.name not in _ORIG_MAT:
            _ORIG_MAT[m.name] = {
                "Base Color": tuple(b.inputs["Base Color"].default_value),
                "Metallic": b.inputs["Metallic"].default_value,
                "Roughness": b.inputs["Roughness"].default_value,
                "Specular IOR Level": (b.inputs["Specular IOR Level"].default_value
                                       if "Specular IOR Level" in b.inputs else None),
            }
        o = _ORIG_MAT[m.name]
        b.inputs["Base Color"].default_value = (0, 0, 0, 1) if glow else o["Base Color"]
        b.inputs["Metallic"].default_value = 0.0 if glow else o["Metallic"]
        b.inputs["Roughness"].default_value = 1.0 if glow else o["Roughness"]
        if o["Specular IOR Level"] is not None:
            b.inputs["Specular IOR Level"].default_value = 0.0 if glow else o["Specular IOR Level"]


def configure_layer(L):
    glow, shadow = L["kind"] == "glow", L["kind"] == "shadow"
    visible, holdout = set(L["visible"]), set(L["holdout"])
    for ob in ALL_MESHES:
        ob.is_holdout = ob in holdout
        ob.hide_render = not (ob in visible or ob in holdout)
        ob.visible_camera = not shadow
    ground.hide_render = glow
    ground.visible_camera = shadow
    ground.is_shadow_catcher = shadow
    sun.hide_render = glow
    fill.hide_render = glow or shadow
    flash_light.hide_render = glow or shadow
    bg.inputs[1].default_value = 0.0 if glow else WORLD_STRENGTH
    set_glow_materials(glow)


def layer_border(L, keys):
    """Rectangle (0-1) du canevas qui contient la couche, pour ne rendre que cette zone."""
    xs, ys = [], []
    for k in keys:
        apply_pose({**neutral(), **L["pose"](tuple(k))}, rest=L["kind"] != "glow")
        bpy.context.view_layer.update()
        for ob in L["bounds"]:
            for c in ob.bound_box:
                v = world_to_camera_view(scene, cam, ob.matrix_world @ Vector(c))
                xs.append(v.x)
                ys.append(v.y)
    m = 12.0 / FRAME_PX
    return clamp(min(xs) - m), clamp(max(xs) + m), clamp(min(ys) - m), clamp(max(ys) + m)


def write_plan(outdir, plan):
    shift_y = -CAM_TARGET_Z * math.cos(elev)       # tiles ; négatif = vers le haut
    first, last = step_range()
    n_steps = last - first + 1
    data = {
        "tile_px": TILE_PX,
        "frame_px": FRAME_PX,
        "total_steps": n_steps,                    # longueur de l'animation générée
        "first_step": first,
        "last_step": last,
        "step_ticks": STEP_TICKS,
        "fire_seconds": n_steps * STEP_TICKS / 60.0,
        "canvas_shift": [0.0, round(shift_y, 5)],
        "layers": [dict(name=n, **v) for n, v in sorted(plan.items(), key=lambda kv: kv[1]["order"])],
    }
    os.makedirs(outdir, exist_ok=True)
    with open(os.path.join(outdir, "plan.json"), "w", encoding="utf-8") as fh:
        json.dump(data, fh, indent=1)


def parse_steps(text):
    if not text:
        return None
    a, _, b = text.partition("-")
    a, b = int(a), int(b or a)
    return max(1, min(a, b)), min(TOTAL_STEPS, max(a, b))


def states_to_render(entry, limit):
    """Tous les états du plan (déjà limité à la plage --steps), ou --limit pour un test."""
    return pick_states(len(entry["keys"]), limit)


def pick_states(n, limit):
    idx = list(range(1, n + 1))
    if limit and n > limit:
        step = (n - 1) / (limit - 1) if limit > 1 else 0
        idx = sorted({1 + int(round(i * step)) for i in range(limit)})
    return idx


def render_layers(plan, names, outdir, limit):
    for L in LAYER_DEFS:
        if names and L["name"] not in names:
            continue
        keys = plan[L["name"]]["keys"]
        configure_layer(L)
        if L["kind"] == "shadow":
            border = (0.0, 1.0, 0.0, 1.0)
        else:
            border = layer_border(L, keys)
        r.use_border = True
        r.use_crop_to_border = False
        r.border_min_x, r.border_max_x, r.border_min_y, r.border_max_y = border
        d = os.path.join(outdir, L["name"])
        os.makedirs(d, exist_ok=True)
        todo = states_to_render(plan[L["name"]], limit)
        print(f"[orbital_cannon] {L['name']} : états {todo}", flush=True)
        for i in todo:
            apply_pose({**neutral(), **L["pose"](tuple(keys[i - 1]))}, rest=L["kind"] != "glow")
            bpy.context.view_layer.update()
            scene.render.filepath = os.path.join(d, f"{L['name']}_{i:03d}.png")
            bpy.ops.render.render(write_still=True)
            print(f"[orbital_cannon] {L['name']} état {i}/{len(keys)} OK", flush=True)


def main():
    plan = plan_layers()
    summary = ", ".join(f"{n}:{len(v['keys'])}" for n, v in plan.items())
    print(f"[orbital_cannon] états distincts par couche -> {summary}")

    if bpy.app.background or ARGS.render:
        bpy.ops.wm.save_as_mainfile(filepath=ARGS.blend, compress=True)
        print(f"[orbital_cannon] .blend écrit : {ARGS.blend}")

    if ARGS.render:
        clear_animation()                      # sinon l'animation écrase les poses imposées
        write_plan(ARGS.out, plan)
        names = None if ARGS.layers == "all" else ARGS.layers.split(",")
        render_layers(plan, names, ARGS.out, ARGS.limit)


main()
