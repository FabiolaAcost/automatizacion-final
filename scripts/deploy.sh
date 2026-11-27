#!/bin/bash
set -e

JAR="automatizacion-final-1.0-SNAPSHOT.jar"

echo "Iniciando despliegue en staging..."

mkdir -p staging/backup

# Respaldar la version actual antes del despliegue
if [ -f "staging/$JAR" ]; then
    cp "staging/$JAR" "staging/backup/$JAR"
    echo "Version anterior respaldada."
fi

# Desplegar la nueva version
cp "target/$JAR" "staging/$JAR"

echo "Artefacto desplegado correctamente."
ls -l staging/