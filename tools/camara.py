#!/usr/bin/env python3
"""La camara: el cartucho corre con sus teclas y, cada vez que llama a una de sus rutinas de pintar, la misma orden se dibuja aparte con tools/pinta.py
sacando los dibujos de la ROM. Los fotogramas son los de esa pantalla aparte; la VRAM de la maquina solo sirve para comparar.
"""
import ctypes as ct
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import formatos as F  # noqa: E402
import pinta as P  # noqa: E402
from maquina import CARTA, CUBIERTA, ISLAS, Maquina  # noqa: E402

LETRA, PUNTO, COPIA, COPIA_DI, LLENA, UNO, UNO_PELO, DESEMP = 0x5972, 0x591A, 0x8001, 0x801F, 0x7F0B, 0x7F26, 0x54EF, 0x80DC
INIGRP, INIT32, INITXT = 0x0072, 0x006F, 0x006C
ORDENES = (LETRA, PUNTO, COPIA, COPIA_DI, LLENA, UNO, UNO_PELO, DESEMP, INIGRP, INIT32)
QUIETOS = (CUBIERTA, CARTA, ISLAS, 0x6FA4, 0x7939, 0x71A7)              # donde no hay nada a medio pintar
# lo que se copia de la RAM porque lo ha compuesto el juego: la barra de danios, las dos cartas pequenias y los sprites guardados
COMPUESTO = ((0xDA92, 0xDAB2), (0xDD71, 0xDD79), (0xE538, 0xE5B8), (0xE9D8, 0xEA58))


class Camara:
    def __init__(self, m, cada=2, sprites=True):
        self.m, self.cada, self.sprites = m, cada, sprites
        self.p = P.Pintor()
        self.p.v[:] = bytes(m.vram)
        self.t = []                                                    # [(cuadro, indices)]
        self.graba = True
        self.vistas = self.distintos = self.ordenes = self.de_la_ram = 0
        self.fallos = {}
        self.para(1)

    def para(self, v):
        for a in ORDENES + QUIETOS:
            self.m._para[a] = v

    def orden(self, a):
        m, z, p = self.m, self.m.z, self.p
        self.ordenes += 1
        if a == LETRA:
            if m.mem[0xFCAF] == 1:
                p.v[0x1800 + 32 * z.d + z.e & 0x3FFF] = z.a
            else:
                d = 256 * z.d + 8 * z.e & 0x3FFF
                p.v[d:d + 8] = F.b(z.hl + 8 * z.a, 8)
                p.v[d + 0x2000 & 0x3FFF:(d + 0x2000 & 0x3FFF) + 8] = bytes([z.c]) * 8
        elif a == PUNTO:
            p.punto(z.e, z.d, z.c)
        elif a in (COPIA, COPIA_DI):
            s, d, n = z.hl, z.de & 0x3FFF, z.bc
            x = F.b(s, n)
            if any(i <= s < f for i, f in COMPUESTO):
                x = bytes(m.mem[s:s + n])
                self.de_la_ram += 1
            elif s == 0xDFE0:                                          # los caracteres de las cartas llevan dentro la carta de 32 x 32
                x = bytearray(x)
                x[0xE538 - s:0xE5B8 - s] = bytes(m.mem[0xE538:0xE5B8])
                x[0xE5D9 - s:0xE5E3 - s] = bytes(m.mem[0xE5D9:0xE5E3])  # y, por copiar de mas, ocho caracteres que nadie pinta
            elif s < 0xD880 < s + n:                                   # 0x7E05 copia de mas: se lleva la ranura y el mando elegido
                x = x[:0xD880 - s] + bytes(m.mem[0xD880:0xD882]) + x[0xD882 - s:]
            p.v[d:d + n] = x
        elif a == LLENA:
            d = z.hl & 0x3FFF
            p.v[d:d + z.bc] = bytes([z.a]) * z.bc
        elif a in (UNO, UNO_PELO):
            p.v[z.hl & 0x3FFF] = z.a
        elif a == DESEMP:
            d = z.de & 0x3FFF
            p.v[d:d + z.bc] = F.desempaqueta(z.hl, z.bc)[0]
        elif a == INIGRP:
            p.inigrp(m.mem[0xF3EB])
            p.limpia_sprites(m.mem[0xF3E9])
        elif a == INIT32:
            p.init32(m.mem[0xF3E9], m.mem[0xF3EA], bytes(m._v("bios", ct.c_uint8 * 0x8000)[0x1BBF:0x1BBF + 0x800]))
            p.limpia_sprites(m.mem[0xF3E9])

    def compara(self):
        """Con la VRAM de la maquina, cuando no hay nada a medias. La Y de los sprites que parpadean puede ir un paso por delante."""
        self.vistas += 1
        a, b = bytes(self.p.v), bytes(self.m.vram)
        if a != b:
            d = [i for i in range(0x4000) if a[i] != b[i]]
            self.distintos += len(d)
            for i in d:
                self.fallos[i] = self.fallos.get(i, 0) + 1

    def cuadro(self):
        """Un cuadro de la maquina."""
        m = self.m
        fin = m.cuadro + 1
        while m.cuadro < fin:
            m.d.corre(1)
            a = m._parado.value
            if a < 0:
                break
            if a in ORDENES:
                self.orden(a)
            elif a in QUIETOS:
                self.compara()
        if self.graba and m.cuadro % self.cada == 0:
            self.t.append((m.cuadro, self.indices()))

    def indices(self):
        o = (ct.c_uint8 * (256 * 192))()
        self.m.d.pantalla_de(o, bytes(self.p.v), bytes(self.m.vr), int(self.sprites))
        return bytes(o)

    def toma(self):
        t, self.t = self.t, []
        return t


def gif(toma, ruta, caja=(0, 0, 256, 192), escala=2, hz=60, ultimo=100, paso=1):
    """El GIF, a su ritmo: cada imagen dura lo que tardo en cambiar. `paso` se queda con una de cada tantas."""
    from PIL import Image
    x0, y0, x1, y1 = caja
    ims, t = [], []
    for k, (c, ix) in enumerate(toma):
        if k % paso:
            continue
        r = b"".join(ix[y * 256 + x0:y * 256 + x1] for y in range(y0, y1))
        if ims and r == ims[-1]:
            continue
        ims.append(r)
        t.append(c)
    fin = toma[-1][0] + 1
    ce = [round((c - t[0]) * 100 / hz) for c in t] + [round((fin - t[0]) * 100 / hz) + ultimo]
    fr = [P.imagen(r, x1 - x0).resize(((x1 - x0) * escala, (y1 - y0) * escala), Image.NEAREST) for r in ims]
    du = [max(2, b - a) * 10 for a, b in zip(ce, ce[1:])]
    fr[0].save(ruta, save_all=True, append_images=fr[1:], duration=du, loop=0, optimize=False, disposal=1)
    return len(fr), sum(du) / 1000
