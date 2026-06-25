-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 25-06-2026 a las 18:26:48
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `accesorios_electronicos`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categorias`
--

CREATE TABLE `categorias` (
  `id_categoria` int(11) NOT NULL,
  `nombre` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `categorias`
--

INSERT INTO `categorias` (`id_categoria`, `nombre`) VALUES
(1, 'Audifonos'),
(2, 'Teclados'),
(3, 'Mouse'),
(4, 'Cargadores'),
(5, 'Memorias USB'),
(6, 'Discos Duros'),
(7, 'Webcams'),
(8, 'Microfonos'),
(9, 'Monitores'),
(10, 'Bocinas'),
(11, 'Adaptadores'),
(12, 'Tarjetas SD'),
(13, 'Power Banks'),
(14, 'Routers'),
(15, 'Switches'),
(16, 'Cables HDMI'),
(17, 'Cables USB'),
(18, 'Laptops'),
(19, 'Tablets'),
(20, 'Smartphones'),
(21, 'Impresoras'),
(22, 'Escaneres'),
(23, 'Proyectores'),
(24, 'Luces LED'),
(25, 'Ventiladores USB');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `clientes`
--

CREATE TABLE `clientes` (
  `id_cliente` int(11) NOT NULL,
  `nombre` varchar(100) DEFAULT NULL,
  `telefono` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `clientes`
--

INSERT INTO `clientes` (`id_cliente`, `nombre`, `telefono`) VALUES
(1, 'Juan Perez', '70000001'),
(2, 'Ana Lopez', '70000002'),
(3, 'Carlos Ruiz', '70000003'),
(4, 'Maria Gomez', '70000004'),
(5, 'Pedro Flores', '70000005'),
(6, 'Luis Martinez', '70000006'),
(7, 'Sofia Ramirez', '70000007'),
(8, 'Jose Hernandez', '70000008'),
(9, 'Elena Castro', '70000009'),
(10, 'Miguel Flores', '70000010'),
(11, 'Andrea Ruiz', '70000011'),
(12, 'Roberto Gomez', '70000012'),
(13, 'Paola Diaz', '70000013'),
(14, 'Kevin Torres', '70000014'),
(15, 'Daniel Perez', '70000015'),
(16, 'Gabriela Lopez', '70000016'),
(17, 'Fernando Cruz', '70000017'),
(18, 'Patricia Molina', '70000018'),
(19, 'Javier Ramos', '70000019'),
(20, 'Lucia Morales', '70000020'),
(21, 'Oscar Reyes', '70000021'),
(22, 'Valeria Campos', '70000022'),
(23, 'Ricardo Vega', '70000023'),
(24, 'Carolina Silva', '70000024'),
(25, 'Mario Castillo', '70000025');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `compras`
--

CREATE TABLE `compras` (
  `id_compra` int(11) NOT NULL,
  `fecha` date DEFAULT NULL,
  `id_proveedor` int(11) DEFAULT NULL,
  `id_producto` int(11) DEFAULT NULL,
  `cantidad` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `compras`
--

INSERT INTO `compras` (`id_compra`, `fecha`, `id_proveedor`, `id_producto`, `cantidad`) VALUES
(1, '2026-05-20', 1, 1, 20),
(2, '2026-05-21', 2, 2, 15),
(3, '2026-05-22', 3, 3, 25),
(4, '2026-05-23', 4, 4, 30),
(5, '2026-05-24', 5, 5, 40),
(6, '2026-05-25', 6, 6, 20),
(7, '2026-05-26', 7, 7, 25),
(8, '2026-05-27', 8, 8, 15),
(9, '2026-05-28', 9, 9, 10),
(10, '2026-05-29', 10, 10, 18),
(11, '2026-05-30', 11, 11, 50),
(12, '2026-05-31', 12, 12, 40),
(13, '2026-06-01', 13, 13, 20),
(14, '2026-06-02', 14, 14, 15),
(15, '2026-06-03', 15, 15, 12),
(16, '2026-06-04', 16, 16, 60),
(17, '2026-06-05', 17, 17, 70),
(18, '2026-06-06', 18, 18, 8),
(19, '2026-06-07', 19, 19, 10),
(20, '2026-06-08', 20, 20, 12),
(21, '2026-06-09', 21, 21, 5),
(22, '2026-06-10', 22, 22, 6),
(23, '2026-06-11', 23, 23, 4),
(24, '2026-06-12', 24, 24, 30),
(25, '2026-06-13', 25, 25, 25);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `empleados`
--

CREATE TABLE `empleados` (
  `id_empleado` int(11) NOT NULL,
  `nombre` varchar(100) DEFAULT NULL,
  `cargo` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `empleados`
--

INSERT INTO `empleados` (`id_empleado`, `nombre`, `cargo`) VALUES
(1, 'Luis Torres', 'Vendedor'),
(2, 'Jose Martinez', 'Gerente'),
(3, 'Sofia Diaz', 'Cajera'),
(4, 'Ricardo Cruz', 'Bodeguero'),
(5, 'Elena Ramos', 'Supervisora'),
(6, 'Carlos Mendoza', 'Vendedor'),
(7, 'Ana Torres', 'Cajera'),
(8, 'Mario Diaz', 'Bodeguero'),
(9, 'Lucia Perez', 'Supervisora'),
(10, 'Jorge Ramos', 'Vendedor'),
(11, 'Patricia Flores', 'Cajera'),
(12, 'Miguel Castro', 'Gerente'),
(13, 'Kevin Ruiz', 'Vendedor'),
(14, 'Andrea Gomez', 'Supervisora'),
(15, 'Oscar Hernandez', 'Bodeguero'),
(16, 'Valeria Cruz', 'Vendedor'),
(17, 'Fernando Lopez', 'Cajera'),
(18, 'Gabriela Reyes', 'Supervisora'),
(19, 'Roberto Silva', 'Vendedor'),
(20, 'Daniel Martinez', 'Bodeguero'),
(21, 'Paola Campos', 'Cajera'),
(22, 'Ricardo Morales', 'Vendedor'),
(23, 'Elena Vega', 'Gerente'),
(24, 'Javier Castillo', 'Supervisor'),
(25, 'Carolina Romero', 'Vendedora');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos`
--

CREATE TABLE `productos` (
  `id_producto` int(11) NOT NULL,
  `nombre` varchar(100) DEFAULT NULL,
  `precio` decimal(10,2) DEFAULT NULL,
  `stock` int(11) DEFAULT NULL,
  `id_categoria` int(11) DEFAULT NULL,
  `id_proveedor` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `productos`
--

INSERT INTO `productos` (`id_producto`, `nombre`, `precio`, `stock`, `id_categoria`, `id_proveedor`) VALUES
(1, 'Audifonos Bluetooth', 25.00, 15, 1, 1),
(2, 'Teclado Mecanico', 45.00, 10, 2, 2),
(3, 'Mouse Gamer', 20.00, 20, 3, 3),
(4, 'Cargador USB-C', 15.00, 30, 4, 4),
(5, 'Memoria USB 64GB', 12.00, 25, 5, 5),
(6, 'Disco Duro 1TB', 55.00, 12, 6, 6),
(7, 'Webcam HD', 30.00, 18, 7, 7),
(8, 'Microfono USB', 28.00, 10, 8, 8),
(9, 'Monitor 24 Pulgadas', 120.00, 8, 9, 9),
(10, 'Bocina Bluetooth', 35.00, 14, 10, 10),
(11, 'Adaptador USB', 8.00, 40, 11, 11),
(12, 'Tarjeta SD 32GB', 10.00, 25, 12, 12),
(13, 'Power Bank 10000mAh', 22.00, 15, 13, 13),
(14, 'Router WiFi', 40.00, 10, 14, 14),
(15, 'Switch 8 Puertos', 50.00, 6, 15, 15),
(16, 'Cable HDMI 2 Metros', 7.00, 50, 16, 16),
(17, 'Cable USB Tipo C', 5.00, 60, 17, 17),
(18, 'Laptop Basica', 450.00, 5, 18, 18),
(19, 'Tablet Android', 180.00, 7, 19, 19),
(20, 'Smartphone Gama Media', 250.00, 9, 20, 20),
(21, 'Impresora Multifuncional', 90.00, 4, 21, 21),
(22, 'Escaner Portatil', 70.00, 3, 22, 22),
(23, 'Proyector LED', 200.00, 2, 23, 23),
(24, 'Luz LED USB', 6.00, 35, 24, 24),
(25, 'Ventilador USB', 12.00, 20, 25, 25);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `proveedores`
--

CREATE TABLE `proveedores` (
  `id_proveedor` int(11) NOT NULL,
  `nombre` varchar(100) DEFAULT NULL,
  `telefono` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `proveedores`
--

INSERT INTO `proveedores` (`id_proveedor`, `nombre`, `telefono`) VALUES
(1, 'Tech Supply', '77770001'),
(2, 'Electronica SV', '77770002'),
(3, 'Digital Store', '77770003'),
(4, 'MegaTech', '77770004'),
(5, 'Importadora ES', '77770005'),
(6, 'TecnoWorld', '77770006'),
(7, 'CompuCenter', '77770007'),
(8, 'Global Tech', '77770008'),
(9, 'Smart Devices', '77770009'),
(10, 'Electronix', '77770010'),
(11, 'Importadora Digital', '77770011'),
(12, 'SV Technology', '77770012'),
(13, 'Accesorios Plus', '77770013'),
(14, 'Innovatec', '77770014'),
(15, 'Tech House', '77770015'),
(16, 'Mega Electronics', '77770016'),
(17, 'Net Solutions', '77770017'),
(18, 'Data Systems', '77770018'),
(19, 'Future Tech', '77770019'),
(20, 'PC Market', '77770020'),
(21, 'Hardware Pro', '77770021'),
(22, 'Techno Import', '77770022'),
(23, 'Digital Express', '77770023'),
(24, 'Smart Tech', '77770024'),
(25, 'CompuStore', '77770025');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ventas`
--

CREATE TABLE `ventas` (
  `id_venta` int(11) NOT NULL,
  `fecha` date DEFAULT NULL,
  `id_cliente` int(11) DEFAULT NULL,
  `id_producto` int(11) DEFAULT NULL,
  `cantidad` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `ventas`
--

INSERT INTO `ventas` (`id_venta`, `fecha`, `id_cliente`, `id_producto`, `cantidad`) VALUES
(1, '2026-06-01', 1, 1, 2),
(2, '2026-06-02', 2, 2, 1),
(3, '2026-06-03', 3, 3, 3),
(4, '2026-06-04', 4, 4, 2),
(5, '2026-06-05', 5, 5, 1),
(6, '2026-06-06', 6, 6, 1),
(7, '2026-06-07', 7, 7, 2),
(8, '2026-06-08', 8, 8, 1),
(9, '2026-06-09', 9, 9, 1),
(10, '2026-06-10', 10, 10, 2),
(11, '2026-06-11', 11, 11, 3),
(12, '2026-06-12', 12, 12, 2),
(13, '2026-06-13', 13, 13, 1),
(14, '2026-06-14', 14, 14, 1),
(15, '2026-06-15', 15, 15, 2),
(16, '2026-06-16', 16, 16, 4),
(17, '2026-06-17', 17, 17, 3),
(18, '2026-06-18', 18, 18, 1),
(19, '2026-06-19', 19, 19, 1),
(20, '2026-06-20', 20, 20, 2),
(21, '2026-06-21', 21, 21, 1),
(22, '2026-06-22', 22, 22, 1),
(23, '2026-06-23', 23, 23, 1),
(24, '2026-06-24', 24, 24, 3),
(25, '2026-06-25', 25, 25, 2);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `categorias`
--
ALTER TABLE `categorias`
  ADD PRIMARY KEY (`id_categoria`);

--
-- Indices de la tabla `clientes`
--
ALTER TABLE `clientes`
  ADD PRIMARY KEY (`id_cliente`);

--
-- Indices de la tabla `compras`
--
ALTER TABLE `compras`
  ADD PRIMARY KEY (`id_compra`),
  ADD KEY `id_proveedor` (`id_proveedor`),
  ADD KEY `id_producto` (`id_producto`);

--
-- Indices de la tabla `empleados`
--
ALTER TABLE `empleados`
  ADD PRIMARY KEY (`id_empleado`);

--
-- Indices de la tabla `productos`
--
ALTER TABLE `productos`
  ADD PRIMARY KEY (`id_producto`),
  ADD KEY `id_categoria` (`id_categoria`),
  ADD KEY `id_proveedor` (`id_proveedor`);

--
-- Indices de la tabla `proveedores`
--
ALTER TABLE `proveedores`
  ADD PRIMARY KEY (`id_proveedor`);

--
-- Indices de la tabla `ventas`
--
ALTER TABLE `ventas`
  ADD PRIMARY KEY (`id_venta`),
  ADD KEY `id_cliente` (`id_cliente`),
  ADD KEY `id_producto` (`id_producto`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `categorias`
--
ALTER TABLE `categorias`
  MODIFY `id_categoria` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT de la tabla `clientes`
--
ALTER TABLE `clientes`
  MODIFY `id_cliente` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT de la tabla `compras`
--
ALTER TABLE `compras`
  MODIFY `id_compra` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT de la tabla `empleados`
--
ALTER TABLE `empleados`
  MODIFY `id_empleado` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT de la tabla `productos`
--
ALTER TABLE `productos`
  MODIFY `id_producto` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT de la tabla `proveedores`
--
ALTER TABLE `proveedores`
  MODIFY `id_proveedor` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT de la tabla `ventas`
--
ALTER TABLE `ventas`
  MODIFY `id_venta` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `compras`
--
ALTER TABLE `compras`
  ADD CONSTRAINT `compras_ibfk_1` FOREIGN KEY (`id_proveedor`) REFERENCES `proveedores` (`id_proveedor`),
  ADD CONSTRAINT `compras_ibfk_2` FOREIGN KEY (`id_producto`) REFERENCES `productos` (`id_producto`);

--
-- Filtros para la tabla `productos`
--
ALTER TABLE `productos`
  ADD CONSTRAINT `productos_ibfk_1` FOREIGN KEY (`id_categoria`) REFERENCES `categorias` (`id_categoria`),
  ADD CONSTRAINT `productos_ibfk_2` FOREIGN KEY (`id_proveedor`) REFERENCES `proveedores` (`id_proveedor`);

--
-- Filtros para la tabla `ventas`
--
ALTER TABLE `ventas`
  ADD CONSTRAINT `ventas_ibfk_1` FOREIGN KEY (`id_cliente`) REFERENCES `clientes` (`id_cliente`),
  ADD CONSTRAINT `ventas_ibfk_2` FOREIGN KEY (`id_producto`) REFERENCES `productos` (`id_producto`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
