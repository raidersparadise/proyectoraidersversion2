@echo off
REM Raiders Paradise - instalar / iniciar en Windows (XAMPP + MySQL por defecto).
REM Se puede ejecutar TODAS las veces que quieras: NO borra los datos.
REM   setup.bat          -> usa MySQL de XAMPP (phpMyAdmin)
REM   setup.bat sqlite   -> usa SQLite (sin instalar base de datos)
cd /d %~dp0
title Raiders Paradise
echo == Raiders Paradise ==

if exist C:\xampp\php\php.exe set "PATH=C:\xampp\php;%PATH%"
where php >nul 2>nul
if errorlevel 1 goto sinphp

if exist vendor\autoload.php goto convendor
where composer >nul 2>nul
if errorlevel 1 goto sincomposer
call composer install
if errorlevel 1 goto error
:convendor

if exist .env goto conenv
if /i "%1"=="sqlite" (copy .env.sqlite.example .env >nul) else (copy .env.example .env >nul)
:conenv
findstr /b /c:"APP_KEY=base64" .env >nul
if errorlevel 1 php artisan key:generate --ansi
php artisan config:clear >nul

php artisan app:instalar
if errorlevel 1 goto error

echo.
echo Abre http://127.0.0.1:8000  (admin@raidersparadise.co / Raiders2026*)
echo Base de datos: http://localhost/phpmyadmin  (base raidersparadise)
echo Para detener el servidor presiona Ctrl+C.
start "" http://127.0.0.1:8000
php artisan serve
goto :eof

:sinphp
echo No se encontro PHP. Instala XAMPP (PHP 8.2 o superior) o agrega PHP al PATH.
pause
exit /b 1

:sincomposer
echo Falta la carpeta vendor y Composer no esta instalado. Instala Composer desde getcomposer.org.
pause
exit /b 1

:error
echo.
echo *** Se detuvo por un error. Revisa el mensaje de arriba. ***
pause
exit /b 1
