#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
plasma_pipe_pipeline.py
=======================
Pipeline complet pour générer les "tuyaux à plasma" d'un mod Factorio 2.0 :

    blend    -> construit un fichier .blend (tuyau énergétique modulaire)
    render   -> lance Blender pour rendre chaque variante (passe couleur + passe glow)
    compile  -> assemble les rendus en atlas PNG (principal / glow / ombre) + icône + preview
    lua      -> écrit le fichier Lua de l'ENTITÉ `pipe` (uniquement l'entity, pas d'item/recette)
    all      -> enchaîne les quatre étapes

Chaque étape est indépendante : on peut relancer uniquement `lua` ou `compile`
sans toucher à Blender, tant que les fichiers des étapes précédentes existent.

Exemples
--------
    python plasma_pipe_pipeline.py all --mod-name space-mod
    python plasma_pipe_pipeline.py blend render
    python plasma_pipe_pipeline.py render --only cross,t_up --passes color
    python plasma_pipe_pipeline.py compile lua --glow-color "#ff5ad8"
    python plasma_pipe_pipeline.py lua --fluid plasma --entity-name plasma-pipe

Dépendances
-----------
    * Blender 3.6+ (testé en pensant à 4.x) dans le PATH, ou --blender /chemin/blender
    * Pillow (pip install pillow) pour `compile`
    * `blend` et `render` utilisent Blender en mode --background : ce MÊME fichier est
      ré-exécuté dans Blender (détection via un argument marqueur), le `bpy` n'est donc
      importé que dans ce contexte.
"""

import argparse
import json
import math
import os
import shutil
import subprocess
import sys
from pathlib import Path

# --------------------------------------------------------------------------------------
# Constantes partagées
# --------------------------------------------------------------------------------------

BLENDER_MARK = "__plasma_pipe_blender__"
CANVAS_TILES = 2  # le sprite couvre 2x2 tuiles (comme les sprites de pipes vanilla : marge pour l'ombre)

# Direction -> vecteur monde dans Blender (vue de dessus : +Y = haut de l'écran = "north")
DIRS = {"N": (0, 1), "E": (1, 0), "S": (0, -1), "W": (-1, 0)}

# Variantes de PipePictures.  (nom Factorio, directions ouvertes, options)
#
# /!\ Convention des T : ici `t_up` = connexions haut + gauche + droite (il manque le bas).
#     C'est la convention que je pense être celle de Factorio, mais je n'ai pas pu la
#     confirmer dans la doc : si en jeu les T sont inversés, échange simplement les lignes
#     ci-dessous (t_up <-> t_down et t_left <-> t_right) puis relance `render compile lua`.
VARIANTS = [
    ("straight_vertical_single", "NS", {"caps": "NS"}),
    ("straight_vertical", "NS", {}),
    ("straight_vertical_window", "NS", {"window": "V"}),
    ("straight_horizontal", "EW", {}),
    ("straight_horizontal_window", "EW", {"window": "H"}),
    ("corner_up_right", "NE", {}),
    ("corner_up_left", "NW", {}),
    ("corner_down_right", "SE", {}),
    ("corner_down_left", "SW", {}),
    ("t_up", "NEW", {}),
    ("t_down", "SEW", {}),
    ("t_right", "NSE", {}),
    ("t_left", "NSW", {}),
    ("cross", "NESW", {}),
    ("ending_up", "N", {}),
    ("ending_down", "S", {}),
    ("ending_right", "E", {}),
    ("ending_left", "W", {}),
]


def active_variants(cfg, only=None):
    """Variantes actives (les variantes 'window' sont optionnelles)."""
    out = []
    for name, arms, extra in VARIANTS:
        if "window" in extra and not cfg["windows"]:
            continue
        if only and name not in only:
            continue
        out.append((name, arms, extra))
    return out


def canvas_px(cfg):
    return int(round(cfg["tile_px"] * cfg.get("canvas_tiles", CANVAS_TILES)))


def atlas_layout(cfg):
    """Position (x, y) de chaque variante dans l'atlas. Déterministe : le Lua n'a pas besoin des images."""
    w = canvas_px(cfg)
    cols = cfg["cols"]
    return {
        name: ((i % cols) * w, (i // cols) * w)
        for i, (name, _a, _e) in enumerate(active_variants(cfg))
    }


# --------------------------------------------------------------------------------------
# Partie Blender (exécutée DANS Blender)
# --------------------------------------------------------------------------------------

def _hex_to_linear(h):
    h = h.lstrip("#")
    rgb = [int(h[i:i + 2], 16) / 255.0 for i in (0, 2, 4)]
    return tuple(c / 12.92 if c <= 0.04045 else ((c + 0.055) / 1.055) ** 2.4 for c in rgb)


def _bl_make_metal(bpy, name, color_hex, metallic, roughness):
    m = bpy.data.materials.new(name)
    m.use_nodes = True
    bsdf = m.node_tree.nodes.get("Principled BSDF")
    bsdf.inputs["Base Color"].default_value = (*_hex_to_linear(color_hex), 1.0)
    bsdf.inputs["Metallic"].default_value = metallic
    bsdf.inputs["Roughness"].default_value = roughness
    return m


def _bl_make_emission(bpy, name, rgb, strength):
    m = bpy.data.materials.new(name)
    m.use_nodes = True
    nt = m.node_tree
    nt.nodes.clear()
    em = nt.nodes.new("ShaderNodeEmission")
    out = nt.nodes.new("ShaderNodeOutputMaterial")
    em.inputs["Color"].default_value = (*rgb, 1.0)
    em.inputs["Strength"].default_value = strength
    nt.links.new(em.outputs["Emission"], out.inputs["Surface"])
    return m


def _bl_configure_camera(bpy, scene, cfg):
    """Caméra orthographique inclinée. Le rendu est ensuite redressé verticalement dans `compile`
    (voir _compile_variant) pour retrouver une tuile carrée comme dans Factorio."""
    cam = scene.objects.get("pp_cam")
    if cam is None:
        data = bpy.data.cameras.new("pp_cam")
        cam = bpy.data.objects.new("pp_cam", data)
        scene.collection.objects.link(cam)
    data = cam.data
    data.type = "ORTHO"
    data.ortho_scale = cfg.get("canvas_tiles", CANVAS_TILES)
    data.sensor_fit = "HORIZONTAL"
    data.clip_start = 0.1
    data.clip_end = 100.0

    th = math.radians(cfg["tilt"])
    z0 = cfg["pipe_radius"] * 1.25  # hauteur de l'axe du tuyau (il repose sur le sol)
    d = 20.0
    cam.rotation_euler = (th, 0.0, 0.0)
    cam.location = (0.0, -d * math.sin(th), z0 + d * math.cos(th))  # vise (0, 0, z0)

    res_x = int(canvas_px(cfg) * cfg["supersample"])
    res_y = max(1, round(res_x * math.cos(th)))
    scene.render.resolution_x = res_x
    scene.render.resolution_y = res_y
    scene.render.resolution_percentage = 100
    scene.camera = cam


def _bl_configure_render(bpy, scene, cfg):
    r = scene.render
    r.film_transparent = True
    r.image_settings.file_format = "PNG"
    r.image_settings.color_mode = "RGBA"
    r.image_settings.color_depth = "8"
    scene.view_settings.view_transform = "Standard"

    engine = cfg["engine"].upper()
    if engine == "CYCLES":
        r.engine = "CYCLES"
        scene.cycles.samples = cfg["samples"]
        try:
            scene.cycles.device = "CPU"
            scene.cycles.use_denoising = True
        except Exception:
            pass
    else:
        for cand in ("BLENDER_EEVEE_NEXT", "BLENDER_EEVEE"):
            try:
                r.engine = cand
                break
            except TypeError:
                continue


def _bl_save(bpy, scene, path):
    """Rend et enregistre à un chemin ABSOLU explicite (indépendant du dossier courant de Blender)."""
    scene.render.filepath = path
    bpy.ops.render.render(write_still=True)
    if not os.path.exists(path):  # secours : sauvegarde du "Render Result"
        img = bpy.data.images.get("Render Result")
        if img is not None:
            img.save_render(path)
    print(f"[saved] {path} (existe : {os.path.exists(path)})")


def blender_task_blend(cfg):
    import bpy
    from mathutils import Vector

    bpy.ops.wm.read_factory_settings(use_empty=True)
    scene = bpy.context.scene

    r = cfg["pipe_radius"]
    hub_r = r * 1.25
    z0 = hub_r

    # ---- matériaux --------------------------------------------------------------------
    glow_rgb = _hex_to_linear(cfg["glow_color"])
    mat_metal = _bl_make_metal(bpy, "pp_metal", cfg["metal_color"], 0.9, 0.38)
    mat_trim = _bl_make_metal(bpy, "pp_trim", cfg["trim_color"], 1.0, 0.32)
    mat_glow = _bl_make_emission(bpy, "pp_glow", glow_rgb, cfg["glow_strength"])
    mats = {"metal": mat_metal, "trim": mat_trim, "glow": mat_glow}

    # ---- primitives -------------------------------------------------------------------
    def finish(obj, name, kind, bevel=0.0):
        obj.name = name
        obj.data.name = name
        obj.data.materials.append(mats[kind])
        obj["pp_kind"] = kind
        if bevel:
            m = obj.modifiers.new("pp_bevel", "BEVEL")
            m.width = bevel
            m.segments = 2
        return obj

    def cylinder(name, radius, depth, center, axis, kind, bevel=0.0):
        rot = {"X": (0, math.pi / 2, 0), "Y": (math.pi / 2, 0, 0), "Z": (0, 0, 0)}[axis]
        bpy.ops.mesh.primitive_cylinder_add(
            vertices=64, radius=radius, depth=depth, location=center, rotation=rot)
        obj = bpy.context.active_object
        bpy.ops.object.shade_smooth()
        return finish(obj, name, kind, bevel)

    def sphere(name, radius, center, kind):
        bpy.ops.mesh.primitive_uv_sphere_add(
            segments=64, ring_count=32, radius=radius, location=center)
        obj = bpy.context.active_object
        bpy.ops.object.shade_smooth()
        return finish(obj, name, kind)

    def box(name, size, center, kind):
        bpy.ops.mesh.primitive_cube_add(size=1.0, location=center)
        obj = bpy.context.active_object
        obj.scale = size
        return finish(obj, name, kind)

    # ---- pièces -----------------------------------------------------------------------
    # Moyeu central (utilisé pour coudes, T, croix, extrémités)
    sphere("hub", hub_r, (0, 0, z0), "metal")
    sphere("core", r * 0.62, (0, 0, z0 + hub_r * 0.72), "glow")  # "oeil" de plasma sur le dessus

    for d, (vx, vy) in DIRS.items():
        axis = "X" if d in "EW" else "Y"
        # branche (de 0 à 0.5 tuile)
        cylinder(f"arm_{d}", r, 0.5, (vx * 0.25, vy * 0.25, z0), axis, "metal")
        # bride de raccord au bord de la tuile (deux brides voisines forment une collerette complète)
        cylinder(f"flange_{d}", r * 1.3, 0.07, (vx * 0.465, vy * 0.465, z0), axis, "trim", bevel=0.006)
        # anneau lumineux : le plasma "affleure" à travers la gaine
        cylinder(f"band_{d}", r * 1.05, 0.035, (vx * 0.33, vy * 0.33, z0), axis, "glow")
        # bouchon de fermeture (variante "single")
        cylinder(f"cap_{d}", r * 1.15, 0.02, (vx * 0.495, vy * 0.495, z0), axis, "metal")

    # fentes lumineuses des variantes "window"
    slit_len, slit_w = cfg["window_len"], cfg["window_width"]
    zt = z0 + r - 0.004
    box("win_H", (slit_len, slit_w, 0.03), (0, 0, zt), "glow")
    box("win_V", (slit_w, slit_len, 0.03), (0, 0, zt), "glow")

    # ---- lumière : soleil venant du nord-ouest (ombres vers le sud-est comme Factorio) --
    sun_data = bpy.data.lights.new("pp_sun", "SUN")
    sun_data.energy = 3.5
    sun_data.angle = math.radians(12)
    sun = bpy.data.objects.new("pp_sun", sun_data)
    scene.collection.objects.link(sun)
    sun.rotation_euler = Vector((0.5, -0.6, -1.0)).to_track_quat("-Z", "Y").to_euler()

    # lumière ambiante (le fond reste transparent grâce à film_transparent)
    world = bpy.data.worlds.new("pp_world")
    world.use_nodes = True
    bg = world.node_tree.nodes.get("Background")
    bg.inputs[0].default_value = (0.55, 0.60, 0.72, 1.0)
    bg.inputs[1].default_value = 0.8
    scene.world = world

    _bl_configure_render(bpy, scene, cfg)
    _bl_configure_camera(bpy, scene, cfg)

    Path(cfg["blend_file"]).parent.mkdir(parents=True, exist_ok=True)
    bpy.ops.wm.save_as_mainfile(filepath=str(cfg["blend_file"]))
    print(f"[blend] fichier écrit : {cfg['blend_file']}")


def _bl_keep_camera(bpy, scene, cam, cfg, ref):
    """Garde la caméra telle qu'elle est dans le .blend (réglée à la main) : on ne fait que caler la
    résolution dessus et mesurer où se trouve le point de référence, pour que compile/lua suivent."""
    from mathutils import Vector
    bpy.context.view_layer.update()
    if cam.data.type != "ORTHO":
        raise SystemExit("La caméra doit être ORTHOGRAPHIQUE (Propriétés caméra > Type).")
    cam.data.sensor_fit = "HORIZONTAL"
    mw = cam.matrix_world
    right = mw.col[0].xyz.normalized()
    up = mw.col[1].xyz.normalized()
    th = math.asin(max(-1.0, min(1.0, up.z)))
    cos_t = max(1e-3, math.cos(th))
    p = Vector(ref) - mw.translation
    info = {
        "tilt": math.degrees(th),
        "ortho_scale": cam.data.ortho_scale,
        "ref_dx": p.dot(right),          # décalage du point de référence / centre de l'image (tuiles, +x droite)
        "ref_dy": -p.dot(up) / cos_t,    # idem vers le bas, tuile redressée
    }
    rx = int(round(cfg["tile_px"] * info["ortho_scale"] * cfg["supersample"]))
    scene.render.resolution_x = rx
    scene.render.resolution_y = max(1, round(rx * cos_t))
    scene.render.resolution_percentage = 100
    scene.camera = cam
    with open(Path(cfg["workdir"]) / "camera.json", "w", encoding="utf-8") as f:
        json.dump(info, f, indent=2)
    print(f"[camera] gardée telle quelle : inclinaison {info['tilt']:.2f}°, échelle ortho {info['ortho_scale']:.3f}, "
          f"réf ({info['ref_dx']:.3f}, {info['ref_dy']:.3f}) tuiles")
    if abs(right.z) > 0.01 or abs(right.y) > 0.01:
        print("[camera] ATTENTION : rotation latérale détectée, le redressement vertical ne sera pas exact.")
    return info


def blender_task_render(cfg, only):
    import bpy

    scene = bpy.context.scene
    _bl_configure_render(bpy, scene, cfg)
    if cfg.get("keep_camera"):
        cam = scene.camera or scene.objects.get("pp_cam")
        if cam is None:
            raise SystemExit("Aucune caméra dans le .blend.")
        z0 = cfg["pipe_radius"] * 1.25
        _bl_keep_camera(bpy, scene, cam, cfg, (0.0, 0.0, z0))  # référence : axe du tuyau
    else:
        _bl_configure_camera(bpy, scene, cfg)  # permet de changer tilt / tile_px sans regénérer le .blend

    objs = [o for o in scene.objects if o.type == "MESH"]
    originals = {o.name: o.data.materials[0] for o in objs if o.data.materials}

    # matériau noir pour la passe "glow" : on ne garde que l'émission
    black = bpy.data.materials.new("pp_black")
    black.use_nodes = True
    nt = black.node_tree
    nt.nodes.clear()
    em = nt.nodes.new("ShaderNodeEmission")
    em.inputs["Color"].default_value = (0, 0, 0, 1)
    out = nt.nodes.new("ShaderNodeOutputMaterial")
    nt.links.new(em.outputs["Emission"], out.inputs["Surface"])

    variants = active_variants(cfg, only)
    passes = cfg["passes"]
    render_root = Path(cfg["render_dir"])

    for p in passes:
        outdir = render_root / p
        outdir.mkdir(parents=True, exist_ok=True)
        for o in objs:
            if not o.data.materials:
                continue
            if p == "glow" and o.get("pp_kind") in ("metal", "trim"):
                o.data.materials[0] = black
            else:
                o.data.materials[0] = originals[o.name]

        for name, arms, extra in variants:
            straight = len(arms) == 2 and arms in ("NS", "EW")
            visible = set()
            if not straight:
                visible |= {"hub", "core"}
            for d in arms:
                visible |= {f"arm_{d}", f"flange_{d}", f"band_{d}"}
            for d in extra.get("caps", ""):
                visible.add(f"cap_{d}")
            if extra.get("window"):
                visible.add("win_" + extra["window"])

            for o in objs:
                o.hide_render = o.name not in visible

            target = str(outdir / f"{name}.png")
            print(f"[render:{p}] {name} -> {target}")
            _bl_save(bpy, scene, target)

    print("[render] terminé")


def blender_main():
    argv = sys.argv[sys.argv.index("--") + 1:]
    # argv = [BLENDER_MARK, tâche, chemin_config, (liste only séparée par des virgules)]
    task, cfg_path = argv[1], argv[2]
    only = set(argv[3].split(",")) if len(argv) > 3 and argv[3] else None
    with open(cfg_path, "r", encoding="utf-8") as f:
        cfg = json.load(f)
    os.chdir(cfg["workdir"])  # tout chemin relatif éventuel reste dans le dossier local
    if task == "blend":
        blender_task_blend(cfg)
    elif task == "render":
        blender_task_render(cfg, only)
    else:
        raise SystemExit(f"tâche Blender inconnue : {task}")


# --------------------------------------------------------------------------------------
# Étapes côté Python "normal"
# --------------------------------------------------------------------------------------

def find_blender(explicit):
    import glob
    cands = [explicit, os.environ.get("BLENDER"), shutil.which("blender"),
             "/Applications/Blender.app/Contents/MacOS/Blender"]
    # Windows : toutes les versions installées (la plus récente d'abord), installeur ou Steam
    patterns = [
        r"C:\Program Files\Blender Foundation\Blender*\blender.exe",
        r"C:\Program Files (x86)\Steam\steamapps\common\Blender\blender.exe",
        r"D:\SteamLibrary\steamapps\common\Blender\blender.exe",
        os.path.expandvars(r"%LOCALAPPDATA%\Programs\Blender Foundation\Blender*\blender.exe"),
    ]
    for pat in patterns:
        cands += sorted(glob.glob(pat), reverse=True)
    for c in cands:
        if c and Path(c).exists():
            return str(c)
    raise SystemExit(
        "Blender introuvable.\n"
        "  - PowerShell : python plasma_pipe_pipeline.py all --blender \"C:\\Program Files\\Blender Foundation\\Blender 4.x\\blender.exe\"\n"
        "  - ou définir la variable : $env:BLENDER = \"C:\\...\\blender.exe\"")


def run_blender(cfg, task, blend_file=None, only=None):
    exe = find_blender(cfg.get("blender"))
    cmd = [exe, "--background", "--factory-startup"]
    if blend_file:
        cmd.append(str(blend_file))
    cmd += ["--python", os.path.abspath(__file__), "--",
            BLENDER_MARK, task, str(Path(cfg["workdir"]) / "config.json"), ",".join(sorted(only)) if only else ""]
    print("[blender]", " ".join(cmd))
    subprocess.run(cmd, check=True, cwd=cfg["workdir"])


def step_blend(cfg):
    (Path(cfg["workdir"]) / "camera.json").unlink(missing_ok=True)  # la caméra repart de la config
    run_blender(cfg, "blend")


def step_render(cfg, only):
    if not Path(cfg["blend_file"]).exists():
        raise SystemExit(f"{cfg['blend_file']} n'existe pas : lance d'abord l'étape `blend`.")
    run_blender(cfg, "render", blend_file=cfg["blend_file"], only=only)
    wd_name = Path(cfg["workdir"]).name
    for n, _a, _e in active_variants(cfg, only):
        for p in cfg["passes"]:
            target = Path(cfg["render_dir"]) / p / f"{n}.png"
            if target.exists():
                continue
            # rendu égaré ? on regarde aux endroits habituels et on le rapatrie dans le dossier local
            for base in (Path.cwd(), Path(Path(cfg["workdir"]).anchor), Path(cfg["blend_file"]).parent):
                cand = base / wd_name / "renders" / p / f"{n}.png"
                if cand.exists() and cand.resolve() != target.resolve():
                    target.parent.mkdir(parents=True, exist_ok=True)
                    shutil.move(str(cand), str(target))
                    print(f"[render] rendu retrouvé dans {cand} -> déplacé vers {target}")
                    break
            else:
                print(f"[render] ATTENTION : rendu absent : {target}")


def _premult_resize(img, size):
    """Redimensionne en alpha pré-multiplié pour éviter les halos sur les bords."""
    from PIL import Image
    pm = img.convert("RGBa").resize(size, Image.LANCZOS)
    return pm.convert("RGBA")


def _load_variant(cfg, pass_name, name):
    from PIL import Image
    p = Path(cfg["render_dir"]) / pass_name / f"{name}.png"
    if not p.exists():
        return None
    img = Image.open(p).convert("RGBA")
    w = canvas_px(cfg)
    # le rendu est écrasé verticalement par cos(tilt) : on le redresse pour retrouver une tuile carrée
    return _premult_resize(img, (w, w))


def step_visualization(cfg):
    """Traits d'alt-mode (`<variante>_visualization` / `_disabled_visualization`).
    Dessinés directement en 2D : une ligne le long de chaque branche, au sommet du tube."""
    if not cfg["visualization"]:
        return []
    from PIL import Image, ImageDraw

    w = canvas_px(cfg)
    tp = cfg["tile_px"]
    cols = cfg["cols"]
    variants = active_variants(cfg)
    layout = atlas_layout(cfg)
    rows = (len(variants) + cols - 1) // cols
    SS = 4  # sur-échantillonnage pour des bords propres
    top_off = -cfg["pipe_radius"] * math.tan(math.radians(cfg["tilt"])) * tp  # sommet du tube (vers le haut)
    lw = max(2, round(cfg["vis_width"] * tp / 64.0)) * SS
    half = 0.5 * tp * SS
    out_dir = Path(cfg["atlas_dir"])
    out_dir.mkdir(parents=True, exist_ok=True)
    saved = []

    def dashed(draw, p0, p1, color, width, dash, gap):
        length = math.hypot(p1[0] - p0[0], p1[1] - p0[1])
        ux, uy = (p1[0] - p0[0]) / length, (p1[1] - p0[1]) / length
        t = 0.0
        while t < length:
            e = min(t + dash, length)
            draw.line([(p0[0] + ux * t, p0[1] + uy * t), (p0[0] + ux * e, p0[1] + uy * e)], fill=color, width=width)
            t += dash + gap

    for disabled in (False, True):
        atlas = Image.new("RGBA", (cols * w, rows * w), (0, 0, 0, 0))
        color = (140, 140, 150, 255) if disabled else (255, 255, 255, 255)
        for name, arms, _e in variants:
            big = Image.new("RGBA", (w * SS, w * SS), (0, 0, 0, 0))
            d = ImageDraw.Draw(big)
            rdx, rdy = cfg.get("cam_ref") or (0.0, 0.0)
            cx, cy = w * SS / 2 + rdx * tp * SS, w * SS / 2 + (rdy * tp + top_off) * SS
            for a in arms:
                vx, vy = DIRS[a]
                end = (cx + vx * half, cy - vy * half)
                if disabled:
                    dashed(d, (cx, cy), end, color, lw, 6 * SS, 4 * SS)
                else:
                    d.line([(cx, cy), end], fill=color, width=lw)
            r = lw / 2
            d.ellipse([cx - r, cy - r, cx + r, cy + r], fill=color)  # joint arrondi au centre
            small = big.convert("RGBa").resize((w, w), Image.LANCZOS).convert("RGBA")
            atlas.paste(small, layout[name])
        fn = f"{cfg['entity_name']}-{'disabled-' if disabled else ''}visualization.png"
        atlas.save(out_dir / fn)
        saved.append(out_dir / fn)
    for sv in saved:
        print(f"[compile] {sv}")
    return saved


def step_compile(cfg):
    try:
        from PIL import Image, ImageChops, ImageFilter
    except ImportError:
        raise SystemExit("Pillow manquant : pip install pillow")

    step_visualization(cfg)  # indépendant des rendus Blender

    variants = active_variants(cfg)
    w = canvas_px(cfg)
    layout = atlas_layout(cfg)
    cols = cfg["cols"]
    rows = (len(variants) + cols - 1) // cols
    atlas_dir = Path(cfg["atlas_dir"])
    atlas_dir.mkdir(parents=True, exist_ok=True)

    missing = []
    for name, _a, _e in variants:
        for p in cfg["passes"]:
            if not (Path(cfg["render_dir"]) / p / f"{name}.png").exists():
                missing.append(f"{p}/{name}.png")
    if missing:
        raise SystemExit("Rendus manquants (lance `render`) :\n  " + "\n  ".join(missing))

    main_atlas = Image.new("RGBA", (cols * w, rows * w), (0, 0, 0, 0))
    glow_atlas = Image.new("RGBA", (cols * w, rows * w), (0, 0, 0, 0))
    shadow_atlas = Image.new("RGBA", (cols * w, rows * w), (0, 0, 0, 0))
    previews = {}

    dx, dy = cfg["shadow_offset"]
    for name, _a, _e in variants:
        pos = layout[name]
        main = _load_variant(cfg, "color", name) if "color" in cfg["passes"] else None
        glow = _load_variant(cfg, "glow", name) if "glow" in cfg["passes"] else None

        if main is not None:
            main_atlas.paste(main, pos)

        if glow is not None:
            # ne garder que les pixels réellement émissifs : alpha = alpha_forme * luminosité max
            r_, g_, b_, a_ = glow.split()
            lum = ImageChops.lighter(ImageChops.lighter(r_, g_), b_)
            glow_a = ImageChops.multiply(a_, lum)
            glow = Image.merge("RGBA", (r_, g_, b_, glow_a))
            glow_atlas.paste(glow, pos)

        shadow = None
        if cfg["shadow"] and main is not None:
            sil = main.split()[3].point(lambda v: int(v * cfg["shadow_opacity"]))
            shadow = Image.new("RGBA", (w, w), (0, 0, 0, 0))
            shadow.putalpha(sil)
            shifted = Image.new("RGBA", (w, w), (0, 0, 0, 0))
            shifted.paste(shadow, (dx, dy))
            shadow = shifted.filter(ImageFilter.GaussianBlur(cfg["shadow_blur"]))
            shadow_atlas.paste(shadow, pos)

        # preview : ombre + couleur + glow additif sur fond gris
        cell = Image.new("RGBA", (w, w), (58, 62, 68, 255))
        if shadow is not None:
            cell = Image.alpha_composite(cell, shadow)
        if main is not None:
            cell = Image.alpha_composite(cell, main)
        if glow is not None:
            rgb = ImageChops.add(cell.convert("RGB"), _glow_rgb_premult(glow))
            cell = rgb.convert("RGBA")
        previews[name] = cell

    outputs = []
    if "color" in cfg["passes"]:
        p = atlas_dir / f"{cfg['entity_name']}.png"
        main_atlas.save(p)
        outputs.append(p)
    if "glow" in cfg["passes"]:
        p = atlas_dir / f"{cfg['entity_name']}-glow.png"
        glow_atlas.save(p)
        outputs.append(p)
    if cfg["shadow"] and "color" in cfg["passes"]:
        p = atlas_dir / f"{cfg['entity_name']}-shadow.png"
        shadow_atlas.save(p)
        outputs.append(p)

    # preview (hors jeu, pour contrôler le rendu)
    sheet = Image.new("RGBA", (cols * w, rows * w), (58, 62, 68, 255))
    for name, cell in previews.items():
        sheet.paste(cell, layout[name])
    pv = atlas_dir / "preview.png"
    sheet.convert("RGB").save(pv)
    outputs.append(pv)

    # icône 64x64 (croix, avec glow ajouté)
    if cfg["icon"] and "color" in cfg["passes"] and "cross" in previews:
        main = _load_variant(cfg, "color", "cross")
        glow = _load_variant(cfg, "glow", "cross") if "glow" in cfg["passes"] else None
        icon = main.copy()
        if glow is not None:
            rgb = ImageChops.add(icon.convert("RGB"), _glow_rgb_premult(glow))
            icon = Image.merge("RGBA", (*rgb.split(), main.split()[3]))
        bbox = icon.getbbox()
        if bbox:
            icon = icon.crop(bbox)
        side = max(icon.size)
        square = Image.new("RGBA", (side, side), (0, 0, 0, 0))
        square.paste(icon, ((side - icon.width) // 2, (side - icon.height) // 2))
        p = atlas_dir / f"{cfg['entity_name']}-icon.png"
        square.resize((64, 64), Image.LANCZOS).save(p)
        outputs.append(p)

    for p in outputs:
        print(f"[compile] {p}")


def _glow_rgb_premult(glow_rgba):
    """RGB du glow multiplié par son alpha (utile pour l'ajouter à une image)."""
    from PIL import Image, ImageChops
    r, g, b, a = glow_rgba.split()
    return Image.merge("RGB", (ImageChops.multiply(r, a), ImageChops.multiply(g, a), ImageChops.multiply(b, a)))


# --------------------------------------------------------------------------------------
# Génération du Lua (entity uniquement)
# --------------------------------------------------------------------------------------

def _window_boxes(cfg):
    """Bounding boxes des fenêtres (unités de tuile, y vers le bas) en tenant compte de l'inclinaison :
    la fente est au sommet du tube, donc décalée vers le haut de r * tan(tilt)."""
    r = cfg["pipe_radius"]
    ty = -r * math.tan(math.radians(cfg["tilt"]))
    hl, hw = cfg["window_len"] / 2, cfg["window_width"] / 2
    horiz = [[-hl, round(ty - hw, 4)], [hl, round(ty + hw, 4)]]
    vert = [[-hw, round(ty - hl * 1.0, 4)], [hw, round(ty + hl * 1.0, 4)]]
    return horiz, vert


def step_lua(cfg):
    w = canvas_px(cfg)
    scale = 32.0 / cfg["tile_px"]
    layout = atlas_layout(cfg)
    ent = cfg["entity_name"]
    gfx = cfg["gfx_path"].format(mod=cfg["mod_name"], name=ent)
    if not gfx.endswith("/"):
        gfx += "/"
    horiz, vert = _window_boxes(cfg)
    ref = cfg.get("cam_ref")
    shift_line = ""
    if ref and (abs(ref[0]) > 1e-4 or abs(ref[1]) > 1e-4):
        shift_line = f"\n    shift = {{ {round(-ref[0], 4) + 0.0}, {round(-ref[1], 4) + 0.0} }},"

    def box_lua(b):
        return "{{%s, %s}, {%s, %s}}" % (b[0][0], b[0][1], b[1][0], b[1][1])

    # couches : principal, glow, ombre
    layer_lines = []
    if "color" in cfg["passes"]:
        layer_lines.append('make("%s.png")' % ent)
    if "glow" in cfg["passes"]:
        layer_lines.append('make("%s-glow.png", { draw_as_glow = true })' % ent)
    if cfg["shadow"] and "color" in cfg["passes"]:
        layer_lines.append('make("%s-shadow.png", { draw_as_shadow = true })' % ent)
    layers = ",\n      ".join(layer_lines)

    picture_lines = []
    for name, _a, _e in active_variants(cfg):
        x, y = layout[name]
        picture_lines.append(f"      {name} = plasma_sprite({x}, {y}),")
    if not cfg["windows"]:
        # Factorio alterne straight_* et straight_*_window sur les lignes droites :
        # sans sprite "window", ces tuiles seraient invisibles -> on réutilise le sprite droit.
        for base in ("straight_vertical", "straight_horizontal"):
            x, y = layout[base]
            picture_lines.append(f"      {base}_window = plasma_sprite({x}, {y}),")
    if cfg["visualization"]:
        vis, dis = f"{ent}-visualization.png", f"{ent}-disabled-visualization.png"
        names = [n for n, _a, _e in active_variants(cfg)]
        coords = {n: layout[n] for n in names}
        if not cfg["windows"]:  # alias des variantes "window" (voir plus haut)
            for base in ("straight_vertical", "straight_horizontal"):
                names.append(base + "_window")
                coords[base + "_window"] = layout[base]
        for n in names:
            x, y = coords[n]
            picture_lines.append(f'      {n}_visualization = vis_sprite("{vis}", {x}, {y}),')
            picture_lines.append(f'      {n}_disabled_visualization = vis_sprite("{dis}", {x}, {y}),')
    pictures = "\n".join(picture_lines)

    fluid_filter = f'\n      filter = "{cfg["fluid"]}",' if cfg["fluid"] else ""
    icon_line = ""
    if cfg["icon"]:
        icon_line = f'\n    icon = GFX .. "{ent}-icon.png",\n    icon_size = 64,'

    lua = f'''-- ----------------------------------------------------------------------------
-- {ent} : ENTITY `pipe` (Factorio 2.x)
-- Fichier généré par plasma_pipe_pipeline.py -- ne pas éditer à la main,
-- relancer `python plasma_pipe_pipeline.py lua` à la place.
-- Ne contient QUE l'entité : l'item, la recette et la fluide sont à définir ailleurs.
-- ----------------------------------------------------------------------------

local GFX = "{gfx}"

-- Sprite d'une variante : 3 couches (corps, lueur, ombre) prises dans les atlas.
local function plasma_sprite(x, y)
  local function make(file, extra)
    local s = {{
      filename = GFX .. file,
      priority = "extra-high",
      width = {w},
      height = {w},
      x = x,
      y = y,
      scale = {scale:g},{shift_line}
    }}
    for k, v in pairs(extra or {{}}) do s[k] = v end
    return s
  end
  return {{
    layers = {{
      {layers}
    }}
  }}
end

-- Traits d'alt-mode (identification des segments de tuyau) : une seule couche, teintée par le jeu.
local function vis_sprite(file, x, y)
  return {{
    filename = GFX .. file,
    priority = "extra-high",
    width = {w},
    height = {w},
    x = x,
    y = y,
    scale = {scale:g},{shift_line}
  }}
end

data:extend({{
  {{
    type = "pipe",
    name = "{ent}",{icon_line}
    flags = {{ "placeable-neutral", "player-creation" }},
    minable = {{ mining_time = 0.1, result = "{ent}" }},
    max_health = {cfg["health"]},
    corpse = "pipe-remnants",
    dying_explosion = "pipe-explosion",
    fast_replaceable_group = "{ent}",
    resistances = {{
      {{ type = "fire", percent = 100 }},
      {{ type = "impact", percent = 40 }},
    }},
    collision_box = {{ {{ -0.29, -0.29 }}, {{ 0.29, 0.29 }} }},
    selection_box = {{ {{ -0.5, -0.5 }}, {{ 0.5, 0.5 }} }},

    fluid_box = {{
      volume = 100,{fluid_filter}
      pipe_connections = {{
        -- la catégorie isole ce réseau des tuyaux vanilla ("default")
        {{ direction = defines.direction.north, position = {{ 0, 0 }}, connection_category = "{cfg["connection_category"]}" }},
        {{ direction = defines.direction.east,  position = {{ 0, 0 }}, connection_category = "{cfg["connection_category"]}" }},
        {{ direction = defines.direction.south, position = {{ 0, 0 }}, connection_category = "{cfg["connection_category"]}" }},
        {{ direction = defines.direction.west,  position = {{ 0, 0 }}, connection_category = "{cfg["connection_category"]}" }},
      }},
      hide_connection_info = true,
    }},

    horizontal_window_bounding_box = {box_lua(horiz)},
    vertical_window_bounding_box = {box_lua(vert)},

    pictures = {{
{pictures}
    }},
  }},
}})
'''
    out = Path(cfg["lua_file"])
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_text(lua, encoding="utf-8")
    print(f"[lua] {out}")


# --------------------------------------------------------------------------------------
# CLI
# --------------------------------------------------------------------------------------

def build_parser():
    p = argparse.ArgumentParser(
        description="Pipeline Blender -> atlas -> Lua pour les tuyaux à plasma (Factorio 2.x).",
        formatter_class=argparse.ArgumentDefaultsHelpFormatter)
    p.add_argument("steps", nargs="+", choices=["blend", "render", "compile", "lua", "all"],
                   help="étapes à exécuter (dans l'ordre donné)")

    g = p.add_argument_group("chemins")
    g.add_argument("--workdir", default=None, help="défaut : <dossier du script>/plasma_pipe_build")
    g.add_argument("--blend-file", default=None, help="défaut : <workdir>/plasma_pipe.blend")
    g.add_argument("--render-dir", default=None, help="défaut : <workdir>/renders")
    g.add_argument("--atlas-dir", default=None, help="défaut : <workdir>/atlas")
    g.add_argument("--lua-file", default=None, help="défaut : <workdir>/<entity-name>.lua")
    g.add_argument("--blender", default=None, help="exécutable Blender (sinon PATH / $BLENDER)")

    g = p.add_argument_group("rendu")
    g.add_argument("--keep-camera", action="store_true",
                   help="utiliser la caméra du .blend telle que réglée à la main (render, compile, lua : même option)")
    g.add_argument("--only", default="", help="ne rendre que ces variantes (liste séparée par des virgules)")
    g.add_argument("--passes", default="color,glow", help="passes à rendre/compiler : color, glow")
    g.add_argument("--tile-px", type=int, default=64, help="pixels par tuile dans l'atlas (64 => scale 0.5)")
    g.add_argument("--supersample", type=int, default=2, help="facteur de sur-échantillonnage du rendu")
    g.add_argument("--tilt", type=float, default=30.0, help="inclinaison caméra en degrés (0 = vue de dessus)")
    g.add_argument("--engine", default="CYCLES", help="CYCLES ou EEVEE")
    g.add_argument("--samples", type=int, default=48, help="échantillons Cycles")

    g = p.add_argument_group("style du tuyau")
    g.add_argument("--pipe-radius", type=float, default=0.2, help="rayon du tube (en tuiles)")
    g.add_argument("--metal-color", default="#1c2030", help="gaine principale")
    g.add_argument("--trim-color", default="#5a6275", help="brides de raccord")
    g.add_argument("--glow-color", default="#c05bff", help="couleur du plasma")
    g.add_argument("--glow-strength", type=float, default=3.0)
    g.add_argument("--windows", action="store_true", help="générer aussi les variantes *_window (fente lumineuse)")
    g.add_argument("--window-len", type=float, default=0.30)
    g.add_argument("--window-width", type=float, default=0.09)

    g = p.add_argument_group("ombre / atlas")
    g.add_argument("--no-shadow", action="store_true")
    g.add_argument("--shadow-offset", default="8,10", help="décalage de l'ombre en px, ex: 8,10")
    g.add_argument("--shadow-blur", type=float, default=3.0)
    g.add_argument("--shadow-opacity", type=float, default=0.45)
    g.add_argument("--cols", type=int, default=5, help="colonnes de l'atlas")
    g.add_argument("--no-icon", action="store_true")
    g.add_argument("--no-visualization", action="store_true", help="ne pas générer les traits d'alt-mode")
    g.add_argument("--vis-width", type=float, default=5.0, help="épaisseur du trait d'alt-mode (px à 64 px/tuile)")

    g = p.add_argument_group("entité Lua")
    g.add_argument("--entity-name", default="plasma-pipe")
    g.add_argument("--mod-name", default="space-mod")
    g.add_argument("--gfx-path", default="__{mod}__/graphics/entity/{name}/",
                   help="chemin des atlas dans le mod ({mod} et {name} sont remplacés)")
    g.add_argument("--fluid", default="", help="si renseigné, filtre fluid_box sur cette fluide (ex: plasma)")
    g.add_argument("--connection-category", default="plasma",
                   help="catégorie de connexion (isole du réseau de tuyaux vanilla)")
    g.add_argument("--health", type=int, default=150)
    return p


def apply_camera_json(cfg):
    """Avec --keep-camera : reprend inclinaison / échelle / décalage mesurés par `render` (camera.json)."""
    cj = Path(cfg["workdir"]) / "camera.json"
    if not cfg.get("keep_camera") or not cj.exists():
        return False
    info = json.loads(cj.read_text(encoding="utf-8"))
    cfg["tilt"] = info["tilt"]
    cfg["canvas_tiles"] = info["ortho_scale"]
    cfg["cam_ref"] = [info["ref_dx"], info["ref_dy"]]
    return True


def make_config(a):
    wd = Path(a.workdir).resolve() if a.workdir else Path(__file__).resolve().parent / "plasma_pipe_build"
    dx, dy = (int(v) for v in a.shadow_offset.split(","))
    cfg = {
        "workdir": str(wd),
        "blend_file": str(Path(a.blend_file).resolve() if a.blend_file else wd / "plasma_pipe.blend"),
        "render_dir": str(Path(a.render_dir).resolve() if a.render_dir else wd / "renders"),
        "atlas_dir": str(Path(a.atlas_dir).resolve() if a.atlas_dir else wd / "atlas"),
        "lua_file": str(Path(a.lua_file).resolve() if a.lua_file else wd / f"{a.entity_name}.lua"),
        "blender": a.blender,
        "passes": [x.strip() for x in a.passes.split(",") if x.strip()],
        "tile_px": a.tile_px, "supersample": a.supersample, "tilt": a.tilt,
        "engine": a.engine, "samples": a.samples,
        "pipe_radius": a.pipe_radius, "metal_color": a.metal_color, "trim_color": a.trim_color,
        "glow_color": a.glow_color, "glow_strength": a.glow_strength,
        "windows": a.windows, "window_len": a.window_len, "window_width": a.window_width,
        "shadow": not a.no_shadow, "shadow_offset": [dx, dy], "shadow_blur": a.shadow_blur,
        "shadow_opacity": a.shadow_opacity, "cols": a.cols, "icon": not a.no_icon,
        "visualization": not a.no_visualization, "vis_width": a.vis_width,
        "entity_name": a.entity_name, "mod_name": a.mod_name, "gfx_path": a.gfx_path,
        "fluid": a.fluid, "connection_category": a.connection_category, "health": a.health,
    }
    cfg["keep_camera"] = a.keep_camera
    cfg["cam_ref"] = None
    apply_camera_json(cfg)
    return cfg


def main():
    args = build_parser().parse_args()
    cfg = make_config(args)
    Path(cfg["workdir"]).mkdir(parents=True, exist_ok=True)
    with open(Path(cfg["workdir"]) / "config.json", "w", encoding="utf-8") as f:
        json.dump(cfg, f, indent=2)

    steps = ["blend", "render", "compile", "lua"] if "all" in args.steps else args.steps
    only = {s for s in args.only.split(",") if s} or None
    unknown = (only or set()) - {v[0] for v in VARIANTS}
    if unknown:
        raise SystemExit(f"variantes inconnues : {', '.join(sorted(unknown))}")

    for s in steps:
        print(f"=== étape : {s} ===")
        if s == "blend":
            step_blend(cfg)
        elif s == "render":
            step_render(cfg, only)
            apply_camera_json(cfg)  # compile/lua enchaînés utilisent la caméra mesurée
        elif s == "compile":
            step_compile(cfg)
        elif s == "lua":
            step_lua(cfg)


if __name__ == "__main__":
    if BLENDER_MARK in sys.argv:
        blender_main()
    else:
        main()
