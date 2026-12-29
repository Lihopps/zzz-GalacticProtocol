#!/usr/bin/env python3
"""
make_remote_icon_color.py -- icône d'objet EN COULEUR de la remote de ciblage orbital.

Format de l'icône vanilla  artillery-targeting-remote.png :
  120x64 = niveau 64 + mipmaps 32, 16, 8 empilés horizontalement (icon_size = 64, mipmap_count = 4)

Même dessin que la version monochrome (canon-satellite, faisceau, réticule ouvert en haut),
rendu en couleur : réticule rouge vif (comme le vanilla), canon jaune industriel, laiton,
panneaux solaires bleus.

Usage : python3 make_remote_icon_color.py [--out orbital-targeting-remote.png]   (pip install pillow numpy scipy)
"""
import argparse
import math

import numpy as np
from PIL import Image, ImageDraw
from scipy import ndimage as ndi

S = 8                       # sur-échantillonnage
N = 64 * S
K, OX, OY = 1.1, 1.2, 0.8   # grille de dessin 56 px -> icône 64 px (échelle + décalage)

yy, xx = np.mgrid[0:N, 0:N]
X, Y = (xx + 0.5) / S, (yy + 0.5) / S          # coordonnées en pixels de l'icône 64


def tx(x):
    return (K * x + OX) * S


def ty(y):
    return (K * y + OY) * S


def bx(x0, y0, x1, y1):
    return [tx(x0), ty(y0), tx(x1), ty(y1)]


def make_mask(fn):
    m = Image.new("L", (N, N), 0)
    fn(ImageDraw.Draw(m))
    return np.asarray(m, dtype=np.float32) / 255.0


def lerp(a, b, t):
    a, b = np.asarray(a, np.float32), np.asarray(b, np.float32)
    return a + (b - a) * t[..., None]


def layer(rgb, mask):
    out = np.zeros((N, N, 4), np.float32)
    out[..., :3] = np.clip(rgb, 0, 255)
    out[..., 3] = mask * 255
    return out


def edge_darken(lay, width_px=0.85, factor=0.5):
    a = lay[..., 3] > 128
    inner = ndi.binary_erosion(a, iterations=max(1, int(width_px * S)))
    edge = a & ~inner
    lay[edge, :3] *= factor
    return lay


def over(dst, src):
    a_s, a_d = src[..., 3:4] / 255, dst[..., 3:4] / 255
    a_o = a_s + a_d * (1 - a_s)
    rgb = (src[..., :3] * a_s + dst[..., :3] * a_d * (1 - a_s)) / np.maximum(a_o, 1e-6)
    return np.concatenate([rgb, a_o * 255], axis=2)


def build():
    # ------------------------------------------------------------- masques ---
    def body_fn(d):
        d.rectangle(bx(19, 9, 37, 18.5), fill=255)
        d.ellipse(bx(19, 15, 37, 23.8), fill=255)
        d.ellipse(bx(17.2, -0.4, 38.8, 12.6), fill=0)
    body = make_mask(body_fn)

    rim = make_mask(lambda d: d.ellipse(bx(20, 1.5, 36, 10.5), fill=255))
    cavity = make_mask(lambda d: d.ellipse(bx(23, 3.1, 33, 8.9), fill=255))
    core = make_mask(lambda d: d.ellipse(bx(25, 4.2, 31, 7.8), fill=255))
    dot = make_mask(lambda d: d.ellipse(bx(27, 5.2, 29, 6.8), fill=255))

    def panels_fn(d):
        for x0, x1 in ((2.5, 13.5), (42.5, 53.5)):
            d.rectangle(bx(x0, 12, x1, 19.5), fill=255)
            third = (x1 - x0) / 3
            for k in (1, 2):
                xx_ = x0 + third * k
                d.rectangle(bx(xx_ - 0.4, 12, xx_ + 0.4, 19.5), fill=0)
    panels = make_mask(panels_fn)

    def struts_fn(d):
        d.rectangle(bx(13.5, 14.9, 19.2, 16.6), fill=255)
        d.rectangle(bx(36.8, 14.9, 42.5, 16.6), fill=255)
        for x0, x1 in ((2.5, 13.5), (42.5, 53.5)):                  # cadres + séparations
            third = (x1 - x0) / 3
            for k in (1, 2):
                xx_ = x0 + third * k
                d.rectangle(bx(xx_ - 0.4, 12, xx_ + 0.4, 19.5), fill=255)
    struts = make_mask(struts_fn)

    cx, cy, ro, ri = 28, 40.5, 15, 11.2

    def ring_fn(d):
        d.ellipse(bx(cx - ro, cy - ro, cx + ro, cy + ro), fill=255)
        d.ellipse(bx(cx - ri, cy - ri, cx + ri, cy + ri), fill=0)
        d.pieslice(bx(cx - ro - 2, cy - ro - 2, cx + ro + 2, cy + ro + 2), 238, 302, fill=0)
        for ang in (45, 135, 225, 315):
            a = math.radians(ang)
            p0 = (tx(cx + 8.0 * math.cos(a)), ty(cy + 8.0 * math.sin(a)))
            p1 = (tx(cx + 17.6 * math.cos(a)), ty(cy + 17.6 * math.sin(a)))
            d.line([p0, p1], fill=255, width=int(3.6 * K * S))
            for p in (p0, p1):
                r = 1.8 * K * S
                d.ellipse([p[0] - r, p[1] - r, p[0] + r, p[1] + r], fill=255)
        d.ellipse(bx(cx - 2.6, cy - 2.6, cx + 2.6, cy + 2.6), fill=255)
    ring = make_mask(ring_fn)

    beam = make_mask(lambda d: d.polygon(
        [(tx(22), ty(25.8)), (tx(34), ty(25.8)), (tx(30.2), ty(32)), (tx(25.8), ty(32))], fill=255))

    # ------------------------------------------------------------- couleurs ---
    # Réticule rouge : cœur plus clair + halo doux, comme l'icône vanilla
    core_r = ndi.gaussian_filter(ndi.binary_erosion(ring > 0.5, iterations=int(0.7 * S)).astype(np.float32), 0.6 * S)
    red = lerp((235, 22, 6), (255, 105, 80), core_r * 0.6)
    glow = ndi.gaussian_filter(ring, 1.1 * S) * 0.55
    ring_glow = layer(np.broadcast_to(np.array((255, 40, 15), np.float32), (N, N, 3)), glow)
    ring_l = layer(red, ring)

    # Corps : jaune industriel, éclairé par la gauche, bande sombre en bas
    bx0, bx1 = tx(19) / S, tx(37) / S
    t = np.clip((X - bx0) / (bx1 - bx0), 0, 1)
    light = np.clip(0.42 + 0.78 * (1 - np.abs(t - 0.32) * 1.55), 0.25, 1.15)
    body_rgb = np.array((232, 168, 24), np.float32) * light[..., None]
    band = ((Y > ty(17.3) / S) & (Y < ty(19.1) / S))[..., None]
    body_rgb = np.where(band, np.array((46, 46, 52), np.float32) * light[..., None] * 1.4, body_rgb)
    spec = (np.abs(t - 0.26) < 0.045)[..., None] & ~band
    body_rgb = np.where(spec, np.minimum(body_rgb * 1.25 + 25, 255), body_rgb)
    body_l = edge_darken(layer(body_rgb, body))

    # Disque supérieur : jonc de laiton, cavité sombre, noyau acier, point lumineux
    tv = np.clip((Y - ty(1.5) / S) / ((ty(10.5) - ty(1.5)) / S), 0, 1)
    rim_l = layer(lerp((243, 196, 128), (150, 98, 48), tv), rim)
    cav_l = layer(lerp((74, 44, 28), (38, 24, 18), tv), cavity)
    core_l = layer(lerp((178, 184, 196), (96, 102, 116), tv), core)
    dot_l = layer(np.broadcast_to(np.array((255, 196, 90), np.float32), (N, N, 3)), dot)
    disc = edge_darken(over(over(over(rim_l, cav_l), core_l), dot_l), factor=0.55)

    # Panneaux solaires bleus + armatures acier
    tp = np.clip((Y - ty(12) / S) / ((ty(19.5) - ty(12)) / S), 0, 1)
    panel_rgb = lerp((52, 104, 196), (18, 42, 108), tp)
    gloss = (tp < 0.16)[..., None]
    panel_rgb = np.where(gloss, np.minimum(panel_rgb * 1.35 + 20, 255), panel_rgb)
    panels_l = edge_darken(layer(panel_rgb, panels))
    struts_l = edge_darken(layer(lerp((196, 204, 216), (112, 120, 136), tp), np.maximum(struts, 0)), factor=0.55)

    # Faisceau : jaune clair en haut -> orange rouge en bas, avec lueur
    tb = np.clip((Y - ty(25.8) / S) / ((ty(32) - ty(25.8)) / S), 0, 1)
    beam_l = layer(lerp((255, 238, 150), (255, 84, 24), tb), beam)
    beam_glow = layer(np.broadcast_to(np.array((255, 170, 60), np.float32), (N, N, 3)),
                      ndi.gaussian_filter(beam, 0.9 * S) * 0.6)

    out = np.zeros((N, N, 4), np.float32)
    for lay in (ring_glow, ring_l, panels_l, struts_l, body_l, disc, beam_glow, beam_l):
        out = over(out, lay)
    return Image.fromarray(np.clip(out, 0, 255).astype(np.uint8), "RGBA")


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--out", default="orbital-targeting-remote.png")
    args = ap.parse_args()

    master = build()
    sheet = Image.new("RGBA", (120, 64), (0, 0, 0, 0))
    x = 0
    for size in (64, 32, 16, 8):
        sheet.paste(master.resize((size, size), Image.LANCZOS), (x, 0))
        x += size
    sheet.save(args.out)
    print(f"écrit {args.out} (120x64 : 64 + mipmaps 32, 16, 8)")


if __name__ == "__main__":
    main()
