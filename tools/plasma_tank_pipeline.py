#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
plasma_tank_pipeline.py
=======================
Même pipeline que plasma_pipe_pipeline.py, pour un SILO DE STOCKAGE à plasma 5x5 tuiles
(Factorio 2.x, prototype `storage-tank`, 2 connexions par côté = 8 au total).

    blend    -> construit le .blend (cuve de confinement : socle, fûts à fentes de plasma, dôme à noyau, 8 raccords)
    render   -> rend le silo (passe couleur + passe glow) via Blender
    compile  -> sprite final, glow, ombre, fenêtre (petite), flux, icône, preview.png
    lua      -> écrit UNIQUEMENT l'entité `storage-tank`
    all      -> enchaîne le tout

Chaque étape est indépendante.  Exemples :
    python plasma_tank_pipeline.py all --mod-name space-mod --fluid plasma
    python plasma_tank_pipeline.py render compile lua
    python plasma_tank_pipeline.py compile lua --window-z 0.8 --window-h 0.22
"""

import argparse
import json
import math
import os
import shutil
import subprocess
import sys
from pathlib import Path

BLENDER_MARK = "__plasma_tank_blender__"
DIRS = {"N": (0, 1), "E": (1, 0), "S": (0, -1), "W": (-1, 0)}


# --------------------------------------------------------------------------------------
# Géométrie partagée (Blender + Lua)
# --------------------------------------------------------------------------------------

def tank_height(cfg):
    return cfg["body_top"] + cfg["dome_h"] + 0.35


def target_z(cfg):
    """Hauteur visée par la caméra (mi-hauteur du silo) : centre l'image sur le silo."""
    return tank_height(cfg) / 2.0


def canvas_px(cfg):
    return int(round(cfg["tile_px"] * cfg["canvas_tiles"]))


def image_geom(cfg):
    """Dimensions du sprite final. Normal : carré, redressé (voir `_load`).
    --raw-image : image du rendu TELLE QUELLE (non redressée, non réduite) ; vs = cos(tilt) est le
    facteur d'écrasement vertical que le sprite conserve alors en jeu."""
    if cfg.get("raw_image"):
        th = math.radians(cfg["tilt"])
        W = int(round(cfg["tile_px"] * cfg["canvas_tiles"] * cfg["supersample"]))
        st = bool(cfg.get("stretch_scene"))
        H = W if st else max(1, round(W * math.cos(th)))
        f = Path(cfg["render_dir"]) / "color" / "tank.png"
        if f.exists():
            try:
                from PIL import Image
                W, H = Image.open(f).size
            except Exception:
                pass
        return {"W": W, "H": H, "ppt": W / cfg["canvas_tiles"], "vs": 1.0 if st else math.cos(th)}
    w = canvas_px(cfg)
    return {"W": w, "H": w, "ppt": float(cfg["tile_px"]), "vs": 1.0}


def sprite_shift(cfg):
    """Décalage (x, y) du sprite en tuiles. Par défaut : le centre de l'image est au-dessus de l'origine de
    Zt*tan(tilt). Avec --keep-camera : déduit de la position réelle de la caméra (camera.json)."""
    vs = image_geom(cfg)["vs"]
    ref = cfg.get("cam_ref")
    if ref:
        return -ref[0], -ref[1] * vs
    return 0.0, -target_z(cfg) * math.tan(math.radians(cfg["tilt"])) * vs


def window_geometry(cfg):
    """Fenêtre : y du centre (tuiles, y vers le bas), tailles en px d'atlas."""
    gm = image_geom(cfg)
    tan = math.tan(math.radians(cfg["tilt"]))
    front = cfg["body_radius"]                 # face avant du fût
    yc = (front - cfg["window_z"] * tan) * gm["vs"]
    ih = max(8, round(cfg["window_h"] * gm["vs"] * gm["ppt"]))
    return {"yc": yc, "ih": ih, "iw": round(gm["ppt"] / 2), "margin": max(2, round(gm["ppt"] / 16))}


# --------------------------------------------------------------------------------------
# Partie Blender
# --------------------------------------------------------------------------------------

def _hex_to_rgb(h):
    h = h.lstrip("#")
    return tuple(int(h[i:i + 2], 16) / 255.0 for i in (0, 2, 4))


def _hex_to_linear(h):
    return tuple(c / 12.92 if c <= 0.04045 else ((c + 0.055) / 1.055) ** 2.4 for c in _hex_to_rgb(h))


def _bl_metal(bpy, name, color_hex, metallic, roughness):
    m = bpy.data.materials.new(name)
    m.use_nodes = True
    b = m.node_tree.nodes.get("Principled BSDF")
    b.inputs["Base Color"].default_value = (*_hex_to_linear(color_hex), 1.0)
    b.inputs["Metallic"].default_value = metallic
    b.inputs["Roughness"].default_value = roughness
    return m


def _bl_emission(bpy, name, rgb, strength):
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


def _bl_apply_stretch(bpy, scene, cfg, th):
    """--stretch-scene : tous les objets du silo sont enfants d'un Empty `pt_root` étiré de 1/cos(tilt) en
    Y et en Z. La caméra inclinée donne alors directement la projection de Factorio (sol carré), sans
    redressement de l'image après coup. Sans l'option, l'Empty éventuel est remis à l'échelle 1."""
    stretch = bool(cfg.get("stretch_scene"))
    root = scene.objects.get("pt_root")
    if stretch and root is None:
        root = bpy.data.objects.new("pt_root", None)  # Empty
        scene.collection.objects.link(root)
        for o in list(scene.objects):
            if o.type == "MESH" and o.parent is None:
                o.parent = root
    if root is not None:
        c = max(1e-3, math.cos(th))
        root.scale = (1.0, 1.0 / c, 1.0 / c) if stretch else (1.0, 1.0, 1.0)


def _bl_camera(bpy, scene, cfg):
    cam = scene.objects.get("pt_cam")
    if cam is None:
        cam = bpy.data.objects.new("pt_cam", bpy.data.cameras.new("pt_cam"))
        scene.collection.objects.link(cam)
    d = cam.data
    d.type = "ORTHO"
    d.ortho_scale = cfg["canvas_tiles"]
    d.sensor_fit = "HORIZONTAL"
    d.clip_start, d.clip_end = 0.1, 200.0
    th = math.radians(cfg["tilt"])
    st = bool(cfg.get("stretch_scene"))
    _bl_apply_stretch(bpy, scene, cfg, th)
    zt = target_z(cfg) / (math.cos(th) if st else 1.0)  # le point visé suit l'étirement en Z
    dist = 40.0
    cam.rotation_euler = (th, 0.0, 0.0)
    cam.location = (0.0, -dist * math.sin(th), zt + dist * math.cos(th))
    rx = int(canvas_px(cfg) * cfg["supersample"])
    scene.render.resolution_x = rx
    scene.render.resolution_y = rx if st else max(1, round(rx * math.cos(th)))
    scene.render.resolution_percentage = 100
    scene.camera = cam


def _bl_render_settings(bpy, scene, cfg):
    r = scene.render
    r.film_transparent = True
    r.image_settings.file_format = "PNG"
    r.image_settings.color_mode = "RGBA"
    r.image_settings.color_depth = "8"
    scene.view_settings.view_transform = "Standard"
    if cfg["engine"].upper() == "CYCLES":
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

    rb, rbody = cfg["base_radius"], cfg["body_radius"]
    top, dh = cfg["body_top"], cfg["dome_h"]
    base_h = 0.35
    pr = cfg["pipe_radius"]
    pz = pr * 1.25  # même hauteur d'axe que les tuyaux

    mats = {
        "metal": _bl_metal(bpy, "pt_metal", cfg["metal_color"], 0.9, 0.38),
        "trim": _bl_metal(bpy, "pt_trim", cfg["trim_color"], 1.0, 0.32),
        "glow": _bl_emission(bpy, "pt_glow", _hex_to_linear(cfg["glow_color"]), cfg["glow_strength"]),
    }

    def finish(obj, name, kind, bevel=0.0):
        obj.name = name
        obj.data.name = name
        obj.data.materials.append(mats[kind])
        obj["pt_kind"] = kind
        if bevel:
            m = obj.modifiers.new("pt_bevel", "BEVEL")
            m.width, m.segments = bevel, 2
        return obj

    def cylinder(name, radius, depth, center, axis, kind, bevel=0.0):
        rot = {"X": (0, math.pi / 2, 0), "Y": (math.pi / 2, 0, 0), "Z": (0, 0, 0)}[axis]
        bpy.ops.mesh.primitive_cylinder_add(vertices=96, radius=radius, depth=depth,
                                            location=center, rotation=rot)
        o = bpy.context.active_object
        bpy.ops.object.shade_smooth()
        return finish(o, name, kind, bevel)

    def sphere(name, scale, center, kind):
        bpy.ops.mesh.primitive_uv_sphere_add(segments=96, ring_count=48, radius=1.0, location=center)
        o = bpy.context.active_object
        o.scale = scale
        bpy.ops.object.shade_smooth()
        return finish(o, name, kind)

    def torus(name, major, minor, z, kind):
        bpy.ops.mesh.primitive_torus_add(major_segments=128, minor_segments=24,
                                         major_radius=major, minor_radius=minor, location=(0, 0, z))
        o = bpy.context.active_object
        bpy.ops.object.shade_smooth()
        return finish(o, name, kind)

    def box(name, size, center, rotz, kind):
        bpy.ops.mesh.primitive_cube_add(size=1.0, location=center)
        o = bpy.context.active_object
        o.scale = size
        o.rotation_euler = (0, 0, rotz)
        return finish(o, name, kind)

    # --- socle ------------------------------------------------------------------------
    cylinder("base", rb, base_h, (0, 0, base_h / 2), "Z", "metal", bevel=0.02)
    torus("base_rim", rb - 0.03, 0.05, base_h, "trim")

    # --- fût principal + colliers ----------------------------------------------------
    z_bot = base_h * 0.5
    cylinder("body", rbody, top - z_bot, (0, 0, (top + z_bot) / 2), "Z", "metal")
    torus("ring_low", rbody + 0.02, 0.09, base_h + 0.20, "trim")
    torus("ring_high", rbody + 0.02, 0.09, top - 0.12, "trim")
    torus("shoulder", rbody, 0.10, top, "trim")

    # --- dôme + noyau de plasma + halo -----------------------------------------------
    sphere("dome", (rbody, rbody, dh), (0, 0, top), "metal")
    core_z = top + dh - 0.10
    sphere("core", (0.5, 0.5, 0.5), (0, 0, core_z), "glow")
    torus("halo", 0.85, 0.05, top + dh * 0.98, "glow")

    # --- fentes verticales de plasma (un espace libre est laissé face caméra pour la fenêtre)
    ns = cfg["slits"]
    z0 = base_h + 0.45
    z1 = top - 0.35
    for k in range(ns):
        a = (k + 0.5) * 2 * math.pi / ns
        box(f"slit_{k}", (0.10, 0.16, z1 - z0),
            (rbody * math.cos(a), rbody * math.sin(a), (z0 + z1) / 2), a, "glow")

    # --- 8 raccords : 2 par côté, aux tuiles -1 et +1 --------------------------------
    for d, (vx, vy) in DIRS.items():
        axis = "X" if d in "EW" else "Y"
        px, py = -vy, vx
        for tag, off in (("a", -1), ("b", 1)):
            def at(dist):
                return (vx * dist + px * off, vy * dist + py * off, pz)
            cylinder(f"port_{d}{tag}", pr, 0.9, at(2.05), axis, "metal")
            cylinder(f"flange_{d}{tag}", pr * 1.3, 0.07, at(2.465), axis, "trim", bevel=0.006)
            cylinder(f"band_{d}{tag}", pr * 1.05, 0.035, at(2.30), axis, "glow")

    # --- lumière / monde / caméra ------------------------------------------------------
    sd = bpy.data.lights.new("pt_sun", "SUN")
    sd.energy, sd.angle = 3.5, math.radians(12)
    sun = bpy.data.objects.new("pt_sun", sd)
    scene.collection.objects.link(sun)
    sun.rotation_euler = Vector((0.5, -0.6, -1.0)).to_track_quat("-Z", "Y").to_euler()

    world = bpy.data.worlds.new("pt_world")
    world.use_nodes = True
    bg = world.node_tree.nodes.get("Background")
    bg.inputs[0].default_value = (0.55, 0.60, 0.72, 1.0)
    bg.inputs[1].default_value = 0.8
    scene.world = world

    _bl_render_settings(bpy, scene, cfg)
    _bl_camera(bpy, scene, cfg)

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
    st = bool(cfg.get("stretch_scene"))
    _bl_apply_stretch(bpy, scene, cfg, th)
    k = 1.0 if st else cos_t  # scène étirée : la projection est déjà celle de Factorio
    p = Vector(ref) - mw.translation
    info = {
        "tilt": math.degrees(th),
        "ortho_scale": cam.data.ortho_scale,
        "ref_dx": p.dot(right),          # décalage du point de référence / centre de l'image (tuiles, +x droite)
        "ref_dy": -p.dot(up) / k,        # idem vers le bas, tuile redressée
    }
    rx = int(round(cfg["tile_px"] * info["ortho_scale"] * cfg["supersample"]))
    scene.render.resolution_x = rx
    scene.render.resolution_y = rx if st else max(1, round(rx * cos_t))
    scene.render.resolution_percentage = 100
    scene.camera = cam
    with open(Path(cfg["workdir"]) / "camera.json", "w", encoding="utf-8") as f:
        json.dump(info, f, indent=2)
    print(f"[camera] gardée telle quelle : inclinaison {info['tilt']:.2f}°, échelle ortho {info['ortho_scale']:.3f}, "
          f"réf ({info['ref_dx']:.3f}, {info['ref_dy']:.3f}) tuiles")
    if abs(right.z) > 0.01 or abs(right.y) > 0.01:
        print("[camera] ATTENTION : rotation latérale détectée, le redressement vertical ne sera pas exact.")
    return info


def blender_task_render(cfg):
    import bpy

    scene = bpy.context.scene
    _bl_render_settings(bpy, scene, cfg)
    if cfg.get("keep_camera"):
        cam = scene.camera or scene.objects.get("pt_cam")
        if cam is None:
            raise SystemExit("Aucune caméra dans le .blend.")
        _bl_keep_camera(bpy, scene, cam, cfg, (0.0, 0.0, 0.0))  # référence : origine de l'entité (sol)
    else:
        _bl_camera(bpy, scene, cfg)

    objs = [o for o in scene.objects if o.type == "MESH"]
    originals = {o.name: o.data.materials[0] for o in objs if o.data.materials}

    black = bpy.data.materials.new("pt_black")
    black.use_nodes = True
    nt = black.node_tree
    nt.nodes.clear()
    em = nt.nodes.new("ShaderNodeEmission")
    em.inputs["Color"].default_value = (0, 0, 0, 1)
    out = nt.nodes.new("ShaderNodeOutputMaterial")
    nt.links.new(em.outputs["Emission"], out.inputs["Surface"])

    for p in cfg["passes"]:
        outdir = Path(cfg["render_dir"]) / p
        outdir.mkdir(parents=True, exist_ok=True)
        for o in objs:
            if not o.data.materials:
                continue
            if p == "glow" and o.get("pt_kind") in ("metal", "trim"):
                o.data.materials[0] = black
            else:
                o.data.materials[0] = originals[o.name]
        target = str(outdir / "tank.png")
        print(f"[render:{p}] -> {target}")
        _bl_save(bpy, scene, target)
    print("[render] terminé")


def blender_main():
    argv = sys.argv[sys.argv.index("--") + 1:]
    task, cfg_path = argv[1], argv[2]
    with open(cfg_path, "r", encoding="utf-8") as f:
        cfg = json.load(f)
    os.chdir(cfg["workdir"])  # tout chemin relatif éventuel reste dans le dossier local
    if task == "blend":
        blender_task_blend(cfg)
    elif task == "render":
        blender_task_render(cfg)
    else:
        raise SystemExit(f"tâche Blender inconnue : {task}")


# --------------------------------------------------------------------------------------
# Étapes Python
# --------------------------------------------------------------------------------------

def find_blender(explicit):
    import glob
    cands = [explicit, os.environ.get("BLENDER"), shutil.which("blender"),
             "/Applications/Blender.app/Contents/MacOS/Blender"]
    pats = [r"C:\Program Files\Blender Foundation\Blender*\blender.exe",
            r"C:\Program Files (x86)\Steam\steamapps\common\Blender\blender.exe",
            os.path.expandvars(r"%LOCALAPPDATA%\Programs\Blender Foundation\Blender*\blender.exe")]
    for pat in pats:
        cands += sorted(glob.glob(pat), reverse=True)
    for c in cands:
        if c and Path(c).exists():
            return str(c)
    raise SystemExit('Blender introuvable : utilise --blender "C:\\...\\blender.exe" ou $env:BLENDER.')


def run_blender(cfg, task, blend_file=None):
    cmd = [find_blender(cfg.get("blender")), "--background", "--factory-startup"]
    if blend_file:
        cmd.append(str(blend_file))
    cmd += ["--python", os.path.abspath(__file__), "--", BLENDER_MARK, task,
            str(Path(cfg["workdir"]) / "config.json")]
    print("[blender]", " ".join(cmd))
    subprocess.run(cmd, check=True, cwd=cfg["workdir"])


def step_blend(cfg):
    (Path(cfg["workdir"]) / "camera.json").unlink(missing_ok=True)  # la caméra repart de la config
    (Path(cfg["workdir"]) / ANGLE_FILE).write_text(json.dumps({"tilt": cfg["tilt"]}), encoding="utf-8")
    print(f"[blend] angle de caméra mémorisé : {cfg['tilt']}°")
    run_blender(cfg, "blend")


def step_render(cfg):
    if not Path(cfg["blend_file"]).exists():
        raise SystemExit(f"{cfg['blend_file']} n'existe pas : lance d'abord `blend`.")
    run_blender(cfg, "render", blend_file=cfg["blend_file"])
    for p in cfg["passes"]:
        target = Path(cfg["render_dir"]) / p / "tank.png"
        if target.exists():
            continue
        # rendu égaré ? on regarde aux endroits habituels et on le rapatrie dans le dossier local
        wd_name = Path(cfg["workdir"]).name
        for base in (Path.cwd(), Path(Path(cfg["workdir"]).anchor), Path(cfg["blend_file"]).parent):
            cand = base / wd_name / "renders" / p / "tank.png"
            if cand.exists() and cand.resolve() != target.resolve():
                target.parent.mkdir(parents=True, exist_ok=True)
                shutil.move(str(cand), str(target))
                print(f"[render] rendu retrouvé dans {cand} -> déplacé vers {target}")
                break
        else:
            print(f"[render] ATTENTION : rendu absent : {target}")


def _load(cfg, pass_name):
    from PIL import Image
    p = Path(cfg["render_dir"]) / pass_name / "tank.png"
    if not p.exists():
        raise SystemExit(f"Rendu manquant : {p} (lance `render`).")
    if cfg.get("raw_image"):
        return Image.open(p).convert("RGBA")  # aucune modification de l'image
    w = canvas_px(cfg)
    # rendu normal : écrasé par cos(tilt), on le redresse ; avec --stretch-scene il est déjà carré et on ne fait
    # que réduire le suréchantillonnage (alpha pré-multiplié => pas de halo)
    return Image.open(p).convert("RGBa").resize((w, w), Image.LANCZOS).convert("RGBA")


def _glow_rgb(glow):
    from PIL import Image, ImageChops
    r, g, b, a = glow.split()
    return Image.merge("RGB", (ImageChops.multiply(r, a), ImageChops.multiply(g, a), ImageChops.multiply(b, a)))


def _window_images(cfg):
    """Petite fenêtre : cadre sombre à liseré lumineux, fond de fluide, flux et flux gazeux."""
    from PIL import Image, ImageDraw, ImageFilter
    g = window_geometry(cfg)
    iw, ih, m = g["iw"], g["ih"], g["margin"]
    glow = tuple(int(c * 255) for c in _hex_to_rgb(cfg["glow_color"]))

    bg = Image.new("RGBA", (iw + 2 * m, ih + 2 * m), (0, 0, 0, 0))
    d = ImageDraw.Draw(bg)
    d.rounded_rectangle([0, 0, iw + 2 * m - 1, ih + 2 * m - 1], radius=5,
                        fill=(14, 12, 20, 255), outline=glow + (255,), width=2)
    d.rectangle([m, m, iw + m - 1, ih + m - 1], fill=(26, 20, 36, 255))

    fluid_bg = Image.new("RGBA", (iw, ih), (255, 255, 255, 255))

    flow = Image.new("RGBA", (iw * 3, ih), (0, 0, 0, 0))
    d = ImageDraw.Draw(flow)
    for x in range(-ih, iw * 3, 14):
        d.polygon([(x, ih), (x + 5, ih), (x + 5 + ih // 2, 0), (x + ih // 2, 0)], fill=(255, 255, 255, 70))
    flow = flow.filter(ImageFilter.GaussianBlur(0.8))

    frames = 8
    gas = Image.new("RGBA", (iw * frames, ih), (0, 0, 0, 0))
    for f in range(frames):
        cell = Image.new("RGBA", (iw, ih), (0, 0, 0, 0))
        d = ImageDraw.Draw(cell)
        for k in range(7):
            x = (k * 9 + f * 4) % iw
            y = (k * 5 + f * 2) % max(1, ih - 4)
            d.ellipse([x - 5, y, x + 5, y + 5], fill=(255, 255, 255, 80))
        gas.paste(cell.filter(ImageFilter.GaussianBlur(1.4)), (f * iw, 0))
    return bg, fluid_bg, flow, gas


def _window_center_px(cfg):
    """Centre (x, y) de la fenêtre dans l'image du sprite, en pixels d'atlas."""
    gm = image_geom(cfg)
    sx, sy = sprite_shift(cfg)
    ppt = gm["ppt"]
    return gm["W"] / 2 - sx * ppt, gm["H"] / 2 - sy * ppt + window_geometry(cfg)["yc"] * ppt


def _punch_window(img, cfg):
    """Rend transparente l'ouverture de la fenêtre : le jeu dessine la fenêtre SOUS le sprite principal,
    un corps opaque la cacherait entièrement."""
    from PIL import Image, ImageDraw, ImageChops
    g = window_geometry(cfg)
    cx, cy = _window_center_px(cfg)
    hw = (g["iw"] + 2 * g["margin"]) / 2
    hh = (g["ih"] + 2 * g["margin"]) / 2
    mask = Image.new("L", img.size, 0)
    ImageDraw.Draw(mask).rounded_rectangle([cx - hw, cy - hh, cx + hw - 1, cy + hh - 1], radius=5, fill=255)
    r, g_, b, a = img.split()
    a = ImageChops.multiply(a, ImageChops.invert(mask))
    return Image.merge("RGBA", (r, g_, b, a))


def step_compile(cfg):
    try:
        from PIL import Image, ImageChops, ImageFilter
    except ImportError:
        raise SystemExit("Pillow manquant : pip install pillow")

    out = Path(cfg["atlas_dir"])
    out.mkdir(parents=True, exist_ok=True)
    name = cfg["entity_name"]
    gm = image_geom(cfg)
    W, H = gm["W"], gm["H"]
    f = gm["ppt"] / cfg["tile_px"]  # facteur de taille des réglages en px (1 sauf --raw-image)
    saved = []

    main = _load(cfg, "color") if "color" in cfg["passes"] else None
    glow = _load(cfg, "glow") if "glow" in cfg["passes"] else None

    if glow is not None:  # on ne garde que les pixels émissifs
        r, g, b, a = glow.split()
        lum = ImageChops.lighter(ImageChops.lighter(r, g), b)
        glow = Image.merge("RGBA", (r, g, b, ImageChops.multiply(a, lum)))

    if cfg["window_hole"]:
        if main is not None:
            main = _punch_window(main, cfg)
        if glow is not None:
            glow = _punch_window(glow, cfg)

    shadow = None
    if main is not None:
        main.save(out / f"{name}.png"); saved.append(f"{name}.png")
        if cfg["shadow"]:
            dx, dy = (round(v * f) for v in cfg["shadow_offset"])
            sil = main.split()[3].point(lambda v: int(v * cfg["shadow_opacity"]))
            sh = Image.new("RGBA", (W, H), (0, 0, 0, 0)); sh.putalpha(sil)
            moved = Image.new("RGBA", (W, H), (0, 0, 0, 0)); moved.paste(sh, (dx, dy))
            shadow = moved.filter(ImageFilter.GaussianBlur(cfg["shadow_blur"] * f))
            shadow.save(out / f"{name}-shadow.png"); saved.append(f"{name}-shadow.png")
    if glow is not None:
        glow.save(out / f"{name}-glow.png"); saved.append(f"{name}-glow.png")

    bg, fluid_bg, flow, gas = _window_images(cfg)
    for img, suffix in ((bg, "window-background"), (fluid_bg, "fluid-background"),
                        (flow, "flow"), (gas, "gas-flow")):
        img.save(out / f"{name}-{suffix}.png"); saved.append(f"{name}-{suffix}.png")

    # --- preview : ombre, fenêtre à moitié remplie (sous le corps), corps, glow ----------
    sheet = Image.new("RGBA", (W, H), (58, 62, 68, 255))
    if shadow is not None:
        sheet = Image.alpha_composite(sheet, shadow)
    g = window_geometry(cfg)
    cx, cy = _window_center_px(cfg)
    sheet.alpha_composite(bg, (int(cx - bg.width / 2), int(cy - bg.height / 2)))
    fill_h = int(g["ih"] * 0.6)
    fluid = Image.new("RGBA", (g["iw"], fill_h),
                      tuple(int(c * 255) for c in _hex_to_rgb(cfg["glow_color"])) + (230,))
    sheet.alpha_composite(fluid, (int(cx - g["iw"] / 2), int(cy + g["ih"] / 2 - fill_h)))
    if main is not None:
        sheet = Image.alpha_composite(sheet, main)
    if glow is not None:
        sheet = ImageChops.add(sheet.convert("RGB"), _glow_rgb(glow)).convert("RGBA")
    sheet.convert("RGB").save(out / "preview.png"); saved.append("preview.png")

    # --- icône 64x64 -----------------------------------------------------------------
    if cfg["icon"] and main is not None:
        icon = main.copy()
        if glow is not None:
            rgb = ImageChops.add(icon.convert("RGB"), _glow_rgb(glow))
            icon = Image.merge("RGBA", (*rgb.split(), main.split()[3]))
        bb = icon.getbbox()
        if bb:
            icon = icon.crop(bb)
        s = max(icon.size)
        sq = Image.new("RGBA", (s, s), (0, 0, 0, 0))
        sq.paste(icon, ((s - icon.width) // 2, (s - icon.height) // 2))
        sq.resize((64, 64), Image.LANCZOS).save(out / f"{name}-icon.png"); saved.append(f"{name}-icon.png")

    for s_ in saved:
        print(f"[compile] {out / s_}")


# --------------------------------------------------------------------------------------
# Lua (entity uniquement)
# --------------------------------------------------------------------------------------

def step_lua(cfg):
    gm = image_geom(cfg)
    W, H = gm["W"], gm["H"]
    scale = 32.0 / gm["ppt"]
    ent = cfg["entity_name"]
    gfx = cfg["gfx_path"].format(mod=cfg["mod_name"], name=ent)
    if not gfx.endswith("/"):
        gfx += "/"
    g = window_geometry(cfg)
    shift_x, shift_y = (round(v, 4) for v in sprite_shift(cfg))
    half_h = g["ih"] / gm["ppt"] / 2
    y1, y2 = round(g["yc"] - half_h, 4), round(g["yc"] + half_h, 4)
    half_w = round(g["iw"] * scale / 64, 4)  # largeur réelle de la fenêtre / 2 (en tuiles)
    cat = cfg["connection_category"]

    layers = []
    if "color" in cfg["passes"]:
        layers.append(f'make("{ent}.png")')
    if "glow" in cfg["passes"]:
        layers.append(f'make("{ent}-glow.png", {{ draw_as_glow = true }})')
    if cfg["shadow"] and "color" in cfg["passes"]:
        layers.append(f'make("{ent}-shadow.png", {{ draw_as_shadow = true }})')
    layers_txt = ",\n      ".join(layers)

    conns = []
    for dname, (pos_list) in (
        ("north", [(-1, -3), (1, -3)]),
        ("east", [(3, -1), (3, 1)]),
        ("south", [(-1, 3), (1, 3)]),
        ("west", [(-3, -1), (-3, 1)]),
    ):
        for (x, y) in pos_list:
            conns.append(f'        {{ direction = defines.direction.{dname}, position = {{ {x}, {y} }}, '
                         f'connection_category = "{cat}" }},')
    conns_txt = "\n".join(conns)

    flt = f'\n      filter = "{cfg["fluid"]}",' if cfg["fluid"] else ""
    icon = f'\n    icon = GFX .. "{ent}-icon.png",\n    icon_size = 64,' if cfg["icon"] else ""
    ih, iw, m = g["ih"], g["iw"], g["margin"]
    r = cfg["base_radius"] - 0.1

    lua = f'''-- ----------------------------------------------------------------------------
-- {ent} : ENTITY `storage-tank` 5x5, 2 connexions par côté (Factorio 2.x)
-- Fichier généré par plasma_tank_pipeline.py -- relancer `lua` plutôt que d'éditer à la main.
-- Ne contient QUE l'entité (item, recette, fluide : ailleurs).
-- ----------------------------------------------------------------------------

local GFX = "{gfx}"

-- Sprite principal : 3 couches (corps, lueur, ombre), identique dans les 4 orientations
-- (le silo est symétrique : ses 8 connexions sont les mêmes quelle que soit la rotation).
local function make(file, extra)
  local s = {{
    filename = GFX .. file,
    priority = "extra-high",
    width = {W},
    height = {H},
    scale = {scale:g},
    shift = {{ {shift_x}, {shift_y} }},
  }}
  for k, v in pairs(extra or {{}}) do s[k] = v end
  return s
end

local function tank_sprite()
  return {{
    layers = {{
      {layers_txt}
    }}
  }}
end

data:extend({{
  {{
    type = "storage-tank",
    name = "{ent}",{icon}
    flags = {{ "placeable-neutral", "player-creation" }},
    minable = {{ mining_time = 0.5, result = "{ent}" }},
    max_health = {cfg["health"]},
    corpse = "medium-remnants",
    dying_explosion = "medium-explosion",
    collision_box = {{ {{ -{r:g}, -{r:g} }}, {{ {r:g}, {r:g} }} }},
    selection_box = {{ {{ -2.5, -2.5 }}, {{ 2.5, 2.5 }} }},
    drawing_box_vertical_extension = 1.5,

    fluid_box = {{
      volume = {cfg["volume"]},{flt}
      pipe_connections = {{
{conns_txt}
      }},
    }},

    -- petite fenêtre sur la face avant (l'abscisse est ignorée par le jeu : seule la plage verticale compte)
    window_bounding_box = {{ {{ -{half_w:g}, {y1} }}, {{ {half_w:g}, {y2} }} }},
    flow_length_in_ticks = 360,
    two_direction_only = false,

    pictures = {{
      picture = {{
        north = tank_sprite(),
        east = tank_sprite(),
        south = tank_sprite(),
        west = tank_sprite(),
      }},
      window_background = {{
        filename = GFX .. "{ent}-window-background.png",
        priority = "extra-high",
        width = {iw + 2 * m},
        height = {ih + 2 * m},
        scale = {scale:g},
      }},
      fluid_background = {{
        filename = GFX .. "{ent}-fluid-background.png",
        priority = "extra-high",
        width = {iw},
        height = {ih},
        scale = {scale:g},
      }},
      flow_sprite = {{
        filename = GFX .. "{ent}-flow.png",
        priority = "extra-high",
        width = {iw * 3},
        height = {ih},
        scale = {scale:g},
      }},
      gas_flow = {{
        filename = GFX .. "{ent}-gas-flow.png",
        priority = "extra-high",
        line_length = 8,
        frame_count = 8,
        width = {iw},
        height = {ih},
        animation_speed = 0.25,
        scale = {scale:g},
      }},
    }},
  }},
}})
'''
    outp = Path(cfg["lua_file"])
    outp.parent.mkdir(parents=True, exist_ok=True)
    outp.write_text(lua, encoding="utf-8")
    print(f"[lua] {outp}")


# --------------------------------------------------------------------------------------
# CLI
# --------------------------------------------------------------------------------------

def build_parser():
    p = argparse.ArgumentParser(description="Pipeline Blender -> sprites -> Lua : silo à plasma 5x5 (Factorio 2.x).",
                                formatter_class=argparse.ArgumentDefaultsHelpFormatter)
    p.add_argument("steps", nargs="+", choices=["blend", "render", "compile", "lua", "all"])

    g = p.add_argument_group("chemins")
    g.add_argument("--workdir", default=None, help="défaut : <dossier du script>/plasma_tank_build")
    g.add_argument("--blend-file"); g.add_argument("--render-dir"); g.add_argument("--atlas-dir")
    g.add_argument("--lua-file"); g.add_argument("--blender")

    g = p.add_argument_group("rendu")
    g.add_argument("--stretch-scene", action="store_true",
                   help="étire la scène (Y et Z x 1/cos(tilt)) au lieu de redresser l'image : rendu carré, "
                        "pas de redressement dans compile. À mettre sur render, compile et lua.")
    g.add_argument("--keep-camera", action="store_true",
                   help="utiliser la caméra du .blend telle que réglée à la main (render, compile, lua : même option)")
    g.add_argument("--raw-image", action="store_true",
                   help="compile : garde l'image du rendu telle quelle (ni redressement, ni réduction). "
                        "Le sprite reste donc écrasé verticalement (cos(tilt)) en jeu. À mettre sur compile ET lua.")
    g.add_argument("--passes", default="color,glow")
    g.add_argument("--tile-px", type=int, default=64, help="pixels par tuile (64 => scale 0.5)")
    g.add_argument("--canvas-tiles", type=int, default=8, help="taille du sprite en tuiles (marge pour l'ombre)")
    g.add_argument("--supersample", type=int, default=2)
    g.add_argument("--camera-angle", "--tilt", dest="tilt", type=float, default=None,
                   help="angle de la caméra en degrés depuis la verticale (0 = vue de dessus). Défini à l'étape "
                        "`blend` et mémorisé pour render/compile/lua ; si on le redonne plus tard il l'emporte. "
                        "Sans valeur : celle du dernier `blend`, sinon 30.")
    g.add_argument("--engine", default="CYCLES")
    g.add_argument("--samples", type=int, default=64)

    g = p.add_argument_group("style du silo")
    g.add_argument("--base-radius", type=float, default=2.45, help="rayon du socle (max 2.5 pour tenir dans 5x5)")
    g.add_argument("--body-radius", type=float, default=2.2, help="rayon du fût")
    g.add_argument("--body-top", type=float, default=2.0, help="hauteur du fût (début du dôme)")
    g.add_argument("--dome-h", type=float, default=0.8, help="hauteur du dôme")
    g.add_argument("--slits", type=int, default=12, help="fentes verticales de plasma autour du fût")
    g.add_argument("--pipe-radius", type=float, default=0.2, help="rayon des raccords (= celui des tuyaux)")
    g.add_argument("--metal-color", default="#1c2030")
    g.add_argument("--trim-color", default="#5a6275")
    g.add_argument("--glow-color", default="#c05bff")
    g.add_argument("--glow-strength", type=float, default=3.0)

    g = p.add_argument_group("fenêtre (petite)")
    g.add_argument("--window-h", type=float, default=0.28, help="hauteur intérieure en tuiles (largeur fixe : 32 px d'atlas)")
    g.add_argument("--no-window-hole", action="store_true",
                   help="ne pas percer le sprite à l'emplacement de la fenêtre")
    g.add_argument("--window-z", type=float, default=1.1, help="hauteur de la fenêtre sur le corps (position verticale)")

    g = p.add_argument_group("ombre")
    g.add_argument("--no-shadow", action="store_true")
    g.add_argument("--shadow-offset", default="36,26")
    g.add_argument("--shadow-blur", type=float, default=6.0)
    g.add_argument("--shadow-opacity", type=float, default=0.42)
    g.add_argument("--no-icon", action="store_true")

    g = p.add_argument_group("entité Lua")
    g.add_argument("--entity-name", default="plasma-tank")
    g.add_argument("--mod-name", default="space-mod")
    g.add_argument("--gfx-path", default="__{mod}__/graphics/entity/{name}/")
    g.add_argument("--fluid", default="", help="filtre la fluide (ex: plasma)")
    g.add_argument("--connection-category", default="plasma")
    g.add_argument("--volume", type=int, default=70000, help="capacité (vanilla 3x3 : 25000)")
    g.add_argument("--health", type=int, default=600)
    return p


ANGLE_FILE = "camera_angle.json"
DEFAULT_ANGLE = 30.0


def _saved_angle(wd):
    f = Path(wd) / ANGLE_FILE
    try:
        return float(json.loads(f.read_text(encoding="utf-8"))["tilt"])
    except Exception:
        return None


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
    wd = Path(a.workdir).resolve() if a.workdir else Path(__file__).resolve().parent / "plasma_tank_build"
    dx, dy = (int(v) for v in a.shadow_offset.split(","))
    res = lambda v, d: str(Path(v).resolve()) if v else str(d)
    if a.tilt is not None:
        tilt, tilt_src = a.tilt, "option"
    elif _saved_angle(wd) is not None:
        tilt, tilt_src = _saved_angle(wd), "dernier blend"
    else:
        tilt, tilt_src = DEFAULT_ANGLE, "défaut"
    if not (0.0 <= tilt < 85.0):
        raise SystemExit(f"Angle de caméra invalide : {tilt} (attendu : 0 <= angle < 85).")
    cfg = {
        "workdir": str(wd),
        "blend_file": res(a.blend_file, wd / "plasma_tank.blend"),
        "render_dir": res(a.render_dir, wd / "renders"),
        "atlas_dir": res(a.atlas_dir, wd / "atlas"),
        "lua_file": res(a.lua_file, wd / f"{a.entity_name}.lua"),
        "blender": a.blender,
        "passes": [x.strip() for x in a.passes.split(",") if x.strip()],
        "tile_px": a.tile_px, "canvas_tiles": a.canvas_tiles, "supersample": a.supersample,
        "tilt": tilt, "tilt_src": tilt_src, "engine": a.engine, "samples": a.samples,
        "base_radius": min(a.base_radius, 2.5), "body_radius": a.body_radius, "body_top": a.body_top,
        "dome_h": a.dome_h, "slits": a.slits,
        "pipe_radius": a.pipe_radius, "metal_color": a.metal_color, "trim_color": a.trim_color,
        "glow_color": a.glow_color, "glow_strength": a.glow_strength,
        "window_h": a.window_h, "window_z": a.window_z, "window_hole": not a.no_window_hole,
        "shadow": not a.no_shadow, "shadow_offset": [dx, dy], "shadow_blur": a.shadow_blur,
        "shadow_opacity": a.shadow_opacity, "icon": not a.no_icon,
        "entity_name": a.entity_name, "mod_name": a.mod_name, "gfx_path": a.gfx_path,
        "fluid": a.fluid, "connection_category": a.connection_category,
        "volume": a.volume, "health": a.health,
        "keep_camera": a.keep_camera, "cam_ref": None, "raw_image": a.raw_image, "stretch_scene": a.stretch_scene,
    }
    apply_camera_json(cfg)
    return cfg


def main():
    args = build_parser().parse_args()
    cfg = make_config(args)
    Path(cfg["workdir"]).mkdir(parents=True, exist_ok=True)
    with open(Path(cfg["workdir"]) / "config.json", "w", encoding="utf-8") as f:
        json.dump(cfg, f, indent=2)
    steps = ["blend", "render", "compile", "lua"] if "all" in args.steps else args.steps
    print(f"[camera] angle d'inclinaison : {cfg['tilt']}° ({cfg['tilt_src']})")
    for s in steps:
        print(f"=== étape : {s} ===")
        {"blend": step_blend, "render": step_render, "compile": step_compile, "lua": step_lua}[s](cfg)
        if s == "render":
            apply_camera_json(cfg)  # compile/lua enchaînés utilisent la caméra mesurée
    if cfg["keep_camera"] and cfg["cam_ref"] is None and any(x in steps for x in ("compile", "lua")):
        print("ATTENTION : --keep-camera mais camera.json est absent : lance d'abord `render --keep-camera`.")


if __name__ == "__main__":
    if BLENDER_MARK in sys.argv:
        blender_main()
    else:
        main()
