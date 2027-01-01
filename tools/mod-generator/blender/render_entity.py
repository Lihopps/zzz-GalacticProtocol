"""Rendu Blender d'une ENTITÉ : toutes les images, orientations et calques.

Usage (lancé par build.py) :
    blender -b --factory-startup -P blender/render_entity.py -- job.json

Calques rendus pour chaque image :
    main   : la machine, éclairage du rig
    glow   : uniquement les pièces émissives (le reste est un "holdout" transparent)
    shadow : ombre projetée au sol (objets invisibles pour la caméra, plan 'shadow catcher')
Sortie : <out_dir>/<état>/<direction>/<calque>/<NNN>.png  (non étiré, sur-échantillonné)
"""
import json
import math
import os
import sys

try:
    HERE = os.path.dirname(os.path.abspath(__file__))
except NameError:
    i = max(sys.argv.index(f) for f in ("-P", "--python") if f in sys.argv)
    HERE = os.path.dirname(os.path.abspath(sys.argv[i + 1]))
ROOT = os.path.dirname(HERE)
for p in (HERE, ROOT):
    if p not in sys.path:
        sys.path.insert(0, p)

import bpy  # noqa: E402
from mathutils import Matrix, Vector  # noqa: E402

from pipeline.spec import validate_spec  # noqa: E402
import scene_build as sb  # noqa: E402
import materials  # noqa: E402
import rig  # noqa: E402

SHADOW_SUN = {"energy": 3.0, "angle": 0.12, "color": (1.0, 1.0, 1.0)}
GLOW_MIN = 0.5      # une pièce "brille" si son émission de repos >= GLOW_MIN


def _fresh_material(name):
    m = bpy.data.materials.new(name)
    m.use_nodes = True
    for n in list(m.node_tree.nodes):
        m.node_tree.nodes.remove(n)
    return m, m.node_tree.nodes, m.node_tree.links


def holdout_material():
    m, nodes, links = _fresh_material("holdout")
    out, h = nodes.new("ShaderNodeOutputMaterial"), nodes.new("ShaderNodeHoldout")
    links.new(h.outputs["Holdout"], out.inputs["Surface"])
    return m


def glow_material(rgba):
    m, nodes, links = _fresh_material("glow")
    out, em = nodes.new("ShaderNodeOutputMaterial"), nodes.new("ShaderNodeEmission")
    em.inputs["Color"].default_value = rgba
    links.new(em.outputs["Emission"], out.inputs["Surface"])
    return m, em.inputs["Strength"]


def main():
    argv = sys.argv[sys.argv.index("--") + 1:]
    with open(argv[0], encoding="utf-8") as f:
        job = json.load(f)
    with open(job["spec"], encoding="utf-8") as f:
        spec = json.load(f)
    errors = validate_spec(spec)
    if errors:
        print("[erreur] spec invalide:\n  " + "\n  ".join(errors))
        sys.exit(1)

    bpy.ops.wm.read_factory_settings(use_empty=True)
    scene = bpy.context.scene
    tw, th = job["tiles"]
    pad, extra, elev = job["pad"], job["extra"], job["elevation"]

    objects, instances, infos = sb.build_objects(spec, scene)

    # ---- mise à l'échelle sur l'emprise (pose de repos) : pieds de la machine à z=0, centrée
    pts = [o.matrix_world @ v.co for o in objects for v in o.data.vertices]
    mn = Vector((min(p.x for p in pts), min(p.y for p in pts), min(p.z for p in pts)))
    mx = Vector((max(p.x for p in pts), max(p.y for p in pts), max(p.z for p in pts)))
    fit = [tw * job["fill"] / max(mx.x - mn.x, 1e-6), th * job["fill"] / max(mx.y - mn.y, 1e-6)]
    scale = min(fit)
    G0 = Matrix.Scale(scale, 4) @ Matrix.Translation(Vector((-(mn.x + mx.x) / 2, -(mn.y + mx.y) / 2, -mn.z)))
    print(f"[info] échelle {scale:.3f} ; hauteur {scale * (mx.z - mn.z):.2f} unités")

    # ---- rig : caméra orthographique, 1 case = ppt px, sol carré (étirement vertical fait en post)
    right, up, back, quat = rig.camera_frame({"elevation": elev, "azimuth": job["azimuth"]})
    rig.setup_world(scene)
    bg = next(n for n in scene.world.node_tree.nodes if n.type == "BACKGROUND")
    main_lights = rig.setup_lights(scene, right, up, back)
    shadow_light = rig._add_sun(scene, "shadow", {"dir": rig.KEY["dir"], **SHADOW_SUN}, right, up, back)

    cd = bpy.data.cameras.new("cam")
    cd.type, cd.sensor_fit = "ORTHO", "HORIZONTAL"
    cd.ortho_scale = tw + 2 * pad
    cd.clip_start, cd.clip_end = 0.1, 500.0
    cam = bpy.data.objects.new("cam", cd)
    scene.collection.objects.link(cam)
    cam.location = up * (extra / 2 * math.sin(math.radians(elev))) + back * 60
    cam.rotation_euler = quat.to_euler()
    scene.camera = cam

    me = bpy.data.meshes.new("ground")
    me.from_pydata([(-80, -80, -0.002), (80, -80, -0.002), (80, 80, -0.002), (-80, 80, -0.002)], [], [(0, 1, 2, 3)])
    ground = bpy.data.objects.new("ground", me)
    scene.collection.objects.link(ground)
    ground.is_shadow_catcher = True

    # ---- matériaux des calques
    hole = holdout_material()
    for info in infos:
        info["main"] = info["mesh"].materials[0]
        info["glow_on"] = info["emit_base"] >= GLOW_MIN
        if info["glow_on"]:
            info["glow"], info["glow_in"] = glow_material(materials.hex_to_linear(info["part"].get("color", "#888888")))
        else:
            info["glow"] = hole

    sb.configure_render(scene, job["raw_size"][0], job["raw_size"][1], job["samples"], "")
    samples = {"main": job["samples"], "glow": job["glow_samples"], "shadow": job["shadow_samples"]}

    def set_pass(name):
        for lt in main_lights:
            lt.hide_render = name != "main"
        shadow_light.hide_render = name != "shadow"
        bg.inputs["Strength"].default_value = rig.WORLD["strength"] if name == "main" else 0.0
        ground.hide_render = name != "shadow"
        for o in objects:
            o.visible_camera = name != "shadow"
        for info in infos:
            info["mesh"].materials[0] = info["glow"] if name == "glow" else info["main"]
        scene.cycles.samples = samples[name]

    def anim_of(part):
        return part.get("anim") if job["use_anim"] else None

    def pose(t, rot_z, emit_scale):
        G = Matrix.Rotation(math.radians(rot_z), 4, "Z") @ G0
        for inst in instances:
            inst["obj"].matrix_world = G @ inst["pre"] @ inst["base"] @ sb.anim_matrix(anim_of(inst["part"]), t)
        for info in infos:
            if info["emit_base"] > 0:
                s = info["emit_base"] * emit_scale * sb.pulse_factor(anim_of(info["part"]), t)
                materials.set_emission_strength(info["main"], s)
                if info["glow_on"]:
                    info["glow_in"].default_value = min(1.0, s * job["glow_gain"])

    out_dir = job["out_dir"]
    for r in job["renders"]:
        n = len(r["times"])
        for idx, t in enumerate(r["times"]):
            pose(t, r["rot_z"], r["emit_scale"])
            for layer in r["layers"]:
                path = os.path.join(out_dir, r["state"], r["dir"], layer, f"{idx:03d}.png")
                os.makedirs(os.path.dirname(path), exist_ok=True)
                set_pass(layer)
                scene.render.filepath = path
                bpy.ops.render.render(write_still=True)
            print(f"[frame] {r['state']}/{r['dir']} {idx + 1}/{n}", flush=True)
    print("[ok] entité rendue")


main()
