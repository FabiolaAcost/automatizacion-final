#!/bin/bash
set -e

JAR="automatizacion-final-1.0-SNAPSHOT.jar"
APP="src/main/java/cl/iplacex/App.java"
TEMP=$(mktemp)

cp "$APP" "$TEMP"
trap 'cp "$TEMP" "$APP"; rm -f "$TEMP"' EXIT

echo "Generando version 2..."

sed -i 's/Inventario iniciado correctamente/Inventario VERSION 2 - Despliegue de prueba/' "$APP"

mvn -q -DskipTests package

mkdir -p staging/nueva-version
cp "target/$JAR" "staging/nueva-version/$JAR"

echo "Version 2 generada correctamente."