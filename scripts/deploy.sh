#!/bin/bash
set -e

JAR="automatizacion-final-1.0-SNAPSHOT.jar"

echo "Iniciando despliegue en staging..."

mkdir -p staging/backup

# Respaldar la version activa
if [ -f "staging/$JAR" ]; then
    cp "staging/$JAR" "staging/backup/$JAR"
    echo "Version anterior respaldada."
fi

# Desplegar la version 2
cp "staging/nueva-version/$JAR" "staging/$JAR"

echo "Nueva version desplegada correctamente."
java -cp "staging/$JAR" cl.iplacex.App