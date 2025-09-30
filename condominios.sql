-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 30-09-2025 a las 21:36:53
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
-- Base de datos: `condominios`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `depto`
--

CREATE TABLE `depto` (
  `codigo` int(10) NOT NULL,
  `nombre` varchar(45) NOT NULL,
  `director` varchar(45) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `depto`
--

INSERT INTO `depto` (`codigo`, `nombre`, `director`) VALUES
(100, 'Sistemas', 'Ana López'),
(101, 'Recursos Humanos', 'María González'),
(102, 'Finanzas', 'Carlos López'),
(103, 'Sistemas', 'Fernanda Martínez'),
(104, 'Marketing', 'Jorge Ramírez'),
(105, 'Ventas', 'Lucía Hernández'),
(106, 'Logística', 'Diego Torres'),
(107, 'Legal', 'Paola Castillo'),
(108, 'Atención al Cliente', 'Andrés Flores'),
(109, 'Innovación', 'Valeria Sánchez');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `empleados`
--

CREATE TABLE `empleados` (
  `curp` int(10) NOT NULL,
  `nombreE` varchar(45) NOT NULL,
  `cat` varchar(45) DEFAULT NULL,
  `ded` varchar(45) DEFAULT NULL,
  `codigo1` int(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `empleados`
--

INSERT INTO `empleados` (`curp`, `nombreE`, `cat`, `ded`, `codigo1`) VALUES
(1, 'Juan Pérez', 'CatA', 'DedX', 100),
(2, 'María González', 'CatB', 'DedY', 101),
(3, 'Carlos López', 'CatA', 'DedZ', 102),
(4, 'Fernanda Martínez', 'CatC', 'DedX', 103),
(5, 'Jorge Ramírez', 'CatB', 'DedY', 104),
(6, 'Lucía Hernández', 'CatA', 'DedZ', 105),
(7, 'Diego Torres', 'CatC', 'DedX', 106),
(8, 'Paola Castillo', 'CatB', 'DedY', 107),
(9, 'Andrés Flores', 'CatA', 'DedZ', 108),
(10, 'Valeria Sánchez', 'CatC', 'DedX', 109);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `depto`
--
ALTER TABLE `depto`
  ADD PRIMARY KEY (`codigo`);

--
-- Indices de la tabla `empleados`
--
ALTER TABLE `empleados`
  ADD PRIMARY KEY (`curp`),
  ADD UNIQUE KEY `codigo1` (`codigo1`);

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `depto`
--
ALTER TABLE `depto`
  ADD CONSTRAINT `fk_depto_empleado` FOREIGN KEY (`codigo`) REFERENCES `empleados` (`codigo1`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
