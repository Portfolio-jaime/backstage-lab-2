
# Backstage Lab - Proyecto

Bienvenido al proyecto Backstage Lab. Este README contiene guía de uso, estructura, troubleshooting y notas importantes para desarrollo y despliegue.

## Guía rápida

Para iniciar el proyecto:

```bash
cd backstage
yarn install
yarn start
```

## Estructura del proyecto

```text
backstage/
├── app-config.yaml
├── app-config.local.yaml
├── app-config.production.yaml
├── backstage.json
├── catalog-info.yaml
├── package.json
├── README.md
├── tsconfig.json
├── packages/
│   ├── app/           # Frontend
│   │   ├── package.json
│   │   ├── public/
│   │   └── src/
│   └── backend/       # Backend
│       ├── package.json
│       └── src/
├── plugins/           # Plugins personalizados
├── examples/          # Ejemplos de entidades y templates
└── dist-types/        # Tipos generados
```

## Diagrama de carpetas

```mermaid
graph TD;
	 backstage-->packages;
	 backstage-->plugins;
	 backstage-->examples;
	 packages-->app;
	 packages-->backend;
	 app-->public;
	 app-->src;
	 backend-->src;
```

## Troubleshooting

### Problema: No se puede acceder al frontend desde el host

Al ejecutar Backstage en un devcontainer/Docker, el frontend (`localhost:3000`) no era accesible desde el navegador del host. El backend (`7007`) sí respondía, pero el frontend mostraba "Connection reset by peer" o "Connection refused".

#### Solución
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

### Nota sobre autenticación guest

Si al abrir Backstage ves el mensaje:

> You are currently using the legacy guest token, but you have the new guest backend module installed. Do you want to use the new module?

Solo haz clic en "Yes" o "Aceptar". Esto migrará el sistema de autenticación guest al nuevo módulo recomendado por Backstage. No afecta el funcionamiento normal y es seguro aceptar la migración.

## Referencias
- [Backstage Docs](https://backstage.io/docs)
- [DevContainers](https://containers.dev/)
