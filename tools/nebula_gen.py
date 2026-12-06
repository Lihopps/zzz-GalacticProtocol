#!/usr/bin/env python3
"""
nebula_gen.py - Generateur procedural de nebuleuses pour star map (mod Factorio).

Dependances : numpy, pillow
    pip install numpy pillow

Exemples :
    # 6 fonds "entre systemes", palette hubble
    python nebula_gen.py --kind deep --palette hubble --count 6 --seed 100

    # fond de systeme pour un soleil rouge
    python nebula_gen.py --kind system --star red --seed 7

    # tout generer d'un coup (toutes palettes, deep + un system par etoile)
    python nebula_gen.py --batch --out ./graphics/nebulae

    # version tileable (se repete sans raccord)
    python nebula_gen.py --kind deep --palette dust --tileable

Sortie : PNG RGBA 2048x2048. Le noir est transparent (alpha = luminosite),
donc empilable sur ton image d'etoiles. --opaque pour un fond noir plein.
"""
import argparse
import colorsys
import os
import numpy as np
from PIL import Image

# --------------------------------------------------------------------------
# Palettes : 3 "gaz" (canaux de couleur) + une couleur de coeur chaud.
# Inspirees des images NASA/ESA/Hubble/JWST (palette narrowband, etc.)
# --------------------------------------------------------------------------
PALETTES = {
    # Nebuleuse d'emission type Orion : H-alpha rouge/rose + O-III bleu
    "orion":      [(1.00, 0.12, 0.28), (0.20, 0.42, 1.00), (1.00, 0.50, 0.25), (1.00, 0.85, 0.92)],
    # Palette Hubble SHO (Piliers de la Creation, Carina) : or + turquoise
    "hubble":     [(1.00, 0.55, 0.12), (0.15, 0.80, 0.72), (0.90, 0.28, 0.18), (1.00, 0.92, 0.70)],
    # Nebuleuse par reflexion (Pleiades) : bleus froids
    "reflection": [(0.22, 0.48, 1.00), (0.40, 0.80, 1.00), (0.15, 0.25, 0.80), (0.88, 0.96, 1.00)],
    # Nebuleuse planetaire (Helix, Anneau) : cyan + orange
    "planetary":  [(0.10, 0.90, 0.80), (1.00, 0.45, 0.15), (0.20, 0.50, 1.00), (1.00, 0.95, 0.85)],
    # Nuage de poussiere froid (Cheval, Aigle sombre) : ocres, bruns
    "dust":       [(0.55, 0.33, 0.18), (0.85, 0.55, 0.22), (0.32, 0.18, 0.14), (1.00, 0.80, 0.50)],
    # Reste de supernova (Crabe, Voiles) : filaments bleus + rouges
    "supernova":  [(0.30, 0.60, 1.00), (1.00, 0.28, 0.20), (0.90, 0.75, 0.45), (0.95, 0.95, 1.00)],
    # Exotique sci-fi : violet + or
    "exotic":     [(0.60, 0.18, 1.00), (1.00, 0.75, 0.18), (0.20, 0.30, 0.90), (1.00, 0.90, 1.00)],
    # Toxique / alien
    "toxic":      [(0.30, 1.00, 0.30), (0.10, 0.60, 0.55), (0.80, 0.90, 0.20), (0.95, 1.00, 0.80)],
}

STAR_COLORS = {
    "red":    (1.00, 0.33, 0.18),
    "orange": (1.00, 0.58, 0.22),
    "yellow": (1.00, 0.88, 0.45),
    "white":  (0.88, 0.94, 1.00),
    "blue":   (0.35, 0.58, 1.00),
}


def resolve_color(spec):
    """'red' / 'blue'... ou '#ff8800' -> tuple RGB 0..1."""
    if isinstance(spec, tuple):
        return spec
    spec = spec.strip().lower()
    if spec in STAR_COLORS:
        return STAR_COLORS[spec]
    h = spec.lstrip("#")
    if len(h) == 6:
        return tuple(int(h[i:i + 2], 16) / 255 for i in (0, 2, 4))
    raise ValueError(f"couleur inconnue : {spec} (nom {list(STAR_COLORS)} ou #rrggbb)")


def hex_of(rgb):
    return "%02x%02x%02x" % tuple(int(round(c * 255)) for c in rgb)


def star_palette(rgb):
    """Palette monochrome-ish autour de la couleur d'une etoile."""
    h, s, v = colorsys.rgb_to_hsv(*rgb)
    def shift(dh, ds=1.0, dv=1.0):
        return colorsys.hsv_to_rgb((h + dh) % 1.0, min(1, s * ds), min(1, v * dv))
    return [rgb, shift(0.05, 0.9, 0.9), shift(-0.07, 1.0, 0.6),
            tuple(min(1, c * 0.4 + 0.6) for c in rgb)]


# --------------------------------------------------------------------------
# Briques de bruit
# --------------------------------------------------------------------------
def norm01(a, lo=1, hi=99):
    p0, p1 = np.percentile(a, [lo, hi])
    return np.clip((a - p0) / (p1 - p0 + 1e-9), 0, 1).astype(np.float32)


def fbm(n, rng, beta=2.5, fmin=1.5):
    """Bruit fractal 1/f^beta par FFT. Naturellement periodique (tileable).
    beta grand = nuages doux ; beta petit = beaucoup de details fins.
    fmin = taille du plus gros motif (en cycles par image)."""
    white = rng.standard_normal((n, n)).astype(np.float32)
    F = np.fft.rfft2(white)
    fy = np.fft.fftfreq(n)[:, None] * n
    fx = np.fft.rfftfreq(n)[None, :] * n
    f = np.sqrt(fx * fx + fy * fy)
    f = np.maximum(f, fmin)
    amp = f ** (-beta / 2.0)
    amp[0, 0] = 0
    return norm01(np.fft.irfft2(F * amp, s=(n, n)).astype(np.float32))


def ridged(a):
    """Filaments : cretes nettes."""
    return (1.0 - np.abs(2.0 * a - 1.0)) ** 2


def sample_wrap(field, xs, ys):
    """Echantillonnage bilineaire avec repetition (wrap)."""
    n = field.shape[0]
    x0 = np.floor(xs).astype(np.int32)
    y0 = np.floor(ys).astype(np.int32)
    fx = (xs - x0).astype(np.float32)
    fy = (ys - y0).astype(np.float32)
    x0 %= n
    y0 %= n
    x1 = (x0 + 1) % n
    y1 = (y0 + 1) % n
    a = field[y0, x0] * (1 - fx) + field[y0, x1] * fx
    b = field[y1, x0] * (1 - fx) + field[y1, x1] * fx
    return a * (1 - fy) + b * fy


def blur(a, sigma):
    """Flou gaussien par FFT (periodique). Fonctionne en 2D ou 3D (n,n,c)."""
    if sigma <= 0:
        return a
    n = a.shape[0]
    fy = np.fft.fftfreq(n)[:, None]
    fx = np.fft.rfftfreq(n)[None, :]
    g = np.exp(-2 * (np.pi * sigma) ** 2 * (fx * fx + fy * fy)).astype(np.float32)
    if a.ndim == 2:
        return np.fft.irfft2(np.fft.rfft2(a) * g, s=(n, n)).astype(np.float32)
    return np.dstack([blur(a[..., i], sigma) for i in range(a.shape[2])])


def smoothstep(e0, e1, x):
    t = np.clip((x - e0) / (e1 - e0 + 1e-9), 0, 1)
    return t * t * (3 - 2 * t)


# --------------------------------------------------------------------------
# Generation
# --------------------------------------------------------------------------
def generate(n, seed, kind, palette, tileable=False, star="yellow",  # star: nom, #hex ou tuple RGB
             warp=0.16, coverage=0.5, detail=1.0, dust=0.55, stars=0):
    rng = np.random.default_rng(seed)
    deep = kind == "deep"

    # Palette
    cols = star_palette(resolve_color(star)) if (kind == "system" and palette == "star") \
        else PALETTES[palette]
    cA, cB, cC, cHot = [np.array(c, dtype=np.float32) for c in cols]

    # --- 1. Domain warping : on deforme les coordonnees avec du bruit ---
    yy, xx = np.mgrid[0:n, 0:n].astype(np.float32)
    wx1 = fbm(n, rng, 3.4, 1.2) - 0.5
    wy1 = fbm(n, rng, 3.4, 1.2) - 0.5
    s1 = warp * n
    X = xx + wx1 * s1 * 2
    Y = yy + wy1 * s1 * 2
    # 2e passe (deforme le deja-deforme => tourbillons, filaments)
    wx2 = sample_wrap(fbm(n, rng, 3.2, 2.0) - 0.5, X, Y)
    wy2 = sample_wrap(fbm(n, rng, 3.2, 2.0) - 0.5, X, Y)
    X = X + wx2 * s1 * 1.0
    Y = Y + wy2 * s1 * 1.0

    def W(field):
        return sample_wrap(field, X, Y)

    # --- 2. Forme : voile diffus + filaments brillants ---
    shape = W(fbm(n, rng, 3.4 if deep else 3.0, 1.5))
    fil = W(ridged(fbm(n, rng, 3.0, 2.0)))
    fine = W(fbm(n, rng, 2.8, 3.0))
    dens = norm01(blur(0.70 * shape + 0.30 * fil + 0.10 * detail * fine, n / 700))

    # Masque de bord (irregulier) pour que l'image fonde dans le noir
    if not tileable:
        u = (xx / n - 0.5) * 2
        v = (yy / n - 0.5) * 2
        r = (np.abs(u) ** 3 + np.abs(v) ** 3) ** (1 / 3)
        r = r * (0.78 + 0.5 * fbm(n, rng, 3.4, 1.5))
        edge = 1.0 - smoothstep(0.50, 1.00, r)
    else:
        edge = 1.0

    thr = 1.0 - coverage
    haze = smoothstep(thr - 0.35, thr + 0.25, dens) * edge          # voile doux
    core = smoothstep(thr, thr + 0.45, dens) * edge                  # zones denses
    bright = 0.35 * haze ** 1.5 + 1.0 * core ** 1.8 * (0.45 + 0.7 * blur(fil, n / 500))

    # --- 3. Couleurs : degrade entre deux gaz + 3e gaz sur les filaments ---
    t = smoothstep(0.30, 0.70, W(fbm(n, rng, 3.4, 1.5)))
    t = t[..., None]
    col = cA * (1 - t) + cB * t
    tc = (smoothstep(0.45, 0.9, fil) * W(fbm(n, rng, 3.0, 1.5)))[..., None]
    col = col * (1 - 0.65 * tc) + cC * 0.65 * tc
    light = col * bright[..., None]

    # --- 4. Poches lumineuses (gaz chauffe par des etoiles) ---
    glow = np.zeros((n, n), np.float32)
    n_pockets = int(rng.integers(2, 5)) if deep else int(rng.integers(1, 3))
    for _ in range(n_pockets):
        cx, cy = rng.uniform(0.2, 0.8, 2) * n
        rad = rng.uniform(0.05, 0.14) * n
        d2 = (xx - cx) ** 2 + (yy - cy) ** 2
        glow += np.exp(-d2 / (2 * rad * rad)) * rng.uniform(0.5, 1.0)
    if not deep:
        fx0, fy0 = rng.uniform(0.35, 0.65, 2) * n
        rad = rng.uniform(0.10, 0.18) * n
        d2 = (xx - fx0) ** 2 + (yy - fy0) ** 2
        glow += 1.6 * np.exp(-d2 / (2 * rad * rad))
    glow = glow * (0.15 + 1.0 * haze) * edge
    light += (glow[..., None] ** 1.4) * cHot * (0.5 if deep else 0.85)

    # --- 5. Filaments sombres de poussiere (soustraient la lumiere) ---
    lanes = W(ridged(fbm(n, rng, 2.7, 2.5)))
    lanes = blur(smoothstep(0.35, 0.85, lanes) * W(fbm(n, rng, 3.0, 2.0)), n / 400)
    light *= (1.0 - dust * lanes)[..., None]

    # --- 5b. Bloom : halo diffus autour des zones lumineuses ---
    light = light + 0.45 * blur(light, n / 45) + 0.25 * blur(light, n / 18)
    light = blur(light, n / 1500)

    # --- 6. Exposition / tone-mapping ---
    exposure = 1.3 if deep else 1.8
    light = 1.0 - np.exp(-light * exposure)
    # leger gamma pour garder des noirs profonds
    light = np.clip(light, 0, 1) ** 1.12

    # --- 7. Quelques etoiles discretes (optionnel) ---
    if stars > 0:
        for _ in range(stars):
            sx, sy = int(rng.integers(0, n)), int(rng.integers(0, n))
            b = rng.uniform(0.4, 1.0)
            tint = np.clip(0.8 + 0.2 * rng.random(3), 0, 1)
            for dy in (-1, 0, 1):
                for dx in (-1, 0, 1):
                    k = 1.0 if (dx == 0 and dy == 0) else 0.35
                    px, py = (sx + dx) % n, (sy + dy) % n
                    light[py, px] = np.maximum(light[py, px], b * k * tint)

    # Fond "profond" : attenue globalement
    if deep:
        light *= 0.85

    return np.clip(light, 0, 1)


def to_image(light, opaque=False, alpha_gain=1.0):
    """light (n,n,3) additif -> RGBA. Alpha = luminosite max, RGB non premultiplie."""
    if opaque:
        return Image.fromarray((light * 255 + 0.5).astype(np.uint8), "RGB")
    a = np.clip(light.max(axis=2) * alpha_gain, 0, 1)
    rgb = light / np.maximum(a[..., None], 1e-4)
    rgb = np.clip(rgb, 0, 1)
    out = np.dstack([rgb, a])
    return Image.fromarray((out * 255 + 0.5).astype(np.uint8), "RGBA")


def save(light, path, opaque):
    to_image(light, opaque).save(path, optimize=True)
    print("ecrit", path)


# --------------------------------------------------------------------------
def main():
    p = argparse.ArgumentParser(description="Generateur de nebuleuses (Factorio)")
    p.add_argument("--kind", choices=["deep", "system"], default="deep",
                   help="deep = entre systemes (diffus) ; system = fond de systeme (focal, colore par l'etoile)")
    p.add_argument("--palette", default=None,
                   help=f"{', '.join(PALETTES)} ou 'star' (kind=system)")
    p.add_argument("--star", default="yellow",
                   help="couleur de l'etoile : red/orange/yellow/white/blue ou #rrggbb (kind=system)")
    p.add_argument("--vary", choices=["none", "cycle", "hue", "random"], default="none",
                   help="kind=system : fait varier la couleur d'une image a l'autre. "
                        "cycle = parcourt --colors ; hue = teintes reparties sur tout le cercle chromatique ; "
                        "random = teinte aleatoire")
    p.add_argument("--colors", default=None,
                   help="liste pour --vary cycle, ex: red,orange,#ffaa00,blue (defaut : toutes les etoiles)")
    p.add_argument("--hue-range", default="0,1",
                   help="plage de teintes pour --vary hue/random, ex: 0,0.15 (rouge->jaune) ; defaut 0,1")
    p.add_argument("--sat", type=float, default=0.75, help="saturation pour --vary hue/random (0-1)")
    p.add_argument("--size", type=int, default=2048)
    p.add_argument("--seed", type=int, default=1)
    p.add_argument("--count", type=int, default=1, help="nombre de variantes (seed, seed+1, ...)")
    p.add_argument("--out", default=".")
    p.add_argument("--tileable", action="store_true", help="image qui se repete sans raccord")
    p.add_argument("--opaque", action="store_true", help="fond noir plein au lieu d'alpha")
    p.add_argument("--warp", type=float, default=0.16, help="intensite des tourbillons (0.05-0.3)")
    p.add_argument("--coverage", type=float, default=0.5, help="part de l'image couverte de gaz (0.2-0.8)")
    p.add_argument("--detail", type=float, default=1.0)
    p.add_argument("--dust", type=float, default=0.55, help="filaments sombres (0-1)")
    p.add_argument("--stars", type=int, default=0, help="nb d'etoiles ponctuelles ajoutees")
    p.add_argument("--batch", action="store_true", help="genere un lot complet de fonds")
    a = p.parse_args()
    os.makedirs(a.out, exist_ok=True)

    jobs = []
    if a.batch:
        s = a.seed
        for pal in PALETTES:
            for k in range(2):
                jobs.append(("deep", pal, "yellow", s)); s += 1
        for st in STAR_COLORS:
            for k in range(2):
                jobs.append(("system", "star", st, s)); s += 1
    else:
        pal = a.palette or ("star" if a.kind == "system" else "hubble")
        colors = [a.star] * a.count
        if a.kind == "system" and a.vary != "none":
            pal = "star"
            h0, h1 = (float(x) for x in a.hue_range.split(","))
            crng = np.random.default_rng(a.seed + 99991)
            if a.vary == "cycle":
                lst = [c.strip() for c in a.colors.split(",")] if a.colors else list(STAR_COLORS)
                colors = [lst[i % len(lst)] for i in range(a.count)]
            elif a.vary == "hue":
                # teintes equidistantes dans la plage (plage 0,1 => sans doublon rouge/rouge)
                end = h1 if (h1 - h0) < 1 else h1 - (h1 - h0) / max(a.count, 1)
                hs = np.linspace(h0, end, a.count)
                colors = [colorsys.hsv_to_rgb(h % 1.0, a.sat, 1.0) for h in hs]
            else:
                colors = [colorsys.hsv_to_rgb(crng.uniform(h0, h1) % 1.0,
                                              crng.uniform(a.sat * 0.7, min(1, a.sat * 1.2)), 1.0)
                          for _ in range(a.count)]
        for i in range(a.count):
            jobs.append((a.kind, pal, colors[i], a.seed + i))

    for kind, pal, st, seed in jobs:
        light = generate(a.size, seed, kind, pal, a.tileable, st,
                         a.warp, a.coverage, a.detail, a.dust, a.stars)
        tag = f"star_{hex_of(resolve_color(st))}" if pal == "star" else pal
        save(light, os.path.join(a.out, f"nebula_{kind}_{tag}_{seed}.png"), a.opaque)


if __name__ == "__main__":
    main()
