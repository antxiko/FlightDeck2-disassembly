#!/usr/bin/env python3
"""Medidas con el cartucho en marcha: que codigo se ha ejecutado y que datos se han leido en todas las partidas escritas, ritmos, y los fallos que se
dicen en el informe. Deja work/medidas.json."""
import collections
import json
import os
import re
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
from maquina import CUBIERTA, Maquina  # noqa: E402
from partida import lee, repite  # noqa: E402


def rangos():
    with open(os.path.join(RAIZ, "src", "flightdeck2.notes"), encoding="utf-8") as f:
        return [(int(p[1], 0), int(p[2], 0), p[3]) for p in (x.split(None, 4) for x in f if x.startswith("D "))]


def con_mando():
    """Con el [2]: el mando mueve el camion y los cursores, el barco."""
    m = Maquina()
    m.enciende()
    m.elige("2")
    m.cuadros(100)
    m.mando("boton1")
    assert m.hasta(CUBIERTA, tope=3000) is not None
    m.mando()
    m.cuadros(60)
    x, r, v = m.sprite(0)[1], m.mem[0xDD6D], m.mem[0xDD6E]
    m.mando("derecha")
    m.cuadros(120)
    m.mando()
    x2 = m.sprite(0)[1]
    m.pulsa("arriba")
    m.cuadros(400)
    v2 = m.mem[0xDD6E]
    m.pulsa("derecha")
    m.cuadros(400)
    r2 = m.mem[0xDD6D]
    m.pulsa()
    # el boton 2 no hace nada en la cubierta; la barra suelta el avion en las islas (0x5A9C)
    return m, dict(camion=[x, x2], velocidad=[v, v2], rumbo=[r, r2], mando=m.mem[0xDF40])


def otras_teclas():
    """STOP en mitad de la partida, y la pausa."""
    m = Maquina()
    m.enciende()
    m.elige("1")
    m.empieza()
    m.cuadros(200)
    h = m.hora()
    m.toca("p", 20)
    m.cuadros(600)
    m.toca("p", 20)
    h2 = m.hora()
    m.toca("stop", 10)
    return m, dict(antes=h, tras_600_cuadros_parado=h2, stop_lleva_a_la_presentacion=bool(m.visto[0x6FA4]))


def ritmos(g):
    """Cuadros entre dibujo y dibujo de cada animacion, y cuadros por segundo del juego."""
    o = {}
    for n, f in (("choque_camion", "explosion en cubierta (0x540C)"), ("choque_aviones", "dos explosiones (0x540C)"), ("derribado", "explosion en vuelo (0x540C)"),
                 ("cubierta", "ascensor (0x508C y 0x50A3)")):
        t = []

        def mira(m, t=t, n=n):
            for a in ((0x540C,) if n != "cubierta" else (0x508C, 0x50A3)):
                if m.visto[a]:
                    t.append(m.cuadro)
                    m.visto[a] = 0
        repite(g[n]["teclas"], g[n]["hasta"], mira)
        o[f] = collections.Counter(b - a for a, b in zip(t, t[1:]) if b - a < 80).most_common(3)
    m = Maquina()
    m.enciende()
    m.elige("1")
    m.empieza()
    s = lambda: sum(x * y for x, y in zip(m.mem[0xDBA0:0xDBA6], (36000, 3600, 600, 60, 10, 1)))  # noqa: E731
    a, c = s(), m.cuadro
    m.cuadros(6000)
    o["segundos del juego por cuadro"] = round((s() - a) / (m.cuadro - c), 4)
    return o


def bombas_perdidas():
    """Un bombardero perdido con sus dos bombas y el otro sin ninguna: no queda como ganar y la partida sigue. Aqui SI se cambia la memoria."""
    m = Maquina()
    m.enciende()
    m.elige("1")
    m.empieza()
    m.mem[0xDCC4 + 8] = 0xFF
    m.mem[0xE6A0] = 2
    for a in (0x4561, 0x6E21):
        m.visto[a] = 0
    m.cuadros(3000)
    return dict(acaba=bool(m.visto[0x4561] or m.visto[0x6E21]))


def todo():
    with open(os.path.join(AQUI, "guiones.json"), encoding="utf-8") as f:
        g = json.load(f)
    visto, leido, rst = bytearray(65536), bytearray(65536), 0
    o = {}
    ms = []

    def suma(m):
        nonlocal rst
        for i in range(65536):
            visto[i] |= m.visto[i] if i >= 0x4000 else 0
            leido[i] |= m.leido_cart[i] if i < 0x4000 else m.leido[i]
        rst += m.rst_cart.value
    t = lee(os.path.join(AQUI, "partida_final.txt"))
    m = repite(t, t[-1][0] + 400)
    o["partida"] = dict(puntos_y_marca=m.puntos(), marca=bytes(m.mem[0xE7D4:0xE7E2]).decode(), gana=m.visto[0x6C63], cuadros=m.cuadro)
    suma(m)
    for n, x in g.items():
        m = repite(x["teclas"], x["hasta"])
        suma(m)
        ms.append((n, m.hora(), m.mem[0xDD70]))
    for f, n in ((con_mando, "mando"), (otras_teclas, "pausa y stop")):
        m, o[n] = f()
        suma(m)
    m = Maquina()
    m.enciende()
    m.elige("1")
    m.cuadros(12000)
    suma(m)
    o["interrupciones con el cartucho en la pagina 0"] = rst
    o["ritmos"] = ritmos(g)
    o["bombas perdidas"] = bombas_perdidas()
    with open(os.path.join(RAIZ, "src", "flightdeck2.asm"), encoding="utf-8") as f:
        ins = [int(x, 16) for x in re.findall(r"^\t(?!def[bwms]|org)[^;\n]+;([0-9a-f]{4})", f.read(), re.M)]
    no = [a for a in ins if not visto[a]]
    tr, pos = [], {a: i for i, a in enumerate(ins)}
    for a in no:
        if tr and pos[a] == pos[tr[-1][1]] + 1:
            tr[-1][1] = a
        else:
            tr.append([a, a])
    o["instrucciones"], o["no ejecutadas"] = len(ins), len(no)
    o["tramos no ejecutados"] = ["%04X-%04X" % tuple(x) for x in tr]
    o["datos que no se han leido"] = ["%04X-%04X %s" % (a, b, n) for a, b, n in rangos() if not any(leido[a:b])]
    with open(os.path.join(RAIZ, "work", "medidas.json"), "w", encoding="utf-8", newline="\n") as f:
        json.dump(o, f, indent=1, ensure_ascii=False)
    return o


if __name__ == "__main__":
    for k, v in todo().items():
        print(k, ":", v)
