# Automatización de Pruebas - Examen Final

Proyecto desarrollado para el Examen Final de la asignatura Automatización de Pruebas de IPLACEX.

## 1. Descripción del proyecto

Sistema básico de gestión de inventario desarrollado en Java 17 y Maven.

Permite registrar entradas y salidas de productos, actualizar existencias y validar operaciones de stock.

El proyecto incorpora pruebas automatizadas, integración continua y un pipeline de despliegue con recuperación mediante rollback.

## 2. Tecnologías utilizadas

- Java 17
- Apache Maven 3.9.9
- JUnit 5
- Git y GitHub
- GitHub Actions
- Bash

## 3. Estrategia de pruebas

Se implementaron tres niveles de pruebas:

### Pruebas unitarias

Validan las operaciones de la clase `Producto`, incluyendo:

- Agregar stock.
- Retirar stock.
- Rechazar operaciones con cantidades inválidas.

### Pruebas de integración

Comprueban la interacción entre `InventarioService` y `Producto`, verificando entradas, salidas y control de existencias.

### Pruebas de aceptación

Validan un escenario de negocio que contempla la recepción y salida de productos, comprobando el stock final esperado.

## 4. Ejecución de pruebas

Desde la raíz del proyecto:

**Pruebas unitarias:**

```bash
mvn test
```

**Pruebas de integración:**

```bash
mvn -Dtest=InventarioServiceIT test
```

**Pruebas de aceptación:**

```bash
mvn -Dtest=InventarioAceptacionTest test
```

## 5. Integración continua (CI)

El archivo `.github/workflows/ci.yml` configura GitHub Actions para ejecutar automáticamente:

1. Compilación del proyecto.
2. Pruebas unitarias.
3. Pruebas de integración.

Se activa mediante push o Pull Request hacia `develop` y `main`.

## 6. Pipeline de despliegue (CD)

El archivo `.github/workflows/deploy.yml` implementa:

1. Compilación y empaquetado.
2. Ejecución de pruebas de aceptación.
3. Preparación de versiones.
4. Despliegue en staging.
5. Verificación de la aplicación.
6. Simulación controlada de fallo.
7. Rollback automático y verificación de recuperación.

El entorno staging se crea dentro del runner de GitHub Actions y no corresponde a un servidor permanente.

El pipeline puede ejecutarse manualmente desde GitHub Actions o automáticamente mediante push a `develop`.

## 7. Estrategia de rollback

Se utiliza un mecanismo de recuperación mediante respaldo de la versión estable.

El script `rollback.sh` restaura el artefacto anterior cuando se detecta un fallo controlado durante la validación del despliegue.

Se comprobó la recuperación desde una versión 2 de prueba hacia la versión 1 estable.

## 8. Estrategia de versionado

Se utiliza un flujo de trabajo basado en GitFlow:

- `main`: versión principal.
- `develop`: integración de funcionalidades.
- `feature/*`: desarrollo independiente.

Los cambios se registran mediante Conventional Commits y se integran utilizando Pull Requests.

## 9. Evidencias

### Pruebas automatizadas

Ejecución exitosa de las pruebas unitarias y de integración mediante JUnit 5.

![Pruebas automatizadas](docs/evidencias/pruebas-automatizadas.png)

### Pipeline de integración continua (CI)

Ejecución exitosa del pipeline de compilación y pruebas automatizadas en GitHub Actions.

![Pipeline CI](docs/evidencias/pipeline-ci.png)

### Pipeline de despliegue y rollback (CD)

Despliegue de la versión 2 en staging y recuperación automática de la versión 1 mediante rollback.

![Despliegue y rollback](docs/evidencias/pipeline-deploy-rollback.png)

## 10. Repositorio

https://github.com/FabiolaAcost/automatizacion-final