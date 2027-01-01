#!/usr/bin/env python3
"""Générateur d'icônes Factorio : specs JSON -> Blender -> post-traitement.

    python build.py build [noms...] [--force] [--samples N] [--blend]
    python build.py post  [noms...]      # re-post-traitement seul (sans Blender)
    python build.py preview              # planche de contrôle out/preview.png
    python build.py check                # valide toutes les specs
    python build.py list                 # état de chaque item
    python build.py import bundle.json   # éclate un bundle (généré par l'artefact) dans specs/
    python build.py calibrate            # compare tes icônes aux icônes vanilla de reference/

Les specs de type "item" donnent une icône ; les autres types (assembling-machine, furnace, lab...)
donnent des planches d'animation (machine / glow / shadow) + un fichier Lua graphique dans out/lua/.
"""
import argparse
import glob
import hashlib
import json
import os
import shutil
import subprocess
import sys
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parent
sys.path.insert(0, str(ROOT))

from pipeline.spec import load_spec, validate_spec, normalize_spec          # noqa: E402
from pipeline import postprocess, calibrate, entity as ent  # noqa: E402

SPECS = ROOT / "specs"
RENDERS = ROOT / "renders"
ICONS = ROOT / "out" / "graphics" / "icons"
ICONS64 = ROOT / "out" / "graphics" / "icons_64"
REFERENCE = ROOT / "reference"
ENTITY_DIR = ROOT / "out" / "graphics" / "entity"
LUA_DIR = ROOT / "out" / "lua"
PREVIEW_DIR = ROOT / "out" / "preview"
CACHE_FILE = ROOT / ".cache.json"
CONFIG = json.loads((ROOT / "config.json").read_text(encoding="utf-8"))


# ------------------------------------------------------------------ utilitaires
def sha(*parts):
    h = hashlib.sha1()
    for p in parts:
        h.update(p if isinstance(p, bytes) else str(p).encode("utf-8"))
    return h.hexdigest()[:16]


def file_bytes(*paths):
    return b"".join(Path(p).read_bytes() for p in sorted(str(x) for x in paths))


def find_blender():
    cfg = CONFIG.get("blender", "auto")
    if cfg != "auto":
        return cfg
    found = shutil.which("blender")
    if found:
        return found
    patterns = [
        r"C:\Program Files\Blender Foundation\Blender*\blender.exe",
        r"C:\Program Files (x86)\Steam\steamapps\common\Blender\blender.exe",
        "/Applications/Blender.app/Contents/MacOS/Blender",
        "/usr/bin/blender", "/snap/bin/blender",
    ]
    for pat in patterns:
        hits = sorted(glob.glob(pat))
        if hits:
            return hits[-1]
    sys.exit("Blender introuvable. Renseigne son chemin dans config.json (clé \"blender\").")


_BLENDER = None


def get_blender():
    global _BLENDER
    if _BLENDER is None:
        _BLENDER = find_blender()
    return _BLENDER


def load_cache():
    try:
        return json.loads(CACHE_FILE.read_text())
    except (OSError, json.JSONDecodeError):
        return {}


def save_cache(cache):
    CACHE_FILE.write_text(json.dumps(cache, indent=1, sort_keys=True))


def spec_names(requested):
    all_names = sorted(p.stem for p in SPECS.glob("*.json"))
    if not requested:
        return all_names
    missing = [n for n in requested if n not in all_names]
    if missing:
        sys.exit(f"Spec(s) introuvable(s) dans specs/: {', '.join(missing)}")
    return requested


def item_view(spec):
    """Ce qui influence le rendu d'une icône (ni le prompt IA, ni les réglages d'entité)."""
    return {k: v for k, v in spec.items() if k not in ("meta", "type", "entity")}


def render_key(spec, samples):
    code = file_bytes(*glob.glob(str(ROOT / "blender" / "*.py")), ROOT / "pipeline" / "vocab.py")
    return sha(json.dumps(item_view(spec), sort_keys=True), samples, CONFIG["render_size"], code)


ENT_RENDER_KEYS = ("elevation", "azimuth", "fill", "supersample", "samples", "glow_samples", "shadow_samples", "glow_gain", "off_emit")


def entity_view(spec):
    """Ce qui influence les images : ni le prompt IA, ni la vitesse (Lua seulement), ni l'état « validé »."""
    v = {k: x for k, x in spec.items() if k != "meta"}
    e = dict(v.get("entity") or {})
    e.pop("speed", None)
    e.pop("validated", None)
    if e:
        v["entity"] = e
    return v


def entity_render_key(spec, cfg):
    code = file_bytes(*glob.glob(str(ROOT / "blender" / "*.py")), ROOT / "pipeline" / "vocab.py")
    sub = {k: cfg[k] for k in ENT_RENDER_KEYS}
    return sha(json.dumps(entity_view(spec), sort_keys=True), json.dumps(sub, sort_keys=True), code)


def entity_post_key(rk, cfg, spec):
    # le réglage d'entité complet (vitesse, validated...) compte ici : il change le Lua / le GIF, pas les images brutes
    return sha(rk, json.dumps(spec.get("entity"), sort_keys=True), spec.get("type"),
               json.dumps(CONFIG["post"], sort_keys=True), json.dumps(cfg, sort_keys=True),
               file_bytes(ROOT / "pipeline" / "postprocess.py", ROOT / "pipeline" / "entity.py"))


def post_key(render_png):
    return sha(Path(render_png).read_bytes(), json.dumps(CONFIG["post"], sort_keys=True),
               CONFIG["icon_size"], CONFIG["mipmaps"], (ROOT / "pipeline" / "postprocess.py").read_bytes())


def run_blender(blender, spec_path, out_png, samples, save_blend):
    cmd = [blender, "-b", "--factory-startup", "--python-exit-code", "1",
           "-P", str(ROOT / "blender" / "render.py"), "--",
           str(spec_path), str(out_png),
           "--size", str(CONFIG["render_size"]), "--samples", str(samples)]
    if save_blend:
        cmd += ["--save-blend", str(out_png.with_suffix(".blend"))]
    res = subprocess.run(cmd, capture_output=True, text=True)
    if res.returncode != 0 or not out_png.exists():
        tail = "\n".join((res.stdout + "\n" + res.stderr).strip().splitlines()[-25:])
        raise RuntimeError(f"Blender a échoué (code {res.returncode}):\n{tail}")


def run_blender_entity(blender, job_path, total):
    cmd = [blender, "-b", "--factory-startup", "--python-exit-code", "1",
           "-P", str(ROOT / "blender" / "render_entity.py"), "--", str(job_path)]
    proc = subprocess.Popen(cmd, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
    done, tail = 0, []
    for line in proc.stdout:
        tail = (tail + [line.rstrip()])[-25:]
        if line.startswith("[frame]"):
            done += 1
            print(f"\r… rendu Blender : image {done}/{total}", end="", flush=True)
    proc.wait()
    print()
    if proc.returncode != 0 or done < total:
        raise RuntimeError(f"Blender a échoué (code {proc.returncode}, {done}/{total} images) :\n" + "\n".join(tail))


def post_entity(name, spec, entry, rk, cfg):
    p = ent.params(spec, cfg)
    dest = ENTITY_DIR / name
    shutil.rmtree(dest, ignore_errors=True)
    _, warns = ent.assemble(RENDERS / name, dest, name, p, CONFIG["post"], cfg)
    LUA_DIR.mkdir(parents=True, exist_ok=True)
    lua_path = LUA_DIR / f"{name}-graphics.lua"
    txt = ent.lua_text(name, p, cfg)
    if txt:
        lua_path.write_text(txt, encoding="utf-8")
    elif lua_path.exists():
        lua_path.unlink()
    if p["frames"] > 1:
        PREVIEW_DIR.mkdir(parents=True, exist_ok=True)
        ent.make_gif(dest, name, p, cfg, PREVIEW_DIR / f"{name}.gif")
    for w in p["warnings"] + warns:
        print(f"  ⚠ {name}: {w}")
    entry["post"] = entity_post_key(rk, cfg, spec)


def build_entity(name, spec, args, entry):
    cfg = dict(CONFIG["entity"])
    if args.samples:
        cfg["samples"] = args.samples
    rk = entity_render_key(spec, cfg)
    raw = RENDERS / name
    did = []
    if args.force or entry.get("render") != rk or not (raw / "job.json").exists():
        p = ent.params(spec, cfg)
        shutil.rmtree(raw, ignore_errors=True)
        raw.mkdir(parents=True)
        job = ent.build_job(SPECS / f"{name}.json", raw, p, cfg)
        (raw / "job.json").write_text(json.dumps(job, indent=1), encoding="utf-8")
        total = sum(len(r["times"]) for r in job["renders"])
        t = time.time()
        run_blender_entity(get_blender(), raw / "job.json", total)
        print(f"  ({time.time() - t:.0f}s)")
        entry["render"] = rk
        did.append("rendu")
    if args.force or did or entry.get("post") != entity_post_key(rk, cfg, spec) or not (ENTITY_DIR / name).exists():
        post_entity(name, spec, entry, rk, cfg)
        did.append("post")
    return did


# --------------------------------------------------------------------- commandes
def cmd_check(args):
    bad = 0
    names = spec_names(args.names)
    for n in names:
        _, errs = load_spec(SPECS / f"{n}.json")
        if errs:
            bad += 1
            print(f"✗ {n}")
            for e in errs:
                print(f"    {e}")
        else:
            print(f"✓ {n}")
    print(f"\n{len(names) - bad}/{len(names)} specs valides")
    return 1 if bad else 0


def cmd_build(args):
    names = spec_names(args.names)
    if not names:
        print("Aucune spec dans specs/.")
        return 0
    cache = load_cache()
    samples = args.samples or CONFIG["samples"]
    blender = None
    failures = 0
    stats = {"rendu": 0, "post": 0, "à jour": 0}
    RENDERS.mkdir(exist_ok=True)

    for n in names:
        spec, errs = load_spec(SPECS / f"{n}.json")
        if errs:
            failures += 1
            print(f"✗ {n}: spec invalide\n    " + "\n    ".join(errs))
            continue
        entry = cache.setdefault(n, {})
        if ent.is_entity(spec):
            try:
                did = build_entity(n, spec, args, entry)
            except Exception as e:
                failures += 1
                print(f"\n✗ {n}: {e}")
                continue
            for d in did:
                stats[d] += 1
            if did:
                print(f"✓ {n} ({ent.spec_type(spec)}): {' + '.join(did)}")
            else:
                stats["à jour"] += 1
                print(f"· {n}: à jour")
            save_cache(cache)
            continue
        png = RENDERS / f"{n}.png"
        rk = render_key(spec, samples)
        did = []
        try:
            if args.force or not png.exists() or entry.get("render") != rk:
                blender = blender or find_blender()
                t = time.time()
                print(f"… {n}: rendu Blender", end="", flush=True)
                run_blender(blender, SPECS / f"{n}.json", png, samples, args.blend)
                entry["render"] = rk
                did.append("rendu")
                print(f" ({time.time() - t:.1f}s)")
            pk = post_key(png)
            strip, flat = ICONS / f"{n}.png", ICONS64 / f"{n}.png"
            if args.force or did or not (strip.exists() and flat.exists()) or entry.get("post") != pk:
                postprocess.process(png, strip, flat, CONFIG["icon_size"], CONFIG["mipmaps"], CONFIG["post"])
                entry["post"] = pk
                did.append("post")
        except Exception as e:  # on continue avec les autres items
            failures += 1
            print(f"\n✗ {n}: {e}")
            continue
        if did:
            for d in did:
                stats[d] += 1
            print(f"✓ {n}: {' + '.join(did)}")
        else:
            stats["à jour"] += 1
            print(f"· {n}: à jour")
        save_cache(cache)

    print(f"\nrendus: {stats['rendu']}  post-traitements: {stats['post']}  à jour: {stats['à jour']}  erreurs: {failures}")
    if stats["rendu"] or stats["post"]:
        print("Planche de contrôle : python build.py preview")
    return 1 if failures else 0


def cmd_post(args):
    cache = load_cache()
    for n in spec_names(args.names):
        spec, errs = load_spec(SPECS / f"{n}.json")
        if errs:
            continue
        entry = cache.setdefault(n, {})
        if ent.is_entity(spec):
            if (RENDERS / n / "job.json").exists():
                post_entity(n, spec, entry, entry.get("render", ""), dict(CONFIG["entity"]))
                print(f"✓ {n}: post-traitement (entité)")
        else:
            png = RENDERS / f"{n}.png"
            if png.exists():
                postprocess.process(png, ICONS / f"{n}.png", ICONS64 / f"{n}.png",
                                    CONFIG["icon_size"], CONFIG["mipmaps"], CONFIG["post"])
                cache.setdefault(n, {})["post"] = post_key(png)
                print(f"✓ {n}: post-traitement")
    save_cache(cache)
    return 0


def cmd_preview(args):
    items = [(p.stem, p) for p in sorted(ICONS64.glob("*.png"))]
    refs = [(p.stem, p) for p in sorted(REFERENCE.glob("*.png"))]
    if not items:
        sys.exit("Aucune icône générée : lance d'abord `python build.py build`.")
    out = ROOT / "out" / "preview.png"
    size = postprocess.contact_sheet(items, refs, out)
    print(f"✓ {out}  ({size[0]}x{size[1]}, {len(items)} icônes, {len(refs)} références)")
    return 0


def cmd_list(args):
    cache = load_cache()
    for n in spec_names(None):
        spec, errs = load_spec(SPECS / f"{n}.json")
        kind = ""
        if errs:
            state = "spec invalide"
        elif ent.is_entity(spec):
            kind = ent.spec_type(spec)
            cfg = dict(CONFIG["entity"])
            if not (RENDERS / n / "job.json").exists():
                state = "à rendre"
            elif cache.get(n, {}).get("render") != entity_render_key(spec, cfg):
                state = "à re-rendre (spec ou rig modifié)"
            elif not (ENTITY_DIR / n).exists():
                state = "à post-traiter"
            else:
                state = "à jour"
        elif not (RENDERS / f"{n}.png").exists():
            state = "à rendre"
        elif cache.get(n, {}).get("render") != render_key(spec, CONFIG["samples"]):
            state = "à re-rendre (spec ou rig modifié)"
        elif not (ICONS / f"{n}.png").exists():
            state = "à post-traiter"
        else:
            state = "à jour"
        print(f"{n:30s} {kind:20s} {state}")
    return 0


def cmd_calibrate(args):
    refs, n_ref = calibrate.mean_stats(sorted(REFERENCE.glob("*.png")))
    ours, n_our = calibrate.mean_stats(sorted(ICONS64.glob("*.png")))
    if not refs:
        sys.exit("Aucune icône dans reference/ : copie-y 3-4 icônes vanilla (PNG).")
    if not ours:
        sys.exit("Aucune icône générée : lance d'abord `python build.py build`.")
    print(f"{n_ref} référence(s) vs {n_our} icône(s) générée(s)\n")
    print(f"{'mesure':46s} {'vanilla':>8s} {'toi':>8s}")
    for key, label in calibrate.METRICS:
        print(f"{label:46s} {refs[key]:8.2f} {ours[key]:8.2f}")
    sug, notes = calibrate.suggestions(refs, ours, CONFIG["post"])
    print()
    if sug:
        print("Suggestions pour config.json > post (puis `python build.py post`) :")
        for k, v in sug.items():
            print(f"  {k}: {CONFIG['post'].get(k, 0)} -> {v}")
    else:
        print("Réglages de post-traitement : déjà proches de vanilla.")
    for n in notes:
        print("  ·", n)
    print("\nAstuce : les réglages d'éclairage (blender/rig.py) demandent un re-rendu ; ceux de post, non.")
    return 0


def cmd_import(args):
    try:
        bundle = json.loads(Path(args.file).read_text(encoding="utf-8"))
    except (OSError, json.JSONDecodeError) as e:
        sys.exit(f"Bundle illisible: {e}")
    if not isinstance(bundle, dict):
        sys.exit("Le bundle doit être un objet {nom: spec}.")
    SPECS.mkdir(exist_ok=True)
    bad = 0
    for name, spec in bundle.items():
        safe = "".join(c for c in name if c.isalnum() or c in "-_")
        errs = validate_spec(spec)
        if not safe or errs:
            bad += 1
            print(f"✗ {name}: ignoré " + ("(nom invalide)" if not safe else "\n    " + "\n    ".join(errs)))
            continue
        target = SPECS / f"{safe}.json"
        if target.exists() and not args.overwrite:
            print(f"· {safe}: existe déjà, ignoré (--overwrite pour remplacer)")
            continue
        target.write_text(json.dumps(normalize_spec(spec), indent=2, ensure_ascii=False), encoding="utf-8")
        print(f"✓ {safe}")
    return 1 if bad else 0


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = ap.add_subparsers(dest="cmd", required=True)
    b = sub.add_parser("build", help="rend et post-traite ce qui a changé")
    b.add_argument("names", nargs="*")
    b.add_argument("--force", action="store_true", help="ignore le cache")
    b.add_argument("--samples", type=int, help="qualité du rendu (def. config.json)")
    b.add_argument("--blend", action="store_true", help="sauvegarde aussi renders/<nom>.blend (debug)")
    b.set_defaults(fn=cmd_build)
    for name, fn, h in (("post", cmd_post, "post-traitement seul"),
                        ("check", cmd_check, "valide les specs")):
        s = sub.add_parser(name, help=h)
        s.add_argument("names", nargs="*")
        s.set_defaults(fn=fn)
    sub.add_parser("calibrate", help="compare aux icônes vanilla").set_defaults(fn=cmd_calibrate)
    i = sub.add_parser("import", help="importe un bundle de specs dans specs/")
    i.add_argument("file")
    i.add_argument("--overwrite", action="store_true", help="remplace les specs existantes")
    i.set_defaults(fn=cmd_import)
    sub.add_parser("preview", help="planche de contrôle").set_defaults(fn=cmd_preview)
    sub.add_parser("list", help="état des items").set_defaults(fn=cmd_list)
    args = ap.parse_args()
    sys.exit(args.fn(args))


if __name__ == "__main__":
    main()
