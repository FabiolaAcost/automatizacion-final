#!/bin/bash
set -e

JAR="automatizacion-final-1.0-SNAPSHOT.jar"

echo "Preparando version estable en staging..."

mkdir -p staging/backup

cp "target/$JAR" "staging/$JAR"
cp "target/$JAR" "staging/backup/$JAR"

echo "Version estable respaldada correctamente."

java -cp "staging/$JAR" cl.iplacex.App