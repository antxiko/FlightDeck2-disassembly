#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Flight Deck II'
EDITOR = 'The Bytebusters'
ANIO = 1986
REPOSITORIO = 'https://github.com/antxiko/FlightDeck2-disassembly'
SHA1 = '3eee7c72362522c27866d4367a8cf1e22932db32'
TAM = 65536
CODIGO = 18404
DATOS = 47132
RUTINAS = 944
INSTRUCCIONES = 9358
COMENTARIOS = 4775


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Flight Deck II</em> es un juego de The Bytebusters y Aackosoft de 1986, en su versi&oacute;n japonesa de Pony '
       'Canyon, para MSX. Todos los derechos sobre el juego siguen siendo de sus titulares. Este trabajo es de '
       'preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del original no se distribuye.',
 'en': '<em>Flight Deck II</em> is a 1986 The Bytebusters and Aackosoft (Japanese version by Pony Canyon) game for the MSX. All '
       'rights in the game remain with their holders. This is preservation, study and documentation work, and the image of the '
       'original is not distributed.'}

PORTADA = {'es': {'titulo': 'Flight Deck II - desensamblado comentado',
        'claim': 'Un portaaviones, diez aviones y doce horas para encontrar una base escondida y bombardearla. Aqu&iacute; '
                 'est&aacute;n <b>las ocho islas enteras</b>, los n&uacute;meros del despegue y del aterrizaje, la partida '
                 'ganada y las cinco maneras de perder. Y su secreto: <b>para el juego y aprieta K, L, M y N a la vez</b>, y los '
                 'cazas enemigos ya no te derriban.',
        'ficha': ['The Bytebusters y Aackosoft - <b>(c) 1986</b>',
                  'escrito por <b>Ben Kokx</b>',
                  'versi&oacute;n japonesa de <b>Pony Canyon</b>',
                  '<b>64 KB</b>',
                  'Volcado <b>3eee7c72...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>los datos de la ROM</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro. Donde hay otra cosa, est&aacute; dicho.'},
 'en': {'titulo': 'Flight Deck II - commented disassembly',
        'claim': 'An aircraft carrier, ten planes and twelve hours to find a hidden base and bomb it. Here are <b>the eight '
                 'islands whole</b>, the numbers of taking off and landing, the game won and the five ways to lose. And its '
                 'secret: <b>pause the game and press K, L, M and N together</b>, and enemy fighters no longer shoot you down.',
        'ficha': ['The Bytebusters and Aackosoft - <b>(c) 1986</b>',
                  'written by <b>Ben Kokx</b>',
                  'Japanese version by <b>Pony Canyon</b>',
                  '<b>64 KB</b>',
                  'Dump <b>3eee7c72...</b>'],
        'aviso': "<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>the ROM's own data</b> "
                 'or from <b>running it</b> on an emulator of ours. Where it is something else, it says so.'}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'the mission, the controls and the fleet',
   'la misi&oacute;n, los controles y la flota'),
  ('THE-DECK.html',
   'LA-CUBIERTA.html',
   'The deck and the sea',
   'La cubierta y el mar',
   'the truck, the lifts, the ship and the missiles',
   'el cami&oacute;n, los ascensores, el barco y los misiles'),
  ('THE-FLYING.html',
   'EL-VUELO.html',
   'The flying',
   'El vuelo',
   'taking off, landing and everything that can go wrong',
   'despegar, aterrizar y todo lo que puede salir mal'),
  ('THE-ISLANDS.html',
   'LAS-ISLAS.html',
   'The islands',
   'Las islas',
   'all eight, the enemy and the target',
   'las ocho, el enemigo y el blanco'),
  ('WINNING-AND-LOSING.html',
   'GANAR-Y-PERDER.html',
   'Winning and losing',
   'Ganar y perder',
   'the complete game and the five defeats',
   'la partida entera y las cinco derrotas'),
  ('THE-PICTURES.html',
   'LOS-DIBUJOS.html',
   'The pictures',
   'Los dibujos',
   'the planes, the explosions and the signs',
   'los aviones, las explosiones y los r&oacute;tulos'),
  ('THE-SOUND.html',
   'EL-SONIDO.html',
   'The sound',
   'El sonido',
   'eleven digitised voices, a tune and nine noises',
   'once voces digitalizadas, una m&uacute;sica y nueve ruidos'),
  ('THE-TEXTS.html',
   'LOS-TEXTOS.html',
   'The texts',
   'Los textos',
   'all 26, one of them hidden',
   'los 26, con el r&oacute;tulo escondido')],
 [('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'the pause cheat, the hidden sign and the bugs',
   'la trampa de la pausa, el r&oacute;tulo escondido y los fallos'),
  ('OTHER-VERSIONS.html',
   'OTRAS-VERSIONES.html',
   'Other versions',
   'Otras versiones',
   'the European tape and the other dumps',
   'la cinta europea y los otros volcados')],
 [('UNDER-THE-HOOD.html',
   'POR-DENTRO.html',
   'Under the hood',
   'Por dentro',
   'rebuilding the ROM, the figures and the memory',
   'rehacer la ROM, las cifras y la memoria')]]

VIEJAS = {}

LOGOTIPO = 'rotulo_flight_deck.png'
