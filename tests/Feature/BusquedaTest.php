<?php

/**
 * Raiders Paradise - Tienda en línea de accesorios premium para motociclistas.
 *
 * Pruebas del buscador del catálogo (plurales, mayúsculas, tildes, varias palabras y textos largos).
 *
 * @package   RaidersParadise
 * @author    Equipo de desarrollo Raiders Paradise (ADSO - SENA)
 * @copyright 2026 Raiders Paradise
 * @license   MIT
 * @version   2.3.2
 * @since     2026-12-02
 */

namespace Tests\Feature;

use App\Models\Categoria;
use App\Models\Producto;
use App\Support\Busqueda;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

/**
 * Ejecutar con: php artisan test --filter=BusquedaTest
 */
class BusquedaTest extends TestCase
{
    use RefreshDatabase;

    protected bool $seed = true;

    /** IDs de los productos que devuelve el catálogo para un texto (primera página). */
    private function buscar(string $q): array
    {
        $resp = $this->get('/catalogo?' . http_build_query(['q' => $q]))->assertOk();

        return $resp->viewData('productos')->pluck('id_producto')->all();
    }

    private function idsCategoria(string $nombre): array
    {
        $id = Categoria::where('nombre_categoria', $nombre)->value('id_categoria');

        return Producto::activos()->where('id_categoria', $id)->pluck('id_producto')->all();
    }

    public function test_buscar_guantes_encuentra_la_categoria_aunque_este_en_plural(): void
    {
        $esperados = $this->idsCategoria('Guantes');
        $this->assertNotEmpty($esperados);

        foreach (['guantes', 'Guantes', 'GUANTES', 'guante', ' guantes '] as $texto) {
            $encontrados = $this->buscar($texto);
            foreach ($esperados as $id) {
                $this->assertContains($id, $encontrados, "«{$texto}» debería encontrar el producto {$id}");
            }
        }
    }

    public function test_buscar_ignora_tildes_y_plurales(): void
    {
        $pantalon = Producto::where('nombre_producto', 'like', '%Pantal%')->first();
        $this->assertNotNull($pantalon);

        $this->assertContains($pantalon->id_producto, $this->buscar('pantalon'));
        $this->assertContains($pantalon->id_producto, $this->buscar('Pantalón'));
        $this->assertContains($pantalon->id_producto, $this->buscar('pantalones'));
    }

    public function test_buscar_varias_palabras_exige_todas(): void
    {
        $encontrados = $this->buscar('chaqueta impermeable');
        $this->assertNotEmpty($encontrados);
        $this->assertSame([], $this->buscar('guantes zzzxyz'));
    }

    public function test_buscar_por_marca_y_por_sku(): void
    {
        $p = Producto::activos()->first();
        $this->assertContains($p->id_producto, $this->buscar($p->sku));
        $this->assertContains($p->id_producto, $this->buscar(strtolower($p->marca->nombre_marca)));
    }

    public function test_texto_muy_largo_o_con_simbolos_no_rompe_la_busqueda(): void
    {
        $this->get('/catalogo?q=' . urlencode(str_repeat('guantes ', 40)))->assertOk();
        $this->get('/catalogo?q=' . urlencode('100% _ \\ \' "'))->assertOk();
        $this->get('/catalogo?q=')->assertOk();
    }

    public function test_sin_resultados_muestra_mensaje_con_el_texto_buscado(): void
    {
        $this->get('/catalogo?q=zzzxyz')
            ->assertOk()
            ->assertSee('No encontramos resultados para')
            ->assertSee('zzzxyz');
    }

    public function test_terminos_calcula_variantes(): void
    {
        $this->assertContains('guante', Busqueda::terminos('guantes')[0]);
        $this->assertContains('casco', Busqueda::terminos('Cascos')[0]);
        $this->assertContains('pantalon', Busqueda::terminos('Pantalón')[0]);
        $this->assertCount(2, Busqueda::terminos('guantes de cuero')); // "de" se ignora
    }
}
