#!/bin/bash
set -e

JAR="automatizacion-final-1.0-SNAPSHOT.jar"

echo "Iniciando rollback..."

if [ ! -f "staging/backup/$JAR" ]; then
    echo "ERROR: No existe una version anterior para restaurar."
    exit 1
fi

cp "staging/backup/$JAR" "staging/$JAR"

echo "Rollback ejecutado correctamente."
java -cp "staging/$JAR" cl.iplacex.App