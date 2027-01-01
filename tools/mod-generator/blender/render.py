"""Rendu Blender d'une spec JSON (item) -> PNG RGBA transparent.

Usage (lancé par build.py, pas à la main) :
    blender -b --factory-startup -P blender/render.py -- spec.json out.png [--size 256] [--samples 128]
"""
import argparse
import json
import os
import sys

# --- chemins : Blender n'ajoute pas le dossier du script au sys.path -------------
try:
    HERE = os.path.dirname(os.path.abspath(__file__))
except NameError:  # __file__ absent selon la version
    i = max(sys.argv.index(f) for f in ("-P", "--python") if f in sys.argv)
    HERE = os.path.dirname(os.path.abspath(sys.argv[i + 1]))
ROOT = os.path.dirname(HERE)
for p in (HERE, ROOT):
    if p not in sys.path:
        sys.path.insert(0, p)

import bpy  # noqa: E402

from pipeline.spec import validate_spec  # noqa: E402
import scene_build  # noqa: E402
import rig  # noqa: E402


def parse_args():
    argv = sys.argv[sys.argv.index("--") + 1:] if "--" in sys.argv else []
    ap = argparse.ArgumentParser()
    ap.add_argument("spec")
    ap.add_argument("out")
    ap.add_argument("--size", type=int, default=256)
    ap.add_argument("--samples", type=int, default=128)
    ap.add_argument("--save-blend", default=None, help="sauvegarde aussi la scène .blend (debug)")
    return ap.parse_args(argv)


def main():
    args = parse_args()
    with open(args.spec, encoding="utf-8") as f:
        spec = json.load(f)
    errors = validate_spec(spec)
    if errors:
        print("[erreur] spec invalide:\n  " + "\n  ".join(errors))
        sys.exit(1)

    bpy.ops.wm.read_factory_settings(use_empty=True)
    scene = bpy.context.scene

    objects, _, _ = scene_build.build_objects(spec, scene)
    points = [o.matrix_world @ v.co for o in objects for v in o.data.vertices]

    rig.setup_world(scene)
    right, up, back, _ = rig.camera_frame(spec.get("view"))
    rig.setup_lights(scene, right, up, back)
    rig.setup_camera(scene, points, spec.get("view"))
    scene_build.configure_render(scene, args.size, args.size, args.samples, os.path.abspath(args.out))

    if args.save_blend:
        bpy.ops.wm.save_as_mainfile(filepath=os.path.abspath(args.save_blend))
    bpy.ops.render.render(write_still=True)
    print(f"[ok] {args.out}")


main()
