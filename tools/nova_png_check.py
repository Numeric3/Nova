#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
nova_png_check.py - verrou d'image du moteur Nova.

Pourquoi ce script existe : un appel COM a un mauvais slot ne renvoie jamais
d'erreur. DrawText au lieu de DrawRectangle, une structure passee par valeur au
lieu d'une adresse, un index de vtable decale d'un cran : la pile n'est pas
detruite, le HRESULT est toujours S_OK (les methodes de dessin renvoient void), et
le script se termine par 0. Le seul temoin qui compte est ce que la carte graphique
a vraiment peint.

Ce qu'il fait :
  - decode un PNG sans dependance exterieure (zlib + struct, seuls modules stdlib),
  - execute une liste d'assertions decrites dans un fichier de spec,
  - sort sur stdout une ligne par assertion, code de retour 1 si une seule echoue.

Le format de spec est volontairement minimal, une assertion par ligne, les lignes
commentees commencant par un point-virgule :

  size 900x520                          dimensions exactes
  at   300,200 #f07828 [tol]            un pixel donne
  any  100,100,180,140 #101820 [tol]    au moins un pixel de cette couleur dans la zone
  none #ff00ff [tol]                    couleur absente de toute l'image
  count #50c8ff 240,140,360,260 1018 [tol] [pct]   N pixels dans la zone, a pct pres
  bbox  #50c8ff 282,182,318,218 [tol] [marge]      boite englobante de la couleur

Le seuil de tolerance par defaut est de 8 par canal : l'antialiasing et les
arrondis de conversion font vibrer les bords, l'interieur des formes ne bouge pas.
"""
import os
import re
import struct
import sys
import zlib

TOL = 8


class PngError(Exception):
    pass


def _paeth(a, b, c):
    p = a + b - c
    pa, pb, pc = abs(p - a), abs(p - b), abs(p - c)
    if pa <= pb and pa <= pc:
        return a
    return b if pb <= pc else c


def _unfilter(data, width, height, bpp):
    """Filtres PNG (RFC 2083, section 6.3) -- seule la passe non entrelacee ici."""
    stride = width * bpp
    out = bytearray(stride * height)
    pos = 0
    for y in range(height):
        ft = data[pos]
        pos += 1
        line = bytearray(data[pos:pos + stride])
        pos += stride
        if len(line) != stride:
            raise PngError("flux tronque a la ligne %d" % y)
        if ft == 0:
            pass
        elif ft == 1:
            for i in range(bpp, stride):
                line[i] = (line[i] + line[i - bpp]) & 0xFF
        elif ft == 2:
            base = (y - 1) * stride
            for i in range(stride):
                line[i] = (line[i] + out[base + i]) & 0xFF if y else line[i]
        elif ft == 3:
            base = (y - 1) * stride
            for i in range(stride):
                a = line[i - bpp] if i >= bpp else 0
                b = out[base + i] if y else 0
                line[i] = (line[i] + ((a + b) >> 1)) & 0xFF
        elif ft == 4:
            base = (y - 1) * stride
            for i in range(stride):
                a = line[i - bpp] if i >= bpp else 0
                b = out[base + i] if y else 0
                c = out[base + i - bpp] if (y and i >= bpp) else 0
                line[i] = (line[i] + _paeth(a, b, c)) & 0xFF
        else:
            raise PngError("type de filtre inconnu : %d" % ft)
        out[y * stride:(y + 1) * stride] = line
    return out


def load(path):
    """Renvoie (largeur, hauteur, nb_canaux, bytes RGBA ou RGB sans alpha)."""
    raw = open(path, "rb").read()
    if raw[:8] != b"\x89PNG\r\n\x1a\n":
        raise PngError("%s n'est pas un PNG" % path)
    pos, idat, w, h, depth, ctype, interlace, plte = 8, b"", 0, 0, 8, 2, 0, None
    while pos + 8 <= len(raw):
        ln = struct.unpack(">I", raw[pos:pos + 4])[0]
        tag = raw[pos + 4:pos + 8]
        body = raw[pos + 8:pos + 8 + ln]
        pos += 12 + ln
        if tag == b"IHDR":
            # largeur, hauteur, profondeur, type de couleur, entrelacage
            w = struct.unpack(">I", body[0:4])[0]
            h = struct.unpack(">I", body[4:8])[0]
            depth, ctype, interlace = body[8], body[9], body[12]
        elif tag == b"PLTE":
            plte = body
        elif tag == b"IDAT":
            idat += body
        elif tag == b"IEND":
            break
    if not w or not h:
        raise PngError("IHDR absent de %s" % path)
    if interlace:
        raise PngError("PNG entrelace non gere (le codeur GDI+ n'en produit pas)")
    if depth != 8:
        raise PngError("profondeur %d non geree (Nova produit du 8 bits)" % depth)
    chans = {0: 1, 2: 3, 3: 1, 4: 2, 6: 4}.get(ctype)
    if chans is None:
        raise PngError("type de couleur %d inconnu" % ctype)
    data = zlib.decompress(idat)
    px = _unfilter(data, w, h, chans)
    if ctype == 3:
        if plte is None:
            raise PngError("PNG indexe sans palette")
        rgb = bytearray(w * h * 3)
        for i in range(w * h):
            j = plte[px[i] * 3:px[i] * 3 + 3]
            rgb[i * 3:i * 3 + 3] = j
        return w, h, 3, bytes(rgb)
    if chans in (2, 4):
        out = bytearray(w * h * 3)
        for i in range(w * h):
            out[i * 3:i * 3 + 3] = px[i * chans:i * chans + 3]
        return w, h, 3, bytes(out)
    if chans == 1:
        out = bytearray(w * h * 3)
        for i in range(w * h):
            v = px[i]
            out[i * 3:i * 3 + 3] = bytes((v, v, v))
        return w, h, 3, bytes(out)
    return w, h, 3, px


class Image:
    def __init__(self, path):
        self.path = path
        self.w, self.h, self.nc, self.data = load(path)

    def at(self, x, y):
        i = (y * self.w + x) * 3
        return tuple(self.data[i:i + 3])

    def close(self, c1, c2, tol):
        return all(abs(a - b) <= tol for a, b in zip(c1, c2))



RE_HEX = re.compile(r"#([0-9a-fA-F]{6})")


def parse_color(tok):
    m = RE_HEX.fullmatch(tok)
    if not m:
        raise ValueError("couleur attendue sous la forme #rrggbb, recu : %s" % tok)
    v = int(m.group(1), 16)
    return ((v >> 16) & 255, (v >> 8) & 255, v & 255)


def parse_xy(tok):
    a = tok.split(",")
    if len(a) != 2:
        raise ValueError("coordonnee attendue sous la forme x,y, recu : %s" % tok)
    return int(a[0]), int(a[1])


def parse_rect(tok):
    a = tok.split(",")
    if len(a) != 4:
        raise ValueError("zone attendue sous la forme x0,y0,x1,y1, recu : %s" % tok)
    return tuple(int(v) for v in a)


def _count(img, color, region, tol):
    x0, y0, x1, y1 = region
    n = 0
    for y in range(max(0, y0), min(img.h - 1, y1) + 1):
        for x in range(max(0, x0), min(img.w - 1, x1) + 1):
            if img.close(img.at(x, y), color, tol):
                n += 1
    return n


def check_size(img, a):
    w, h = (int(v) for v in a[0].lower().split("x"))
    return (w, h) == (img.w, img.h), "%dx%d" % (w, h), "%dx%d" % (img.w, img.h)


def check_at(img, a):
    x, y = parse_xy(a[0])
    c = parse_color(a[1])
    tol = int(a[2]) if len(a) > 2 else TOL
    if not (0 <= x < img.w and 0 <= y < img.h):
        raise ValueError("pixel hors image : %d,%d" % (x, y))
    got = img.at(x, y)
    return img.close(got, c, tol), "#%02x%02x%02x" % c, \
        "#%02x%02x%02x (en %d,%d)" % (got[0], got[1], got[2], x, y)


def check_any(img, a):
    region, c = parse_rect(a[0]), parse_color(a[1])
    tol = int(a[2]) if len(a) > 2 else TOL
    n = _count(img, c, region, tol)
    return n > 0, "au moins 1 pixel", "%d pixels" % n


def check_none(img, a):
    """none #rrggbb [x0,y0,x1,y1] [tol] -- couleur absente, de toute l'image ou d'une zone."""
    c = parse_color(a[0])
    region = parse_rect(a[1]) if len(a) > 1 and "," in a[1] else (0, 0, img.w - 1, img.h - 1)
    i_tol = 2 if len(a) > 1 and "," in a[1] else 1
    tol = int(a[i_tol]) if len(a) > i_tol else TOL
    n = _count(img, c, region, tol)
    return n == 0, "0 pixel", "%d pixels" % n


def check_count(img, a):
    """count #rrggbb x0,y0,x1,y1 N [+-pct] -- N pixels de cette couleur dans la zone."""
    c, region = parse_color(a[0]), parse_rect(a[1])
    want = int(a[2])
    tol = int(a[3]) if len(a) > 3 else TOL
    pct = float(a[4].lstrip("+-")) if len(a) > 4 else 0.0
    n = _count(img, c, region, tol)
    return abs(n - want) <= max(want * pct / 100.0, 1), "%d +-%.1f%%" % (want, pct), "%d pixels" % n


def check_bbox(img, a):
    """bbox #rrggbb x0,y0,x1,y1 [tol] [marge] -- boite englobante de la couleur."""
    c, region = parse_color(a[0]), parse_rect(a[1])
    tol = int(a[2]) if len(a) > 2 else TOL
    marge = int(a[3]) if len(a) > 3 else 0
    pts = []
    for y in range(img.h):
        for x in range(img.w):
            if img.close(img.at(x, y), c, tol):
                pts.append((x, y))
    if not pts:
        return False, str(region), "aucun pixel de cette couleur"
    xs, ys = [p[0] for p in pts], [p[1] for p in pts]
    got = (min(xs), min(ys), max(xs), max(ys))
    ok = all(abs(g - r) <= marge for g, r in zip(got, region))
    return ok, "%s (+-%d)" % (str(region), marge), str(got)


CHECKS = {"size": check_size, "at": check_at, "any": check_any, "none": check_none,
          "count": check_count, "bbox": check_bbox}


def run_checks(img, spec_lines, verbose=True):
    """Renvoie (reussies, echouees). Une assertion par ligne, commentaires en `;`."""
    ok = bad = 0
    for line in spec_lines:
        line = line.strip()
        if not line or line.startswith(";"):
            continue
        parts = line.replace("=", " ").split()
        kind = parts[0].lower()
        fn = CHECKS.get(kind)
        try:
            if fn is None:
                raise ValueError("assertion inconnue : %s (attendu %s)"
                                 % (kind, " ".join(sorted(CHECKS))))
            res, want, got = fn(img, parts[1:])
        except (ValueError, IndexError) as e:
            res, want, got = False, "spec invalide", str(e)
        if res:
            ok += 1
            if verbose:
                print("  ok    %s" % line)
        else:
            bad += 1
            print("  ECHEC %s : attendu %s, recu %s" % (line, want, got))
    return ok, bad


def main():
    if len(sys.argv) < 3:
        print(__doc__)
        return 2
    img_path, spec_path = sys.argv[1], sys.argv[2]
    if not os.path.exists(img_path):
        print("PNG introuvable : %s" % img_path)
        return 1
    try:
        img = Image(img_path)
    except PngError as e:
        print("lecture impossible : %s" % e)
        return 1
    with open(spec_path, encoding="utf-8") as f:
        lines = f.read().splitlines()
    print("%s : %dx%d" % (os.path.basename(img_path), img.w, img.h))
    ok, bad = run_checks(img, lines)
    print("verrou d'image : %d assertions conformes, %d non conformes" % (ok, bad))
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
