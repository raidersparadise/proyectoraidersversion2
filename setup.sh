#!/usr/bin/env bash
# Raiders Paradise: instalar / iniciar en macOS / Linux (requiere PHP 8.2+ y Composer).
# Se puede ejecutar TODAS las veces que quieras: NO borra los datos.
#   ./setup.sh          -> usa MySQL (ver DB_* en .env)
#   ./setup.sh sqlite   -> usa SQLite (sin instalar base de datos)
set -e
cd "$(dirname "$0")"
echo "== Raiders Paradise =="
[ -f vendor/autoload.php ] || composer install
if [ ! -f .env ]; then
  if [ "$1" = "sqlite" ]; then cp .env.sqlite.example .env; else cp .env.example .env; fi
fi
grep -q "^APP_KEY=base64" .env || php artisan key:generate --ansi
php artisan config:clear
php artisan app:instalar
echo
echo "Abre http://127.0.0.1:8000  (admin@raidersparadise.co / Raiders2026*)"
php artisan serve
