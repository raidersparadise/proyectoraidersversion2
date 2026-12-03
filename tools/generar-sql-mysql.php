<?php

/**
 * Raiders Paradise - Generador del script MySQL (database/sql/raidersparadise_mysql.sql).
 *
 * Uso (desde la raíz del proyecto, con `composer install` ya hecho):
 *
 *     php tools/generar-sql-mysql.php
 *
 * Qué hace:
 *  1. Crea una base SQLite temporal, ejecuta `migrate:fresh --seed` y lee los datos de prueba.
 *  2. Convierte las migraciones a SQL de MySQL en modo "pretend" (no necesita MySQL instalado).
 *  3. Escribe database/sql/raidersparadise_mysql.sql y database/sql/raidersparadise_solo_estructura.sql.
 *
 * Ejecútalo de nuevo cada vez que agregues una migración o cambies los datos de prueba.
 *
 * @package   RaidersParadise
 * @version   2.3.1
 */

$raiz = dirname(__DIR__);
chdir($raiz);

// La base temporal debe definirse ANTES de arrancar Laravel (el .env no pisa variables ya definidas).
$tmp = sys_get_temp_dir() . '/rp_sql_' . getmypid() . '.sqlite';
file_put_contents($tmp, '');
foreach (['DB_CONNECTION' => 'sqlite', 'DB_DATABASE' => $tmp, 'MAIL_MAILER' => 'array'] as $k => $v) {
    putenv("$k=$v");
    $_ENV[$k] = $_SERVER[$k] = $v;
}

require $raiz . '/vendor/autoload.php';
$app = require $raiz . '/bootstrap/app.php';
$app->make(Illuminate\Contracts\Console\Kernel::class)->bootstrap();

use Illuminate\Support\Facades\Artisan;
use Illuminate\Support\Facades\DB;

Artisan::call('migrate:fresh', ['--seed' => true, '--force' => true]);

// ---- Datos (desde SQLite) -------------------------------------------------------------------
$sqlite = DB::connection('sqlite');
$tablas = array_map(
    fn ($r) => $r->name,
    $sqlite->select("select name from sqlite_master where type='table' and name not like 'sqlite_%' order by name")
);

// ---- Estructura (migraciones -> SQL de MySQL, sin conectarse) ---------------------------------
config(['database.default' => 'mysql']);
DB::purge();
// Gramática de MySQL sin servidor: se le entrega un PDO "de relleno" que nunca ejecuta nada (modo pretend).
$relleno = new PDO('sqlite::memory:');
DB::connection('mysql')->setPdo($relleno)->setReadPdo($relleno);
$migrator = $app->make('migrator');
$archivos = $migrator->getMigrationFiles(database_path('migrations'));
ksort($archivos);

$ddl = [];
$nombresMigraciones = [];
foreach ($archivos as $nombre => $ruta) {
    $nombresMigraciones[] = $nombre;
    $migracion = require $ruta; // las migraciones del proyecto son clases anónimas
    $consultas = DB::connection('mysql')->pretend(fn () => $migracion->up());
    foreach ($consultas as $c) {
        $sql = trim($c['query']);
        if (!preg_match('/^(create|alter)\s/i', $sql)) {
            continue; // se ignoran comprobaciones tipo "select ... from information_schema"
        }
        $ddl[] = $sql . ';';
    }
}

// ---- Escritura ------------------------------------------------------------------------------
$tablasDdl = [];
foreach ($ddl as $s) {
    if (preg_match('/^create table `([^`]+)`/i', $s, $m)) {
        $tablasDdl[] = $m[1];
    }
}
// La tabla `migrations` la crea Laravel al migrar; aquí se crea a mano para poder registrar las migraciones.
$tablasDdl[] = 'migrations';
sort($tablasDdl);

$cabecera = "-- =====================================================================\n"
    . "--  Raiders Paradise - Base de datos MySQL / MariaDB\n"
    . "--  Generado a partir de las migraciones de Laravel (database/migrations)\n"
    . "--  con: php tools/generar-sql-mysql.php\n"
    . '--  Fecha: ' . date('Y-m-d H:i') . "\n"
    . "--  Compatible con MySQL 8+ y MariaDB 10.4+ (XAMPP, Laragon, Docker)\n"
    . "--\n"
    . "--  Importar: phpMyAdmin > Importar > seleccionar este archivo > Continuar\n"
    . "--  o en consola:  mysql -u root -p < este_archivo.sql\n"
    . "--\n"
    . "--  ¡ATENCIÓN! Borra y vuelve a crear las tablas de la base `raidersparadise`.\n"
    . "-- =====================================================================\n\n"
    . "SET NAMES utf8mb4;\nSET time_zone = '-05:00';\nSET FOREIGN_KEY_CHECKS = 0;\n\n"
    . "CREATE DATABASE IF NOT EXISTS `raidersparadise` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;\n"
    . "USE `raidersparadise`;\n\n"
    . "-- Limpieza (permite volver a importar el archivo las veces que quieras)\n";

foreach ($tablasDdl as $t) {
    $cabecera .= "DROP TABLE IF EXISTS `$t`;\n";
}

$estructura = "\n-- Estructura\n"
    . "create table `migrations` (`id` int unsigned not null auto_increment primary key, `migration` varchar(255) not null, "
    . "`batch` int not null) default character set utf8mb4 collate 'utf8mb4_unicode_ci' engine = InnoDB;\n"
    . implode("\n", $ddl) . "\n";

$comillas = function ($v) {
    if ($v === null) {
        return 'NULL';
    }
    if (is_int($v)) {
        return (string) $v;
    }
    if (is_float($v)) {
        return rtrim(rtrim(number_format($v, 8, '.', ''), '0'), '.');
    }
    return "'" . addcslashes((string) $v, "\\'\0\x1a") . "'";
};

$datos = "\n-- Datos de prueba\n";
foreach ($tablas as $t) {
    if ($t === 'migrations') {
        continue;
    }
    $filas = $sqlite->table($t)->get();
    if ($filas->isEmpty()) {
        continue;
    }
    $cols = array_keys((array) $filas->first());
    $lista = '`' . implode('`, `', $cols) . '`';
    $datos .= "\n-- $t (" . $filas->count() . " filas)\n";
    foreach ($filas->chunk(100) as $bloque) {
        $valores = $bloque->map(
            fn ($f) => '(' . implode(', ', array_map($comillas, array_values((array) $f))) . ')'
        )->implode(",\n");
        $datos .= "INSERT INTO `$t` ($lista) VALUES\n$valores;\n";
    }
}

$datos .= "\n-- Migraciones ya aplicadas (para que `php artisan migrate` no las repita)\n"
    . 'INSERT INTO `migrations` (`migration`, `batch`) VALUES ' . "\n"
    . implode(",\n", array_map(fn ($n) => "('$n', 1)", $nombresMigraciones)) . ";\n";

$pie = "\nSET FOREIGN_KEY_CHECKS = 1;\n\n-- Fin del script. Usuario administrador: admin@raidersparadise.co / Raiders2026*\n";

file_put_contents($raiz . '/database/sql/raidersparadise_mysql.sql', $cabecera . $estructura . $datos . $pie);
file_put_contents($raiz . '/database/sql/raidersparadise_solo_estructura.sql', $cabecera . $estructura . $pie);

@unlink($tmp);
echo 'Listo: ' . count($tablasDdl) . " tablas, " . count($nombresMigraciones) . " migraciones.\n";
