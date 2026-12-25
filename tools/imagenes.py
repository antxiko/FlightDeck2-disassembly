#!/usr/bin/env python3
"""Las imagenes fijas, dibujadas desde la ROM con tools/pinta.py: pantallas, mapas, fotos y hojas de dibujos. Tambien los GIF de los dibujos que se
animan solos, al ritmo medido en work/medidas.json.   Uso: imagenes.py <carpeta>
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import formatos as F  # noqa: E402
import pinta as P  # noqa: E402
from PIL import Image  # noqa: E402

CAR = "work/web"
MAR, CUB, NEGRO, VERDE = 4, 14, 1, 12


def guarda(ix, ancho, nombre, escala=3):
    im = P.imagen(ix, ancho)
    im.resize((im.width * escala, im.height * escala), Image.NEAREST).save(os.path.join(CAR, nombre))


def tira(nombre, dibujos, fondo, por_fila=None, escala=4, aire=4):
    """Sprites en fila: cada uno, una lista de (32 bytes, color)."""
    n = por_fila or len(dibujos)
    w, h = n * (16 + aire) + aire, ((len(dibujos) - 1) // n + 1) * (16 + aire) + aire
    o = bytearray([fondo]) * (w * h)
    for i, d in enumerate(dibujos):
        for x, c in d:
            P.pon_sprite(o, w, x, c, aire + i % n * (16 + aire), aire + i // n * (16 + aire))
    guarda(o, w, nombre, escala)


def anima(nombre, dibujos, fondo, cuadros, escala=6, ida_y_vuelta=False):
    if ida_y_vuelta:
        dibujos = dibujos + dibujos[-2:0:-1]
    fr = []
    for d in dibujos:
        o = bytearray([fondo]) * 576
        for x, c in d:
            P.pon_sprite(o, 24, x, c, 4, 4)
        fr.append(P.imagen(o, 24).resize((24 * escala, 24 * escala), Image.NEAREST))
    q = cuadros if isinstance(cuadros, list) else [cuadros] * len(fr)
    t, du = 0, []
    for c in q:
        a = round(t * 100 / 60)
        t += c
        du.append((round(t * 100 / 60) - a) * 10)
    fr[0].save(os.path.join(CAR, nombre), save_all=True, append_images=fr[1:], duration=du, loop=0, optimize=False, disposal=1)


def spr(a, n=1, c=15):
    return [[(F.b(a + 32 * i, 32), c)] for i in range(n)]


def pantallas():
    p = P.Pintor()
    p.inigrp()
    p.fondo()
    guarda(P.indices(p.v), 256, "fondo_portaaviones.png")
    for n, a in (("nueva_york", 0x0400), ("caza", 0x3800), ("explorador", 0xB834), ("bombardero", 0xC034)):
        p.foto(a)
        x = P.indices(p.v)
        guarda(b"".join(x[y * 256 + 72:y * 256 + 200] for y in range(112, 176)), 128, "foto_%s.png" % n, 4)
    p.centro(0x14)
    for k in range(8):
        p.copia(0x0C00 + 128 * k, 0x0E48 + 256 * k, 128)
    p.marco()
    x = P.indices(p.v)
    guarda(b"".join(x[y * 256 + 72:y * 256 + 200] for y in range(112, 176)), 128, "rotulo_flight_deck.png", 4)
    # las tres letras de los textos de la firma y la fuente entera
    p = P.Pintor()
    p.v[0x1800:0x1B00] = bytes(range(256)) * 3
    p.v[0x2000:0x3800] = bytes([0xF4]) * 0x1800
    for i in range(48):
        p.letra(i, 2 * (i // 16), 2 * (i % 16), 0xF4)
    x = P.indices(p.v)
    guarda(b"".join(x[y * 256:y * 256 + 256] for y in range(0, 40)), 256, "letras.png", 3)
    # el tiempo, hora a hora
    p.v[0:0x1800] = bytes(0x1800)
    p.v[0x2000:0x3800] = bytes([0x11]) * 0x1800
    for h in range(10):
        f, c = 1 + 2 * (h // 5), 1 + 6 * (h % 5)
        p.letra(h, f, c, 0xF1)
        for k in range(3):
            g = F.b(0xDB4E + 3 * h + k)
            p.letra(g, f, c + 1 + k, F.b(0xDED6 + g - 0x24))
    x = P.indices(p.v)
    guarda(b"".join(x[y * 256:y * 256 + 248] for y in range(0, 40)), 248, "tiempo_por_hora.png", 3)


def vista_islas(n, fotos=True):
    p = P.Pintor()
    p.init32(15, 1, bytes(0x800))
    p.caracteres_cartas()
    m = F.mapa(n)
    p.islas([x | 0x80 if fotos and x < 0x68 else x for x in m])
    return p


def recorte(ix, x0, y0, w, h):
    return b"".join(ix[y * 256 + x0:y * 256 + x0 + w] for y in range(y0, y0 + h))


def carta_pequenia(n):
    """0x5154: dos puntos por dos por casilla de tierra."""
    o = bytearray([1]) * 1024
    for k, x in enumerate(F.mapa(n)):
        if x != 0x68:
            for a in range(2):
                for b in range(2):
                    o[(k // 16 * 2 + a) * 32 + k % 16 * 2 + b] = 15
    return bytes(o)


def mapas():
    aire = 8
    w, h = 4 * 128 + 5 * aire, 2 * 128 + 3 * aire
    todo, gris, mini = bytearray([1]) * (w * h), bytearray([1]) * (w * h), bytearray([4]) * ((8 * 40 + 8) * 48)
    for n in range(8):
        for fotos, o in ((True, todo), (False, gris)):
            x = recorte(P.indices(vista_islas(n, fotos).v, modo=1, borde=1), 72, 32, 128, 128)
            if fotos:
                guarda(x, 128, "isla_%d.png" % n, 4)
            x0, y0 = aire + n % 4 * (128 + aire), aire + n // 4 * (128 + aire)
            for y in range(128):
                o[(y0 + y) * w + x0:(y0 + y) * w + x0 + 128] = x[128 * y:128 * y + 128]
        c = carta_pequenia(n)
        for y in range(32):
            mini[(8 + y) * 328 + 8 + 40 * n:(8 + y) * 328 + 40 + 40 * n] = c[32 * y:32 * y + 32]
    guarda(todo, w, "islas_todas.png", 2)
    guarda(todo, w, "islas_todas_1a1.png", 1)
    guarda(gris, w, "islas_sin_fotografiar.png", 2)
    guarda(mini, 328, "cartas_pequenias.png", 3)
    # la carta de navegacion con la isla 1 y la de las islas
    p = vista_islas(1, False)
    p.v[0x1889:0x1889] = b""
    guarda(P.indices(p.v, modo=1, borde=1), 256, "pantalla_islas.png", 3)
    p = P.Pintor()
    p.init32(15, 1, bytes(0x800))
    p.caracteres_cartas()
    c = carta_pequenia(1)
    for k in range(16):                                                # 0xD0 a 0xDF, por columnas (0x605A)
        g = [0] * 8
        for y in range(8):
            for x in range(8):
                if c[(k % 4 * 8 + y) * 32 + k // 4 * 8 + x] == 15:
                    g[y] |= 0x80 >> x
        p.v[8 * (0xD0 + k):8 * (0xD1 + k)] = bytes(g)
        p.v[0x1800 + 32 * (4 + 6 + k % 4) + 9 + 6 + k // 4] = 0xD0 + k
    guarda(P.indices(p.v, modo=1, borde=1), 256, "pantalla_carta.png", 3)


def dibujos():
    A = F.SPRITES
    tira("aviones_rumbos.png", [[(F.b(A + 32 * i, 32), c)] for c in (5, 13, 12) for i in range(16)], 1, 16)
    tira("camion.png", spr(A + 32 * 16, 8, 6), CUB)
    tira("barco_del_radar.png", spr(A + 32 * 24, 16, 14), VERDE, 8)
    tira("explosion_misil.png", spr(0xAE34, 8, 1), CUB)
    anima("anim_explosion_misil.gif", spr(0xAE34, 8, 1), CUB, 4)
    tira("explosion_avion.png", spr(0xB734, 8, 5), CUB)
    anima("anim_explosion_avion.gif", spr(0xB734, 8, 5), CUB, 4)
    tira("antena.png", spr(0xB634, 8, 1), 14)
    anima("anim_antena.gif", spr(0xB634, 8, 1), 14, 8, ida_y_vuelta=True)
    tira("bomba.png", spr(0xAF34, 8, 5), VERDE)
    anima("anim_bomba.gif", spr(0xAF34 + 32 * 5, 3, 5), VERDE, 39)
    tira("avion_en_el_ascensor.png", spr(0xDABA, 4, 5), 1)
    anima("anim_ascensor.gif", spr(0xDABA, 4, 5), 1, 7)
    tira("blanco.png", spr(0xE71C, 2, 6), VERDE)
    anima("anim_blanco.gif", spr(0xE71C, 2, 6), VERDE, 17)
    tira("avion_por_detras.png", spr(0xE88F, 8, 5), 1)
    tira("avisos_del_despegue.png", [[(F.b(A + 32 * (40 + i), 32), 5)] for i in range(6)], 1)
    V = F.SPRITES_VISTA
    tira("cohetes.png", [[(F.b(V + 32 * (8 * j + i), 32), c)] for j, c in ((0, 10), (1, 9)) for i in range(8)], 1, 8)
    anima("anim_cohete_1.gif", spr(V, 8, 10), 1, 9)
    anima("anim_cohete_2.gif", spr(V + 256, 8, 9), 1, 9)
    tira("avion_de_lado.png", spr(V + 32 * 16, 9, 5), 4)
    tira("lamparas.png", spr(V + 32 * 25, 2, 10), 1)
    tira("chapuzon.png", spr(V + 32 * 27, 8, 15), 4)
    anima("anim_chapuzon.gif", spr(V + 32 * 27, 8, 15), 4, 4)
    tira("restos.png", spr(V + 32 * 35, 8, 5), 4)
    anima("anim_restos.gif", spr(V + 32 * 35, 8, 5), 4, 4)
    o = bytearray([4]) * (56 * 24)
    for i in range(3):
        P.pon_sprite(o, 56, F.b(V + 32 * (43 + i), 32), 15, 4 + 16 * i, 4)
    guarda(o, 56, "popa.png", 6)
    tira("cursor.png", [[(F.b(0xE5B9, 32), 15)], [(F.b(0xE678, 32), 15)]], 1)
    tira("flechas_de_rumbo.png", [[(F.b(0xE5E3 + 8 * i, 8) + bytes(24), 5)] for i in range(16)], 1, 16)
    # las olas y la barra de combustible: caracteres sueltos
    for n, a, k, c in (("olas.png", 0xEC1C, 9, 0xF4), ("barra_de_combustible.png", 0xE438, 8, 0x61)):
        o = bytearray([c & 15]) * ((k * 12 + 4) * 16)
        for i in range(k):
            for y in range(8):
                for x in range(8):
                    if F.b(a + 8 * i + y) & 0x80 >> x:
                        o[(4 + y) * (k * 12 + 4) + 4 + 12 * i + x] = c >> 4
        guarda(o, k * 12 + 4, n, 5)


def main(car):
    global CAR
    CAR = car
    os.makedirs(car, exist_ok=True)
    pantallas()
    mapas()
    dibujos()
    print(len(os.listdir(car)), "ficheros en", car)


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else "work/web")
