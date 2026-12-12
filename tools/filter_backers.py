#!/usr/bin/env python3
"""
Lit un fichier Lua contenant un tableau `backers`, ne garde que les entrées
composées uniquement de A-Z a-z 0-9 _ - et écrit un fichier Lua contenant
le tableau `valide_backers`.

Usage :
    python filter_backers.py backers.lua valide_backers.lua
"""

import argparse
import re
import sys

VALID_RE = re.compile(r"[A-Za-z0-9_-]+")  # fullmatch => au moins 1 caractère


def tokenize(src):
    """Mini-lexer Lua : renvoie des tokens (type, valeur), commentaires ignorés."""
    tokens = []
    i, n = 0, len(src)
    while i < n:
        c = src[i]

        # Commentaires : --[[ ... ]] / --[==[ ... ]==] / -- ligne
        if src.startswith("--", i):
            m = re.match(r"--\[(=*)\[", src[i:])
            if m:
                close = "]" + m.group(1) + "]"
                end = src.find(close, i + m.end())
                i = n if end == -1 else end + len(close)
            else:
                end = src.find("\n", i)
                i = n if end == -1 else end + 1
            continue

        # Chaînes "..." ou '...'
        if c in "\"'":
            quote, i = c, i + 1
            buf = []
            while i < n and src[i] != quote:
                if src[i] == "\\" and i + 1 < n:
                    buf.append(src[i:i + 2])  # on garde l'antislash => entrée invalide
                    i += 2
                else:
                    buf.append(src[i])
                    i += 1
            i += 1  # guillemet fermant
            tokens.append(("string", "".join(buf)))
            continue

        # Chaînes longues [[ ... ]] / [==[ ... ]==]
        m = re.match(r"\[(=*)\[", src[i:])
        if m:
            close = "]" + m.group(1) + "]"
            end = src.find(close, i + m.end())
            end = n if end == -1 else end
            tokens.append(("string", src[i + m.end():end]))
            i = end + len(close)
            continue

        if c.isspace():
            i += 1
            continue

        m = re.match(r"[A-Za-z_][A-Za-z0-9_]*", src[i:])
        if m:
            tokens.append(("name", m.group(0)))
            i += m.end()
            continue

        tokens.append(("sym", c))
        i += 1
    return tokens


def extract_backers(src, var_name="backers"):
    """Renvoie la liste des chaînes du tableau `var_name` (niveau 1 uniquement)."""
    tokens = tokenize(src)
    for idx in range(len(tokens) - 2):
        if (tokens[idx] == ("name", var_name)
                and tokens[idx + 1] == ("sym", "=")
                and tokens[idx + 2] == ("sym", "{")):
            depth, values = 1, []
            for typ, val in tokens[idx + 3:]:
                if typ == "sym" and val == "{":
                    depth += 1
                elif typ == "sym" and val == "}":
                    depth -= 1
                    if depth == 0:
                        return values
                elif typ == "string" and depth == 1:
                    values.append(val)
            raise ValueError("Tableau '%s' non fermé (accolade manquante)." % var_name)
    raise ValueError("Tableau '%s' introuvable dans le fichier." % var_name)


def main():
    parser = argparse.ArgumentParser(description=__doc__,
                                     formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("input", help="fichier Lua source (contient `backers`)")
    parser.add_argument("output", help="fichier Lua à produire (`valide_backers`)")
    args = parser.parse_args()

    with open(args.input, encoding="utf-8") as f:
        src = f.read()

    try:
        backers = extract_backers(src)
    except ValueError as e:
        sys.exit("Erreur : %s" % e)

    valides = [b for b in backers if VALID_RE.fullmatch(b)]
    rejetes = [b for b in backers if not VALID_RE.fullmatch(b)]

    with open(args.output, "w", encoding="utf-8", newline="\n") as f:
        f.write("valide_backers = {\n")
        for b in valides:
            f.write('  "%s",\n' % b)
        f.write("}\n")

    print("%d valides, %d rejetés sur %d." % (len(valides), len(rejetes), len(backers)))
    for b in rejetes:
        print("  rejeté : %r" % b)


if __name__ == "__main__":
    main()
