"""Rig de rendu FIXE : caméra orthographique, éclairage haut-gauche, monde doux.

C'est ce fichier qui garantit la cohérence visuelle entre tous les items.
Toute modification ici invalide le cache (tout sera re-rendu).
"""
import math

import bpy
from mathutils import Vector

DEFAULT_VIEW = {"elevation": 40.0, "azimuth": 25.0}

# Lumières "soleil" (force en W/m², angle = douceur des ombres, en radians)
KEY = {"dir": (-0.8, 1.0, 0.7), "energy": 4.6, "angle": 0.18, "color": (1.00, 0.96, 0.90)}
FILL = {"dir": (1.0, -0.2, 0.8), "energy": 0.6, "angle": 0.50, "color": (0.82, 0.88, 1.00)}
RIM = {"dir": (0.8, 0.6, -1.0), "energy": 1.4, "angle": 0.10, "color": (1.00, 0.95, 0.90)}
WORLD = {"color": (0.80, 0.82, 0.86, 1.0), "strength": 0.25}


def camera_frame(view):
    """Retourne (right, up, back) : axes de la caméra dans le monde."""
    view = {**DEFAULT_VIEW, **(view or {})}
    el, az = math.radians(view["elevation"]), math.radians(view["azimuth"])
    back = Vector((math.sin(az) * math.cos(el), -math.cos(az) * math.cos(el), math.sin(el)))
    quat = (-back).to_track_quat("-Z", "Y")
    return quat @ Vector((1, 0, 0)), quat @ Vector((0, 1, 0)), back, quat


def setup_world(scene):
    world = bpy.data.worlds.new("rig_world")
    world.use_nodes = True
    bg = next((n for n in world.node_tree.nodes if n.type == "BACKGROUND"), None)
    if bg is None:
        bg = world.node_tree.nodes.new("ShaderNodeBackground")
    bg.inputs["Color"].default_value = WORLD["color"]
    bg.inputs["Strength"].default_value = WORLD["strength"]
    scene.world = world


def _add_sun(scene, name, cfg, right, up, back):
    to_light = (right * cfg["dir"][0] + up * cfg["dir"][1] + back * cfg["dir"][2]).normalized()
    data = bpy.data.lights.new(name, "SUN")
    data.energy = cfg["energy"]
    data.angle = cfg["angle"]
    data.color = cfg["color"]
    obj = bpy.data.objects.new(name, data)
    scene.collection.objects.link(obj)
    obj.rotation_euler = (-to_light).to_track_quat("-Z", "Y").to_euler()
    return obj


def setup_lights(scene, right, up, back):
    return [_add_sun(scene, "key", KEY, right, up, back),
            _add_sun(scene, "fill", FILL, right, up, back),
            _add_sun(scene, "rim", RIM, right, up, back)]


def setup_camera(scene, points, view):
    """Caméra orthographique cadrée automatiquement sur les points (coordonnées monde)."""
    right, up, back, quat = camera_frame(view)
    us = [p.dot(right) for p in points]
    ws = [p.dot(up) for p in points]
    cu, cw = (max(us) + min(us)) / 2, (max(ws) + min(ws)) / 2
    span = max(max(us) - min(us), max(ws) - min(ws), 0.01)

    data = bpy.data.cameras.new("cam")
    data.type = "ORTHO"
    data.ortho_scale = span * 1.12
    data.clip_start = 0.1
    data.clip_end = 200.0
    cam = bpy.data.objects.new("cam", data)
    scene.collection.objects.link(cam)
    cam.location = back * 30 + right * cu + up * cw
    cam.rotation_euler = quat.to_euler()
    scene.camera = cam
    return right, up, back
