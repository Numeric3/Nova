#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""nova_pdf.py - met le cours en page, et le prouve.

    python tools/nova_pdf.py                 # docs/course.md -> docs/Nova-course.pdf
    python tools/nova_pdf.py --check         # + les verrous, c'est l'etape de la suite
    python tools/nova_pdf.py --check --autoit <AutoIt3.exe> --au3check <Au3Check.exe>

Trois choses sont verrouillees ici, pas seulement colorees :

1. le bloc ```listing``` est LE fichier examples/03_catch.au3, ligne pour ligne :
   un cours qui cite un programme different de celui qu'il livre est un mensonge ;
2. tout bloc d'AutoIt qui commence par un #include ET appelle _Nova_Run est tenu
   pour un programme complet : il doit compiler (Au3Check) et rester vivant trois
   secondes sous l'interpreteur (les fenetres sont tuees par le verrou, c'est voulu) ;
   les extraits d'une lecon qui construit sur le programme precedent ne sont pas
   des programmes, et un verrou qui les compterait comme tels ment sur le cours ;
3. le nombre de chapitres et le nombre de pages sont asserts : une page blanche
   gagnee par un reglage de police ne doit pas passer pour une version amelioree.

Le PDF est identique a deux constructions consecutives (rl_config.invariant) :
c'est ce qui permet a nova_pack.py de l'emballer sans casser l'empreinte du zip.
"""
import argparse
import os
import re
import shutil
import subprocess
import sys

from reportlab import rl_config

rl_config.invariant = 1  # dates et ID fixes : deux builds, memes octets

from reportlab.lib.enums import TA_CENTER
from reportlab.lib import colors
from reportlab.lib.pagesizes import A4
from reportlab.lib.styles import ParagraphStyle
from reportlab.lib.units import cm
from reportlab.pdfbase.pdfmetrics import stringWidth
from reportlab.pdfgen import canvas as _canvas
from reportlab.platypus import (BaseDocTemplate, Frame, Image, KeepTogether, PageBreak, PageTemplate,
                                Paragraph, Spacer, Table, TableStyle, XPreformatted)
from reportlab.platypus.tableofcontents import TableOfContents
from reportlab.graphics.shapes import Drawing, Line, Rect, String

RACINE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
AUTOIT_DEFAUT = os.environ.get("NOVA_AUTOIT", r"C:\Program Files (x86)\AutoIt3\AutoIt3.exe")
COUVERTURE = None
MARGE_G = 2.2 * cm
MARGE_B = 1.9 * cm
MARGE_H = 2.0 * cm
LARGEUR = A4[0] - MARGE_G - 2.2 * cm
HAUTEUR = A4[1] - MARGE_H - MARGE_B

ENCRE = colors.HexColor("#12161c")
DNU = colors.HexColor("#5d6773")
BLEU = colors.HexColor("#0f3d6e")
BLEU_CLAIR = colors.HexColor("#e7eef7")
OR = colors.HexColor("#c98a12")
ROUGE = colors.HexColor("#a32020")
VERT = colors.HexColor("#1c6b4a")
CODE_FOND = colors.HexColor("#f4f6f9")
CODE_BORD = colors.HexColor("#ccd6e2")
C = {"bleu": "#1f3f77", "vert": "#1d6b3f", "rouge": "#a3401c", "violet": "#5b3a8e",
     "gris": "#6a7480", "noir": "#12161c", "cyan": "#0d6a72"}

CORPS = ParagraphStyle("corps", fontName="Helvetica", fontSize=9.6, leading=13.2,
                       spaceAfter=6, textColor=ENCRE)
CHAPITRE = ParagraphStyle("chapitre", parent=CORPS, fontName="Helvetica-Bold", fontSize=14.5,
                          leading=17.5, textColor=BLEU)
TITRE_COVER = ParagraphStyle("cover", parent=CORPS, fontName="Helvetica-Bold", fontSize=32,
                             leading=36, textColor=colors.white)
SOUS_TITRE = ParagraphStyle("cover2", parent=CORPS, fontSize=13.5, leading=17,
                            textColor=colors.HexColor("#cfe0f2"))
H3 = ParagraphStyle("h3", parent=CORPS, fontName="Helvetica-Bold", fontSize=10.6, leading=13.6,
                    spaceBefore=9, spaceAfter=3, textColor=colors.HexColor("#213c5c"))
PUCE = ParagraphStyle("puce", parent=CORPS, spaceAfter=3, leftIndent=11)
NUM = ParagraphStyle("num", parent=CORPS, spaceAfter=3, leftIndent=15, firstLineIndent=-15)
CELL = ParagraphStyle("cell", parent=CORPS, fontSize=8.4, leading=10.8, spaceAfter=0)
CELL_H = ParagraphStyle("cellh", parent=CELL, fontName="Helvetica-Bold",
                        textColor=colors.HexColor("#12263c"))
CODE = ParagraphStyle("code", fontName="Courier", fontSize=7.2, leading=9.1,
                      textColor=colors.HexColor(C["noir"]), backColor=CODE_FOND,
                      borderColor=CODE_BORD, borderWidth=0.5, borderPadding=5,
                      leftIndent=6, rightIndent=6)
CITATION = ParagraphStyle("cite", parent=CORPS, fontSize=9.0, leading=12.2)
TOC_L1 = ParagraphStyle("toc1", parent=CORPS, fontName="Helvetica-Bold", fontSize=10,
                        leading=15.5, spaceAfter=1, textColor=BLEU)


# --- coloration AutoIt --------------------------------------------------------
MOTS = set(("func endfunc endif elseif else if then while wend for next to step return local "
            "global static const and or not exit select case endselect continueloop breakloop "
            "dim include include-once byref true false null with endwith enum as in is mod "
            "switch endstruct").split())
RE_CODE = re.compile(r"(?P<comment>;[^\n]*)|(?P<string>\"(?:[^\"]|\"\")*\")|"
                     r"(?P<var>\$[A-Za-z0-9_]+)|"
                     r"(?P<num>\b0[xX][0-9A-Fa-f]+\b|\b\d+(?:\.\d+)?\b)|"
                     r"(?P<word>[A-Za-z_][A-Za-z0-9_]*)")


def colore_autoit(lignes):
    """AutoIt -> balises reportlab, en une seule passe : pas de remplacement imbrique."""
    out = []
    for l in lignes:
        s = l.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
        res, pos = [], 0
        for m in RE_CODE.finditer(s):
            res.append(s[pos:m.start()])
            pos = m.end()
            t = m.group()
            if m.group("comment"):
                res.append('<font name="Helvetica-Oblique" color="%s">%s</font>' % (C["gris"], t))
            elif m.group("string"):
                res.append('<font color="%s">%s</font>' % (C["vert"], t))
            elif m.group("var"):
                res.append('<font color="%s">%s</font>' % (C["bleu"], t))
            elif m.group("num"):
                res.append('<font color="%s">%s</font>' % (C["violet"], t))
            else:
                bas = t.lower()
                if bas in MOTS:
                    res.append('<font name="Courier-Bold" color="%s">%s</font>' % (C["rouge"], t))
                elif s[m.end():m.end() + 1] == "(":
                    res.append('<font color="%s">%s</font>' % (C["cyan"], t))
                else:
                    res.append(t)
        res.append(s[pos:])
        out.append("".join(res))
    return "\n".join(out)


def echappe(s):
    s = s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
    s = re.sub(r"\*\*(.+?)\*\*", r"<b>\1</b>", s)
    s = re.sub(r"`([^`]+)`",
               r'<font face="Courier" size="8.6" color="%s">\1</font>' % C["rouge"], s)
    return s


# --- pieces de mise en page ---------------------------------------------------
def bloc_code(lignes, langue, debords, titre=None):
    """Un pave de code : police retractee jusqu'a ce que la ligne la plus longue tienne."""
    if not lignes:
        return []
    taille = 5.4
    for cand in (7.2, 6.9, 6.6, 6.3, 6.0, 5.7, 5.4):
        if max(stringWidth(l, "Courier", cand) for l in lignes) <= LARGEUR - 22:
            taille = cand
            break
    else:
        debords.append(max(lignes, key=len).strip()[:64])
    style = ParagraphStyle("code%.1f" % taille, parent=CODE, fontSize=taille,
                           leading=taille * 1.27)
    corps = colore_autoit(lignes) if langue == "autoit" else "\n".join(
        l.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;") for l in lignes)
    pave = XPreformatted(corps, style)
    morceaux = []
    if titre:
        entete = Table([[Paragraph(titre, ParagraphStyle(
            "codetitre", parent=CODE, fontSize=7.6, leading=9.4,
            textColor=colors.HexColor("#2f5580"),
            backColor=colors.HexColor("#dde7f2"), borderWidth=0, borderPadding=4,
            leftIndent=6))]], colWidths=[LARGEUR])
        entete.setStyle(TableStyle([("LINEBELOW", (0, 0), (-1, -1), 0, CODE_BORD)]))
        morceaux.append(entete)
    morceaux.append(pave)
    return [Spacer(1, 3)] + morceaux + [Spacer(1, 6)]


def tableau(lignes):
    rangees = []
    for l in lignes:
        propre = l.strip().strip("|")
        if re.match(r"^\s*:?-{2,}\s*(\|\s*:?-{2,}\s*)*$", propre):
            continue
        rangees.append([c.strip() for c in propre.split("|")])
    if len(rangees) < 2:
        return []
    ncol = max(len(r) for r in rangees)
    for r in rangees:
        while len(r) < ncol:
            r.append("")
    # des colonnes egales etalent un tableau « Mot | Note » sur toute la page :
    # la largeur suit le texte le plus long de la colonne, plafonne a 55 %
    poids = []
    for j in range(ncol):
        plus_long = max(rangees, key=lambda r, j=j: max(len(c) for c in [r[j] if j < len(r) else ""]))
        m = stringWidth((plus_long[j] if j < len(plus_long) else ""), "Helvetica", 8.4)
        poids.append(max(min(m + 10, LARGEUR * 0.55), 34))
    cols = [p / sum(poids) * LARGEUR for p in poids]
    grille = Table([[Paragraph(echappe(c), CELL_H if k == 0 else CELL)
                     for k, c in enumerate(r)] for r in rangees], colWidths=cols, repeatRows=1)
    st = [("BACKGROUND", (0, 0), (-1, 0), colors.HexColor("#dbe6f2")),
          ("LINEBELOW", (0, 0), (-1, 0), 0.9, colors.HexColor("#9fb4cd")),
          ("GRID", (0, 0), (-1, -1), 0.3, colors.HexColor("#c3cfdd")),
          ("VALIGN", (0, 0), (-1, -1), "TOP"),
          ("LEFTPADDING", (0, 0), (-1, -1), 5), ("RIGHTPADDING", (0, 0), (-1, -1), 5),
          ("TOPPADDING", (0, 0), (-1, -1), 4), ("BOTTOMPADDING", (0, 0), (-1, -1), 4)]
    for i in range(1, len(rangees)):
        if i % 2 == 0:
            st.append(("BACKGROUND", (0, i), (-1, i), colors.HexColor("#f5f8fb")))
    grille.setStyle(TableStyle(st))
    return [Spacer(1, 2), grille, Spacer(1, 7)]


BANDES = {"TIP": (BLEU, colors.HexColor("#eaf1fa")),
          "TRAP": (ROUGE, colors.HexColor("#fbeeee")),
          "CHECKPOINT": (VERT, colors.HexColor("#eaf5ef")),
          "TRY": (colors.HexColor("#5b3a8e"), colors.HexColor("#f1ecf8"))}


def citation(lignes):
    texte = " ".join(l.strip() for l in lignes)
    m = re.match(r"^\*\*(TIP|TRAP|CHECKPOINT|TRY):\*\*\s*(.*)$", texte)
    if m:
        marque, reste = m.group(1), m.group(2)
        bord, fond = BANDES[marque]
        boite = Table([[Paragraph("<b>%s</b>" % marque.capitalize(),
                                  ParagraphStyle("marque", parent=CITATION,
                                                 fontName="Helvetica-Bold", fontSize=8.4,
                                                 leading=10.2, textColor=colors.white)),
                        Paragraph(echappe(reste),
                                  ParagraphStyle("cite2", parent=CITATION, spaceAfter=0))]],
                      colWidths=[2.3 * cm, LARGEUR - 2.9 * cm])
        boite.setStyle(TableStyle([
            ("BACKGROUND", (0, 0), (0, 0), bord),
            ("BACKGROUND", (1, 0), (1, 0), fond),
            ("VALIGN", (0, 0), (-1, -1), "MIDDLE"),
            ("LEFTPADDING", (0, 0), (0, 0), 7), ("RIGHTPADDING", (0, 0), (0, 0), 5),
            ("LEFTPADDING", (1, 0), (1, 0), 8), ("RIGHTPADDING", (1, 0), (1, 0), 7),
            ("TOPPADDING", (0, 0), (-1, -1), 6), ("BOTTOMPADDING", (0, 0), (-1, -1), 6),
            ("BOX", (0, 0), (-1, -1), 0.4, bord)]))
        return [Spacer(1, 4), KeepTogether([boite]), Spacer(1, 7)]
    cite = Table([[Paragraph(echappe(texte),
                             ParagraphStyle("cite3", parent=CITATION, spaceAfter=0))]],
                 colWidths=[LARGEUR])
    cite.setStyle(TableStyle([("BACKGROUND", (0, 0), (-1, -1), colors.HexColor("#f6f2e6")),
                              ("LINEBEFORE", (0, 0), (0, -1), 2.2, OR),
                              ("LEFTPADDING", (0, 0), (-1, -1), 8),
                              ("TOPPADDING", (0, 0), (-1, -1), 6),
                              ("BOTTOMPADDING", (0, 0), (-1, -1), 6)]))
    return [Spacer(1, 3), cite, Spacer(1, 6)]


def diagramme_boucle():
    """Le cycle input -> Update -> Draw -> present, dessine, pas image."""
    d = Drawing(LARGEUR, 2.7 * cm)
    boites = [("read input", "#0f3d6e"), ("Update($fDT)", "#1c6b4a"),
              ("Draw()", "#a3401c"), ("present frame", "#5b3a8e")]
    large = (LARGEUR - 3 * 1.0 * cm) / 4.0
    for k, (texte, teinte) in enumerate(boites):
        x = k * (large + 1.0 * cm)
        d.add(Rect(x, 1.0 * cm, large, 0.9 * cm, fillColor=colors.HexColor(teinte),
                   strokeColor=None, rx=3, ry=3))
        d.add(String(x + large / 2.0, 1.32 * cm, texte, fontName="Helvetica-Bold", fontSize=8.4,
                     fillColor=colors.white, textAnchor="middle"))
        if k < 3:
            d.add(Line(x + large + 0.08 * cm, 1.45 * cm, x + large + 0.9 * cm, 1.45 * cm,
                       strokeWidth=1.2, strokeColor=DNU, markerEnd="Arrow",
                       markerPath="TriangleRight", markerColor=DNU, markerSize=5))
    d.add(Line(LARGEUR / 2.0, 0.95 * cm, LARGEUR / 2.0, 0.45 * cm, strokeWidth=1.1,
               strokeColor=DNU, strokeDashArray=[3, 2]))
    d.add(Line(LARGEUR / 2.0, 0.45 * cm, LARGEUR * 0.12, 0.45 * cm, strokeWidth=1.1,
               strokeColor=DNU, strokeDashArray=[3, 2]))
    d.add(Line(LARGEUR * 0.12, 0.45 * cm, LARGEUR * 0.12, 0.9 * cm, strokeWidth=1.1,
               strokeColor=DNU, strokeDashArray=[3, 2], markerEnd="Arrow",
               markerPath="TriangleUp", markerColor=DNU, markerSize=5))
    d.add(String(LARGEUR * 0.62, 0.18 * cm,
                 "60 times per second  -  $fDT is the time between two loops",
                 fontName="Helvetica-Oblique", fontSize=8.2, fillColor=DNU, textAnchor="middle"))
    return d


# --- lecture du cours ---------------------------------------------------------
def convertir(chemin_md, listing, debords):
    with open(chemin_md, encoding="utf-8") as h:
        brutes = h.read().replace("\r\n", "\n").split("\n")
    fluide, i, premier = [], 0, True
    while i < len(brutes):
        l = brutes[i]
        m = re.match(r"^```(\w*)\s*$", l)
        if m:
            langue, code = m.group(1), []
            i += 1
            while i < len(brutes) and not brutes[i].startswith("```"):
                code.append(brutes[i])
                i += 1
            i += 1  # the closing fence, when the document is balanced
            if langue == "listing":
                nom = code[0].strip() if code else ""
                if nom not in listing:
                    raise SystemExit("bloc listing inconnu : " + nom)
                lignes = listing[nom]
                for k in range(0, len(lignes), 38):
                    morceau = lignes[k:k + 38]
                    titre = nom if k == 0 else "%s  (line %d of %d)" % (nom, k + 1, len(lignes))
                    fluide.extend(bloc_code(morceau, "autoit", debords, titre))
                    if k:
                        fluide.append(PageBreak())
                continue
            fluide.extend(bloc_code(code, langue, debords))
            continue
        if l.strip().startswith("|"):
            tab = []
            while i < len(brutes) and brutes[i].strip().startswith("|"):
                tab.append(brutes[i])
                i += 1
            fluide.extend(tableau(tab))
            continue
        if l.startswith(">"):
            cite = []
            while i < len(brutes) and brutes[i].startswith(">"):
                cite.append(brutes[i].lstrip(">").strip())
                i += 1
            fluide.extend(citation([c for c in cite if c]))
            continue
        if re.match(r"^#{1,3} ", l):
            niveau = len(l) - len(l.lstrip("#"))
            texte = l[niveau:].strip()
            if niveau == 2:
                num = re.match(r"^(\d+)\.\s*(.*)$", texte)
                numero, reste = (num.group(1), num.group(2)) if num else ("", texte)
                entete = Table([[Paragraph("%02d" % int(numero) if numero else "",
                                           ParagraphStyle("puce-num", parent=CORPS,
                                                          fontName="Helvetica-Bold", fontSize=13,
                                                          leading=16, textColor=colors.white)),
                                 Paragraph(echappe(reste), CHAPITRE)]],
                               colWidths=[1.35 * cm, LARGEUR - 1.35 * cm])
                entete.setStyle(TableStyle([
                    ("BACKGROUND", (0, 0), (0, 0), BLEU),
                    ("BACKGROUND", (1, 0), (1, 0), BLEU_CLAIR),
                    ("VALIGN", (0, 0), (-1, -1), "MIDDLE"),
                    ("LEFTPADDING", (0, 0), (0, 0), 6), ("LEFTPADDING", (1, 0), (1, 0), 9),
                    ("TOPPADDING", (0, 0), (-1, -1), 5), ("BOTTOMPADDING", (0, 0), (-1, -1), 5)]))
                entete._tocText = "%s. %s" % (numero, reste)
                fluide.append(KeepTogether([Spacer(1, 10), entete, Spacer(1, 6)]))
                if numero == "2":
                    fluide.append(diagramme_boucle())
            elif niveau == 3:
                fluide.append(Paragraph(echappe(texte), H3))
            elif niveau == 1 and premier:
                premier = False  # le titre du fichier vit deja sur la couverture
            i += 1
            continue
        if l.strip() in ("---", "***"):
            i += 1
            continue
        if l.strip().startswith(("- ", "* ")):
            puces = []
            while i < len(brutes) and brutes[i].strip().startswith(("- ", "* ")):
                puces.append(Paragraph("&bull;&nbsp;&nbsp;" + echappe(brutes[i].strip()[2:]), PUCE))
                i += 1
            fluide.append(KeepTogether(puces))
            continue
        if re.match(r"^\d+\.\s+\S", l.strip()):
            items, n = [], 1
            while i < len(brutes) and re.match(r"^\d+\.\s+\S", brutes[i].strip()):
                items.append(Paragraph("<b>%d.</b>&nbsp;&nbsp;%s" % (
                    n, echappe(re.sub(r"^\d+\.\s+", "", brutes[i].strip()))), NUM))
                n, i = n + 1, i + 1
            fluide.append(KeepTogether(items))
            continue
        if l.strip():
            suite = [l.strip()]
            while i + 1 < len(brutes) and brutes[i + 1].strip() and not \
                    re.match(r"^(#|\||```|>|- |\*\s|\d+\.\s)", brutes[i + 1].strip()):
                i += 1
                suite.append(brutes[i].strip())
            fluide.append(Paragraph(echappe(" ".join(suite)), CORPS))
        i += 1
    return fluide


def lire_listing():
    """Le programme complet cite par le cours, en lignes sans leur CR."""
    out = {}
    for rel in ("examples/03_catch.au3",):
        p = os.path.join(RACINE, *rel.split("/"))
        with open(p, encoding="utf-8") as h:
            out[rel] = h.read().replace("\r\n", "\n").rstrip("\n").split("\n")
    return out


# --- gabarit de page ----------------------------------------------------------
class Doc(BaseDocTemplate):
    def __init__(self, chemin, titre):
        BaseDocTemplate.__init__(self, chemin, pagesize=A4, leftMargin=MARGE_G,
                                 rightMargin=2.2 * cm, topMargin=MARGE_H, bottomMargin=MARGE_B,
                                 title=titre, author="Numeric1", subject=titre,
                                 creator="Nova tools/nova_pdf.py")
        cadre = Frame(MARGE_G, MARGE_B, LARGEUR, HAUTEUR, id="corps",
                      leftPadding=0, rightPadding=0, topPadding=0, bottomPadding=0)
        self.addPageTemplates([PageTemplate(id="page", frames=[cadre], onPage=self.pied)])
        self.titre = titre

    def pied(self, canevas, doc):
        if doc.page == 1:
            return
        canevas.saveState()
        canevas.setStrokeColor(colors.HexColor("#c3cfdd"))
        canevas.setLineWidth(0.4)
        canevas.line(MARGE_G, MARGE_B - 0.35 * cm, A4[0] - 2.2 * cm, MARGE_B - 0.35 * cm)
        canevas.setFont("Helvetica", 7.4)
        canevas.setFillColor(DNU)
        canevas.drawString(MARGE_G, MARGE_B - 0.75 * cm, self.titre)
        canevas.drawRightString(A4[0] - 2.2 * cm, MARGE_B - 0.75 * cm, "Nova 1.0  -  Numeric1")
        canevas.restoreState()

    def afterFlowable(self, flux):
        texte = getattr(flux, "_tocText", None)
        if texte:
            self.notify("TOCEntry", (0, texte, self.page))


class CanevasNumerote(_canvas.Canvas):
    """Deuxieme passe pour le « i / N » : N n'existe qu'une fois le build fini."""

    def __init__(self, *a, **kw):
        _canvas.Canvas.__init__(self, *a, **kw)
        self._etat = []

    def showPage(self):
        self._etat.append(dict(self.__dict__))
        self._startPage()

    def save(self):
        total = len(self._etat)
        for etat in self._etat:
            self.__dict__.update(etat)
            if self._pageNumber > 1:
                self.setFont("Helvetica-Bold", 8)
                self.setFillColor(BLEU)
                self.drawCentredString(A4[0] / 2.0, MARGE_B - 0.75 * cm,
                                       "%d / %d" % (self._pageNumber, total))
            _canvas.Canvas.showPage(self)
        _canvas.Canvas.save(self)


def page_couverture():
    titre = Paragraph("Nova", TITRE_COVER)
    sous = Paragraph("Make Your First 2D Game", SOUS_TITRE)
    entete = Table([[titre], [sous]], colWidths=[LARGEUR])
    entete.setStyle(TableStyle([("BACKGROUND", (0, 0), (-1, -1), colors.HexColor("#0b2e55")),
                                ("LEFTPADDING", (0, 0), (-1, -1), 26),
                                ("TOPPADDING", (0, 0), (0, 0), 44),
                                ("BOTTOMPADDING", (0, 1), (0, 1), 52)]))
    case = Table([[Paragraph("What you will build, in nine steps",
                             ParagraphStyle("cov-titre", parent=CORPS, fontName="Helvetica-Bold",
                                            fontSize=11.5, leading=14, textColor=BLEU)),],
                  [Paragraph("A window that opens &bull; a character that walks &bull; fruit that "
                             "falls &bull; a score and three lives &bull; a title screen and a game "
                             "over &bull; particles and sound &bull; a game that tests itself.<br/>"
                             "Every step is a program you can run and that keeps working in the next "
                             "one. Nothing is assumed but AutoIt basics: variables, "
                             "<font face='Courier'>If</font>, <font face='Courier'>Func</font>.",
                             ParagraphStyle("cov-corps", parent=CORPS, spaceAfter=0))]],
                 colWidths=[LARGEUR])
    case.setStyle(TableStyle([("BOX", (0, 0), (-1, -1), 0.7, BLEU),
                              ("LINEBELOW", (0, 0), (0, 0), 0.5, BLEU_CLAIR),
                              ("LEFTPADDING", (0, 0), (-1, -1), 13),
                              ("RIGHTPADDING", (0, 0), (-1, -1), 13),
                              ("TOPPADDING", (0, 0), (-1, -1), 9),
                              ("BOTTOMPADDING", (0, 0), (-1, -1), 10),
                              ("TOPPADDING", (0, 1), (0, 1), 2)]))
    pied = Paragraph("Version 1.0 &bull; AutoIt 3.3.16.1, 32-bit and 64-bit &bull; Direct2D + DXGI + "
                     "DirectWrite<br/>MIT licence &bull; Numeric1 &bull; the engine is four .au3 "
                     "files and one door: Nova.au3",
                     ParagraphStyle("cov-pied", parent=CORPS, fontSize=9, leading=13, textColor=DNU))
    # la capture du jeu fini, pas une illustration : le meme png que le verrou
    # d'image tests/03_catch.txt, regenere par examples/03_catch.au3 /check.
    capture = COUVERTURE
    visuel = []
    if os.path.isfile(capture):
        visuel = [Image(capture, width=LARGEUR, height=LARGEUR * 520.0 / 900.0,
                        hAlign="CENTER"),
                  Spacer(1, 5),
                  Paragraph("The game this course builds, one frame before the catch. "
                            "Chapter 12 is the whole listing of the file that painted it.",
                            ParagraphStyle("cov-legende", parent=CORPS, fontSize=9,
                                           leading=12, textColor=DNU, alignment=TA_CENTER))]
    return [entete, Spacer(1, 22)] + visuel + [Spacer(1, 18), case, Spacer(1, 22), pied]


def visuel_couverture(autoit):
    """docs/course-cover.png : la capture du jeu fini, regeneree si elle manque.

    La couverture n'est pas une illustration : c'est le png que le verrou
    d'image tests/03_catch.txt controle. Le produire ici veut dire qu'un
    checkout sans artefact fabrique quand meme un PDF complet.
    """
    cible = os.path.join(RACINE, "docs", "course-cover.png")
    source = os.path.join(RACINE, "examples", "_catch.png")
    if not os.path.isfile(cible) or (os.path.isfile(source) and
                                     os.path.getmtime(source) >= os.path.getmtime(cible)):
        if not os.path.isfile(source) and os.path.isfile(autoit):
            subprocess.run([autoit, "/ErrorStdOut", os.path.join(RACINE, "examples", "03_catch.au3"),
                            "/check"], cwd=RACINE, stdout=subprocess.DEVNULL,
                           stderr=subprocess.DEVNULL, timeout=120)
        if os.path.isfile(source):
            shutil.copyfile(source, cible)
    return cible if os.path.isfile(cible) else None


def construire(chemin_md, sortie, autoit=AUTOIT_DEFAUT):
    global COUVERTURE
    COUVERTURE = visuel_couverture(autoit)
    listing = lire_listing()
    debords = []
    corps = convertir(chemin_md, listing, debords)
    sommaire = TableOfContents()
    sommaire.levelStyles = [TOC_L1]
    doc = Doc(sortie, "Nova - Make Your First 2D Game")
    flux = page_couverture() + [PageBreak(), Paragraph("Contents", CHAPITRE), Spacer(1, 10),
                               sommaire, PageBreak()] + corps
    doc.multiBuild(flux, canvasmaker=CanevasNumerote)
    return os.path.getsize(sortie), len(corps), debords


# --- les verrous --------------------------------------------------------------
def programmes(chemin_md):
    """Les blocs autoit qui sont des programmes entiers : #include en tete et une boucle.

    Un extrait de deux lignes qui commence par un #include est un morceau de
    lecon, pas un executable : le verrou qui lance AutoIt sur chaque bloc refuserait
    de le verifier, et le compte rendu dirait "6 programmes" quand il n'y en a que 5.
    """
    with open(chemin_md, encoding="utf-8") as h:
        brutes = h.read().replace("\r\n", "\n").split("\n")
    out, i = [], 0
    while i < len(brutes):
        m = re.match(r"^```(\w*)\s*$", brutes[i].strip())
        if not m:
            i += 1
            continue
        langue, code = m.group(1), []
        i += 1
        while i < len(brutes) and not brutes[i].startswith("```"):
            code.append(brutes[i])
            i += 1
        i += 1
        if langue == "autoit" and code and code[0].strip().startswith("#include") \
                and any(l.startswith("_Nova_Run(") for l in code):
            out.append("\r\n".join(code) + "\r\n")
    return out


def pdf_pages(chemin):
    if not os.path.isfile(chemin):
        return 0
    with open(chemin, "rb") as h:
        brut = h.read()
    return brut.count(b"/Type /Page") - brut.count(b"/Type /Pages")


def lance(autoit, chemin):
    """Trois secondes de jeu : un programme du cours qui meurt seul est un tort."""
    try:
        p = subprocess.Popen([autoit, "/ErrorStdOut", chemin], cwd=os.path.dirname(chemin),
                             stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    except Exception as e:  # noqa: BLE001 - un verrou ne crache pas
        return "lancement impossible : %s" % e
    try:
        p.wait(timeout=3.0)
    except subprocess.TimeoutExpired:
        p.kill()
        try:
            p.wait(timeout=5)
        except Exception:  # noqa: BLE001
            pass
        return None
    sortie = (p.stdout.read().decode("utf-8", "replace") if p.stdout else "")[:180]
    return "termine de lui-meme (code %d) : %s" % (p.returncode, sortie.strip())


def verifier(autoit, au3check):
    chemin_md = os.path.join(RACINE, "docs", "course.md")
    torts = []
    if not os.path.isfile(autoit):
        return ["AutoIt introuvable : " + autoit], 0, pdf_pages(os.path.join(RACINE, "docs", "Nova-course.pdf"))
    listing = lire_listing()["examples/03_catch.au3"]
    with open(os.path.join(RACINE, "examples", "03_catch.au3"), encoding="utf-8") as h:
        brut = h.read().replace("\r\n", "\n").rstrip("\n").split("\n")
    if listing != brut:
        torts.append("le bloc listing n'est plus examples/03_catch.au3")
    with open(chemin_md, encoding="utf-8") as h:
        txt = h.read()
    n_chap = len(re.findall(r"^## \d+\. ", txt, re.M))
    blocs = programmes(chemin_md)
    pages = pdf_pages(os.path.join(RACINE, "docs", "Nova-course.pdf"))
    if n_chap != 16:
        torts.append("%d chapitres numerotes, le cours en declare 16" % n_chap)
    if pages < 20:
        torts.append("PDF de %d pages : le cours ne fait plus son trajet" % pages)
    if len(blocs) < 5:
        torts.append("seulement %d programmes complets a verifier" % len(blocs))
    if not os.path.isfile(au3check):
        return torts + ["Au3Check introuvable : " + au3check], len(blocs), pages
    for k, code in enumerate(blocs, 1):
        chemin = os.path.join(RACINE, "examples", "_cours_step%d.au3" % k)
        with open(chemin, "wb") as h:
            h.write(code.encode("utf-8"))
        p = subprocess.run([au3check, "-q", "-d", "-w", "1",
                            "-I", os.path.join(RACINE, "src"), chemin],
                           cwd=RACINE, stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
        if p.returncode != 0:
            torts.append("step %d ne compile pas : %s" % (
                k, p.stdout.decode("utf-8", "replace").strip()[:150]))
        else:
            t = lance(autoit, chemin)
            if t:
                torts.append("step %d : %s" % (k, t))
        try:
            os.remove(chemin)
        except OSError:
            pass
    return torts, len(blocs), pages


def main():
    a = argparse.ArgumentParser(description="Met le cours Nova en PDF et le verifie.")
    a.add_argument("--check", action="store_true", help="verrous de la suite")
    a.add_argument("--autoit", default=os.environ.get("NOVA_AUTOIT",
                                                      r"C:\Program Files (x86)\AutoIt3\AutoIt3.exe"))
    a.add_argument("--au3check", default=os.environ.get("NOVA_AU3CHECK",
                                                        r"C:\Program Files (x86)\AutoIt3\Au3Check.exe"))
    a.add_argument("--md", default=os.path.join(RACINE, "docs", "course.md"))
    a.add_argument("--out", default=os.path.join(RACINE, "docs", "Nova-course.pdf"))
    o = a.parse_args()

    octets, n, debords = construire(o.md, o.out, o.autoit)
    if debords:
        print("lignes trop longues meme a 5.4 pt : " + "; ".join(debords[:3]))
    if not o.check:
        print("%s -> %s  (%d octets, %d flux, %d pages)" % (o.md, o.out, octets, n,
                                                            pdf_pages(o.out)))
        return 1 if debords else 0
    torts, n_prog, pages = verifier(o.autoit, o.au3check)
    for t in torts:
        print("  " + t)
    print("pdf du cours : %d pages, %d octets, %d programmes verifies, %d torts"
          % (pages, octets, n_prog, len(torts)))
    return 1 if (torts or debords) else 0


if __name__ == "__main__":
    sys.exit(main())
