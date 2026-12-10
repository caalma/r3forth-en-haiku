#!/usr/bin/env bash

set -euo pipefail

uso() {
    printf 'Uso: %s [--preserve-temp] archivo.r3\n' "${0##*/}"
}

# --- Parseo de argumentos
preserve_temp=0
programa=""

for arg in "$@"; do
    case "$arg" in
        --preserve-temp)
            preserve_temp=1
            ;;
        -h|--help)
            uso
            exit 0
            ;;
        -*)
            printf 'Error: opción desconocida: %s\n' "$arg" >&2
            uso >&2
            exit 1
            ;;
        *)
            if [ -n "$programa" ]; then
                printf 'Error: se esperaba un solo archivo.\n' >&2
                uso >&2
                exit 1
            fi
            programa="$arg"
            ;;
    esac
done

# --- Validaciones
if [ -z "$programa" ]; then
    printf 'Error: falta la ruta al programa.\n' >&2
    uso >&2
    exit 1
fi

if [ ! -f "$programa" ]; then
    printf 'Error: el archivo "%s" no existe o no es un archivo regular.\n' "$programa" >&2
    exit 1
fi

if [ ! -d mem ] || [ ! -d asm ]; then
    printf 'Error: faltan los directorios mem/ y asm/ (ejecutar desde el directorio del proyecto).\n' >&2
    exit 1
fi

for req in r3/d4/r3plain.r3 r3/d4/r3comp4.r3; do
    if [ ! -f "$req" ]; then
        printf 'Error: no se encontro %s\n' "$req" >&2
        exit 1
    fi
done

if ! command -v r3hai >/dev/null 2>&1; then
    printf 'Error: r3hai no está en el PATH.\n' >&2
    exit 1
fi

# --- Compilación
# Asignar programa
printf '%s' "$programa" > mem/menu.mem

# Convertir a assembler
r3hai r3/d4/r3plain.r3

# Generar binario
rm -f -- r3forth  # para no reutilizar un binario viejo
r3hai r3/d4/r3comp4.r3

if [ ! -f r3forth ]; then
    printf 'Error: la compilación no genero r3forth.\n' >&2
    exit 1
fi

# Renombrar al nombre del programa
destino="$(basename -- "$programa" .r3)"
if [ "$destino" != "r3forth" ]; then
    if [ -d "$destino" ]; then
        destino="${destino}_"
    fi
    mv -- r3forth "$destino"
fi

# Limpieza de temporales de compilación
if [ "$preserve_temp" -eq 0 ]; then
    rm -f -- asm/{code_pic.asm,set.asm,code.asm,data.asm,r3nasmhai.o}
    rm -f -- mem/{menu.mem,plain.r3}
else
    printf 'Temporales preservados en asm/ y mem/.\n'
fi

printf '\nBinario generado: %s\n' "$destino"
