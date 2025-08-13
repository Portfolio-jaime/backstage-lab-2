# Conexión a la Base de Datos

Este documento explica cómo conectarse a la base de datos PostgreSQL que utiliza Backstage desde un cliente de base de datos externo (como DBeaver, pgAdmin, o el cliente de línea de comandos `psql`).

Esto es útil para depurar, verificar datos o realizar tareas de mantenimiento.

## Detalles de la Conexión

La base de datos se ejecuta en un contenedor Docker y expone su puerto a tu máquina local.

-   **Host**: `localhost`
-   **Puerto**: `5432`
-   **Usuario**: `backstage`
-   **Contraseña**: `backstage`
-   **Nombre de la Base de Datos**: `backstage_plugin_catalog`

## Conexión usando `psql`

Puedes conectarte usando el cliente de línea de comandos `psql` directamente desde tu máquina local (si lo tienes instalado) o desde el propio dev container.

1.  **Abre una terminal.**
    Puede ser una terminal en tu máquina local o una dentro del dev container (`make shell`).

2.  **Ejecuta el siguiente comando:**

    ```bash
    psql --host=localhost --port=5432 --username=backstage --dbname=backstage_plugin_catalog
    ```

3.  **Introduce la contraseña.**
    Cuando te lo pida, introduce la contraseña: `backstage`.

4.  **¡Listo!**
    Ahora deberías estar en la consola de `psql`, conectado a la base de datos de Backstage.

    Puedes ejecutar comandos SQL, por ejemplo, para listar las tablas:

    ```sql
    \dt
    ```

## Conexión usando un Cliente Gráfico (DBeaver, etc.)

1.  Abre tu cliente de base de datos preferido.
2.  Crea una nueva conexión para PostgreSQL.
3.  Introduce los detalles de conexión mencionados anteriormente en los campos correspondientes.
4.  Guarda la conexión y conéctate. Es posible que necesites aprobar un driver de descarga la primera vez.

Ahora podrás explorar el esquema, las tablas y los datos de tu instancia de Backstage.
