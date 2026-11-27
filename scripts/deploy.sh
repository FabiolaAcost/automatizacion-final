#!/bin/bash
set -e

echo "Iniciando despliegue en staging..."

mkdir -p staging

cp target/automatizacion-final-1.0-SNAPSHOT.jar staging/

echo "Artefacto desplegado correctamente."
ls -l staging/
#!/bin/bash
set -e

echo "Iniciando despliegue en staging..."

mkdir -p staging

cp target/automatizacion-final-1.0-SNAPSHOT.jar staging/

echo "Artefacto desplegado correctamente."
ls -l staging/