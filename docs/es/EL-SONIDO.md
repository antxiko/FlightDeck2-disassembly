# El sonido

Los MP3 salen de ejecutar el cartucho y sintetizar lo que escribe en el chip de sonido: no están grabados de un MSX.

## Las voces

El juego **habla en inglés**. Lleva once grabaciones digitalizadas, de una palabra cada una, y las encadena para hacer frases (`voz`, 0x5C32). Mientras habla, el ordenador se para.

**No las hemos escuchado.** Lo que dicen está deducido de dónde suenan y de los letreros del primer Flight Deck, que decía lo mismo por escrito. Si oyes otra cosa, fíate de tu oído.

| Voz | Diría | |
|---|---|---|
| 0 | target, «blanco» | <audio controls src="../audio/voz_00.mp3"></audio> |
| 1 | flight deck, «cubierta» | <audio controls src="../audio/voz_01.mp3"></audio> |
| 2 | radar | <audio controls src="../audio/voz_02.mp3"></audio> |
| 3 | out, «fuera» | <audio controls src="../audio/voz_03.mp3"></audio> |
| 4 | of, «de» | <audio controls src="../audio/voz_04.mp3"></audio> |
| 5 | range, «alcance» | <audio controls src="../audio/voz_05.mp3"></audio> |
| 6 | plane, «avión» | <audio controls src="../audio/voz_06.mp3"></audio> |
| 7 | circling, «dando vueltas» | <audio controls src="../audio/voz_07.mp3"></audio> |
| 8 | under, «bajo» | <audio controls src="../audio/voz_08.mp3"></audio> |
| 9 | attack, «ataque» | <audio controls src="../audio/voz_09.mp3"></audio> |
| 10 | fuel, «combustible» | <audio controls src="../audio/voz_10.mp3"></audio> |

| Cuándo | Voces | Frase probable |
|---|---|---|
| Al pasar a cada pantalla | 0 / 1 / 2 | Target / Flight deck / Radar |
| El barco se acerca a las islas | 1 8 9 | Flight deck under attack: «atacan la cubierta» |
| Un enemigo dispara | 6 8 9 | Plane under attack: «atacan un avión» |
| Un avión se queda seco | 6 3 4 10 | Plane out of fuel: «avión sin combustible» |
| Un avión llega al borde | 6 4 2 | Plane off radar: «avión fuera del radar» |
| Un avión espera para aterrizar | 6 7 | Plane circling: «avión dando vueltas» |
| El barco llega al borde | 0 3 4 5 | Target out of range: «blanco fuera de alcance» |
| La isla está entera | 9 0 | Attack target: «ataca el blanco» |

## La música

Una sola, en la presentación. Dura dos minutos.

| | |
|---|---|
| La presentación | <audio controls src="../audio/musica_presentacion.mp3"></audio> |

## Los ruidos

| | |
|---|---|
| El motor del camión | <audio controls src="../audio/fx_motor_del_camion.mp3"></audio> |
| La catapulta y el despegue | <audio controls src="../audio/fx_catapulta_y_despegue.mp3"></audio> |
| La caída al despegar | <audio controls src="../audio/fx_caida_al_despegar.mp3"></audio> |
| La aproximación y el frenazo | <audio controls src="../audio/fx_aproximacion_y_frenada.mp3"></audio> |
| Solo el frenazo | <audio controls src="../audio/fx_frenada.mp3"></audio> |
| Otra vuelta | <audio controls src="../audio/fx_otra_vuelta.mp3"></audio> |
| Una explosión | <audio controls src="../audio/fx_explosion.mp3"></audio> |
| La cuenta de puntos | <audio controls src="../audio/fx_pitido_de_la_prima.mp3"></audio> |
| Un cohete | <audio controls src="../audio/fx_cohete.mp3"></audio> |
