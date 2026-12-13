@echo off
rem Lanzador Windows para aytoalc Contactos (delega en el .ps1 de esta carpeta)
setlocal
powershell -ExecutionPolicy Bypass -File "%~dp0paginas-amarillas-aytoalcobendas-contactos.ps1" %*
exit /b %ERRORLEVEL%
