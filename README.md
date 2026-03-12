# 🏥 Horizonte Psicológico - Sistema de Gestión Clínica

Sistema completo de gestión clínica para psicólogas. Aplicación web con autenticación, registro de pacientes, evaluaciones clínicas detalladas, intervenciones psicológicas e impresión en PDF.

## ✨ Características

✅ **Autenticación segura** con cambio de contraseña  
✅ **Gestión de pacientes** con registro completo  
✅ **Evaluaciones clínicas psicológicas** muy detalladas  
✅ **Intervenciones y seguimiento** SOAP  
✅ **Impresión en PDF** de evaluaciones  
✅ **Filtros avanzados** por paciente y psicóloga  
✅ **Base de datos SQLite3** con persistencia total  
✅ **Interfaz amigable y moderna** responsive  
✅ **Localhost seguro** sin conexión a internet  

## 🚀 Instalación y Ejecución

### Requisitos Previos

- Python 3.8 o superior instalado
- pip (gestor de paquetes de Python)

### Paso 1: Instalar Dependencias

Abre una terminal (PowerShell o CMD) en la carpeta del proyecto y ejecuta:

```powershell
pip install flask werkzeug reportlab
```

O si tienes Python 3:

```powershell
pip3 install flask werkzeug reportlab
```

### Paso 2: Ejecutar la Aplicación

Desde la terminal en la carpeta `app`, ejecuta:

```powershell
python app.py
```

O con Python 3 explícitamente:

```powershell
python3 app.py
```

Deberías ver algo como:
```
 * Running on http://127.0.0.1:5000
```

### Paso 3: Acceder a la Aplicación

Abre tu navegador web y ve a:

```
http://localhost:5000
```

O simplemente:

```
http://127.0.0.1:5000
```

## 🔐 Credenciales de Acceso

La aplicación viene preconfigurada con dos usuarios:

### Dra. Nicole Amaya Anaya
- **Nombre:** Nicole
- **Apellido:** Amaya Anaya
- **Contraseña:** nicole123

### Dra. Carolina Rodriguez
- **Nombre:** Carolina
- **Apellido:** Rodriguez
- **Contraseña:** carolina123

> 💡 **Nota:** Puedes cambiar estas contraseñas una vez dentro de la aplicación en "Cambiar Contraseña"

## 📋 Flujo de Uso

### 1. Iniciar Sesión
- Ingresa con nombre y apellido (ej: Nicole, Amaya Anaya)
- Contraseña predeterminada

### 2. Dashboard
- Vista general con estadísticas
- Acceso rápido a pacientes, evaluaciones e intervenciones

### 3. Registrar Paciente
- Click en "Nuevo Paciente"
- Completa formulario con información básica
- Se crea automáticamente la evaluación

### 4. Evaluación Clínica Psicológica
- Formulario muy detallado con:
  - Información del paciente
  - Motivo de consulta
  - Sintomatología actual (25+ síntomas)
  - Antecedentes personales y familiares
  - Tratamientos previos
  - Examen mental (7 secciones)
  - Funciones cognitivas
  - Plan terapéutico
  - Evaluación de áreas de desempeño
- Guardado automático en base de datos

### 5. Intervenciones Psicológicas
- Modelo SOAP (Subjetivo, Objetivo, Análisis, Plan)
- Seguimiento del caso
- Historial de intervenciones

### 6. Búsqueda y Filtros
- Filtrar evaluaciones por:
  - Nombre del paciente
  - Psicóloga que atendió
- Visualización de todas las evaluaciones

### 7. Imprimir Evaluaciones
- Generar PDF con:
  - Información del paciente
  - Evaluación completa
  - Firma del profesional
  - Número de registro profesional

### 8. Gestión de Contraseña
- Cambiar contraseña personal de forma segura

## 📁 Estructura del Proyecto

```
horizonte psicologico/
├── app/
│   ├── app.py                          # Archivo principal
│   ├── horizonte.db                    # Base de datos (se crea automáticamente)
│   ├── templates/
│   │   ├── base.html                   # Plantilla base con CSS
│   │   ├── login.html                  # Página de login
│   │   ├── dashboard.html              # Panel principal
│   │   ├── pacientes.html              # Listado de pacientes
│   │   ├── nuevo_paciente.html         # Formulario nuevo paciente
│   │   ├── evaluacion.html             # Formulario evaluación (muy grande)
│   │   ├── listar_evaluaciones.html    # Listado con filtros
│   │   ├── ver_evaluacion.html         # Vista detallada evaluación
│   │   ├── nueva_intervencion.html     # Formulario intervención
│   │   └── cambiar_password.html       # Cambio de contraseña
│   └── static/                         # (para archivos estáticos si es necesario)
└── README.md                           # Este archivo
```

## 🗄️ Base de Datos

La aplicación usa SQLite3 con persistencia automática:

- **horizonte.db** - Se crea automáticamente en la primera ejecución
- **Datos persistentes** - No se pierden al cerrar la aplicación
- **5 tablas principales:**
  - `psicologa` - Usuarios (psicólogas)
  - `paciente` - Registro de pacientes
  - `evaluacion_clinica` - Evaluaciones clínicas
  - `intervencion` - Intervenciones psicológicas

## 🔒 Seguridad

✅ Contraseñas hasheadas con werkzeug  
✅ Autenticación por sesión  
✅ Solo acceso autenticado a datos  
✅ Base de datos local sin exposición a internet  
✅ Cambio de contraseña integrado  

## 🎨 Características Técnicas

- **Backend:** Flask (Python)
- **Frontend:** HTML5 + CSS3 responsive
- **Base de datos:** SQLite3
- **Reportes:** PDF con ReportLab
- **Estilo:** Moderno, gradientes, transiciones suaves

## ⚠️ Solución de Problemas

### Error: "No module named 'flask'"
```powershell
pip install flask werkzeug reportlab
```

### Error: "Port 5000 already in use"
Cambia el puerto en `app.py`, línea final:
```python
app.run(debug=False, host='127.0.0.1', port=5001)  # Cambia 5000 a 5001
```

### No aparece la base de datos
La BD se crea automáticamente al primer inicio. Si hay problemas, elimina `horizonte.db` y reinicia.

### Olvide la contraseña
Puedes cambiarla desde la opción "Cambiar Contraseña" si estás logueada. De lo contrario, elimina `horizonte.db` y reinicia.

## 📝 Notas Importantes

- La aplicación solo funciona en **localhost** (127.0.0.1)
- NO requiere conexión a internet
- Los datos se guardan en `horizonte.db`
- Respalda regularmente el archivo `horizonte.db`

## 🆘 Soporte

Para problemas o consultas:
1. Verifica que Python está instalado: `python --version`
2. Reinstala dependencias: `pip install --upgrade flask werkzeug reportlab`
3. Elimina `horizonte.db` y reinicia para resetear la BD

## 📄 Licencia

Uso exclusivo para Horizonte Psicológico - 2024

---

**¡La aplicación está lista para usar! 🎉**

Accede a `http://localhost:5000` en tu navegador.
