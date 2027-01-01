"""Matériaux Principled BSDF créés depuis les presets de pipeline/vocab.py."""
import bpy

from pipeline.vocab import MATERIALS

_cache = {}


def hex_to_linear(h):
    h = h.lstrip("#")
    out = []
    for i in (0, 2, 4):
        c = int(h[i:i + 2], 16) / 255.0
        out.append(c / 12.92 if c <= 0.04045 else ((c + 0.055) / 1.055) ** 2.4)
    return (out[0], out[1], out[2], 1.0)


def _set(node, names, value):
    """Définit la première entrée existante (les noms changent selon la version de Blender)."""
    for n in names:
        if n in node.inputs:
            node.inputs[n].default_value = value
            return True
    return False


def get_material(mat, color, emit=None, unique=False):
    key = (mat, color.lower(), emit)
    if not unique and key in _cache:
        return _cache[key]
    preset = MATERIALS.get(mat)
    if preset is None:
        print(f"[warn] matériau inconnu {mat!r}, utilisation de 'metal'")
        preset = MATERIALS["metal"]

    m = bpy.data.materials.new(f"{mat}_{color.lstrip('#')}")
    m.use_nodes = True
    nodes, links = m.node_tree.nodes, m.node_tree.links
    bsdf = next((n for n in nodes if n.type == "BSDF_PRINCIPLED"), None)
    if bsdf is None:
        bsdf = nodes.new("ShaderNodeBsdfPrincipled")
        out = next(n for n in nodes if n.type == "OUTPUT_MATERIAL")
        links.new(bsdf.outputs["BSDF"], out.inputs["Surface"])

    rgba = hex_to_linear(color)
    _set(bsdf, ["Base Color"], rgba)
    _set(bsdf, ["Metallic"], preset.get("metallic", 0.0))
    _set(bsdf, ["Roughness"], preset.get("roughness", 0.5))
    if "ior" in preset:
        _set(bsdf, ["IOR"], preset["ior"])
    if "transmission" in preset:
        _set(bsdf, ["Transmission Weight", "Transmission"], preset["transmission"])

    strength = emit if emit is not None else preset.get("emit", 0.0)
    m["emit_base"] = float(strength or 0)      # force d'émission de repos (relue par le rendu d'entités)
    if strength and strength > 0:
        _set(bsdf, ["Emission Color", "Emission"], rgba)
        _set(bsdf, ["Emission Strength"], float(strength))

    if preset.get("bump"):
        tc = nodes.new("ShaderNodeTexCoord")
        tex = nodes.new("ShaderNodeTexNoise")
        bump = nodes.new("ShaderNodeBump")
        tex.inputs["Scale"].default_value = preset.get("bump_scale", 20)
        tex.inputs["Detail"].default_value = 6.0
        bump.inputs["Strength"].default_value = min(1.0, preset["bump"] * 2.5)
        bump.inputs["Distance"].default_value = 0.1
        links.new(tc.outputs["Object"], tex.inputs["Vector"])
        links.new(tex.outputs["Fac"], bump.inputs["Height"])
        links.new(bump.outputs["Normal"], bsdf.inputs["Normal"])

    if not unique:
        _cache[key] = m
    return m


def set_emission_strength(m, value):
    bsdf = next((n for n in m.node_tree.nodes if n.type == "BSDF_PRINCIPLED"), None)
    if bsdf is not None:
        _set(bsdf, ["Emission Strength"], float(value))
