#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
nova_arity_check.py - verrou d'arithmetique d'appels COM.

Pourquoi ce script existe : un DllCallAddress qui ne passe pas EXACTEMENT le nombre
de parametres de la signature stdcall corrompt la pile. Le pire : ca ne renvoie
jamais une erreur, ca plante sans message (ou plus tard, ailleurs). C'est la classe
de bug la plus couteuse d'un moteur ecrit en AutoIt sur des vtables brutes.

Ce qu'il fait :
  - lit les arites depuis src/NovaABI.au3 ("N parameter(s) besides This"),
  - parcourt les .au3 demandes, releve chaque DllCallAddress,
  - compte les paires "type", valeur apres l'adresse resolue,
  - compare a 1 (This) + arite de la constante $NOVA_VT_* utilisee.

Approbation pour les appels dont l'adresse est resolue plus tot (boucle de rendu),
et declaration des structures passees par valeur : une ligne placee AU-DESSUS de
l'appel, par exemple
  ;~nova:NOVA_VT_ID2D1DEVICECONTEXT_FILLRECTANGLE
  ;~nova:NOVA_VT_ID2D1DEVICECONTEXT_CREATEBITMAP__2 stack=6
donne la constante de reference et, avec « stack », le nombre exact de mots de pile
passes APRES This (D2D1_SIZE_U = 2 mots la ou la signature ne compte qu'un parametre).

Usage :
  python tools/nova_arity_check.py src/NovaCore.au3 tests/_spike.au3
  python tools/nova_arity_check.py --abi src/NovaABI.au3 --all src tests examples

Sortie : 0 si tout est coherent, 1 sinon (et le detail sur stdout).
"""
import argparse
import os
import re
import sys

RE_ARITY = re.compile(
    r"^Global Const \$(NOVA_VT_\w+) = (\d+)\s*;\s*(\d+) parameter\(s\) besides This", re.M)
# Marqueur manuel : `;~nova:NOVA_VT_ID2D1DEVICECONTEXT_ENDDRAW stack=2`
# « stack » = nombre de mots de pile passes APRES This. Il differe de l'arite
# seulement quand une structure est passee par valeur (D2D1_SIZE_U = 2 mots).
RE_NOVA_MARK = re.compile(r";~nova:(NOVA_VT_\w+)(?:\s+stack=(\d+))?")
# DllCallAddress("ret", adresse, "type", valeur, ...)  -- on re-extracte les
# paires type/valeur nous-memes, pas de regex magique sur les valeurs.
RE_CALL = re.compile(r"DllCallAddress\s*\(")
RE_CONST = re.compile(r"\$(NOVA_VT_\w+)")
RE_VAR = re.compile(r"(\$\w+)\s*=\s*\w+\s*\([^;]*?\$(NOVA_VT_\w+)")


def unbalanced(text):
    """Renvoie True si les parentheses ne sont pas equilibrees."""
    d = 0
    in_s = False
    for c in text:
        if c == '"':
            in_s = not in_s
        elif not in_s:
            if c == "(":
                d += 1
            elif c == ")":
                d -= 1
    return d > 0


def split_args(inner):
    """Decoupe la liste d'arguments en tenant compte des parentheses et des chaines."""
    out, buf, d, in_s = [], [], 0, False
    for c in inner:
        if c == '"':
            in_s = not in_s
            buf.append(c)
        elif in_s:
            buf.append(c)
        elif c in "([{":
            d += 1
            buf.append(c)
        elif c in ")]}":
            d -= 1
            buf.append(c)
        elif c == "," and d == 0:
            out.append("".join(buf).strip())
            buf = []
        else:
            buf.append(c)
    if buf:
        out.append("".join(buf).strip())
    return out


def call_spans(lines):
    """Yield (numero_ligne, texte_complet_de_l_appel) pour chaque DllCallAddress."""
    i = 0
    while i < len(lines):
        if "_Nova_NoArityCheck" in lines[i]:
            i += 1
            continue
        m = RE_CALL.search(lines[i])
        if m:
            start = i
            txt = lines[i][m.start():]
            while unbalanced(txt) and i + 1 < len(lines):
                i += 1
                txt += " " + lines[i].strip()
            yield start + 1, txt
        i += 1


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--abi", default="src/NovaABI.au3")
    ap.add_argument("files", nargs="*")
    ap.add_argument("--all", nargs="*", default=[], help="repertoires a balayer")
    ap.add_argument("--quiet", action="store_true")
    a = ap.parse_args()

    if not os.path.exists(a.abi):
        print("ABI introuvable : %s" % a.abi)
        return 1
    arity = {}
    for m in RE_ARITY.finditer(open(a.abi, encoding="ascii", errors="replace").read()):
        arity[m.group(1)] = int(m.group(3))
    if not arity:
        print("Aucune arite lisible dans %s : relancer nova_vtable_gen.py" % a.abi)
        return 1

    targets = list(a.files)
    for d in a.all:
        for root, _dirs, fs in os.walk(d):
            targets += [os.path.join(root, f) for f in fs if f.endswith(".au3")]

    n_ok = n_bad = n_skip = 0
    for fn in sorted(set(targets)):
        if fn == a.abi or not fn.endswith(".au3"):
            continue
        raw = open(fn, encoding="utf-8", errors="replace").read().splitlines()
        varmap = {}
        for l in raw:
            mv = RE_VAR.search(l)
            if mv:
                varmap[mv.group(1).lower()] = mv.group(2)
        # les lignes de continuation sont reunies par call_spans ; on travaille sur
        # une copie ou chaque appel tient dans un seul bloc.
        for lineno, txt in call_spans(raw):
            # 1) la constante presente dans l'appel fait foi (cas le plus courant).
            mm = RE_CONST.search(txt)
            cname = mm.group(1) if mm else None
            # 2) marqueur manuel, cherche UNIQUEMENT au-dessus de l'appel : un
            # marqueur situe en dessous appartient a l'appel suivant et donnait un
            # faux positif (BeginDraw associe a Clear). Il est ignore s'il nomme
            # une autre constante que celle de l'appel.
            stack = None
            mark = None
            for l in raw[max(0, lineno - 4):lineno - 1]:
                mark = RE_NOVA_MARK.search(l) or mark
            if mark and (not cname or mark.group(1) == cname):
                cname = mark.group(1)
                if mark.group(2):
                    stack = int(mark.group(2))
            if not cname:
                # 2e argument = l'adresse : $pFill, __SP_Addr(...), etc.
                inner = txt[txt.index("(") + 1:]
                head = split_args(inner)
                if len(head) > 1:
                    v = head[1].strip().split(",")[0].strip().lower()
                    cname = varmap.get(v)
            if not cname or cname not in arity:
                n_skip += 1
                if not a.quiet:
                    print("  %s:%d  adresse resolue ailleurs, constante $NOVA_VT_* non"
                          " identifiable -> non verifie" % (fn, lineno))
                continue
            # texte interne de l'appel
            o = txt.index("(")
            d, in_s, end = 0, False, o
            for k in range(o, len(txt)):
                c = txt[k]
                if c == '"':
                    in_s = not in_s
                elif not in_s:
                    if c == "(":
                        d += 1
                    elif c == ")":
                        d -= 1
                        if d == 0:
                            end = k
                            break
            args = split_args(txt[o + 1:end])
            # args[0] = type de retour, args[1] = adresse, puis des paires
            # "type", valeur : c'est le nombre de PAIRES qui est le nombre d'args.
            rest = args[2:]
            got = len(rest) // 2
            want = 1 + arity[cname]
            if stack is not None:
                if stack < arity[cname]:
                    n_bad += 1
                    print("%s:%d  marqueur stack=%d incoherent : $%s a deja %d"
                          " parametre(s) hors This" % (fn, lineno, stack, cname,
                                                       arity[cname]))
                    continue
                want = 1 + stack
            if len(rest) % 2:
                n_bad += 1
                print("%s:%d  %s : liste d'arguments boiteuse (%d elements apres"
                      " l'adresse) -> une valeur ou un type manque" % (
                          fn, lineno, "$" + cname, len(rest)))
            elif got == want:
                n_ok += 1
            else:
                n_bad += 1
                print("%s:%d  $%s attend %d parametre(s) hors This%s -> %d passe(s)"
                      " (This compris : %d, attendu %d)" % (
                          fn, lineno, cname, arity[cname],
                          " (marqueur stack=%d : structure passee par valeur)" % stack
                          if stack is not None else "", got - 1, got, want))
    print("verrou d'arite : %d appels conformes, %d non conformes, %d non verificables"
          % (n_ok, n_bad, n_skip))
    return 1 if n_bad else 0


if __name__ == "__main__":
    sys.exit(main())
