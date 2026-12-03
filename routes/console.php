<?php

/**
 * Raiders Paradise - Tienda en línea de accesorios premium para motociclistas.
 *
 * Comandos de consola personalizados (Artisan).
 *
 * @package   RaidersParadise
 * @author    Equipo de desarrollo Raiders Paradise (ADSO - SENA)
 * @copyright 2026 Raiders Paradise
 * @license   MIT
 * @version   2.3.1
 * @since     2026-10-29
 */

use App\Models\Inventario;
use App\Models\Usuario;
use App\Support\AlertaStock;
use Illuminate\Foundation\Inspiring;
use Illuminate\Support\Facades\Artisan;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schedule;

Artisan::command('inspire', function () {
    $this->comment(Inspiring::quote());
})->purpose('Display an inspiring quote');

/*
| Instalación segura: se puede ejecutar todas las veces que quieras SIN perder datos.
|   1. Si la base es MySQL y no existe, la crea.
|   2. Aplica solo las migraciones pendientes (nunca borra tablas).
|   3. Carga los datos de prueba únicamente si la base está vacía (primera vez).
| Uso: php artisan app:instalar
*/
Artisan::command('app:instalar', function () {
    $conexion = config('database.default');
    $cfg = config("database.connections.{$conexion}");

    if (($cfg['driver'] ?? '') === 'mysql') {
        try {
            $pdo = new PDO("mysql:host={$cfg['host']};port={$cfg['port']}", $cfg['username'], $cfg['password'] ?? '');
        } catch (PDOException $e) {
            $this->error('No se pudo conectar a MySQL (' . $cfg['host'] . ':' . $cfg['port'] . ').');
            $this->line('Abre el panel de XAMPP y presiona "Start" en MySQL; revisa DB_USERNAME y DB_PASSWORD en .env.');
            $this->line('Detalle: ' . $e->getMessage());

            return 1;
        }

        try {
            $base = str_replace('`', '', $cfg['database']);
            $pdo->exec("CREATE DATABASE IF NOT EXISTS `{$base}` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci");
        } catch (PDOException $e) {
            // Sin permiso para crearla (p. ej. usuario limitado): si ya existe, la migración continúa.
            $this->warn('No se pudo crear la base automáticamente: ' . $e->getMessage());
        }
    } elseif (($cfg['driver'] ?? '') === 'sqlite' && $cfg['database'] !== ':memory:' && !is_file($cfg['database'])) {
        touch($cfg['database']);
    }

    $this->call('migrate', ['--force' => true]);

    if (DB::table('rol')->count() === 0 && Usuario::query()->count() === 0) {
        $this->info('Base vacía: cargando los datos de prueba (solo ocurre la primera vez)...');
        $this->call('db:seed', ['--force' => true]);
    } else {
        $this->info('La base ya tiene datos: se conservan tal como están.');
    }

    $this->newLine();
    $this->info('Listo. Usuario: admin@raidersparadise.co  /  Contraseña: Raiders2026*');

    return 0;
})->purpose('Crea/actualiza la base sin borrar datos y carga los datos de prueba solo la primera vez');

/*
| Alertas de stock bajo: resumen de productos en el mínimo o agotados para los administradores.
| Uso manual: php artisan inventario:alertar
| Automático: todos los días a las 7:00 a. m. (requiere "php artisan schedule:work" en local
| o el cron "* * * * * php artisan schedule:run" en el servidor).
*/
Artisan::command('inventario:alertar', function () {
    $bajos = Inventario::with('producto')
        ->whereColumn('cantidad_disponible', '<=', 'cantidad_minima')
        ->whereHas('producto', fn ($p) => $p->where('estado_producto', 'activo'))
        ->orderBy('cantidad_disponible')
        ->get();

    if ($bajos->isEmpty()) {
        $this->info('Sin productos en stock bajo.');

        return;
    }

    $admins = AlertaStock::enviar($bajos);
    $admins > 0
        ? $this->info("Alerta enviada: {$bajos->count()} producto(s) a {$admins} administrador(es).")
        : $this->error('No se pudo enviar la alerta (sin administradores activos o fallo de correo; revisa storage/logs/laravel.log).');
})->purpose('Avisa a los administradores de los productos con stock bajo o agotados');

Schedule::command('inventario:alertar')->dailyAt('07:00')->timezone('America/Bogota');
