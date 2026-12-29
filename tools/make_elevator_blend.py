"""
Orbital Elevator - génération du fichier .blend  (Blender 3.6 -> 4.x)   v2

Usage :
    blender -b --python make_elevator_blend.py -- --out orbital_elevator.blend

1 unité Blender = 1 mètre = 1 tuile Factorio.  Empreinte : 13 x 13.
Le script construit le modèle, la caméra, les lumières et les réglages de rendu,
puis sauvegarde le .blend.  Il ne lance AUCUN rendu.

Axes : +X = droite, +Y = nord (haut de l'écran), +Z = haut.  La caméra regarde du sud.
"""
import math
import os
import sys

import bpy

# =============================================================================
# PARAMÈTRES  (tout ce qui est modifiable est ici)
# =============================================================================
FOOT        = 13.0          # empreinte en tuiles
R_FOOT      = FOOT / 2
PED_TOP     = 0.9           # hauteur du dessus du socle
TOP_Z       = 10.0          # hauteur du haut de la colonne
HEAD_Z      = TOP_Z + 0.4   # point le plus haut (pour le cadrage)
COLLARS     = (6.6, 8.3)    # hauteur des deux colliers
HOLE_R      = 1.2           # rayon du trou au sommet
HOLE_DEPTH  = 3.6           # profondeur du puits
PAINT_WEAR  = False         # True = peinture écaillée (bruit), False = jaune uni

# entonnoir (contreforts) : profil r(t), z(t) avec t de 0 (bas) à 1 (haut)
F_R0, F_R1, F_Z0, F_Z1, F_P = 5.6, 2.45, PED_TOP, 6.0, 2.2
DIAG = (45, 135, 225, 315)  # angles des 4 contreforts / piliers
F_HALF = 26.0               # demi-largeur angulaire d'un contrefort (degrés)

# rendu / caméra
PX_PER_TILE   = 128         # 128 px par tuile -> sprite à scale = 0.25 dans Factorio
CAM_PITCH_DEG = 60.0        # angle depuis la verticale (60 = vue "Factorio" classique)
RENDER_MARGIN = 1.0         # marge (en tuiles) autour du modèle
SAMPLES       = 256
KEY_DIR       = (0.55, 0.25, -0.80)   # direction de la lumière principale (vers où elle va)

# =============================================================================
# MATHS (python pur)
# =============================================================================
def v_add(a, b): return (a[0] + b[0], a[1] + b[1], a[2] + b[2])
def v_sub(a, b): return (a[0] - b[0], a[1] - b[1], a[2] - b[2])
def v_mul(a, k): return (a[0] * k, a[1] * k, a[2] * k)
def v_dot(a, b): return a[0] * b[0] + a[1] * b[1] + a[2] * b[2]
def v_cross(a, b):
    return (a[1] * b[2] - a[2] * b[1], a[2] * b[0] - a[0] * b[2], a[0] * b[1] - a[1] * b[0])
def v_len(a): return math.sqrt(v_dot(a, a))
def v_norm(a):
    l = v_len(a)
    return (0.0, 0.0, 1.0) if l < 1e-9 else (a[0] / l, a[1] / l, a[2] / l)


def pol(r, deg, z=0.0):
    a = math.radians(deg)
    return (r * math.cos(a), r * math.sin(a), z)


def rotate(v, rx, ry, rz):
    x, y, z = v
    c, s = math.cos(rx), math.sin(rx); y, z = y * c - z * s, y * s + z * c
    c, s = math.cos(ry), math.sin(ry); x, z = x * c + z * s, -x * s + z * c
    c, s = math.cos(rz), math.sin(rz); x, y = x * c - y * s, x * s + y * c
    return (x, y, z)


# =============================================================================
# GÉOMÉTRIE (renvoie (verts, faces))
# =============================================================================
def lathe(profile, seg=48, a0=0.0, a1=360.0, loop=False):
    """Révolution d'un profil [(r, z), ...] autour de Z.  r ~ 0 -> point sur l'axe.
    Normales : sortantes si le profil monte (z croissant) ou, pour une forme fermée,
    si on la parcourt dans le sens trigonométrique dans le plan (r, z)."""
    full = abs((a1 - a0) - 360.0) < 1e-6
    cols = seg if full else seg + 1
    verts, idx = [], {}
    for j, (r, z) in enumerate(profile):
        if r < 1e-6:
            verts.append((0.0, 0.0, z))
            for i in range(cols):
                idx[(i, j)] = len(verts) - 1
        else:
            for i in range(cols):
                a = math.radians(a0 + (a1 - a0) * i / seg)
                verts.append((r * math.cos(a), r * math.sin(a), z))
                idx[(i, j)] = len(verts) - 1
    faces = []
    n = len(profile)
    nj = n if loop else n - 1
    for i in range(seg):
        i2 = (i + 1) % seg if full else i + 1
        for j in range(nj):
            j2 = (j + 1) % n
            f = [idx[(i, j)], idx[(i2, j)], idx[(i2, j2)], idx[(i, j2)]]
            g = []
            for v in f:
                if not g or g[-1] != v:
                    g.append(v)
            if len(g) > 1 and g[0] == g[-1]:
                g.pop()
            if len(g) >= 3 and len(set(g)) == len(g):
                faces.append(tuple(g))
    return verts, faces


def cylinder_geo(r, h, seg=32, r2=None, z0=0.0):
    r2 = r if r2 is None else r2
    return lathe([(0, z0), (r, z0), (r2, z0 + h), (0, z0 + h)], seg)


def dome_tank_geo(r, h, seg=32):
    return lathe([(0, 0), (r, 0), (r, h), (r * 0.92, h + 0.08), (r * 0.65, h + 0.2),
                  (r * 0.3, h + 0.26), (0, h + 0.27)], seg)


def box_geo(sx, sy, sz, z0=0.0):
    x, y, z1 = sx / 2, sy / 2, z0 + sz
    v = [(-x, -y, z0), (x, -y, z0), (x, y, z0), (-x, y, z0),
         (-x, -y, z1), (x, -y, z1), (x, y, z1), (-x, y, z1)]
    f = [(0, 3, 2, 1), (4, 5, 6, 7), (0, 1, 5, 4), (1, 2, 6, 5), (2, 3, 7, 6), (3, 0, 4, 7)]
    return v, f


def circle_profile(R, a, n=12, z=0.0):
    return [(R + a * math.cos(2 * math.pi * k / n), z + a * math.sin(2 * math.pi * k / n))
            for k in range(n)]


def place(geo, loc=(0, 0, 0), rx=0.0, ry=0.0, rz=0.0):
    """Applique rotation (degrés, ordre XYZ) puis translation à une géométrie."""
    v, f = geo
    rx, ry, rz = math.radians(rx), math.radians(ry), math.radians(rz)
    return [v_add(rotate(p, rx, ry, rz), loc) for p in v], f


def merge(geos):
    V, F = [], []
    for v, f in geos:
        o = len(V)
        V += list(v)
        F += [tuple(i + o for i in fc) for fc in f]
    return V, F


def catmull(points, per=8):
    pts = [points[0]] + list(points) + [points[-1]]
    out = []
    for i in range(1, len(pts) - 2):
        p0, p1, p2, p3 = pts[i - 1], pts[i], pts[i + 1], pts[i + 2]
        for k in range(per):
            t = k / per
            t2, t3 = t * t, t * t * t
            out.append(tuple(
                0.5 * ((2 * p1[c]) + (-p0[c] + p2[c]) * t
                       + (2 * p0[c] - 5 * p1[c] + 4 * p2[c] - p3[c]) * t2
                       + (-p0[c] + 3 * p1[c] - 3 * p2[c] + p3[c]) * t3) for c in range(3)))
    out.append(tuple(points[-1]))
    return out


def sweep(points, radius, seg=10, smooth=True, rib=None, caps=True, per=8):
    """Tube le long d'un chemin lissé.  rib = (période, amplitude) pour les flexibles annelés."""
    path = catmull(points, per) if (smooth and len(points) > 2) else [tuple(p) for p in points]
    n = len(path)
    T = [v_norm(v_sub(path[min(i + 1, n - 1)], path[max(i - 1, 0)])) for i in range(n)]
    L = [0.0]
    for i in range(1, n):
        L.append(L[-1] + v_len(v_sub(path[i], path[i - 1])))
    ax = (1.0, 0.0, 0.0) if abs(T[0][0]) < 0.9 else (0.0, 1.0, 0.0)
    N = v_norm(v_cross(ax, T[0]))
    verts, faces = [], []
    for i in range(n):
        N = v_norm(v_sub(N, v_mul(T[i], v_dot(N, T[i]))))
        B = v_cross(T[i], N)
        r = radius(L[i] / max(L[-1], 1e-9)) if callable(radius) else radius
        if rib:
            r *= 1.0 + rib[1] * math.cos(2 * math.pi * L[i] / rib[0])
        for k in range(seg):
            ph = 2 * math.pi * k / seg
            verts.append(v_add(path[i], v_add(v_mul(N, r * math.cos(ph)), v_mul(B, r * math.sin(ph)))))
    for i in range(n - 1):
        for k in range(seg):
            k2 = (k + 1) % seg
            faces.append((i * seg + k, i * seg + k2, (i + 1) * seg + k2, (i + 1) * seg + k))
    if caps:
        verts.append(path[0]); c0 = len(verts) - 1
        verts.append(path[-1]); c1 = len(verts) - 1
        for k in range(seg):
            k2 = (k + 1) % seg
            faces.append((c0, k2, k))
            faces.append((c1, (n - 1) * seg + k, (n - 1) * seg + k2))
    return verts, faces


def pipe_geo(pts, r, seg=10, clamp_every=1.0, clamp_r=1.38, flanges=True, rib=None, per=8):
    """Tuyau + colliers de serrage régulièrement espacés + brides aux extrémités."""
    smooth = len(pts) > 2
    path = catmull(pts, per) if smooth else [tuple(p) for p in pts]
    geos = [sweep(pts, r, seg, smooth=smooth, rib=rib, per=per)]
    if clamp_every:
        acc, nxt = 0.0, clamp_every * 0.5
        for i in range(1, len(path)):
            sl = v_len(v_sub(path[i], path[i - 1]))
            if sl < 1e-9:
                continue
            t = v_norm(v_sub(path[i], path[i - 1]))
            while acc + sl >= nxt:
                p = v_add(path[i - 1], v_mul(t, nxt - acc))
                geos.append(sweep([v_sub(p, v_mul(t, 0.05)), v_add(p, v_mul(t, 0.05))],
                                  r * clamp_r, 12, smooth=False))
                nxt += clamp_every
            acc += sl
    if flanges:
        for p, q in ((path[0], path[1]), (path[-1], path[-2])):
            d = v_norm(v_sub(q, p))
            geos.append(sweep([p, v_add(p, v_mul(d, 0.09))], r * 1.55, 14, smooth=False))
    return merge(geos)


# ---- profil de l'entonnoir ---------------------------------------------------------
def fun_r(t): return F_R1 + (F_R0 - F_R1) * (1.0 - t) ** F_P
def fun_z(t): return F_Z0 + (F_Z1 - F_Z0) * t


def fun_rz(t, off=0.0):
    """(r, z) d'un point de la surface extérieure de l'entonnoir, décalé de `off` selon la normale."""
    dt = 1e-3
    t0, t1 = max(t - dt, 0.0), min(t + dt, 1.0)
    dr = (fun_r(t1) - fun_r(t0)) / (t1 - t0)
    dz = (fun_z(t1) - fun_z(t0)) / (t1 - t0)
    l = math.hypot(dr, dz)
    return fun_r(t) + off * dz / l, fun_z(t) - off * dr / l


def fun_pt(deg, t, off=0.0):
    r, z = fun_rz(t, off)
    return pol(r, deg, z)


# =============================================================================
# MATÉRIAUX
# =============================================================================
MAT_COLOR = {}


def set_in(node, names, value):
    if isinstance(names, str):
        names = [names]
    for nm in names:
        sock = node.inputs.get(nm)
        if sock is not None:
            sock.default_value = value
            return True
    return False


def add_wear(nt, bsdf, color, chip):
    tc = nt.nodes.new("ShaderNodeTexCoord")
    noise = nt.nodes.new("ShaderNodeTexNoise")
    noise.inputs["Scale"].default_value = 7.0
    noise.inputs["Detail"].default_value = 10.0
    ramp = nt.nodes.new("ShaderNodeValToRGB")
    ramp.color_ramp.elements[0].position = 0.54
    ramp.color_ramp.elements[1].position = 0.60
    mix = nt.nodes.new("ShaderNodeMixRGB")
    mix.inputs["Color1"].default_value = (*color, 1.0)
    mix.inputs["Color2"].default_value = (*chip, 1.0)
    nt.links.new(tc.outputs["Object"], noise.inputs["Vector"])
    nt.links.new(noise.outputs["Fac"], ramp.inputs["Fac"])
    nt.links.new(ramp.outputs["Color"], mix.inputs["Fac"])
    nt.links.new(mix.outputs["Color"], bsdf.inputs["Base Color"])


def make_mat(name, color, metal=0.0, rough=0.5, emit=None, strength=0.0, wear=None):
    mat = bpy.data.materials.new(name)
    mat.use_nodes = True
    MAT_COLOR[name] = emit if emit else color
    nt = mat.node_tree
    bsdf = nt.nodes.get("Principled BSDF")
    set_in(bsdf, "Base Color", (*color, 1.0))
    set_in(bsdf, "Metallic", metal)
    set_in(bsdf, "Roughness", rough)
    if emit:
        set_in(bsdf, ["Emission Color", "Emission"], (*emit, 1.0))
        set_in(bsdf, "Emission Strength", strength)
    if wear and PAINT_WEAR:
        try:
            add_wear(nt, bsdf, color, wear)
        except Exception as exc:
            print("wear node skipped:", exc)
    mat.diffuse_color = (*color, 1.0)
    return mat


# =============================================================================
# OUTILS SCÈNE
# =============================================================================
def new_collection(scene, name):
    c = bpy.data.collections.new(name)
    scene.collection.children.link(c)
    return c


def add_obj(name, geo, coll, mat=None, loc=(0, 0, 0), rot=(0, 0, 0), scale=(1, 1, 1),
            smooth=True, bevel=0.0, solidify=0.0):
    verts, faces = geo
    me = bpy.data.meshes.new(name)
    me.from_pydata(verts, [], faces)
    me.update()
    me.validate()
    if smooth:
        for p in me.polygons:
            p.use_smooth = True
    ob = bpy.data.objects.new(name, me)
    coll.objects.link(ob)
    ob.location = loc
    ob.rotation_euler = [math.radians(a) for a in rot]
    ob.scale = scale
    if mat is not None:
        me.materials.append(mat)
    if solidify:
        m = ob.modifiers.new("Epaisseur", 'SOLIDIFY')
        m.thickness = solidify
        m.offset = -1
        m.use_even_offset = True
    if bevel:
        m = ob.modifiers.new("Chanfrein", 'BEVEL')
        m.width = bevel
        m.segments = 2
        m.limit_method = 'ANGLE'
        m.angle_limit = math.radians(35)
    if smooth:
        m = ob.modifiers.new("Aretes", 'EDGE_SPLIT')
        m.split_angle = math.radians(35)
    return ob


def tube(name, p0, p1, r, coll, mat, seg=20, r1=None):
    rad = (lambda s: r + (r1 - r) * s) if r1 is not None else r
    return add_obj(name, sweep([p0, p1], rad, seg=seg, smooth=False), coll, mat)


# =============================================================================
# MODÈLE
# =============================================================================
def build_model(coll, M):
    Y, D, ST, RU, HO = M["yellow"], M["dark"], M["steel"], M["rust"], M["hose"]
    LA, VO, AM = M["lamp"], M["void"], M["amber"]
    z = PED_TOP

    # ---- 1. socle ------------------------------------------------------------------------
    add_obj("Socle_jupe", lathe([(0, 0), (6.5, 0), (6.5, 0.32), (0, 0.32)], 64), coll, D)
    add_obj("Socle_corps",
            lathe([(0, 0.32), (6.42, 0.32), (6.42, 0.58), (6.1, z), (0, z)], 64), coll, Y, bevel=0.03)
    add_obj("Socle_rail", lathe(circle_profile(6.3, 0.12, 10, 0.6), 64, loop=True), coll, D)
    add_obj("Base_colonne_1",
            lathe([(0, z), (3.1, z), (3.1, z + 0.22), (2.85, z + 0.38), (0, z + 0.38)], 48), coll, Y, bevel=0.03)
    add_obj("Base_colonne_2",
            lathe([(0, z + 0.38), (2.6, z + 0.38), (2.6, z + 0.6), (0, z + 0.6)], 48), coll, D, bevel=0.03)

    # ---- 2. entonnoir : 4 contreforts + brides + plaques --------------------------------------------
    N = 20
    prof = [(fun_r(i / (N - 1)), fun_z(i / (N - 1))) for i in range(N)]
    for k, ang in enumerate(DIAG):
        add_obj("Entonnoir_%d" % k, lathe(prof, 14, ang - F_HALF, ang + F_HALF), coll, Y,
                solidify=0.4, bevel=0.02)
        for s in (-1, 1):                                  # brides de rive
            pts = [fun_pt(ang + F_HALF * s, i / 10, 0.03) for i in range(11)]
            add_obj("Bride_%d_%d" % (k, s), sweep(pts, 0.11, 8), coll, D)
        for bi, (t0, t1) in enumerate(((0.12, 0.2), (0.4, 0.48), (0.68, 0.76), (0.9, 0.97))):
            bp = [fun_rz(t0 + (t1 - t0) * i / 4, 0.06) for i in range(5)]
            add_obj("Plaque_%d_%d" % (k, bi), lathe(bp, 8, ang - F_HALF + 1.5, ang + F_HALF - 1.5), coll, D,
                    solidify=0.07)

    # ---- 3. colonne ---------------------------------------------------------------------------------------
    zf = TOP_Z - HOLE_DEPTH
    add_obj("Noyau", cylinder_geo(1.55, zf - PED_TOP, 40, z0=PED_TOP), coll, D)
    add_obj("Tube_exterieur", lathe([(1.55, zf), (1.55, TOP_Z), (HOLE_R, TOP_Z)], 40), coll, D, bevel=0.03)
    add_obj("Puits_paroi", lathe([(HOLE_R, TOP_Z), (HOLE_R, zf + 0.02), (0, zf + 0.02)], 40), coll, VO)
    add_obj("Puits_liseré", lathe([(HOLE_R - 0.015, TOP_Z - 0.55), (HOLE_R - 0.015, TOP_Z - 0.65)], 40), coll, AM)
    add_obj("Puits_fond_lueur",
            lathe([(0.9, zf + 0.03), (0.6, zf + 0.03)], 32), coll, AM)
    rim = [place(box_geo(0.12, 0.1, 0.04), pol(1.38, k * 18, TOP_Z), rz=k * 18) for k in range(20)]
    add_obj("Bord_voyants", merge(rim), coll, LA, smooth=False)

    cab_d, cab_s = [], []
    for k in range(16):
        g = place(cylinder_geo(0.10, 7.3 - 0.0, 8, z0=2.2), pol(1.72, k * 22.5))
        (cab_s if k % 2 else cab_d).append(g)
    add_obj("Cables_A", merge(cab_d), coll, D)
    add_obj("Cables_B", merge(cab_s), coll, ST)
    for i, zc in enumerate((3.0, 4.3, 5.6)):               # brides de câbles
        add_obj("Bride_cables_%d" % i, lathe([(1.55, zc), (1.9, zc), (1.9, zc + 0.14), (1.55, zc + 0.14)], 40,
                                             loop=True), coll, D, bevel=0.02)

    wins, bal, ribs = [], [], []
    for k, ang in enumerate(DIAG):
        a = math.radians(ang)
        cx, cy = 1.95 * math.cos(a), 1.95 * math.sin(a)
        add_obj("Pilier_%d" % k, box_geo(1.0, 1.0, TOP_Z - PED_TOP, z0=PED_TOP), coll, Y,
                loc=(cx, cy, 0), rot=(0, 0, ang), smooth=False, bevel=0.05)
        add_obj("Pilier_chapeau_%d" % k, box_geo(1.2, 1.2, 0.2, z0=TOP_Z), coll, Y,
                loc=(cx, cy, 0), rot=(0, 0, ang), smooth=False, bevel=0.04)
        bal.append(place(box_geo(0.16, 0.16, 0.1, z0=TOP_Z + 0.2), (cx, cy, 0), rz=ang))
        for side in (-1, 1):                               # fenêtres sur les faces latérales
            ta = ang + 90 * side
            fx, fy = cx + 0.5 * math.cos(math.radians(ta)), cy + 0.5 * math.sin(math.radians(ta))
            for w in range(8):
                zz = 1.9 + 1.1 * w
                if zz + 0.6 > TOP_Z - 0.3 or any(zc - 0.9 < zz < zc + 0.35 for zc in COLLARS):
                    continue
                wins.append(place(box_geo(0.1, 0.5, 0.6), (fx, fy, zz), rz=ta))
        for s in (-0.22, 0.22):                            # nervures sur la face radiale (au-dessus de l'entonnoir)
            rx_ = cx + 0.5 * math.cos(a) + s * -math.sin(a)
            ry_ = cy + 0.5 * math.sin(a) + s * math.cos(a)
            ribs.append(place(box_geo(0.1, 0.1, 3.5), (rx_, ry_, 6.15), rz=ang))
    add_obj("Fenetres", merge(wins), coll, D, smooth=False)
    add_obj("Balises", merge(bal), coll, LA, smooth=False)
    add_obj("Nervures", merge(ribs), coll, D, smooth=False)

    for zc, name in zip(COLLARS, ("Collier_bas", "Collier_haut")):
        add_obj(name, lathe([(2.35, -0.22), (2.8, -0.22), (2.8, 0.22), (2.35, 0.22)], 64, loop=True),
                coll, D, loc=(0, 0, zc), bevel=0.06)
        br = [place(box_geo(0.5, 0.3, 0.26), pol(2.3, k * 45, zc - 0.13), rz=k * 45) for k in range(8)]
        add_obj(name + "_pattes", merge(br), coll, Y, smooth=False)
        bolts = [place(cylinder_geo(0.065, 0.06, 8), pol(2.58, k * 15, zc + 0.22)) for k in range(24)]
        add_obj(name + "_boulons", merge(bolts), coll, ST)

    # ---- 4. radiateurs (remplacent les arcs colorés) ---------------------------------------------------
    for c in (0, 180):
        sp = 12.5
        fins = [place(box_geo(1.25, 0.08, 1.15), pol(4.25, c - sp + 2 * sp * j / 8, z + 0.25),
                      rz=c - sp + 2 * sp * j / 8) for j in range(9)]
        add_obj("Radiateur_ailettes_%d" % c, merge(fins), coll, D, smooth=False)
        add_obj("Radiateur_base_%d" % c,
                lathe([(3.6, z), (5.0, z), (5.0, z + 0.25), (3.6, z + 0.25)], 12, c - sp - 3, c + sp + 3,
                      loop=True), coll, Y, bevel=0.02)
        for s in (-1, 1):
            add_obj("Radiateur_cadre_%d_%d" % (c, s), box_geo(1.5, 0.12, 1.4), coll, Y,
                    loc=pol(4.3, c + s * (sp + 2.5), z + 0.25), rot=(0, 0, c + s * (sp + 2.5)),
                    smooth=False, bevel=0.03)
        for rr in (3.75, 4.85):                           # collecteurs haut
            pts = [pol(rr, c - sp + 2 * sp * j / 6, z + 1.55) for j in range(7)]
            add_obj("Collecteur_%d_%d" % (c, int(rr * 10)), pipe_geo(pts, 0.12, 8, 1.0, per=4), coll, ST)

    # ---- 5. tuyaux collés à la structure ----------------------------------------------------------------------
    # 5a. le long des contreforts (2 par contrefort, de part et d'autre de l'axe)
    for k, ang in enumerate(DIAG):
        for s in (-1, 1):
            a = ang + 12 * s
            pts = [fun_pt(a, t, 0.17) for t in (0.95, 0.78, 0.6, 0.42, 0.25, 0.1, 0.0)]
            pts.append(pol(F_R0 + 0.55, a, PED_TOP + 0.14))
            add_obj("Tuyau_contrefort_%d_%d" % (k, s), pipe_geo(pts, 0.115, 10, 0.85), coll, ST if s < 0 else RU)
    # 5b. montants verticaux le long du noyau, entre les piliers (relient radiateurs / baies à la colonne)
    for th in (0, 90, 180, 270):
        if th in (0, 180):
            start = [pol(3.75, th, z + 1.55), pol(2.9, th, z + 1.65)]
        else:
            start = [pol(3.9, th, z + 0.14), pol(3.3, th, z + 0.16)]
        pts = start + [pol(2.45, th, 1.85), pol(2.0, th, 2.1), pol(2.0, th, 3.2), pol(2.0, th, 9.35)]
        add_obj("Montant_%d" % th, pipe_geo(pts, 0.13, 10, 0.9), coll, ST)
    # 5c. flexibles annelés posés sur l'axe de chaque contrefort
    for k, ang in enumerate(DIAG):
        pts = [fun_pt(ang, t, 0.26) for t in (0.93, 0.78, 0.62, 0.46, 0.32, 0.2)]
        add_obj("Flexible_%d" % k, pipe_geo(pts, 0.2, 14, 0, flanges=True, rib=(0.4, 0.13), per=10), coll, HO)

    # ---- 6. turbine (contrefort avant-gauche) et évent (avant-droit) --------------------------------------------
    t0, t1 = pol(3.9, 225, 2.2), pol(6.0, 225, 1.75)
    tube("Turbine_corps", t0, t1, 0.95, coll, Y, 28, r1=1.05)
    d = v_norm(v_sub(t1, t0))
    tube("Turbine_carter", t1, v_add(t1, v_mul(d, 0.18)), 0.86, coll, D, 28)
    tube("Turbine_moyeu", v_add(t1, v_mul(d, 0.18)), v_add(t1, v_mul(d, 0.3)), 0.26, coll, ST, 16)
    blades = [place(box_geo(0.04, 0.62, 0.1), v_add(t1, v_mul(d, 0.22)), rx=k * 36, ry=12, rz=225)
              for k in range(10)]
    add_obj("Turbine_pales", merge(blades), coll, ST, smooth=False)

    add_obj("Event", box_geo(1.9, 1.3, 1.0), coll, Y, loc=pol(5.0, 315, z), rot=(0, 0, 315),
            smooth=False, bevel=0.04)
    slats = [place(box_geo(0.05, 1.0, 0.07), pol(5.97, 315, z + 0.18 + s * 0.12), rz=315) for s in range(6)]
    add_obj("Event_lamelles", merge(slats), coll, D, smooth=False)

    # ---- 7. avant : baies ; arrière : local technique ---------------------------------------------------------------
    for k, x in enumerate((-0.75, 0.6)):
        add_obj("Baie_%d" % k, box_geo(1.1, 0.8, 1.45), coll, Y, loc=(x, -4.5, z), smooth=False, bevel=0.04)
        add_obj("Baie_grille_%d" % k, box_geo(0.8, 0.06, 0.3), coll, D, loc=(x, -4.93, z + 0.2), smooth=False)
        add_obj("Baie_voyant_%d" % k, box_geo(0.14, 0.06, 0.14), coll, LA, loc=(x, -4.93, z + 1.05), smooth=False)
    add_obj("Local_1", box_geo(2.4, 1.0, 1.0), coll, Y, loc=(0, 5.0, z), smooth=False, bevel=0.04)
    add_obj("Local_2", box_geo(1.5, 0.8, 0.7), coll, Y, loc=(-0.3, 5.0, z + 1.0), smooth=False, bevel=0.04)
    add_obj("Local_grille", box_geo(1.0, 0.06, 0.4), coll, D, loc=(0.4, 4.47, z + 0.3), smooth=False)
    for k, x in enumerate((0.8, 1.2)):
        add_obj("Cheminee_%d" % k, cylinder_geo(0.17, 1.7, 14, z0=z), coll, D, loc=(x, 5.25, 0), bevel=0.02)
        add_obj("Cheminee_bague_%d" % k, cylinder_geo(0.23, 0.1, 14, z0=z + 1.6), coll, ST, loc=(x, 5.25, 0))

    # ---- 8. modules de coin (hors du disque, dans les 13x13) ---------------------------------------------
    for (sx, sy, name) in ((-1, 1, "BG"), (1, 1, "BD"), (-1, -1, "FG"), (1, -1, "FD")):
        cx, cy = 5.6 * sx, 5.6 * sy
        add_obj("Coin_%s" % name, box_geo(1.8, 1.8, 0.45), coll, Y, loc=(cx, cy, 0), smooth=False, bevel=0.04)
        add_obj("Coin_%s_plaque" % name, box_geo(1.5, 1.5, 0.04, z0=0.45), coll, D, loc=(cx, cy, 0), smooth=False)
        ang = math.degrees(math.atan2(-cy, -cx))
        for off in (-0.3, 0.3):                                 # tuyaux vers le socle, au ras du sol
            pe = pol(6.3, math.degrees(math.atan2(cy, cx)) + off * 4, 0.55)
            ps = (cx * 0.8 - sy * off, cy * 0.8 + sx * off, 0.6)
            add_obj("Coin_%s_tuyau_%d" % (name, int(off * 10)),
                    pipe_geo([ps, pe], 0.11, 10, 0.5), coll, ST)
    cx, cy = -5.6, 5.6                                          # BG : deux cuves + antenne
    add_obj("Cuve_BG1", dome_tank_geo(0.55, 1.7), coll, D, loc=(cx - 0.35, cy + 0.3, 0.45), bevel=0.03)
    add_obj("Cuve_BG2", dome_tank_geo(0.45, 1.2), coll, D, loc=(cx + 0.35, cy - 0.35, 0.45), bevel=0.03)
    add_obj("Antenne_BG", cylinder_geo(0.035, 3.4, 6, z0=0.45), coll, D, loc=(cx - 0.7, cy - 0.5, 0))
    cx, cy = 5.6, 5.6                                           # BD : parabole + cuve rouille + antennes
    tube("Cuve_BD", (cx - 0.7, cy - 0.2, 1.05), (cx + 0.5, cy - 0.2, 1.05), 0.55, coll, RU, 24)
    add_obj("Parabole_mat", cylinder_geo(0.09, 1.7, 12, z0=0.45), coll, D, loc=(cx, cy + 0.45, 0))
    add_obj("Parabole", lathe([(0.05, 0), (0.4, 0.06), (0.8, 0.26), (0.85, 0.3)], 32), coll, ST,
            loc=(cx, cy + 0.45, 2.25), rot=(-25, 0, 30), solidify=0.04)
    add_obj("Antenne_BD1", cylinder_geo(0.035, 3.0, 6, z0=0.45), coll, D, loc=(cx + 0.7, cy - 0.6, 0))
    add_obj("Antenne_BD2", cylinder_geo(0.035, 2.4, 6, z0=0.45), coll, D, loc=(cx + 0.55, cy - 0.3, 0))
    cx, cy = -5.6, -5.6                                         # FG : boîte de jonction + cuve
    add_obj("Jonction_FG", box_geo(1.0, 0.8, 0.9), coll, Y, loc=(cx, cy + 0.2, 0.45), smooth=False, bevel=0.04)
    add_obj("Cuve_FG", cylinder_geo(0.4, 1.1, 20, z0=0.45), coll, RU, loc=(cx + 0.4, cy - 0.35, 0), bevel=0.03)
    cx, cy = 5.6, -5.6                                          # FD : bloc ventilé
    add_obj("Bloc_FD", box_geo(1.2, 0.9, 1.1), coll, Y, loc=(cx, cy, 0.45), smooth=False, bevel=0.04)
    gr = [place(box_geo(0.9, 0.05, 0.07), (cx, cy - 0.47, 0.6 + s * 0.15)) for s in range(5)]
    add_obj("Bloc_FD_grille", merge(gr), coll, D, smooth=False)


# =============================================================================
# CAMÉRA / LUMIÈRES / RENDU
# =============================================================================
def aim_euler(d):
    d = v_norm(d)
    s = math.sqrt(d[0] ** 2 + d[1] ** 2)
    alpha = math.acos(max(-1.0, min(1.0, -d[2])))
    beta = math.atan2(-d[0], d[1]) if s > 1e-9 else 0.0
    return (alpha, 0.0, beta)


def setup_render(scene, rig):
    a = math.radians(CAM_PITCH_DEG)
    s_min = -(R_FOOT * math.cos(a)) - RENDER_MARGIN
    s_max = HEAD_Z * math.sin(a) + 2.2 * math.cos(a) + RENDER_MARGIN
    res_x = int(round((FOOT + 2 * RENDER_MARGIN) * PX_PER_TILE))
    res_y = int(math.ceil((s_max - s_min) * PX_PER_TILE / 2.0) * 2)
    c = (s_min + s_max) / 2.0

    scene.unit_settings.system = 'METRIC'
    scene.unit_settings.scale_length = 1.0

    cam = bpy.data.cameras.new("CameraFactorio")
    cam.type = 'ORTHO'
    cam.ortho_scale = res_x / PX_PER_TILE
    cam.sensor_fit = 'HORIZONTAL'
    cam.clip_start, cam.clip_end = 1.0, 400.0
    co = bpy.data.objects.new("CameraFactorio", cam)
    rig.objects.link(co)
    fwd = (0.0, math.sin(a), -math.cos(a))
    up = (0.0, math.cos(a), math.sin(a))
    co.location = v_sub(v_mul(up, c), v_mul(fwd, 100.0))
    co.rotation_euler = (a, 0.0, 0.0)
    scene.camera = co

    sun = bpy.data.lights.new("Soleil", 'SUN')
    sun.energy, sun.angle, sun.color = 4.5, math.radians(4), (1.0, 0.95, 0.88)
    so = bpy.data.objects.new("Soleil", sun)
    rig.objects.link(so)
    so.location = (-30, -20, 40)
    so.rotation_euler = aim_euler(KEY_DIR)

    fill = bpy.data.lights.new("Remplissage", 'AREA')
    fill.energy, fill.size, fill.color = 1500.0, 20.0, (0.75, 0.82, 1.0)
    fo = bpy.data.objects.new("Remplissage", fill)
    rig.objects.link(fo)
    fo.location = (25, -35, 25)
    fo.rotation_euler = aim_euler((-25, 35, -25))

    world = bpy.data.worlds.new("Monde")
    world.use_nodes = True
    bg = world.node_tree.nodes.get("Background")
    if bg is not None:
        bg.inputs[0].default_value = (0.55, 0.6, 0.7, 1.0)
        bg.inputs[1].default_value = 0.45
    scene.world = world

    r = scene.render
    r.engine = 'CYCLES'
    scene.cycles.device = 'CPU'
    scene.cycles.samples = SAMPLES
    scene.cycles.use_denoising = True
    r.film_transparent = True
    r.resolution_x, r.resolution_y, r.resolution_percentage = res_x, res_y, 100
    r.image_settings.file_format = 'PNG'
    r.image_settings.color_mode = 'RGBA'
    r.image_settings.color_depth = '8'
    r.filepath = "//render/elevator_"
    scene.view_settings.view_transform = 'Standard'
    scene.frame_start = scene.frame_end = scene.frame_current = 1

    info = {
        "res": (res_x, res_y),
        "px_per_tile": PX_PER_TILE,
        "factorio_scale": 32.0 / PX_PER_TILE,
        "factorio_shift_tiles": (0.0, round(-c, 4)),
    }
    scene["factorio_info"] = str(info)
    return info


def build_guides(coll):
    verts, edges = [], []
    for k in range(int(FOOT) + 1):
        v = -R_FOOT + k
        verts += [(v, -R_FOOT, 0.01), (v, R_FOOT, 0.01), (-R_FOOT, v, 0.01), (R_FOOT, v, 0.01)]
    for i in range(0, len(verts), 2):
        edges.append((i, i + 1))
    me = bpy.data.meshes.new("Guide_13x13")
    me.from_pydata(verts, edges, [])
    me.update()
    ob = bpy.data.objects.new("Guide_13x13", me)
    coll.objects.link(ob)
    ob.display_type = 'WIRE'


# =============================================================================
def main():
    argv = sys.argv[sys.argv.index("--") + 1:] if "--" in sys.argv else []
    out = os.path.join(os.path.dirname(os.path.abspath(__file__)), "orbital_elevator.blend")
    if "--out" in argv:
        out = argv[argv.index("--out") + 1]

    bpy.ops.wm.read_factory_settings(use_empty=True)
    scene = bpy.context.scene
    scene.name = "Elevator"

    c_model = new_collection(scene, "Elevator")
    c_rig = new_collection(scene, "Rig_rendu")
    c_guides = new_collection(scene, "Guides")
    c_guides.hide_render = True

    M = {
        "yellow": make_mat("Jaune_peinture", (0.80, 0.52, 0.05), 0.2, 0.5, wear=(0.10, 0.09, 0.08)),
        "dark": make_mat("Acier_sombre", (0.04, 0.045, 0.05), 0.9, 0.4),
        "steel": make_mat("Acier_tuyau", (0.20, 0.21, 0.23), 1.0, 0.32),
        "rust": make_mat("Rouille", (0.30, 0.12, 0.06), 0.7, 0.6, wear=(0.11, 0.07, 0.04)),
        "hose": make_mat("Flexible", (0.42, 0.13, 0.06), 0.0, 0.55),
        "void": make_mat("Vide", (0.0, 0.0, 0.0), 0.0, 1.0),
        "amber": make_mat("Liseré_ambre", (0.3, 0.12, 0.02), 0.0, 0.3, emit=(1.0, 0.55, 0.15), strength=4.0),
        "lamp": make_mat("Lampe", (1.0, 0.9, 0.7), 0.0, 0.3, emit=(1.0, 0.9, 0.7), strength=8.0),
    }

    build_model(c_model, M)
    build_guides(c_guides)
    info = setup_render(scene, c_rig)

    os.makedirs(os.path.dirname(os.path.abspath(out)), exist_ok=True)
    bpy.ops.wm.save_as_mainfile(filepath=out)
    print("=" * 60)
    print("Fichier :", out)
    print("Résolution :", info["res"], "-", info["px_per_tile"], "px / tuile")
    print("Factorio : scale =", info["factorio_scale"], " shift =", info["factorio_shift_tiles"])
    print("Rendu : blender -b %s -f 1" % out)
    print("=" * 60)


if __name__ == "__main__":
    main()
