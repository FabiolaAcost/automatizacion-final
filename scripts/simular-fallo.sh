#!/bin/bash
set -e

JAR="staging/automatizacion-final-1.0-SNAPSHOT.jar"

echo "Verificando version desplegada..."

SALIDA=$(java -cp "$JAR" cl.iplacex.App)
echo "$SALIDA"

if [[ "$SALIDA" != *"Inventario VERSION 2"* ]]; then
    echo "ERROR: No se desplego la version 2."
    exit 1
fi

echo "Simulando fallo controlado para probar rollback..."
exit 1