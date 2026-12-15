@echo off
setlocal
title Abrir proyecto web - Restaurante Zhu

REM Situarse siempre en la carpeta donde esta este archivo.
cd /d "%~dp0"

REM Buscar el lanzador de Python para Windows.
set "PYTHON_CMD="
where py >nul 2>nul
if not errorlevel 1 set "PYTHON_CMD=py"

REM Si no existe "py", intentar con "python".
if not defined PYTHON_CMD (
    where python >nul 2>nul
    if not errorlevel 1 set "PYTHON_CMD=python"
)

REM Comprobar que Python esta disponible.
if not defined PYTHON_CMD (
    echo.
    echo No se ha encontrado Python 3 en este ordenador.
    echo Instala Python 3 y vuelve a ejecutar este archivo.
    echo Instrucciones: INSTRUCCIONES_ABRIR_WEB.txt
    echo.
    pause
    exit /b 1
)

echo.
echo Iniciando la web del Restaurante Zhu...
echo Se abrira en http://localhost:8000/
echo.
echo Deja abierta la ventana del servidor mientras uses la pagina.
echo Para detenerlo, pulsa Ctrl+C en la ventana del servidor.
echo.

REM Iniciar el servidor local desde la carpeta del proyecto.
start "Servidor local - Restaurante Zhu" cmd /k "cd /d ""%~dp0"" && %PYTHON_CMD% -m http.server 8000 --bind 127.0.0.1"

REM Esperar a que el servidor quede disponible y abrir el navegador.
timeout /t 2 /nobreak >nul
start "" "http://localhost:8000/"

endlocal
exit /b 0
