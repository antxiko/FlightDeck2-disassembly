#!/usr/bin/env python3
"""La pantalla de Flight Deck II dibujada desde la ROM: transcribe las rutinas que escriben en la VRAM. Aqui no se ejecuta el juego; quien llama da lo que
en el cartucho esta en la RAM (cifras, sitios, estados)."""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
from vdp import PALETA  # noqa: E402

SAT, SPR = 0x1B00, 0x3800
R_SC2 = bytes([2, 0xE2, 6, 0xFF, 3, 0x36, 7, 4])                       # SCREEN 2, sprites de 16 x 16
R_SC1 = bytes([0, 0xE2, 6, 0x80, 0, 0x36, 7, 1])                       # SCREEN 1: dibujos en 0, nombres en 1800, colores en 2000


class Pintor:
    def __init__(self):
        self.v = bytearray(0x4000)
        self.modo = 2

    # ---------------------------------------------------------- lo que hace la BIOS
    def limpia_sprites(self, color):
        self.v[0x3800:0x4000] = bytes(0x800)
        for i in range(32):
            self.v[SAT + 4 * i] = 0xD1                                 # la X no la toca
            self.v[SAT + 4 * i + 2:SAT + 4 * i + 4] = bytes([4 * i, color])

    def inigrp(self, borde=4):
        """INIGRP: SCREEN 2 en blanco."""
        self.modo = 2
        self.v[0x1800:0x1B00] = bytes(range(256)) * 3
        self.v[0:0x1800] = bytes(0x1800)
        self.v[0x2000:0x3800] = bytes([borde]) * 0x1800

    def init32(self, tinta, fondo, letras):
        self.modo = 1
        self.v[0x1800:0x1B00] = b" " * 0x300
        self.v[0x2000:0x2020] = bytes([tinta << 4 | fondo]) * 32
        self.v[0:0x800] = letras

    # ---------------------------------------------------------- las del cartucho
    def copia(self, de, a, n):
        """0x8001, desde la ROM."""
        self.v[a:a + n] = F.b(de, n)

    def llena(self, a, n, x):
        """0x7F0A."""
        self.v[a:a + n] = bytes([x]) * n

    def fondo(self):
        """0x70B2: los 6 KB de dibujo y los 6 KB de color, empaquetados."""
        self.v[0:0x1800] = F.desempaqueta(0x9BC9, 0x1800)[0]
        self.v[0x2000:0x3800] = F.desempaqueta(0x9800, 0x1800)[0]

    def letra(self, a, f, c, color, fuente=0xD912):
        """0x5972."""
        if self.modo == 1:
            self.v[0x1800 + 32 * f + c] = a
            return
        d = 256 * f + 8 * c
        self.v[d:d + 8] = F.b(fuente + 8 * a, 8)
        self.v[0x2000 + d:0x2008 + d] = bytes([color]) * 8

    def texto(self, t, f, c, color):
        """0x710B: con el [ de espacio y el punto de hueco."""
        for x in t.encode("latin1"):
            n = 0 if x == 0x2E else (x - 0x30 if x - 0x30 < 10 else x - 0x37) + (2 if self.modo == 2 else 0)
            self.letra(n, f, c, color, 0xD902 if self.modo == 2 else 0xD912)
            c += 1

    def punto(self, y, x, como):
        """0x591A."""
        a, b = (y & 0xF8) << 5 | x & 0xF8 | y & 7, 0x80 >> (x & 7)
        self.v[a] = self.v[a] | b if como == 0 else self.v[a] & ~b & 255 if como == 1 else self.v[a] ^ b if como == 2 else self.v[a]

    def recta(self, x1, y1, x2, y2, como=0):
        """0x5B05: Bresenham, con el error empezando en la mitad."""
        dx, dy = abs(x2 - x1), abs(y2 - y1)
        sx, sy = (x2 > x1) - (x2 < x1), (y2 > y1) - (y2 < y1)
        g, p = max(dx, dy), min(dx, dy)
        e, x, y = g >> 1, x1, y1
        for _ in range(g + 1):
            self.punto(y, x, como)
            e += p
            if e >= g and g or (g and e == g):
                e -= g
                x, y = x + sx, y + sy
            elif dy > dx:
                y += sy
            else:
                x += sx

    def cuadro(self, a, f=14, c=9):
        """0x70D6 y 0x725A: una foto de 128 x 64 y los bordes."""
        for k in range(8):
            self.copia(a + 128 * k, 256 * (f + k) + 8 * c - 0, 128)
        self.marco()

    def marco(self):
        """0x725A."""
        for k in range(16):
            self.v[0x2D4D + 8 * k:0x2D50 + 8 * k] = b"\xff\x11\x11"
            self.v[0x354D + 8 * k:0x3550 + 8 * k] = b"\x11\x11\xff"

    def foto(self, a):
        """0x707D: dibujo y color."""
        for k in range(8):
            d = 0x0E48 + 256 * k
            self.copia(a + 128 * k, d, 128)
            self.copia(a + 0x400 + 128 * k, 0x2000 + d, 128)
        self.marco()

    def centro(self, color):
        """0x72A2: el cuadro del centro, vacio."""
        for f in range(14, 22):
            k = color & 15 | 16
            self.letra(0, f, 9, k, 0xE870)
            for c in range(10, 24):
                self.letra(0x24, f, c, color)
            self.letra(0, f, 24, k, 0xE878)
        self.marco()

    def sprite(self, n, y, x, patron, color):
        self.v[SAT + 4 * n:SAT + 4 * n + 4] = bytes([y & 255, x & 255, patron, color])

    # ---------------------------------------------------------- las cartas
    def caracteres_cartas(self):
        """0x5FCE."""
        self.copia(0xD912, 0, 0x128)
        self.copia(0xDFE0, 0x128, 0x618)
        self.copia(0xDFF8, 0x490, 0x70)
        self.copia(0xE068, 0x740, 0xC0)
        self.copia(0xDFC0, 0x2000, 0x20)
        self.copia(0xB034, 0x1800, 0x300)

    def islas(self, casillas):
        """0x643B: el mapa; con el bit 7, lo fotografiado."""
        for k, x in enumerate(casillas):
            if x < 0x28:
                c = x + 0x92
                c = c if c < 0xA0 else c + 0x48
            elif x < 0x68:
                c = 0x91
            else:
                c = (x & 0x7F) + 0x28
            self.v[0x1889 + 32 * (k // 16) + k % 16] = c


def indices(v, sprites=False, modo=2, borde=4):
    """La VRAM a 256 x 192 indices de color, en Python."""
    o = bytearray(256 * 192)
    for f in range(24):
        for c in range(32):
            g = v[0x1800 + 32 * f + c]
            for y in range(8):
                if modo == 2:
                    a = (f // 8 * 256 + g) * 8 + y
                    p, k = v[a], v[0x2000 + a]
                else:
                    p, k = v[8 * g + y], v[0x2000 + (g >> 3)]
                i = (8 * f + y) * 256 + 8 * c
                for x in range(8):
                    o[i + x] = (k >> 4 if p & 0x80 >> x else k & 15) or borde
    return bytes(o)


def pon_sprite(o, ancho, dibujo, color, x0, y0, escala=1):
    """Un sprite de 16 x 16 (32 bytes) en un lienzo de indices."""
    for y in range(16):
        w = dibujo[y] << 8 | dibujo[y + 16]
        for x in range(16):
            if w & 0x8000 >> x:
                for a in range(escala):
                    for b in range(escala):
                        o[(y0 + y * escala + a) * ancho + x0 + x * escala + b] = color
    return o


def imagen(ix, ancho=256):
    from PIL import Image
    im = Image.frombytes("P", (ancho, len(ix) // ancho), bytes(ix))
    im.putpalette([c for p in PALETA for c in p] + [0] * (768 - 48))
    return im
