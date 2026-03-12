@echo off
chcp 65001 >nul
title Horizonte Psicologico - Datos Moviles

cd /d "%~dp0"

echo ========================================================
echo HORIZONTE PSICOLOGICO - MODO DATOS MOVILES
echo ========================================================
echo.
echo 1) Se abrira una ventana del servidor local (puerto 5000)
echo 2) Se abrira una ventana de tunel publico (Cloudflare)
echo 3) Copia la URL https://...trycloudflare.com del tunel
echo 4) En el celular pega esa URL + /login en la app Flutter
echo.
echo Ejemplo: https://xxxxx.trycloudflare.com/login
echo.
pause

start "Horizonte Backend" powershell -NoExit -Command "Set-Location '%~dp0'; if (Test-Path '.\.venv\Scripts\python.exe') { & '.\.venv\Scripts\python.exe' '.\ejecutar_waitress.py' } else { python '.\ejecutar_waitress.py' }"

start "Horizonte Tunnel" powershell -NoExit -Command "Set-Location '%~dp0'; cloudflared tunnel --url http://localhost:5000"

echo.
set "CF_BIN=%LOCALAPPDATA%\Microsoft\WinGet\Links\cloudflared.exe"
if not exist "%CF_BIN%" set "CF_BIN=cloudflared"

echo.
