-- =====================================================================
--  Raiders Paradise - Base de datos MySQL / MariaDB
--  Generado a partir de las migraciones de Laravel (database/migrations)
--  con: php tools/generar-sql-mysql.php
--  Fecha: 2026-12-02 20:01
--  Compatible con MySQL 8+ y MariaDB 10.4+ (XAMPP, Laragon, Docker)
--
--  Importar: phpMyAdmin > Importar > seleccionar este archivo > Continuar
--  o en consola:  mysql -u root -p < este_archivo.sql
--
--  ¡ATENCIÓN! Borra y vuelve a crear las tablas de la base `raidersparadise`.
-- =====================================================================

SET NAMES utf8mb4;
SET time_zone = '-05:00';
SET FOREIGN_KEY_CHECKS = 0;

CREATE DATABASE IF NOT EXISTS `raidersparadise` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `raidersparadise`;

-- Limpieza (permite volver a importar el archivo las veces que quieras)
DROP TABLE IF EXISTS `cache`;
DROP TABLE IF EXISTS `cache_locks`;
DROP TABLE IF EXISTS `carrito`;
DROP TABLE IF EXISTS `categoria`;
DROP TABLE IF EXISTS `cliente`;
DROP TABLE IF EXISTS `detalle_carrito`;
DROP TABLE IF EXISTS `detalle_pedido`;
DROP TABLE IF EXISTS `etiqueta`;
DROP TABLE IF EXISTS `factura`;
DROP TABLE IF EXISTS `failed_jobs`;
DROP TABLE IF EXISTS `inventario`;
DROP TABLE IF EXISTS `job_batches`;
DROP TABLE IF EXISTS `jobs`;
DROP TABLE IF EXISTS `marca`;
DROP TABLE IF EXISTS `migrations`;
DROP TABLE IF EXISTS `notifications`;
DROP TABLE IF EXISTS `password_reset_tokens`;
DROP TABLE IF EXISTS `pedido`;
DROP TABLE IF EXISTS `pqr`;
DROP TABLE IF EXISTS `producto`;
DROP TABLE IF EXISTS `producto_etiqueta`;
DROP TABLE IF EXISTS `producto_imagen`;
DROP TABLE IF EXISTS `producto_talla`;
DROP TABLE IF EXISTS `proveedor`;
DROP TABLE IF EXISTS `reporte`;
DROP TABLE IF EXISTS `rol`;
DROP TABLE IF EXISTS `sessions`;
DROP TABLE IF EXISTS `usuario`;

-- Estructura
create table `migrations` (`id` int unsigned not null auto_increment primary key, `migration` varchar(255) not null, `batch` int not null) default character set utf8mb4 collate 'utf8mb4_unicode_ci' engine = InnoDB;
create table `password_reset_tokens` (`email` varchar(255) not null, `token` varchar(255) not null, `created_at` timestamp null, primary key (`email`)) default character set utf8mb4 collate 'utf8mb4_unicode_ci';
create table `sessions` (`id` varchar(255) not null, `user_id` bigint unsigned null, `ip_address` varchar(45) null, `user_agent` text null, `payload` longtext not null, `last_activity` int not null, primary key (`id`)) default character set utf8mb4 collate 'utf8mb4_unicode_ci';
alter table `sessions` add index `sessions_user_id_index`(`user_id`);
alter table `sessions` add index `sessions_last_activity_index`(`last_activity`);
create table `cache` (`key` varchar(255) not null, `value` mediumtext not null, `expiration` int not null, primary key (`key`)) default character set utf8mb4 collate 'utf8mb4_unicode_ci';
create table `cache_locks` (`key` varchar(255) not null, `owner` varchar(255) not null, `expiration` int not null, primary key (`key`)) default character set utf8mb4 collate 'utf8mb4_unicode_ci';
create table `jobs` (`id` bigint unsigned not null auto_increment primary key, `queue` varchar(255) not null, `payload` longtext not null, `attempts` tinyint unsigned not null, `reserved_at` int unsigned null, `available_at` int unsigned not null, `created_at` int unsigned not null) default character set utf8mb4 collate 'utf8mb4_unicode_ci';
alter table `jobs` add index `jobs_queue_index`(`queue`);
create table `job_batches` (`id` varchar(255) not null, `name` varchar(255) not null, `total_jobs` int not null, `pending_jobs` int not null, `failed_jobs` int not null, `failed_job_ids` longtext not null, `options` mediumtext null, `cancelled_at` int null, `created_at` int not null, `finished_at` int null, primary key (`id`)) default character set utf8mb4 collate 'utf8mb4_unicode_ci';
create table `failed_jobs` (`id` bigint unsigned not null auto_increment primary key, `uuid` varchar(255) not null, `connection` text not null, `queue` text not null, `payload` longtext not null, `exception` longtext not null, `failed_at` timestamp not null default CURRENT_TIMESTAMP) default character set utf8mb4 collate 'utf8mb4_unicode_ci';
alter table `failed_jobs` add unique `failed_jobs_uuid_unique`(`uuid`);
create table `rol` (`id_rol` bigint unsigned not null auto_increment primary key, `nombre_rol` varchar(40) not null, `descripcion` text null, `created_at` timestamp null, `updated_at` timestamp null) default character set utf8mb4 collate 'utf8mb4_unicode_ci';
alter table `rol` add unique `rol_nombre_rol_unique`(`nombre_rol`);
create table `usuario` (`id_usuario` bigint unsigned not null auto_increment primary key, `id_rol` bigint unsigned not null, `nombre_usuario` varchar(40) not null, `apellido_usuario` varchar(40) not null, `email` varchar(100) not null, `password` varchar(255) not null, `telefono` varchar(20) null, `activo` tinyint(1) not null default '1', `remember_token` varchar(100) null, `created_at` timestamp null, `updated_at` timestamp null) default character set utf8mb4 collate 'utf8mb4_unicode_ci';
alter table `usuario` add constraint `usuario_id_rol_foreign` foreign key (`id_rol`) references `rol` (`id_rol`);
alter table `usuario` add unique `usuario_email_unique`(`email`);
create table `reporte` (`id_reporte` bigint unsigned not null auto_increment primary key, `id_usuario` bigint unsigned not null, `tipo_reporte` varchar(100) not null, `formato` varchar(20) not null default 'pantalla', `fecha_desde` date null, `fecha_hasta` date null, `fecha_generacion` datetime not null, `created_at` timestamp null, `updated_at` timestamp null) default character set utf8mb4 collate 'utf8mb4_unicode_ci';
alter table `reporte` add constraint `reporte_id_usuario_foreign` foreign key (`id_usuario`) references `usuario` (`id_usuario`) on delete cascade;
create table `cliente` (`id_cliente` bigint unsigned not null auto_increment primary key, `id_usuario` bigint unsigned null, `documento` varchar(20) null, `nombre_cliente` varchar(40) not null, `apellido_cliente` varchar(40) not null, `email` varchar(150) not null, `telefono` varchar(20) null, `direccion` varchar(100) null, `ciudad` varchar(60) null, `created_at` timestamp null, `updated_at` timestamp null) default character set utf8mb4 collate 'utf8mb4_unicode_ci';
alter table `cliente` add constraint `cliente_id_usuario_foreign` foreign key (`id_usuario`) references `usuario` (`id_usuario`) on delete set null;
alter table `cliente` add unique `cliente_id_usuario_unique`(`id_usuario`);
alter table `cliente` add unique `cliente_email_unique`(`email`);
create table `pqr` (`id_pqr` bigint unsigned not null auto_increment primary key, `id_usuario` bigint unsigned null, `id_cliente` bigint unsigned not null, `tipo` enum('peticion', 'queja', 'reclamo', 'sugerencia') not null default 'peticion', `asunto` varchar(120) not null, `descripcion_pqr` varchar(1000) not null, `estado` enum('recibida', 'asignada', 'en proceso', 'requerido', 'cerrada', 'rechazada') not null default 'recibida', `respuesta` text null, `fecha` date not null, `fecha_cierre` datetime null, `created_at` timestamp null, `updated_at` timestamp null) default character set utf8mb4 collate 'utf8mb4_unicode_ci';
alter table `pqr` add constraint `pqr_id_usuario_foreign` foreign key (`id_usuario`) references `usuario` (`id_usuario`) on delete set null;
alter table `pqr` add constraint `pqr_id_cliente_foreign` foreign key (`id_cliente`) references `cliente` (`id_cliente`) on delete cascade;
create table `categoria` (`id_categoria` bigint unsigned not null auto_increment primary key, `nombre_categoria` varchar(40) not null, `descripcion_categoria` varchar(255) null, `created_at` timestamp null, `updated_at` timestamp null) default character set utf8mb4 collate 'utf8mb4_unicode_ci';
alter table `categoria` add unique `categoria_nombre_categoria_unique`(`nombre_categoria`);
create table `marca` (`id_marca` bigint unsigned not null auto_increment primary key, `nombre_marca` varchar(40) not null, `descripcion_marca` varchar(255) null, `created_at` timestamp null, `updated_at` timestamp null) default character set utf8mb4 collate 'utf8mb4_unicode_ci';
alter table `marca` add unique `marca_nombre_marca_unique`(`nombre_marca`);
create table `proveedor` (`id_proveedor` bigint unsigned not null auto_increment primary key, `nit` varchar(20) null, `nombre_proveedor` varchar(80) not null, `telefono_proveedor` varchar(20) null, `direccion_proveedor` varchar(100) null, `email_proveedor` varchar(100) null, `created_at` timestamp null, `updated_at` timestamp null) default character set utf8mb4 collate 'utf8mb4_unicode_ci';
create table `producto` (`id_producto` bigint unsigned not null auto_increment primary key, `id_categoria` bigint unsigned not null, `id_marca` bigint unsigned not null, `id_proveedor` bigint unsigned not null, `sku` varchar(30) not null, `nombre_producto` varchar(120) not null, `descripcion_producto` varchar(1000) null, `precio_producto` decimal(12, 2) not null, `estado_producto` varchar(20) not null default 'activo', `destacado` tinyint(1) not null default '0', `imagen_producto` varchar(255) null, `comentario_producto` varchar(255) null, `created_at` timestamp null, `updated_at` timestamp null) default character set utf8mb4 collate 'utf8mb4_unicode_ci';
alter table `producto` add constraint `producto_id_categoria_foreign` foreign key (`id_categoria`) references `categoria` (`id_categoria`);
alter table `producto` add constraint `producto_id_marca_foreign` foreign key (`id_marca`) references `marca` (`id_marca`);
alter table `producto` add constraint `producto_id_proveedor_foreign` foreign key (`id_proveedor`) references `proveedor` (`id_proveedor`);
alter table `producto` add unique `producto_sku_unique`(`sku`);
create table `carrito` (`id_carrito` bigint unsigned not null auto_increment primary key, `id_cliente` bigint unsigned not null, `fecha_agregado` date not null, `created_at` timestamp null, `updated_at` timestamp null) default character set utf8mb4 collate 'utf8mb4_unicode_ci';
alter table `carrito` add constraint `carrito_id_cliente_foreign` foreign key (`id_cliente`) references `cliente` (`id_cliente`) on delete cascade;
alter table `carrito` add unique `carrito_id_cliente_unique`(`id_cliente`);
create table `detalle_carrito` (`id_detalle_carrito` bigint unsigned not null auto_increment primary key, `id_carrito` bigint unsigned not null, `id_producto` bigint unsigned not null, `cantidad` int unsigned not null, `precio_unitario` decimal(12, 2) not null, `subtotal` decimal(12, 2) not null, `created_at` timestamp null, `updated_at` timestamp null) default character set utf8mb4 collate 'utf8mb4_unicode_ci';
alter table `detalle_carrito` add unique `detalle_carrito_id_carrito_id_producto_unique`(`id_carrito`, `id_producto`);
alter table `detalle_carrito` add constraint `detalle_carrito_id_carrito_foreign` foreign key (`id_carrito`) references `carrito` (`id_carrito`) on delete cascade;
alter table `detalle_carrito` add constraint `detalle_carrito_id_producto_foreign` foreign key (`id_producto`) references `producto` (`id_producto`) on delete cascade;
create table `inventario` (`id_inventario` bigint unsigned not null auto_increment primary key, `id_producto` bigint unsigned not null, `cantidad_disponible` int unsigned not null default '0', `cantidad_minima` int unsigned not null default '3', `created_at` timestamp null, `updated_at` timestamp null) default character set utf8mb4 collate 'utf8mb4_unicode_ci';
alter table `inventario` add constraint `inventario_id_producto_foreign` foreign key (`id_producto`) references `producto` (`id_producto`) on delete cascade;
alter table `inventario` add unique `inventario_id_producto_unique`(`id_producto`);
create table `pedido` (`id_pedido` bigint unsigned not null auto_increment primary key, `id_cliente` bigint unsigned not null, `fecha` datetime not null, `estado` enum('pendiente', 'programado', 'en_curso', 'entregado', 'cancelado') not null default 'pendiente', `total` decimal(12, 2) not null, `direccion_envio` varchar(150) null, `ciudad_envio` varchar(60) null, `notas` varchar(255) null, `created_at` timestamp null, `updated_at` timestamp null) default character set utf8mb4 collate 'utf8mb4_unicode_ci';
alter table `pedido` add index `pedido_fecha_index`(`fecha`);
alter table `pedido` add constraint `pedido_id_cliente_foreign` foreign key (`id_cliente`) references `cliente` (`id_cliente`) on delete cascade;
create table `detalle_pedido` (`id_detalle_pedido` bigint unsigned not null auto_increment primary key, `id_pedido` bigint unsigned not null, `id_producto` bigint unsigned not null, `cantidad` int unsigned not null, `precio_unitario` decimal(12, 2) not null, `sub_total` decimal(12, 2) not null, `created_at` timestamp null, `updated_at` timestamp null) default character set utf8mb4 collate 'utf8mb4_unicode_ci';
alter table `detalle_pedido` add constraint `detalle_pedido_id_pedido_foreign` foreign key (`id_pedido`) references `pedido` (`id_pedido`) on delete cascade;
alter table `detalle_pedido` add constraint `detalle_pedido_id_producto_foreign` foreign key (`id_producto`) references `producto` (`id_producto`) on delete restrict;
create table `factura` (`id_factura` bigint unsigned not null auto_increment primary key, `id_pedido` bigint unsigned not null, `numero_factura` varchar(20) not null, `fecha_factura` datetime not null, `subtotal` decimal(12, 2) not null, `impuesto` decimal(12, 2) not null, `total_factura` decimal(12, 2) not null, `estado_factura` varchar(20) not null, `pago` decimal(12, 2) not null, `metodo_pago` varchar(50) not null, `created_at` timestamp null, `updated_at` timestamp null) default character set utf8mb4 collate 'utf8mb4_unicode_ci';
alter table `factura` add constraint `factura_id_pedido_foreign` foreign key (`id_pedido`) references `pedido` (`id_pedido`) on delete cascade;
alter table `factura` add unique `factura_id_pedido_unique`(`id_pedido`);
alter table `factura` add unique `factura_numero_factura_unique`(`numero_factura`);
create table `producto_talla` (`id_producto_talla` bigint unsigned not null auto_increment primary key, `id_producto` bigint unsigned not null, `talla` varchar(10) not null, `cantidad_disponible` int unsigned not null default '0', `orden` tinyint unsigned not null default '0', `created_at` timestamp null, `updated_at` timestamp null) default character set utf8mb4 collate 'utf8mb4_unicode_ci';
alter table `producto_talla` add unique `producto_talla_id_producto_talla_unique`(`id_producto`, `talla`);
alter table `producto_talla` add constraint `producto_talla_id_producto_foreign` foreign key (`id_producto`) references `producto` (`id_producto`) on delete cascade;
create table `producto_imagen` (`id_producto_imagen` bigint unsigned not null auto_increment primary key, `id_producto` bigint unsigned not null, `ruta` varchar(255) not null, `orden` tinyint unsigned not null default '0', `created_at` timestamp null, `updated_at` timestamp null) default character set utf8mb4 collate 'utf8mb4_unicode_ci';
alter table `producto_imagen` add constraint `producto_imagen_id_producto_foreign` foreign key (`id_producto`) references `producto` (`id_producto`) on delete cascade;
alter table `detalle_carrito` add `talla` varchar(10) null after `id_producto`;
alter table `detalle_carrito` add unique `detalle_carrito_producto_talla_unique`(`id_carrito`, `id_producto`, `talla`);
alter table `detalle_carrito` drop index `detalle_carrito_id_carrito_id_producto_unique`;
alter table `detalle_pedido` add `talla` varchar(10) null after `id_producto`;
alter table `producto_imagen` add `tipo` varchar(10) not null default 'galeria' after `ruta`;
alter table `producto_imagen` add index `producto_imagen_id_producto_tipo_index`(`id_producto`, `tipo`);
alter table `producto_imagen` add `ancho` int unsigned null;
alter table `producto_imagen` add `alto` int unsigned null;
alter table `producto_imagen` add `peso_bytes` int unsigned null;
alter table `producto_imagen` add `camara` varchar(80) null;
alter table `producto_imagen` add `fecha_toma` varchar(30) null;
create table `etiqueta` (`id_etiqueta` bigint unsigned not null auto_increment primary key, `nombre` varchar(40) not null, `slug` varchar(50) not null, `created_at` timestamp null, `updated_at` timestamp null) default character set utf8mb4 collate 'utf8mb4_unicode_ci';
alter table `etiqueta` add unique `etiqueta_slug_unique`(`slug`);
create table `producto_etiqueta` (`id_producto` bigint unsigned not null, `id_etiqueta` bigint unsigned not null, primary key (`id_producto`, `id_etiqueta`)) default character set utf8mb4 collate 'utf8mb4_unicode_ci';
alter table `producto_etiqueta` add constraint `producto_etiqueta_id_producto_foreign` foreign key (`id_producto`) references `producto` (`id_producto`) on delete cascade;
alter table `producto_etiqueta` add constraint `producto_etiqueta_id_etiqueta_foreign` foreign key (`id_etiqueta`) references `etiqueta` (`id_etiqueta`) on delete cascade;
create table `notifications` (`id` char(36) not null, `type` varchar(255) not null, `notifiable_type` varchar(255) not null, `notifiable_id` bigint unsigned not null, `data` text not null, `read_at` timestamp null, `created_at` timestamp null, `updated_at` timestamp null, primary key (`id`)) default character set utf8mb4 collate 'utf8mb4_unicode_ci';
alter table `notifications` add index `notifications_notifiable_type_notifiable_id_index`(`notifiable_type`, `notifiable_id`);

-- Datos de prueba

-- categoria (6 filas)
INSERT INTO `categoria` (`id_categoria`, `nombre_categoria`, `descripcion_categoria`, `created_at`, `updated_at`) VALUES
(1, 'Cascos', 'Cascos integrales, modulares y deportivos con certificación ECE 22.06 / DOT.', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(2, 'Guantes', 'Guantes de pista, turismo y urbanos con protecciones y materiales técnicos.', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(3, 'Chaquetas', 'Chaquetas de cuero y textiles con protecciones CE nivel 2.', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(4, 'Impermeables', 'Trajes y prendas impermeables para rodar bajo la lluvia.', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(5, 'Botas', 'Botas de pista, touring y urbanas con refuerzos de tobillo.', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(6, 'Accesorios', 'Intercomunicadores, baúles, visores y complementos premium.', '2026-12-02 20:01:26', '2026-12-02 20:01:26');

-- cliente (8 filas)
INSERT INTO `cliente` (`id_cliente`, `id_usuario`, `documento`, `nombre_cliente`, `apellido_cliente`, `email`, `telefono`, `direccion`, `ciudad`, `created_at`, `updated_at`) VALUES
(1, 3, '1019876543', 'Juan', 'Pérez', 'juan.perez@correo.co', '3105556677', 'Cra. 15 # 93-60, Apto 402', 'Bogotá', '2026-12-02 20:01:25', '2026-12-02 20:01:25'),
(2, 4, '52345678', 'María', 'Torres', 'maria.torres@correo.co', '3157778899', 'Calle 10 # 43-21', 'Medellín', '2026-12-02 20:01:25', '2026-12-02 20:01:25'),
(3, 5, '80123456', 'Santiago', 'López', 'santiago.lopez@correo.co', '3204445566', 'Av. 6N # 23-45', 'Cali', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(4, NULL, NULL, 'Laura', 'Gómez', 'laura.gomez@correo.co', '3228273336', 'Calle 121 # 64-78', 'Bogotá', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(5, NULL, NULL, 'Felipe', 'Castro', 'felipe.castro@correo.co', '3136691060', 'Calle 112 # 63-67', 'Bucaramanga', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(6, NULL, NULL, 'Valentina', 'Ruiz', 'valentina.ruiz@correo.co', '3170856133', 'Calle 16 # 89-47', 'Barranquilla', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(7, NULL, NULL, 'Daniel', 'Moreno', 'daniel.moreno@correo.co', '3147170998', 'Calle 46 # 29-22', 'Bogotá', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(8, NULL, NULL, 'Natalia', 'Vargas', 'natalia.vargas@correo.co', '3170464249', 'Calle 64 # 18-88', 'Pereira', '2026-12-02 20:01:26', '2026-12-02 20:01:26');

-- detalle_pedido (172 filas)
INSERT INTO `detalle_pedido` (`id_detalle_pedido`, `id_pedido`, `id_producto`, `cantidad`, `precio_unitario`, `sub_total`, `created_at`, `updated_at`, `talla`) VALUES
(1, 1, 23, 2, 189000, 378000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'Única'),
(2, 2, 2, 2, 2990000, 5980000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'L'),
(3, 2, 3, 1, 4490000, 4490000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'L'),
(4, 2, 12, 1, 1999000, 1999000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'M'),
(5, 3, 17, 2, 790000, 1580000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'M'),
(6, 3, 18, 1, 1690000, 1690000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'M'),
(7, 3, 21, 2, 1890000, 3780000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'Única'),
(8, 4, 3, 1, 4490000, 4490000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'S'),
(9, 4, 21, 1, 1890000, 1890000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'Única'),
(10, 5, 19, 1, 2390000, 2390000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'M'),
(11, 5, 22, 2, 2190000, 4380000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'Única'),
(12, 6, 10, 1, 4590000, 4590000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'L'),
(13, 6, 15, 1, 489000, 489000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'L'),
(14, 6, 19, 1, 2390000, 2390000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'S'),
(15, 7, 13, 2, 2190000, 4380000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'M'),
(16, 8, 3, 2, 4490000, 8980000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'M'),
(17, 9, 8, 1, 749000, 749000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'XL'),
(18, 9, 9, 1, 389000, 389000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'XL'),
(19, 9, 23, 1, 189000, 189000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'Única'),
(20, 10, 1, 1, 4290000, 4290000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'M'),
(21, 10, 15, 1, 489000, 489000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'M'),
(22, 10, 19, 1, 2390000, 2390000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'M'),
(23, 11, 6, 1, 1590000, 1590000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'S'),
(24, 11, 8, 1, 749000, 749000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'XL'),
(25, 11, 16, 2, 589000, 1178000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'M'),
(26, 12, 13, 1, 2190000, 2190000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'XL'),
(27, 13, 3, 1, 4490000, 4490000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'XL'),
(28, 13, 5, 2, 2490000, 4980000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'M'),
(29, 13, 14, 1, 389000, 389000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'S'),
(30, 14, 1, 1, 4290000, 4290000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'S'),
(31, 14, 8, 1, 749000, 749000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'L'),
(32, 14, 20, 1, 2590000, 2590000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'S'),
(33, 15, 8, 1, 749000, 749000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'XL'),
(34, 15, 14, 2, 389000, 778000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'M'),
(35, 15, 24, 1, 690000, 690000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'Única'),
(36, 16, 14, 1, 389000, 389000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'S'),
(37, 17, 12, 1, 1999000, 1999000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'S'),
(38, 17, 13, 1, 2190000, 2190000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'XL'),
(39, 17, 18, 1, 1690000, 1690000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'XL'),
(40, 18, 5, 1, 2490000, 2490000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'S'),
(41, 19, 16, 1, 589000, 589000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'M'),
(42, 20, 1, 1, 4290000, 4290000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'M'),
(43, 20, 6, 1, 1590000, 1590000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'M'),
(44, 20, 21, 1, 1890000, 1890000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'Única'),
(45, 21, 10, 1, 4590000, 4590000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'XL'),
(46, 22, 17, 1, 790000, 790000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'S'),
(47, 23, 2, 1, 2990000, 2990000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'L'),
(48, 24, 11, 1, 1390000, 1390000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'L'),
(49, 24, 13, 1, 2190000, 2190000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'L'),
(50, 24, 23, 1, 189000, 189000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'Única'),
(51, 25, 5, 1, 2490000, 2490000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'S'),
(52, 25, 14, 1, 389000, 389000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'M'),
(53, 25, 24, 2, 690000, 1380000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'Única'),
(54, 26, 6, 2, 1590000, 3180000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'L'),
(55, 26, 19, 1, 2390000, 2390000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'L'),
(56, 26, 23, 1, 189000, 189000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'Única'),
(57, 27, 17, 1, 790000, 790000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'L'),
(58, 28, 3, 2, 4490000, 8980000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'M'),
(59, 28, 16, 1, 589000, 589000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'S'),
(60, 29, 2, 1, 2990000, 2990000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'S'),
(61, 29, 19, 1, 2390000, 2390000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'L'),
(62, 30, 15, 1, 489000, 489000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'M'),
(63, 31, 6, 1, 1590000, 1590000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'XL'),
(64, 32, 6, 1, 1590000, 1590000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'XL'),
(65, 32, 14, 2, 389000, 778000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'M'),
(66, 32, 24, 1, 690000, 690000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'Única'),
(67, 33, 16, 2, 589000, 1178000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'M'),
(68, 33, 21, 2, 1890000, 3780000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'Única'),
(69, 33, 23, 2, 189000, 378000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'Única'),
(70, 34, 21, 2, 1890000, 3780000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'Única'),
(71, 35, 14, 2, 389000, 778000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'XL'),
(72, 35, 16, 1, 589000, 589000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'S'),
(73, 35, 23, 1, 189000, 189000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'Única'),
(74, 36, 12, 1, 1999000, 1999000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'XL'),
(75, 37, 16, 1, 589000, 589000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'S'),
(76, 38, 5, 1, 2490000, 2490000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'M'),
(77, 38, 7, 1, 1890000, 1890000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'S'),
(78, 38, 9, 1, 389000, 389000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'S'),
(79, 39, 3, 1, 4490000, 4490000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'L'),
(80, 39, 18, 1, 1690000, 1690000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'XL'),
(81, 40, 6, 1, 1590000, 1590000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'L'),
(82, 40, 19, 1, 2390000, 2390000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'M'),
(83, 41, 2, 1, 2990000, 2990000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'S'),
(84, 42, 14, 1, 389000, 389000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'XL'),
(85, 42, 16, 1, 589000, 589000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'M'),
(86, 42, 18, 1, 1690000, 1690000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'L'),
(87, 43, 4, 1, 1690000, 1690000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'M'),
(88, 43, 7, 1, 1890000, 1890000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'S'),
(89, 43, 23, 1, 189000, 189000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'Única'),
(90, 44, 17, 1, 790000, 790000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'XL'),
(91, 44, 20, 1, 2590000, 2590000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'M'),
(92, 45, 4, 1, 1690000, 1690000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'XL'),
(93, 45, 12, 2, 1999000, 3998000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'M'),
(94, 45, 16, 1, 589000, 589000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'S'),
(95, 46, 2, 2, 2990000, 5980000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'L'),
(96, 46, 18, 2, 1690000, 3380000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'S'),
(97, 46, 20, 1, 2590000, 2590000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'L'),
(98, 47, 3, 2, 4490000, 8980000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'L'),
(99, 47, 13, 1, 2190000, 2190000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'M'),
(100, 47, 17, 1, 790000, 790000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'M');
INSERT INTO `detalle_pedido` (`id_detalle_pedido`, `id_pedido`, `id_producto`, `cantidad`, `precio_unitario`, `sub_total`, `created_at`, `updated_at`, `talla`) VALUES
(101, 48, 8, 1, 749000, 749000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'L'),
(102, 48, 15, 1, 489000, 489000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'XL'),
(103, 49, 7, 1, 1890000, 1890000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'S'),
(104, 50, 10, 1, 4590000, 4590000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'L'),
(105, 50, 13, 1, 2190000, 2190000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'M'),
(106, 51, 19, 1, 2390000, 2390000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'M'),
(107, 52, 2, 2, 2990000, 5980000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'XL'),
(108, 52, 18, 2, 1690000, 3380000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'XL'),
(109, 53, 9, 1, 389000, 389000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'S'),
(110, 53, 11, 1, 1390000, 1390000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'M'),
(111, 53, 21, 1, 1890000, 1890000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'Única'),
(112, 54, 21, 1, 1890000, 1890000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'Única'),
(113, 55, 15, 1, 489000, 489000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'S'),
(114, 55, 18, 1, 1690000, 1690000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'M'),
(115, 55, 20, 2, 2590000, 5180000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'XL'),
(116, 56, 19, 1, 2390000, 2390000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'L'),
(117, 56, 24, 1, 690000, 690000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'Única'),
(118, 57, 16, 1, 589000, 589000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'M'),
(119, 57, 22, 2, 2190000, 4380000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'Única'),
(120, 58, 2, 1, 2990000, 2990000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'L'),
(121, 58, 10, 1, 4590000, 4590000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'S'),
(122, 58, 12, 1, 1999000, 1999000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'M'),
(123, 59, 2, 1, 2990000, 2990000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'S'),
(124, 59, 22, 1, 2190000, 2190000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'Única'),
(125, 60, 19, 2, 2390000, 4780000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'M'),
(126, 61, 1, 1, 4290000, 4290000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'L'),
(127, 61, 12, 1, 1999000, 1999000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'XL'),
(128, 61, 24, 2, 690000, 1380000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'Única'),
(129, 62, 9, 1, 389000, 389000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'XL'),
(130, 62, 16, 1, 589000, 589000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'L'),
(131, 63, 24, 2, 690000, 1380000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'Única'),
(132, 64, 6, 2, 1590000, 3180000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'L'),
(133, 64, 7, 1, 1890000, 1890000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'XL'),
(134, 64, 24, 1, 690000, 690000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'Única'),
(135, 65, 10, 1, 4590000, 4590000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'XL'),
(136, 65, 19, 1, 2390000, 2390000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'XL'),
(137, 65, 22, 1, 2190000, 2190000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'Única'),
(138, 66, 13, 1, 2190000, 2190000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'XL'),
(139, 67, 17, 1, 790000, 790000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'S'),
(140, 68, 10, 1, 4590000, 4590000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'XL'),
(141, 68, 11, 2, 1390000, 2780000, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'L'),
(142, 69, 6, 1, 1590000, 1590000, '2026-12-02 20:01:27', '2026-12-02 20:01:27', 'M'),
(143, 69, 13, 1, 2190000, 2190000, '2026-12-02 20:01:27', '2026-12-02 20:01:27', 'M'),
(144, 70, 15, 1, 489000, 489000, '2026-12-02 20:01:27', '2026-12-02 20:01:27', 'XL'),
(145, 71, 18, 1, 1690000, 1690000, '2026-12-02 20:01:27', '2026-12-02 20:01:27', 'L'),
(146, 72, 15, 1, 489000, 489000, '2026-12-02 20:01:27', '2026-12-02 20:01:27', 'M'),
(147, 72, 17, 1, 790000, 790000, '2026-12-02 20:01:27', '2026-12-02 20:01:27', 'XL'),
(148, 73, 1, 1, 4290000, 4290000, '2026-12-02 20:01:27', '2026-12-02 20:01:27', 'L'),
(149, 73, 6, 1, 1590000, 1590000, '2026-12-02 20:01:27', '2026-12-02 20:01:27', 'XL'),
(150, 73, 22, 1, 2190000, 2190000, '2026-12-02 20:01:27', '2026-12-02 20:01:27', 'Única'),
(151, 74, 20, 1, 2590000, 2590000, '2026-12-02 20:01:27', '2026-12-02 20:01:27', 'M'),
(152, 75, 2, 2, 2990000, 5980000, '2026-12-02 20:01:27', '2026-12-02 20:01:27', 'M'),
(153, 75, 24, 1, 690000, 690000, '2026-12-02 20:01:27', '2026-12-02 20:01:27', 'Única'),
(154, 76, 22, 1, 2190000, 2190000, '2026-12-02 20:01:27', '2026-12-02 20:01:27', 'Única'),
(155, 77, 13, 2, 2190000, 4380000, '2026-12-02 20:01:27', '2026-12-02 20:01:27', 'XL'),
(156, 78, 13, 1, 2190000, 2190000, '2026-12-02 20:01:27', '2026-12-02 20:01:27', 'M'),
(157, 79, 1, 1, 4290000, 4290000, '2026-12-02 20:01:27', '2026-12-02 20:01:27', 'M'),
(158, 79, 2, 1, 2990000, 2990000, '2026-12-02 20:01:27', '2026-12-02 20:01:27', 'S'),
(159, 79, 11, 1, 1390000, 1390000, '2026-12-02 20:01:27', '2026-12-02 20:01:27', 'S'),
(160, 80, 14, 1, 389000, 389000, '2026-12-02 20:01:27', '2026-12-02 20:01:27', 'S'),
(161, 80, 20, 1, 2590000, 2590000, '2026-12-02 20:01:27', '2026-12-02 20:01:27', 'M'),
(162, 81, 2, 1, 2990000, 2990000, '2026-12-02 20:01:27', '2026-12-02 20:01:27', 'XL'),
(163, 81, 22, 1, 2190000, 2190000, '2026-12-02 20:01:27', '2026-12-02 20:01:27', 'Única'),
(164, 81, 23, 1, 189000, 189000, '2026-12-02 20:01:27', '2026-12-02 20:01:27', 'Única'),
(165, 82, 21, 1, 1890000, 1890000, '2026-12-02 20:01:27', '2026-12-02 20:01:27', 'Única'),
(166, 83, 13, 1, 2190000, 2190000, '2026-12-02 20:01:27', '2026-12-02 20:01:27', 'M'),
(167, 83, 18, 2, 1690000, 3380000, '2026-12-02 20:01:27', '2026-12-02 20:01:27', 'M'),
(168, 84, 2, 2, 2990000, 5980000, '2026-12-02 20:01:27', '2026-12-02 20:01:27', 'M'),
(169, 84, 11, 2, 1390000, 2780000, '2026-12-02 20:01:27', '2026-12-02 20:01:27', 'L'),
(170, 85, 8, 2, 749000, 1498000, '2026-12-02 20:01:27', '2026-12-02 20:01:27', 'M'),
(171, 85, 9, 2, 389000, 778000, '2026-12-02 20:01:27', '2026-12-02 20:01:27', 'S'),
(172, 85, 14, 1, 389000, 389000, '2026-12-02 20:01:27', '2026-12-02 20:01:27', 'L');

-- factura (85 filas)
INSERT INTO `factura` (`id_factura`, `id_pedido`, `numero_factura`, `fecha_factura`, `subtotal`, `impuesto`, `total_factura`, `estado_factura`, `pago`, `metodo_pago`, `created_at`, `updated_at`) VALUES
(1, 1, 'FE-000001', '2026-11-12 18:39:00', 317647.06, 60352.94, 378000, 'pagada', 378000, 'tarjeta', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(2, 2, 'FE-000002', '2026-11-27 12:43:00', 10478151.26, 1990848.74, 12469000, 'pendiente', 0, 'contraentrega', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(3, 3, 'FE-000003', '2026-08-18 21:24:00', 5924369.75, 1125630.25, 7050000, 'pagada', 7050000, 'tarjeta', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(4, 4, 'FE-000004', '2026-11-23 18:27:00', 5361344.54, 1018655.46, 6380000, 'pagada', 6380000, 'tarjeta', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(5, 5, 'FE-000005', '2026-10-27 13:14:00', 5689075.63, 1080924.37, 6770000, 'pagada', 6770000, 'pse', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(6, 6, 'FE-000006', '2026-10-18 14:29:00', 6276470.59, 1192529.41, 7469000, 'pagada', 7469000, 'contraentrega', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(7, 7, 'FE-000007', '2026-08-16 20:51:00', 3680672.27, 699327.73, 4380000, 'pagada', 4380000, 'nequi', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(8, 8, 'FE-000008', '2026-08-09 09:28:00', 7546218.49, 1433781.51, 8980000, 'pagada', 8980000, 'contraentrega', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(9, 9, 'FE-000009', '2026-10-18 08:35:00', 1115126.05, 211873.95, 1327000, 'pagada', 1327000, 'tarjeta', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(10, 10, 'FE-000010', '2026-10-31 12:36:00', 6024369.75, 1144630.25, 7169000, 'pagada', 7169000, 'pse', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(11, 11, 'FE-000011', '2026-08-05 13:16:00', 2955462.18, 561537.82, 3517000, 'pagada', 3517000, 'pse', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(12, 12, 'FE-000012', '2026-10-12 09:45:00', 1840336.13, 349663.87, 2190000, 'pagada', 2190000, 'contraentrega', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(13, 13, 'FE-000013', '2026-11-27 19:04:00', 8284873.95, 1574126.05, 9859000, 'pagada', 9859000, 'tarjeta', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(14, 14, 'FE-000014', '2026-11-05 16:54:00', 6410924.37, 1218075.63, 7629000, 'pagada', 7629000, 'tarjeta', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(15, 15, 'FE-000015', '2026-09-03 18:33:00', 1863025.21, 353974.79, 2217000, 'pagada', 2217000, 'pse', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(16, 16, 'FE-000016', '2026-09-13 11:24:00', 326890.76, 62109.24, 389000, 'pagada', 389000, 'tarjeta', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(17, 17, 'FE-000017', '2026-08-26 21:11:00', 4940336.13, 938663.87, 5879000, 'anulada', 5879000, 'tarjeta', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(18, 18, 'FE-000018', '2026-10-01 08:03:00', 2092436.97, 397563.03, 2490000, 'pagada', 2490000, 'contraentrega', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(19, 19, 'FE-000019', '2026-09-21 20:35:00', 494957.98, 94042.02, 589000, 'pagada', 589000, 'nequi', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(20, 20, 'FE-000020', '2026-08-20 08:07:00', 6529411.76, 1240588.24, 7770000, 'pagada', 7770000, 'contraentrega', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(21, 21, 'FE-000021', '2026-10-16 12:07:00', 3857142.86, 732857.14, 4590000, 'pagada', 4590000, 'nequi', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(22, 22, 'FE-000022', '2026-11-27 09:25:00', 663865.55, 126134.45, 790000, 'pagada', 790000, 'tarjeta', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(23, 23, 'FE-000023', '2026-11-27 12:44:00', 2512605.04, 477394.96, 2990000, 'pagada', 2990000, 'pse', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(24, 24, 'FE-000024', '2026-08-18 15:21:00', 3167226.89, 601773.11, 3769000, 'pagada', 3769000, 'tarjeta', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(25, 25, 'FE-000025', '2026-10-22 16:46:00', 3578991.6, 680008.4, 4259000, 'pagada', 4259000, 'contraentrega', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(26, 26, 'FE-000026', '2026-10-09 13:47:00', 4839495.8, 919504.2, 5759000, 'pagada', 5759000, 'nequi', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(27, 27, 'FE-000027', '2026-09-14 09:55:00', 663865.55, 126134.45, 790000, 'pagada', 790000, 'tarjeta', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(28, 28, 'FE-000028', '2026-10-19 15:16:00', 8041176.47, 1527823.53, 9569000, 'pagada', 9569000, 'tarjeta', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(29, 29, 'FE-000029', '2026-11-23 17:36:00', 4521008.4, 858991.6, 5380000, 'pagada', 5380000, 'nequi', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(30, 30, 'FE-000030', '2026-09-10 16:26:00', 410924.37, 78075.63, 489000, 'pagada', 489000, 'contraentrega', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(31, 31, 'FE-000031', '2026-10-28 14:06:00', 1336134.45, 253865.55, 1590000, 'pagada', 1590000, 'pse', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(32, 32, 'FE-000032', '2026-10-04 19:13:00', 2569747.9, 488252.1, 3058000, 'pagada', 3058000, 'nequi', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(33, 33, 'FE-000033', '2026-10-07 17:23:00', 4484033.61, 851966.39, 5336000, 'pagada', 5336000, 'nequi', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(34, 34, 'FE-000034', '2026-09-08 12:09:00', 3176470.59, 603529.41, 3780000, 'pagada', 3780000, 'tarjeta', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(35, 35, 'FE-000035', '2026-09-22 17:41:00', 1307563.03, 248436.97, 1556000, 'pagada', 1556000, 'nequi', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(36, 36, 'FE-000036', '2026-09-17 12:45:00', 1679831.93, 319168.07, 1999000, 'anulada', 1999000, 'tarjeta', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(37, 37, 'FE-000037', '2026-10-20 17:21:00', 494957.98, 94042.02, 589000, 'pagada', 589000, 'contraentrega', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(38, 38, 'FE-000038', '2026-11-15 20:05:00', 4007563.03, 761436.97, 4769000, 'pagada', 4769000, 'pse', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(39, 39, 'FE-000039', '2026-08-05 10:50:00', 5193277.31, 986722.69, 6180000, 'pagada', 6180000, 'nequi', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(40, 40, 'FE-000040', '2026-09-28 08:18:00', 3344537.82, 635462.18, 3980000, 'pagada', 3980000, 'contraentrega', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(41, 41, 'FE-000041', '2026-09-11 16:16:00', 2512605.04, 477394.96, 2990000, 'pagada', 2990000, 'tarjeta', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(42, 42, 'FE-000042', '2026-11-13 16:37:00', 2242016.81, 425983.19, 2668000, 'pagada', 2668000, 'pse', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(43, 43, 'FE-000043', '2026-11-30 14:52:00', 3167226.89, 601773.11, 3769000, 'pagada', 3769000, 'nequi', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(44, 44, 'FE-000044', '2026-11-08 13:14:00', 2840336.13, 539663.87, 3380000, 'pagada', 3380000, 'pse', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(45, 45, 'FE-000045', '2026-09-05 13:26:00', 5274789.92, 1002210.08, 6277000, 'pagada', 6277000, 'contraentrega', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(46, 46, 'FE-000046', '2026-09-27 20:37:00', 10042016.81, 1907983.19, 11950000, 'anulada', 11950000, 'nequi', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(47, 47, 'FE-000047', '2026-10-07 08:03:00', 10050420.17, 1909579.83, 11960000, 'pagada', 11960000, 'contraentrega', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(48, 48, 'FE-000048', '2026-10-08 16:51:00', 1040336.13, 197663.87, 1238000, 'pagada', 1238000, 'pse', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(49, 49, 'FE-000049', '2026-11-03 14:19:00', 1588235.29, 301764.71, 1890000, 'anulada', 0, 'contraentrega', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(50, 50, 'FE-000050', '2026-09-17 15:24:00', 5697478.99, 1082521.01, 6780000, 'pagada', 6780000, 'tarjeta', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(51, 51, 'FE-000051', '2026-11-27 10:48:00', 2008403.36, 381596.64, 2390000, 'pagada', 2390000, 'nequi', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(52, 52, 'FE-000052', '2026-10-09 19:21:00', 7865546.22, 1494453.78, 9360000, 'pagada', 9360000, 'pse', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(53, 53, 'FE-000053', '2026-09-07 11:59:00', 3083193.28, 585806.72, 3669000, 'pagada', 3669000, 'tarjeta', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(54, 54, 'FE-000054', '2026-10-17 17:35:00', 1588235.29, 301764.71, 1890000, 'pagada', 1890000, 'tarjeta', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(55, 55, 'FE-000055', '2026-10-28 15:20:00', 6184033.61, 1174966.39, 7359000, 'pagada', 7359000, 'contraentrega', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(56, 56, 'FE-000056', '2026-09-12 16:38:00', 2588235.29, 491764.71, 3080000, 'pagada', 3080000, 'pse', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(57, 57, 'FE-000057', '2026-09-30 08:55:00', 4175630.25, 793369.75, 4969000, 'pagada', 4969000, 'contraentrega', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(58, 58, 'FE-000058', '2026-09-01 11:32:00', 8049579.83, 1529420.17, 9579000, 'pagada', 9579000, 'contraentrega', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(59, 59, 'FE-000059', '2026-10-18 14:44:00', 4352941.18, 827058.82, 5180000, 'anulada', 5180000, 'tarjeta', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(60, 60, 'FE-000060', '2026-08-28 15:20:00', 4016806.72, 763193.28, 4780000, 'pagada', 4780000, 'tarjeta', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(61, 61, 'FE-000061', '2026-10-12 11:38:00', 6444537.82, 1224462.18, 7669000, 'pagada', 7669000, 'nequi', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(62, 62, 'FE-000062', '2026-08-29 09:23:00', 821848.74, 156151.26, 978000, 'pagada', 978000, 'contraentrega', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(63, 63, 'FE-000063', '2026-09-20 21:40:00', 1159663.87, 220336.13, 1380000, 'pagada', 1380000, 'tarjeta', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(64, 64, 'FE-000064', '2026-09-03 13:13:00', 4840336.13, 919663.87, 5760000, 'pagada', 5760000, 'tarjeta', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(65, 65, 'FE-000065', '2026-09-06 09:02:00', 7705882.35, 1464117.65, 9170000, 'pagada', 9170000, 'contraentrega', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(66, 66, 'FE-000066', '2026-10-15 20:15:00', 1840336.13, 349663.87, 2190000, 'pagada', 2190000, 'tarjeta', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(67, 67, 'FE-000067', '2026-11-14 13:18:00', 663865.55, 126134.45, 790000, 'pagada', 790000, 'contraentrega', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(68, 68, 'FE-000068', '2026-10-12 14:54:00', 6193277.31, 1176722.69, 7370000, 'pagada', 7370000, 'nequi', '2026-12-02 20:01:27', '2026-12-02 20:01:27'),
(69, 69, 'FE-000069', '2026-10-23 12:47:00', 3176470.59, 603529.41, 3780000, 'pagada', 3780000, 'pse', '2026-12-02 20:01:27', '2026-12-02 20:01:27'),
(70, 70, 'FE-000070', '2026-09-27 17:36:00', 410924.37, 78075.63, 489000, 'pagada', 489000, 'nequi', '2026-12-02 20:01:27', '2026-12-02 20:01:27'),
(71, 71, 'FE-000071', '2026-09-08 15:32:00', 1420168.07, 269831.93, 1690000, 'pagada', 1690000, 'contraentrega', '2026-12-02 20:01:27', '2026-12-02 20:01:27'),
(72, 72, 'FE-000072', '2026-09-16 13:05:00', 1074789.92, 204210.08, 1279000, 'pagada', 1279000, 'nequi', '2026-12-02 20:01:27', '2026-12-02 20:01:27'),
(73, 73, 'FE-000073', '2026-09-20 09:42:00', 6781512.61, 1288487.39, 8070000, 'anulada', 8070000, 'tarjeta', '2026-12-02 20:01:27', '2026-12-02 20:01:27'),
(74, 74, 'FE-000074', '2026-09-02 16:20:00', 2176470.59, 413529.41, 2590000, 'pagada', 2590000, 'tarjeta', '2026-12-02 20:01:27', '2026-12-02 20:01:27'),
(75, 75, 'FE-000075', '2026-08-13 08:12:00', 5605042.02, 1064957.98, 6670000, 'pagada', 6670000, 'nequi', '2026-12-02 20:01:27', '2026-12-02 20:01:27'),
(76, 76, 'FE-000076', '2026-09-03 13:46:00', 1840336.13, 349663.87, 2190000, 'pagada', 2190000, 'tarjeta', '2026-12-02 20:01:27', '2026-12-02 20:01:27'),
(77, 77, 'FE-000077', '2026-10-02 10:30:00', 3680672.27, 699327.73, 4380000, 'pagada', 4380000, 'nequi', '2026-12-02 20:01:27', '2026-12-02 20:01:27'),
(78, 78, 'FE-000078', '2026-09-01 10:15:00', 1840336.13, 349663.87, 2190000, 'pagada', 2190000, 'contraentrega', '2026-12-02 20:01:27', '2026-12-02 20:01:27'),
(79, 79, 'FE-000079', '2026-10-10 13:17:00', 7285714.29, 1384285.71, 8670000, 'pagada', 8670000, 'nequi', '2026-12-02 20:01:27', '2026-12-02 20:01:27'),
(80, 80, 'FE-000080', '2026-10-07 21:41:00', 2503361.34, 475638.66, 2979000, 'pagada', 2979000, 'tarjeta', '2026-12-02 20:01:27', '2026-12-02 20:01:27'),
(81, 81, 'FE-000081', '2026-09-12 20:16:00', 4511764.71, 857235.29, 5369000, 'pagada', 5369000, 'pse', '2026-12-02 20:01:27', '2026-12-02 20:01:27'),
(82, 82, 'FE-000082', '2026-11-15 12:36:00', 1588235.29, 301764.71, 1890000, 'anulada', 0, 'contraentrega', '2026-12-02 20:01:27', '2026-12-02 20:01:27'),
(83, 83, 'FE-000083', '2026-11-09 14:56:00', 4680672.27, 889327.73, 5570000, 'pagada', 5570000, 'nequi', '2026-12-02 20:01:27', '2026-12-02 20:01:27'),
(84, 84, 'FE-000084', '2026-10-09 21:29:00', 7361344.54, 1398655.46, 8760000, 'pagada', 8760000, 'tarjeta', '2026-12-02 20:01:27', '2026-12-02 20:01:27'),
(85, 85, 'FE-000085', '2026-08-12 10:33:00', 2239495.8, 425504.2, 2665000, 'pagada', 2665000, 'contraentrega', '2026-12-02 20:01:27', '2026-12-02 20:01:27');

-- inventario (35 filas)
INSERT INTO `inventario` (`id_inventario`, `id_producto`, `cantidad_disponible`, `cantidad_minima`, `created_at`, `updated_at`) VALUES
(1, 1, 6, 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(2, 2, 4, 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(3, 3, 2, 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(4, 4, 12, 3, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(5, 5, 5, 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(6, 6, 10, 3, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(7, 7, 7, 3, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(8, 8, 0, 3, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(9, 9, 15, 4, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(10, 10, 3, 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(11, 11, 8, 3, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(12, 12, 5, 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(13, 13, 2, 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(14, 14, 20, 5, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(15, 15, 9, 4, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(16, 16, 4, 4, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(17, 17, 6, 3, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(18, 18, 6, 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(19, 19, 1, 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(20, 20, 4, 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(21, 21, 8, 3, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(22, 22, 3, 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(23, 23, 25, 6, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(24, 24, 0, 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(25, 25, 6, 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(26, 26, 10, 3, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(27, 27, 12, 4, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(28, 28, 8, 3, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(29, 29, 10, 3, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(30, 30, 4, 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(31, 31, 8, 3, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(32, 32, 4, 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(33, 33, 6, 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(34, 34, 6, 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(35, 35, 3, 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26');

-- marca (11 filas)
INSERT INTO `marca` (`id_marca`, `nombre_marca`, `descripcion_marca`, `created_at`, `updated_at`) VALUES
(1, 'Shoei', 'Cascos japoneses de gama alta.', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(2, 'AGV', 'Cascos italianos de competición.', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(3, 'Arai', 'Cascos artesanales japoneses.', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(4, 'LS2', 'Cascos con excelente relación calidad-precio.', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(5, 'Shark', 'Cascos franceses de diseño deportivo.', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(6, 'Alpinestars', 'Indumentaria técnica de competición.', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(7, 'Dainese', 'Protección italiana para motociclistas.', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(8, 'Rev\'It', 'Equipamiento holandés touring y urbano.', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(9, 'Givi', 'Baúles, maletas y accesorios de viaje.', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(10, 'Sena', 'Intercomunicadores Bluetooth.', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(11, 'Pinlock', 'Sistemas antiempañante para visores.', '2026-12-02 20:01:26', '2026-12-02 20:01:26');

-- pedido (85 filas)
INSERT INTO `pedido` (`id_pedido`, `id_cliente`, `fecha`, `estado`, `total`, `direccion_envio`, `ciudad_envio`, `notas`, `created_at`, `updated_at`) VALUES
(1, 8, '2026-11-12 18:39:00', 'entregado', 378000, 'Calle 64 # 18-88', 'Pereira', NULL, '2026-11-12 18:39:00', '2026-12-02 20:01:26'),
(2, 1, '2026-11-27 12:43:00', 'pendiente', 12469000, 'Cra. 15 # 93-60, Apto 402', 'Bogotá', NULL, '2026-11-27 12:43:00', '2026-12-02 20:01:26'),
(3, 2, '2026-08-18 21:24:00', 'entregado', 7050000, 'Calle 10 # 43-21', 'Medellín', NULL, '2026-08-18 21:24:00', '2026-12-02 20:01:26'),
(4, 4, '2026-11-23 18:27:00', 'entregado', 6380000, 'Calle 121 # 64-78', 'Bogotá', NULL, '2026-11-23 18:27:00', '2026-12-02 20:01:26'),
(5, 4, '2026-10-27 13:14:00', 'entregado', 6770000, 'Calle 121 # 64-78', 'Bogotá', NULL, '2026-10-27 13:14:00', '2026-12-02 20:01:26'),
(6, 6, '2026-10-18 14:29:00', 'entregado', 7469000, 'Calle 16 # 89-47', 'Barranquilla', NULL, '2026-10-18 14:29:00', '2026-12-02 20:01:26'),
(7, 7, '2026-08-16 20:51:00', 'entregado', 4380000, 'Calle 46 # 29-22', 'Bogotá', NULL, '2026-08-16 20:51:00', '2026-12-02 20:01:26'),
(8, 1, '2026-08-09 09:28:00', 'entregado', 8980000, 'Cra. 15 # 93-60, Apto 402', 'Bogotá', NULL, '2026-08-09 09:28:00', '2026-12-02 20:01:26'),
(9, 2, '2026-10-18 08:35:00', 'entregado', 1327000, 'Calle 10 # 43-21', 'Medellín', NULL, '2026-10-18 08:35:00', '2026-12-02 20:01:26'),
(10, 4, '2026-10-31 12:36:00', 'entregado', 7169000, 'Calle 121 # 64-78', 'Bogotá', NULL, '2026-10-31 12:36:00', '2026-12-02 20:01:26'),
(11, 2, '2026-08-05 13:16:00', 'entregado', 3517000, 'Calle 10 # 43-21', 'Medellín', NULL, '2026-08-05 13:16:00', '2026-12-02 20:01:26'),
(12, 3, '2026-10-12 09:45:00', 'entregado', 2190000, 'Av. 6N # 23-45', 'Cali', NULL, '2026-10-12 09:45:00', '2026-12-02 20:01:26'),
(13, 4, '2026-11-27 19:04:00', 'programado', 9859000, 'Calle 121 # 64-78', 'Bogotá', NULL, '2026-11-27 19:04:00', '2026-12-02 20:01:26'),
(14, 1, '2026-11-05 16:54:00', 'entregado', 7629000, 'Cra. 15 # 93-60, Apto 402', 'Bogotá', NULL, '2026-11-05 16:54:00', '2026-12-02 20:01:26'),
(15, 7, '2026-09-03 18:33:00', 'entregado', 2217000, 'Calle 46 # 29-22', 'Bogotá', NULL, '2026-09-03 18:33:00', '2026-12-02 20:01:26'),
(16, 3, '2026-09-13 11:24:00', 'entregado', 389000, 'Av. 6N # 23-45', 'Cali', NULL, '2026-09-13 11:24:00', '2026-12-02 20:01:26'),
(17, 3, '2026-08-26 21:11:00', 'cancelado', 5879000, 'Av. 6N # 23-45', 'Cali', NULL, '2026-08-26 21:11:00', '2026-12-02 20:01:26'),
(18, 8, '2026-10-01 08:03:00', 'entregado', 2490000, 'Calle 64 # 18-88', 'Pereira', NULL, '2026-10-01 08:03:00', '2026-12-02 20:01:26'),
(19, 3, '2026-09-21 20:35:00', 'entregado', 589000, 'Av. 6N # 23-45', 'Cali', NULL, '2026-09-21 20:35:00', '2026-12-02 20:01:26'),
(20, 2, '2026-08-20 08:07:00', 'entregado', 7770000, 'Calle 10 # 43-21', 'Medellín', NULL, '2026-08-20 08:07:00', '2026-12-02 20:01:26'),
(21, 6, '2026-10-16 12:07:00', 'entregado', 4590000, 'Calle 16 # 89-47', 'Barranquilla', NULL, '2026-10-16 12:07:00', '2026-12-02 20:01:26'),
(22, 7, '2026-11-27 09:25:00', 'programado', 790000, 'Calle 46 # 29-22', 'Bogotá', NULL, '2026-11-27 09:25:00', '2026-12-02 20:01:26'),
(23, 5, '2026-11-27 12:44:00', 'pendiente', 2990000, 'Calle 112 # 63-67', 'Bucaramanga', NULL, '2026-11-27 12:44:00', '2026-12-02 20:01:26'),
(24, 1, '2026-08-18 15:21:00', 'entregado', 3769000, 'Cra. 15 # 93-60, Apto 402', 'Bogotá', NULL, '2026-08-18 15:21:00', '2026-12-02 20:01:26'),
(25, 2, '2026-10-22 16:46:00', 'entregado', 4259000, 'Calle 10 # 43-21', 'Medellín', NULL, '2026-10-22 16:46:00', '2026-12-02 20:01:26'),
(26, 4, '2026-10-09 13:47:00', 'entregado', 5759000, 'Calle 121 # 64-78', 'Bogotá', NULL, '2026-10-09 13:47:00', '2026-12-02 20:01:26'),
(27, 7, '2026-09-14 09:55:00', 'entregado', 790000, 'Calle 46 # 29-22', 'Bogotá', NULL, '2026-09-14 09:55:00', '2026-12-02 20:01:26'),
(28, 4, '2026-10-19 15:16:00', 'entregado', 9569000, 'Calle 121 # 64-78', 'Bogotá', NULL, '2026-10-19 15:16:00', '2026-12-02 20:01:26'),
(29, 5, '2026-11-23 17:36:00', 'entregado', 5380000, 'Calle 112 # 63-67', 'Bucaramanga', NULL, '2026-11-23 17:36:00', '2026-12-02 20:01:26'),
(30, 1, '2026-09-10 16:26:00', 'entregado', 489000, 'Cra. 15 # 93-60, Apto 402', 'Bogotá', NULL, '2026-09-10 16:26:00', '2026-12-02 20:01:26'),
(31, 3, '2026-10-28 14:06:00', 'entregado', 1590000, 'Av. 6N # 23-45', 'Cali', NULL, '2026-10-28 14:06:00', '2026-12-02 20:01:26'),
(32, 1, '2026-10-04 19:13:00', 'entregado', 3058000, 'Cra. 15 # 93-60, Apto 402', 'Bogotá', NULL, '2026-10-04 19:13:00', '2026-12-02 20:01:26'),
(33, 6, '2026-10-07 17:23:00', 'entregado', 5336000, 'Calle 16 # 89-47', 'Barranquilla', NULL, '2026-10-07 17:23:00', '2026-12-02 20:01:26'),
(34, 8, '2026-09-08 12:09:00', 'entregado', 3780000, 'Calle 64 # 18-88', 'Pereira', NULL, '2026-09-08 12:09:00', '2026-12-02 20:01:26'),
(35, 7, '2026-09-22 17:41:00', 'entregado', 1556000, 'Calle 46 # 29-22', 'Bogotá', NULL, '2026-09-22 17:41:00', '2026-12-02 20:01:26'),
(36, 8, '2026-09-17 12:45:00', 'cancelado', 1999000, 'Calle 64 # 18-88', 'Pereira', NULL, '2026-09-17 12:45:00', '2026-12-02 20:01:26'),
(37, 3, '2026-10-20 17:21:00', 'entregado', 589000, 'Av. 6N # 23-45', 'Cali', NULL, '2026-10-20 17:21:00', '2026-12-02 20:01:26'),
(38, 6, '2026-11-15 20:05:00', 'entregado', 4769000, 'Calle 16 # 89-47', 'Barranquilla', NULL, '2026-11-15 20:05:00', '2026-12-02 20:01:26'),
(39, 1, '2026-08-05 10:50:00', 'entregado', 6180000, 'Cra. 15 # 93-60, Apto 402', 'Bogotá', NULL, '2026-08-05 10:50:00', '2026-12-02 20:01:26'),
(40, 5, '2026-09-28 08:18:00', 'entregado', 3980000, 'Calle 112 # 63-67', 'Bucaramanga', NULL, '2026-09-28 08:18:00', '2026-12-02 20:01:26'),
(41, 7, '2026-09-11 16:16:00', 'entregado', 2990000, 'Calle 46 # 29-22', 'Bogotá', NULL, '2026-09-11 16:16:00', '2026-12-02 20:01:26'),
(42, 6, '2026-11-13 16:37:00', 'entregado', 2668000, 'Calle 16 # 89-47', 'Barranquilla', NULL, '2026-11-13 16:37:00', '2026-12-02 20:01:26'),
(43, 4, '2026-11-30 14:52:00', 'programado', 3769000, 'Calle 121 # 64-78', 'Bogotá', NULL, '2026-11-30 14:52:00', '2026-12-02 20:01:26'),
(44, 7, '2026-11-08 13:14:00', 'entregado', 3380000, 'Calle 46 # 29-22', 'Bogotá', NULL, '2026-11-08 13:14:00', '2026-12-02 20:01:26'),
(45, 2, '2026-09-05 13:26:00', 'entregado', 6277000, 'Calle 10 # 43-21', 'Medellín', NULL, '2026-09-05 13:26:00', '2026-12-02 20:01:26'),
(46, 8, '2026-09-27 20:37:00', 'cancelado', 11950000, 'Calle 64 # 18-88', 'Pereira', NULL, '2026-09-27 20:37:00', '2026-12-02 20:01:26'),
(47, 6, '2026-10-07 08:03:00', 'entregado', 11960000, 'Calle 16 # 89-47', 'Barranquilla', NULL, '2026-10-07 08:03:00', '2026-12-02 20:01:26'),
(48, 8, '2026-10-08 16:51:00', 'entregado', 1238000, 'Calle 64 # 18-88', 'Pereira', NULL, '2026-10-08 16:51:00', '2026-12-02 20:01:26'),
(49, 5, '2026-11-03 14:19:00', 'cancelado', 1890000, 'Calle 112 # 63-67', 'Bucaramanga', NULL, '2026-11-03 14:19:00', '2026-12-02 20:01:26'),
(50, 1, '2026-09-17 15:24:00', 'entregado', 6780000, 'Cra. 15 # 93-60, Apto 402', 'Bogotá', NULL, '2026-09-17 15:24:00', '2026-12-02 20:01:26'),
(51, 4, '2026-11-27 10:48:00', 'en_curso', 2390000, 'Calle 121 # 64-78', 'Bogotá', NULL, '2026-11-27 10:48:00', '2026-12-02 20:01:26'),
(52, 1, '2026-10-09 19:21:00', 'entregado', 9360000, 'Cra. 15 # 93-60, Apto 402', 'Bogotá', NULL, '2026-10-09 19:21:00', '2026-12-02 20:01:26'),
(53, 8, '2026-09-07 11:59:00', 'entregado', 3669000, 'Calle 64 # 18-88', 'Pereira', NULL, '2026-09-07 11:59:00', '2026-12-02 20:01:26'),
(54, 3, '2026-10-17 17:35:00', 'entregado', 1890000, 'Av. 6N # 23-45', 'Cali', NULL, '2026-10-17 17:35:00', '2026-12-02 20:01:26'),
(55, 8, '2026-10-28 15:20:00', 'entregado', 7359000, 'Calle 64 # 18-88', 'Pereira', NULL, '2026-10-28 15:20:00', '2026-12-02 20:01:26'),
(56, 7, '2026-09-12 16:38:00', 'entregado', 3080000, 'Calle 46 # 29-22', 'Bogotá', NULL, '2026-09-12 16:38:00', '2026-12-02 20:01:26'),
(57, 7, '2026-09-30 08:55:00', 'entregado', 4969000, 'Calle 46 # 29-22', 'Bogotá', NULL, '2026-09-30 08:55:00', '2026-12-02 20:01:26'),
(58, 7, '2026-09-01 11:32:00', 'entregado', 9579000, 'Calle 46 # 29-22', 'Bogotá', NULL, '2026-09-01 11:32:00', '2026-12-02 20:01:26'),
(59, 7, '2026-10-18 14:44:00', 'cancelado', 5180000, 'Calle 46 # 29-22', 'Bogotá', NULL, '2026-10-18 14:44:00', '2026-12-02 20:01:26'),
(60, 5, '2026-08-28 15:20:00', 'entregado', 4780000, 'Calle 112 # 63-67', 'Bucaramanga', NULL, '2026-08-28 15:20:00', '2026-12-02 20:01:26'),
(61, 3, '2026-10-12 11:38:00', 'entregado', 7669000, 'Av. 6N # 23-45', 'Cali', NULL, '2026-10-12 11:38:00', '2026-12-02 20:01:26'),
(62, 2, '2026-08-29 09:23:00', 'entregado', 978000, 'Calle 10 # 43-21', 'Medellín', NULL, '2026-08-29 09:23:00', '2026-12-02 20:01:26'),
(63, 4, '2026-09-20 21:40:00', 'entregado', 1380000, 'Calle 121 # 64-78', 'Bogotá', NULL, '2026-09-20 21:40:00', '2026-12-02 20:01:26'),
(64, 1, '2026-09-03 13:13:00', 'entregado', 5760000, 'Cra. 15 # 93-60, Apto 402', 'Bogotá', NULL, '2026-09-03 13:13:00', '2026-12-02 20:01:26'),
(65, 2, '2026-09-06 09:02:00', 'entregado', 9170000, 'Calle 10 # 43-21', 'Medellín', NULL, '2026-09-06 09:02:00', '2026-12-02 20:01:26'),
(66, 2, '2026-10-15 20:15:00', 'entregado', 2190000, 'Calle 10 # 43-21', 'Medellín', NULL, '2026-10-15 20:15:00', '2026-12-02 20:01:26'),
(67, 4, '2026-11-14 13:18:00', 'entregado', 790000, 'Calle 121 # 64-78', 'Bogotá', NULL, '2026-11-14 13:18:00', '2026-12-02 20:01:26'),
(68, 1, '2026-10-12 14:54:00', 'entregado', 7370000, 'Cra. 15 # 93-60, Apto 402', 'Bogotá', NULL, '2026-10-12 14:54:00', '2026-12-02 20:01:26'),
(69, 7, '2026-10-23 12:47:00', 'entregado', 3780000, 'Calle 46 # 29-22', 'Bogotá', NULL, '2026-10-23 12:47:00', '2026-12-02 20:01:27'),
(70, 4, '2026-09-27 17:36:00', 'entregado', 489000, 'Calle 121 # 64-78', 'Bogotá', NULL, '2026-09-27 17:36:00', '2026-12-02 20:01:27'),
(71, 5, '2026-09-08 15:32:00', 'entregado', 1690000, 'Calle 112 # 63-67', 'Bucaramanga', NULL, '2026-09-08 15:32:00', '2026-12-02 20:01:27'),
(72, 5, '2026-09-16 13:05:00', 'entregado', 1279000, 'Calle 112 # 63-67', 'Bucaramanga', NULL, '2026-09-16 13:05:00', '2026-12-02 20:01:27'),
(73, 2, '2026-09-20 09:42:00', 'cancelado', 8070000, 'Calle 10 # 43-21', 'Medellín', NULL, '2026-09-20 09:42:00', '2026-12-02 20:01:27'),
(74, 7, '2026-09-02 16:20:00', 'entregado', 2590000, 'Calle 46 # 29-22', 'Bogotá', NULL, '2026-09-02 16:20:00', '2026-12-02 20:01:27'),
(75, 7, '2026-08-13 08:12:00', 'entregado', 6670000, 'Calle 46 # 29-22', 'Bogotá', NULL, '2026-08-13 08:12:00', '2026-12-02 20:01:27'),
(76, 4, '2026-09-03 13:46:00', 'entregado', 2190000, 'Calle 121 # 64-78', 'Bogotá', NULL, '2026-09-03 13:46:00', '2026-12-02 20:01:27'),
(77, 2, '2026-10-02 10:30:00', 'entregado', 4380000, 'Calle 10 # 43-21', 'Medellín', NULL, '2026-10-02 10:30:00', '2026-12-02 20:01:27'),
(78, 4, '2026-09-01 10:15:00', 'entregado', 2190000, 'Calle 121 # 64-78', 'Bogotá', NULL, '2026-09-01 10:15:00', '2026-12-02 20:01:27'),
(79, 6, '2026-10-10 13:17:00', 'entregado', 8670000, 'Calle 16 # 89-47', 'Barranquilla', NULL, '2026-10-10 13:17:00', '2026-12-02 20:01:27'),
(80, 5, '2026-10-07 21:41:00', 'entregado', 2979000, 'Calle 112 # 63-67', 'Bucaramanga', NULL, '2026-10-07 21:41:00', '2026-12-02 20:01:27'),
(81, 3, '2026-09-12 20:16:00', 'entregado', 5369000, 'Av. 6N # 23-45', 'Cali', NULL, '2026-09-12 20:16:00', '2026-12-02 20:01:27'),
(82, 2, '2026-11-15 12:36:00', 'cancelado', 1890000, 'Calle 10 # 43-21', 'Medellín', NULL, '2026-11-15 12:36:00', '2026-12-02 20:01:27'),
(83, 1, '2026-11-09 14:56:00', 'entregado', 5570000, 'Cra. 15 # 93-60, Apto 402', 'Bogotá', NULL, '2026-11-09 14:56:00', '2026-12-02 20:01:27'),
(84, 5, '2026-10-09 21:29:00', 'entregado', 8760000, 'Calle 112 # 63-67', 'Bucaramanga', NULL, '2026-10-09 21:29:00', '2026-12-02 20:01:27'),
(85, 5, '2026-08-12 10:33:00', 'entregado', 2665000, 'Calle 112 # 63-67', 'Bucaramanga', NULL, '2026-08-12 10:33:00', '2026-12-02 20:01:27');

-- pqr (7 filas)
INSERT INTO `pqr` (`id_pqr`, `id_usuario`, `id_cliente`, `tipo`, `asunto`, `descripcion_pqr`, `estado`, `respuesta`, `fecha`, `fecha_cierre`, `created_at`, `updated_at`) VALUES
(1, 2, 1, 'peticion', '¿Tienen el AGV K6 S en talla XS?', 'Quisiera saber si pueden conseguir el casco AGV K6 S en talla XS y cuánto tardaría.', 'cerrada', 'Hola, sí lo podemos pedir. Llega en 8 días hábiles. Ya te enviamos la cotización al correo.', '2026-11-12 00:00:00', '2026-11-13 20:01:27', '2026-12-02 20:01:27', '2026-12-02 20:01:27'),
(2, 2, 2, 'queja', 'Demora en la entrega', 'Mi pedido tardó 6 días en llegar a Medellín y me habían dicho 3.', 'cerrada', 'Lamentamos la demora: la transportadora tuvo novedades en ruta. Te enviamos un bono de envío gratis.', '2026-10-28 00:00:00', '2026-11-02 20:01:27', '2026-12-02 20:01:27', '2026-12-02 20:01:27'),
(3, 2, 3, 'reclamo', 'Guante con costura suelta', 'El guante derecho llegó con una costura suelta en el dedo índice. Solicito cambio.', 'en proceso', NULL, '2026-11-28 00:00:00', NULL, '2026-12-02 20:01:27', '2026-12-02 20:01:27'),
(4, 2, 4, 'sugerencia', 'Más tallas de botas', 'Sería genial que manejaran tallas 46 y 47 en botas de pista.', 'asignada', NULL, '2026-11-30 00:00:00', NULL, '2026-12-02 20:01:27', '2026-12-02 20:01:27'),
(5, NULL, 5, 'peticion', 'Factura a nombre de empresa', 'Necesito que la factura de mi último pedido salga a nombre de mi empresa con NIT.', 'recibida', NULL, '2026-12-01 00:00:00', NULL, '2026-12-02 20:01:27', '2026-12-02 20:01:27'),
(6, 2, 6, 'reclamo', 'Cobro duplicado PSE', 'Me debitaron dos veces el valor del pedido por PSE.', 'cerrada', 'Verificamos con el banco y el segundo cobro fue reversado. Se refleja en 3 días hábiles.', '2026-10-13 00:00:00', '2026-10-18 20:01:27', '2026-12-02 20:01:27', '2026-12-02 20:01:27'),
(7, 2, 7, 'queja', 'No responden el WhatsApp', 'Escribí al WhatsApp y nadie respondió en todo el día.', 'rechazada', 'Nuestro canal oficial de atención es este formulario de PQR y el correo. El WhatsApp es solo para ventas.', '2026-11-17 00:00:00', '2026-11-22 20:01:27', '2026-12-02 20:01:27', '2026-12-02 20:01:27');

-- producto (35 filas)
INSERT INTO `producto` (`id_producto`, `id_categoria`, `id_marca`, `id_proveedor`, `sku`, `nombre_producto`, `descripcion_producto`, `precio_producto`, `estado_producto`, `destacado`, `imagen_producto`, `comentario_producto`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 1, 'CAS-SHO-001', 'Shoei GT-Air 3 Negro Mate', 'Casco integral touring con visera solar interna, sistema Pinlock y preinstalación para intercomunicador. Certificación ECE 22.06.', 4290000, 'activo', 1, 'images/productos/23.webp', NULL, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(2, 1, 2, 2, 'CAS-AGV-002', 'AGV K6 S Carbon', 'Casco deportivo ultraliviano (1.255 g) en fibra de carbono y aramida. Ideal para pista y carretera.', 2990000, 'activo', 1, 'images/productos/1.webp', NULL, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(3, 1, 3, 3, 'CAS-ARA-003', 'Arai Quantic Frost', 'Fabricado a mano en Japón. Calota redonda R75 que desvía impactos y máxima ventilación.', 4490000, 'activo', 1, 'images/productos/7.webp', NULL, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(4, 1, 4, 1, 'CAS-LS2-004', 'LS2 Valiant II Modular', 'Modular con mentonera abatible 180°, doble homologación P/J y visor solar.', 1690000, 'activo', 0, 'images/productos/15.webp', NULL, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(5, 1, 5, 2, 'CAS-SHA-005', 'Shark Spartan RS Carbon', 'Integral deportivo con calota de carbono, visor antirrayas y forro desmontable lavable.', 2490000, 'activo', 0, 'images/productos/22.webp', NULL, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(6, 2, 6, 3, 'GUA-ALP-006', 'Alpinestars GP Pro R4', 'Guante de competición en cuero de canguro con protección de nudillos en carbono.', 1590000, 'activo', 1, 'images/productos/16.jpg', NULL, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(7, 2, 7, 1, 'GUA-DAI-007', 'Dainese Carbon 4 Long', 'Guante largo de cuero de cabra con insertos de carbono y refuerzos en palma.', 1890000, 'activo', 0, 'images/productos/9.webp', NULL, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(8, 2, 8, 2, 'GUA-REV-008', 'Rev\'It Sand 4 H2O', 'Guante touring impermeable con membrana Hydratex y compatibilidad táctil.', 749000, 'activo', 0, 'images/productos/19.webp', NULL, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(9, 2, 6, 3, 'GUA-ALP-009', 'Alpinestars SMX-1 Air v2', 'Guante urbano ventilado en malla y cuero sintético, ideal para clima cálido.', 389000, 'activo', 0, 'images/productos/4.webp', NULL, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(10, 3, 7, 1, 'CHA-DAI-010', 'Dainese Super Speed 4 Cuero', 'Chaqueta de cuero bovino con protecciones Pro-Shape 2.0 en hombros y codos.', 4590000, 'activo', 1, 'images/productos/11.webp', NULL, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(11, 3, 6, 2, 'CHA-ALP-011', 'Alpinestars T-GP Plus R v4 Air', 'Chaqueta textil ventilada con protecciones CE nivel 1 y bolsillo para espaldar.', 1390000, 'activo', 0, 'images/productos/6.webp', NULL, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(12, 3, 8, 3, 'CHA-REV-012', 'Rev\'It Tornado 4 H2O', 'Chaqueta adventure 3 en 1 con membrana impermeable y forro térmico desmontable.', 1999000, 'activo', 1, 'images/productos/20.webp', NULL, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(13, 3, 7, 1, 'CHA-DAI-013', 'Dainese Avro 5 Textil', 'Chaqueta deportiva textil con elásticos S1 y preparación para airbag.', 2190000, 'activo', 0, 'images/productos/8.webp', NULL, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(14, 4, 9, 2, 'IMP-GIV-014', 'Givi Traje Impermeable CRS01', 'Conjunto chaqueta y pantalón 100% impermeable con cintas reflectivas.', 389000, 'activo', 0, 'images/productos/13.webp', NULL, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(15, 4, 6, 3, 'IMP-ALP-015', 'Alpinestars Hurricane Rain', 'Chaqueta impermeable compacta para llevar sobre la chaqueta de protección.', 489000, 'activo', 1, 'images/productos/3.webp', NULL, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(16, 4, 8, 1, 'IMP-REV-016', 'Rev\'It Acid 4 H2O Pantalón', 'Pantalón impermeable con cremalleras laterales completas para ponerlo con botas.', 589000, 'activo', 0, 'images/productos/acid-4-h2o-pantalon.webp', NULL, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(17, 4, 7, 2, 'IMP-DAI-017', 'Dainese Storm 2 Rain Suit', 'Traje enterizo impermeable con bolsa de transporte y paneles de alta visibilidad.', 790000, 'activo', 0, 'images/productos/10.webp', NULL, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(18, 5, 6, 3, 'BOT-ALP-018', 'Alpinestars SMX-6 v3', 'Bota deportiva con sistema de soporte de tobillo y puntera reemplazable.', 1690000, 'activo', 1, 'images/productos/5.webp', NULL, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(19, 5, 7, 1, 'BOT-DAI-019', 'Dainese Torque 3 Out', 'Bota de pista con sistema D-Axial y deslizadores de magnesio.', 2390000, 'activo', 0, 'images/productos/12.webp', NULL, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(20, 5, 8, 2, 'BOT-REV-020', 'Rev\'It Discovery H2O', 'Bota adventure impermeable con suela Vibram y cierres de aluminio.', 2590000, 'activo', 0, 'images/productos/18.webp', NULL, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(21, 6, 10, 3, 'ACC-SEN-021', 'Sena 50S Intercomunicador', 'Intercomunicador Mesh 2.0 + Bluetooth 5, sonido Harman Kardon y control por voz.', 1890000, 'activo', 1, 'images/productos/21.webp', NULL, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(22, 6, 9, 1, 'ACC-GIV-022', 'Givi Trekker Outback 42L', 'Baúl de aluminio de 42 litros, resistente al agua, con sistema Monokey.', 2190000, 'activo', 0, 'images/productos/14.webp', NULL, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(23, 6, 11, 2, 'ACC-PIN-023', 'Pinlock 120 Max Vision', 'Lente antiempañante para visor. Compatible con cascos con pines Pinlock.', 189000, 'activo', 0, 'images/productos/17.webp', NULL, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(24, 6, 1, 3, 'ACC-SHO-024', 'Shoei Visor CWR-F2 Iridium', 'Visor espejado Iridium con tratamiento antirrayas para cascos Shoei.', 690000, 'activo', 0, 'images/productos/24.webp', NULL, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(25, 1, 1, 1, 'CAS-SHO-025', 'Shoei NXR2 Negro Brillante', 'Integral deportivo-touring con calota AIM, visor CWR-F2 con Pinlock EVO y certificación ECE 22.06.', 2990000, 'inactivo', 1, NULL, 'Pendiente de foto principal', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(26, 1, 2, 2, 'CAS-AGV-026', 'AGV K3 Mono Negro Mate', 'Integral de calota termoplástica HIR-TH con visera solar interna, Pinlock incluido y forro 2Dry lavable.', 1490000, 'inactivo', 0, NULL, 'Pendiente de foto principal', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(27, 2, 6, 3, 'GUA-ALP-027', 'Alpinestars SP-8 v3', 'Guante deportivo corto en cuero con protección de nudillos en TPU y palma reforzada.', 489000, 'inactivo', 0, NULL, 'Pendiente de foto principal', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(28, 2, 7, 1, 'GUA-DAI-028', 'Dainese Carbon 4 Short', 'Guante corto de cuero de cabra con nudillos en fibra de carbono y deslizador de palma.', 1090000, 'inactivo', 0, NULL, 'Pendiente de foto principal', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(29, 3, 8, 2, 'CHA-REV-029', 'Rev\'It Eclipse 2', 'Chaqueta de verano en malla con protecciones SEESMART CE nivel 1 en hombros y codos.', 990000, 'inactivo', 0, NULL, 'Pendiente de foto principal', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(30, 3, 7, 3, 'CHA-DAI-030', 'Dainese Racing 4 Cuero', 'Chaqueta deportiva de cuero bovino con protecciones Pro-Armor y deslizadores en hombros.', 3490000, 'inactivo', 1, NULL, 'Pendiente de foto principal', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(31, 4, 8, 1, 'IMP-REV-031', 'Rev\'It Acid 4 H2O Chaqueta', 'Chaqueta impermeable con membrana Hydratex, paneles reflectivos y bolsa de transporte.', 649000, 'inactivo', 0, NULL, 'Pendiente de foto principal', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(32, 5, 6, 2, 'BOT-ALP-032', 'Alpinestars SMX Plus v2', 'Bota de pista con sistema MLC antitorsión del tobillo y deslizadores reemplazables.', 2690000, 'inactivo', 0, NULL, 'Pendiente de foto principal', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(33, 5, 7, 3, 'BOT-DAI-033', 'Dainese Nexus 2', 'Bota deportiva con sistema Axial Distortion Control y deslizadores termoplásticos reemplazables.', 1790000, 'inactivo', 0, NULL, 'Pendiente de foto principal', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(34, 6, 10, 1, 'ACC-SEN-034', 'Sena 60S Intercomunicador', 'Intercomunicador Mesh 3.0 + Bluetooth 5.2, sonido Harman Kardon y comandos de voz.', 2190000, 'inactivo', 1, NULL, 'Pendiente de foto principal', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(35, 6, 9, 2, 'ACC-GIV-035', 'Givi Trekker Alaska 56L', 'Baúl de aluminio de 56 litros con cierre Monokey, resistente al agua y con capacidad para dos cascos.', 2490000, 'inactivo', 0, NULL, 'Pendiente de foto principal', '2026-12-02 20:01:26', '2026-12-02 20:01:26');

-- producto_imagen (50 filas)
INSERT INTO `producto_imagen` (`id_producto_imagen`, `id_producto`, `ruta`, `orden`, `created_at`, `updated_at`, `tipo`, `ancho`, `alto`, `peso_bytes`, `camara`, `fecha_toma`) VALUES
(1, 1, 'images/productos/galeria/cas-sho-001-detalle-1.webp', 1, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'galeria', NULL, NULL, NULL, NULL, NULL),
(2, 1, 'images/productos/galeria/cas-sho-001-detalle-2.webp', 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'galeria', NULL, NULL, NULL, NULL, NULL),
(3, 2, 'images/productos/galeria/cas-agv-002-detalle-1.webp', 1, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'galeria', NULL, NULL, NULL, NULL, NULL),
(4, 2, 'images/productos/galeria/cas-agv-002-detalle-2.webp', 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'galeria', NULL, NULL, NULL, NULL, NULL),
(5, 3, 'images/productos/galeria/cas-ara-003-detalle-1.webp', 1, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'galeria', NULL, NULL, NULL, NULL, NULL),
(6, 3, 'images/productos/galeria/cas-ara-003-detalle-2.webp', 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'galeria', NULL, NULL, NULL, NULL, NULL),
(7, 4, 'images/productos/galeria/cas-ls2-004-detalle-1.webp', 1, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'galeria', NULL, NULL, NULL, NULL, NULL),
(8, 4, 'images/productos/galeria/cas-ls2-004-detalle-2.webp', 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'galeria', NULL, NULL, NULL, NULL, NULL),
(9, 5, 'images/productos/galeria/cas-sha-005-detalle-1.webp', 1, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'galeria', NULL, NULL, NULL, NULL, NULL),
(10, 5, 'images/productos/galeria/cas-sha-005-detalle-2.webp', 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'galeria', NULL, NULL, NULL, NULL, NULL),
(11, 6, 'images/productos/galeria/gua-alp-006-detalle-1.webp', 1, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'galeria', NULL, NULL, NULL, NULL, NULL),
(12, 6, 'images/productos/galeria/gua-alp-006-detalle-2.webp', 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'galeria', NULL, NULL, NULL, NULL, NULL),
(13, 7, 'images/productos/galeria/gua-dai-007-detalle-1.webp', 1, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'galeria', NULL, NULL, NULL, NULL, NULL),
(14, 7, 'images/productos/galeria/gua-dai-007-detalle-2.webp', 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'galeria', NULL, NULL, NULL, NULL, NULL),
(15, 8, 'images/productos/galeria/gua-rev-008-detalle-1.webp', 1, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'galeria', NULL, NULL, NULL, NULL, NULL),
(16, 8, 'images/productos/galeria/gua-rev-008-detalle-2.webp', 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'galeria', NULL, NULL, NULL, NULL, NULL),
(17, 9, 'images/productos/galeria/gua-alp-009-detalle-1.webp', 1, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'galeria', NULL, NULL, NULL, NULL, NULL),
(18, 9, 'images/productos/galeria/gua-alp-009-detalle-2.webp', 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'galeria', NULL, NULL, NULL, NULL, NULL),
(19, 10, 'images/productos/galeria/cha-dai-010-detalle-1.webp', 1, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'galeria', NULL, NULL, NULL, NULL, NULL),
(20, 10, 'images/productos/galeria/cha-dai-010-detalle-2.webp', 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'galeria', NULL, NULL, NULL, NULL, NULL),
(21, 11, 'images/productos/galeria/cha-alp-011-detalle-1.webp', 1, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'galeria', NULL, NULL, NULL, NULL, NULL),
(22, 11, 'images/productos/galeria/cha-alp-011-detalle-2.webp', 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'galeria', NULL, NULL, NULL, NULL, NULL),
(23, 12, 'images/productos/galeria/cha-rev-012-detalle-1.webp', 1, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'galeria', NULL, NULL, NULL, NULL, NULL),
(24, 12, 'images/productos/galeria/cha-rev-012-detalle-2.webp', 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'galeria', NULL, NULL, NULL, NULL, NULL),
(25, 13, 'images/productos/galeria/cha-dai-013-detalle-1.webp', 1, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'galeria', NULL, NULL, NULL, NULL, NULL),
(26, 13, 'images/productos/galeria/cha-dai-013-detalle-2.webp', 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'galeria', NULL, NULL, NULL, NULL, NULL),
(27, 14, 'images/productos/galeria/imp-giv-014-detalle-1.webp', 1, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'galeria', NULL, NULL, NULL, NULL, NULL),
(28, 14, 'images/productos/galeria/imp-giv-014-detalle-2.webp', 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'galeria', NULL, NULL, NULL, NULL, NULL),
(29, 15, 'images/productos/galeria/imp-alp-015-detalle-1.webp', 1, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'galeria', NULL, NULL, NULL, NULL, NULL),
(30, 15, 'images/productos/galeria/imp-alp-015-detalle-2.webp', 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'galeria', NULL, NULL, NULL, NULL, NULL),
(31, 16, 'images/productos/galeria/imp-rev-016-detalle-1.webp', 1, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'galeria', NULL, NULL, NULL, NULL, NULL),
(32, 16, 'images/productos/galeria/imp-rev-016-detalle-2.webp', 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'galeria', NULL, NULL, NULL, NULL, NULL),
(33, 17, 'images/productos/galeria/imp-dai-017-detalle-1.webp', 1, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'galeria', NULL, NULL, NULL, NULL, NULL),
(34, 17, 'images/productos/galeria/imp-dai-017-detalle-2.webp', 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'galeria', NULL, NULL, NULL, NULL, NULL),
(35, 18, 'images/productos/galeria/bot-alp-018-detalle-1.webp', 1, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'galeria', NULL, NULL, NULL, NULL, NULL),
(36, 18, 'images/productos/galeria/bot-alp-018-detalle-2.webp', 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'galeria', NULL, NULL, NULL, NULL, NULL),
(37, 19, 'images/productos/galeria/bot-dai-019-vista-12.webp', 1, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'galeria', NULL, NULL, NULL, NULL, NULL),
(38, 19, 'images/productos/galeria/bot-dai-019-detalle-1.webp', 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'galeria', NULL, NULL, NULL, NULL, NULL),
(39, 19, 'images/productos/galeria/bot-dai-019-detalle-2.webp', 3, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'galeria', NULL, NULL, NULL, NULL, NULL),
(40, 20, 'images/productos/galeria/bot-rev-020-vista-18.webp', 1, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'galeria', NULL, NULL, NULL, NULL, NULL),
(41, 20, 'images/productos/galeria/bot-rev-020-detalle-1.webp', 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'galeria', NULL, NULL, NULL, NULL, NULL),
(42, 20, 'images/productos/galeria/bot-rev-020-detalle-2.webp', 3, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'galeria', NULL, NULL, NULL, NULL, NULL),
(43, 21, 'images/productos/galeria/acc-sen-021-detalle-1.webp', 1, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'galeria', NULL, NULL, NULL, NULL, NULL),
(44, 21, 'images/productos/galeria/acc-sen-021-detalle-2.webp', 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'galeria', NULL, NULL, NULL, NULL, NULL),
(45, 22, 'images/productos/galeria/acc-giv-022-detalle-1.webp', 1, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'galeria', NULL, NULL, NULL, NULL, NULL),
(46, 22, 'images/productos/galeria/acc-giv-022-detalle-2.webp', 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'galeria', NULL, NULL, NULL, NULL, NULL),
(47, 23, 'images/productos/galeria/acc-pin-023-detalle-1.webp', 1, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'galeria', NULL, NULL, NULL, NULL, NULL),
(48, 23, 'images/productos/galeria/acc-pin-023-detalle-2.webp', 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'galeria', NULL, NULL, NULL, NULL, NULL),
(49, 24, 'images/productos/galeria/acc-sho-024-detalle-1.webp', 1, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'galeria', NULL, NULL, NULL, NULL, NULL),
(50, 24, 'images/productos/galeria/acc-sho-024-detalle-2.webp', 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26', 'galeria', NULL, NULL, NULL, NULL, NULL);

-- producto_talla (122 filas)
INSERT INTO `producto_talla` (`id_producto_talla`, `id_producto`, `talla`, `cantidad_disponible`, `orden`, `created_at`, `updated_at`) VALUES
(1, 1, 'S', 1, 0, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(2, 1, 'M', 2, 1, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(3, 1, 'L', 2, 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(4, 1, 'XL', 1, 3, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(5, 2, 'S', 1, 0, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(6, 2, 'M', 1, 1, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(7, 2, 'L', 1, 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(8, 2, 'XL', 1, 3, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(9, 3, 'S', 0, 0, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(10, 3, 'M', 1, 1, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(11, 3, 'L', 1, 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(12, 3, 'XL', 0, 3, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(13, 4, 'S', 2, 0, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(14, 4, 'M', 4, 1, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(15, 4, 'L', 4, 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(16, 4, 'XL', 2, 3, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(17, 5, 'S', 1, 0, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(18, 5, 'M', 2, 1, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(19, 5, 'L', 1, 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(20, 5, 'XL', 1, 3, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(21, 6, 'S', 2, 0, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(22, 6, 'M', 3, 1, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(23, 6, 'L', 3, 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(24, 6, 'XL', 2, 3, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(25, 7, 'S', 1, 0, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(26, 7, 'M', 3, 1, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(27, 7, 'L', 2, 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(28, 7, 'XL', 1, 3, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(29, 8, 'S', 0, 0, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(30, 8, 'M', 0, 1, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(31, 8, 'L', 0, 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(32, 8, 'XL', 0, 3, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(33, 9, 'S', 3, 0, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(34, 9, 'M', 5, 1, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(35, 9, 'L', 5, 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(36, 9, 'XL', 2, 3, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(37, 10, 'S', 1, 0, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(38, 10, 'M', 1, 1, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(39, 10, 'L', 1, 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(40, 10, 'XL', 0, 3, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(41, 11, 'S', 1, 0, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(42, 11, 'M', 3, 1, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(43, 11, 'L', 3, 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(44, 11, 'XL', 1, 3, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(45, 12, 'S', 1, 0, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(46, 12, 'M', 2, 1, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(47, 12, 'L', 1, 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(48, 12, 'XL', 1, 3, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(49, 13, 'S', 0, 0, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(50, 13, 'M', 1, 1, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(51, 13, 'L', 1, 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(52, 13, 'XL', 0, 3, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(53, 14, 'S', 3, 0, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(54, 14, 'M', 7, 1, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(55, 14, 'L', 7, 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(56, 14, 'XL', 3, 3, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(57, 15, 'S', 2, 0, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(58, 15, 'M', 3, 1, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(59, 15, 'L', 3, 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(60, 15, 'XL', 1, 3, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(61, 16, 'S', 1, 0, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(62, 16, 'M', 1, 1, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(63, 16, 'L', 1, 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(64, 16, 'XL', 1, 3, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(65, 17, 'S', 1, 0, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(66, 17, 'M', 2, 1, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(67, 17, 'L', 2, 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(68, 17, 'XL', 1, 3, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(69, 18, 'S', 1, 0, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(70, 18, 'M', 2, 1, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(71, 18, 'L', 2, 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(72, 18, 'XL', 1, 3, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(73, 19, 'S', 0, 0, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(74, 19, 'M', 1, 1, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(75, 19, 'L', 0, 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(76, 19, 'XL', 0, 3, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(77, 20, 'S', 1, 0, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(78, 20, 'M', 1, 1, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(79, 20, 'L', 1, 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(80, 20, 'XL', 1, 3, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(81, 21, 'Única', 8, 0, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(82, 22, 'Única', 3, 0, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(83, 23, 'Única', 25, 0, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(84, 24, 'Única', 0, 0, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(85, 25, 'S', 1, 0, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(86, 25, 'M', 2, 1, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(87, 25, 'L', 2, 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(88, 25, 'XL', 1, 3, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(89, 26, 'S', 2, 0, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(90, 26, 'M', 3, 1, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(91, 26, 'L', 3, 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(92, 26, 'XL', 2, 3, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(93, 27, 'S', 2, 0, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(94, 27, 'M', 4, 1, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(95, 27, 'L', 4, 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(96, 27, 'XL', 2, 3, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(97, 28, 'S', 1, 0, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(98, 28, 'M', 3, 1, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(99, 28, 'L', 3, 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(100, 28, 'XL', 1, 3, '2026-12-02 20:01:26', '2026-12-02 20:01:26');
INSERT INTO `producto_talla` (`id_producto_talla`, `id_producto`, `talla`, `cantidad_disponible`, `orden`, `created_at`, `updated_at`) VALUES
(101, 29, 'S', 2, 0, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(102, 29, 'M', 3, 1, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(103, 29, 'L', 3, 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(104, 29, 'XL', 2, 3, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(105, 30, 'S', 1, 0, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(106, 30, 'M', 1, 1, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(107, 30, 'L', 1, 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(108, 30, 'XL', 1, 3, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(109, 31, 'S', 1, 0, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(110, 31, 'M', 3, 1, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(111, 31, 'L', 3, 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(112, 31, 'XL', 1, 3, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(113, 32, 'S', 1, 0, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(114, 32, 'M', 1, 1, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(115, 32, 'L', 1, 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(116, 32, 'XL', 1, 3, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(117, 33, 'S', 1, 0, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(118, 33, 'M', 2, 1, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(119, 33, 'L', 2, 2, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(120, 33, 'XL', 1, 3, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(121, 34, 'Única', 6, 0, '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(122, 35, 'Única', 3, 0, '2026-12-02 20:01:26', '2026-12-02 20:01:26');

-- proveedor (3 filas)
INSERT INTO `proveedor` (`id_proveedor`, `nit`, `nombre_proveedor`, `telefono_proveedor`, `direccion_proveedor`, `email_proveedor`, `created_at`, `updated_at`) VALUES
(1, '900123456-1', 'MotoImport Colombia S.A.S.', '6017451200', 'Av. Boyacá # 64-20, Bogotá', 'compras@motoimport.co', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(2, '901987654-3', 'Racing Gear Andina S.A.S.', '6044448899', 'Cra. 48 # 10-45, Medellín', 'ventas@racinggear.co', '2026-12-02 20:01:26', '2026-12-02 20:01:26'),
(3, '900555777-2', 'Distribuciones Ruta Premium Ltda.', '6023337766', 'Calle 5 # 38-12, Cali', 'pedidos@rutapremium.co', '2026-12-02 20:01:26', '2026-12-02 20:01:26');

-- rol (3 filas)
INSERT INTO `rol` (`id_rol`, `nombre_rol`, `descripcion`, `created_at`, `updated_at`) VALUES
(1, 'Administrador', 'Acceso total: catálogo, inventario, pedidos, PQR, usuarios y reportes gerenciales.', '2026-12-02 20:01:24', '2026-12-02 20:01:24'),
(2, 'Vendedor', 'Gestiona catálogo, inventario, pedidos, clientes y PQR. No accede a reportes ni usuarios.', '2026-12-02 20:01:24', '2026-12-02 20:01:24'),
(3, 'Cliente', 'Compra en la tienda, consulta sus pedidos y facturas y radica PQR.', '2026-12-02 20:01:24', '2026-12-02 20:01:24');

-- usuario (5 filas)
INSERT INTO `usuario` (`id_usuario`, `id_rol`, `nombre_usuario`, `apellido_usuario`, `email`, `password`, `telefono`, `activo`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 1, 'Andrés', 'Rojas', 'admin@raidersparadise.co', '$2y$12$82yFWQ2gS9Axg8TY4HVGDewueaXup9BL2dMzt3uJE8oitsxUU3ocm', '3001112233', 1, NULL, '2026-12-02 20:01:24', '2026-12-02 20:01:24'),
(2, 2, 'Camila', 'Herrera', 'ventas@raidersparadise.co', '$2y$12$ZhN/cxDxExByWIK7f2e19uZB4TDLckT5Ty4E9EDey97N29S1bfKq2', '3002223344', 1, NULL, '2026-12-02 20:01:25', '2026-12-02 20:01:25'),
(3, 3, 'Juan', 'Pérez', 'juan.perez@correo.co', '$2y$12$e2T31MCGBkKIPf5fLuXUr.nXWoPzGHrYQ2FMIAIsXQns02/.ya3au', '3105556677', 1, NULL, '2026-12-02 20:01:25', '2026-12-02 20:01:25'),
(4, 3, 'María', 'Torres', 'maria.torres@correo.co', '$2y$12$E2w0LhWQu1XpvXgpR3k54Ow.MXLlMttbGoIQsSAMo1CW2lXJTx89q', '3157778899', 1, NULL, '2026-12-02 20:01:25', '2026-12-02 20:01:25'),
(5, 3, 'Santiago', 'López', 'santiago.lopez@correo.co', '$2y$12$Ojzw9WbyYLwAJuf4WOoT..conLXLtTwt4cYc4LtHKSNOxVgyxtB5e', '3204445566', 1, NULL, '2026-12-02 20:01:26', '2026-12-02 20:01:26');

-- Migraciones ya aplicadas (para que `php artisan migrate` no las repita)
INSERT INTO `migrations` (`migration`, `batch`) VALUES 
('00_00_laravel_base', 1),
('01_rol', 1),
('02_usuario', 1),
('03_reporte', 1),
('04_cliente', 1),
('05_pqr', 1),
('06_categoria', 1),
('07_marca', 1),
('08_proveedor', 1),
('09_producto', 1),
('10_carrito', 1),
('11_detalle_carrito', 1),
('12_inventario', 1),
('13_pedido', 1),
('14_detalle_pedido', 1),
('15_factura', 1),
('16_actualizar_precios_imagenes_catalogo', 1),
('17_tallas_y_galeria', 1),
('18_vista_360_y_nuevos_productos', 1),
('19_metadatos_imagen', 1),
('20_etiquetas', 1),
('21_notificaciones', 1);

SET FOREIGN_KEY_CHECKS = 1;

-- Fin del script. Usuario administrador: admin@raidersparadise.co / Raiders2026*
