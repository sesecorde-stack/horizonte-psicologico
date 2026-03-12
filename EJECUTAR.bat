@echo off
chcp 65001 >nul
REM Script para ejecutar Horizonte Psicológico con Waitress ÚNICAMENTE
title Horizonte Psicologico - Servidor Waitress

setlocal enabledelayedexpansion

REM Verificar si Python está instalado
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Python no está instalado o no se encuentra en el PATH.
    pause
    exit /b 1
)

REM Cambiar al directorio raíz del proyecto
cd /d "%~dp0"

REM Verificar que estamos en el directorio correcto
if not exist "ejecutar_waitress.py" (
    echo ERROR: No se encontró ejecutar_waitress.py
    pause
    exit /b 1
)

REM Instalar dependencias silenciosamente (solo la primera vez)
echo Verificando dependencias...
pip install -q flask werkzeug reportlab waitress >nul 2>&1

REM Limpiar pantalla
cls

echo.
echo ========================================================
echo   HORIZONTE PSICOLOGICO - SISTEMA DE GESTION CLINICA
echo ========================================================
echo.
echo   Servidor Waitress iniciandose...
echo   URL: http://localhost:5000
echo.
echo   El navegador se abrira automaticamente
echo   Presiona CTRL+C para detener el servidor
echo.
echo ========================================================
echo.

REM Ejecutar SOLO con Waitress (NO Flask desarrollo)
python ejecutar_waitress.py

if %errorlevel% neq 0 (
    echo.
    echo ERROR: Hubo un problema al ejecutar la aplicacion
    echo Codigo de error: %errorlevel%
    echo.
    pause
)

