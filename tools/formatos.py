#!/usr/bin/env python3
"""Los datos de Flight Deck II leidos de la ROM: fondos comprimidos, letras, dibujos, sprites, mapas, tablas y grabaciones."""
import os

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
with open(os.path.join(RAIZ, "flightdeck2.rom"), "rb") as _f:
    ROM = _f.read()

SPRITES, SPRITES_VISTA, MAPAS = 0xA834, 0xD25B, 0x1000
LETRAS = 0xD912                                                        # el numero de letra es el codigo menos 0x30 (y menos 7 desde la A)
CUADROS = [0x0400, 0x3800, 0xB834, 0xC034]                             # 128 x 64: 0x400 de dibujo y 0x400 de color
CARTEL = 0x0C00                                                        # solo dibujo
VOCES = 0xDF6F


def b(a, n=None):
    return ROM[a] if n is None else ROM[a:a + n]


def W(a):
    return ROM[a] | ROM[a + 1] << 8


def desempaqueta(a, n):
    """0x80DC: parejas (veces, byte) hasta tener n."""
    o = bytearray()
    while len(o) < n:
        o += bytes([ROM[a + 1]]) * (ROM[a] or 256)
        a += 2
    return bytes(o[:n]), a


def texto(a):
    """Hasta el $. El [ es un espacio y el punto un hueco negro (caracter 0)."""
    e = ROM.index(b"$", a)
    return ROM[a:e].decode("latin1")


def codigos(t):
    """0x710B en las pantallas de SCREEN 2: caracter -> letra del juego en 0xD902."""
    o = []
    for c in t.encode("latin1"):
        c = 0 if c == 0x2E else (c - 0x30 if c - 0x30 < 10 else c - 0x37)
        o.append(c)
    return o


def mapa(n):
    return ROM[MAPAS + 256 * n:MAPAS + 256 * (n + 1)]


def voz(n):
    """[principio, final) de la grabacion n, en 0xDF6F."""
    return W(VOCES + 4 * n), W(VOCES + 4 * n + 2)
