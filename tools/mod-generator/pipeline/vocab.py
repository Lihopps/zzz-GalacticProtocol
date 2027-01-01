"""Vocabulaire partagé (données pures, sans bpy) : primitives et matériaux.

Source unique de vérité : utilisé par la validation (pipeline/spec.py)
ET par le rendu Blender (blender/materials.py).
"""

PRIMS = (
    "box", "plate", "cylinder", "sphere", "cone", "torus",
    "gear", "pipe", "rock", "coil", "crystal",
    "dome", "capsule", "frustum", "wedge", "arc", "lathe", "extrude", "path",
)

# Paramètres de matériaux (Principled BSDF).
#   metallic / roughness : classiques
#   bump / bump_scale    : relief procédural (force / échelle du bruit)
#   transmission / ior   : verre et cristal
#   emit                 : émission par défaut (surchargée par "emit" dans la spec)
MATERIALS = {
    "metal":       {"metallic": 0.90, "roughness": 0.38, "bump": 0.03, "bump_scale": 40},
    "dark_metal":  {"metallic": 0.80, "roughness": 0.50, "bump": 0.04, "bump_scale": 40},
    "rusty_metal": {"metallic": 0.55, "roughness": 0.70, "bump": 0.18, "bump_scale": 14},
    "plastic":     {"metallic": 0.00, "roughness": 0.45},
    "rubber":      {"metallic": 0.00, "roughness": 0.90},
    "rock":        {"metallic": 0.00, "roughness": 0.92, "bump": 0.30, "bump_scale": 9},
    "crystal":     {"metallic": 0.00, "roughness": 0.10, "transmission": 0.35, "ior": 1.6, "emit": 0.10},
    "glass":       {"metallic": 0.00, "roughness": 0.04, "transmission": 0.92, "ior": 1.45},
    "energy":      {"metallic": 0.00, "roughness": 0.30, "emit": 3.0},
}

# Types acceptés dans spec["type"] ("item" = icône ; le reste = entité avec sprites)
ENTITY_TYPES = ("assembling-machine", "furnace", "lab", "generator", "beacon", "radar", "mining-drill", "container")
SPEC_TYPES = ("item",) + ENTITY_TYPES
ANIM_TYPES = ("rotate", "slide", "pulse")
