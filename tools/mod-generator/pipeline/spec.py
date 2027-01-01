"""Chargement et validation des specs JSON (Python pur)."""
import json
import re
from pathlib import Path

from .vocab import PRIMS, MATERIALS, SPEC_TYPES, ANIM_TYPES

HEX = re.compile(r"^#[0-9a-fA-F]{6}$")


def _vec3(v, label, errors):
    if not (isinstance(v, (list, tuple)) and len(v) == 3
            and all(isinstance(x, (int, float)) for x in v)):
        errors.append(f"{label}: attendu [x, y, z] numérique, reçu {v!r}")


def _points(arr, dim, minimum):
    return (isinstance(arr, (list, tuple)) and len(arr) >= minimum
            and all(isinstance(q, (list, tuple)) and len(q) == dim
                    and all(isinstance(x, (int, float)) for x in q) for q in arr))


def validate_spec(spec):
    """Retourne la liste des erreurs (vide si la spec est valide)."""
    errors = []
    if not isinstance(spec, dict):
        return ["la spec doit être un objet JSON"]
    parts = spec.get("parts")
    if not isinstance(parts, list) or not parts:
        return ["'parts' doit être une liste non vide"]

    for i, p in enumerate(parts):
        tag = f"parts[{i}]"
        if not isinstance(p, dict):
            errors.append(f"{tag}: doit être un objet")
            continue
        if p.get("prim") not in PRIMS:
            errors.append(f"{tag}: prim {p.get('prim')!r} inconnue (valides: {', '.join(PRIMS)})")
        if p.get("mat", "metal") not in MATERIALS:
            errors.append(f"{tag}: mat {p.get('mat')!r} inconnu (valides: {', '.join(MATERIALS)})")
        col = p.get("color", "#888888")
        if not (isinstance(col, str) and HEX.match(col)):
            errors.append(f"{tag}: color doit être du type '#rrggbb', reçu {col!r}")
        for key in ("pos", "scale", "rot"):
            if key in p:
                _vec3(p[key], f"{tag}.{key}", errors)
        if "radial" in p and not (isinstance(p["radial"], int) and p["radial"] >= 1):
            errors.append(f"{tag}.radial: entier >= 1 attendu")
        arr = p.get("array")
        if arr is not None:
            if not (isinstance(arr, dict) and isinstance(arr.get("count"), int)):
                errors.append(f"{tag}.array: attendu {{'count': n, 'offset': [x,y,z]}}")
            else:
                _vec3(arr.get("offset", [0, 0, 0]), f"{tag}.array.offset", errors)
        if p.get("shade", "auto") not in ("auto", "flat", "smooth"):
            errors.append(f"{tag}.shade: 'auto', 'flat' ou 'smooth'")
        prm = p.get("params") or {}
        if p.get("prim") == "lathe" and not _points(prm.get("profile"), 2, 2):
            errors.append(f"{tag}.params.profile: [[r, z], ...] (2 points min)")
        if p.get("prim") == "extrude" and not _points(prm.get("points"), 2, 3):
            errors.append(f"{tag}.params.points: [[x, y], ...] (3 points min)")
        if p.get("prim") == "path" and not _points(prm.get("points"), 3, 2):
            errors.append(f"{tag}.params.points: [[x, y, z], ...] (2 points min)")
        anim = p.get("anim")
        if anim is not None:
            if not isinstance(anim, dict) or anim.get("type") not in ANIM_TYPES:
                errors.append(f"{tag}.anim.type: {', '.join(ANIM_TYPES)}")
            else:
                if anim.get("axis", "z") not in ("x", "y", "z"):
                    errors.append(f"{tag}.anim.axis: x, y ou z")
                if anim["type"] == "rotate" and not isinstance(anim.get("turns", 1), int):
                    errors.append(f"{tag}.anim.turns: entier (boucle sans saut)")
                if anim["type"] != "rotate" and not (isinstance(anim.get("cycles", 1), int) and anim.get("cycles", 1) >= 1):
                    errors.append(f"{tag}.anim.cycles: entier >= 1")
        if p.get("group") and p["group"] not in (spec.get("groups") or {}):
            errors.append(f"{tag}: group {p['group']!r} non défini dans 'groups'")
    for gname, g in (spec.get("groups") or {}).items():
        for key in ("pos", "rot"):
            if key in g:
                _vec3(g[key], f"groups.{gname}.{key}", errors)
    if "rotate" in spec:
        _vec3(spec["rotate"], "rotate", errors)
    if spec.get("type", "item") not in SPEC_TYPES:
        errors.append(f"type: {', '.join(SPEC_TYPES)}")
    ent = spec.get("entity")
    if ent is not None:
        t = ent.get("tiles", [3, 3])
        if not (isinstance(t, list) and len(t) == 2 and all(isinstance(x, int) and x >= 1 for x in t)):
            errors.append("entity.tiles: [largeur, hauteur] entiers >= 1")
        if not isinstance(ent.get("frames", 32), int) or ent.get("frames", 32) < 1:
            errors.append("entity.frames: entier >= 1")
        if ent.get("orient", 1) not in (1, 4):
            errors.append("entity.orient: 1 ou 4")
    return errors


def normalize_spec(spec):
    """'rotate' toujours présent et en première clé (comme dans le générateur de specs)."""
    if not isinstance(spec, dict):
        return spec
    rest = {k: v for k, v in spec.items() if k != "rotate"}
    rot = spec.get("rotate")
    ok = isinstance(rot, (list, tuple)) and len(rot) == 3
    return {"rotate": list(rot) if ok else [0, 0, 0], **rest}


def load_spec(path):
    """Lit un fichier spec. Retourne (spec, erreurs)."""
    try:
        spec = json.loads(Path(path).read_text(encoding="utf-8"))
    except json.JSONDecodeError as e:
        return None, [f"JSON invalide: {e}"]
    return spec, validate_spec(spec)
