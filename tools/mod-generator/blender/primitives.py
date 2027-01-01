"""Primitives 3D en bmesh. Chaque fonction prend un dict de params et renvoie un bmesh.

Convention : objet centré sur l'origine, axe Z = axe de l'objet, taille ~1 unité
(rayon 0.5, hauteur 1). La spec applique ensuite scale / rot / pos.
"""
import math

import bmesh
from mathutils import Vector, noise

TAU = math.tau


def _finish(bm):
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces[:])
    return bm


def box(p):
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    return bm


def cylinder(p):
    bm = bmesh.new()
    bmesh.ops.create_cone(bm, cap_ends=True, cap_tris=False,
                          segments=int(p.get("segments", 32)),
                          radius1=0.5, radius2=0.5, depth=1.0)
    return bm


def cone(p):
    bm = bmesh.new()
    bmesh.ops.create_cone(bm, cap_ends=True, cap_tris=False,
                          segments=int(p.get("segments", 32)),
                          radius1=0.5, radius2=float(p.get("tip_radius", 0.0)), depth=1.0)
    return bm


def sphere(p):
    bm = bmesh.new()
    seg = int(p.get("segments", 32))
    bmesh.ops.create_uvsphere(bm, u_segments=seg, v_segments=max(6, seg // 2), radius=0.5)
    return bm


def _sweep(bm, centers, radials, tangents, r, sides, closed):
    """Balaye un cercle de rayon r le long d'un chemin (frames radial/tangent fournis)."""
    rings = []
    for c, rad, tan in zip(centers, radials, tangents):
        b = tan.cross(rad).normalized()
        ring = []
        for k in range(sides):
            a = TAU * k / sides
            ring.append(bm.verts.new(c + r * (math.cos(a) * rad + math.sin(a) * b)))
        rings.append(ring)
    n = len(rings)
    for i in range(n if closed else n - 1):
        r0, r1 = rings[i], rings[(i + 1) % n]
        for k in range(sides):
            k2 = (k + 1) % sides
            bm.faces.new((r0[k], r0[k2], r1[k2], r1[k]))
    if not closed:
        bm.faces.new(rings[0][::-1])
        bm.faces.new(rings[-1])
    return bm


def torus(p):
    """Anneau dans le plan XY. params: minor (rayon du tube, def. 0.12)."""
    bm = bmesh.new()
    minor = float(p.get("minor", 0.12))
    major = 0.5 - minor
    n = int(p.get("segments", 48))
    centers, radials, tangents = [], [], []
    for i in range(n):
        t = TAU * i / n
        rad = Vector((math.cos(t), math.sin(t), 0.0))
        centers.append(rad * major)
        radials.append(rad)
        tangents.append(Vector((-math.sin(t), math.cos(t), 0.0)))
    _sweep(bm, centers, radials, tangents, minor, int(p.get("sides", 16)), True)
    return _finish(bm)


def coil(p):
    """Ressort / bobine hélicoïdale. params: turns (6), wire (0.05)."""
    bm = bmesh.new()
    turns = float(p.get("turns", 6))
    wire = float(p.get("wire", 0.05))
    radius = 0.5 - wire
    height = 1.0 - 2 * wire
    steps = max(8, int(turns * 24))
    pitch = height / (TAU * turns)
    centers, radials, tangents = [], [], []
    for i in range(steps + 1):
        t = TAU * turns * i / steps
        rad = Vector((math.cos(t), math.sin(t), 0.0))
        centers.append(Vector((radius * rad.x, radius * rad.y, -height / 2 + pitch * t)))
        radials.append(rad)
        tangents.append(Vector((-radius * math.sin(t), radius * math.cos(t), pitch)).normalized())
    _sweep(bm, centers, radials, tangents, wire, 10, False)
    return _finish(bm)


def gear(p):
    """Engrenage. params: teeth (12), root (rayon de fond, 0.42), hole (rayon du trou, 0 = plein)."""
    bm = bmesh.new()
    n = int(p.get("teeth", 12))
    r_tip = 0.5
    r_root = float(p.get("root", 0.42))
    hole = float(p.get("hole", 0.0))
    pitch = TAU / n
    prof = []
    for i in range(n):
        a0 = i * pitch
        for frac, r in ((0.0, r_root), (0.12, r_tip), (0.38, r_tip), (0.50, r_root), (0.75, r_root)):
            a = a0 + frac * pitch
            prof.append((r * math.cos(a), r * math.sin(a)))
    m = len(prof)
    top = [bm.verts.new((x, y, 0.5)) for x, y in prof]
    bot = [bm.verts.new((x, y, -0.5)) for x, y in prof]
    for i in range(m):
        j = (i + 1) % m
        bm.faces.new((top[i], bot[i], bot[j], top[j]))
    if hole > 0:
        itop, ibot = [], []
        for x, y in prof:
            r = math.hypot(x, y)
            itop.append(bm.verts.new((x / r * hole, y / r * hole, 0.5)))
            ibot.append(bm.verts.new((x / r * hole, y / r * hole, -0.5)))
        for i in range(m):
            j = (i + 1) % m
            bm.faces.new((top[i], top[j], itop[j], itop[i]))
            bm.faces.new((bot[j], bot[i], ibot[i], ibot[j]))
            bm.faces.new((itop[j], ibot[j], ibot[i], itop[i]))
    else:
        bm.faces.new(top)
        bm.faces.new(bot[::-1])
    return _finish(bm)


def pipe(p):
    """Tube creux. params: inner (rayon intérieur, 0.35), segments (32)."""
    bm = bmesh.new()
    seg = int(p.get("segments", 32))
    ro, ri = 0.5, float(p.get("inner", 0.35))
    to, bo, ti, bi = [], [], [], []
    for k in range(seg):
        a = TAU * k / seg
        c, s = math.cos(a), math.sin(a)
        to.append(bm.verts.new((ro * c, ro * s, 0.5)))
        bo.append(bm.verts.new((ro * c, ro * s, -0.5)))
        ti.append(bm.verts.new((ri * c, ri * s, 0.5)))
        bi.append(bm.verts.new((ri * c, ri * s, -0.5)))
    for k in range(seg):
        j = (k + 1) % seg
        bm.faces.new((to[k], to[j], bo[j], bo[k]))
        bm.faces.new((ti[j], ti[k], bi[k], bi[j]))
        bm.faces.new((to[k], ti[k], ti[j], to[j]))
        bm.faces.new((bo[j], bi[j], bi[k], bo[k]))
    return _finish(bm)


def rock(p):
    """Rocher irrégulier. params: seed (1), amp (0.30), freq (2.2), subdiv (2)."""
    bm = bmesh.new()
    bmesh.ops.create_icosphere(bm, subdivisions=int(p.get("subdiv", 2)), radius=0.5)
    seed = float(p.get("seed", 1))
    amp = float(p.get("amp", 0.30))
    freq = float(p.get("freq", 2.2))
    off = Vector((seed * 17.3, seed * 7.9, seed * 3.1))
    for v in bm.verts:
        d = v.co.normalized()
        n = noise.noise(d * freq + off) + 0.5 * noise.noise(d * freq * 2.3 + off * 1.7)
        v.co = d * 0.5 * (1.0 + amp * n)
    return _finish(bm)


def crystal(p):
    """Prisme à pointe(s). params: sides (6), tip (0.3), bottom_tip (0 = fond plat), taper (1.0)."""
    bm = bmesh.new()
    sides = int(p.get("sides", 6))
    tip = float(p.get("tip", 0.3))
    btip = float(p.get("bottom_tip", 0.0))
    taper = float(p.get("taper", 1.0))
    R = 0.5
    z_top, z_bot = 0.5 - tip, -0.5 + btip
    top, bot = [], []
    for k in range(sides):
        a = TAU * k / sides
        c, s = math.cos(a), math.sin(a)
        top.append(bm.verts.new((R * taper * c, R * taper * s, z_top)))
        bot.append(bm.verts.new((R * c, R * s, z_bot)))
    apex = bm.verts.new((0, 0, 0.5))
    bapex = bm.verts.new((0, 0, -0.5)) if btip > 0 else None
    for k in range(sides):
        j = (k + 1) % sides
        bm.faces.new((bot[k], bot[j], top[j], top[k]))
        bm.faces.new((top[k], top[j], apex))
        if bapex:
            bm.faces.new((bot[j], bot[k], bapex))
    if not bapex:
        bm.faces.new(bot[::-1])
    return _finish(bm)


# ----------------------------------------------------------------- formes avancées
def _lathe(bm, profile, seg):
    """Révolution d'un profil [(r, z), ...] autour de Z. r ~ 0 => point sur l'axe."""
    rings, last = [], None
    for r, z in profile:
        if last is not None and abs(r - last[0]) < 1e-6 and abs(z - last[1]) < 1e-6:
            continue
        last = (r, z)
        if abs(r) < 1e-6:
            rings.append([bm.verts.new((0.0, 0.0, z))])
        else:
            rings.append([bm.verts.new((r * math.cos(TAU * k / seg), r * math.sin(TAU * k / seg), z))
                          for k in range(seg)])
    for a, b in zip(rings, rings[1:]):
        if len(a) == 1 and len(b) == 1:
            continue
        for k in range(seg):
            k2 = (k + 1) % seg
            if len(a) == 1:
                bm.faces.new((a[0], b[k], b[k2]))
            elif len(b) == 1:
                bm.faces.new((a[k], a[k2], b[0]))
            else:
                bm.faces.new((a[k], a[k2], b[k2], b[k]))
    # un profil en boucle fermée duplique son premier anneau : on soude
    bmesh.ops.remove_doubles(bm, verts=bm.verts[:], dist=1e-5)
    return _finish(bm)


def dome(p):
    """Demi-sphère : base plate en z=0, sommet en z=0.5."""
    bm = bmesh.new()
    prof = [(0.0, 0.0)] + [(0.5 * math.cos(a), 0.5 * math.sin(a))
                           for a in (math.pi / 2 * i / 8 for i in range(9))]
    return _lathe(bm, prof, int(p.get("segments", 32)))


def capsule(p):
    """Cylindre à extrémités arrondies, hauteur totale 1. params: cap (0.25) hauteur des calottes."""
    bm = bmesh.new()
    c = min(max(float(p.get("cap", 0.25)), 0.01), 0.5)
    prof = []
    for i in range(9):
        a = -math.pi / 2 + i * math.pi / 16
        prof.append((0.5 * math.cos(a), -0.5 + c + c * math.sin(a)))
    for i in range(9):
        a = i * math.pi / 16
        prof.append((0.5 * math.cos(a), 0.5 - c + c * math.sin(a)))
    return _lathe(bm, prof, int(p.get("segments", 32)))


def lathe(p):
    """Révolution d'un profil. params: profile [[r, z], ...] (r dans [0, 0.5], z dans [-0.5, 0.5]), segments."""
    bm = bmesh.new()
    return _lathe(bm, [tuple(q) for q in p["profile"]], int(p.get("segments", 32)))


def frustum(p):
    """Boîte qui se resserre vers +Z. params: top [sx, sy] (0.6, 0.6)."""
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    top = p.get("top", [0.6, 0.6])
    tx, ty = (top, top) if isinstance(top, (int, float)) else top
    for v in bm.verts:
        if v.co.z > 0:
            v.co.x *= tx
            v.co.y *= ty
    return _finish(bm)


def _clean2d(pts):
    out = []
    for x, y in pts:
        if not out or abs(x - out[-1][0]) > 1e-6 or abs(y - out[-1][1]) > 1e-6:
            out.append((float(x), float(y)))
    if len(out) > 1 and abs(out[0][0] - out[-1][0]) < 1e-6 and abs(out[0][1] - out[-1][1]) < 1e-6:
        out.pop()
    return out


def _prism(bm, pts, mk):
    """Extrude un polygone 2D ; mk(u, v, t) -> (x, y, z), t = -0.5 / +0.5."""
    pts = _clean2d(pts)
    if len(pts) < 3:
        raise ValueError("polygone à moins de 3 points distincts")
    a = [bm.verts.new(mk(u, v, -0.5)) for u, v in pts]
    b = [bm.verts.new(mk(u, v, 0.5)) for u, v in pts]
    n = len(pts)
    for i in range(n):
        j = (i + 1) % n
        bm.faces.new((a[i], a[j], b[j], b[i]))
    bm.faces.new(a[::-1])
    bm.faces.new(b)
    return _finish(bm)


def wedge(p):
    """Prisme à profil triangulaire (rampe) dans le plan XZ, épaisseur selon Y. params: top (0) => trapèze si > 0."""
    tp = float(p.get("top", 0.0))
    pts = [(-0.5, -0.5), (0.5, -0.5), (-0.5 + tp, 0.5)]
    if tp > 0:
        pts.append((-0.5, 0.5))
    return _prism(bmesh.new(), pts, lambda u, v, t: (u, t, v))


def extrude(p):
    """Polygone plat [[x, y], ...] extrudé selon Z (le scale Z règle l'épaisseur)."""
    return _prism(bmesh.new(), p["points"], lambda u, v, t: (u, v, t))


def arc(p):
    """Tuyau coudé : portion d'anneau dans le plan XY, de +X vers +Y. params: angle (90), minor (0.1)."""
    bm = bmesh.new()
    minor = float(p.get("minor", 0.1))
    major = 0.5 - minor
    angle = math.radians(float(p.get("angle", 90)))
    n = max(6, int(math.degrees(angle) / 5))
    centers, radials, tangents = [], [], []
    for i in range(n + 1):
        t = angle * i / n
        rad = Vector((math.cos(t), math.sin(t), 0.0))
        centers.append(rad * major)
        radials.append(rad)
        tangents.append(Vector((-math.sin(t), math.cos(t), 0.0)))
    _sweep(bm, centers, radials, tangents, minor, int(p.get("sides", 12)), False)
    return _finish(bm)


def _catmull(points, closed, per=8):
    P = [Vector(q) for q in points]
    n = len(P)

    def get(i):
        if closed:
            return P[i % n]
        if i < 0:
            return 2 * P[0] - P[1]
        if i >= n:
            return 2 * P[-1] - P[-2]
        return P[i]

    out = []
    for i in range(n if closed else n - 1):
        p0, p1, p2, p3 = get(i - 1), get(i), get(i + 1), get(i + 2)
        for s in range(per):
            t = s / per
            t2, t3 = t * t, t * t * t
            out.append(0.5 * ((2 * p1) + (p2 - p0) * t + (2 * p0 - 5 * p1 + 4 * p2 - p3) * t2
                              + (3 * p1 - p0 - 3 * p2 + p3) * t3))
    if not closed:
        out.append(P[-1].copy())
    return out


def path(p):
    """Tube lisse (Catmull-Rom) passant par des points. params: points [[x,y,z],...], radius (0.05), closed."""
    bm = bmesh.new()
    closed = bool(p.get("closed", False))
    pts = _catmull(p["points"], closed)
    n = len(pts)
    tangents = []
    for i in range(n):
        d = (pts[(i + 1) % n] - pts[i - 1]) if closed else (pts[min(i + 1, n - 1)] - pts[max(i - 1, 0)])
        tangents.append(d.normalized())
    ref = Vector((0, 0, 1)) if abs(tangents[0].z) < 0.9 else Vector((1, 0, 0))
    rad = (ref - tangents[0] * ref.dot(tangents[0])).normalized()
    radials = [rad]
    for t in tangents[1:]:                       # transport parallèle : pas de torsion brutale
        nxt = rad - t * rad.dot(t)
        rad = nxt.normalized() if nxt.length > 1e-6 else rad
        radials.append(rad)
    _sweep(bm, pts, radials, tangents, float(p.get("radius", 0.05)), int(p.get("sides", 8)), closed)
    return _finish(bm)


BUILDERS = {
    "box": box, "plate": box, "cylinder": cylinder, "sphere": sphere,
    "cone": cone, "torus": torus, "gear": gear, "pipe": pipe,
    "rock": rock, "coil": coil, "crystal": crystal,
    "dome": dome, "capsule": capsule, "frustum": frustum, "wedge": wedge,
    "arc": arc, "lathe": lathe, "extrude": extrude, "path": path,
}
