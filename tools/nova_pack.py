#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""nova_pack.py - fabrique les trois archives de livraison, de facon deterministe.

    python tools/nova_pack.py            # ecrit Nova-1.0-runtime.zip, -full.zip et Nova-1.0.zip
    python tools/nova_pack.py --list     # sans ecrire : montre le contenu attendu

Trois archives, pas une : un jeu fini n'a que faire des tests, de l'outillage
Python et des captures. Le runtime tient en six fichiers et une licence.
Forum = full, meme contenu, mais range sous le dossier-racine Nova-1.0/ : sur
un forum, personne ne veut voir 43 fichiers se deverser dans son repertoire.

Le zip est mis en boete, littéralement : dates forcees a 1980-01-01 (seule date
que le format ZIP 1.0 sache representer sans fuseau), entrees triees, deflate
pose explicitement sur chaque entree, CRLF conserves octet pour octet, et AUCUN
chemin de la machine qui construit. Un zip reconstruit deux fois doit avoir la meme
empreinte, sinon il est impossible de dire si la livraison a change -- attention,
cette promesse ne vaut que sur la meme machine : le flux deflate depend de la
version de zlib, donc deux postes differents peuvent produire des octets
differents pour un contenu identique. Ce qui compte, verifie entree par entree,
c'est que le contenu decompresse ne bouge pas.
"""
import argparse
import hashlib
import os
import subprocess
import sys
import zipfile

RACINE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DATE_ZIP = (1980, 1, 1, 0, 0, 0)

RUNTIME = ["Nova.au3", "LICENSE", "MANIFEST.md", "src/NovaCore.au3", "src/NovaABI.au3",
           "src/NovaGfx.au3", "src/NovaGame.au3", "src/NovaCapture.au3"]
# full = runtime + ce que lit un developpeur + ce qui prouve le moteur
FULL_EXTRA = ["README.md", "docs/quick_start.md", "docs/api.md", "docs/technique.md",
              "docs/course.md", "docs/course-cover.png", "docs/Nova-course.pdf",
              "examples/01_hello.au3", "examples/02_plateforme.au3", "examples/03_catch.au3",
              "examples/assets/tiles.png", "examples/assets/player.png",
              "examples/assets/saut.wav", "examples/assets/coin.wav", "examples/assets/mort.wav",
              "examples/assets/arrivee.wav",
              "tests/01_reference.au3", "tests/01_reference.txt", "tests/02_plateforme.txt",
              "tests/02_lifecycle.au3", "tests/03_catch.txt", "tests/data/tiles16.png", "tests/data/player16.png",
              "tests/data/alpha8.png", "tests/data/red8.png", "tests/data/tex4.png",
              "tests/data/coin.wav",
              "tools/nova_suite.py", "tools/nova_style.py", "tools/nova_api_doc.py", "tools/nova_pdf.py",
              "tools/nova_arity_check.py", "tools/nova_png_check.py", "tools/nova_make_art.py",
              "tools/nova_vtable_gen.py", "tools/nova_pack.py", "tools/prose/src_NovaCore.json",
              "tools/prose/src_NovaGfx.json", "tools/prose/src_NovaCapture.json",
              "tools/prose/src_NovaGame.json", "tools/prose/examples_01_hello.json"]

NOMS = {"runtime": "Nova-1.0-runtime.zip", "full": "Nova-1.0-full.zip",
        "forum": "Nova-1.0.zip"}

# Forum : meme contenu que full, range sous une racine unique pour que
# le desarchivage ne disperse pas 43 fichiers sur le disque.
RACINE_FORUM = "Nova-1.0/"


def nom_stocke(mode, rel):
    """Nom de l'entree dans le zip : prefixe seulement pour le forum."""
    return (RACINE_FORUM + rel) if mode == "forum" else rel


def entrees(mode):
    """[chemin_relatif] tries, en rejetant tout ce qui n'existe pas ou est genere."""
    liste = RUNTIME + (FULL_EXTRA if mode in ("full", "forum") else [])
    out = []
    for rel in sorted(set(liste)):
        if rel.startswith("_") or "/_" in rel:
            raise SystemExit("artefait genere dans la liste de livraison : " + rel)
        p = os.path.join(RACINE, *rel.split("/"))
        if not os.path.isfile(p):
            raise SystemExit("fichier de livraison absent : " + rel)
        out.append(rel)
    return out


def construire(mode, sec):
    rels = entrees(mode)
    chemin = os.path.join(RACINE, NOMS[mode])
    with zipfile.ZipFile(chemin, "w", zipfile.ZIP_DEFLATED) as z:
        for rel in rels:
            with open(os.path.join(RACINE, *rel.split("/")), "rb") as h:
                info = zipfile.ZipInfo(nom_stocke(mode, rel), DATE_ZIP)
                # ZipFile("w", ZIP_DEFLATED) ne choisit RIEN pour writestr(ZipInfo) :
                # c'est le ZipInfo qui porte son propre compress_type, et son defaut
                # est ZIP_STORED. Sans cette ligne, les trois archives etaient des
                # conteneurs stocks, plus gros que leur contenu (1 235 890 o pour
                # 1 229 250 o de fichiers).
                info.compress_type = zipfile.ZIP_DEFLATED
                z.writestr(info, h.read())
    octets = os.path.getsize(chemin)
    empreinte = hashlib.sha256(open(chemin, "rb").read()).hexdigest()[:16]
    if sec:
        print("%-24s %2d entrees %9d octets  sha256 %s" % (NOMS[mode], len(rels), octets, empreinte))
    return rels, octets


def reconstruire_pdf():
    """Le PDF du cours est fabrique ici, pas copie d'un dossier : un zip qui
    embarquerait une page vieille de trois revisions ment sur le code qu'il livre.
    """
    script = os.path.join(RACINE, "tools", "nova_pdf.py")
    p = subprocess.run([sys.executable, script], cwd=RACINE,
                       stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    if p.returncode != 0:
        raise SystemExit("nova_pdf.py a echoue : " + p.stdout.decode("utf-8", "replace").strip()[:200])


def main():
    a = argparse.ArgumentParser(description="Archives de livraison Nova.")
    a.add_argument("--list", action="store_true", help="ne pas ecrire, montrer seulement")
    o = a.parse_args()
    if not o.list:
        reconstruire_pdf()
    for mode in ("runtime", "full", "forum"):
        rels, octets = construire(mode, not o.list)
        if o.list:
            print("%-24s %2d entrees %9d octets prevus (ecriture sautee)" % (NOMS[mode], len(rels), octets))
            for rel in rels:
                print("    " + nom_stocke(mode, rel))
    return 0


if __name__ == "__main__":
    import sys
    sys.exit(main())
