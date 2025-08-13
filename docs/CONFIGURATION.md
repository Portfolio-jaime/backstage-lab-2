# Guía de Configuración

Esta guía explica cómo configurar integraciones comunes en Backstage, como GitHub y otros plugins.

## Configuración de la Integración con GitHub

Para que Backstage pueda descubrir componentes en repositorios de GitHub, necesitas configurar un proveedor de integración.

### Pasos:

1.  **Crear una GitHub App o un Personal Access Token (PAT).**
    Se recomienda usar una GitHub App para organizaciones. Para un uso personal, un PAT es más sencillo.

    -   **Para crear un PAT:**
        -   Ve a `Settings > Developer settings > Personal access tokens` en GitHub.
        -   Genera un nuevo token con el scope `repo`.
        -   Copia el token. **Lo necesitarás en el siguiente paso.**

2.  **Añadir la configuración a `app-config.local.yaml`**
    Dentro de tu aplicación Backstage (ej. `backstage/app-config.local.yaml`), añade la siguiente sección. **No guardes secretos en `app-config.yaml`**.

    ```yaml
    integrations:
      github:
        - host: github.com
          token: ${GITHUB_TOKEN} # Se lee de una variable de entorno

    # También necesitas configurar el proveedor del catálogo
    catalog:
      providers:
        github:
          # El provider de tu organización
          my-org-provider:
            organization: 'tu-organizacion' # Reemplaza con tu usuario u org de GitHub
            catalogPath: '/catalog-info.yaml'
            schedule:
              frequency: { minutes: 30 }
              timeout: { minutes: 3 }
    ```

3.  **Establecer la variable de entorno.**
    Para que Backstage pueda leer el token, debes exponerlo como una variable de entorno. En nuestro entorno Docker, puedes añadirlo al servicio `backstage-dev` en `docker-compose.yml`:

    ```yaml
    # En .devcontainer/docker-compose.yml
    services:
      backstage-dev:
        # ...
        environment:
          - GITHUB_TOKEN=tu-token-de-github-aqui # Pega tu token
          # ...
    ```

4.  **Reinicia Backstage.**
    Si Backstage estaba en ejecución, detenlo (`Ctrl+C`) y vuelve a iniciarlo (`make dev`) para que los cambios surtan efecto.

## Añadir Nuevos Plugins

Para añadir un nuevo plugin, sigue la documentación oficial del plugin que deseas instalar. Generalmente, el proceso es:

1.  **Añadir el paquete del plugin al `package.json` del frontend:**
    ```bash
    # Desde el directorio raíz de la app (ej. /workspace/backstage)
    yarn add --cwd packages/app <nombre-del-paquete-del-plugin>
    ```

2.  **Integrar el plugin en el frontend:**
    Edita `packages/app/src/App.tsx` para añadir la página del plugin a una ruta.

3.  **Añadir el paquete del backend (si existe):**
    ```bash
    yarn add --cwd packages/backend <nombre-del-paquete-del-backend>
    ```

4.  **Integrar el plugin en el backend:**
    Edita `packages/backend/src/index.ts` para inicializar el router del plugin.

5.  **Añadir configuración (si es necesario):**
    Añade la configuración requerida por el plugin en `app-config.yaml`.
