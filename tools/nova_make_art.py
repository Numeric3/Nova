#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
nova_make_art.py - fabrique les sprites du moteur, sans fichier externe.

Pourquoi ce script existe : un moteur livre avec des images empruntees herite d'une
licence et d'un dossier de provenance. Ici, chaque pixel est calcule, donc le jeu
vitrine est redistributable avec le moteur, et les tests comparent des images DONT
ON CONNAIT LA VALEUR DE CHAQUE PIXEL.

Sorties (RGBA 8 bits, PNG couleur 6, filtre 0, sans interlace) :
  tests/data/tiles16.png    64x16  : 4 tuiles de 16 (sol, brique, pic, piece)
  tests/data/player16.png   48x16  : 3 poses de 16 (debout, course, saut), fond transparent
  examples/assets/tiles.png 256x32 : 8 tuiles de 32 (ciel, herbe, sol, pierre, pic, piece, SPI, arrivee)
  examples/assets/player.png 128x32: 4 poses de 32 (debout, course x2, saut)

Usage : python tools/nova_make_art.py
Les fichiers existent deja : ils sont reecris a l'identique (generateur deterministe).
"""
import math
import os
import struct
import zlib

T0 = (0, 0, 0, 0)


class Img:
    def __init__(self, w, h, fill=None):
        self.w, self.h = w, h
        self.px = [[(fill or T0)[:] for _ in range(w)] for _ in range(h)]

    def set(self, x, y, c):
        if 0 <= x < self.w and 0 <= y < self.h:
            self.px[y][x] = c[:]

    def get(self, x, y):
        return self.px[y][x] if (0 <= x < self.w and 0 <= y < self.h) else T0

    def rect(self, x, y, w, h, c):
        for j in range(y, y + h):
            for i in range(x, x + w):
                self.set(i, j, c)

    def frame(self, ox, oy, other):
        """Colle `other` en (ox, oy) en respectant l'alpha source."""
        for j in range(other.h):
            for i in range(other.w):
                c = other.get(i, j)
                if c[3] == 0:
                    continue
                self.set(ox + i, oy + j, c)


def save_png(path, img):
    raw = bytearray()
    for y in range(img.h):
        raw.append(0)  # filtre "None"
        for x in range(img.w):
            r, g, b, a = img.get(x, y)
            raw += bytes((r, g, b, a))

    def chunk(tag, data):
        return (struct.pack(">I", len(data)) + tag + data
                + struct.pack(">I", zlib.crc32(tag + data) & 0xFFFFFFFF))

    png = b"\x89PNG\r\n\x1a\n"
    png += chunk(b"IHDR", struct.pack(">IIBBBBB", img.w, img.h, 8, 6, 0, 0, 0))
    png += chunk(b"IDAT", zlib.compress(bytes(raw), 9))
    png += chunk(b"IEND", b"")
    with open(path, "wb") as f:
        f.write(png)
    return len(png)


class Lcg:
    """Meme generateur que _Nova_Random : un motif 'aleatoire' est reproductible."""

    def __init__(self, seed=12345):
        self.s = seed

    def next(self):
        self.s = (self.s * 1103515245 + 12345) % 2147483647
        return self.s / 2147483647

    def chance(self, p):
        return self.next() < p


def shade(c, k):
    return tuple(max(0, min(255, int(v * k))) for v in c[:3]) + (c[3],)


# -----------------------------------------------------------------------------
# Tuiles
# -----------------------------------------------------------------------------
def tile_ground(t, top_grass=False, rng=None):
    """Terre, avec une bande d'herbe optionnelle sur le haut."""
    rng = rng or Lcg(7)
    dirt = (108, 74, 44, 255)
    img = Img(t, t)
    img.rect(0, 0, t, t, dirt)
    for y in range(t):
        for x in range(t):
            if rng.chance(0.18):
                img.set(x, y, shade(dirt, 0.78))
            elif rng.chance(0.10):
                img.set(x, y, shade(dirt, 1.18))
    herbe = (74, 158, 60, 255)
    if top_grass:
        img.rect(0, 0, t, max(3, t // 6), herbe)
        for x in range(t):
            n = 1 + (x * 7 % 3)
            for k in range(n):
                img.set(x, max(3, t // 6) + k, shade(herbe, 0.82))
    img.rect(0, 0, t, 1, shade(dirt, 1.35))
    img.rect(0, t - 1, t, 1, shade(dirt, 0.55))
    img.rect(0, 0, 1, t, shade(dirt, 1.2))
    img.rect(t - 1, 0, 1, t, shade(dirt, 0.6))
    return img


def tile_brick(t):
    img = Img(t, t)
    grey = (120, 124, 132, 255)
    img.rect(0, 0, t, t, grey)
    mortar = shade(grey, 0.6)
    rows = 4
    rh = max(2, t // rows)
    for r in range(rows + 1):
        img.rect(0, r * rh, t, 1, mortar)
        off = 0 if r % 2 == 0 else t // 2
        for c in range(-1, 3):
            img.rect(off + c * (t // 2), r * rh, 1, rh, mortar)
    return img


def tile_spike(t):
    img = Img(t, t)
    metal = (196, 200, 210, 255)
    n = 4 if t >= 24 else 2
    w = t // n
    for k in range(n):
        x0 = k * w
        for y in range(t):
            half = (t - y) * (w / 2.0) / (t - 1)
            cx = x0 + w // 2
            for x in range(int(cx - half), int(cx + half) + 1):
                img.set(x, t - 1 - y, metal if x % 2 == 0 or y < 2 else shade(metal, 0.7))
    img.rect(0, t - 2, t, 2, shade(metal, 0.45))
    return img


def tile_coin(t, phase=0):
    img = Img(t, t)
    gold = (252, 204, 60, 255)
    dark = shade(gold, 0.6)
    r = max(3, t // 2 - 2)
    cx = cy = t // 2
    rx = r if phase == 0 else max(2, r - phase * 2)
    for y in range(t):
        for x in range(t):
            dx, dy = (x - cx + 0.5) / max(1, rx), (y - cy + 0.5) / r
            d = dx * dx + dy * dy
            if d <= 1.0:
                img.set(x, y, gold if d < 0.55 else dark)
            if d <= 1.0 and abs(dx) < 0.35 and abs(dy) < 0.6 and d > 0.2:
                img.set(x, y, shade(gold, 0.85))
    return img


def tile_sky(t, seed=3):
    """Fond : ciel degrade + nuages deterministes. Non solide."""
    rng = Lcg(seed)
    img = Img(t, t)
    for y in range(t):
        k = 0.72 + 0.42 * y / max(1, t - 1)
        for x in range(t):
            img.set(x, y, (int(58 * k), int(110 * k), int(176 * k), 255))
    for _ in range(3):
        cx, cy = rng.next() * t, rng.next() * t * 0.6
        for j in range(-2, 3):
            for i in range(-4, 5):
                if abs(i) + abs(j) * 2 < 6:
                    x, y = int(cx + i * 2) % t, int(cy + j)
                    img.set(x, y, (226, 236, 246, 255))
    return img


def tile_portal(t):
    img = Img(t, t)
    base = (40, 44, 60, 255)
    glow = (120, 240, 220, 255)
    img.rect(0, 0, t, t, base)
    for y in range(t):
        for x in range(t):
            dx, dy = (x - t / 2 + 0.5) / (t / 2.0), (y - t / 2 + 0.5) / (t / 2.0)
            d = (dx * dx + dy * dy) ** 0.5
            if d < 0.85:
                img.set(x, y, glow if d < 0.5 else shade(glow, 0.72))
    img.rect(0, 0, t, 2, shade(glow, 0.5))
    img.rect(0, t - 2, t, 2, shade(glow, 0.5))
    return img


def tile_sign(t, lettre):
    """Tuile marqueuse (arrivee, reserve) : fond boise + lettre en pixels."""
    img = tile_ground(t)
    plank = (188, 148, 92, 255)
    img.rect(2, 2, t - 4, t - 4, plank)
    img.rect(2, 2, t - 4, 1, shade(plank, 1.2))
    img.rect(2, t - 3, t - 4, 1, shade(plank, 0.6))
    ink = (60, 40, 24, 255)
    if lettre == "A":
        for y in range(3, t - 3):
            k = (t - 3 - y)
            img.set(t // 2 - max(1, k // 3), y, ink)
            img.set(t // 2 + max(1, k // 3), y, ink)
        img.rect(t // 2 - 2, t // 2, 5, 1, ink)
    elif lettre == "R":
        for y in range(3, t - 3):
            img.set(4, y, ink)
        img.rect(4, 3, t - 8, 1, ink)
        img.rect(4, t // 2, t - 8, 1, ink)
        img.rect(t - 5, 3, 1, t // 2 - 3, ink)
        img.rect(t // 2 + 1, t // 2, 1, t // 2 - 4, ink)
        img.rect(t // 2 + 2, t - 4, t // 2 - 3, 1, ink)
    return img


# -----------------------------------------------------------------------------
# Personnage
# -----------------------------------------------------------------------------
def player(t, pose):
    """Figure 3/4 : casque, cagoule, combinaison. `pose` = idle|run1|run2|jump."""
    img = Img(t, t, T0)
    suit = (232, 76, 56, 255)
    suit_d = shade(suit, 0.7)
    skin = (240, 198, 160, 255)
    boot = (48, 44, 52, 255)
    u = t // 16 if t >= 16 else 1

    def box(x, y, w, h, c):
        img.rect(x * u, y * u, w * u, h * u, c)

    # tete + capuche
    box(5, 2, 6, 5, suit)
    box(6, 3, 5, 3, skin)
    box(5, 2, 6, 1, shade(suit, 1.15))
    box(9, 4, 2, 1, (30, 30, 40, 255))  # oeil
    # torse
    box(5, 7, 6, 5, suit)
    box(5, 7, 1, 5, suit_d)
    box(6, 8, 4, 1, shade(suit, 1.2))
    # bras
    if pose == "run1":
        box(3, 7, 2, 4, suit_d)
        box(11, 8, 2, 3, suit)
    elif pose == "run2":
        box(3, 8, 2, 3, suit)
        box(11, 7, 2, 4, suit_d)
    elif pose == "jump":
        box(3, 5, 2, 4, suit_d)
        box(11, 5, 2, 4, suit_d)
    else:
        box(3, 8, 2, 4, suit_d)
        box(11, 8, 2, 4, suit_d)
    # jambes
    if pose == "run1":
        box(5, 12, 2, 3, boot)
        box(8, 12, 3, 2, boot)
    elif pose == "run2":
        box(5, 12, 3, 2, boot)
        box(9, 12, 2, 3, boot)
    elif pose == "jump":
        box(4, 12, 3, 3, boot)
        box(9, 12, 3, 3, boot)
    else:
        box(5, 12, 2, 4, boot)
        box(9, 12, 2, 4, boot)
    return img


# -----------------------------------------------------------------------------
# Feuilles
# -----------------------------------------------------------------------------
def sheet_tiles(t, defs):
    out = Img(t * len(defs), t)
    for i, f in enumerate(defs):
        out.frame(i * t, 0, f)
    return out


def sheet_player(t, poses):
    out = Img(t * len(poses), t)
    for i, p in enumerate(poses):
        out.frame(i * t, 0, player(t, p))
    return out


# -----------------------------------------------------------------------------
# Sons : WAV PCM 44,1 kHz 16 bits mono, generes par formule (aucun fichier source)
# -----------------------------------------------------------------------------
SR = 44100


def write_wav(path, freq_seq, duree=0.16, volume=0.35, form="sin"):
    """freq_seq : liste de frequences balayees sur la duree totale."""
    import array
    n = int(SR * duree)
    echant = array.array("h")
    for i in range(n):
        u = i / float(n)
        f = freq_seq[min(len(freq_seq) - 1, int(u * len(freq_seq)))]
        # enveloppe : attack rapide, chute exponentielle = un son de jeu, pas un bip
        env = min(1.0, i / 120.0) * (1.0 - u) ** 1.6
        if form == "sin":
            v = math.sin(2 * math.pi * f * i / SR)
        else:
            v = 1.0 if (i * f // SR) % 2 == 0 else -1.0
        echant.append(int(max(-1.0, min(1.0, v * env * volume)) * 32767))
    data = echant.tobytes()
    hdr = b"RIFF" + struct.pack("<I", 36 + len(data)) + b"WAVE"
    hdr += b"fmt " + struct.pack("<IHHIIHH", 16, 1, 1, SR, SR * 2, 2, 16)
    hdr += b"data" + struct.pack("<I", len(data))
    with open(path, "wb") as f:
        f.write(hdr + data)
    return len(hdr) + len(data)


def main():
    racine = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

    def ecrire(rel, img):
        p = os.path.join(racine, rel)
        os.makedirs(os.path.dirname(p), exist_ok=True)
        n = save_png(p, img)
        print("%-28s %3dx%-3d %6d o" % (rel, img.w, img.h, n))

    # --- tests : geometry simple, couleurs franches, aucune ambiguete ---
    ecrire("tests/data/tiles16.png",
           sheet_tiles(16, [tile_ground(16, True), tile_brick(16), tile_spike(16), tile_coin(16)]))
    ecrire("tests/data/player16.png", sheet_player(16, ["idle", "run1", "jump"]))

    # --- jeu vitrine ---
    ecrire("examples/assets/tiles.png", sheet_tiles(32, [
        tile_sky(32), tile_ground(32, True), tile_ground(32), tile_brick(32),
        tile_spike(32), tile_coin(32), tile_sign(32, "A"), tile_portal(32)]))
    ecrire("examples/assets/player.png",
           sheet_player(32, ["idle", "run1", "run2", "jump"]))

    def ecrire_wav(rel, seq, duree, vol):
        p = os.path.join(racine, rel)
        os.makedirs(os.path.dirname(p), exist_ok=True)
        n = write_wav(p, seq, duree, vol)
        print("%-28s %6d o" % (rel, n))

    ecrire_wav("examples/assets/coin.wav", [1046, 1568], 0.18, 0.30)
    ecrire_wav("examples/assets/saut.wav", [420, 700], 0.14, 0.28)
    ecrire_wav("examples/assets/mort.wav", [500, 320, 180], 0.32, 0.30)
    ecrire_wav("examples/assets/arrivee.wav", [660, 880, 1320], 0.45, 0.28)
    # le test de cycle de vie ne doit dependre d'aucun exemple : son vecteur a lui
    ecrire_wav("tests/data/coin.wav", [1046, 1568], 0.18, 0.30)


if __name__ == "__main__":
    main()
