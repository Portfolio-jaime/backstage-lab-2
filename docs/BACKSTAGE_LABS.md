# Laboratorios de Backstage

Este documento contiene una serie de laboratorios para aprender a utilizar y personalizar Backstage.

---

## Laboratorio 1: Crear un Nuevo Componente de Software en el Catálogo

**Objetivo:** Aprender a registrar un nuevo componente de software existente en el catálogo de Backstage.

### Pasos:

1.  **Asegúrate de que Backstage esté en ejecución.**
    Si no lo está, ejecuta `make dev` desde la terminal del dev container.

2.  **Crea un archivo `catalog-info.yaml` para tu repositorio.**
    En la raíz de un repositorio de código existente (o uno nuevo), crea un archivo llamado `catalog-info.yaml` con el siguiente contenido:

    ```yaml
    apiVersion: backstage.io/v1alpha1
    kind: Component
    metadata:
      name: mi-componente-ejemplo
      description: Un componente de software de ejemplo
      annotations:
        github.com/project-slug: 'tu-usuario/tu-repositorio' # Reemplaza con tu repo
    spec:
      type: service
      lifecycle: experimental
      owner: user:default/guest
    ```

3.  **Registra el componente en Backstage.**
    -   Abre Backstage en tu navegador (`http://localhost:3000`).
    -   Ve a la página `Create` y haz clic en `Register Existing Component`.
    -   En el campo `Repository URL`, introduce la URL completa al archivo `catalog-info.yaml` en tu repositorio de GitHub (ej. `https://github.com/tu-usuario/tu-repositorio/blob/main/catalog-info.yaml`).
    -   Haz clic en `Analyze` y luego en `Import`.

4.  **Verifica el componente.**
    -   Una vez importado, serás redirigido a la página del catálogo de tu nuevo componente.
    -   ¡Explora la información y las pestañas disponibles!

---

## Laboratorio 2: Crear un Template de Software (Avanzado)

**Objetivo:** Crear una plantilla de software que permita a otros equipos crear nuevos proyectos estandarizados desde Backstage.

*Este es un ejercicio más avanzado. Consulta la [documentación oficial de Backstage sobre Software Templates](https://backstage.io/docs/features/software-templates/) para obtener una guía detallada.*

---
