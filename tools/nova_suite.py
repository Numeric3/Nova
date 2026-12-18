#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""nova_suite.py - une commande pour verifier tout le moteur.

    python tools/nova_suite.py            # gates + tests + verrous d'image
    python tools/nova_suite.py --rapport  # detail de chaque etape sur stdout

Ce script ne retest rien lui-meme : il execute les verrous deja ecrits en
dur (Au3Check, verrou d'arite, verrou d'image, code de retour AutoIt) et
formule un seul code de sortie. Le CODE DE RETOUR EST LE NOMBRE D'ETAPES
EN ECHEC : 0 veut dire que la livraison est verte.

Chemin d'AutoIt : --autoit <AutoIt3.exe>, sinon variable d'environnement
NOVA_AUTOIT, sinon l'installation 32 bits par defaut. Rien ici ne connait
un repertoire utilisateur.
"""
import argparse
import os
import subprocess
import sys

RACINE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
AUTOIT_DEFAUT = r"C:\Program Files (x86)\AutoIt3\AutoIt3.exe"
AU3CHECK_DEFAUT = r"C:\Program Files (x86)\AutoIt3\Au3Check.exe"

# (nom, script, drapeau, bilan a lire pour le detail)
TESTS = [
    ("01_reference", "tests/01_reference.au3", "/check", "tests/_reference_out.txt"),
    ("02_lifecycle", "tests/02_lifecycle.au3", "/check", "tests/_lifecycle_out.txt"),
    ("01_hello", "examples/01_hello.au3", "/check", "examples/_hello_out.txt"),
    ("02_plateforme", "examples/02_plateforme.au3", "/check", "examples/_plateforme_out.txt"),
    # le jeu du cours : la porte /check joue toute seule, voir __Catch_Steer()
    ("03_catch", "examples/03_catch.au3", "/check", "examples/_catch_out.txt"),
    # le plateau est-il grimpable ? /route simule la physique du jeu et cherche
    # la frame de saut de chaque plate-forme, sans rien dessiner.
    ("02_route", "examples/02_plateforme.au3", "/route", "examples/_route_out.txt"),
]

# (titre, capture produite, fichier d'assertions)
VERROUS = [
    ("reference", "tests/_reference.png", "tests/01_reference.txt"),
    ("plateforme", "examples/_plateforme.png", "tests/02_plateforme.txt"),
    ("catch", "examples/_catch.png", "tests/03_catch.txt"),
]

# Fragments : des fichiers .au3 sans #include-once, inclus AU MILIEU d'un autre
# module et dependant de ses Globales. Verifies par le parent (NovaGfx.au3),
# ils ne peuvent pas passer Au3Check isoles -- ce n'est pas une exception a
# laisser s'installer, c'est le prix d'un module trop gros pour un seul fichier.
FRAGMENTS = ("src/NovaCapture.au3",)


def _chemin(*parties):
    return os.path.join(RACINE, *parties)


def _lancer(cmd, cwd):
    """Execute et renvoie (code, sortie_combinee). Ne leve jamais d'exception."""
    try:
        p = subprocess.run(cmd, cwd=cwd, stdout=subprocess.PIPE,
                           stderr=subprocess.STDOUT, timeout=180)
        return p.returncode, p.stdout.decode("utf-8", "replace")
    except Exception as e:                      # noqa: BLE001 - un runner ne crache pas
        return 987, "%s: %s" % (type(e).__name__, e)


class Suite:
    def __init__(self, autoit, au3check, rapport):
        self.autoit = autoit
        self.au3check = au3check
        self.rapport = rapport
        self.etapes = []
        self.echecs = 0

    def etape(self, nom, ok, detail):
        self.etapes.append((nom, ok, detail))
        if not ok:
            self.echecs += 1
        if self.rapport or not ok:
            marque = "ok  " if ok else "ECHEC"
            print("%s %-28s %s" % (marque, nom, detail.replace("\n", " ")[:160]))

    # --- gate 1 : tous les sources .au3 passent Au3Check -------------------
    def portes(self):
        if not os.path.isfile(self.au3check):
            self.etape("au3check", False, "Au3Check introuvable : " + self.au3check)
            return
        fichiers = []
        for sous in ("", "src", "examples", "tests"):
            d = _chemin(sous) if sous else RACINE
            if not os.path.isdir(d):
                continue
            for f in sorted(os.listdir(d)):
                if f.endswith(".au3") and not f.startswith("_"):
                    rel = os.path.join(sous, f) if sous else f
                    if rel.replace("\\", "/") in FRAGMENTS:
                        continue
                    fichiers.append(rel)
        mauvais = []
        for rel in fichiers:
            code, sortie = _lancer([self.au3check, "-q", "-d", "-w", "1",
                                    "-I", _chemin("src"), _chemin(rel)], RACINE)
            if code != 0:
                mauvais.append(rel + " -> " + sortie.strip()[:200])
        self.etape("au3check (%d fichiers)" % len(fichiers), not mauvais,
                   "; ".join(mauvais) if mauvais else "tout compile")

    # --- gate 2 : sources AutoIt en ASCII pur et en CRLF --------------------
    def hygiene(self):
        casse = []
        vus = 0
        for sous in ("", "src", "examples", "tests"):
            d = _chemin(sous) if sous else RACINE
            if not os.path.isdir(d):
                continue
            for f in sorted(os.listdir(d)):
                p = os.path.join(d, f)
                if not os.path.isfile(p) or not f.endswith(".au3") or f.startswith("_"):
                    continue
                vus += 1
                donnees = open(p, "rb").read()
                # 3.3.16.1 est un AutoIt ANSI : un accent dans une source lue avec
                # une codepage autre que celle du poste la detruit a l'ecran ou
                # dans un message. Les outils Python et les docs restent en UTF-8.
                non_ascii = sum(1 for b in donnees if b > 127)
                lf_seuls = donnees.replace(b"\r\n", b"").count(b"\n")
                if non_ascii or lf_seuls:
                    casse.append("%s (%d octets non ASCII, %d LF seuls)" % (f, non_ascii, lf_seuls))
        self.etape("hygiene au3 (%d fichiers)" % vus, not casse, "; ".join(casse) or "propre")

    # --- gate 3 : arite des appels COM --------------------------------------
    def arite(self):
        script = _chemin("tools", "nova_arity_check.py")
        if not os.path.isfile(script):
            self.etape("verrou d'arite", False, "nova_arity_check.py absent")
            return
        code, sortie = _lancer([sys.executable, script, "--abi", "src/NovaABI.au3",
                                "--all", "src", "examples", "tests", "Nova.au3"], RACINE)
        derriere = [l for l in sortie.splitlines() if l.strip()]
        self.etape("verrou d'arite", code == 0,
                   derriere[-1] if derriere else sortie.strip()[:160])

    # --- gate 4 : gabarit d'ecriture (en-tetes, Author, anglais) -------------
    def style(self):
        script = _chemin("tools", "nova_style.py")
        if not os.path.isfile(script):
            self.etape("gabarit au3", False, "nova_style.py absent")
            return
        code, sortie = _lancer([sys.executable, script, "--check"], RACINE)
        lignes = [l for l in sortie.splitlines() if l.strip()]
        self.etape("gabarit au3", code == 0, lignes[-1] if lignes else "aucune sortie")

    # --- le PDF du cours ------------------------------------------------------
    def documentation(self):
        script = _chemin("tools", "nova_pdf.py")
        if not os.path.isfile(script):
            self.etape("pdf du cours", False, "nova_pdf.py absent")
            return
        code, sortie = _lancer([sys.executable, script, "--check"], RACINE)
        lignes = [l for l in sortie.splitlines() if l.strip()]
        self.etape("pdf du cours", code == 0, lignes[-1] if lignes else "aucune sortie")

    # --- les tests eux-memes ------------------------------------------------
    def tests(self):
        if not os.path.isfile(self.autoit):
            self.etape("autoit", False, "AutoIt3.exe introuvable : " + self.autoit)
            return
        for nom, rel, drapeau, bilan_rel in TESTS:
            code, sortie = _lancer([self.autoit, "/ErrorStdOut", _chemin(rel), drapeau], RACINE)
            bilan = ""
            p_bilan = _chemin(bilan_rel)
            if os.path.isfile(p_bilan):
                with open(p_bilan, "r", encoding="utf-8", errors="replace") as h:
                    bilan = h.readline().strip()
            self.etape("test " + nom, code == 0,
                       "code=%d %s %s" % (code, bilan, sortie.strip()[:80]))

    # --- verrous d'image ----------------------------------------------------
    def verrous(self):
        script = _chemin("tools", "nova_png_check.py")
        for titre, png, spec in VERROUS:
            if not os.path.isfile(_chemin(png)):
                self.etape("image " + titre, False, "capture absente : " + png)
                continue
            if not os.path.isfile(_chemin(spec)):
                self.etape("image " + titre, False, "spec absente : " + spec)
                continue
            code, sortie = _lancer([sys.executable, script, png, spec], RACINE)
            lignes = [l for l in sortie.splitlines() if l.strip()]
            self.etape("image " + titre, code == 0,
                       lignes[-1] if lignes else "aucune sortie")


def main():
    a = argparse.ArgumentParser(description="Suite de verification Nova.")
    a.add_argument("--autoit", default=os.environ.get("NOVA_AUTOIT", AUTOIT_DEFAUT))
    a.add_argument("--au3check", default=os.environ.get("NOVA_AU3CHECK", AU3CHECK_DEFAUT))
    a.add_argument("--rapport", action="store_true", help="afficher aussi les etapes vertes")
    o = a.parse_args()

    s = Suite(o.autoit, o.au3check, o.rapport)
    s.portes()
    s.hygiene()
    s.arite()
    s.style()
    s.documentation()
    s.tests()
    s.verrous()
    print("suite : %d etapes, %d echecs" % (len(s.etapes), s.echecs))
    return s.echecs


if __name__ == "__main__":
    sys.exit(main())
