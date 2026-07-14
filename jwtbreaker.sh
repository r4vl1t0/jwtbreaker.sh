#!/bin/bash
#
# crack_jwt.sh - Automatiza el crackeo de un JWT con hashcat (modo 13500)
#
# Uso:
#   ./crack_jwt.sh <archivo_jwt|jwt_directo> [wordlist]
#
# El primer argumento puede ser:
#   - la ruta de un archivo que contiene el JWT
#   - el JWT directamente como texto (ej: bash crack_jwt.sh eyJhbGci...)
#
# Si no se especifica wordlist, usa /usr/share/wordlist/rockyou.txt por defecto
#

set -euo pipefail

# ---------- Configuración por defecto ----------
MODE=16500
WORDLIST_DEFAULT="/usr/share/wordlists/rockyou.txt"

# ---------- Validación de argumentos ----------
if [ $# -lt 1 ]; then
    echo "Uso: $0 <archivo_jwt|jwt_directo> [wordlist]"
    exit 1
fi

INPUT="$1"
WORDLIST="${2:-$WORDLIST_DEFAULT}"

# ---------- Detectar si el primer argumento es un archivo o un JWT en texto ----------
if [ -f "$INPUT" ]; then
    JWT_FILE="$INPUT"
    echo "[INFO] Se detectó un archivo: $JWT_FILE"
else
    # No es un archivo -> se asume que es el JWT directamente como texto
    JWT_FILE="$(mktemp /tmp/jwt_XXXXXX.txt)"
    echo -n "$INPUT" > "$JWT_FILE"
    echo "[INFO] Se detectó un JWT como argumento. Se guardó temporalmente en: $JWT_FILE"
    trap 'rm -f "$JWT_FILE"' EXIT
fi

if [ ! -f "$JWT_FILE" ]; then
    echo "[ERROR] No se pudo preparar el archivo JWT."
    exit 1
fi

if [ ! -f "$WORDLIST" ]; then
    echo "[ERROR] La wordlist '$WORDLIST' no existe."
    exit 1
fi

# ---------- Construcción del comando ----------
CMD=(hashcat -m "$MODE" "$JWT_FILE" "$WORDLIST")

# ---------- Mostrar el comando antes de ejecutarlo ----------
echo "=================================================="
echo " Comando a ejecutar:"
echo " ${CMD[*]}"
echo "=================================================="

# ---------- Ejecutar ----------
"${CMD[@]}"

echo "=================================================="
echo " Ejecución finalizada."
echo "=================================================="
