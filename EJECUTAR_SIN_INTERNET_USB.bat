@echo off
chcp 65001 >nul
title Horizonte Psicologico - Sin Internet USB

cd /d "%~dp0"

echo ========================================================
echo HORIZONTE PSICOLOGICO - MODO SIN INTERNET (USB)
echo ========================================================
echo.
echo Requisitos en el celular:
echo - Activar Opciones de desarrollador
echo - Activar Depuracion USB
echo - Conectar por cable USB y aceptar la huella RSA
echo.

adb start-server >nul 2>&1
for /f "skip=1 tokens=1" %%d in ('adb devices') do (
  if not "%%d"=="" if /i not "%%d"=="List" set DEVICE=%%d
)

if "%DEVICE%"=="" (
  echo ERROR: No hay dispositivo ADB conectado.
  echo Abre una consola y verifica con: adb devices
  echo.
  pause
  exit /b 1
)

echo Dispositivo detectado: %DEVICE%
echo Configurando puente USB (adb reverse tcp:5000 -^> tcp:5000)...
adb -s %DEVICE% reverse tcp:5000 tcp:5000
if %errorlevel% neq 0 (
  echo ERROR: No se pudo configurar adb reverse.
  pause
  exit /b 1
)

echo.
echo Listo. En el celular usa esta URL en la app:
echo   http://127.0.0.1:5000/login
echo.
echo Iniciando servidor local...
echo.
if exist ".\.venv\Scripts\python.exe" (
  .\.venv\Scripts\python.exe .\ejecutar_waitress.py
) else (
  python .\ejecutar_waitress.py
)
