#!/usr/bin/env bash
# Uso: ./diff_ab.sh CARPETA_A CARPETA_B
# Lista archivos de A que faltan en B o cuyo contenido difiere.

set -euo pipefail

if [ "$#" -ne 2 ]; then
    echo "Uso: $0 CARPETA_A CARPETA_B" >&2
    exit 1
fi

A=$(realpath "$1")
B=$(realpath "$2")

cd "$A"
find . -type f -print0 | while IFS= read -r -d '' f; do
    if [ ! -f "$B/$f" ]; then
        printf 'FALTA    %s\n' "${f#./}"
    elif ! cmp -s "$f" "$B/$f"; then
        printf 'DIFIERE  %s\n' "${f#./}"
    fi
done
