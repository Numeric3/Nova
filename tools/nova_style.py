#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""nova_style.py - gabarit d'ecriture des sources .au3 du moteur Nova.

Le style reprend celui des UDF AutoIt de reference (AutoItObject 1.2.8.2) :

  ; #INDEX# ...     entete du module : titre, version, auteur, licence
  ; #CURRENT# ...   index des fonctions publiques du fichier
  ; #INTERNAL# ...  index des fonctions privees
  ; #FUNCTION# ...  un bloc par Func, champs canoniques, Author = Numeric1

Pourquoi un outil et pas une convention orale : un gabarit qui n'est pas verifie
decroche au premier correctif. --check est une etape de la suite, et --apply ne
touche QUE des lignes de commentaire. --code-audit le prouve en comparant les
fichiers amputes de leurs commentaires.

Usage :
  python tools/nova_style.py --apply                 # tous les sources
  python tools/nova_style.py --apply src/NovaCore.au3
  python tools/nova_style.py --check
  python tools/nova_style.py --code-audit AVANT APRES

--check renvoie le nombre de problemes constates.
"""
import argparse
import os
import re
import sys

LARGEUR = 129
AUTEUR = "Numeric1"

REGLE_FERMEE = ("; " + "=" * (LARGEUR - 2) + "\r\n")
RE_REGLE = re.compile(r"^;\s*#([A-Z_]+)#\s*=+\s*$")
RE_FUNC = re.compile(r"^\s*[Ff][Uu][Nn][Cc]\s+([A-Za-z_]\w*)\s*(\(.*\))\s*$")
RE_SEP = re.compile(r"^;\s*[=\-]{6,}\s*$")

# etiquette complete, alignee : le deux-points tombe en colonne 21
ETIQUETTES = [
    ("Name", "; Name...........: "),
    ("Description", "; Description ...: "),
    ("Syntax", "; Syntax.........: "),
    ("Parameters", "; Parameters ....: "),
    ("Return values", "; Return values .: "),
    ("Author", "; Author ........: "),
    ("Modified", "; Modified.......: "),
    ("Remarks", "; Remarks .......: "),
    ("Related", "; Related .......: "),
    ("Link", "; Link ..........: "),
    ("Example", "; Example .......: "),
]
CLES = [(nom, e[2:]) for nom, e in ETIQUETTES]           # sans le point-virgule
COLONNE = len(ETIQUETTES[0][1])
SUITE = "; " + " " * (COLONNE - 2)

# entete de module, meme colonne que les champs de fonction
ETIQUETTES_INDEX = [
    ("Title", "; Title .........: "),
    ("AutoIt Version", "; AutoIt Version : "),
    ("Language", "; Language ......: "),
    ("Description", "; Description ...: "),
    ("Author(s)", "; Author(s) .....: "),
    ("Copyright", "; Copyright .....: "),
    ("License", "; License .......: "),
]
VERSION_AUTOIT = "3.3.16.1"
LANGUE = "English"
COPYRIGHT = "(C) 2026 Numeric1"
LICENCE = "MIT - see the LICENSE file at the package root"

FICHIERS = ["Nova.au3", "src/NovaCore.au3", "src/NovaGfx.au3", "src/NovaCapture.au3",
            "src/NovaGame.au3", "src/NovaABI.au3", "examples/01_hello.au3",
            "examples/02_plateforme.au3", "examples/03_catch.au3",
            "tests/01_reference.au3", "tests/02_lifecycle.au3"]

# Mots francais. Liste volontairement etroite : elle ne remplace pas une
# relecture, elle empeche qu'un correctif rapide relaisse une phrase francaise
# dans un fichier devenu anglais. Les homographes anglais (« image », « part »)
# en sont exclus : ils feraient grincer le gate pour rien.
FR = ("dans pour avec sous sur par tres aussi mais donc toute toutes chaque notre "
      "vos leurs entre apres vers voici alors trop bien cette cet ces celui ceux "
      "faire fait etre avoir peut doivent renvoie renvoient valeur valeurs "
      "couleur couleurs choix ainsi moyennant "
      "le la les un une des du et est sont ne qui que dont ou ni car puis enfin "
      "comme quand tandis peu beaucoup assez mal haut bas dit dire donne prendre "
      "mettre peuvent doit doivent va vont passe reste tient tiens rend vaut lire "
      "ecrire voir trouve connu connue chaine ligne rangee colonne fenetre "
      "mesure lente rapide vitesse seul seule seuls seules autres "
      "rien personne aucun aucune mieux meilleur dessous dessus chez sans sauf "
      "parce presque jamais deja encore ici tard matin soir veux peux "
      "pourrait devraient seraient avaient aide permettre eviter evite obtenu "
      "obtenir hauteur largeur longueur profondeur epaisseur mince noeud "
      "feuille feuilles terre herbe trou trous texte mots vie vies jeu jeux "
      "joueur jouer joue appelee appelant appeles nommee vaudrait fera serait "
      "priori dela deca davantage celui-ci manuel ouvre fermer "
      "seconde minute heure heures debut milieu cote "
      )
RE_FR = re.compile(r"\b(" + "|".join(sorted(set(FR.split()), key=len, reverse=True)) + r")\b", re.I)


def regle(tag):
    tete = "; #%s# " % tag
    return (tete + "=" * (LARGEUR - len(tete)) + "\r\n")


def lire(chemin):
    with open(chemin, "r", encoding="utf-8", newline="") as h:
        return h.read().splitlines(True)


def ecrire(chemin, lignes):
    with open(chemin, "w", encoding="utf-8", newline="") as h:
        h.write("".join(lignes))


def syntaxe(ligne_func):
    """Remet la signature en forme Syntax. : requis [, optionnels = defaut]."""
    m = RE_FUNC.match(ligne_func.rstrip("\r\n"))
    nom, corps = m.group(1), m.group(2)
    corps = corps.strip()
    corps = corps[1:-1] if corps.startswith("(") and corps.endswith(")") else corps
    requis, optionnels = [], []
    for p in [x.strip() for x in corps.split(",") if x.strip()]:
        if "=" in p:
            n, v = p.split("=", 1)
            optionnels.append(n.strip() + " = " + v.strip())
        else:
            requis.append(p)
    s = nom + "(" + ", ".join(requis)
    if optionnels:
        # la forme de reference (AutoItObject) met la virgule DANS le crochet
        s += (" [, " if requis else "[") + ", ".join(optionnels) + "]"
    return s + ")"


RE_DEBUT = re.compile(r"^\s*[Ff][Uu][Nn][Cc]\s+([A-Za-z_]\w*)\s*\(")


def fonctions(lignes):
    """[(ligne du Func, nom, Syntax.)] -- en repliant les signatures a '_'.

    _Nova_Text et _Nova_TextUI ont une signature etalee sur deux lignes : sans
    repli, ces deux-la echappent au gabarit et a l'index, et rien dans le
    fichier ne le signale. C'est exactement la panne que cette liste evite.
    """
    out = []
    i = 0
    while i < len(lignes):
        s = lignes[i].rstrip("\r\n")
        m = RE_DEBUT.match(s)
        if m:
            j, complet = i, s
            while complet.rstrip().endswith("_") and j + 1 < len(lignes):
                j += 1
                complet = complet.rstrip()[:-1].rstrip() + " " + lignes[j].strip()
            mm = RE_FUNC.match(complet)
            if mm:
                out.append((i, mm.group(1), syntaxe(complet + "\r\n")))
            i = j
        i += 1
    return out


CHAMPS = "|".join(nom for nom, _ in ETIQUETTES)
RE_CHAMP = re.compile(r"^(%s)\s*\.+\s*:\s?(.*)$" % CHAMPS)
RE_VIDE = re.compile(r"^[;\s=]*$")


def lire_bloc(lignes, debut, fin):
    """Decoupe un bloc #FUNCTION# en {champ: [valeurs]}.

    Une etiquette sans valeur (« Related .......: » suivi de rien) est une
    etiquette quand meme : comparer au prefixe pres, y compris l'espace final,
    ferait de cette ligne la continuation du champ precedent, et le bloc
    grossirait a chaque passe.
    """
    champs, courant = {}, None
    for l in lignes[debut:fin]:
        s = l.rstrip("\r\n")
        if not s.strip().startswith(";") or RE_REGLE.match(s) or RE_VIDE.match(s):
            continue
        t = s.strip()[1:]
        m = RE_CHAMP.match(t.strip())
        if m:
            courant = m.group(1)
            champs.setdefault(courant, []).append(m.group(2).strip())
        elif courant and t.strip():
            champs[courant].append(t.strip())
    return champs


def bloc_function(nom, syntax, champs):
    """Bloc canonique : les champs connus sont conserves mot pour mot."""
    def valeurs(cle, defaut):
        if cle in champs and any(x.strip() for x in champs[cle]):
            return [x.strip() for x in champs[cle]]
        return [defaut]

    contenu = {
        "Name": [nom],
        "Description": valeurs("Description", ""),
        "Syntax": [syntax],
        "Parameters": valeurs("Parameters", ""),
        "Return values": valeurs("Return values", ""),
        "Author": [AUTEUR],
        "Modified": valeurs("Modified", ""),
        "Remarks": valeurs("Remarks", ""),
        "Related": valeurs("Related", ""),
        "Link": valeurs("Link", ""),
        "Example": valeurs("Example", ""),
    }
    etiquette = dict(ETIQUETTES)
    out = [regle("FUNCTION")]
    for champ, _ in ETIQUETTES:
        for k, v in enumerate(contenu[champ]):
            out.append((etiquette[champ] if k == 0 else SUITE) + v + "\r\n")
    out.append(REGLE_FERMEE)
    return out


def bloc_libre(lignes, debut, fin):
    """Texte brut d'un commentaire ordinaire, une entree par ligne."""
    textes = []
    for l in lignes[debut:fin]:
        s = l.rstrip("\r\n").strip()
        if s.startswith(";") and not RE_SEP.match(s):
            textes.append(s[1:].strip())
    return textes


def commentaire_au_dessus(lignes, i_func):
    """(debut, fin, est_gabarit, champs) du commentaire colle au Func, ou i_func.

    Le regle de fermeture d'un bloc #FUNCTION# est faite de 127 '=' : la
    distinguer d'une separateur de section (77 '=' environ) est indispensable,
    sinon le bloc tout juste ecrit est pris pour un ornement et le fichier
    redevient illisible a la passe suivante.
    """
    j = i_func - 1
    if j < 0 or not lignes[j].strip().startswith(";"):
        return i_func, i_func, False, {}
    ferme = REGLE_FERMEE.rstrip("\r\n")
    if lignes[j].rstrip("\r\n") == ferme:                 # bloc #FUNCTION#
        k = j
        while k >= 0 and not RE_REGLE.match(lignes[k].rstrip("\r\n")):
            if not lignes[k].strip().startswith(";"):
                return i_func, i_func, False, {}
            k -= 1
        if k < 0:
            return i_func, i_func, False, {}
        return k, j + 1, True, lire_bloc(lignes, k, j + 1)
    k = j
    while k >= 0:
        s = lignes[k].rstrip("\r\n")
        if RE_REGLE.match(s) or RE_SEP.match(s) or not s.strip().startswith(";"):
            break
        k -= 1
    k += 1
    if k > j:
        return i_func, i_func, False, {}
    textes = bloc_libre(lignes, k, j + 1)
    champs = {}
    if textes:
        champs["Description"] = [textes[0]]
        if len(textes) > 1:
            champs["Remarks"] = textes[1:]
    return k, j + 1, False, champs


def indexer(lignes, tag, noms):
    bloc = []
    if noms:
        bloc = [regle(tag)] + [";" + n + "\r\n" for n in noms] + [REGLE_FERMEE]
    tete = regle(tag).rstrip("\r\n")
    debut = None
    for i, l in enumerate(lignes):
        if l.rstrip("\r\n") == tete:
            debut = i
            break
    if debut is not None:
        fin = debut + 1
        while fin < len(lignes) and lignes[fin].rstrip("\r\n") != REGLE_FERMEE.rstrip("\r\n"):
            fin += 1
        return lignes[:debut] + bloc + lignes[fin + 1:]
    if not bloc:
        return lignes
    i = 0
    while i < len(lignes):
        s = lignes[i].strip()
        if s.startswith("#include") or s.startswith(";") or not s:
            i += 1
            continue
        break
    return lignes[:i] + [u"\r\n"] + bloc + lignes[i:]


def reconstruire(chemin):
    lignes = lire(chemin)
    fics = fonctions(lignes)
    n = 0
    for i_func, nom, syntax in reversed(fics):
        debut, fin, gabarit, champs = commentaire_au_dessus(lignes, i_func)
        lignes[debut:fin] = bloc_function(nom, syntax, champs)
        n += 1
    noms = [x[1] for x in fics]
    lignes = indexer(lignes, "CURRENT", sorted([x for x in noms if not x.startswith("__")], key=str.lower))
    lignes = indexer(lignes, "INTERNAL", sorted([x for x in noms if x.startswith("__")], key=str.lower))
    return lignes, n


# ---------------------------------------------------------------------------
# gates
# ---------------------------------------------------------------------------

def index_lu(lignes, tag):
    tete = regle(tag).rstrip("\r\n")
    for i, l in enumerate(lignes):
        if l.rstrip("\r\n") == tete:
            out = []
            for j in range(i + 1, len(lignes)):
                s = lignes[j].rstrip("\r\n")
                if s == REGLE_FERMEE.rstrip("\r\n"):
                    return out
                if s.startswith(";"):
                    out.append(s[1:])
            return out
    return None


def index_champs(lignes):
    """{champ: [textes]} de l'entete #INDEX#, ou None si le bloc est absent.

    Les etiquettes de l'entete mesurent la meme colonne que celles des fonctions,
    donc une ligne de suite se reconnait de la meme facon : pas de `Nom ...:`
    au debut veut dire continuation de la valeur precedente.
    """
    tete = regle("INDEX").rstrip("\r\n")
    # etiquettes sans le point-virgule : les lignes de corps sont recodees sans lui
    etiquettes = [e[2:].strip() for _, e in ETIQUETTES_INDEX]
    for i, l in enumerate(lignes):
        if l.rstrip("\r\n") != tete:
            continue
        champs, cle = {}, None
        for j in range(i + 1, len(lignes)):
            s = lignes[j].rstrip("\r\n")
            if s == REGLE_FERMEE.rstrip("\r\n"):
                return champs
            if not s.startswith(";"):
                break
            texte = s[1:].strip()
            trouve = None
            for e in etiquettes:
                if texte.startswith(e):
                    trouve = e
                    break
            if trouve:
                cle = texte[:len(trouve) - 1].strip(" .")
                champs[cle] = [texte[len(trouve):].strip()]
            elif cle:
                champs[cle].append(texte)
        break
    return None


def verifier(chemin):
    torts = []
    with open(chemin, "rb") as h:
        brut = h.read()
    if sum(1 for b in brut if b > 127):
        torts.append("octets non ASCII (%d)" % sum(1 for b in brut if b > 127))
    if brut.replace(b"\r\n", b"").count(b"\n"):
        torts.append("fin de ligne LF seule")

    lignes = lire(chemin)
    commentaires = "\n".join(l.rstrip("\r\n") for l in lignes
                             if l.strip().startswith(";"))
    # les arretes francais sont en minuscules ; [PAR-VALUE] est un marquage d'ABI
    fr = sorted(set(w.lower() for w in RE_FR.findall(commentaires) if not w.isupper()))
    if fr:
        torts.append("francais dans les commentaires : " + ", ".join(fr[:8]))
    entete = index_champs(lignes)
    if entete is None:
        torts.append("entete #INDEX# absente")
    else:
        for champ in ("Title", "Description"):
            if not [x for x in entete.get(champ, []) if x.strip()]:
                torts.append("entete #INDEX# : %s vide" % champ)
        if entete.get("Author(s)", [""])[0].strip() != AUTEUR:
            torts.append("entete #INDEX# : Author(s) = %s attendu" % AUTEUR)
        if not [x for x in entete.get("License", []) if x.strip()]:
            torts.append("entete #INDEX# : License vide")

    fics = fonctions(lignes)
    noms = [x[1] for x in fics]
    for tag, attendu in (("CURRENT", sorted([n for n in noms if not n.startswith("__")], key=str.lower)),
                         ("INTERNAL", sorted([n for n in noms if n.startswith("__")], key=str.lower))):
        lu = index_lu(lignes, tag)
        if not attendu:
            continue
        if lu is None:
            torts.append("index #%s# absent (%d fonctions)" % (tag, len(attendu)))
        elif [x for x in lu if x != ""] != attendu:
            torts.append("index #%s# perime : %d lignes pour %d fonctions" % (tag, len(lu), len(attendu)))

    for i_func, nom, syntax in fics:
        debut, fin, gabarit, champs = commentaire_au_dessus(lignes, i_func)
        if not gabarit:
            torts.append("%s : bloc #FUNCTION# absent (ligne %d)" % (nom, i_func + 1))
            continue
        if champs.get("Name", [""])[0] != nom:
            torts.append("%s : Name. different de la Func" % nom)
        if champs.get("Syntax", [""])[0] != syntax:
            torts.append("%s : Syntax. pas a jour" % nom)
        if champs.get("Author", [""])[0] != AUTEUR:
            torts.append("%s : Author ........: %s attendu" % (nom, AUTEUR))
        if not champs.get("Description", [""])[0].strip():
            torts.append("%s : Description vide" % nom)
    return torts


def hors_commentaires(chemin):
    """Le fichier reduit a ses lignes de code : c'est la preuve qu'un passage
    esthetique n'a deplace ni instruction ni virgule. Les lignes vides sont
    eliminees, elles ne sont pas du code ; une remarque en fin de ligne n'en est
    pas non plus, d'ou la troncature au premier point-virgule hors des chaines."""
    with open(chemin, "rb") as h:
        brut = h.read().replace(b"\r\n", b"\n").decode("utf-8", "replace")
    lignes = []
    for l in brut.split("\n"):
        s = l.strip()
        if not s or s.startswith(";"):
            continue
        coupe, dans = [], False
        for c in l:
            if c == '"':
                dans = not dans
            if c == ";" and not dans:
                break
            coupe.append(c)
        s = "".join(coupe).rstrip()
        if s:
            lignes.append(s)
    return "\n".join(lignes)


def bloc_index(champs):
    """Entete #INDEX# canonicale : les champs connus restent mot pour mot."""
    contenu = [("Title", champs.get("Title")),
               ("AutoIt Version", champs.get("AutoIt Version", [VERSION_AUTOIT])),
               ("Language", champs.get("Language", [LANGUE])),
               ("Description", champs.get("Description")),
               ("Author(s)", champs.get("Author(s)", [AUTEUR])),
               ("Copyright", champs.get("Copyright", [COPYRIGHT])),
               ("License", champs.get("License", [LICENCE]))]
    out = [regle("INDEX")]
    for cle, valeur in contenu:
        if not valeur:
            continue
        if isinstance(valeur, str):
            valeur = [valeur]
        for k, texte in enumerate(valeur):
            etiquette = dict(ETIQUETTES_INDEX)[cle] if k == 0 else SUITE
            out.append(etiquette + texte.strip() + "\r\n")
    out.append(REGLE_FERMEE)
    return out


def banniere_legacy(lignes):
    """[debut, fin) de l'ancienne banniere de commentaires en tete, sinon None.

    Les fichiers commencaient par un pavé français encadré de deux regles `; ===`.
    Le laisser sous un #INDEX# anglais ferait deux entetes, et le gate langue le
    signalerait a tort comme du francais oublie : l'outil le remplace.
    """
    regle_open = re.compile(r"^;\s*={20,}\s*$")
    if not lignes or not regle_open.match(lignes[0].rstrip("\r\n")):
        return None
    for i in range(1, min(len(lignes), 40)):
        if regle_open.match(lignes[i].rstrip("\r\n")):
            return (0, i + 1)
    return None


def ecrire_index(chemin, lignes, champs):
    """Remplace l'entete #INDEX# existante, la banniere heritee, ou l'insere."""
    tete = regle("INDEX").rstrip("\r\n")
    for i, l in enumerate(lignes):
        if l.rstrip("\r\n") == tete:
            fin = i + 1
            while fin < len(lignes) and lignes[fin].rstrip("\r\n") != REGLE_FERMEE.rstrip("\r\n"):
                fin += 1
            if fin >= len(lignes):
                raise SystemExit(chemin + " : entete #INDEX# sans regle de fermeture")
            return lignes[:i] + bloc_index(champs) + lignes[fin + 1:]
    legacy = banniere_legacy(lignes)
    if legacy:
        return bloc_index(champs) + lignes[legacy[1]:]
    return bloc_index(champs) + lignes


def remplir(chemin, prose):
    """Reecrit les blocs #FUNCTION# avec le texte d'un fichier JSON.

    Le JSON est {nom_fonction: {champ: valeur ou [lignes]}}. Une valeur vide ou
    absente laisse le champ tel quel : on peut donc remplir un module en
    plusieurs fois sans effacer ce qui est deja ecrit, et l'alignement des
    etiquettes reste controle par un seul code.
    """
    import json
    lignes = lire(chemin)
    entete = prose.get("_FILE_")
    if entete:
        for champ in entete:
            if champ not in dict(ETIQUETTES_INDEX):
                raise SystemExit("champ d'entete inconnu dans le JSON : " + champ)
        lignes = ecrire_index(chemin, lignes, entete)
    fait = 0
    for i_func, nom, syntax in reversed(fonctions(lignes)):
        texte = prose.get(nom)
        if not texte:
            continue
        debut, fin, gabarit, champs = commentaire_au_dessus(lignes, i_func)
        if not gabarit:
            debut, fin, gabarit, champs = commentaire_au_dessus(lignes, i_func)
        for champ, valeur in texte.items():
            if champ not in dict(ETIQUETTES):
                raise SystemExit("champ inconnu dans le JSON : " + champ)
            if isinstance(valeur, str):
                valeur = [valeur]
            if any(str(v).strip() for v in valeur):
                champs[champ] = [str(v).strip() for v in valeur]
        lignes[debut:fin] = bloc_function(nom, syntax, champs)
        fait += 1
    ecrire(chemin, lignes)
    return fait


def main():
    o = argparse.ArgumentParser(description="Gabarit d'ecriture Nova.")
    o.add_argument("--apply", nargs="*", metavar="FICHIER", default=None)
    o.add_argument("--check", action="store_true")
    o.add_argument("--fill", nargs=2, metavar=("FICHIER", "PROSE_JSON"))
    o.add_argument("--code-audit", nargs=2, metavar=("AVANT", "APRES"))
    a = o.parse_args()
    racine = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

    if a.fill:
        import json
        rel, jq = a.fill
        chemin = rel if os.path.isabs(rel) else os.path.join(racine, rel)
        avec = jq if os.path.isabs(jq) else os.path.join(racine, jq)
        with open(avec, "r", encoding="utf-8") as h:
            prose = json.load(h)
        n = remplir(chemin, prose)
        noms = [f[1] for f in fonctions(lire(chemin))]
        demandes = [k for k in prose if k != "_FILE_"]
        manquant = [k for k in demandes if k not in noms]
        print("%-28s %d blocs remplis sur %d demandes%s"
              % (rel, n, len(demandes), "  + entete #INDEX#" if "_FILE_" in prose else ""))
        if manquant:
            print("  inconnues dans ce fichier : " + ", ".join(manquant[:8]))
        return 1 if manquant else 0

    if a.code_audit:
        avant, apres = a.code_audit
        avant = avant if os.path.isabs(avant) else os.path.join(racine, avant)
        apres = apres if os.path.isabs(apres) else os.path.join(racine, apres)
        identique = hors_commentaires(avant) == hors_commentaires(apres)
        print("code identique : " + ("oui" if identique else "NON, des lignes de code ont bouge"))
        return 0 if identique else 1

    if a.apply is not None:
        cibles = a.apply or FICHIERS
        total = 0
        for rel in cibles:
            chemin = rel if os.path.isabs(rel) else os.path.join(racine, rel)
            lignes, n = reconstruire(chemin)
            ecrire(chemin, lignes)
            total += n
            print("%-28s %2d fonctions reformattees" % (rel, n))
        print("gabarit applique : %d fonctions, %d fichiers" % (total, len(cibles)))
        return 0

    if a.check:
        torts = 0
        for rel in FICHIERS:
            chemin = os.path.join(racine, rel)
            if not os.path.isfile(chemin):
                continue
            for t in verifier(chemin):
                print("%-28s %s" % (rel, t))
                torts += 1
        print("gabarit : %d problemes" % torts)
        return min(torts, 255)

    print("utiliser --apply, --check ou --code-audit")
    return 2


if __name__ == "__main__":
    sys.exit(main())
