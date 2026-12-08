# Levantar backend con Docker (Windows)

1. Abre esta carpeta `backend` en el Explorador.
2. Ejecuta `LEVANTAR_BACKEND_RAPIDO.bat`.
3. Espera a que termine la compilación y revisa que los servicios aparezcan como `Up` en `docker compose ps`.

La primera compilación todavía necesita descargar dependencias de Maven Central y puede tardar según tu conexión. Los Dockerfiles ahora usan una caché persistente de Gradle compartida y bloqueada para reutilizar esas descargas en las siguientes compilaciones. También se compila un servicio a la vez para evitar saturar la conexión y la memoria del equipo.

Para iniciar después de haber construido las imágenes, desde esta carpeta basta con:

```bat
docker compose up -d
docker compose ps
```

Para detener los servicios:

```bat
docker compose down
```

**Importante:** el build de Docker excluye las pruebas (`-x test`) para no alargar el arranque. Ejecuta las pruebas por separado antes de entregar el proyecto. La optimización de caché no sustituye la validación de compilación y ejecución en el equipo destino.
