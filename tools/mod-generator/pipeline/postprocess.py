"""Post-traitement : rendu brut 256x256 -> icône Factorio 64x64 + bande de mipmaps.

Étapes : recadrage -> réduction (alpha pré-multiplié) -> étalonnage couleur
         -> netteté -> contour sombre -> ombre portée -> mipmaps (64/32/16/8).
"""
from pathlib import Path

import numpy as np
from PIL import Image, ImageChops, ImageDraw, ImageFilter

LANCZOS = getattr(Image, "Resampling", Image).LANCZOS
NEAREST = getattr(Image, "Resampling", Image).NEAREST


def resize_premult(img, size):
    """Redimensionne en RGBA sans halo sombre (alpha pré-multiplié)."""
    a = np.asarray(img.convert("RGBA"), dtype=np.float32) / 255.0
    alpha = a[..., 3]
    chans = [a[..., 0] * alpha, a[..., 1] * alpha, a[..., 2] * alpha, alpha]
    out = [np.asarray(Image.fromarray(np.ascontiguousarray(c)).resize(size, LANCZOS)) for c in chans]
    al = np.clip(out[3], 0.0, 1.0)
    rgb = np.clip(np.stack(out[:3], -1) / np.maximum(al, 1e-4)[..., None], 0.0, 1.0)
    rgb[al < 1e-3] = 0.0
    res = np.dstack([rgb, al])
    return Image.fromarray((res * 255.0 + 0.5).astype(np.uint8))


def fit_to_icon(img, size, fill, offset):
    """Recadre sur le contenu et le centre dans un carré size x size."""
    mask = img.getchannel("A").point(lambda v: 255 if v > 8 else 0)
    bbox = mask.getbbox()
    if bbox is None:
        raise ValueError("rendu vide (aucun pixel opaque) : vérifie la spec")
    crop = img.crop(bbox)
    scale = fill * size / max(crop.size)
    new = (max(1, round(crop.width * scale)), max(1, round(crop.height * scale)))
    crop = resize_premult(crop, new)
    canvas = Image.new("RGBA", (size, size), (0, 0, 0, 0))
    canvas.paste(crop, ((size - new[0]) // 2 + offset[0], (size - new[1]) // 2 + offset[1]))
    return canvas


def grade(img, cfg):
    """Désaturation, contraste, courbe en S, gain, teinte : donne le ton 'Factorio'."""
    a = np.asarray(img, dtype=np.float32) / 255.0
    rgb, alpha = a[..., :3], a[..., 3:4]
    lum = (rgb * np.array([0.299, 0.587, 0.114], dtype=np.float32)).sum(-1, keepdims=True)
    rgb = lum + (rgb - lum) * cfg["saturation"]
    rgb = np.clip((rgb - 0.5) * cfg["contrast"] + 0.5, 0.0, 1.0)
    curve = float(cfg.get("curve", 0.0))      # courbe en S : noirs plus profonds, hautes lumières plus claires
    if curve > 0:
        rgb = (1 - curve) * rgb + curve * (rgb * rgb * (3 - 2 * rgb))
    rgb = rgb * cfg["gain"] * np.array(cfg["tint"], dtype=np.float32)
    rgb = np.clip(rgb, 0.0, 1.0) * (alpha > 0)
    return Image.fromarray((np.dstack([rgb, alpha]) * 255.0 + 0.5).astype(np.uint8))


def sharpen(img, percent):
    if percent <= 0:
        return img
    r, g, b, a = img.split()
    rgb = Image.merge("RGB", (r, g, b)).filter(ImageFilter.UnsharpMask(radius=0.8, percent=int(percent), threshold=0))
    return Image.merge("RGBA", (*rgb.split(), a))


def add_outline_and_shadow(img, cfg):
    alpha = img.getchannel("A")
    shape = alpha.point(lambda v: 255 if v > 100 else 0)
    dil = shape
    for _ in range(int(cfg["outline_px"])):
        dil = dil.filter(ImageFilter.MaxFilter(3))

    size = img.size
    # ombre : forme (contour inclus) décalée, floutée
    sh = Image.new("L", size, 0)
    sh.paste(dil, tuple(cfg["shadow_offset"]))
    sh = sh.filter(ImageFilter.GaussianBlur(cfg["shadow_blur"])).point(lambda v: int(v * cfg["shadow_opacity"]))
    shadow_layer = Image.merge("RGBA", (*Image.new("RGB", size, (0, 0, 0)).split(), sh))

    # contour : silhouette dilatée, teintée
    oa = dil.point(lambda v: int(v * cfg["outline_opacity"]))
    outline_layer = Image.merge("RGBA", (*Image.new("RGB", size, tuple(cfg["outline_color"])).split(), oa))

    out = Image.new("RGBA", size, (0, 0, 0, 0))
    for layer in (shadow_layer, outline_layer, img):
        out = Image.alpha_composite(out, layer)
    return out


def make_mipmap_strip(icon, levels):
    sizes = [icon.width >> i for i in range(levels)]
    strip = Image.new("RGBA", (sum(sizes), icon.height), (0, 0, 0, 0))
    x = 0
    for s in sizes:
        lvl = icon if s == icon.width else resize_premult(icon, (s, s))
        strip.paste(lvl, (x, 0))
        x += s
    return strip


def process(render_path, strip_path, flat_path, icon_size, mipmaps, cfg):
    img = Image.open(render_path).convert("RGBA")
    icon = fit_to_icon(img, icon_size, cfg["fill"], cfg["offset"])
    icon = grade(icon, cfg)
    icon = sharpen(icon, cfg["sharpen"])
    icon = add_outline_and_shadow(icon, cfg)
    Path(flat_path).parent.mkdir(parents=True, exist_ok=True)
    Path(strip_path).parent.mkdir(parents=True, exist_ok=True)
    icon.save(flat_path)
    make_mipmap_strip(icon, mipmaps).save(strip_path)
    return icon


def contact_sheet(items, refs, out_path, cols=3, bg=(52, 50, 48)):
    """Planche de contrôle : chaque icône à 2x, 1x et 0.5x sur fond type inventaire.

    items / refs : listes de (nom, chemin PNG). refs = icônes vanilla de reference/.
    """
    def load64(p):
        im = Image.open(p).convert("RGBA")
        return im.crop((0, 0, 64, 64)) if im.width >= 64 and im.height >= 64 else im

    entries = [("[ref] " + n, p) for n, p in refs] + list(items)
    if not entries:
        raise ValueError("aucune icône à afficher")
    pad, label_h = 10, 14
    cell_w = 128 + 64 + 32 + pad * 4
    cell_h = 128 + label_h + pad * 2
    rows = -(-len(entries) // cols)
    sheet = Image.new("RGB", (cols * cell_w, rows * cell_h), bg)
    draw = ImageDraw.Draw(sheet)
    for idx, (name, path) in enumerate(entries):
        cx, cy = (idx % cols) * cell_w, (idx // cols) * cell_h
        icon = load64(path)
        x = cx + pad
        for scale in (2.0, 1.0, 0.5):
            w = int(64 * scale)
            im = icon.resize((w, w), NEAREST if scale > 1 else LANCZOS)
            sheet.paste(im, (x, cy + pad + (128 - w) // 2), im)
            x += w + pad
        draw.text((cx + pad, cy + pad + 128 + 2), name[:34], fill=(200, 196, 190))
    Path(out_path).parent.mkdir(parents=True, exist_ok=True)
    sheet.save(out_path)
    return sheet.size
