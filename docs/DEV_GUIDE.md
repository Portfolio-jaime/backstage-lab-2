# Guía de Desarrollo

Esta guía explica cómo configurar y ejecutar el entorno de desarrollo para Backstage.

## Prerrequisitos

-   Docker Desktop
-   Visual Studio Code
-   La extensión [Dev Containers](https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers) de VS Code.

## 1. Iniciar el Entorno de Desarrollo

1.  Abre el directorio `backstage-lab-2` en VS Code.
2.  Aparecerá una notificación en la esquina inferior derecha preguntando si deseas "Reopen in Container". Haz clic en ella.
3.  VS Code construirá y iniciará los contenedores definidos en `docker-compose.yml`. Este proceso puede tardar varios minutos la primera vez.
4.  Una vez finalizado, estarás dentro del dev container, con el código fuente montado en `/workspace`.

## 2. Crear la Aplicación Backstage

Si es la primera vez que configuras el entorno, necesitas crear la aplicación Backstage.

1.  Abre una nueva terminal en VS Code (`Terminal > New Terminal`).
2.  Ejecuta el siguiente comando:
    ```sh
    npx @backstage/create-app
    ```
3.  Cuando te pregunte por el nombre de la aplicación, puedes escribir `backstage`.
4.  Esto creará un nuevo directorio `backstage/` con la aplicación.

## 3. Uso del Makefile

El `Makefile` proporciona comandos para simplificar las tareas más comunes. Debes ejecutarlos desde la terminal del dev container en VS Code.

**Comandos Principales:**

-   `make install`
    Instala todas las dependencias del proyecto Backstage. Ejecútalo después de crear la aplicación.

-   `make dev`
    Inicia el backend y el frontend de Backstage en modo de desarrollo. La aplicación estará disponible en `http://localhost:3000`.

-   `make up`
    Inicia los servicios de Docker Compose en segundo plano (si los detuviste).

-   `make down`
    Detiene y elimina los contenedores de Docker Compose.

-   `make logs`
    Muestra los logs en tiempo real de los servicios del contenedor.

-   `make shell`
    Abre una sesión de shell (`bash`) dentro del contenedor `backstage-dev`.

-   `make help`
    Muestra una lista de todos los comandos disponibles en el `Makefile`.

### Flujo de Trabajo Típico

1.  `make install` (solo la primera vez o al cambiar dependencias).
2.  `make dev` (para empezar a desarrollar).
3.  Edita el código en VS Code.
4.  Observa los cambios reflejados en tu navegador.
