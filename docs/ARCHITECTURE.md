# Arquitectura del Proyecto

Este documento describe la arquitectura de alto nivel de la solución Backstage Lab.

## Componentes Principales

La solución consta de los siguientes componentes principales:

1.  **Entorno de Desarrollo (Dev Container)**: Un entorno de desarrollo autocontenido basado en Docker que encapsula todas las dependencias necesarias. Se define mediante `devcontainer.json`, `Dockerfile` y `docker-compose.yml`.
2.  **Aplicación Backstage**: La aplicación central de Backstage, que se ejecuta dentro del dev container. Incluye un backend (Node.js) y un frontend (React).
3.  **Base de Datos PostgreSQL**: Una base de datos PostgreSQL que proporciona persistencia para los datos de Backstage (por ejemplo, el catálogo de software). Se ejecuta como un servicio separado en Docker Compose.
4.  **Makefile**: Un archivo de automatización para simplificar tareas comunes como iniciar el entorno, ejecutar la aplicación y gestionar la base de datos.

## Diagrama de Arquitectura

A continuación se muestra un diagrama que ilustra cómo interactúan los componentes:

```mermaid
graph TD
    subgraph "Máquina Local del Desarrollador"
        A[VS Code con Extensión Dev Containers]
    end

    subgraph "Entorno Docker"
        direction LR
        subgraph "Dev Container (Servicio: backstage-dev)"
            B[Código Fuente de Backstage]
            C[Backend (Puerto 7007)]
            D[Frontend (Puerto 3000)]
        end

        subgraph "Servicio de Base de Datos"
            E[PostgreSQL (Puerto 5432)]
            F[Volumen de Datos]
        end
    end

    A -- Controla --> B
    B -- Montado como volumen en --> A
    C -- Se conecta a --> E
    D -- Habla con --> C
    E -- Persiste datos en --> F

    style E fill:#f9f,stroke:#333,stroke-width:2px
```

## Flujo de Trabajo del Desarrollador

1.  El desarrollador clona el repositorio.
2.  Abre el directorio del proyecto en VS Code.
3.  VS Code detecta la configuración del `.devcontainer` y ofrece reabrir el proyecto dentro del contenedor.
4.  Una vez dentro del contenedor, el desarrollador utiliza los comandos del `Makefile` (ej. `make dev`) para iniciar la aplicación Backstage.
5.  El código fuente se edita localmente en VS Code, pero se ejecuta dentro del contenedor, con acceso a la base de datos y otras dependencias.
