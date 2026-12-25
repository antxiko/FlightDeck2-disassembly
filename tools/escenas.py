#!/usr/bin/env python3
"""Los GIF jugados. El cartucho corre con las teclas de tools/partida_final.txt y tools/guiones.json, sin tocar la memoria; cada fotograma lo pinta
tools/camara.py desde la ROM y se compara con la VRAM.   Uso: escenas.py <carpeta> [nombre...]
"""
import json
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
from camara import Camara, gif  # noqa: E402
from maquina import Maquina  # noqa: E402
from partida import lee  # noqa: E402

COTEJO = os.path.join(AQUI, "..", "work", "cotejo_gif.json")


def rueda(teclas, tramos, cada=2, hasta=None, con_camara=True):
    """Repite `teclas` y devuelve {nombre: toma} de los tramos {nombre: (desde, hasta)}, con la camara encendida desde el principio."""
    m = Maquina()
    m.enciende()
    c = Camara(m, cada)
    c.graba = False
    o = {n: [] for n in tramos}
    fin = hasta or max(b for _, b in tramos.values())
    i = 0
    while m.cuadro < fin:
        while i < len(teclas) and teclas[i][0] <= m.cuadro:
            m.pulsa(*teclas[i][1:])
            i += 1
        c.graba = any(a <= m.cuadro < b for a, b in tramos.values())
        c.cuadro()
        if c.t:
            for n, (a, b) in tramos.items():
                if a <= m.cuadro < b:
                    o[n].append(c.t[-1])
            c.t = []
    return o, c


def momentos():
    """Donde estan, en la partida entera, las escenas que se ensenian."""
    from partida import repite
    t = lee(os.path.join(AQUI, "partida_final.txt"))
    o, v = {}, {}

    def mira(m):
        p = m.puntos()
        if p == 400 and v.get("p") == 200 and "caza" not in o:
            o["caza"] = (m.cuadro - 330, m.cuadro + 90)
        if m.mem[0xDCB9] == 1 and "carta" not in o:
            o["carta"] = (m.cuadro + 20, m.cuadro + 420)
        if m.mem[0xDCB9] == 2 and v.get("f", 0) != sum(x > 0x7F for x in m.mem[0xDBB3:0xDCB3]):
            v["f"] = sum(x > 0x7F for x in m.mem[0xDBB3:0xDCB3])
            if v["f"] == 4 and "fotos" not in o:
                o["fotos"] = (m.cuadro - 120, m.cuadro + 1300)
        if m.mem[0xE71B] and "blanco" not in o:
            o["blanco"] = (m.cuadro - 300, m.cuadro + 200)
        if m.mem[0xE6A1] and "bombardeo" not in o:
            o["bombardeo"] = (m.cuadro - 260, m.cuadro + 420)
        if m.visto[0x6C63] and "victoria" not in o:
            o["victoria"] = (m.cuadro + 40, m.cuadro + 1250)
        if m.visto[0x6EC6] and "marca" not in o:
            o["marca"] = (m.cuadro - 10, m.cuadro + 420)
        v["p"] = p
    m = repite(t, mira=mira)
    return t, o, m


GUION = {"cubierta": (0, 0), "despegue": (0, 0), "despegue_mal": (0, 0), "aterrizaje": (0, 0), "aterrizaje_popa": (900, 0), "aterrizaje_agua": (0, 0),
         "aterrizaje_duro": (900, -200), "aterrizaje_pasado": (900, 0), "choque_camion": (0, 0), "choque_aviones": (0, 0), "misil_y_aparcados": (0, 0),
         "sin_gasolina": (0, 0), "derribado": (0, 0), "trampa": (0, 0), "borde": (0, 0), "bombarderos": (0, -250), "bombas": (0, -250), "barco": (0, -250), "hora": (0, -250),
         "aviones": (0, -250)}


def main(car, que):
    os.makedirs(car, exist_ok=True)
    r = {}
    if os.path.exists(COTEJO):
        with open(COTEJO, encoding="utf-8") as f:
            r = json.load(f)

    def saca(n, toma, c, paso=1, **k):
        x = gif(toma, os.path.join(car, "gif_%s.gif" % n), paso=paso, **k)
        r[n] = dict(comparaciones=c.vistas, bytes_distintos=c.distintos, ordenes=c.ordenes, fotogramas=x[0], segundos=round(x[1], 1))
        print("%-20s %6d comparaciones de 16 KB, %d bytes distintos; %4d fotogramas, %.1f s, %d KB" % (
            n, c.vistas, c.distintos, x[0], x[1], os.path.getsize(os.path.join(car, "gif_%s.gif" % n)) // 1024), flush=True)
        with open(COTEJO, "w", encoding="utf-8", newline="\n") as f:
            json.dump(r, f, indent=1)
    if not que or "presentacion" in que:
        t = [[330, "1"], [360]]
        o, c = rueda(t, {"presentacion": (420, 3600)}, cada=6)
        saca("presentacion", o["presentacion"], c)
    if not que or "partida" in que:
        t, mo, _ = momentos()
        o, c = rueda(t, mo, cada=3, hasta=t[-1][0] + 400)
        for n in mo:
            saca("partida_" + n, o[n], c, paso=2 if n in ("fotos", "victoria") else 1)
    with open(os.path.join(AQUI, "guiones.json"), encoding="utf-8") as f:
        g = json.load(f)
    for n, (a, b) in GUION.items():
        if que and n not in que:
            continue
        x = g[n]
        o, c = rueda(x["teclas"], {n: (x["desde"] + a, x["hasta"] + b)}, cada=3 if n.startswith("aterr") else 2)
        saca(n, o[n], c)


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else "work/web", sys.argv[2:])
