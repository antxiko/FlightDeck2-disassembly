"""Lo que se dice del juego, ejecutandolo. Hace falta la BIOS de un MSX1 japones (MSX_BIOS) y gcc: sin ellos, falla."""
import json
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import escenas as E  # noqa: E402
import formatos as F  # noqa: E402
import mide  # noqa: E402
import partida as J  # noqa: E402
import pinta as P  # noqa: E402
import sonidos as S  # noqa: E402
from maquina import ISLAS, Maquina  # noqa: E402

with open(os.path.join(RAIZ, "tools", "guiones.json"), encoding="utf-8") as _f:
    G = json.load(_f)
PARTIDA = J.lee(os.path.join(RAIZ, "tools", "partida_final.txt"))


def maquina():
    m = Maquina()
    m.enciende()
    m.elige("1")
    m.empieza()
    return m


class Pantalla(unittest.TestCase):
    def test_la_partida_entera_byte_a_byte(self):
        """Los 16 KB de la VRAM, en cada vuelta de cada pantalla, contra lo que pinta la camara desde la ROM."""
        _, c = E.rueda(PARTIDA, {"x": (0, 1)}, hasta=PARTIDA[-1][0] + 300)
        self.assertGreater(c.vistas, 150000)
        self.assertEqual((c.distintos, c.m.visto[0x6C63]), (0, 1))

    def test_escenas_byte_a_byte(self):
        for n in ("aterrizaje", "aterrizaje_agua", "despegue_mal", "choque_aviones", "misil_y_aparcados", "borde", "barco"):
            _, c = E.rueda(G[n]["teclas"], {"x": (0, 1)}, hasta=G[n]["hasta"])
            self.assertEqual(c.distintos, 0, n)

    def test_las_ocho_islas(self):
        """Aqui si se cambia la memoria: el numero de mapa sale de la ROM con 0x44B5, y el resto lo hace el cartucho."""
        for n in range(8):
            m = maquina()
            for k, x in enumerate(F.mapa(n)):
                m.mem[0xDBB3 + k] = x | (0x80 if k % 2 and x < 0x68 else 0)
            m.pulsa("f3")
            m.hasta(ISLAS, tope=3000)
            m.pulsa()
            p = P.Pintor()
            p.islas(m.mem[0xDBB3:0xDCB3])
            for f in range(16):
                a = 0x1889 + 32 * f
                self.assertEqual(bytes(m.vram[a:a + 16]), bytes(p.v[a:a + 16]), (n, f))


class Finales(unittest.TestCase):
    def test_se_gana_solo_con_teclas(self):
        m = J.repite(PARTIDA, PARTIDA[-1][0] + 300)
        self.assertEqual((m.puntos(), bytes(m.mem[0xE7D4:0xE7D7]), m.visto[0x6E21]), (4950, b"MSX", 0))

    def test_las_cinco_derrotas(self):
        for n, a in (("aviones", 0x455E), ("bombas", 0x4589), ("bombarderos", 0x4579), ("barco", 0x42A7), ("hora", 0x43D5)):
            m = J.repite(G[n]["teclas"], G[n]["hasta"])
            self.assertTrue(m.visto[a] and m.visto[0x6E21] and not m.visto[0x6C63], n)
            self.assertEqual([x for x in (0x455E, 0x4589, 0x4579, 0x42A7, 0x43D5) if m.visto[x]], [a], n)

    def test_accidentes(self):
        self.assertEqual({n: (G[n]["danio"], G[n]["aviones"]) for n in G if "aterrizaje" in n or "choque" in n or n in ("despegue_mal", "sin_gasolina")},
                         {"aterrizaje": (0, 10), "aterrizaje_popa": (3, 9), "aterrizaje_agua": (0, 9), "aterrizaje_duro": (2, 9), "aterrizaje_pasado": (0, 10),
                          "choque_camion": (2, 9), "choque_aviones": (3, 8), "despegue_mal": (3, 9), "sin_gasolina": (0, 9)})

    def test_el_otro_volcado_juega_igual(self):
        """Con C9 C9 C9 en 0x0038 la partida entera acaba con la misma RAM y la misma VRAM: el juego nunca atiende una interrupcion con el cartucho ahi."""
        r = []
        for rom in (F.ROM, F.ROM[:0x38] + b"\xc9\xc9\xc9" + F.ROM[0x3B:]):
            m = J.repite(PARTIDA, PARTIDA[-1][0] + 300, m=Maquina(rom))
            r.append((bytes(m.mem), bytes(m.vram)))
            self.assertEqual(m.rst_cart.value, 0)
        self.assertEqual(r[0], r[1])


class Reglas(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.m = mide.todo()

    def test_medidas(self):
        o = self.m
        self.assertEqual(o["ritmos"]["segundos del juego por cuadro"], 0.5)
        self.assertEqual(o["interrupciones con el cartucho en la pagina 0"], 0)
        self.assertFalse(o["bombas perdidas"]["acaba"])
        self.assertTrue(o["pausa y stop"]["stop_lleva_a_la_presentacion"])
        self.assertGreater(o["mando"]["velocidad"][1], o["mando"]["velocidad"][0])
        self.assertLess(o["no ejecutadas"], .05 * o["instrucciones"])

    def test_no_se_ejecuta_lo_que_se_da_por_muerto(self):
        t = [tuple(int(x, 16) for x in y.split("-")) for y in self.m["tramos no ejecutados"]]
        for a in (0x4010, 0x51DA, 0x5903, 0x5BA0, 0x5BEF, 0x5CC8, 0x5D49, 0x7EDE, 0x7F59, 0x7FE1, 0x80A3, 0xEBC2):
            self.assertTrue(any(x <= a <= y for x, y in t), hex(a))

    def test_la_trampa(self):
        """Con las mismas idas y venidas: sin ella, el disparo se lleva el avion; con ella, llega y no pasa nada."""
        r = []
        for n in ("derribado", "derribado_no"):                        # una maquina por proceso: primero una y luego la otra
            m = J.repite(G[n]["teclas"], G[n]["hasta"])
            r.append((m.visto[0x6BB1], m.mem[0xDE0A], m.mem[0xDCC8] == 0xFF, m.mem[0xDD81]))
        self.assertEqual(r, [(1, 0, True, 1), (1, 0xFF, False, 6)])

    def test_a_las_diez_vuelve_el_sol(self):
        """0x5115 mira solo las unidades de la hora."""
        m = J.repite(G["hora"]["teclas"], 74000)
        self.assertEqual((m.hora()[:2], m.mem[0xDED5]), ("10", 0))
        d = 0x1618
        self.assertEqual(bytes(m.vram[d:d + 8]), F.b(0xD912 + 8 * F.b(0xDB4E), 8))

    def test_la_primera_partida_es_en_el_mapa_1_o_el_2(self):
        s = set()
        for e in range(12):
            m = Maquina()
            m.enciende()
            m.elige("1")
            m.cuadros(40 + 3 * e)
            m.empieza()
            s.add(m.mem[0xDBAE])
        self.assertEqual(s, {1, 2})


class Sonido(unittest.TestCase):
    def test_la_voz_al_ciclo(self):
        m = maquina()
        m.pulsa("f2")
        m.hasta(0x5C73)
        m.sonidos()
        m.hasta(0x5C9A)
        r = []
        for c, k, v in m.sonidos():
            if k == 8 and (not r or r[-1][1] != v):
                r.append((c, v))
        t = S.tramos(2)
        self.assertEqual(len(r), 812)
        self.assertEqual([b[0] - a[0] for a, b in zip(r, r[1:])], [c for c, _ in t[:-1]])


if __name__ == "__main__":
    unittest.main()
