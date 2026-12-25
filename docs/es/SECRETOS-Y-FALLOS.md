# Secretos y fallos

## La trampa de la pausa

![la trampa](../imagenes/gif_trampa.gif)

Para el juego con **P** y aprieta **K, L, M y N a la vez**, y nada más (`trampa`, 0x437F). La antena se pone roja. Al seguir, **los disparos del caza enemigo ya no derriban aviones**.

No protege de los misiles contra el barco ni de estrellarse. Si vuelves a parar el juego, se pierde y hay que repetirla. **Solo está en la versión japonesa**: la europea no la tiene.

## El rótulo escondido

Al principio del cartucho, donde nadie lo ve:

    Flight Deck II, Japanese ROM version
    (C) Copyright The Bytebusters
    and Aackosoft International b.v.
    The Netherlands
    Written by Ben Kokx
    ROM version release 1.01, 5th november 1986

En castellano: «Flight Deck II, versión japonesa en ROM. (C) The Bytebusters y Aackosoft International b.v., Países Bajos. Escrito por Ben Kokx. Versión 1.01, 5 de noviembre de 1986».

## Siempre las mismas dos islas

El mapa se elige sumando 1 o 2 al anterior, y al encender el anterior es el 0. Así que la primera partida es siempre en el **1** o en el **2**.

## La partida que no se puede ganar

Se pierde si caen los dos bombarderos, o si has tirado las cuatro bombas. Pero si uno **cae con las suyas puestas** y el otro ya ha gastado las que tenía, no te quedan bombas y el juego no se entera: sigue hasta las doce. Lo hemos comprobado cambiando la memoria.

## A las diez sale el sol

El tiempo empeora de hora en hora, pero solo se mira la última cifra. A las 10 vuelve a hacer el de las 0, y a las 11 el de la 1.

## Restos

- Al ir a las islas, carga una pantalla desde una dirección equivocada: lo que hay ahí son los colores de la foto del explorador. No se ve, porque enseguida la tapa la buena.
- En el despegue prepara unos números que nunca llega a pintar.
- Trece trozos de programa a los que no llega nadie.
- 768 bytes de una pantalla que no lee nadie.
