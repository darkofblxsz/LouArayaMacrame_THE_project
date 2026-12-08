@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo ================================================
echo   LOU ARAYA MACRAME - CONSTRUIR Y LEVANTAR
echo ================================================
echo.
echo Construyendo servicios en secuencia para evitar
 echo que Gradle descargue dependencias cuatro veces a la vez.
echo La primera compilacion puede tardar; las siguientes
 echo reutilizaran la cache de Gradle.
echo.
docker compose --progress=plain --parallel 1 build
if errorlevel 1 (
  echo.
  echo ERROR: La construccion fallo. Revisa el mensaje anterior.
  pause
  exit /b 1
)
echo.
echo Iniciando contenedores...
docker compose up -d
if errorlevel 1 (
  echo ERROR: No se pudieron iniciar los contenedores.
  pause
  exit /b 1
)
echo.
docker compose ps
echo.
echo Eureka: http://localhost:8761
echo Gateway: http://localhost:8080
echo Backend directo: http://localhost:8082
echo Clima directo: http://localhost:8081
echo.
pause
