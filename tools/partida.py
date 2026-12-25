#!/usr/bin/env python3
"""Quien juega: mira la memoria para decidir y solo aprieta teclas. Lo que aprieta queda en `teclas` ([cuadro, tecla...]) y se puede repetir tal cual
con `repite`, sin mirar nada. Los fallos se arreglan volviendo a un punto guardado y esperando un poco mas."""
import json
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import formatos as F  # noqa: E402
from maquina import CARTA, CUBIERTA, ISLAS, Maquina  # noqa: E402

DY = [-2, -2, -1, -1, 0, 1, 1, 2, 2, 2, 1, 1, 0, -1, -1, -2]             # 0xE6AD: un paso de misil en cada uno de los 16 rumbos
DX = DY[12:] + DY[:12]
DX = [-v for v in DX]


class Fallo(Exception):
    pass


class Jugador:
    def __init__(self, espera=0, mando="1", m=None):
        self.m = m = m or Maquina()
        self.teclas = []
        self.antes = ()
        self.al_cuadro = None                                          # quien quiera mirar cada cuadro
        m.enciende()
        self.pon(mando)
        self.n(30)
        self.pon()
        self.n(60 + espera)
        self.pon("espacio")
        self.espera(lambda: not (m.mem[0xDF40] != 0 or not m.mem[0xDCC4 + 9]))
        self.pon()
        self.n(20)

    # ---------------------------------------------------------- lo basico
    def espera(self, que, tope=6000):
        for _ in range(tope):
            if que():
                return
            self.n()
        raise Fallo("espera demasiado")

    def pon(self, *t):
        t = tuple(x for x in t if x)
        if t != self.antes:
            self.m.pulsa(*t)
            self.teclas.append([self.m.cuadro, *t])
            self.antes = t

    def n(self, n=1):
        if not self.al_cuadro:
            return self.m.cuadros(n)
        for _ in range(n):
            self.m.cuadros(1)
            self.al_cuadro(self.m)

    def toca(self, *t, n=4):
        self.pon(*t)
        self.n(n)
        self.pon()
        self.n(n)

    def guarda(self):
        return self.m.guarda(), len(self.teclas), self.antes

    def vuelve(self, g):
        self.m.recupera(g[0])
        del self.teclas[g[1]:]
        self.antes = g[2]

    def pantalla(self, que):
        """0 cubierta, 1 carta, 2 islas."""
        t = 0
        while self.m.mem[0xDCB9] != que:
            self.pon(("f1", "f2", "f3")[que])
            self.n()
            t += 1
            if t > 600:
                raise Fallo("no cambia de pantalla")
        self.pon()
        d = (CUBIERTA, CARTA, ISLAS)[que]
        self.m.visto[d] = 0
        self.espera(lambda: not (not self.m.visto[d]))
        self.n(8)

    # ---------------------------------------------------------- el camion
    def camion(self):
        y, x = self.m.sprite(0)[:2]
        return x, y

    def lleva(self, x, y, cerca=2, tope=1500, con=None):
        """El camion, o lo que diga `con`, hasta (x, y)."""
        for _ in range(tope):
            a, b = (con or self.camion)()
            dx, dy = x - a, y - b
            if abs(dx) <= cerca and abs(dy) <= cerca:
                self.pon()
                return
            self.pon("derecha" if dx > cerca else "izquierda" if dx < -cerca else None, "abajo" if dy > cerca else "arriba" if dy < -cerca else None)
            self.n()
            if self.m.mem[0xDE8C] and self.m.mem[0xDCB9]:
                raise Fallo("?")
        raise Fallo("el camion no llega: %s -> %s" % (self.camion(), (x, y)))

    def remolque(self):
        """El sprite del avion que lleva."""
        m = self.m
        e = m.mem[0xDCC4 + m.mem[0xDCB5] - 1]
        y, x = m.sprite(2 + (e >> 2 & 3))[:2]
        return x, y

    # ---------------------------------------------------------- las faenas
    def sube(self):
        """El primero de la cola, por el ascensor de la izquierda, y enganchado."""
        m = self.m
        q = m.mem[0xDD32]
        if not q or not any(m.mem[0xDB94 + i] == 0 for i in range(3)):
            raise Fallo("nada que subir")
        self.lleva(0x4C, 0x4A)
        self.suelta_boton()
        self.pon("espacio")
        self.espera(lambda: not (not m.mem[0xDEC7]))
        self.pon()
        self.lleva(0x5E, 0x4C)
        self.espera(lambda: not (m.mem[0xDCB5] != q))
        self.n(30)
        return q

    def suelta_boton(self):
        self.pon()
        self.espera(lambda: not (self.m.mem[0xDEC8]))

    def boton(self, hecho, tope=600):
        self.suelta_boton()
        self.pon("espacio")
        for _ in range(tope):
            self.n()
            if hecho():
                self.pon()
                return
        raise Fallo("el boton no hace nada")

    def baja(self):
        """Lo que lleva, por el ascensor de la derecha."""
        self.lleva(0x90, 0x48)
        self.lleva(0xAA, 0x48, 1)
        self.boton(lambda: self.m.mem[0xDCB5] == 0)

    def aparca(self, plaza):
        """Lo que lleva, a la plaza 1, 2 o 3 (contando como las cifras de la cubierta)."""
        x = 0x66 + 24 * (plaza - 1)
        self.lleva(x - 10, 0x4C)
        self.lleva(x - 10, 0x3C)
        self.lleva(x + 3, 0x3C, 1)                                     # a menos de 16 del aparcado de al lado, chocan
        self.boton(lambda: self.m.mem[0xDCB5] == 0)
        self.lleva(x + 8, 0x4C)                                        # y se aparta por abajo, sin rozarlo

    def recoge(self, plaza):
        x = 0x62 + 24 * (plaza - 1)
        self.lleva(x + 20, 0x42)                                       # a menos de 6 pixeles lo embiste
        self.lleva(x + 9, 0x42, 1)
        self.boton(lambda: self.m.mem[0xDCB5] != 0)

    def a_la_catapulta(self):
        self.lleva(0x98, 0x3C)                                         # primero a la altura buena, y luego todo recto
        self.lleva(0xBC, 0x3C, con=self.remolque)
        i = self.m.mem[0xDCB5] - 1
        if self.m.mem[0xDCC4 + i] & 0x80:
            raise Fallo("sigue en el taller")
        self.suelta_boton()
        self.pon("espacio")
        self.espera(lambda: not (not self.m.mem[0xDD64]))
        self.pon()
        return i

    def despega(self):
        """0x71A7. La desviacion, en 0x64; el morro, donde lo pide la carrera."""
        m = self.m
        m.visto[0x71A7] = 0
        i = self.a_la_catapulta()
        self.espera(lambda: m.visto[0x71A7])
        while m.mem[0xDCB5]:
            d, a, k = m.mem[0xE86D], m.mem[0xE86E], m.mem[0xE86F]
            quiero = max(8, (k - 0x30) // 2) + 2
            self.pon("derecha" if d < 0x63 else "izquierda" if d > 0x65 else None, "abajo" if k >= 0x20 and a < quiero else "arriba" if a > quiero + 5 else None)
            self.n()
        self.pon()
        if m.mem[0xDCC4 + i] != 0x20 | m.mem[0xDCC4 + i] & 0x0F:
            raise Fallo("no ha despegado")
        self.espera(lambda: not (m.mem[0xDD64]))
        return i

    def vuelve_al_barco(self, i):
        """En la carta: el avion i, hacia el barco, hasta que empieza a dar vueltas a su alrededor."""
        m = self.m
        self.espera(lambda: not m.mem[0xDD28 + i] & 1 or not self.vivo(i), 9000)
        for _ in range(12):
            a = m.avion(i)
            if a["cerca"] & 2:
                return
            if not self.vivo(i):
                raise Fallo("perdido")
            self.rumbo(i, (m.w(0xDD65) - a["x"]) / 256, (m.w(0xDD67) - a["y"]) / 256)
            for _ in range(700):
                self.n()
                if m.mem[0xDD28 + i] & 2 or not self.vivo(i):
                    break
        raise Fallo("no llega al barco")

    def aterriza(self, mal=None):
        """0x7939. Con un avion dando vueltas y sitio en la cubierta, la aproximacion empieza sola. `mal`: "alto", "bajo", "lado", "duro" o "cae", para fallar."""
        m = self.m
        m.visto[0x7939] = 0
        self.pon("f1" if m.mem[0xDCB9] else None)
        self.espera(lambda: m.visto[0x7939], 9000)                     # puede empezar antes de que la cubierta de una sola vuelta
        for a in (0x7BA0, 0x7CAA, 0x7D0D):
            m.visto[a] = 0
        while True:
            for a, n in ((0x7BA0, "aterriza"), (0x7CAA, "se estrella"), (0x7D0D, "se pasa")):
                if m.visto[a]:
                    self.pon()
                    return n
            x, y, v, l = m.mem[0xE9C4], m.mem[0xE9C6], m.mem[0xE9C7], m.mem[0xE9C5]
            v, l = v - 256 if v > 127 else v, l - 256 if l > 127 else l
            err = F.b(0xEA80 + min(x + 3, 255)) - y + {"alto": -14, "bajo": 9}.get(mal, 0)
            quiero = max(-8, min(8, err * 3)) + 1
            if mal == "duro":
                quiero = max(-8, min(8, (F.b(0xEA80 + min(x + 3, 255)) - 26 - y) * 3)) + 1 if x < 0xCA else 30
            if mal == "cae":
                quiero = 40
            lado = None if abs(l) < 1 else "izquierda" if l > 0 else "derecha"
            if mal == "lado":
                lado = "derecha"
            self.pon(lado, "arriba" if v < quiero else "abajo" if v > quiero else None)
            self.n()

    # ---------------------------------------------------------- la carta
    def cursor(self):
        return self.m.mem[0xDEFC + 1] and self.m.vram[0x1B01], self.m.mem[0xDEFE]

    def rumbo(self, i, dx, dy):
        """En la carta: el avion i, hacia (dx, dy) en pixeles desde el."""
        m = self.m
        self.pantalla(1)
        donde = lambda: (m.sprite(19 - i)[1] + 0, m.sprite(19 - i)[0])  # noqa: E731
        for _ in range(8):
            for _ in range(900):
                (a, b), (x, y) = self.cursor(), donde()
                if y >= 0xCE:
                    raise Fallo("el avion no esta en la carta")
                if abs(x - a) <= 2 and abs(y - b) <= 2:
                    break
                self.pon("derecha" if x > a + 1 else "izquierda" if x < a - 1 else None, "abajo" if y > b + 1 else "arriba" if y < b - 1 else None)
                self.n()
            self.toca("espacio", n=3)
            if m.mem[0xE5DA] == 19 - i:
                break
            if m.mem[0xE5DA]:                                          # ha cogido a otro: lo suelta aqui mismo, sin querer le da rumbo
                self.toca("espacio", n=3)
        else:
            raise Fallo("no hay manera de coger el avion")
        x, y = donde()
        for _ in range(200):
            a, b = self.cursor()
            x2, y2 = donde()
            if (abs(dx) < 2 or abs(a - x2) >= abs(dx)) and (abs(dy) < 2 or abs(b - y2) >= abs(dy)):
                break
            self.pon(None if abs(a - x2) >= abs(dx) else "derecha" if dx > 0 else "izquierda", None if abs(b - y2) >= abs(dy) else "abajo" if dy > 0 else "arriba")
            self.n()
        self.pon()
        self.toca("espacio", n=3)
        return m.mem[0xDCD8 + i]

    # ---------------------------------------------------------- las islas
    def coge(self, i):
        """El avion i, bajo el cursor."""
        m = self.m
        self.pantalla(2)
        self.suelta()
        for _ in range(1500):
            a, b = self.cursor()
            y, x = m.sprite(19 - i)[:2]
            if y >= 0xCE:
                raise Fallo("no esta sobre las islas")
            if abs(x - a) <= 3 and abs(y - b) <= 3:
                self.toca("espacio", n=2)
                if m.mem[0xE699] == 10 - i:
                    return
                self.suelta()
            self.pon("derecha" if x > a + 1 else "izquierda" if x < a - 1 else None, "abajo" if y > b + 1 else "arriba" if y < b - 1 else None)
            self.n()
        raise Fallo("no lo coge")

    def suelta(self):
        while self.m.mem[0xE699]:
            self.toca("m", n=2)

    def gira_a(self, i, k):
        """La tecla que pone el avion i en el rumbo k de 16, y lo que falta. Los aviones vuelan en 16 rumbos aunque giren de 256 en 256."""
        d = (16 * k + 8 - self.m.mem[0xDCD8 + i] + 128) % 256 - 128
        return ("derecha" if d > 4 else "izquierda" if d < -4 else None), d

    def hacia(self, i, x, y):
        import math
        a = self.m.avion(i)
        return self.gira_a(i, round(math.atan2(x - a["x"], a["y"] - y) * 8 / math.pi) % 16)

    def marcha(self, i, quiero):
        """La tecla que lleva el acelerador a `quiero`, de -2 a 3."""
        v = self.m.mem[0xDD3C + i]
        v = v - 256 if v > 127 else v
        return "arriba" if v < quiero else "abajo" if v > quiero else None

    def casilla(self, i):
        a = self.m.avion(i)
        return (a["x"] - 0x3000) >> 9, (a["y"] - 0x3000) >> 9          # columna y fila

    def faltan(self):
        return [(k % 16, k // 16) for k in range(256) if self.m.mem[0xDBB3 + k] < 0x68]

    def vivo(self, i):
        return self.m.mem[0xDCC4 + i] != 0xFF

    def enemigo(self):
        """(X, Y) del enemigo en las islas, o None."""
        m = self.m
        return (m.mem[0xE6C5], m.mem[0xE6C4]) if m.mem[0xE6C2] & 0x80 else None

    def tiro(self, i):
        """El rumbo (de 16) con el que un misil del avion i daria al enemigo, y en cuantos pasos."""
        m = self.m
        (y, x), (ex, ey) = m.sprite(19 - i)[:2], self.enemigo()
        e = m.mem[0xE6C2] & 15
        r = 6 if i < 4 else 1
        o = None
        for k in range(16):
            u, v, p, q = x, y, ex, ey
            for t in range(1, 70):
                u, v = u + DX[k], v + DY[k]
                if t % 16 == 0:
                    p, q = p + DX[e], q + DY[e]
                if not (0x40 <= u < 0xC0 and 0x20 <= v < 0xA0):
                    break
                if abs(u - p) < r and abs(v - q) < r:
                    if o is None or t < o[1]:
                        o = k, t
                    break
        return o

    def caza(self, i, tope=4000):
        """El caza i, cogido: da vueltas hasta que sale un enemigo y lo derriba."""
        m = self.m
        dado, pulsado = m.puntos(), False
        for t in range(tope):
            if m.puntos() >= dado + 200:
                self.pon()
                return True
            if not self.vivo(i):
                raise Fallo("caza perdido")
            if self.enemigo():
                o = self.tiro(i)
                if o:
                    g, d = self.gira_a(i, o[0])
                    listo = m.mem[0xDCD8 + i] >> 4 == o[0] and not m.mem[0xE6A5 + i] & 0x80 and not pulsado
                    self.pon(g, self.marcha(i, -2) if not g else None, "espacio" if listo else None)
                    pulsado = listo
                else:
                    x, y = self.enemigo()
                    g, d = self.hacia(i, (x - 65) * 64 + 0x3000, (y - 25) * 64 + 0x3000)
                    self.pon(g)
                    pulsado = False
            else:
                x, y = m.avion(i)["x"], m.avion(i)["y"]
                if 0x3800 < x < 0x4800 and 0x3800 < y < 0x4800:
                    self.pon("derecha")
                else:
                    self.pon(self.hacia(i, 0x4000, 0x4000)[0], self.marcha(i, 0))
            self.n()
        raise Fallo("no sale nadie")

    def frena(self, i, cuanto=-2, tope=130):
        """El avion i, cogido, a paso lento y hacia el centro de las islas."""
        for _ in range(tope):
            v = self.marcha(i, cuanto)
            g = self.hacia(i, 0x4000, 0x4000)[0]
            if not v and not g:
                break
            self.pon(g, v)
            self.n()
        self.pon()

    def dentro(self, i):
        return self.vivo(i) and self.m.sprite(19 - i)[0] < 0xCE

    def explora(self, i, reserva=25, avisa=0, prisa=1):
        """Con el explorador i cogido, fotografia casillas hasta acabar el mapa o el combustible. Se deja cuando
        el enemigo esta al caer (`avisa` cuentas de 0xE6C2). Devuelve las que quedan."""
        m = self.m
        meta, pulsado, t = None, False, 0
        while True:
            f = self.faltan()
            if not f:
                self.pon()
                return 0
            if not self.vivo(i):
                self.pon()
                raise Fallo("explorador perdido, faltan %d" % len(f))
            a = m.avion(i)
            if a["gasolina"] < reserva or m.mem[0xE6C2] & 0x80 or m.mem[0xE6C2] < avisa:
                self.pon()
                return len(f)
            c = self.casilla(i)
            if meta not in f or t % 40 == 0:
                import math

                def cuesta(p):
                    dx, dy = 0x3100 + p[0] * 512 - a["x"], 0x3100 + p[1] * 512 - a["y"]
                    d = math.hypot(dx, dy)
                    g = abs((math.atan2(dx, -dy) * 128 / math.pi - a["rumbo"] + 128) % 256 - 128)
                    ve = sum((p[0] + u, p[1] + v) in f for u in (-1, 0, 1) for v in (-1, 0, 1))
                    return d + g * (6 if d > 500 else 14) + ve * 60
                meta = min(f, key=cuesta)
            gira, d = self.hacia(i, 0x3100 + meta[0] * 512, 0x3100 + meta[1] * 512)
            vert = None if gira else self.marcha(i, prisa)
            foto = c in f and not pulsado and not m.mem[0xE716]
            self.pon(gira, vert, "espacio" if foto else None)
            pulsado = foto
            self.n()
            t += 1
            if t > 30000:
                raise Fallo("no acaba")

    # ---------------------------------------------------------- probar y volver
    def intenta(self, que, veces=12, nota=None, basta=3, dice=None):
        """Hace `que(v)` desde aqui con v = 0, 1, 2... esperando v x 5 cuadros antes. Se queda con el primero que salga o, si hay `nota`, con el
        mejor de los `basta` primeros que salgan."""
        g = self.guarda()
        mejor, fallos = None, []
        bien = 0
        for v in range(veces):
            self.vuelve(g)
            try:
                self.n(5 * v)
                r = que(v)
            except Fallo as x:
                fallos.append(str(x))
                continue
            if not nota:
                return r
            bien += 1
            k = nota(r)
            if mejor is None or k > mejor[0]:
                mejor = k, r, self.guarda(), self.teclas[g[1]:]
            if bien == basta:
                break
        if mejor is None:
            self.vuelve(g)
            raise Fallo("ni en %d: %s" % (veces, "; ".join(sorted(set(fallos)))))
        self.vuelve((mejor[2][0], g[1], mejor[2][2]))
        self.teclas += mejor[3]
        return mejor[1]

def lee(ruta):
    """[[cuadro, tecla...]] de un fichero de partida: una linea por cambio."""
    with open(ruta, encoding="utf-8") as f:
        return [[int(x.split()[0])] + x.split()[1:] for x in f if x.strip()]


def escribe(ruta, teclas):
    with open(ruta, "w", encoding="utf-8", newline="\n") as f:
        f.write("".join(" ".join(str(x) for x in t) + "\n" for t in teclas))


def repite(teclas, hasta=None, mira=None, m=None):
    """La partida otra vez, sin mirar nada: enciende y aprieta lo apuntado en su cuadro. `mira(m)`, cada cuadro."""
    m = m or Maquina()
    m.enciende()
    def anda(c):
        while m.cuadro < c:
            m.cuadros(1 if mira else c - m.cuadro)
            if mira:
                mira(m)
    for t in teclas:
        if hasta and t[0] > hasta:
            break
        anda(t[0])
        m.pulsa(*t[1:])
    if hasta:
        anda(hasta)
    return m
