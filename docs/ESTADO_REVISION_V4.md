# Estado de revisión V4

## Implementado en esta actualización

- Nuevo proyecto Spring Boot `eureka-server` con `@EnableEurekaServer` y dashboard en el puerto 8761.
- Nuevo proyecto Spring Boot `api-gateway` en el puerto 8080.
- `backend` y `servicio-clima` incorporan Eureka Client y se registran en el servidor.
- Gateway enruta `/api/**` al servicio `louaraya-backend` y `/clima/**` a `louaraya-servicio-clima` mediante `lb://`.
- Docker Compose levanta PostgreSQL, Eureka, backend, clima y Gateway.
- Android conserva la URL base del emulador `http://10.0.2.2:8080/`, ahora destinada al Gateway.

## Límites que siguen pendientes

- El backend de tienda sigue siendo una aplicación modular única. Autenticación, productos, favoritos, solicitudes, mensajes, promociones, ferias y administración no se han extraído como servicios desplegables independientes.
- No se ha ejecutado Docker Compose ni se ha comprobado en vivo el registro de instancias ni las rutas del Gateway en este entorno.
- No se ejecutó Gradle: se requiere un equipo con JDK 17 y acceso a Maven Central/Gradle Plugin Portal.
- La cantidad de anotaciones `@Test` en el código fuente no demuestra que pasen las pruebas ni acredita cobertura. El 80% permanece sin certificar hasta generar y revisar el informe JaCoCo real.
- No se genera ni se incluye una firma privada. El equipo debe crear/conservar su JKS y generar el APK Release localmente; después debe verificarlo con `apksigner`.
- Las pruebas instrumentadas requieren emulador o dispositivo Android conectado.

## Verificación estática realizada

- Sintaxis YAML parseada correctamente para Compose y las configuraciones de los cinco servicios.
- Se comprobó la presencia de Eureka Server, Eureka Client y rutas `lb://` en los archivos de configuración.
- La compilación, las pruebas automatizadas, la cobertura y la ejecución en dispositivo no se declaran como aprobadas.
