#!/usr/bin/env python3
"""Las escenas de la web y las cinco maneras de perder, cada una con sus teclas. Escribe tools/guiones.json: nombre -> teclas, y desde que cuadro
hasta cual hay que mirar.   Uso: guiones.py [nombre...]"""
import json
import math
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import campania  # noqa: E402
from partida import Fallo  # noqa: E402


class Derrota(campania.Campania):
    def por_que(self):
        """El letrero con el que acaba, o None."""
        m = self.m
        return next((n for a, n in ((0x455E, "aviones"), (0x4579, "bombarderos"), (0x4589, "bombas"), (0x42A7, "barco"), (0x43D5, "hora")) if m.visto[a]), None)

    def pierde(self, i):
        """El avion i, fuera del mar por el lado mas cercano."""
        sx, sy = self.mando()
        self.rumbo(i, -30 * sx, 0)
        self.espera(lambda: not self.vivo(i) or self.por_que(), 9000)

    def aviones(self, orden=(range(8), range(8), range(8), range(8), range(8), range(8), range(8), range(8), (8,), (9,))):
        for q in orden:
            self.pantalla(0)
            i = self.intenta(lambda v: self.saca(q))
            self.pierde(i)

    def bombarderos(self):
        self.aviones(((8,), (9,)))

    def tira_dos(self, v=0):
        self.pantalla(0)
        s = self.saca_bombardero(v)
        self.coge(s)
        for _ in range(2):
            self.espera(lambda: not self.m.mem[0xE6A1 + s - 8])
            self.pon()
            self.n(10)
            self.pon("espacio")
            self.espera(lambda: self.m.mem[0xE6A1 + s - 8] or not self.vivo(s))
            self.pon()
            if not self.vivo(s):
                raise Fallo("derribado")
        self.frena(s, tope=60)
        self.espera(lambda: not self.m.mem[0xE6A1 + s - 8] or not self.vivo(s))
        self.suelta()
        if self.por_que() not in (None, "bombas") or not self.vivo(s):
            raise Fallo("derribado")

    def bombas(self):
        self.intenta(self.tira_dos, 40)
        self.intenta(self.tira_dos, 40)
        self.espera(self.por_que)

    def navega(self, x, y, hasta, v=99):
        """El barco hacia (x, y) con A, S, W y Z."""
        m = self.m
        for _ in range(40000):
            if hasta():
                self.pon()
                return
            q = math.atan2(x - m.w(0xDD65), m.w(0xDD67) - y) * 128 / math.pi
            d = (int(q) - m.mem[0xDD6D] + 128) % 256 - 128
            self.pon("s" if d > 6 else "a" if d < -6 else "w" if m.mem[0xDD6E] < v else None)
            self.n()
        raise Fallo("no llega")

    def barco(self):
        self.navega(0x4000, 0x4000, self.por_que)

    def hora(self):
        self.espera(self.por_que, 100000)


    # ---------------------------------------------------------- escenas
    def desde(self):
        self.ini = self.m.cuadro

    def cubierta(self):
        """Sube uno, lo aparca, lo recoge y lo baja."""
        self.n(60)
        self.desde()
        self.sube()
        self.aparca(2)
        self.recoge(2)
        self.baja()
        self.n(60)

    def despegue(self):
        self.sube()
        self.lleva(0x98, 0x3C)
        self.desde()
        self.despega()
        self.n(60)

    def despegue_mal(self):
        """Sin tocar la palanca."""
        self.sube()
        self.a_la_catapulta()
        self.m.visto[0x779C] = 0
        self.espera(lambda: self.m.visto[0x779C])
        self.desde()
        self.ini -= 150
        self.espera(lambda: not self.m.mem[0xDD64] and self.m.mem[0xDCB5] == 0)
        self.n(200)

    def aterrizaje(self, mal=None, queda=1500):
        i = self.saca(range(4))
        self.vuelve_al_barco(i)
        self.m.visto[0x7939] = 0
        self.pon("f1")
        self.espera(lambda: self.m.visto[0x7939])
        self.desde()
        q = self.aterriza(mal)
        self.n(queda)
        return q

    def aterrizaje_popa(self):
        assert self.aterrizaje("bajo", 500) == "se estrella" and self.m.mem[0xDD70] == 3

    def aterrizaje_agua(self):
        assert self.aterrizaje("cae", 500) == "se estrella" and self.m.mem[0xDD70] == 0

    def aterrizaje_duro(self):
        q = self.aterrizaje("duro", 700)
        assert q == "se estrella" and self.m.mem[0xDD70] == 2, (q, self.m.mem[0xDD70])

    def aterrizaje_pasado(self):
        assert self.aterrizaje("alto", 500) == "se pasa"

    def choque_camion(self):
        """El camion contra un avion aparcado."""
        self.sube()
        self.aparca(3)
        self.lleva(0x78, 0x4C)
        self.lleva(0x78, 0x42)
        self.desde()
        for _ in range(900):
            self.pon("derecha")
            self.n()
            if self.m.mem[0xDD70]:
                break
        self.pon()
        self.n(120)

    def choque_aviones(self):
        """Un avion a remolque contra otro aparcado."""
        self.sube()
        self.aparca(2)
        self.sube()
        self.desde()
        self.lleva(0x5E, 0x2F)
        self.lleva(0x7A, 0x2F)
        for _ in range(900):
            self.pon("arriba")
            self.n()
            if self.m.mem[0xDD70]:
                break
        self.pon()
        self.n(500)

    def misil_y_aparcados(self):
        """Hacia las islas con tres aviones en la cubierta, hasta que un misil alcanza a uno."""
        for p in (3, 2, 1):
            self.sube()
            self.aparca(p)
        m = self.m
        assert m.mem[0xDD70] == 0
        n = [0]

        def mira(m):
            if m.mem[0xDD70] != n[0]:
                n[0] = m.mem[0xDD70]
                self.ini = m.cuadro - 200
        self.al_cuadro = mira
        self.navega(0x4000, 0x4000, lambda: sum(m.mem[0xDCB6:0xDCB9]) < 6 or self.por_que())
        self.al_cuadro = None
        if self.por_que():
            raise Fallo("ninguno")
        self.pon()
        self.n(200)

    def sin_gasolina(self):
        """Uno en el aire y el camion ocupado: nadie le deja bajar."""
        i = self.saca(range(4))
        self.vuelve_al_barco(i)
        self.m.visto[0x7939] = 0
        self.sube_ya = None
        self.pantalla_sin_bajar()
        self.sube()
        self.espera(lambda: self.m.mem[0xDCEC + i] < 2 or not self.vivo(i), 30000)
        self.desde()
        self.espera(lambda: not self.vivo(i))
        self.n(200)

    def pantalla_sin_bajar(self):
        """Baja el primero -empieza en cuanto se vuelve a la cubierta- pasandose, y mientras da la vuelta se engancha otro."""
        self.aterriza("alto")

    def derribado(self, trampa=False):
        """Un explorador solo, sobre las islas."""
        m = self.m
        if trampa:
            self.trampa()
        sx, sy = self.mando()
        s = self.saca((4,))
        self.rumbo(s, 35 * sx, 35 * sy)
        self.pantalla(2)
        self.espera(lambda: self.dentro(s))
        self.desde()
        m.visto[0x6BB1] = 0
        self.espera(lambda: m.visto[0x6BB1], 3000)
        self.n(120)
        return s

    def trampa(self):
        """P, y con el juego parado K, L, M y N a la vez."""
        m = self.m
        self.pon("p")
        self.espera(lambda: m.visto[0x42DB] and m.mem[0xDE0B + 5] is not None and m.mem[0xDE8C] == 0)
        self.n(40)
        self.pon()
        self.n(60)
        self.desde()
        self.pon("k", "l", "m", "n")
        self.espera(lambda: m.mem[0xDE0A] == 0xFF)
        self.pon()
        self.n(150)
        self.pon("p")
        self.n(40)
        self.pon()
        self.n(200)

    def derribado_no(self):
        s = self.derribado(True)
        assert self.vivo(s)

    def borde(self):
        """El barco contra el borde del mar, y luego frena, y F3 sin pasar por la carta."""
        m = self.m
        m.visto[0x4A42] = 0
        self.navega(0x0100 if m.w(0xDD65) < 0x4000 else 0x7F00, m.w(0xDD67), lambda: m.visto[0x4A42])
        self.desde()
        self.ini -= 150
        self.pon()
        self.n(200)
        self.pon("w")
        self.n(200)
        self.pon("z")
        self.n(200)
        self.pon("f3")
        self.espera(lambda: m.mem[0xDCB9] == 2)
        self.pon()
        self.n(200)

    def tiempo(self):
        """Diez horas mirando el tablero."""
        self.desde()
        self.espera(lambda: self.m.mem[0xDBA0] == 1 and self.m.mem[0xDBA1] == 1, 90000)


FINALES = ("bombarderos", "bombas", "barco", "hora", "aviones")
ESCENAS = ("cubierta", "despegue", "despegue_mal", "aterrizaje", "aterrizaje_popa", "aterrizaje_agua", "aterrizaje_duro", "aterrizaje_pasado", "choque_camion",
           "choque_aviones", "misil_y_aparcados", "sin_gasolina", "derribado", "trampa", "derribado_no", "borde")


def graba(nombre, espera=0):
    j = Derrota(espera)
    j.ini = 0
    getattr(j, nombre)()
    if nombre in FINALES:
        j.espera(j.por_que, 9000)
        j.pon()
        j.ini = j.m.cuadro - 120
        assert j.por_que() == nombre
        j.n(1000)
    j.pon()
    m = j.m
    return dict(teclas=j.teclas, desde=j.ini, hasta=m.cuadro, hora=m.hora(), puntos=m.puntos(), danio=m.mem[0xDD70], aviones=sum(x != 0xFF for x in m.mem[0xDCC4:0xDCCE]))


if __name__ == "__main__":
    ruta = os.path.join(AQUI, "guiones.json")
    t = {}
    if os.path.exists(ruta) and sys.argv[1:]:
        with open(ruta, encoding="utf-8") as f:
            t = json.load(f)
    for n in sys.argv[1:] or ESCENAS + FINALES:
        for e in range(8):
            try:
                t[n] = graba(n, e)
                break
            except (Fallo, AssertionError) as x:
                print("  ", n, e, x, flush=True)
        else:
            print("NO SALE", n)
            continue
        print(n, {k: v for k, v in t[n].items() if k != "teclas"}, len(t[n]["teclas"]), flush=True)
        with open(ruta, "w", encoding="utf-8", newline="\n") as f:
            json.dump(t, f, separators=(",", ":"))
