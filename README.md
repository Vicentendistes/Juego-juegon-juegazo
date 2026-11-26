# Juegazo

***
Juego creado en el Taller de Diseño y Desarrollo de Videojuegos de la Universidad de Chile.

## Prueba de escritorio en Godot 4

La rama `codex/juegazo-godot4` conserva la adaptación local y la completa para Godot 4.7.2 con Compatibility. El preset **Windows Desktop** genera `.builds/Juegazo-Godot4.exe` con los recursos incorporados.

Se migraron las baldosas colocadas y sus colisiones al formato de Godot 4. Los niveles 1 y 3 arrastraban referencias a una baldosa ausente también en la versión publicada de Godot 3.5.1. Se omitieron esas celdas inválidas. Las reglas de pintura de los autotiles quedan pendientes si se vuelven a editar los niveles.

Se verificaron el menú, el tutorial, el salto, la atracción, la pausa, el avance de nivel y el guardado en un archivo de prueba.
