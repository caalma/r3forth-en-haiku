# Archivos que difieren de los repositorios oficiales

## r3evm

Aquí solo se preserva lo mínimo para compilar y hacer un test básico.

Propio para Haiku. Coincide con el nombre para la versión de linux, debería renombrarse a `Makefile.haiku`, por comodidad actualmente se preserva `Makefile`.

    ./r3evm/Makefile


Los `.cpp` agregan detección de sistema operativo mediante `__HAIKU__`, y agregan token `|HAI|`

    ./r3evm/r3d.cpp
    ./r3evm/r3.cpp

Los archivos de la carpeta `r3evm/r3/` son copias de los de `r3/r3/`, no son los originales del repositorio r3evm oficial.

    ./r3evm/r3/lib/console.r3
    ./r3evm/r3/lib/core.r3
    ./r3evm/r3/lib/math.r3
    ./r3evm/r3/lib/mem.r3
    ./r3evm/r3/lib/parse.r3
    ./r3evm/r3/lib/posix/hai-term.r3
    ./r3evm/r3/lib/posix/lin-term.r3
    ./r3evm/r3/lib/posix/posix.r3
    ./r3evm/r3/lib/str.r3

## r3

**Archivos modificados**

Para dar soporte en Haiku:

    ./r3/r3/lib/posix/hai-term.r3
    ./r3/r3/repl/replgen.r3
    ./r3/r3/d4/r3comp4.r3
    ./r3/r3/d4/r3ide.r3
    ./r3/r3/d4/r3token.r3
    ./r3/r3/lib/console.r3
    ./r3/r3/lib/core.r3

Por ajustes de nombres de archivos debido a case-sensitive:

    ./r3/r3/audio/piano.r3
    ./r3/r3/games/solitaire.r3
    ./r3/r3/opengl/base/08-fullshadeobj.r3
    ./r3/r3/opengl/base/13-text ttf.r3

Ajustes que evitan evitan bloqueo al salir y falta de salida de audio (generalmente cuando es sintetizado) :

    ./r3/r3/audio/bytebeat.r3
    ./r3/r3/audio/fxdemo.r3
    ./r3/r3/audio/sfxdemo.r3
    ./r3/r3/audio/sfxtest.r3
    ./r3/r3/audio/smtest.r3
    ./r3/r3/audio/supermix.r3

Ajuste para la compilación nativa:

    ./r3/r3/d4/r3ir.r3

Ajuste para adaptación de funciones no presentes en opengl de Haiku.

    ./r3/r3/lib/sdl2gl.r3


**Archivos nuevos**

Para resolver particularidades de la terminal en Haiku:

    ./r3/r3/lib/posix/hai-term.r3
    ./r3/r3/term/keys.r3

Diagnóstico de uso de recursos de audio:

    ./r3/r3/audio/audiodiag.r3

Diagóstico de libreria gl:

    ./r3/r3/r3dv/gldiag.r3

Propios para compilación nativa en Haiku, y automatización de la compilación desde consola:

    ./r3/asm/r3nasm_haiku.asm
    ./r3/asm/compilehai.sh
    ./r3/compile.sh

Binario precompilado:

    ./r3/r3hai
