#!/usr/bin/env python3
"""La partida entera, hasta ganar. Decide mirando la memoria y prueba variantes en una copia de la maquina; lo que queda en tools/partida_final.txt son
solo teclas: [cuadro, tecla...].   Uso: campania.py [espera]"""
import json
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
from partida import Fallo, Jugador  # noqa: E402

LUGAR = {(0, 0): (1, 1), (1, 0): (-1, 1), (0, 1): (1, -1), (1, 1): (-1, -1)}


class Campania(Jugador):
    def mando(self):
        m = self.m
        return LUGAR[m.w(0xDD65) > 0x4000, m.w(0xDD67) > 0x4000]

    def cola(self):
        return [x for x in self.m.mem[0xDD32:0xDD3C] if x]

    def saca(self, quien):
        """El primero de la cola que cumpla `quien`, listo y en la catapulta. Los de delante bajan por el otro ascensor y se ponen a la cola."""
        for _ in range(12):
            c = self.cola()
            if not c:
                raise Fallo("no queda nadie abajo")
            i = c[0] - 1
            sirve = i in quien
            if sirve:
                self.espera(lambda: not self.m.mem[0xDCC4 + i] & 0x80, 9000)
            self.sube()
            if sirve:
                return self.despega()
            self.baja()
        raise Fallo("no hay ninguno")

    def dice(self, *a):
        m = self.m
        print(m.hora(), "%6d" % m.cuadro, "faltan", len(self.faltan()), "puntos", m.puntos(), "danio", m.mem[0xDD70], *a, flush=True)

    def al_centro(self, i):
        a = self.m.avion(i)
        self.rumbo(i, (0x4000 - a["x"]) / 256, (0x4000 - a["y"]) / 256)

    def trae(self, i):
        """El avion i se ha salido de las islas: en la carta, otra vez hacia ellas."""
        self.al_centro(i)
        self.pantalla(2)
        self.espera(lambda: self.dentro(i) or not self.vivo(i))

    def expedicion(self, quien, v=0):
        """Un caza y otro avion hacia las islas; el caza llega antes y limpia el cielo."""
        sx, sy = self.mando()
        c = self.saca(range(4))
        self.rumbo(c, 40 * sx, 0)
        self.pantalla(0)
        s = self.saca(quien)
        self.rumbo(s, 35 * sx, 35 * sy)
        self.al_centro(c)
        self.pantalla(2)
        self.espera(lambda: self.dentro(c) or not self.vivo(c), 9000)
        self.coge(c)
        self.caza(c)
        self.frena(c)
        self.suelta()
        if not self.vivo(s):
            raise Fallo("el otro, perdido")
        return c, s

    def turno(self, c, s, v=0, prisa=1):
        """Una vuelta sobre las islas: o caza el caza o fotografia el explorador."""
        m = self.m
        for i in (c, s):
            if not self.dentro(i):
                self.trae(i)
                if not self.vivo(c) or not self.vivo(s):
                    raise Fallo("perdido")
                return "vuelve el %d" % (i + 1)
        if self.enemigo() or m.mem[0xE6C2] < 14:
            self.coge(c)
            self.caza(c)
            self.frena(c)
            q = "caza"
        else:
            self.coge(s)
            self.explora(s, avisa=14, prisa=prisa)
            self.frena(s)
            q = "fotos"
        self.suelta()
        for i in (c, s):
            if not self.vivo(i):
                raise Fallo("perdido %d" % (i + 1))
        return q

    def reconoce(self, c, s):
        m = self.m
        while self.faltan():
            if min(m.avion(s)["gasolina"], m.avion(c)["gasolina"]) < 27:
                return False
            n = len(self.faltan())
            try:
                q = self.intenta(lambda v: self.turno(c, s, v, 1 + v % 2), 14, (lambda r: -len(self.faltan()) * 2.6 + m.avion(s)["gasolina"]), 4)
            except Fallo as x:
                self.dice(x)
                return False
            self.dice(q, "gasolina", m.avion(s)["gasolina"], m.avion(c)["gasolina"])
        return True


    def saca_bombardero(self, v=0):
        sx, sy = self.mando()
        s = self.saca((8, 9))
        self.rumbo(s, 35 * sx, 35 * sy)
        self.pantalla(2)
        self.espera(lambda: self.dentro(s) or not self.vivo(s))
        if not self.vivo(s):
            raise Fallo("bombardero perdido")
        return s

    def bombardea(self, s):
        """El bombardero s, hasta el blanco. Acaba cuando el juego da la partida por ganada (0x6C63)."""
        m = self.m
        self.coge(s)
        m.visto[0x6C63] = 0
        pulsado = False
        for _ in range(9000):
            if m.visto[0x6C63]:
                self.pon()
                return True
            if not self.vivo(s):
                raise Fallo("bombardero derribado")
            y, x = m.sprite(19 - s)[:2]
            by, bx = m.mem[0xDE29], m.mem[0xDE28]
            tira = max(abs(x - bx), abs(y - by)) <= 5 and not pulsado and m.mem[0xE69F + s - 8] < 2 and not m.mem[0xE6A1 + s - 8]
            g = self.hacia(s, (bx - 65) * 64 + 0x3000, (by - 25) * 64 + 0x3000)[0]
            self.pon(g, None if g else self.marcha(s, 1), "espacio" if tira else None)
            pulsado = tira
            self.n()
        raise Fallo("no acierta")

    def gana(self, v=0):
        self.pantalla(0)
        s = self.saca_bombardero(v)
        self.dice("bombardero", s + 1)
        self.intenta(lambda v: self.bombardea(s), 20)


def main(espera=0):
    j = Campania(espera)
    m = j.m
    j.dice("mapa", m.mem[0xDBAE])
    while j.faltan():
        j.pantalla(0)
        c, s = j.intenta(lambda v: j.expedicion(range(4, 8), v), 14)
        j.dice("expedicion", c + 1, s + 1)
        j.reconoce(c, s)
    j.dice("mapa entero")
    j.intenta(j.gana, 12)
    j.dice("GANADA")
    j.pon()
    m.visto[0x6EC6] = 0
    j.espera(lambda: m.visto[0x6EC6])                                  # fuegos artificiales, la prima y NEW HIGH SCORE
    j.n(200)
    for t in ("m", "s", "x", "return"):
        j.toca(t, n=8)
        j.n(20)
    j.espera(lambda: m.mem[0xE786] == 5, 40000)                        # la presentacion llega al cuadro de la mejor marca
    j.n(300)
    return j


if __name__ == "__main__":
    j = main(int(sys.argv[1]) if len(sys.argv) > 1 else 0)
    with open(os.path.join(AQUI, "partida_final.txt"), "w", encoding="utf-8", newline="\n") as f:
        f.write("".join(" ".join(str(x) for x in t) + "\n" for t in j.teclas))
    print(len(j.teclas), "cambios de tecla;", j.m.cuadro, "cuadros")
