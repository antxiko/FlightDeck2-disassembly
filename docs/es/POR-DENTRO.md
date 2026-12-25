# Por dentro

## Rehacer la ROM

La imagen no se distribuye. Con la tuya en la raíz como `flightdeck2.rom` (65.536 bytes, sha1 `3eee7c72362522c27866d4367a8cf1e22932db32`):

    make comprueba    # el sha256 del volcado
    make              # el listado, el reensamblado byte a byte y las comprobaciones
    make test         # las pruebas (las del juego necesitan gcc y una BIOS de MSX)
    make web          # las páginas, con Jekyll

## Las cifras

| | |
|---|---|
| bytes | 65.536 |
| de ellos, código | 18.404 |
| y datos, con nombre | 47.132 |
| bytes sin identificar | 0 |
| instrucciones | 9.358 |
| instrucciones comentadas | 4.775 (51,0 %) |
| rutinas y etiquetas | 944 |

Menos de la mitad de los comentarios, unos 1.950, están escritos a mano. Los demás los pone un programa nuestro, que dice qué variable o rutina toca cada instrucción.

**159.423 pantallas** de la partida entera, pintadas desde la ROM y comparadas con el cartucho ejecutado: 0 bytes distintos. Todo está medido en nuestro emulador, a 60 Hz, no en un MSX.

## Cómo cabe

El cartucho ocupa los 64 KB que el procesador puede ver, así que no puede estar a la vista entero: taparía la BIOS y la RAM.

- **0x4000 a 0xBFFF**: siempre puesto. El programa, el fondo y los dibujos.
- **0xC000 a 0xF2FF**: al arrancar se copia entero a la RAM, a la misma dirección. Son a la vez programa, tablas y variables.
- **0x0000 a 0x3FFF**: mapas, cuadros y voces. Se pone un momento, se lee y vuelve la BIOS.

## Las voces, a mano

El MSX no tiene cómo reproducir una grabación. El programa sube y baja el volumen de un canal a mano, y cada byte dice cuánto dura cada tramo, en pasos de 14 microsegundos.

## La memoria

| | |
|---|---|
| 0x5C32 | la voz |
| 0x4B45 | el reloj, en la interrupción |
| 0x6858 | el caza enemigo |
| 0x7175 | el despegue |
| 0x78A1 | el aterrizaje |
