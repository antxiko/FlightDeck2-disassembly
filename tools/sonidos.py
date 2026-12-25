#!/usr/bin/env python3
"""Las voces, la musica y los ruidos de Flight Deck II en MP3. Las once grabaciones se sacan de la ROM (un bit, tramos medidos en vueltas de 0x5C7E);
los sonidos sueltos, de sus 14 registros en la ROM; y los que cambian sobre la marcha, de lo que el cartucho escribe en el PSG jugando.

Uso: sonidos.py <carpeta>
"""
import json
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import formatos as F  # noqa: E402

RELOJ = 3579545


def tramos(n):
    """0x5C73: [(ciclos, nivel)] de la grabacion n. Los ciclos, con el de mas que anade el MSX a cada instruccion."""
    a, fin = F.voz(n)
    alto, o = True, []
    while a < fin:
        x = F.b(a)
        # de un out (n),a al siguiente: xor, guardar, siete nop y djnz por vuelta, y mirar el byte que sigue
        c = 8 + 14 + (x or 256) * 49 - 5 + 8 + 5 + (8 if x == 0 else 13) + (0 if x else 14 + 8 + 14) + 7 + 5 + 17 + 12 + 13 + 8 + 14 + 12
        if o and o[-1][1] == alto:
            o[-1][0] += c
        else:
            o.append([c, alto])
        alto = not alto if x else alto
        a += 1
    return [(c, 15 if v else 0) for c, v in o]


def onda(tr, hz=44100):
    """La grabacion a hz, promediando cada muestra."""
    import numpy as np
    borde = np.concatenate([[0], np.cumsum([c for c, _ in tr])]) / RELOJ
    nivel = np.array([v / 15 for _, v in tr])
    t = np.arange(int(borde[-1] * hz) + 2) / hz
    ac = np.concatenate([[0], np.cumsum(np.diff(borde) * nivel)])
    x = np.diff(np.interp(t, borde, ac)) * hz
    x = x - np.convolve(x, np.ones(2205) / 2205, mode="same")
    return (x / max(1e-9, abs(x).max()) * .8 * 32767).astype(np.int16)


def wav(x, ruta, hz=44100):
    import wave
    with wave.open(ruta, "wb") as w:
        w.setnchannels(1)
        w.setsampwidth(2)
        w.setframerate(hz)
        w.writeframes(x.tobytes())


def quietos(a, segundos):
    """14 registros de la ROM, y a esperar."""
    return [[(r, F.b(a + r)) for r in range(14)]] + [[]] * int(60 * segundos)


def escuchado(m, corre, ciclos=228 * 262):
    """Lo que escribe el cartucho en el PSG mientras `corre()`, por cuadros."""
    m.sonidos()
    t0 = m.reloj
    corre()
    o = [[] for _ in range((m.reloj - t0) // ciclos + 1)]
    for t, r, v in m.sonidos():
        o[((t - (t0 & 0xFFFFFFFF)) & 0xFFFFFFFF) // ciclos].append((r, v))
    return o


def musica(m=None):
    """De la presentacion: desde que empieza hasta que se acaba el quinto trozo y vuelve a empezar."""
    from maquina import Maquina
    m = m or Maquina()
    m.enciende()
    m.pulsa("1")
    m.hasta(0x6F9A)
    m.pulsa()

    def corre():
        m.hasta(0xEFA1, tope=40000)
    return escuchado(m, corre)


def de_la_partida(nombre, desde, hasta, cola=0):
    """El guion `nombre`, escuchado desde que se ejecuta `desde` hasta que se ejecuta `hasta` (y `cola` cuadros mas)."""
    from maquina import Maquina
    with open(os.path.join(AQUI, "guiones.json"), encoding="utf-8") as f:
        t = json.load(f)[nombre]["teclas"]
    m = Maquina()
    m.enciende()
    m.visto[desde] = m.visto[hasta] = 0
    o, i, oye, fin = [], 0, False, None
    while fin is None or m.cuadro < fin:
        while i < len(t) and t[i][0] <= m.cuadro:
            m.pulsa(*t[i][1:])
            i += 1
        m.sonidos()
        m.cuadros(1)
        if not oye and m.visto[desde]:
            oye = True
            m.visto[hasta] = 0
        if oye:
            o.append([(r, v) for _, r, v in m.sonidos()])
            if fin is None and m.visto[hasta]:
                fin = m.cuadro + cola
        assert m.cuadro < 100000, nombre
    return o


CALLA = [(8, 0), (9, 0), (10, 0)]
SUELTOS = [("fx_motor_del_camion", 0xDE7E, 2.5), ("fx_explosion", 0xDEE7, 2.0), ("fx_pitido_de_la_prima", 0xE75D, .5), ("fx_cohete", 0xE76F, 1.0),
           ("fx_frenada", 0xE994, 1.5)]
JUGADOS = [("fx_catapulta_y_despegue", "despegue", 0x4FB7, 0x74B8, 150), ("fx_caida_al_despegar", "despegue_mal", 0x779C, 0x74DE, 60),
           ("fx_aproximacion_y_frenada", "aterrizaje", 0x7408, 0x7C77, 5), ("fx_otra_vuelta", "aterrizaje_pasado", 0x7D0D, 0x7D53, 60)]


def mp3s(car, que=()):
    import psg_sintesis as ps
    os.makedirs(car, exist_ok=True)
    listos = {}
    for n in range(11):
        listos["voz_%02d" % n] = lambda n=n: ps.a_mp3(__import__("numpy").concatenate([onda(tramos(n)), __import__("numpy").zeros(6000, "int16")]), os.path.join(car, "voz_%02d.mp3" % n))
    for n, a, s in SUELTOS:
        listos[n] = lambda n=n, a=a, s=s: ps.a_mp3(ps.sintetiza(quietos(a, s) + [CALLA] + [[]] * 6), os.path.join(car, n + ".mp3"))
    for n, g, a, b, c in JUGADOS:
        listos[n] = lambda n=n, g=g, a=a, b=b, c=c: ps.a_mp3(ps.sintetiza(de_la_partida(g, a, b, c) + [CALLA] + [[]] * 6), os.path.join(car, n + ".mp3"))
    listos["musica_presentacion"] = lambda: ps.a_mp3(ps.sintetiza(musica() + [CALLA] + [[]] * 30), os.path.join(car, "musica_presentacion.mp3"))
    for n, f in listos.items():
        if que and n not in que:
            continue
        f()
        print("%-28s %6d bytes" % (n, os.path.getsize(os.path.join(car, n + ".mp3"))), flush=True)


if __name__ == "__main__":
    mp3s(sys.argv[1] if len(sys.argv) > 1 else "work/web", sys.argv[2:])
