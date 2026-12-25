# Flight Deck II - desensamblado comentado

*(Also [in English](README.md).)*

El desensamblado comentado de **Flight Deck II** (The Bytebusters / Aackosoft / Pony Canyon, 1986) para MSX, un cartucho de 64 KB.

- **100 %** del binario explicado: 18.404 bytes de código y 47.132 de datos con nombre; ni un byte sin asignar.
- **51,0 %** de las instrucciones comentadas, 944 rutinas y etiquetas.
- El listado reensambla en el volcado **byte a byte** (`make verify`).
- Las ocho islas, enteras: [LAS ISLAS](docs/es/LAS-ISLAS.md). Cómo se despega y se aterriza, con sus números: [EL VUELO](docs/es/EL-VUELO.md).
- La trampa de la pausa, que solo está en la versión japonesa: [SECRETOS Y FALLOS](docs/es/SECRETOS-Y-FALLOS.md). Las once voces digitalizadas: [EL SONIDO](docs/es/EL-SONIDO.md).
- Cada imagen y cada sonido sale de leer la ROM o de ejecutarla en un MSX emulado por nosotros.

La web: <https://antxiko.github.io/FlightDeck2-disassembly/es/>
(en inglés: <https://antxiko.github.io/FlightDeck2-disassembly/>).

## Rehacerlo

La imagen del original no se distribuye. Pon la tuya en la raíz como `flightdeck2.rom` (sha1 `3eee7c72...`) y ejecuta `make`. Los detalles están en [POR DENTRO](docs/es/POR-DENTRO.md).

## Legal

El juego es de sus titulares. La licencia de `LICENSE` cubre solo las herramientas, los comentarios, el análisis y la documentación. Lee [AVISO-LEGAL.md](AVISO-LEGAL.md).
