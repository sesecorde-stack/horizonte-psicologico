#!/usr/bin/env python
# -*- coding: utf-8 -*-
"""
Horizonte Psicológico - Ejecutor con Waitress
Script principal para ejecutar la aplicación con Waitress WSGI server
"""
import os
import sys
import logging
import webbrowser
import time
from threading import Thread

# Configurar rutas
if getattr(sys, 'frozen', False):
    application_path = sys._MEIPASS
    app_path = os.path.join(application_path, 'app')
else:
    application_path = os.path.dirname(os.path.abspath(__file__))
    app_path = os.path.join(application_path, 'app')

sys.path.insert(0, app_path)
sys.path.insert(0, application_path)

# Configurar logging
logging.basicConfig(
    level=logging.INFO,
    format='%(asctime)s - %(name)s - %(levelname)s - %(message)s'
)
logger = logging.getLogger(__name__)

# Importar Waitress
try:
    from waitress import serve
    logger.info("✓ Waitress importado correctamente")
except ImportError:
    logger.error("ERROR: Waitress no está instalado. Instálalo con: pip install waitress")
    sys.exit(1)


def start_browser(url, delay=3):
    """Abre el navegador después de un delay"""
    def _open():
        time.sleep(delay)
        try:
            # open_new_tab abre específicamente en nueva pestaña
            webbrowser.open_new_tab(url)
            logger.info(f"Navegador abierto: {url}")
        except Exception as e:
            logger.error(f"No se pudo abrir el navegador: {e}")

    thread = Thread(target=_open, daemon=True)
    thread.start()


def main():
    """Función principal"""
    try:
        listen_host = os.environ.get('HORIZONTE_HOST', '0.0.0.0')
        listen_port = int(os.environ.get('HORIZONTE_PORT', '5000'))

        logger.info("=" * 60)
        logger.info("   HORIZONTE PSICOLÓGICO - SERVIDOR WAITRESS")
        logger.info("   Sistema de Gestión Clínica Integral")
        logger.info("=" * 60)
        
        logger.info("Importando aplicación Flask...")
        sys.path.insert(0, os.path.join(os.path.dirname(__file__), 'app'))
        from app import app
        logger.info("✓ Aplicación Flask cargada exitosamente")
        
        # Configurar la aplicación
        app.config['ENV'] = 'production'
        app.config['DEBUG'] = False
        
        logger.info("")
        logger.info("=" * 60)
        logger.info("   INICIANDO WAITRESS WSGI SERVER")
        logger.info("=" * 60)
        logger.info(f"Escuchando en: http://localhost:{listen_port}/login")
        if listen_host == '0.0.0.0':
            logger.info("Acceso desde celular: usa la IP LAN del PC y puerto 5000")
        logger.info("Presiona Ctrl+C para detener el servidor")
        logger.info("")
        
        # Abrir navegador automáticamente en la página de login
        start_browser(f"http://localhost:{listen_port}/login")
        
        # Iniciar servidor Waitress
        logger.info("Iniciando Waitress...")
        serve(app, host=listen_host, port=listen_port, threads=4, _quiet=False)
        
    except KeyboardInterrupt:
        logger.info("\nServidor detenido por el usuario")
        sys.exit(0)
    except Exception as e:
        logger.error(f"Error fatal: {e}", exc_info=True)
        sys.exit(1)


if __name__ == '__main__':
    main()
