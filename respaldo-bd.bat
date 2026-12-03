@echo off
REM Copia de seguridad de la base MySQL de XAMPP -> carpeta respaldos\
REM Para restaurar: phpMyAdmin > Importar > elegir el archivo .sql generado.
cd /d %~dp0
if not exist respaldos mkdir respaldos
set "DUMP=C:\xampp\mysql\bin\mysqldump.exe"
if not exist "%DUMP%" (
  echo No se encontro %DUMP%. Ajusta la ruta dentro de este archivo.
  pause
  exit /b 1
)
for /f "tokens=1-3 delims=/- " %%a in ("%date%") do set "F=%%c%%b%%a"
for /f "tokens=1-2 delims=:." %%a in ("%time: =0%") do set "H=%%a%%b"
"%DUMP%" -u root --databases raidersparadise --routines --default-character-set=utf8mb4 > "respaldos\raidersparadise_%F%_%H%.sql"
if errorlevel 1 (
  echo Error al crear la copia. Verifica que MySQL este encendido en XAMPP.
  pause
  exit /b 1
)
echo Copia creada en la carpeta respaldos.
pause
