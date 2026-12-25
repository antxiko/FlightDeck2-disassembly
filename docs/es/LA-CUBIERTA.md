# La cubierta y el mar

![la cubierta](../imagenes/gif_cubierta.gif)

Llevas **un camión** que engancha los aviones y los arrastra (`conduce`, 0x4BAF).

- **Ascensor de la izquierda**: ponte encima y aprieta. Sube el primero de la cola. Apártate para que acabe de subir y ya va enganchado.
- **Plazas 1, 2 y 3**: para dejar aviones. En cubierta no caben más de tres.
- **Ascensor de la derecha**: lo baja y va al final de la cola.
- **La catapulta**, a la derecha: lo lanza.

## El taller

Al empezar solo están listos los aviones **1, 2 y 3**. Los demás salen en rojo en la cola y van quedando listos poco a poco. Un avión que aterriza también necesita reparación, y **solo se repara abajo**.

## No choques

Con el camión solo, si rozas un avión aparcado lo destrozas. Con un avión a remolque, se pierden los dos.

![el camión contra un avión](../imagenes/gif_choque_camion.gif)

![un avión contra otro](../imagenes/gif_choque_aviones.gif)

## El barco

Sale de una esquina del mar, al azar. Las islas están siempre en el mismo sitio, en el centro. Cuanto más corre el barco, antes gira. Si toca el borde del mapa se para en seco:

![el borde del mapa](../imagenes/gif_borde.gif)

**Las islas están defendidas.** Si te acercas demasiado te disparan misiles, hasta tres a la vez y cada vez más seguidos. No hay con qué pararlos: aléjate. Cada uno hace 2 puntos de daño, y destroza el avión que tenga cerca en cubierta. Con **32 puntos** el barco se hunde.

![un misil en la cubierta](../imagenes/gif_misil_y_aparcados.gif)

## El viento y el tiempo

El viento empuja al despegar y al aterrizar, y cambia más a menudo cada hora que pasa. En WEATHER sale el tiempo de cada hora:

![el tiempo de cada hora](../imagenes/tiempo_por_hora.png)
