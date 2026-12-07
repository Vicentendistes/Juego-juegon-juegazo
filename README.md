# Juegazo

***
Juego creado en el Taller de Diseño y Desarrollo de Videojuegos de la Universidad de Chile.

## Prueba de escritorio en Godot 4

La rama `juegazo-godot4` conserva la adaptación local y la completa para Godot 4.7.2 con Compatibility. El preset **Windows Desktop** genera `.builds/Juegazo-Godot4.exe` con los recursos incorporados.

Se migraron las baldosas colocadas y sus colisiones al formato de Godot 4. Los niveles 1 y 3 arrastraban referencias a una baldosa ausente también en la versión publicada de Godot 3.5.1. Se omitieron esas celdas inválidas. Las reglas de pintura de los autotiles quedan pendientes si se vuelven a editar los niveles.

Se verificaron el menú, el tutorial, el salto, la atracción, la pausa, el avance de nivel y el guardado en un archivo de prueba.

La revisión de escritorio recupera el origen del parallax de Godot 3 y la alineación de las baldosas grandes del tutorial con sus colisiones. El polvo de los bloques y las ráfagas de muerte y nieve usan partículas de CPU con los parámetros de los efectos originales. Se confirmó que los tres efectos se dibujan en Compatibility.

Se recuperaron la animación de las llamas de los puntos de control, las cuatro baldosas bajo el personaje del menú y el tamaño de la tipografía Pizel del menú y el tutorial. Las partículas visibles de polvo, muerte y nieve tienen un 50 % más de escala para que se distingan mejor.

La segunda capa del tutorial tenía colisiones desplazadas ocho píxeles a la izquierda y arriba. Se centraron esas formas y se compararon ambas capas contra Godot 3.5.1, tanto en su dibujo como con un muestreo de colisiones cada dos píxeles. Se recuperaron los íconos de las casillas de Godot 3, se dio más margen a los botones y se retiró Desbloquear de Ajustes. Las partículas visibles ahora miden entre 3 y 5 píxeles del juego en su tamaño base.

La cámara vuelve a actualizarse en el paso de física, como en Godot 3, con los mismos márgenes y suavizado. Las casillas de ajustes conservan sus iconos y tienen un marco azul. El tamaño base de las partículas visibles se unificó en 2 píxeles del juego.

El preset **Web** exporta a `.builds/web/index.html` con el renderizador Compatibility y sin hilos. Para el portafolio, copia el conjunto de archivos del export a `dist/demos/juegazo/`.

Los muñecos de nieve detectan al jugador en la capa 1 y a los bloques imantados en la capa 2. Godot 3 aceptaba también el cruce en sentido inverso entre la máscara del bloque y la capa del muñeco. En Godot 4 el área debe incluir explícitamente ambas capas en su máscara para registrar el coleccionable.
