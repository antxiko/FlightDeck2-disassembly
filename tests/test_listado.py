"""Lo que el reensamblado no puede cazar. Sin numpy ni PIL ni BIOS: solo la ROM y el listado."""
import hashlib
import json
import os
import re
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import formatos as F  # noqa: E402


def lee(*r):
    with open(os.path.join(RAIZ, *r), encoding="utf-8") as f:
        return f.read()


ASM, NOTAS = lee("src", "flightdeck2.asm"), lee("src", "flightdeck2.notes")
INS = [(int(m.group(2), 16), re.sub(r"\s+", " ", m.group(1).strip()), ";" in m.group(3))
       for m in re.finditer(r"^\t(?!def[bwms]|org)([^;\n]+?)\s*;([0-9a-f]{4})(.*)$", ASM, re.M)]
DIR = {a: t for a, t, _ in INS}
DATOS = [(int(a, 16), int(b, 16)) for a, b in re.findall(r"^D 0x([0-9A-Fa-f]{4}) 0x([0-9A-Fa-f]{4,5})", NOTAS, re.M)]


class Listado(unittest.TestCase):
    def test_la_rom(self):
        self.assertEqual(hashlib.sha256(F.ROM).hexdigest(), "8a1c0bb85d30a765446376f81c8df8ee612ba91f65bec36f5e68a2e5f55a9a3b")
        self.assertEqual((F.ROM[0x4000:0x4002], F.W(0x4002), F.b(0x38, 3)), (b"AB", 0x4013, b"\xc3\x10\x40"))

    def test_mitad_comentada(self):
        self.assertEqual(len(INS), 9358)
        self.assertGreaterEqual(sum(c for _, _, c in INS), len(INS) // 2)

    def test_las_llamadas_tienen_nombre(self):
        self.assertEqual(re.findall(r"call (?:n?[zc],)?L_[0-9A-F]{4}", ASM), [])

    def test_notas_en_su_sitio(self):
        self.assertEqual([a for a in re.findall(r"^[CL] 0x([0-9A-F]{4})", NOTAS, re.M) if int(a, 16) not in DIR], [])

    def test_los_datos_no_se_pisan(self):
        d = sorted(DATOS)
        self.assertEqual([(hex(b), hex(c)) for (_, b), (c, _) in zip(d, d[1:]) if b > c], [])
        self.assertFalse([hex(a) for a in DIR for x, y in d if x <= a < y])

    def test_ni_rastro_del_molde(self):
        for t in [ASM, NOTAS] + [lee("tools", n) for n in ("formatos.py", "pinta.py", "partida.py", "escenas.py", "guiones.py", "campania.py", "camara.py", "sonidos.py", "imagenes.py", "maquina.py")]:
            self.assertIsNone(re.search(r"swing|butamaru|alpharoid|war ?head|limpiador|edificio|consola", t, re.I))


class Datos(unittest.TestCase):
    def test_ocho_mapas(self):
        self.assertEqual([sum(x < 0x68 for x in F.mapa(n)) for n in range(8)], [141, 133, 155, 156, 99, 125, 84, 63])
        self.assertTrue(all(x <= 0x68 for n in range(8) for x in F.mapa(n)))

    def test_el_fondo_acaba_donde_empieza_lo_siguiente(self):
        self.assertEqual((F.desempaqueta(0x9800, 0x1800)[1], F.desempaqueta(0x9BC9, 0x1800)[1]), (0x9BB0, 0xA833))

    def test_las_voces_estan_seguidas(self):
        v = sorted(F.voz(n) for n in range(11))
        self.assertEqual([a[1] + 1 == b[0] for a, b in zip(v, v[1:])], [True] * 5 + [False] + [True] * 4)
        self.assertEqual((v[0][0], v[5][1], v[6][0], v[10][1]), (0x1800, 0x37AA, 0x8500, 0x977E))

    def test_textos(self):
        self.assertEqual([F.texto(a).replace("[", " ").strip() for a in (0x458E, 0x45AD, 0x45CC, 0x45EB, 0x460A, 0xE7D4, 0xE815, 0xE824, 0xE833, 0x71D3)],
                         ["ALL PLANES LOST  GAME  OVER", "ALL BOMBS  LOST  GAME  OVER", "ALL BOMBERS LOST  GAME  OVER", "SHIP  DESTROYED  GAME  OVER",
                          "DEADLINE REACHED  GAME OVER", "RODNEY", "NEW YORK  LOST", "MISSION FAILED", "BY D.ARON AND B.KOKX", "ENHANCED  VIEW"])
        self.assertIn(b"Written by Ben Kokx\r\nROM version release 1.01, 5th november 1986", F.b(0x80, 0xBA))

    def test_la_tabla_de_nombres_equivocada(self):
        """0x63F0 pide 0xBA00, que es el color de la foto del explorador; 0x640C pone la buena."""
        self.assertEqual((DIR[0x63F0], DIR[0x600A]), ("ld hl,0ba00h", "ld hl,0b034h"))

    def test_las_llamadas_a_las_voces(self):
        """Que grabaciones suenan juntas."""
        t = [(a, i) for a, i, _ in INS]
        o = []
        for k, (a, i) in enumerate(t):
            if i == "call voz" and re.match(r"ld a,0(\w+)h", t[k - 1][1]):
                n = int(re.match(r"ld a,0(\w+)h", t[k - 1][1])[1], 16)
                if o and t[k - 2][0] == o[-1][1]:
                    o[-1] = (o[-1][0] + [n], a)
                else:
                    o.append(([n], a))
        self.assertEqual([x for x, _ in o if len(x) > 1], [[1, 8, 9], [6, 3, 4, 10], [6, 4, 2], [6, 7], [6, 8, 9], [9, 0]])
        self.assertEqual(list(F.b(0xDE52, 4)), [0, 3, 4, 5])

    def test_traducciones(self):
        for ln in lee("tools", "traducciones.tsv").splitlines()[1:]:
            d, o, es, en = ln.split("\t")
            self.assertTrue(es and en)
            self.assertEqual(F.b(int(d, 16), len(o)).decode("latin1").replace("[", " "), o.replace("[", " "))


class Codigo(unittest.TestCase):
    def test_rutinas_que_nadie_llama(self):
        """Ni un salto ni una direccion que las senale, en codigo o en datos leidos como palabra desde una instruccion."""
        usos = set()
        for a, i, _ in INS:
            usos |= {int(x, 16) for x in re.findall(r"0([0-9a-f]{4})h", i)}
        usos |= {k for k, n in ((int(a, 16), n) for a, n in re.findall(r"^L 0x(\w{4}) (\S+)", NOTAS, re.M)) if re.search(r"\t(?:call|jp|jr|djnz) (?:\w+,)?%s\b" % n, ASM)}
        for a in (0x51DA, 0x5903, 0x5BA0, 0x5BEF, 0x5D49, 0x7EDE, 0x7EF3, 0x7F59, 0x7F73, 0x7FE1, 0x80A1, 0x80A3):
            self.assertNotIn(a, usos, hex(a))

    def test_las_partidas_son_solo_teclas(self):
        g = json.loads(lee("tools", "guiones.json"))
        t = [x.split() for x in lee("tools", "partida_final.txt").splitlines()]
        teclas = {k for x in t for k in x[1:]} | {k for v in g.values() for x in v["teclas"] for k in x[1:]}
        self.assertLessEqual(teclas, set("1 espacio izquierda derecha arriba abajo f1 f2 f3 m n p k l a s w z x return".split()))
        self.assertTrue(all(int(a[0]) <= int(b[0]) for a, b in zip(t, t[1:])))


if __name__ == "__main__":
    unittest.main()
