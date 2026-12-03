<?php

/**
 * Raiders Paradise - Tienda en línea de accesorios premium para motociclistas.
 *
 * Utilidades del buscador del catálogo: normaliza el texto que escribe el cliente
 * (mayúsculas, tildes, plurales y varias palabras) para que "guantes", "Guantes" o
 * "guante" encuentren los mismos productos.
 *
 * @package   RaidersParadise
 * @author    Equipo de desarrollo Raiders Paradise (ADSO - SENA)
 * @copyright 2026 Raiders Paradise
 * @license   MIT
 * @version   2.3.2
 * @since     2026-12-02
 */

namespace App\Support;

use Illuminate\Support\Facades\DB;

/**
 * Convierte el texto de búsqueda en términos con sus variantes y prepara las columnas para compararlos.
 */
class Busqueda
{
    /** Máximo de caracteres del texto buscado (el resto se ignora, no da error). */
    public const MAX_CARACTERES = 60;

    /** Palabras de relleno que no se buscan ("guantes de cuero" busca "guantes" y "cuero"). */
    private const RELLENO = ['de', 'del', 'la', 'el', 'los', 'las', 'y', 'e', 'en', 'para', 'con', 'un', 'una', 'por', 'a'];

    /** Máximo de palabras que se tienen en cuenta. */
    public const MAX_TERMINOS = 6;

    /**
     * Quita las tildes y la diéresis de un texto (conserva la ñ como n para comparar).
     *
     * @param string $texto Texto original.
     * @return string Texto en minúsculas y sin tildes.
     */
    public static function sinTildes(string $texto): string
    {
        return strtr(mb_strtolower($texto), [
            'á' => 'a', 'é' => 'e', 'í' => 'i', 'ó' => 'o', 'ú' => 'u', 'ü' => 'u', 'ñ' => 'n',
        ]);
    }

    /**
     * Limpia lo que escribió el cliente: espacios sobrantes, símbolos de LIKE y longitud máxima.
     *
     * @param mixed $texto Valor recibido (puede ser null).
     * @return string Texto limpio, vacío si no hay nada que buscar.
     */
    public static function limpiar(mixed $texto): string
    {
        $texto = is_scalar($texto) ? (string) $texto : '';
        $texto = preg_replace('/\s+/u', ' ', trim($texto)) ?? '';

        return mb_substr($texto, 0, self::MAX_CARACTERES);
    }

    /**
     * Divide el texto en palabras y calcula las variantes de cada una (sin tildes y en singular).
     *
     * Ejemplo: "Guantes de cuero" => [["guantes","guante","guant"], ["cuero"]] ("de" se ignora).
     *
     * @param string $texto Texto de búsqueda ya limpio.
     * @return list<list<string>> Una lista de variantes por cada palabra; la palabra coincide si coincide cualquiera.
     */
    public static function terminos(string $texto): array
    {
        $palabras = preg_split('/\s+/u', mb_strtolower($texto), -1, PREG_SPLIT_NO_EMPTY) ?: [];
        $terminos = [];

        foreach ($palabras as $palabra) {
            // Se conservan letras, números, guion y apóstrofo (Rev'It, GT-Air); se quita lo demás (%, _, comillas…).
            $palabra = preg_replace("/[^\p{L}\p{N}\-']/u", '', $palabra) ?? '';
            if ($palabra === '' || in_array($palabra, self::RELLENO, true)) {
                continue; // "de", "y", "para"... no aportan
            }

            $variantes = [$palabra, self::sinTildes($palabra)];
            foreach ($variantes as $v) {
                $len = mb_strlen($v);
                if ($len > 5 && str_ends_with($v, 'es')) {
                    $variantes[] = mb_substr($v, 0, $len - 2); // pantalones -> pantalon
                }
                if ($len > 3 && str_ends_with($v, 's')) {
                    $variantes[] = mb_substr($v, 0, $len - 1); // guantes -> guante, cascos -> casco
                }
            }
            $terminos[] = array_values(array_unique($variantes));

            if (count($terminos) >= self::MAX_TERMINOS) {
                break;
            }
        }

        return $terminos;
    }

    /**
     * Expresión SQL de una columna lista para comparar con LIKE sin importar tildes ni mayúsculas.
     *
     * MySQL ya ignora tildes y mayúsculas (cotejamiento utf8mb4_unicode_ci); SQLite no, por eso
     * allí se reemplazan las vocales con tilde en la propia consulta.
     *
     * @param string $columna Columna con su tabla, p. ej. "producto.nombre_producto".
     * @return string Fragmento SQL.
     */
    public static function columna(string $columna): string
    {
        $envuelta = DB::connection()->getQueryGrammar()->wrap($columna);

        if (DB::connection()->getDriverName() !== 'sqlite') {
            return $envuelta;
        }

        $expr = "lower({$envuelta})";
        foreach (['á' => 'a', 'é' => 'e', 'í' => 'i', 'ó' => 'o', 'ú' => 'u', 'ü' => 'u', 'ñ' => 'n',
            'Á' => 'a', 'É' => 'e', 'Í' => 'i', 'Ó' => 'o', 'Ú' => 'u', 'Ü' => 'u', 'Ñ' => 'n'] as $con => $sin) {
            $expr = "replace({$expr}, '{$con}', '{$sin}')";
        }

        return $expr;
    }
}
