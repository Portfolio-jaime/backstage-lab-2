# Nota sobre autenticación guest

Si al abrir Backstage ves el mensaje:

> You are currently using the legacy guest token, but you have the new guest backend module installed. Do you want to use the new module?

Solo haz clic en "Yes" o "Aceptar". Esto migrará el sistema de autenticación guest al nuevo módulo recomendado por Backstage. No afecta el funcionamiento normal y es seguro aceptar la migración.

# Backstage DevContainer - Troubleshooting y Notas

## Problema: No se puede acceder al frontend desde el host

Al ejecutar Backstage en un devcontainer/Docker, el frontend (`localhost:3000`) no era accesible desde el navegador del host. El backend (`7007`) sí respondía, pero el frontend mostraba "Connection reset by peer" o "Connection refused".

### Solución
1. Modifica el script de inicio en `backstage/packages/app/package.json`:
   ```json
   "start": "cross-env HOST=0.0.0.0 backstage-cli package start"
   ```
2. Actualiza la configuración en `backstage/app-config.yaml`:
   ```yaml
   app:
     baseUrl: http://0.0.0.0:3000
   ```
3. Reconstruye el devcontainer y reinicia los servicios.
4. Verifica el acceso desde el host:
   ```bash
   curl -I http://localhost:3000
   ```

---

## Nota: Mensaje de migración del módulo guest

Si ves el mensaje:
> You are currently using the legacy guest token, but you have the new guest backend module installed. Do you want to use the new module?

Solo haz clic en "Yes" o "Aceptar". Esto migrará el sistema de autenticación guest al nuevo módulo recomendado por Backstage.

---

## Referencias
- [Backstage Docs](https://backstage.io/docs)
- [DevContainers](https://containers.dev/)

