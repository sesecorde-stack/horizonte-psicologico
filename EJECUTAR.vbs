' VBS Script para ejecutar Horizonte Psicologico sin mostrar la terminal
' Haz doble clic para ejecutar sin ver la ventana de terminal

Set objShell = CreateObject("WScript.Shell")
Set objFSO = CreateObject("Scripting.FileSystemObject")

' Obtener la carpeta del script
strScriptFolder = objFSO.GetParentFolderName(WScript.ScriptFullName)

' Cambiar al directorio del proyecto
objShell.CurrentDirectory = strScriptFolder

' Intentar usar el pythonw del entorno .venv del proyecto; si no existe, usar pythonw del sistema
strVenvPython = strScriptFolder & "\.venv\Scripts\pythonw.exe"

If objFSO.FileExists(strVenvPython) Then
	' Usar pythonw del entorno virtual local
	objShell.Run """" & strVenvPython & """ ejecutar_waitress.py", 0, False
Else
	' Usar pythonw del sistema (requiere Python instalado en el PATH)
	objShell.Run "pythonw.exe ejecutar_waitress.py", 0, False
End If

' Esperar unos segundos y abrir el navegador en la página de login
WScript.Sleep 4000
objShell.Run "cmd /c start """""" http://127.0.0.1:5000/login", 0, False

' Finalizar el script VBS
WScript.Quit