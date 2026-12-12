# R3forth en HAIKU

Esta es una versión **alternativa** y **provisional** de R3forth para usarse en el sistema operativo HAIKU. Se han quitado de esta versión archivos necesarios para otros sistemas operativos.

El software R3forth y la máquina virtual (r3evm) son creación (Pablo Hugo Reda) y sus repositorios oficiales son:
+ https://github.com/phreda4/r3
+ https://github.com/phreda4/r3evm

# Requisitos
```bash
pkgman install sdl2_image sdl2_ttf sdl2_mixer sdl2_gfx nasm -y
```
# Modo de uso

La máquina virtual de r3forth y el debug se compilan desde la carpeta `r3evm` utilizando `make` y `make debug`.

Las aplicaciones programadas con R3forth actualmente deben invocarse desde la carpeta `r3` con `r3hai` y la el path al archivo r3. Por ejemplo: `r3hai r3/term/torus.r3`.

También pueden compilarse utilizando el script `compile.sh`. Por ejemplo: `compile.sh r3/demo/lorenz3d.r3`.

---

# Lo que si funciona
+ Casi todos los programas de terminal.
+ Casi todos los programas SDL2.
+ Casi todos los de OpenGl.
+ Compilación nativa con Nasm.
+ Lectura de lista de archivos del sistema.
+ main.r3
+ Animaciones.
+ Programs de r3dv. Aunque muy lentos porque una funciones OpenGL deben recrearse.
+ Síntesis de sonido.

# Lo que aún no funciona
+ Integrarción completa con OpenGL nativo.
+ Existen unos warnings en la compilación de r3.cpp y de r3d.cpp
+ r3haid - compila pero falla en la ejecución.

# Pendientes
+ Hacer una lista completa y detallada del software funcional.
+ Arreglar las partes que no funcionan.
