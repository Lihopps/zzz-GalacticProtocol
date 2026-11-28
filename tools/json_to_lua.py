#!/usr/bin/env python3
"""Convertit un fichier JSON en fichier Lua (table retournée par `return`).

Usage :
    python json_to_lua.py                      # base_save.json -> base_save.lua
    python json_to_lua.py autre.json [sortie.lua] [--indent 4]
"""
import argparse
import json
import re
import sys
from pathlib import Path

LUA_KEYWORDS = {
    "and", "break", "do", "else", "elseif", "end", "false", "for",
    "function", "goto", "if", "in", "local", "nil", "not", "or",
    "repeat", "return", "then", "true", "until", "while",
}
IDENTIFIER = re.compile(r"^[A-Za-z_][A-Za-z0-9_]*$")

ESCAPES = {
    "\\": "\\\\", '"': '\\"', "\n": "\\n", "\r": "\\r",
    "\t": "\\t", "\a": "\\a", "\b": "\\b", "\f": "\\f", "\v": "\\v",
}


def lua_string(s: str) -> str:
    """Échappe une chaîne pour Lua (les caractères UTF-8 sont conservés)."""
    out = []
    for ch in s:
        if ch in ESCAPES:
            out.append(ESCAPES[ch])
        elif ord(ch) < 32 or ord(ch) == 127:
            out.append(f"\\{ord(ch):03d}")
        else:
            out.append(ch)
    return '"' + "".join(out) + '"'


def lua_key(key: str) -> str:
    if IDENTIFIER.match(key) and key not in LUA_KEYWORDS:
        return key
    return f"[{lua_string(key)}]"


def to_lua(value, indent: int = 4, level: int = 0) -> str:
    pad = " " * (indent * (level + 1))
    end_pad = " " * (indent * level)

    if value is None:
        return "nil"
    if isinstance(value, bool):
        return "true" if value else "false"
    if isinstance(value, (int, float)):
        return repr(value)
    if isinstance(value, str):
        return lua_string(value)

    if isinstance(value, list):
        if not value:
            return "{}"
        items = [f"{pad}{to_lua(v, indent, level + 1)}," for v in value]
        return "{\n" + "\n".join(items) + f"\n{end_pad}}}"

    if isinstance(value, dict):
        # En Lua, une clé associée à nil n'existe pas : on l'omet.
        items = [
            f"{pad}{lua_key(k)} = {to_lua(v, indent, level + 1)},"
            for k, v in value.items()
            if v is not None
        ]
        if not items:
            return "{}"
        return "{\n" + "\n".join(items) + f"\n{end_pad}}}"

    raise TypeError(f"Type non supporté : {type(value).__name__}")


def main() -> int:
    parser = argparse.ArgumentParser(description="Convertit un fichier JSON en Lua.")
    parser.add_argument("input", type=Path, nargs="?", default=Path("base_save.json"),
                        help="fichier JSON d'entrée (défaut : base_save.json)")
    parser.add_argument("output", type=Path, nargs="?",
                        help="fichier Lua de sortie (défaut : même nom en .lua)")
    parser.add_argument("--indent", type=int, default=4,
                        help="nombre d'espaces d'indentation (défaut : 4)")
    args = parser.parse_args()

    output = args.output or args.input.with_suffix(".lua")

    try:
        with args.input.open(encoding="utf-8") as f:
            data = json.load(f)
    except (OSError, json.JSONDecodeError) as e:
        print(f"Erreur de lecture : {e}", file=sys.stderr)
        return 1

    lua_code = "return " + to_lua(data, args.indent) + "\n"
    output.write_text(lua_code, encoding="utf-8")
    print(f"✔ {args.input} → {output}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
