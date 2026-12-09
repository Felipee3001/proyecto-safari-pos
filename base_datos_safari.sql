--
-- Create model Categoria
--
CREATE TABLE `Safari_categoria` (`id` bigint AUTO_INCREMENT NOT NULL PRIMARY KEY, `codigo` varchar(50) NOT NULL UNIQUE, `nombre` varchar(100) NOT NULL, `icono` varchar(20) NOT NULL);
--
-- Create model Empleado
--
CREATE TABLE `Safari_empleado` (`id` bigint AUTO_INCREMENT NOT NULL PRIMARY KEY, `nombre` varchar(150) NOT NULL, `user` varchar(100) NOT NULL UNIQUE, `pass_plain` varchar(100) NOT NULL, `rol` varchar(50) NOT NULL, `activo` bool NOT NULL);
--
-- Create model Mesa
--
CREATE TABLE `Safari_mesa` (`id` bigint AUTO_INCREMENT NOT NULL PRIMARY KEY, `numero` varchar(20) NOT NULL UNIQUE, `seccion` varchar(10) NOT NULL, `estado` varchar(20) NOT NULL);
--
-- Create model CuentaFiado
--
CREATE TABLE `Safari_cuentafiado` (`id` bigint AUTO_INCREMENT NOT NULL PRIMARY KEY, `deuda` integer NOT NULL, `ultimo_consumo` varchar(100) NOT NULL, `empleado_id` bigint NOT NULL);
--
-- Create model Pedido
--
CREATE TABLE `Safari_pedido` (`id` bigint AUTO_INCREMENT NOT NULL PRIMARY KEY, `numero_ticket` integer NOT NULL, `mesa_numero` varchar(20) NOT NULL, `modalidad_entrega` varchar(20) NOT NULL, `estado` varchar(20) NOT NULL, `estado_cocina` varchar(20) NOT NULL, `estado_barra` varchar(20) NOT NULL, `total` integer NOT NULL, `observaciones` longtext NOT NULL, `creado_en` datetime(6) NOT NULL, `hora_str` varchar(20) NOT NULL, `mesa_id` bigint NULL);
--
-- Create model Producto
--
CREATE TABLE `Safari_producto` (`id` bigint AUTO_INCREMENT NOT NULL PRIMARY KEY, `nombre` varchar(150) NOT NULL, `precio` integer NOT NULL, `tipo_elaboracion` varchar(20) NOT NULL, `activo` bool NOT NULL, `categoria_id` bigint NOT NULL);
--
-- Create model DetallePedido
--
CREATE TABLE `Safari_detallepedido` (`id` bigint AUTO_INCREMENT NOT NULL PRIMARY KEY, `nombre_producto` varchar(150) NOT NULL, `categoria` varchar(50) NOT NULL, `tipo_elaboracion` varchar(20) NOT NULL, `cantidad` integer NOT NULL, `precio_unitario` integer NOT NULL, `subtotal` integer NOT NULL, `pedido_id` bigint NOT NULL, `producto_id` bigint NULL);
ALTER TABLE `Safari_cuentafiado` ADD CONSTRAINT `Safari_cuentafiado_empleado_id_22c3d1a0_fk_Safari_empleado_id` FOREIGN KEY (`empleado_id`) REFERENCES `Safari_empleado` (`id`);
ALTER TABLE `Safari_pedido` ADD CONSTRAINT `Safari_pedido_mesa_id_abb1a3a8_fk_Safari_mesa_id` FOREIGN KEY (`mesa_id`) REFERENCES `Safari_mesa` (`id`);
ALTER TABLE `Safari_producto` ADD CONSTRAINT `Safari_producto_categoria_id_f8ac4dad_fk_Safari_categoria_id` FOREIGN KEY (`categoria_id`) REFERENCES `Safari_categoria` (`id`);
ALTER TABLE `Safari_detallepedido` ADD CONSTRAINT `Safari_detallepedido_pedido_id_37454758_fk_Safari_pedido_id` FOREIGN KEY (`pedido_id`) REFERENCES `Safari_pedido` (`id`);
ALTER TABLE `Safari_detallepedido` ADD CONSTRAINT `Safari_detallepedido_producto_id_6b617200_fk_Safari_producto_id` FOREIGN KEY (`producto_id`) REFERENCES `Safari_producto` (`id`);
--
-- Create model CajaSesion
--
CREATE TABLE `Safari_cajasesion` (`id` bigint AUTO_INCREMENT NOT NULL PRIMARY KEY, `fecha_apertura` datetime(6) NOT NULL, `fecha_cierre` datetime(6) NULL, `monto_apertura` integer NOT NULL, `monto_cierre_sistema` integer NOT NULL, `monto_cierre_real` integer NOT NULL, `estado` varchar(10) NOT NULL, `cajero_id` integer NOT NULL);
--
-- Create model CuadraturaDetalle
--
CREATE TABLE `Safari_cuadraturadetalle` (`id` bigint AUTO_INCREMENT NOT NULL PRIMARY KEY, `b_20000` integer NOT NULL, `b_10000` integer NOT NULL, `b_5000` integer NOT NULL, `b_1000` integer NOT NULL, `m_500` integer NOT NULL, `m_100` integer NOT NULL, `m_50` integer NOT NULL, `m_5` integer NOT NULL, `m_1` integer NOT NULL, `sesion_id` bigint NOT NULL UNIQUE);
ALTER TABLE `Safari_cajasesion` ADD CONSTRAINT `Safari_cajasesion_cajero_id_b102b9de_fk_auth_user_id` FOREIGN KEY (`cajero_id`) REFERENCES `auth_user` (`id`);
ALTER TABLE `Safari_cuadraturadetalle` ADD CONSTRAINT `Safari_cuadraturadet_sesion_id_7feb7cfc_fk_Safari_ca` FOREIGN KEY (`sesion_id`) REFERENCES `Safari_cajasesion` (`id`);
--
-- Alter field id on cajasesion
--
ALTER TABLE `Safari_cuadraturadetalle` DROP FOREIGN KEY `Safari_cuadraturadetalle_sesion_id_7feb7cfc_fk`;
ALTER TABLE `Safari_cajasesion` MODIFY `id` integer AUTO_INCREMENT NOT NULL;
ALTER TABLE `Safari_cuadraturadetalle` MODIFY `sesion_id` integer NOT NULL;
ALTER TABLE `Safari_cuadraturadetalle` ADD CONSTRAINT `Safari_cuadraturadetalle_sesion_id_7feb7cfc_fk` FOREIGN KEY (`sesion_id`) REFERENCES `Safari_cajasesion` (`id`);
--
-- Alter field id on categoria
--
ALTER TABLE `Safari_producto` DROP FOREIGN KEY `Safari_producto_categoria_id_f8ac4dad_fk`;
ALTER TABLE `Safari_categoria` MODIFY `id` integer AUTO_INCREMENT NOT NULL;
ALTER TABLE `Safari_producto` MODIFY `categoria_id` integer NOT NULL;
ALTER TABLE `Safari_producto` ADD CONSTRAINT `Safari_producto_categoria_id_f8ac4dad_fk` FOREIGN KEY (`categoria_id`) REFERENCES `Safari_categoria` (`id`);
--
-- Alter field id on cuadraturadetalle
--
ALTER TABLE `Safari_cuadraturadetalle` MODIFY `id` integer AUTO_INCREMENT NOT NULL;
--
-- Alter field id on cuentafiado
--
ALTER TABLE `Safari_cuentafiado` MODIFY `id` integer AUTO_INCREMENT NOT NULL;
--
-- Alter field id on detallepedido
--
ALTER TABLE `Safari_detallepedido` MODIFY `id` integer AUTO_INCREMENT NOT NULL;
--
-- Alter field id on empleado
--
ALTER TABLE `Safari_cuentafiado` DROP FOREIGN KEY `Safari_cuentafiado_empleado_id_22c3d1a0_fk`;
ALTER TABLE `Safari_empleado` MODIFY `id` integer AUTO_INCREMENT NOT NULL;
ALTER TABLE `Safari_cuentafiado` MODIFY `empleado_id` integer NOT NULL;
ALTER TABLE `Safari_cuentafiado` ADD CONSTRAINT `Safari_cuentafiado_empleado_id_22c3d1a0_fk` FOREIGN KEY (`empleado_id`) REFERENCES `Safari_empleado` (`id`);
--
-- Alter field id on mesa
--
ALTER TABLE `Safari_pedido` DROP FOREIGN KEY `Safari_pedido_mesa_id_abb1a3a8_fk`;
ALTER TABLE `Safari_mesa` MODIFY `id` integer AUTO_INCREMENT NOT NULL;
ALTER TABLE `Safari_pedido` MODIFY `mesa_id` integer NULL;
ALTER TABLE `Safari_pedido` ADD CONSTRAINT `Safari_pedido_mesa_id_abb1a3a8_fk` FOREIGN KEY (`mesa_id`) REFERENCES `Safari_mesa` (`id`);
--
-- Alter field id on pedido
--
ALTER TABLE `Safari_detallepedido` DROP FOREIGN KEY `Safari_detallepedido_pedido_id_37454758_fk`;
ALTER TABLE `Safari_pedido` MODIFY `id` integer AUTO_INCREMENT NOT NULL;
ALTER TABLE `Safari_detallepedido` MODIFY `pedido_id` integer NOT NULL;
ALTER TABLE `Safari_detallepedido` ADD CONSTRAINT `Safari_detallepedido_pedido_id_37454758_fk` FOREIGN KEY (`pedido_id`) REFERENCES `Safari_pedido` (`id`);
--
-- Alter field id on producto
--
ALTER TABLE `Safari_detallepedido` DROP FOREIGN KEY `Safari_detallepedido_producto_id_6b617200_fk`;
ALTER TABLE `Safari_producto` MODIFY `id` integer AUTO_INCREMENT NOT NULL;
ALTER TABLE `Safari_detallepedido` MODIFY `producto_id` integer NULL;
ALTER TABLE `Safari_detallepedido` ADD CONSTRAINT `Safari_detallepedido_producto_id_6b617200_fk` FOREIGN KEY (`producto_id`) REFERENCES `Safari_producto` (`id`);
--
-- Alter field id on cajasesion
--
ALTER TABLE `Safari_cuadraturadetalle` DROP FOREIGN KEY `Safari_cuadraturadetalle_sesion_id_7feb7cfc_fk`;
ALTER TABLE `Safari_cajasesion` MODIFY `id` bigint AUTO_INCREMENT NOT NULL;
ALTER TABLE `Safari_cuadraturadetalle` MODIFY `sesion_id` bigint NOT NULL;
ALTER TABLE `Safari_cuadraturadetalle` ADD CONSTRAINT `Safari_cuadraturadetalle_sesion_id_7feb7cfc_fk` FOREIGN KEY (`sesion_id`) REFERENCES `Safari_cajasesion` (`id`);
--
-- Alter field id on categoria
--
ALTER TABLE `Safari_producto` DROP FOREIGN KEY `Safari_producto_categoria_id_f8ac4dad_fk`;
ALTER TABLE `Safari_categoria` MODIFY `id` bigint AUTO_INCREMENT NOT NULL;
ALTER TABLE `Safari_producto` MODIFY `categoria_id` bigint NOT NULL;
ALTER TABLE `Safari_producto` ADD CONSTRAINT `Safari_producto_categoria_id_f8ac4dad_fk` FOREIGN KEY (`categoria_id`) REFERENCES `Safari_categoria` (`id`);
--
-- Alter field id on cuadraturadetalle
--
ALTER TABLE `Safari_cuadraturadetalle` MODIFY `id` bigint AUTO_INCREMENT NOT NULL;
--
-- Alter field id on cuentafiado
--
ALTER TABLE `Safari_cuentafiado` MODIFY `id` bigint AUTO_INCREMENT NOT NULL;
--
-- Alter field id on detallepedido
--
ALTER TABLE `Safari_detallepedido` MODIFY `id` bigint AUTO_INCREMENT NOT NULL;
--
-- Alter field id on empleado
--
ALTER TABLE `Safari_cuentafiado` DROP FOREIGN KEY `Safari_cuentafiado_empleado_id_22c3d1a0_fk`;
ALTER TABLE `Safari_empleado` MODIFY `id` bigint AUTO_INCREMENT NOT NULL;
ALTER TABLE `Safari_cuentafiado` MODIFY `empleado_id` bigint NOT NULL;
ALTER TABLE `Safari_cuentafiado` ADD CONSTRAINT `Safari_cuentafiado_empleado_id_22c3d1a0_fk` FOREIGN KEY (`empleado_id`) REFERENCES `Safari_empleado` (`id`);
--
-- Alter field id on mesa
--
ALTER TABLE `Safari_pedido` DROP FOREIGN KEY `Safari_pedido_mesa_id_abb1a3a8_fk`;
ALTER TABLE `Safari_mesa` MODIFY `id` bigint AUTO_INCREMENT NOT NULL;
ALTER TABLE `Safari_pedido` MODIFY `mesa_id` bigint NULL;
ALTER TABLE `Safari_pedido` ADD CONSTRAINT `Safari_pedido_mesa_id_abb1a3a8_fk` FOREIGN KEY (`mesa_id`) REFERENCES `Safari_mesa` (`id`);
--
-- Alter field id on pedido
--
ALTER TABLE `Safari_detallepedido` DROP FOREIGN KEY `Safari_detallepedido_pedido_id_37454758_fk`;
ALTER TABLE `Safari_pedido` MODIFY `id` bigint AUTO_INCREMENT NOT NULL;
ALTER TABLE `Safari_detallepedido` MODIFY `pedido_id` bigint NOT NULL;
ALTER TABLE `Safari_detallepedido` ADD CONSTRAINT `Safari_detallepedido_pedido_id_37454758_fk` FOREIGN KEY (`pedido_id`) REFERENCES `Safari_pedido` (`id`);
--
-- Alter field id on producto
--
ALTER TABLE `Safari_detallepedido` DROP FOREIGN KEY `Safari_detallepedido_producto_id_6b617200_fk`;
ALTER TABLE `Safari_producto` MODIFY `id` bigint AUTO_INCREMENT NOT NULL;
ALTER TABLE `Safari_detallepedido` MODIFY `producto_id` bigint NULL;
ALTER TABLE `Safari_detallepedido` ADD CONSTRAINT `Safari_detallepedido_producto_id_6b617200_fk` FOREIGN KEY (`producto_id`) REFERENCES `Safari_producto` (`id`);
--
-- Add field actualizado_en to cuentafiado
--
ALTER TABLE `Safari_cuentafiado` ADD COLUMN `actualizado_en` datetime(6) DEFAULT '2026-12-09 20:32:17.189557' NOT NULL;
ALTER TABLE `Safari_cuentafiado` ALTER COLUMN `actualizado_en` DROP DEFAULT;
--
-- Add field caja_sesion to pedido
--
ALTER TABLE `Safari_pedido` ADD COLUMN `caja_sesion_id` bigint NULL , ADD CONSTRAINT `Safari_pedido_caja_sesion_id_c6afaa1f_fk_Safari_cajasesion_id` FOREIGN KEY (`caja_sesion_id`) REFERENCES `Safari_cajasesion`(`id`);
--
-- Add field metodo_pago to pedido
--
ALTER TABLE `Safari_pedido` ADD COLUMN `metodo_pago` varchar(20) DEFAULT 'EFECTIVO' NOT NULL;
ALTER TABLE `Safari_pedido` ALTER COLUMN `metodo_pago` DROP DEFAULT;
--
-- Add field tomado_por to pedido
--
ALTER TABLE `Safari_pedido` ADD COLUMN `tomado_por_id` bigint NULL , ADD CONSTRAINT `Safari_pedido_tomado_por_id_408e4d4e_fk_Safari_empleado_id` FOREIGN KEY (`tomado_por_id`) REFERENCES `Safari_empleado`(`id`);
--
-- Alter field estado on pedido
--
-- (no-op)
--
-- Add field mostrar_en_login to empleado
--
ALTER TABLE `Safari_empleado` ADD COLUMN `mostrar_en_login` bool DEFAULT b'1' NOT NULL;
ALTER TABLE `Safari_empleado` ALTER COLUMN `mostrar_en_login` DROP DEFAULT;
--
-- Create model SegmentacionTerminal
--
CREATE TABLE `Safari_segmentacionterminal` (`id` bigint AUTO_INCREMENT NOT NULL PRIMARY KEY, `terminal` varchar(30) NOT NULL UNIQUE, `categorias` varchar(255) NOT NULL, `actualizado_en` datetime(6) NOT NULL);
--
-- Remove field pass_plain from empleado
--
ALTER TABLE `Safari_empleado` DROP COLUMN `pass_plain`;
--
-- Add field password to empleado
--
ALTER TABLE `Safari_empleado` ADD COLUMN `password` varchar(128) DEFAULT 'safari2026' NOT NULL;
ALTER TABLE `Safari_empleado` ALTER COLUMN `password` DROP DEFAULT;
--
-- Alter field categoria on detallepedido
--
ALTER TABLE `Safari_detallepedido` RENAME COLUMN `categoria` TO `categoria_id`;
ALTER TABLE `Safari_detallepedido` MODIFY `categoria_id` bigint NOT NULL;
ALTER TABLE `Safari_detallepedido` MODIFY `categoria_id` bigint NULL;
CREATE INDEX `Safari_detallepedido_categoria_id_0c04ad3b` ON `Safari_detallepedido` (`categoria_id`);
ALTER TABLE `Safari_detallepedido` ADD CONSTRAINT `Safari_detallepedido_categoria_id_0c04ad3b_fk_Safari_ca` FOREIGN KEY (`categoria_id`) REFERENCES `Safari_categoria` (`id`);
--
-- Remove field categorias from segmentacionterminal
--
ALTER TABLE `Safari_segmentacionterminal` DROP COLUMN `categorias`;
--
-- Add field categorias to segmentacionterminal
--
CREATE TABLE `Safari_segmentacionterminal_categorias` (`id` bigint AUTO_INCREMENT NOT NULL PRIMARY KEY, `segmentacionterminal_id` bigint NOT NULL, `categoria_id` bigint NOT NULL);
ALTER TABLE `Safari_segmentacionterminal_categorias` ADD CONSTRAINT `Safari_segmentaciontermi_segmentacionterminal_id__a069c927_uniq` UNIQUE (`segmentacionterminal_id`, `categoria_id`);
ALTER TABLE `Safari_segmentacionterminal_categorias` ADD CONSTRAINT `Safari_segmentaciont_segmentacionterminal_bc4a2b12_fk_Safari_se` FOREIGN KEY (`segmentacionterminal_id`) REFERENCES `Safari_segmentacionterminal` (`id`);
ALTER TABLE `Safari_segmentacionterminal_categorias` ADD CONSTRAINT `Safari_segmentaciont_categoria_id_760df738_fk_Safari_ca` FOREIGN KEY (`categoria_id`) REFERENCES `Safari_categoria` (`id`);
