# -*- coding: utf-8 -*-
"""
SPACE COLLECTOR 7x7  -  mod Factorio spatial
=============================================
Génère dans Blender un collecteur d'énergie futuriste (empreinte 7x7 tuiles,
1 tuile = 1 unité Blender) qui projette un rayon vertical.

AUCUNE pièce mobile : tout est fait par la lumière (shaders émissifs pilotés par
un objet "Anim_Controls" dont les valeurs sont animées image par image).

Animation à 24 images/seconde, en 3 phases :
  1. MISE EN SERVICE (24 images) : machine éteinte -> s'allume du bas vers le haut,
                                   avec quelques scintillements. Dernière image =
                                   première image de la phase 2.
  2. CHARGEMENT      (24 images) : impulsions d'énergie qui montent + respiration.
                                   BOUCLE PARFAITE (image 24 -> image 1 sans à-coup).
                                   Première image = dernière image de la phase 1.
  3. RAYON           (30 images) : montée en puissance, tir du rayon vertical, le
                                   rayon s'échappe vers le haut, puis la machine
                                   s'éteint. Première image = dernière image de la
                                   phase 2 ; dernière image = machine éteinte
                                   (identique à la 1re image de la phase 1).

Utilisation
-----------
  * Dans Blender : onglet Scripting > ouvrir ce fichier > Alt+P, puis lire la
    timeline (images 1 à 78 : 1-24 service, 25-48 chargement, 49-78 rayon).
  * En ligne de commande :
      blender -b -P factorio_space_collector.py -- --frames            (les 3 phases)
      blender -b -P factorio_space_collector.py -- --frames --phase 2  (une seule phase)
      blender -b -P factorio_space_collector.py -- --render            (image fixe, STILL_FRAME)
      blender -b -P factorio_space_collector.py -- --render --frame 40 (image fixe, image 40)
      blender -b -P factorio_space_collector.py -- --off               (machine éteinte)

Sorties
-------
  TOUS les fichiers/dossiers sont créés à côté de ce fichier .py :
    space_collector.blend                   sauvegardé automatiquement
    space_collector.png / _off.png          avec --render / --off
    frames/1_mise_en_service/frame_0001..0024.png
    frames/2_chargement/frame_0001..0024.png
    frames/3_rayon/frame_0001..0030.png     (fond transparent, numérotation locale)
"""

import bpy
import bmesh
import os
import sys
from math import pi, tau, sin, cos, radians, hypot
from mathutils import Vector

# ======================================================================
# CONFIGURATION
# ======================================================================
OFF_STANDBY = 0.0         # lueur résiduelle machine éteinte (0 = totalement éteinte, ex. 0.03 = veilleuse)
THEME = "cyan"            # "cyan", "solar", "violet", "emerald"  (une couleur par planète !)
THEMES = {
    "cyan":    dict(glow=(0.10, 0.55, 1.00), core=(0.65, 0.90, 1.00)),
    "solar":   dict(glow=(1.00, 0.42, 0.06), core=(1.00, 0.85, 0.55)),
    "violet":  dict(glow=(0.55, 0.20, 1.00), core=(0.90, 0.75, 1.00)),
    "emerald": dict(glow=(0.10, 1.00, 0.45), core=(0.75, 1.00, 0.85)),
}

FPS = 24
START_FRAMES = 24         # phase 1 : mise en service
CHARGE_FRAMES = 24        # phase 2 : chargement (boucle parfaite)
FIRE_FRAMES = 30          # phase 3 : tir du rayon puis extinction
STILL_FRAME = 64          # image utilisée par --render (64 = rayon plein)
LIT_TOP = 5.0             # hauteur (en tuiles) atteinte par le front d'allumage
BEAM_HEIGHT = 12.0        # hauteur du rayon (en tuiles)
HALF = 3.45               # demi-empreinte (7 tuiles = 3.5, petite marge)

SETUP_RENDER = True       # caméra ortho, soleil, fond transparent
PX_PER_TILE = 64          # 64 = sprites hi-res Factorio (32 en basse def)
CAMERA_TILT_DEG = 40.0    # inclinaison caméra depuis la verticale (à ajuster à ta convention)
RENDER_SAMPLES = 96
CLEAN_SCENE = True        # vide la scène avant de générer

# --- Look "Factorio" (matériaux industriels procéduraux) ---------------
WEAR = 0.9               # 0..1 usure des arêtes (peinture écaillée -> acier nu)
GRIME = 0.6              # 0..1 crasse / traînées sombres
SEAM_WIDTH = 0.014       # largeur des joints de panneaux (unités)
BOLTS = True             # boulons hexagonaux + conduits jaunes

# --- Sorties : toujours à côté de ce fichier .py -----------------------
SAVE_BLEND = True                      # sauvegarde auto du .blend à chaque exécution
BLEND_NAME = "space_collector.blend"
RENDER_NAME = "space_collector.png"    # image fixe (--render)
FRAMES_DIR = "frames"                  # dossier racine des 3 phases (--frames)

COLL = None
CTL = None                # objet qui porte les paramètres animés


def script_dir():
    """Dossier du fichier .py (CLI, éditeur de texte Blender, ou à défaut le .blend / cwd)."""
    try:
        return os.path.dirname(os.path.abspath(__file__))
    except NameError:
        pass
    for t in bpy.data.texts:
        if t.filepath:
            p = bpy.path.abspath(t.filepath)
            if os.path.basename(p) == "factorio_space_collector.py":
                return os.path.dirname(p)
    if bpy.data.filepath:
        return os.path.dirname(bpy.data.filepath)
    return os.getcwd()


OUT_DIR = script_dir()


def out_path(p):
    """Chemin relatif -> placé à côté du .py ; chemin absolu -> inchangé."""
    full = p if os.path.isabs(p) else os.path.join(OUT_DIR, p)
    os.makedirs(os.path.dirname(full) or OUT_DIR, exist_ok=True)
    return full


# ======================================================================
# OUTILS GÉNÉRIQUES
# ======================================================================
def clear_scene():
    for o in list(bpy.data.objects):
        bpy.data.objects.remove(o, do_unlink=True)
    for block in (bpy.data.meshes, bpy.data.materials, bpy.data.cameras, bpy.data.lights,
                  bpy.data.collections, bpy.data.worlds, bpy.data.actions):
        for d in list(block):
            block.remove(d)


def new_collection(name):
    global COLL
    COLL = bpy.data.collections.new(name)
    bpy.context.scene.collection.children.link(COLL)


def finalize(bm, name, mat, sharp_deg=35.0, shadow=True):
    """bmesh -> objet : normales, arêtes vives par angle, shading lisse."""
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces[:])
    limit = radians(sharp_deg)
    for e in bm.edges:
        if len(e.link_faces) == 2:
            e.smooth = e.calc_face_angle(0.0) < limit
        else:
            e.smooth = True
    for f in bm.faces:
        f.smooth = True
    me = bpy.data.meshes.new(name)
    bm.to_mesh(me)
    bm.free()
    if hasattr(me, "use_auto_smooth"):          # Blender < 4.1
        me.use_auto_smooth = True
        me.auto_smooth_angle = limit
    me.materials.append(mat)
    obj = bpy.data.objects.new(name, me)
    COLL.objects.link(obj)
    if not shadow:
        try:
            obj.visible_shadow = False
        except Exception:
            pass
    return obj


# ======================================================================
# GÉOMÉTRIE
# ======================================================================
def lathe(name, profile, mat, segments=64, closed=False, rot=0.0,
          center=(0.0, 0.0), shadow=True):
    """Solide de révolution autour de Z.
    profile = [(rayon, z), ...] du bas vers le haut, côté extérieur.
    closed=True : le profil est une boucle fermée (anneau, tore...), sens anti-horaire."""
    bm = bmesh.new()
    n = len(profile)
    rings = []
    for s in range(segments):
        a = rot + tau * s / segments
        ca, sa = cos(a), sin(a)
        rings.append([bm.verts.new((center[0] + r * ca, center[1] + r * sa, z))
                      for r, z in profile])
    span = n if closed else n - 1
    for s in range(segments):
        A, B = rings[s], rings[(s + 1) % segments]
        for i in range(span):
            j = (i + 1) % n
            try:
                bm.faces.new((A[i], B[i], B[j], A[j]))
            except ValueError:
                pass
    if not closed:                                   # bouchons si le profil ne touche pas l'axe
        if profile[0][0] > 1e-6:
            bm.faces.new([rings[s][0] for s in range(segments)])
        if profile[-1][0] > 1e-6:
            bm.faces.new([rings[s][-1] for s in range(segments)])
    bmesh.ops.remove_doubles(bm, verts=bm.verts[:], dist=1e-5)
    return finalize(bm, name, mat, shadow=shadow)


def torus(name, R, z, a, mat, segments=72, minor=12):
    prof = [(R + a * cos(tau * k / minor), z + a * sin(tau * k / minor)) for k in range(minor)]
    return lathe(name, prof, mat, segments, closed=True)


def flat_ring(name, r, z, w, h, mat, segments=96):
    prof = [(r - w, z), (r + w, z), (r + w, z + h), (r - w, z + h)]
    return lathe(name, prof, mat, segments, closed=True)


def chamfer_square(half, c):
    h = half
    return [(h - c, -h), (h, -h + c), (h, h - c), (h - c, h),
            (-h + c, h), (-h, h - c), (-h, -h + c), (-h + c, -h)]


def prism(name, pts, z0, z1, mat, bevel=0.0):
    bm = bmesh.new()
    bot = [bm.verts.new((x, y, z0)) for x, y in pts]
    top = [bm.verts.new((x, y, z1)) for x, y in pts]
    bm.faces.new(bot[::-1])
    bm.faces.new(top)
    n = len(pts)
    for i in range(n):
        j = (i + 1) % n
        bm.faces.new((bot[i], bot[j], top[j], top[i]))
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces[:])
    if bevel > 0:
        try:
            bmesh.ops.bevel(bm, geom=list(bm.edges), offset=bevel,
                            segments=2, affect='EDGES')
        except Exception as e:
            print("bevel ignoré :", e)
    return finalize(bm, name, mat)


def hex_bolts(name, positions, r, h, mat):
    """Tous les boulons dans un seul mesh : prismes hexagonaux légèrement coniques."""
    bm = bmesh.new()
    for (x, y, z) in positions:
        bot = [bm.verts.new((x + r * cos(tau * k / 6), y + r * sin(tau * k / 6), z)) for k in range(6)]
        top = [bm.verts.new((x + r * .82 * cos(tau * k / 6), y + r * .82 * sin(tau * k / 6), z + h)) for k in range(6)]
        for k in range(6):
            j = (k + 1) % 6
            bm.faces.new((bot[k], bot[j], top[j], top[k]))
        bm.faces.new(top)
    return finalize(bm, name, mat)


def tube(name, A, B, r, mat, segs=14):
    """Cylindre (conduit) entre deux points quelconques."""
    A, B = Vector(A), Vector(B)
    d = (B - A).normalized()
    ref = Vector((0, 0, 1)) if abs(d.z) < 0.9 else Vector((1, 0, 0))
    u = d.cross(ref).normalized()
    v = d.cross(u).normalized()
    bm = bmesh.new()
    ra, rb = [], []
    for k in range(segs):
        a = tau * k / segs
        off = (u * cos(a) + v * sin(a)) * r
        ra.append(bm.verts.new(A + off))
        rb.append(bm.verts.new(B + off))
    for k in range(segs):
        j = (k + 1) % segs
        bm.faces.new((ra[k], ra[j], rb[j], rb[k]))
    bm.faces.new(ra[::-1])
    bm.faces.new(rb)
    return finalize(bm, name, mat)


# --- pétales (lames incurvées vers l'intérieur) -----------------------
def petal_curve(t):
    """Courbe (rayon, z) d'un pétale : part verticale à la base puis se referme vers l'axe."""
    return 2.25 - 1.45 * t ** 1.7, 0.92 + 2.85 * t


def loft(name, mat, ang, width, thick, offset, steps=18):
    """Ruban 3D le long de la courbe du pétale.
    width/thick/offset : fonctions de t (0..1). offset > 0 = côté extérieur."""
    bm = bmesh.new()
    ca, sa = cos(ang), sin(ang)
    secs = []
    for i in range(steps + 1):
        t = i / steps
        r, z = petal_curve(t)
        r2, z2 = petal_curve(min(1.0, t + 1e-3))
        r1, z1 = petal_curve(max(0.0, t - 1e-3))
        dr, dz = r2 - r1, z2 - z1
        L = hypot(dr, dz)
        dr, dz = dr / L, dz / L
        nr, nz = dz, -dr                       # normale côté extérieur
        w, h, o = width(t) / 2, thick(t) / 2, offset(t)

        def P(side, y):
            rr = r + nr * (o + side * h)
            zz = z + nz * (o + side * h)
            return bm.verts.new((rr * ca - y * sa, rr * sa + y * ca, zz))

        secs.append((P(1, -w), P(1, w), P(-1, -w), P(-1, w)))   # oL, oR, iL, iR
    for i in range(steps):
        a, b = secs[i], secs[i + 1]
        bm.faces.new((a[0], a[1], b[1], b[0]))
        bm.faces.new((a[2], b[2], b[3], a[3]))
        bm.faces.new((a[0], b[0], b[2], a[2]))
        bm.faces.new((a[1], a[3], b[3], b[1]))
    s0, s1 = secs[0], secs[-1]
    bm.faces.new((s0[0], s0[2], s0[3], s0[1]))
    bm.faces.new((s1[0], s1[1], s1[3], s1[2]))
    return finalize(bm, name, mat)


# ======================================================================
# MATÉRIAUX
# ======================================================================
def pbr(name, color, metallic, roughness):
    m = bpy.data.materials.new(name)
    m.use_nodes = True
    b = m.node_tree.nodes.get("Principled BSDF")
    b.inputs["Base Color"].default_value = (*color, 1.0)
    b.inputs["Metallic"].default_value = metallic
    b.inputs["Roughness"].default_value = roughness
    return m


# ----------------------------------------------------------------------
# MATÉRIAUX "FACTORIO" : peinture industrielle écaillée, joints de tôles,
# crasse, boulons. 100 % procédural (aucune image), rendu Cycles.
# ----------------------------------------------------------------------
def _principled(nt, color, metallic, rough, normal=None):
    p = nt.nodes.new("ShaderNodeBsdfPrincipled")
    if isinstance(color, tuple):
        p.inputs["Base Color"].default_value = (*color, 1.0)
    else:
        nt.links.new(color, p.inputs["Base Color"])
    p.inputs["Metallic"].default_value = metallic
    if isinstance(rough, (int, float)):
        p.inputs["Roughness"].default_value = float(rough)
    else:
        nt.links.new(rough, p.inputs["Roughness"])
    if normal is not None:
        nt.links.new(normal, p.inputs["Normal"])
    return p.outputs["BSDF"]


def _mix(nt, fac, a, b):
    """fac=0 -> a, fac=1 -> b"""
    m = nt.nodes.new("ShaderNodeMixShader")
    nt.links.new(fac, m.inputs[0])
    nt.links.new(a, m.inputs[1])
    nt.links.new(b, m.inputs[2])
    return m.outputs[0]


def _noise(nt, vec, scale, detail=5.0):
    n = nt.nodes.new("ShaderNodeTexNoise")
    n.inputs["Scale"].default_value = scale
    n.inputs["Detail"].default_value = detail
    nt.links.new(vec, n.inputs["Vector"])
    return n.outputs["Fac"]


def _ramp(nt, fac, stops):
    cr = nt.nodes.new("ShaderNodeValToRGB")
    els = cr.color_ramp.elements
    els[0].position, els[0].color = stops[0][0], (*stops[0][1], 1.0)
    els[1].position, els[1].color = stops[-1][0], (*stops[-1][1], 1.0)
    for pos, col in stops[1:-1]:
        e = els.new(pos)
        e.color = (*col, 1.0)
    nt.links.new(fac, cr.inputs["Fac"])
    return cr.outputs["Color"]


def industrial_material(name, paint, bare=(0.42, 0.43, 0.46), mapping='box',
                        panel=1.0, n_around=8, seam_w=0.014, wear=0.9, grime=0.6,
                        rough=0.55, stripe=None, bump=0.35):
    """Tôle peinte industrielle.
    mapping : 'box'  (joints en grille 3D, pour les prismes)
              'cyl'  (joints en secteurs + anneaux, pour les pièces rondes)
    panel   : taille d'un panneau en unités ; n_around : nb de secteurs (cyl)
    stripe  : dict(color=(r,g,b), k=freq) -> bandes diagonales (hazard jaune/noir)
    Couches : peinture (variation + crasse) -> acier nu sur les arêtes/éclats
              -> joints sombres creusés."""
    mat = bpy.data.materials.new(name)
    mat.use_nodes = True
    nt = mat.node_tree
    nt.nodes.clear()
    out = nt.nodes.new("ShaderNodeOutputMaterial")

    tc = nt.nodes.new("ShaderNodeTexCoord")
    sp = nt.nodes.new("ShaderNodeSeparateXYZ")
    nt.links.new(tc.outputs["Object"], sp.inputs[0])
    sn = nt.nodes.new("ShaderNodeSeparateXYZ")
    nt.links.new(tc.outputs["Normal"], sn.inputs[0])
    X, Y, Z = sp.outputs["X"], sp.outputs["Y"], sp.outputs["Z"]
    NX, NY, NZ = [_math(nt, 'ABSOLUTE', sn.outputs[k]) for k in "XYZ"]
    obj = tc.outputs["Object"]

    # ---- joints de panneaux
    def line(a, scale, width):
        d = _math(nt, 'ABSOLUTE', _math(nt, 'SUBTRACT', _math(
            nt, 'FRACT', _math(nt, 'ADD', _math(nt, 'MULTIPLY', a, scale), 0.5)), 0.5))
        return _math(nt, 'LESS_THAN', d, width * scale)

    def mx(*v):
        r = v[0]
        for x in v[1:]:
            r = _math(nt, 'MAXIMUM', r, x)
        return r

    def both(a, b):
        return _math(nt, 'MULTIPLY', a, b)

    side = lambda n: _math(nt, 'LESS_THAN', n, 0.7)       # face parallèle à l'axe
    flat = lambda n: _math(nt, 'GREATER_THAN', n, 0.7)    # face perpendiculaire

    sc = 1.0 / panel
    if mapping == 'box':
        seam = mx(both(line(X, sc, seam_w), side(NX)),
                  both(line(Y, sc, seam_w), side(NY)),
                  both(line(Z, sc, seam_w), side(NZ)))
    else:
        comb = nt.nodes.new("ShaderNodeCombineXYZ")
        nt.links.new(X, comb.inputs[0])
        nt.links.new(Y, comb.inputs[1])
        vm = nt.nodes.new("ShaderNodeVectorMath")
        vm.operation = 'LENGTH'
        nt.links.new(comb.outputs[0], vm.inputs[0])
        R = vm.outputs["Value"]
        ang = _math(nt, 'DIVIDE', _math(nt, 'ARCTAN2', Y, X), tau)
        seam = mx(line(ang, n_around, seam_w / (tau * 1.5)),
                  both(line(Z, sc, seam_w), side(NZ)),
                  both(line(R, sc, seam_w), flat(NZ)))

    # ---- bruits : variation de teinte, traînées verticales, grain, éclats
    n_big = _noise(nt, obj, 2.5, 5)
    mp = nt.nodes.new("ShaderNodeMapping")
    mp.inputs["Scale"].default_value = (1.0, 1.0, 0.12)
    nt.links.new(obj, mp.inputs["Vector"])
    n_streak = _noise(nt, mp.outputs["Vector"], 6.0, 4)
    n_fine = _noise(nt, obj, 22.0, 3)
    n_chip = _noise(nt, obj, 9.0, 6)

    # ---- bosse : joints creusés + grain
    height = _math(nt, 'ADD', seam, _math(nt, 'MULTIPLY', n_fine, 0.25))
    bev = nt.nodes.new("ShaderNodeBevel")                 # (Cycles) arrondit les arêtes
    bev.inputs["Radius"].default_value = 0.035
    bev.samples = 6
    bp = nt.nodes.new("ShaderNodeBump")
    bp.invert = True
    bp.inputs["Strength"].default_value = bump
    bp.inputs["Distance"].default_value = 0.02
    nt.links.new(height, bp.inputs["Height"])
    nt.links.new(bev.outputs["Normal"], bp.inputs["Normal"])
    nrm = bp.outputs["Normal"]

    # ---- peinture (couleur variable + crasse)
    gfac = _math(nt, 'ADD', _math(nt, 'MULTIPLY', n_big, 0.55), _math(nt, 'MULTIPLY', n_streak, 0.45))
    dark = tuple(c * (1.0 - 0.6 * grime) for c in paint)
    light = tuple(min(1.0, c * 1.2) for c in paint)
    col = _ramp(nt, gfac, [(0.30, dark), (0.50, paint), (0.75, light)])
    rg = _math(nt, 'ADD', rough, _math(nt, 'MULTIPLY', _math(nt, 'SUBTRACT', n_big, 0.5), 0.4))
    paint_sh = _principled(nt, col, 0.25, rg, nrm)
    if stripe:
        black = _principled(nt, stripe["color"], 0.1, 0.7, nrm)
        st = _math(nt, 'FRACT', _math(nt, 'MULTIPLY', _math(nt, 'ADD', _math(nt, 'ADD', X, Y), Z), stripe["k"]))
        paint_sh = _mix(nt, _math(nt, 'LESS_THAN', st, 0.5), paint_sh, black)

    # ---- usure : arêtes + éclats -> acier nu
    geo = nt.nodes.new("ShaderNodeNewGeometry")
    dt = nt.nodes.new("ShaderNodeVectorMath")
    dt.operation = 'DOT_PRODUCT'
    nt.links.new(bev.outputs["Normal"], dt.inputs[0])
    nt.links.new(geo.outputs["Normal"], dt.inputs[1])
    edge = _math(nt, 'MULTIPLY', _math(nt, 'SUBTRACT', 1.0, dt.outputs["Value"]), 14.0, clamp=True)
    breakup = _math(nt, 'MULTIPLY', _math(nt, 'SUBTRACT', n_fine, 0.35), 5.0, clamp=True)
    chips = _math(nt, 'MULTIPLY', _math(nt, 'SUBTRACT', n_chip, 0.68), 12.0, clamp=True)
    wear_m = _math(nt, 'ADD',
                   _math(nt, 'MULTIPLY', _math(nt, 'MULTIPLY', edge, breakup), wear),
                   _math(nt, 'MULTIPLY', chips, wear * 0.6), clamp=True)
    bare_sh = _principled(nt, bare, 1.0,
                          _math(nt, 'ADD', 0.35, _math(nt, 'MULTIPLY', n_fine, 0.3)), nrm)

    seam_sh = _principled(nt, (0.008, 0.008, 0.010), 0.0, 0.9)
    final = _mix(nt, seam, _mix(nt, wear_m, paint_sh, bare_sh), seam_sh)
    nt.links.new(final, out.inputs["Surface"])
    return mat


def _math(nt, op, a, b=None, clamp=False):
    n = nt.nodes.new("ShaderNodeMath")
    n.operation = op
    n.use_clamp = clamp
    for i, v in enumerate((a, b)):
        if v is None:
            continue
        if isinstance(v, (int, float)):
            n.inputs[i].default_value = float(v)
        else:
            nt.links.new(v, n.inputs[i])
    return n.outputs[0]


# ----------------------------------------------------------------------
# CHRONOLOGIE : valeurs animées image par image sur l'objet "Anim_Controls"
#   boot   0->1 : front d'allumage qui monte du bas vers le haut
#   drain  0->1 : front d'extinction qui monte du bas vers le haut
#   ph          : phase des impulsions (1/24 par image -> boucle de 24 images)
#   charge 0->1 : surcharge de luminosité avant le tir
#   head   0->1 : tête du rayon (fraction de BEAM_HEIGHT)
#   tail   0->1 : queue du rayon (le rayon s'échappe quand tail rejoint head)
#   flick       : scintillement pendant la mise en service
# ----------------------------------------------------------------------
CONTROL_KEYS = ("boot", "drain", "ph", "charge", "head", "tail", "flick")
TOTAL_FRAMES = START_FRAMES + CHARGE_FRAMES + FIRE_FRAMES
PHASES = [("1_mise_en_service", 1, START_FRAMES),
          ("2_chargement", START_FRAMES + 1, START_FRAMES + CHARGE_FRAMES),
          ("3_rayon", START_FRAMES + CHARGE_FRAMES + 1, TOTAL_FRAMES)]
FLICKER = [1, 1, 1, 1, 1, 1, .55, 1, .25, .9, .15, 1, .6, 1, .35, 1, .8, 1, 1, 1, 1, 1, 1, 1]


def _smooth(x):
    x = max(0.0, min(1.0, x))
    return x * x * (3 - 2 * x)


def timeline(frame):
    c = dict(boot=0.0, drain=0.0, ph=0.0, charge=0.0, head=0.0, tail=0.0, flick=1.0)
    if frame <= START_FRAMES:                                  # --- phase 1 : mise en service
        i = frame - 1
        c["boot"] = _smooth(min(1.0, i / 18.0))
        c["ph"] = (frame - START_FRAMES) / CHARGE_FRAMES        # = 0 à la dernière image
        c["flick"] = FLICKER[min(i, len(FLICKER) - 1)] if START_FRAMES == 24 else 1.0
    elif frame <= START_FRAMES + CHARGE_FRAMES:                # --- phase 2 : chargement (boucle)
        i = frame - START_FRAMES - 1
        c["boot"] = 1.0
        c["ph"] = i / CHARGE_FRAMES
    else:                                                      # --- phase 3 : rayon + extinction
        j = frame - START_FRAMES - CHARGE_FRAMES - 1
        c["boot"] = 1.0
        c["ph"] = (CHARGE_FRAMES - 1 + j) / CHARGE_FRAMES        # continue la boucle (j=0 = image 24)
        c["charge"] = _smooth(j / 9.0) * (1.0 - _smooth((j - 20) / 8.0))
        u = max(0.0, min(1.0, (j - 8) / 5.0))
        c["head"] = 1.0 - (1.0 - u) ** 2                       # tête : départ rapide
        c["tail"] = _smooth((j - 19) / 7.0)                    # queue : le rayon s'envole
        c["drain"] = _smooth((j - 21) / 8.0)                   # extinction -> éteinte à la fin
    return c


def make_controls():
    global CTL
    CTL = bpy.data.objects.new("Anim_Controls", None)
    COLL.objects.link(CTL)
    for k in CONTROL_KEYS:
        CTL[k] = 0.0


def bake_timeline():
    for f in range(1, TOTAL_FRAMES + 1):
        for k, v in timeline(f).items():
            CTL[k] = float(v)
            CTL.keyframe_insert(data_path='["%s"]' % k, frame=f)


def _ctl(nt, prop):
    """Noeud Valeur lié (driver) à une propriété animée de Anim_Controls."""
    n = nt.nodes.new("ShaderNodeValue")
    n.label = prop
    try:
        fc = n.outputs[0].driver_add("default_value")
        d = fc.driver
        d.type = 'AVERAGE'
        v = d.variables.new()
        v.name = "v"
        v.type = 'SINGLE_PROP'
        t = v.targets[0]
        t.id_type = 'OBJECT'
        t.id = CTL
        t.data_path = '["%s"]' % prop
    except Exception as e:
        print("driver impossible pour", prop, ":", e)
    return n.outputs[0]


def glow_material(name, color, base=0.5, breath=0.0, breath_offset=0.35,
                  pulse=0.0, mode='none', spatial=0.25, offset=0.15,
                  sharp=6.0, direction=1, beam=None, boost=0.8):
    """Voyant lumineux animé (verre sombre éteint + émission quand allumé).

    force = lit * flick * (base + breath*respiration + pulse*impulsion) * (1 + boost*charge)
    lit   = front d'allumage (boot) moins front d'extinction (drain), selon la hauteur Z.

    mode   : 'none' (impulsion globale décalée par `offset`), 'z' (l'impulsion MONTE),
             'angle' (l'impulsion TOURNE, `spatial` = nb de lobes), 'radius'.
    beam   : dict(z0, height, power, alpha) -> rayon translucide piloté par head/tail.
    """
    mat = bpy.data.materials.new(name)
    mat.use_nodes = True
    nt = mat.node_tree
    nt.nodes.clear()
    out = nt.nodes.new("ShaderNodeOutputMaterial")
    em = nt.nodes.new("ShaderNodeEmission")
    em.inputs["Color"].default_value = (*color, 1.0)
    phase = _ctl(nt, "ph")
    charge = _ctl(nt, "charge")

    # --- coordonnées (espace objet = espace monde)
    tc = nt.nodes.new("ShaderNodeTexCoord")
    sep = nt.nodes.new("ShaderNodeSeparateXYZ")
    nt.links.new(tc.outputs["Object"], sep.inputs[0])
    X, Y, Z = sep.outputs["X"], sep.outputs["Y"], sep.outputs["Z"]
    c = None
    if mode == 'z':
        c = Z
    elif mode == 'angle':
        c = _math(nt, 'DIVIDE', _math(nt, 'ARCTAN2', Y, X), tau)
    elif mode == 'radius':
        comb = nt.nodes.new("ShaderNodeCombineXYZ")
        nt.links.new(X, comb.inputs[0])
        nt.links.new(Y, comb.inputs[1])
        vm = nt.nodes.new("ShaderNodeVectorMath")
        vm.operation = 'LENGTH'
        nt.links.new(comb.outputs[0], vm.inputs[0])
        c = vm.outputs["Value"]

    # --- intensité : base + respiration + impulsion, gonflée par la charge
    total = float(base)
    if breath:
        b = _math(nt, 'SINE', _math(nt, 'MULTIPLY', _math(nt, 'ADD', phase, breath_offset), tau))
        b = _math(nt, 'ADD', _math(nt, 'MULTIPLY', b, 0.5), 0.5)
        total = _math(nt, 'ADD', total, _math(nt, 'MULTIPLY', b, breath))
    if pulse:
        arg = _math(nt, 'MULTIPLY', phase, -float(direction))
        if c is not None:
            arg = _math(nt, 'ADD', arg, _math(nt, 'MULTIPLY', c, spatial))
        arg = _math(nt, 'ADD', arg, offset)
        s_ = _math(nt, 'SINE', _math(nt, 'MULTIPLY', arg, tau))
        s_ = _math(nt, 'ADD', _math(nt, 'MULTIPLY', s_, 0.5), 0.5)
        s_ = _math(nt, 'POWER', s_, sharp)
        total = _math(nt, 'ADD', total, _math(nt, 'MULTIPLY', s_, pulse))
    total = _math(nt, 'MULTIPLY', total, _math(nt, 'ADD', 1.0, _math(nt, 'MULTIPLY', charge, boost)))

    if beam:
        # visible seulement entre la queue et la tête du rayon
        head, tail = _ctl(nt, "head"), _ctl(nt, "tail")
        u = _math(nt, 'DIVIDE', _math(nt, 'SUBTRACT', Z, beam["z0"]), beam["height"])
        fade = _math(nt, 'POWER', _math(nt, 'SUBTRACT', 1.0, u, clamp=True), beam["power"])
        vis = _math(nt, 'MULTIPLY',
                    _math(nt, 'MULTIPLY', _math(nt, 'SUBTRACT', head, u), 25.0, clamp=True),
                    _math(nt, 'MULTIPLY', _math(nt, 'SUBTRACT', u, tail), 25.0, clamp=True))
        alpha = _math(nt, 'MULTIPLY', _math(nt, 'MULTIPLY', fade, vis), beam["alpha"], clamp=True)
        nt.links.new(total, em.inputs["Strength"])
        tr = nt.nodes.new("ShaderNodeBsdfTransparent")
        mix = nt.nodes.new("ShaderNodeMixShader")
        nt.links.new(alpha, mix.inputs[0])
        nt.links.new(tr.outputs[0], mix.inputs[1])
        nt.links.new(em.outputs[0], mix.inputs[2])
        nt.links.new(mix.outputs[0], out.inputs["Surface"])
        for attr, val in (("blend_method", 'BLEND'), ("surface_render_method", 'BLENDED'),
                          ("shadow_method", 'NONE')):
            try:
                setattr(mat, attr, val)
            except Exception:
                pass
        return mat

    # --- allumage / extinction du bas vers le haut + scintillement
    boot, drain, flick = _ctl(nt, "boot"), _ctl(nt, "drain"), _ctl(nt, "flick")
    zn = _math(nt, 'MULTIPLY', Z, 1.0 / LIT_TOP, clamp=True)

    def front(v):
        return _math(nt, 'MULTIPLY', _math(nt, 'SUBTRACT', _math(nt, 'MULTIPLY', v, 1.3), zn), 4.0, clamp=True)

    lit = _math(nt, 'MULTIPLY', front(boot), _math(nt, 'SUBTRACT', 1.0, front(drain)))
    strength = _math(nt, 'ADD', OFF_STANDBY,
                     _math(nt, 'MULTIPLY', _math(nt, 'MULTIPLY', lit, flick), total))
    nt.links.new(strength, em.inputs["Strength"])

    # verre sombre teinté (visible quand éteint) + émission
    glass = _principled(nt, tuple(k * 0.05 for k in color), 0.0, 0.12)
    add = nt.nodes.new("ShaderNodeAddShader")
    nt.links.new(glass, add.inputs[0])
    nt.links.new(em.outputs[0], add.inputs[1])
    nt.links.new(add.outputs[0], out.inputs["Surface"])
    return mat


# ======================================================================
# CONSTRUCTION DE L'ENTITÉ
# ======================================================================
COL_PROFILE = [(0.0, 0.92), (1.05, 0.92), (0.95, 1.06), (0.62, 1.35), (0.42, 1.90),
               (0.36, 2.70), (0.42, 3.20), (0.58, 3.50), (0.58, 3.60), (0.0, 3.60)]
LENS_TOP = 3.84


def col_r(z):
    pts = COL_PROFILE[1:-1]
    for (r0, z0), (r1, z1) in zip(pts, pts[1:]):
        if z0 <= z <= z1 and z1 > z0:
            return r0 + (r1 - r0) * (z - z0) / (z1 - z0)
    return pts[-1][0]


def build():
    th = THEMES[THEME]
    GLOW, CORE = th["glow"], th["core"]
    new_collection("SpaceCollector_7x7")
    make_controls()

    # ---------- matériaux
    # palette Factorio : acier bleu-gris, tôle claire, jaune/noir de sécurité
    STEEL_DARK = (0.060, 0.068, 0.078)
    STEEL_LIGHT = (0.300, 0.310, 0.310)
    YELLOW = (0.560, 0.330, 0.018)
    kw = dict(seam_w=SEAM_WIDTH, wear=WEAR, grime=GRIME)
    dark_box = industrial_material("Plate_Dark_Box", STEEL_DARK, mapping='box', panel=1.15, **kw)
    dark_cyl = industrial_material("Plate_Dark_Cyl", STEEL_DARK, mapping='cyl', panel=0.45, n_around=16, **kw)
    light_box = industrial_material("Plate_Light_Box", STEEL_LIGHT, mapping='box', panel=0.8, **kw)
    light_cyl = industrial_material("Plate_Light_Cyl", STEEL_LIGHT, mapping='cyl', panel=0.7, n_around=8, **kw)
    light_petal = industrial_material("Plate_Petal", STEEL_LIGHT, mapping='cyl', panel=0.75, n_around=24, **kw)
    light_pylon = industrial_material("Plate_Pylon", STEEL_LIGHT, mapping='cyl', panel=0.32, n_around=8, **kw)
    yellow = industrial_material("Paint_Yellow", YELLOW, rough=0.5, mapping='cyl', panel=1.0, n_around=4, **kw)
    hazard = industrial_material("Hazard_Stripes", YELLOW, rough=0.5, mapping='box', panel=2.0,
                                 stripe=dict(color=(0.012, 0.012, 0.012), k=2.2), **kw)
    bolt_mat = pbr("Bolt_Steel", (0.20, 0.20, 0.22), 0.9, 0.4)

    # Convention de timing (phase 0..1) : dalle (0.0-0.1) -> colonne -> rayon (0.8+)
    m_flow = glow_material("Glow_Flow", GLOW, base=0.5, breath=1.0, pulse=14,
                           mode='z', spatial=0.25, offset=0.15)
    m_band = glow_material("Glow_Band", GLOW, base=0.5, breath=1.0, pulse=10,
                           mode='angle', spatial=2, offset=0.25)
    m_edge = glow_material("Glow_Orbit", GLOW, base=0.4, pulse=12,
                           mode='angle', spatial=4, offset=0.25)
    m_lens = glow_material("Glow_Lens", CORE, base=2.0, breath=7.0, breath_offset=0.35, boost=2.5)
    m_focus = glow_material("Glow_Focus", CORE, base=0.8, breath=3.0, pulse=22, boost=1.5,
                            mode='z', spatial=0.25, offset=0.15)
    m_beam_core = glow_material("Beam_Core", CORE, base=3.0, breath=2.0, pulse=10,
                                mode='z', spatial=0.25, offset=0.15,
                                beam=dict(z0=LENS_TOP, height=BEAM_HEIGHT, power=1.3, alpha=0.95), boost=0.6)
    m_beam_halo = glow_material("Beam_Halo", GLOW, base=1.0, breath=1.5, pulse=3.0,
                                mode='z', spatial=0.25, offset=0.15,
                                beam=dict(z0=LENS_TOP, height=BEAM_HEIGHT, power=1.8, alpha=0.22), boost=0.6)

    # ---------- base 7x7 : socle + liseré lumineux + deuxième niveau
    prism("Plinth", chamfer_square(HALF, 0.9), 0.0, 0.30, dark_box, bevel=0.06)
    prism("Plinth_Hazard", chamfer_square(HALF + 0.02, 0.9), 0.0, 0.11, hazard, bevel=0.02)
    prism("Plinth_LightBand", chamfer_square(3.15, 0.8), 0.28, 0.38, m_band)
    prism("Tier2", chamfer_square(2.95, 0.7), 0.38, 0.62, light_box, bevel=0.05)
    flat_ring("Tier2_OrbitRing", 2.72, 0.62, 0.05, 0.03, m_edge)

    # ---------- dalle circulaire + anneaux de charge (impulsions vers le centre)
    lathe("Dais", [(0, 0.62), (2.6, 0.62), (2.6, 0.78), (2.35, 0.92), (0, 0.92)], dark_cyl, 96)
    for i, (r, p) in enumerate(zip((2.0, 1.55, 1.1), (0.0, 0.05, 0.10))):
        m = glow_material("Glow_DaisRing%d" % i, GLOW, base=0.5, breath=1.0, pulse=14,
                          mode='none', offset=p + 0.25)
        flat_ring("DaisRing_%d" % i, r, 0.915, 0.05, 0.03, m)

    # ---------- colonne centrale + lentille
    lathe("Column", COL_PROFILE, light_cyl, 64)
    lathe("Column_Collar", [(1.00, 0.92), (1.17, 0.92), (1.17, 1.00), (1.00, 1.00)], hazard, 64, closed=True)
    for i, z in enumerate((1.65, 2.10, 2.55, 3.00)):
        r = col_r(z)
        prof = [(r - 0.03, z - 0.03), (r + 0.012, z - 0.03), (r + 0.012, z + 0.03), (r - 0.03, z + 0.03)]
        lathe("ColumnGroove_%d" % i, prof, m_flow, 64, closed=True)
    lathe("Lens", [(0, 3.60), (0.46, 3.60), (0.46, 3.66), (0.30, 3.80), (0, LENS_TOP)], m_lens, 64)

    # ---------- anneaux de focalisation flottants (statiques, ne font que s'illuminer)
    for i, (R, z) in enumerate(((0.58, 4.15), (0.42, 4.50), (0.28, 4.85))):
        torus("FocusRing_%d" % i, R, z, 0.045, m_focus)

    # ---------- pétales
    n_petals = 8
    for k in range(n_petals):
        ang = tau * k / n_petals
        width = lambda t: 0.85 * (1 - t) + 0.20 * t
        thick = lambda t: 0.12 * (1 - t) + 0.05 * t
        loft("Petal_%d" % k, light_petal, ang, width, thick, lambda t: 0.0)
        sw = lambda t: 0.13 * (1 - 0.6 * t)
        loft("PetalGlowOut_%d" % k, m_flow, ang, sw, lambda t: 0.025,
             lambda t: thick(t) / 2 + 0.008)
        loft("PetalGlowIn_%d" % k, m_flow, ang, sw, lambda t: 0.025,
             lambda t: -(thick(t) / 2 + 0.008))

    # ---------- 4 pylônes d'angle avec gemmes flottantes (respiration décalée)
    idx = 0
    for sx in (-1, 1):
        for sy in (-1, 1):
            c = (2.75 * sx, 2.75 * sy)
            lathe("Pylon_%d" % idx,
                  [(0, 0.30), (0.40, 0.30), (0.40, 0.40), (0.26, 0.60),
                   (0.22, 1.00), (0.30, 1.12), (0, 1.12)], light_pylon, 48, center=c)
            lathe("PylonBase_%d" % idx, [(0.36, 0.30), (0.49, 0.30), (0.49, 0.42), (0.36, 0.42)],
                  hazard, 48, closed=True, center=c)
            mg = glow_material("Glow_Gem_%d" % idx, GLOW, base=0.6, breath=8.0,
                               breath_offset=0.35 + 0.25 * idx)
            lathe("Gem_%d" % idx, [(0, 1.28), (0.16, 1.46), (0, 1.64)], mg, 4,
                  rot=pi / 4, center=c)
            idx += 1

    # ---------- détails industriels : boulons + conduits jaunes avec brides
    if BOLTS:
        pts = []
        for s_ in (-1, 1):
            for k in range(-4, 5):
                pts.append((k * 0.6, s_ * 3.28, 0.30))
                pts.append((s_ * 3.28, k * 0.6, 0.30))
        hex_bolts("Plinth_Bolts", pts, 0.07, 0.05, bolt_mat)
        i_ = 0
        for sx in (-1, 1):
            for sy in (-1, 1):
                A = Vector((2.62 * sx, 2.62 * sy, 0.80))
                B = Vector((1.78 * sx, 1.78 * sy, 0.86))
                d_ = (B - A).normalized()
                tube("Conduit_%d" % i_, A, B, 0.07, yellow)
                for t_ in (0.28, 0.82):
                    P = A + (B - A) * t_
                    tube("ConduitFlange_%d_%d" % (i_, int(t_ * 100)), P - d_ * 0.05, P + d_ * 0.05,
                         0.115, dark_cyl)
                i_ += 1

    # ---------- rayon (noyau + halo), n'émet pas d'ombre
    z0, z1 = LENS_TOP, LENS_TOP + BEAM_HEIGHT
    lathe("Beam_Core", [(0, z0), (0.12, z0), (0.12, z1), (0, z1)], m_beam_core, 32, shadow=False)
    lathe("Beam_Halo", [(0, z0), (0.34, z0), (0.30, z1), (0, z1)], m_beam_halo, 32, shadow=False)

    # ---------- repère de l'empreinte 7x7 (non rendu)
    fp = bpy.data.objects.new("Footprint_7x7", None)
    fp.empty_display_type = 'CUBE'
    fp.empty_display_size = 1.0
    fp.scale = (3.5, 3.5, 0.01)
    fp.hide_render = True
    COLL.objects.link(fp)

    bake_timeline()


# ======================================================================
# SCÈNE / RENDU
# ======================================================================
def setup_scene():
    sc = bpy.context.scene
    sc.render.engine = 'CYCLES'
    sc.cycles.samples = RENDER_SAMPLES
    sc.cycles.use_denoising = True
    sc.render.film_transparent = True
    sc.render.image_settings.file_format = 'PNG'
    sc.render.image_settings.color_mode = 'RGBA'
    sc.render.fps = FPS
    sc.frame_start, sc.frame_end = 1, TOTAL_FRAMES
    sc.frame_set(STILL_FRAME)

    world = bpy.data.worlds.new("Space")
    world.use_nodes = True
    bg = world.node_tree.nodes["Background"]
    bg.inputs[0].default_value = (0.004, 0.005, 0.010, 1.0)
    sc.world = world

    # caméra orthographique : cadre le sol 7x7 + tout le rayon
    t = radians(CAMERA_TILT_DEG)
    z_top = LENS_TOP + BEAM_HEIGHT
    top = z_top * sin(t)
    bot = -HALF * cos(t)
    zc = ((top + bot) / 2) / sin(t)
    width_tiles, height_tiles = 10.0, (top - bot) + 1.0
    sc.render.resolution_x = int(width_tiles * PX_PER_TILE)
    sc.render.resolution_y = int(height_tiles * PX_PER_TILE)
    sc.render.resolution_percentage = 100

    cd = bpy.data.cameras.new("Cam")
    cd.type = 'ORTHO'
    cd.ortho_scale = width_tiles
    cd.sensor_fit = 'HORIZONTAL'
    cd.clip_end = 300
    cam = bpy.data.objects.new("Camera", cd)
    d = 80.0
    cam.location = (0, -d * sin(t), zc + d * cos(t))
    cam.rotation_euler = (t, 0, 0)
    bpy.context.scene.collection.objects.link(cam)
    sc.camera = cam

    # soleil en haut à gauche (ombres vers le bas-droite, comme Factorio)
    ld = bpy.data.lights.new("Sun", 'SUN')
    ld.energy = 3.5
    ld.angle = radians(3)
    sun = bpy.data.objects.new("Sun", ld)
    sun.rotation_euler = (radians(55), 0, radians(-40))
    bpy.context.scene.collection.objects.link(sun)


# ======================================================================
# MAIN
# ======================================================================
def with_suffix(name, suffix):
    base, ext = os.path.splitext(name)
    return base + suffix + ext


def render_frame(frame, path):
    sc = bpy.context.scene
    sc.frame_set(frame)
    sc.render.filepath = path
    bpy.ops.render.render(write_still=True)


def run(argv, arg):
    if CLEAN_SCENE or len(bpy.data.objects):
        clear_scene()
    build()
    if SETUP_RENDER:
        setup_scene()
    sc = bpy.context.scene

    save = arg("--save", BLEND_NAME)
    if save is None and SAVE_BLEND:
        save = BLEND_NAME
    if save:
        path = out_path(save)
        bpy.ops.wm.save_as_mainfile(filepath=path)
        print("Blend sauvegardé :", path)

    # --- image fixe (--render) ou machine éteinte (--off = image 1)
    still = arg("--render", RENDER_NAME)
    off = "--off" in argv
    if still or off:
        name = still or RENDER_NAME
        frame = int(arg("--frame", STILL_FRAME) or STILL_FRAME)
        if off:
            frame, name = 1, with_suffix(name, "_off")
        render_frame(frame, out_path(name))
        print("Image (frame %d) : %s" % (frame, sc.render.filepath))

    # --- animation : un dossier par phase, numérotation locale frame_0001...
    frames = arg("--frames", FRAMES_DIR)
    if frames:
        only = arg("--phase", None)
        for n, (pname, f0, f1) in enumerate(PHASES, 1):
            if only and int(only) != n:
                continue
            for k, f in enumerate(range(f0, f1 + 1), 1):
                render_frame(f, out_path(os.path.join(frames, pname, "frame_%04d" % k)))
            print("Phase %d (%s) : %d images -> %s" % (n, pname, f1 - f0 + 1,
                                                       os.path.join(OUT_DIR, frames, pname)))
    print("Space Collector 7x7 généré (thème : %s) -> %s" % (THEME, OUT_DIR))


def main():
    argv = sys.argv[sys.argv.index("--") + 1:] if "--" in sys.argv else []

    def arg(flag, default):
        """None si le flag est absent ; sinon sa valeur (ou `default` s'il est donné seul)."""
        if flag not in argv:
            return None
        k = argv.index(flag) + 1
        return argv[k] if k < len(argv) and not argv[k].startswith("--") else default

    run(argv, arg)


if __name__ == "__main__":
    main()
