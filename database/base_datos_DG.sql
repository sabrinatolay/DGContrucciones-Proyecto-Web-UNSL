-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 27-11-2025 a las 20:27:37
-- Versión del servidor: 10.4.32-MariaDB-log
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `calificacion`
--
CREATE DATABASE IF NOT EXISTS `calificacion` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `calificacion`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `avatar`
--

CREATE TABLE `avatar` (
  `a_id` int(11) NOT NULL,
  `a_url` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `avatar`
--

INSERT INTO `avatar` (`a_id`, `a_url`) VALUES
(1, 'imagenes/postulante2.jpg'),
(2, 'imagenes/solicitante2.jpg'),
(3, 'imagenes/postulante2.jpg'),
(4, 'imagenes/solicitante2.jpg');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `calificacion_apostulante`
--

CREATE TABLE `calificacion_apostulante` (
  `id` int(11) NOT NULL,
  `calificacion` int(11) NOT NULL,
  `comentario` text DEFAULT NULL,
  `fecha` timestamp NOT NULL DEFAULT current_timestamp(),
  `id_envio` int(11) DEFAULT NULL,
  `id_postulante` varchar(20) DEFAULT NULL,
  `id_solicitante` varchar(22) DEFAULT NULL,
  `contado_negativo` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `calificacion_apostulante`
--

INSERT INTO `calificacion_apostulante` (`id`, `calificacion`, `comentario`, `fecha`, `id_envio`, `id_postulante`, `id_solicitante`, `contado_negativo`) VALUES
(3, 3, 'jjj', '2024-10-22 01:35:25', NULL, NULL, NULL, 0),
(7, 0, '', '2024-10-21 20:08:20', 125, '18879000', NULL, 1),
(12, 0, '', '2024-10-31 20:21:54', 130, '18879000', NULL, 1),
(17, 3, 'dsdddsd', '2024-11-11 15:20:30', 137, '18879000', NULL, 0),
(18, 2, 'jkjkj', '2024-11-11 20:20:28', 137, '18879000', '36102866', 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `calificacion_asolicitante`
--

CREATE TABLE `calificacion_asolicitante` (
  `id` int(11) NOT NULL,
  `calificacion` int(11) DEFAULT NULL,
  `comentario` text DEFAULT NULL,
  `fecha` timestamp NOT NULL DEFAULT current_timestamp(),
  `id_envio` int(11) DEFAULT NULL,
  `id_solicitante` varchar(22) DEFAULT NULL,
  `id_postulante` varchar(22) DEFAULT NULL,
  `contado_negativo` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `calificacion_asolicitante`
--

INSERT INTO `calificacion_asolicitante` (`id`, `calificacion`, `comentario`, `fecha`, `id_envio`, `id_solicitante`, `id_postulante`, `contado_negativo`) VALUES
(10, 4, 'lllllllllllllllllllll', '2024-10-25 20:24:20', 95, '36102866', NULL, 0),
(11, 4, 'dsd fffff', '2024-10-25 21:54:35', 96, '36102866', NULL, 0),
(21, 4, 'jjj hhhjjk', '2024-10-27 23:21:18', 99, '36102866', NULL, 0),
(76, 0, '', '2024-10-08 01:35:54', 110, '36102866', NULL, 1),
(86, 3, 'hhhhhhh', '2024-11-10 05:19:58', 133, '123456789', NULL, 0),
(87, 0, '', '2024-11-11 01:53:59', 135, '36102866', NULL, 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `envio`
--

CREATE TABLE `envio` (
  `id_envio` int(11) NOT NULL,
  `id_solicitante` varchar(22) NOT NULL,
  `id_postulante` varchar(22) NOT NULL,
  `fecha_envio` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `estado` enum('pendiente','entregado') DEFAULT 'pendiente',
  `id_publicacion` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `envio`
--

INSERT INTO `envio` (`id_envio`, `id_solicitante`, `id_postulante`, `fecha_envio`, `estado`, `id_publicacion`) VALUES
(95, '36102866', '18879000', '2024-11-10 04:33:00', 'entregado', 2),
(96, '36102866', '18879000', '2024-10-25 21:54:18', 'entregado', 4),
(99, '36102866', '18879000', '2024-11-10 04:33:12', 'entregado', 3),
(110, '36102866', '18879000', '2024-10-08 01:33:46', 'entregado', 10),
(125, '36102866', '18879000', '2024-10-21 20:05:04', 'entregado', 11),
(130, '36102866', '18879000', '2024-10-31 20:21:50', 'entregado', 5),
(133, '', '', '2024-11-10 04:42:50', 'entregado', 6),
(134, '', '', '2024-11-10 18:49:20', 'entregado', 7),
(135, '', '', '2024-11-11 01:49:50', 'entregado', 9),
(137, '', '', '2024-11-11 22:34:54', 'entregado', 8);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `postulacion`
--

CREATE TABLE `postulacion` (
  `id` int(11) NOT NULL,
  `id_usuario` varchar(22) DEFAULT NULL,
  `id_publicacion` int(11) DEFAULT NULL,
  `monto` decimal(10,2) DEFAULT NULL,
  `comentario` text DEFAULT NULL,
  `fecha_postulacion` datetime DEFAULT current_timestamp(),
  `estado` enum('pendiente','elegido','rechazado') DEFAULT 'pendiente'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `postulacion`
--

INSERT INTO `postulacion` (`id`, `id_usuario`, `id_publicacion`, `monto`, `comentario`, `fecha_postulacion`, `estado`) VALUES
(20, '18879000', 3, 6666.00, 'kkkkk', '2024-10-24 19:48:56', 'elegido'),
(21, '18879000', 4, 444.00, 'jkjk', '2024-10-24 20:06:31', 'pendiente'),
(22, '18879000', 4, 8888.00, 'jjjjjj', '2024-10-25 01:49:34', 'pendiente'),
(23, '18879000', 2, 200.00, 'saksalksa', '2024-10-25 16:09:40', 'pendiente'),
(24, '18879000', 4, 2000.00, 'ffff', '2024-10-25 18:53:29', 'pendiente'),
(27, '18879000', 3, 666.00, 'hjhjkh', '2024-10-27 18:47:11', 'pendiente'),
(32, '18879000', 10, 444.00, 'jjj', '2024-10-27 22:33:42', 'pendiente'),
(48, '18879000', 2, 55.00, 'hhh', '2024-10-31 16:59:48', 'pendiente'),
(49, '18879000', 11, 555.00, 'hhhj', '2024-10-31 17:00:26', 'pendiente'),
(50, '18879000', 5, 77.00, 'nnn', '2024-10-31 17:14:11', 'pendiente'),
(51, '18879000', 3, 3.00, 'fffff', '2024-11-10 01:31:53', 'pendiente'),
(52, '18879000', 6, 5.00, '555', '2024-11-10 01:37:32', 'elegido'),
(53, '18879000', 7, 777.00, 'jjj', '2024-11-10 13:47:31', 'elegido'),
(54, '18879000', 9, 3333.00, 'ddddddddddddd', '2024-11-10 22:39:59', 'elegido'),
(55, '18879000', 8, 555.00, 'hfhhf', '2024-11-10 22:56:21', 'elegido'),
(56, '18879000', 8, 333.00, 'sasa', '2024-11-11 11:48:33', 'pendiente'),
(57, '18879000', 8, 333.00, '3333', '2024-11-11 16:36:37', 'pendiente'),
(58, '18879000', 8, 222.00, 'sss', '2024-11-11 19:34:21', 'pendiente');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `publicacion`
--

CREATE TABLE `publicacion` (
  `id_publicacion` int(11) NOT NULL,
  `id_usuario` varchar(22) DEFAULT NULL,
  `origen` varchar(255) NOT NULL,
  `destino` varchar(255) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `volumen` decimal(10,2) DEFAULT NULL,
  `peso` decimal(10,2) DEFAULT NULL,
  `pu_foto` varchar(300) NOT NULL,
  `fecha_creacion` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `publicacion`
--

INSERT INTO `publicacion` (`id_publicacion`, `id_usuario`, `origen`, `destino`, `descripcion`, `volumen`, `peso`, `pu_foto`, `fecha_creacion`) VALUES
(2, '36102866', 'San Luis', 'Mendoza', '0', 20.00, 20.00, '', '2024-10-24 02:17:11'),
(3, '36102866', 'Cordoba', 'Mendoza', '0', 12.00, 12.00, '', '2024-10-24 02:17:38'),
(4, '36102866', 'Cordoba', 'Mendoza', '0', 12.00, 12.00, '', '2024-10-24 02:24:45'),
(5, '36102866', 'San Luis', 'Mendoza', 'dddd', 20.00, 20.00, '', '2024-10-25 21:57:42'),
(6, '123456789', 'Cordoba', 'Mendoza', 'ddd', 22222.00, 222.00, '', '2024-10-25 22:06:31'),
(7, '36102866', 'San Juan', 'San Luis', 'kkkk', 22.00, 222.00, '', '2024-10-27 23:53:53'),
(8, '36102866', 'Cordoba', 'Mendoza', 'ffff', 3.00, 3.00, 'imagenes/paquete2.jpg', '2024-10-28 00:52:30'),
(9, '36102866', 'San Juan', 'Cordoba', 'dd', 77.00, 77.00, '', '2024-10-28 00:52:44'),
(10, '36102866', 'San Luis', 'Rio negro', 'ff', 44.00, 44.00, '', '2024-10-28 00:53:24'),
(11, '36102866', 'San Juan', 'Cordoba', 'dd', 77.00, 77.00, 'imagenes/paquete2.jpg', '2024-10-28 00:53:31');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL,
  `id_usuario` varchar(20) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `responsable` tinyint(1) DEFAULT 0,
  `fecha_registro` timestamp NOT NULL DEFAULT current_timestamp(),
  `tipo_usuario` enum('solicitante','postulante') NOT NULL,
  `calificaciones_negativas` int(11) DEFAULT 0,
  `avatar` int(250) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id`, `id_usuario`, `nombre`, `email`, `password`, `responsable`, `fecha_registro`, `tipo_usuario`, `calificaciones_negativas`, `avatar`) VALUES
(1, '36102866', 'Sabrina', 'sabrinatolay@gmail.com', '$2y$10$82rfLZXkv5DyITsQ2AfOCOtUfjcg/oMa2IpPEBickEwSNRpMs8u0.', 1, '2024-10-24 01:21:27', 'solicitante', 1, 2),
(2, '36456789', 'Facundo', 'fa@gmail.com', '$2y$10$kkLGjEYkw81Bn3B3lkQ4uukgRwe/s.By6RW6kf0wt1MSZ4IRlKKK.', 0, '2024-10-24 01:21:59', 'postulante', 0, 3),
(36102871, '18879000', 'Jose', 'josetolay1965@gmail.com', '$2y$10$dYKuvrx.D2sDyJVj3HaCdug3Nx.ooarBJ2zMXDV8ZQiF8XDLsyQ.C', 0, '2024-10-24 20:01:27', 'postulante', 1, 1),
(36102872, '123456789', 'Alfredo', 'a@gmail.com', '$2y$10$icR5aei2bbAMLsLXH2EXt.zl4P8BdB3QpcdmO72MrNx4IJdZLMG5W', 0, '2024-10-25 21:59:20', 'solicitante', 0, 4);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `vehiculo`
--

CREATE TABLE `vehiculo` (
  `v_id` int(11) NOT NULL,
  `v_id_usuario` varchar(22) NOT NULL,
  `v_foto` varchar(300) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `vehiculo`
--

INSERT INTO `vehiculo` (`v_id`, `v_id_usuario`, `v_foto`) VALUES
(1, '18879000', 'imagenes/toyotacorolla.jpg'),
(2, '36456789', 'imagenes/transportePostulante2.jpg');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `avatar`
--
ALTER TABLE `avatar`
  ADD PRIMARY KEY (`a_id`);

--
-- Indices de la tabla `calificacion_apostulante`
--
ALTER TABLE `calificacion_apostulante`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_envio_calificacion_apostulante` (`id_envio`);

--
-- Indices de la tabla `calificacion_asolicitante`
--
ALTER TABLE `calificacion_asolicitante`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `id_publicacion` (`id_envio`),
  ADD KEY `id_solicitante` (`id_solicitante`);

--
-- Indices de la tabla `envio`
--
ALTER TABLE `envio`
  ADD PRIMARY KEY (`id_envio`),
  ADD UNIQUE KEY `id_publicacion` (`id_publicacion`),
  ADD KEY `id_postulante` (`id_postulante`),
  ADD KEY `id_solicitante` (`id_solicitante`);

--
-- Indices de la tabla `postulacion`
--
ALTER TABLE `postulacion`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_publicacion` (`id_publicacion`),
  ADD KEY `fk_usuario` (`id_usuario`);

--
-- Indices de la tabla `publicacion`
--
ALTER TABLE `publicacion`
  ADD PRIMARY KEY (`id_publicacion`),
  ADD KEY `id_usuario` (`id_usuario`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `unique_id_usuario` (`id_usuario`),
  ADD UNIQUE KEY `id` (`id`),
  ADD KEY `avatar` (`avatar`);

--
-- Indices de la tabla `vehiculo`
--
ALTER TABLE `vehiculo`
  ADD PRIMARY KEY (`v_id`),
  ADD KEY `v_id_usuario` (`v_id_usuario`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `calificacion_apostulante`
--
ALTER TABLE `calificacion_apostulante`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT de la tabla `calificacion_asolicitante`
--
ALTER TABLE `calificacion_asolicitante`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=88;

--
-- AUTO_INCREMENT de la tabla `envio`
--
ALTER TABLE `envio`
  MODIFY `id_envio` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=138;

--
-- AUTO_INCREMENT de la tabla `postulacion`
--
ALTER TABLE `postulacion`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=59;

--
-- AUTO_INCREMENT de la tabla `publicacion`
--
ALTER TABLE `publicacion`
  MODIFY `id_publicacion` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36102873;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `calificacion_apostulante`
--
ALTER TABLE `calificacion_apostulante`
  ADD CONSTRAINT `fk_envio_calificacion_apostulante` FOREIGN KEY (`id_envio`) REFERENCES `envio` (`id_envio`) ON DELETE CASCADE;

--
-- Filtros para la tabla `calificacion_asolicitante`
--
ALTER TABLE `calificacion_asolicitante`
  ADD CONSTRAINT `calificacion_asolicitante_ibfk_1` FOREIGN KEY (`id_envio`) REFERENCES `envio` (`id_envio`),
  ADD CONSTRAINT `calificacion_asolicitante_ibfk_2` FOREIGN KEY (`id_solicitante`) REFERENCES `usuarios` (`id_usuario`);

--
-- Filtros para la tabla `envio`
--
ALTER TABLE `envio`
  ADD CONSTRAINT `envio_ibfk_1` FOREIGN KEY (`id_publicacion`) REFERENCES `publicacion` (`id_publicacion`);

--
-- Filtros para la tabla `postulacion`
--
ALTER TABLE `postulacion`
  ADD CONSTRAINT `fk_publicacion` FOREIGN KEY (`id_publicacion`) REFERENCES `publicacion` (`id_publicacion`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`) ON DELETE CASCADE;

--
-- Filtros para la tabla `publicacion`
--
ALTER TABLE `publicacion`
  ADD CONSTRAINT `publicacion_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`);

--
-- Filtros para la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD CONSTRAINT `usuarios_ibfk_1` FOREIGN KEY (`avatar`) REFERENCES `avatar` (`a_id`);

--
-- Filtros para la tabla `vehiculo`
--
ALTER TABLE `vehiculo`
  ADD CONSTRAINT `vehiculo_ibfk_1` FOREIGN KEY (`v_id_usuario`) REFERENCES `usuarios` (`id_usuario`);
--
-- Base de datos: `carrera`
--
CREATE DATABASE IF NOT EXISTS `carrera` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `carrera`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `alumnos`
--

CREATE TABLE `alumnos` (
  `IDAlumno` int(11) NOT NULL,
  `DNI` varchar(20) NOT NULL,
  `Nombre` varchar(50) NOT NULL,
  `Apellido` varchar(50) NOT NULL,
  `FechaNacimiento` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `alumnos`
--

INSERT INTO `alumnos` (`IDAlumno`, `DNI`, `Nombre`, `Apellido`, `FechaNacimiento`) VALUES
(1, '36182867', 'Sabrina', 'Tolay', '2024-10-16'),
(3, '38900789', 'Rosa', 'Juarez', '2024-10-06');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `inscripciones`
--

CREATE TABLE `inscripciones` (
  `IDInscripcion` int(11) NOT NULL,
  `IDAlumno` int(11) DEFAULT NULL,
  `IDMateria` int(11) DEFAULT NULL,
  `FechaInscripcion` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `inscripciones`
--

INSERT INTO `inscripciones` (`IDInscripcion`, `IDAlumno`, `IDMateria`, `FechaInscripcion`) VALUES
(2, 3, 1, '2024-10-13');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `materias`
--

CREATE TABLE `materias` (
  `IDMateria` int(11) NOT NULL,
  `NombreMateria` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `materias`
--

INSERT INTO `materias` (`IDMateria`, `NombreMateria`) VALUES
(1, 'Matematicas'),
(2, 'Lengua');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `notas`
--

CREATE TABLE `notas` (
  `IDNota` int(11) NOT NULL,
  `IDAlumno` int(11) DEFAULT NULL,
  `IDMateria` int(11) DEFAULT NULL,
  `Nota` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `notas`
--

INSERT INTO `notas` (`IDNota`, `IDAlumno`, `IDMateria`, `Nota`) VALUES
(1, 1, 1, 8),
(2, 1, 1, 9),
(3, 3, 2, 10),
(4, 3, 1, 10);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `alumnos`
--
ALTER TABLE `alumnos`
  ADD PRIMARY KEY (`IDAlumno`),
  ADD UNIQUE KEY `DNI` (`DNI`);

--
-- Indices de la tabla `inscripciones`
--
ALTER TABLE `inscripciones`
  ADD PRIMARY KEY (`IDInscripcion`),
  ADD KEY `IDAlumno` (`IDAlumno`),
  ADD KEY `IDMateria` (`IDMateria`);

--
-- Indices de la tabla `materias`
--
ALTER TABLE `materias`
  ADD PRIMARY KEY (`IDMateria`);

--
-- Indices de la tabla `notas`
--
ALTER TABLE `notas`
  ADD PRIMARY KEY (`IDNota`),
  ADD KEY `IDAlumno` (`IDAlumno`),
  ADD KEY `IDMateria` (`IDMateria`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `alumnos`
--
ALTER TABLE `alumnos`
  MODIFY `IDAlumno` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `inscripciones`
--
ALTER TABLE `inscripciones`
  MODIFY `IDInscripcion` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `materias`
--
ALTER TABLE `materias`
  MODIFY `IDMateria` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `notas`
--
ALTER TABLE `notas`
  MODIFY `IDNota` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `inscripciones`
--
ALTER TABLE `inscripciones`
  ADD CONSTRAINT `inscripciones_ibfk_1` FOREIGN KEY (`IDAlumno`) REFERENCES `alumnos` (`IDAlumno`) ON DELETE CASCADE,
  ADD CONSTRAINT `inscripciones_ibfk_2` FOREIGN KEY (`IDMateria`) REFERENCES `materias` (`IDMateria`) ON DELETE CASCADE;

--
-- Filtros para la tabla `notas`
--
ALTER TABLE `notas`
  ADD CONSTRAINT `notas_ibfk_1` FOREIGN KEY (`IDAlumno`) REFERENCES `alumnos` (`IDAlumno`) ON DELETE CASCADE,
  ADD CONSTRAINT `notas_ibfk_2` FOREIGN KEY (`IDMateria`) REFERENCES `materias` (`IDMateria`) ON DELETE CASCADE;
--
-- Base de datos: `carrito_compras`
--
CREATE DATABASE IF NOT EXISTS `carrito_compras` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `carrito_compras`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `carrito`
--

CREATE TABLE `carrito` (
  `id` int(11) NOT NULL,
  `producto_id` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos`
--

CREATE TABLE `productos` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `precio` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `productos`
--

INSERT INTO `productos` (`id`, `nombre`, `precio`) VALUES
(1, 'Flores', 1200.00),
(2, 'Dulces', 300.00);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `carrito`
--
ALTER TABLE `carrito`
  ADD PRIMARY KEY (`id`),
  ADD KEY `producto_id` (`producto_id`);

--
-- Indices de la tabla `productos`
--
ALTER TABLE `productos`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `carrito`
--
ALTER TABLE `carrito`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT de la tabla `productos`
--
ALTER TABLE `productos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `carrito`
--
ALTER TABLE `carrito`
  ADD CONSTRAINT `carrito_ibfk_1` FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`);
--
-- Base de datos: `congreso`
--
CREATE DATABASE IF NOT EXISTS `congreso` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `congreso`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `eventos`
--

CREATE TABLE `eventos` (
  `ID` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `descripcion` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `eventos`
--

INSERT INTO `eventos` (`ID`, `nombre`, `descripcion`) VALUES
(1, 'prueba', 'esto es un evento planeado de prueba'),
(2, 's', 'ddddddddddd');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `publicaciones`
--

CREATE TABLE `publicaciones` (
  `ID` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `autor` varchar(100) NOT NULL,
  `comentario` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `publicaciones`
--

INSERT INTO `publicaciones` (`ID`, `nombre`, `autor`, `comentario`) VALUES
(1, 'prueba', 'Sabrina', 'esto es una publicacion prueba'),
(2, 'Facundo', 'Sabrina', 'fdfd');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario`
--

CREATE TABLE `usuario` (
  `ID` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `clave` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuario`
--

INSERT INTO `usuario` (`ID`, `nombre`, `clave`) VALUES
(1, 'Sabrina', '1111'),
(2, 'Facundo', '2222'),
(3, 'Rebeca ', '3333');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `eventos`
--
ALTER TABLE `eventos`
  ADD PRIMARY KEY (`ID`);

--
-- Indices de la tabla `publicaciones`
--
ALTER TABLE `publicaciones`
  ADD PRIMARY KEY (`ID`);

--
-- Indices de la tabla `usuario`
--
ALTER TABLE `usuario`
  ADD PRIMARY KEY (`ID`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `eventos`
--
ALTER TABLE `eventos`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `publicaciones`
--
ALTER TABLE `publicaciones`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `usuario`
--
ALTER TABLE `usuario`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
--
-- Base de datos: `consultorio`
--
CREATE DATABASE IF NOT EXISTS `consultorio` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `consultorio`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `medicos`
--

CREATE TABLE `medicos` (
  `IDMedico` int(11) NOT NULL,
  `Nombre` varchar(100) DEFAULT NULL,
  `Apellido` varchar(100) DEFAULT NULL,
  `Especialidad` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `medicos`
--

INSERT INTO `medicos` (`IDMedico`, `Nombre`, `Apellido`, `Especialidad`) VALUES
(1, 'Juan', 'Perez', 'Cardiologia'),
(2, 'Rosa', 'Mendez', 'Pediatra'),
(3, 'Luis', 'Rodriguez', 'Dermatologia');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `medico_paciente`
--

CREATE TABLE `medico_paciente` (
  `IDMedico` int(11) NOT NULL,
  `IDPaciente` int(11) NOT NULL,
  `FechaConsulta` date NOT NULL,
  `Peso` decimal(5,2) DEFAULT NULL,
  `Presion` varchar(20) DEFAULT NULL,
  `Altura` decimal(5,2) DEFAULT NULL,
  `DescripcionConsulta` text DEFAULT NULL,
  `Enfermedades` text DEFAULT NULL,
  `Edad` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `medico_paciente`
--

INSERT INTO `medico_paciente` (`IDMedico`, `IDPaciente`, `FechaConsulta`, `Peso`, `Presion`, `Altura`, `DescripcionConsulta`, `Enfermedades`, `Edad`) VALUES
(1, 17082777, '2024-10-12', 67.00, '12/8', 154.00, 'consulta', 'presion alta', 59),
(2, 17082777, '2024-10-09', 76.00, '11/9', 180.00, 'Rutina', 'Diabetes', 59),
(3, 36182999, '2024-10-08', 56.00, '11/7', 176.00, 'n', 'n', 28),
(3, 40082099, '2024-10-10', 45.00, '12/7', 150.00, 'Apto medico', 'No tiene', 18);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pacientes`
--

CREATE TABLE `pacientes` (
  `IDPaciente` int(11) NOT NULL,
  `Nombre` varchar(100) DEFAULT NULL,
  `Apellido` varchar(100) DEFAULT NULL,
  `FechaNacimiento` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `pacientes`
--

INSERT INTO `pacientes` (`IDPaciente`, `Nombre`, `Apellido`, `FechaNacimiento`) VALUES
(10780999, 'Rosa', 'Perez', '1947-05-12'),
(17082777, 'Pablo', 'Puebla', '2000-03-18'),
(30890459, 'Rebeca', 'Villegas', NULL),
(36182999, 'Sandra', 'Manzano', '2002-01-16'),
(39082999, 'Gonzalo', 'Ramirez', '2000-03-18'),
(40082099, 'Maria', 'Ramirez', '2000-03-18');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `medicos`
--
ALTER TABLE `medicos`
  ADD PRIMARY KEY (`IDMedico`);

--
-- Indices de la tabla `medico_paciente`
--
ALTER TABLE `medico_paciente`
  ADD PRIMARY KEY (`IDMedico`,`IDPaciente`,`FechaConsulta`),
  ADD KEY `IDPaciente` (`IDPaciente`);

--
-- Indices de la tabla `pacientes`
--
ALTER TABLE `pacientes`
  ADD PRIMARY KEY (`IDPaciente`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `medicos`
--
ALTER TABLE `medicos`
  MODIFY `IDMedico` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `pacientes`
--
ALTER TABLE `pacientes`
  MODIFY `IDPaciente` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=40082100;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `medico_paciente`
--
ALTER TABLE `medico_paciente`
  ADD CONSTRAINT `medico_paciente_ibfk_1` FOREIGN KEY (`IDMedico`) REFERENCES `medicos` (`IDMedico`),
  ADD CONSTRAINT `medico_paciente_ibfk_2` FOREIGN KEY (`IDPaciente`) REFERENCES `pacientes` (`IDPaciente`);
--
-- Base de datos: `dg_soluciones`
--
CREATE DATABASE IF NOT EXISTS `dg_soluciones` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `dg_soluciones`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `calificaciones`
--

CREATE TABLE `calificaciones` (
  `id` int(11) NOT NULL,
  `solicitud_id` int(11) NOT NULL,
  `personal_id` int(11) NOT NULL,
  `puntuacion` tinyint(4) NOT NULL CHECK (`puntuacion` between 1 and 5),
  `comentario` text DEFAULT NULL,
  `fecha_calificacion` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `calificaciones`
--

INSERT INTO `calificaciones` (`id`, `solicitud_id`, `personal_id`, `puntuacion`, `comentario`, `fecha_calificacion`) VALUES
(35, 9, 1, 5, 'Exelente trabajo. Me soluciono el problema que tenia de años.', '2025-11-17 12:49:16'),
(36, 12, 1, 3, 'Trabaja muy bien, pero si tardo un poco mas de lo esperado.', '2025-11-18 03:46:35');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `clientes`
--

CREATE TABLE `clientes` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `apellido` varchar(100) NOT NULL,
  `direccion` varchar(255) NOT NULL,
  `telefono` varchar(50) NOT NULL,
  `email` varchar(150) DEFAULT NULL,
  `fecha` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `clientes`
--

INSERT INTO `clientes` (`id`, `nombre`, `apellido`, `direccion`, `telefono`, `email`, `fecha`) VALUES
(12, 'Sabrina', 'Tolay', 'Calle el Bagual 22', '2664238168', 'sabrinatolay@gmail.com', '2025-11-17 04:05:38'),
(13, 'Laura', 'Gomez', 'Calle Los Aromos 542, Barrio Jardines', '2664238168', 'lauragomez@gmail.com', '2025-11-17 06:08:59'),
(14, 'Marcos', 'Quiroga', 'Av. República 2450, Dpto 3B', '2664238168', 'marcosquiroga@gmail.com', '2025-11-17 06:12:09'),
(15, 'Veronica', 'Paredes', 'Pasaje San Javier 1280, Casa 4', '2664238168', 'veroparedes@gmail.com', '2025-11-17 06:16:29');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `convocatorias`
--

CREATE TABLE `convocatorias` (
  `id` int(11) NOT NULL,
  `titulo` varchar(255) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `oficios_requeridos` text DEFAULT NULL,
  `requisitos` text DEFAULT NULL,
  `documentos_requeridos` text DEFAULT NULL,
  `cupos` int(11) DEFAULT NULL,
  `fecha_publicacion` date DEFAULT NULL,
  `fecha_cierre` date DEFAULT NULL,
  `estado` enum('Abierta','Cerrada') DEFAULT 'Abierta'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `convocatorias`
--

INSERT INTO `convocatorias` (`id`, `titulo`, `descripcion`, `oficios_requeridos`, `requisitos`, `documentos_requeridos`, `cupos`, `fecha_publicacion`, `fecha_cierre`, `estado`) VALUES
(2, 'Convocatoria Mercedes', 'Obra de construccion en villa mercedes-san luis', '1 x Electricista, 4 x Plomero', 'Debe contar con:', 'Documentos necesarios a subir : ', 5, '2025-09-29', '2025-11-17', 'Cerrada'),
(3, 'Convocatoria Miramar', 'Se necesita personal para realizar:', '3 x Ayudante Albañil, 2 x Pintor', 'Antecedentes', 'curriculum', 5, '2025-11-02', '2025-11-19', 'Abierta');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `oficios`
--

CREATE TABLE `oficios` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `descripcion` varchar(300) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `oficios`
--

INSERT INTO `oficios` (`id`, `nombre`, `descripcion`) VALUES
(1, 'Construccion', 'Trabajos de albañilería: elevación de paredes, revoques, colocación de cerámicos, terminaciones finas y estructuras sólidas.'),
(3, 'Plomeria', 'Instalación y reparación de sanitarios, colocación de cañerías, mantenimiento de baño y cocina y detección de filtraciones.'),
(6, 'Pintura', 'Trabajos de pintura interior y exterior con acabados finos, garantizando calidad y durabilidad.'),
(7, 'Gas', 'Instalación de gas domiciliario, revisión de pérdidas, conexión de calefones, estufas y cocinas según normas vigentes.');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `personal`
--

CREATE TABLE `personal` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `oficio_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `personal`
--

INSERT INTO `personal` (`id`, `nombre`, `telefono`, `email`, `oficio_id`) VALUES
(1, 'Dario Gonzales', '2664358900', 'dgonzales@gmail.com', 1),
(2, 'Roberto Gonzales', '2664881179', 'rgonzales@gmail.com', 3),
(3, 'Maximiliano Gonzales', '2664881179', 'm@hotmail.com', 6),
(4, 'Gaston Gonzales', '2664238168', 'g@gmail.com', 7);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `postulaciones`
--

CREATE TABLE `postulaciones` (
  `id` int(11) NOT NULL,
  `id_postulante` int(11) DEFAULT NULL,
  `id_convocatoria` int(11) DEFAULT NULL,
  `fecha_postulacion` timestamp NOT NULL DEFAULT current_timestamp(),
  `estado` enum('Pendiente','Aceptado','Rechazado') DEFAULT 'Pendiente'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `postulaciones`
--

INSERT INTO `postulaciones` (`id`, `id_postulante`, `id_convocatoria`, `fecha_postulacion`, `estado`) VALUES
(12, 12, 3, '2025-11-17 10:54:24', 'Pendiente');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `postulantes`
--

CREATE TABLE `postulantes` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `apellido` varchar(100) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `oficio` varchar(100) DEFAULT NULL,
  `matriculado` enum('Si','No') DEFAULT NULL,
  `antecedentes` varchar(255) DEFAULT NULL,
  `archivos` text DEFAULT NULL,
  `experiencia` varchar(3500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `postulantes`
--

INSERT INTO `postulantes` (`id`, `nombre`, `apellido`, `telefono`, `email`, `oficio`, `matriculado`, `antecedentes`, `archivos`, `experiencia`) VALUES
(12, 'Roberto', 'Gomez', '2664238168', 'robertogomez@gmail.com', 'Ayudante Albañil', 'No', 'uploads/1763362464_antecedentes_comprobante.pdf', 'uploads/1763362464_foto_trabajo.jpg', 'He partcipado en muchas obras como ayudante, se hacer hormigon, sea hacer revoque....');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `solicitudes`
--

CREATE TABLE `solicitudes` (
  `id` int(11) NOT NULL,
  `id_cliente` int(11) NOT NULL,
  `titulo` varchar(255) NOT NULL,
  `oficios` text NOT NULL,
  `descripcion` text NOT NULL,
  `fecha_solicitud` timestamp NOT NULL DEFAULT current_timestamp(),
  `fecha_finalizacion` date DEFAULT NULL,
  `estado` enum('pendiente','presupuestado','asignado','finalizado','calificada') NOT NULL DEFAULT 'pendiente',
  `prioridad` enum('baja','normal','alta') NOT NULL DEFAULT 'normal',
  `color` varchar(30) DEFAULT NULL,
  `presupuesto` decimal(10,2) DEFAULT NULL,
  `archivos` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `solicitudes`
--

INSERT INTO `solicitudes` (`id`, `id_cliente`, `titulo`, `oficios`, `descripcion`, `fecha_solicitud`, `fecha_finalizacion`, `estado`, `prioridad`, `color`, `presupuesto`, `archivos`) VALUES
(9, 12, 'Levantamiento de pared', 'Construccion', 'Necesito construir una pared de ladrillo block en el frente para sostener mejor la columna. Aproximadamente 4 metros lineales y 2 metros de altura. Quiero un trabajo firme. El terreno está limpio y bien accesible. Solicito presupuesto con y sin materiales.', '2025-11-17 04:05:38', '2025-11-17', 'calificada', 'normal', '#5fee42', 15000.00, 'uploads/1763352338_pilar2.jpg'),
(10, 13, 'Colocación de Cerámicos en Baño y arreglo de caño pinchado', 'Construccion,Plomeria', 'Necesito retirar los cerámicos antiguos del baño y reemplazarlos por cerámicos nuevos en paredes y piso. El espacio es pequeño (aprox. 2x2 m), pero requiere buena nivelación, instalación prolija y acabado final con juntas. También necesito que se revise el estado del contrapiso antes de colocar el material definitivo. El material ya está comprado, pero necesito mano de obra y herramientas.\r\nY reparacion de pinchadura de caño de techo.', '2025-11-17 06:08:59', '2025-11-24', 'asignado', 'normal', '#5fee42', 250000.00, 'uploads/1763359739_trabajo1.jpg'),
(11, 14, 'Reparación de Termotanque a Gas', 'Gas', 'Mi termotanque dejó de calentar correctamente y sospecho que necesita mantenimiento interno, revisión del quemador o cambio de ánodo. El aparato está instalado en la terraza, con acceso cómodo. Necesito diagnóstico y reparación completa, asegurando funcionamiento seguro y estable. También solicito revisión de pérdida o retorno incorrecto de agua caliente.', '2025-11-17 06:12:09', '2025-11-27', 'pendiente', 'normal', '#5fee42', 0.00, 'uploads/1763359929_termotanque.jpeg'),
(12, 15, 'Construcción de Cierre Perimetral', 'Construccion', 'Necesito construir un cierre perimetral de ladrillo block en el frente y ambos laterales del terreno, incluyendo encadenado y columnas. Aproximadamente 18 metros lineales y 2 metros de altura. Quiero un trabajo firme, bien nivelado y preparado para revoque y pintura futura. El terreno está limpio y bien accesible. Solicito presupuesto con y sin materiales.', '2025-11-17 06:16:29', '2025-11-18', 'calificada', 'baja', '#f0ed49', 15000.00, 'uploads/1763360189_trabajo3.jpg');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `solicitud_personal`
--

CREATE TABLE `solicitud_personal` (
  `id` int(11) NOT NULL,
  `solicitud_id` int(11) NOT NULL,
  `personal_id` int(11) NOT NULL,
  `fecha_asignacion` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `solicitud_personal`
--

INSERT INTO `solicitud_personal` (`id`, `solicitud_id`, `personal_id`, `fecha_asignacion`) VALUES
(11, 9, 1, '2025-11-17 04:26:04'),
(12, 12, 1, '2025-11-18 03:12:22'),
(32, 10, 1, '2025-11-23 00:56:00'),
(33, 10, 2, '2025-11-23 00:56:00');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `trabajos`
--

CREATE TABLE `trabajos` (
  `id_trabajo` int(11) NOT NULL,
  `titulo` varchar(255) NOT NULL,
  `descripcion` text NOT NULL,
  `fecha_realizacion` date NOT NULL,
  `archivos` text DEFAULT NULL,
  `oficio_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `trabajos`
--

INSERT INTO `trabajos` (`id_trabajo`, `titulo`, `descripcion`, `fecha_realizacion`, `archivos`, `oficio_id`) VALUES
(15, 'Colocación de piso sobre bañera rota', 'Descripción: Transformamos un baño reemplazando la bañera rota por un piso nuevo, garantizando funcionalidad y estética.\r\nTarea/s que se realizó: Retiro de bañera dañada, nivelación del piso, colocación de cerámicos o azulejos.\r\nMateriales usados: Cerámicos, adhesivo, lechada.\r\nTiempo de trabajo: 1 día.\r\nDificultades: Superficie irregular tras retirar la bañera.\r\nSoluciones: Nivelación previa para asegurar una correcta colocación de los cerámicos.', '2025-03-11', 'trab_6917409613115.jpg', 3),
(16, 'Colocación de pilar de medidor de luz', 'Descripción: Instalación de pilar de medidor de luz en un barrio nuevo, asegurando correcta conexión y seguridad.\r\nTarea/s que se realizó: Excavación, colocación del pilar y conexión de medidor.\r\nMateriales usados: Pilar de luz, cemento, herramientas eléctricas.\r\nTiempo de trabajo: Medio día.\r\nDificultades: Terreno nuevo con poco acceso.\r\nSoluciones: Preparación del terreno y nivelación previa.', '2025-04-17', 'trab_691741435643e.jpg, trab_691741435690f.jpg', 1),
(17, 'Levantamiento de paredes perimetrales', 'Descripción: Construcción de paredes de ladrillo block para delimitar propiedades y generar seguridad.\r\nTarea/s que se realizó: Colocación de encadenados, armado de bloques, relleno y nivelación.\r\nMateriales usados: Ladrillo block, cemento, arena.\r\nTiempo de trabajo: 2-5 días (según largo del perímetro).\r\nDificultades: Mantener nivel y alineación en perímetro largo.\r\nSoluciones: Uso de guías y encadenados como soporte estructural.', '2025-08-06', 'trab_69174298dcab6.jpg, trab_69174298dcea6.jpg, trab_69174298dd3fe.jpg', 1),
(18, 'Levantamiento de paredes de ladrillo hueco', 'Descripción: Construcción de paredes de ladrillo hueco para delimitar propiedad y/o generar privacidad.\r\nTarea/s que se realizó: Colocación de encadenados, armado de bloques, relleno y nivelación.\r\nMateriales usados: Ladrillo hueco, cemento, arena.\r\nTiempo de trabajo: 2-5 días (según largo del perímetro).\r\nDificultades: Mantener nivel y alineación en perímetro largo.\r\nSoluciones: Uso de guías y encadenados como soporte estructural.\r\n', '2025-02-04', 'trab_6917442003fe6.jpg, trab_6917442004527.jpg, trab_6917442004a96.jpg, trab_6917442004d74.jpg, trab_6917442005003.jpg', 1),
(19, 'Levantamiento de columnas', 'Descripción: Construcción de columnas de ladrillo block para comenzar a cerrar frente\r\nTarea/s que se realizó: Colocación de encadenados, armado de bloques, relleno y nivelación.\r\nMateriales usados: Ladrillo block, cemento, arena.\r\nTiempo de trabajo: 2-3 días (según cantidad de columnas).\r\nDificultades: Mantener nivel y alineación de la columna.\r\nSoluciones: Uso de guías y encadenados como soporte estructural.', '2024-11-05', 'trab_69174523b0822.jpg, trab_69174523b0c57.jpg', 1),
(20, 'Colocación de pisos ceramicos en baño', 'Descripción: Renovación de piso de baño, asegurando durabilidad y estética.\r\nTarea/s que se realizó: Preparación de superficie, colocación de pisos, relleno de juntas.\r\nMateriales usados: Cerámicos o porcelanato y lechada.\r\nTiempo de trabajo: 1-4 días.\r\nDificultades: Nivelación de superficie existente.\r\nSoluciones: Aplicación de mortero nivelador.', '2025-10-23', 'trab_691a7cade2871.jpg, trab_691a7cade2bbf.jpg', 1),
(21, 'Colocación de artefactos de baño', 'Descripción: Colacion nueva de artefactos de baño, buscando funcionalidad del sector.\r\nTarea/s que se realizó: Preparación de superficie\r\nMateriales usados: Adhesivo.\r\nTiempo de trabajo: 1 a 3 días.\r\nDificultades: Cortado de ceramicos para preparar superficie de apoyo.\r\nSoluciones: Uso de amoladora.', '2025-09-25', 'trab_691748c88706a.jpg, trab_691748c88730c.jpg', 3),
(22, 'Colocación de puerta en marco', 'Descripción: Instalación de puerta para mejorar seguridad y estética de la propiedad.\r\nTarea/s que se realizó: Medición, ajuste del marco, instalación de puerta y bisagras.\r\nMateriales usados: Puerta, bisagras, tornillería.\r\nTiempo de trabajo: Medio día.\r\nDificultades: Ajustes en marco existente.\r\nSoluciones: Corrección y nivelación antes de fijación.', '2025-11-11', 'trab_691749896cebf.jpg, trab_691749896d1a3.jpg', 1),
(23, 'Pintura de casita del árbol', 'Descripción: Pintura de casita de madera para niñas, dando color y protección a la madera.\r\nTarea/s que se realizó: Lijado, preparación de superficie, pintura de todas las caras.\r\nMateriales usados: Pintura, brochas, lijas.\r\nTiempo de trabajo: Medio día.\r\nDificultades: Espacios reducidos y detalles pequeños.\r\nSoluciones: Uso de brochas finas y pintura en capas.\r\n', '2025-08-29', 'trab_691749e47c1a5.jpg', 6),
(24, 'Cierre de frente con guías y madera', 'Descripción: Cerramiento de frente usando guías y maderas superpuestas en lugar de rejas, generando privacidad y seguridad.\r\nTarea/s que se realizó: Colocación de guías metálicas, instalación de maderas, nivelación y fijación.\r\nMateriales usados: Guías metálicas, madera, tornillería.\r\nTiempo de trabajo: 1-2 días.\r\nDificultades: Mantener alineación y estabilidad de la madera.\r\nSoluciones: Fijación con nivel y refuerzos internos.', '2025-05-15', 'trab_69174ab484011.jpg, trab_69174ab484560.jpg, trab_69174ab4873c5.jpg', 1),
(25, 'Armado de secciones con ladrillo block y revoque en segundo piso', 'Descripción: Construcción de nuevas secciones con ladrillo block y revoque en segundo piso, asegurando durabilidad y protección.\r\nTarea/s que se realizó: Colocación de bloques, encadenados y relleno estructural.Aplicación de revoque.\r\nMateriales usados: Ladrillo block, cemento, arena.\r\nTiempo de trabajo: 2-5 días.\r\nDificultades: Mantener estabilidad en nuevas secciones.Trabajo en altura\r\nSoluciones: Uso de encadenados y guías de nivelación.Uso de andamios y protección de seguridad.', '2025-06-10', 'trab_691a77fb31327.jpg, trab_691a77fb316dd.jpg', 1),
(26, 'Colocacion de pintura impermeabilizante en techos', 'Descripción: Impermeabilización de techos con pintura, asegurando durabilidad y protección.\r\nTarea/s que se realizó: Preparación de superficie, colocación de pintura.\r\nMateriales usados: Pintura impermeabilizante y herramientas.\r\nTiempo de trabajo: 1-2 días.\r\nDificultades: Trabajo en altura.\r\nSoluciones: Uso de protección.', '2025-10-13', 'trab_691a7b15f4173.jpeg', 6),
(27, 'Instalación de membrana en techos', 'Descripción: Impermeabilización de techos con membrana, asegurando durabilidad y protección.\r\nTarea/s que se realizó: Preparación de superficie, colocación de membrana.\r\nMateriales usados: Membrana impermeabilizante y garrafa.\r\nTiempo de trabajo: 1-2 días.\r\nDificultades: Trabajo en altura y con fuego.\r\nSoluciones: Protección de seguridad.', '2024-11-11', 'trab_691a7b8dda08f.jpeg', 1),
(28, 'Colocación de azulejos en baño', 'Descripción: Renovación de baño con nueva colocación de azulejos, combinando funcionalidad y estética.\r\nTarea/s que se realizó: Nivelación de superficie, colocación de azulejos, relleno de juntas.\r\nMateriales usados: Azulejos, adhesivo, lechada.\r\nTiempo de trabajo: 1-2 días.\r\nDificultades: Mantener alineación de los azulejos.\r\nSoluciones: Uso de guías y crucetas de nivel.', '2025-10-23', 'trab_691a7ce2079ef.jpeg, trab_691a7ce207d6d.jpeg', 1),
(29, 'Colocación de machimbre debajo del techo', 'Descripción: Instalación de madera machimbrada para revestimiento de techo, aportando estética y funcionalidad.\r\nTarea/s que se realizó: Medición, corte y colocación de machimbre.\r\nMateriales usados: Madera machimbrada, clavos, tornillería.\r\nTiempo de trabajo: 1 día.\r\nDificultades: Ajuste de medidas y nivelación.\r\nSoluciones: Uso de nivel y herramientas de corte precisas.', '2024-11-12', 'trab_691a7e32750c9.jpeg', 1),
(30, 'Colocación de piso en quincho y salon', 'Descripción: Instalación de piso en espacio destinado a quincho y salon, garantizando durabilidad y estética.\r\nTarea/s que se realizó: Preparación de superficie, colocación de cerámicos o porcelanato, relleno de juntas.\r\nMateriales usados: Cerámicos, adhesivo, lechada.\r\nTiempo de trabajo: 1-2 días.\r\nDificultades: Nivelación de superficie y ajuste de piezas.\r\nSoluciones: Aplicación de mortero nivelador y planificación del diseño.', '2025-09-11', 'trab_691a7f9b5c343.jpeg, trab_691a7f9b5c664.jpeg, trab_691a7f9b5c990.jpeg', 1),
(31, 'Cavado de zanja, colocación de columnas y relleno', 'Descripción: Realización de excavación, colocación de columnas como base estructural para futura construcción y relleno de la misma.\r\nTarea/s que se realizó: Cavado de zanja, preparación del terreno, nivelación, instalación de columnas y relleno.\r\nMateriales usados: Columnas prefabricadas, cemento, herramientas manuales.\r\nTiempo de trabajo: 1 día (dependiendo profundidad y cantidad).\r\nDificultades: Dureza del terreno y necesidad de precisión en nivel.\r\nSoluciones: Cavado manual controlado y uso de nivel para asegurar correcta alineación.', '2025-10-19', 'trab_691a81acd6cda.jpg, trab_691a81acd88b8.jpg, trab_691a81acd8bfa.jpg', 1),
(32, 'Reparación de termotanque a gas (cambio de ánodo)', 'Descripción: Reparación y mantenimiento de termotanque mediante reemplazo de varilla de ánodo para prolongar su vida útil y mejorar funcionamiento.\r\nTarea/s que se realizó: Desmontaje, extracción de ánodo desgastado y colocación de nueva varilla.\r\nMateriales usados: Varilla de ánodo, herramientas de ajuste.\r\nTiempo de trabajo: 30-60 minutos.\r\nDificultades: Desbloquear pieza antigua por corrosión.\r\nSoluciones: Aplicación de herramientas adecuadas y lubricación técnica.', '2025-08-22', 'trab_691a82e76da59.jpeg', 7),
(33, 'Reparación de bomba presurizadora (purga y limpieza)', 'Descripción: Trabajo de reparación y mantenimiento para restablecer el flujo de agua en una bomba presurizadora.\r\nTarea/s que se realizó: Desconexión, purgado, limpieza interna y eliminación de sarro acumulado.\r\nMateriales usados: Herramientas de desmontaje, elementos de limpieza anti-sarro.\r\nTiempo de trabajo: 1 hora aprox.\r\nDificultades: Obstrucción interna por sedimentos.\r\nSoluciones: Limpieza profunda y purgado hasta recuperar presión.', '2025-10-31', 'trab_691a8444a428c.jpeg', 3),
(34, 'Reparación de cañería pinchada (reemplazo por caño con fusión)', 'Descripción: Solución de pérdida en caño roscado mediante cambio a sistema con caño de fusión para mayor durabilidad.\r\nTarea/s que se realizó: Localización de fuga, corte del tramo dañado, colocación y sellado con termofusión.\r\nMateriales usados: Caños de fusión, piezas de unión, máquina de termofusión.\r\nTiempo de trabajo: 1-2 horas.\r\nDificultades: Ubicación de la fuga y retiro de cañería antigua.\r\nSoluciones: Reemplazo completo del tramo y sellado térmico.', '2025-11-05', 'trab_691a8478301aa.jpeg, trab_691a8478304c3.jpeg, trab_691a847830801.jpeg', 3),
(36, 'Reparación de cámara séptica y colocación de cañerías nuevas', 'Descripción: Destape de cámara séptica obstruida y reemplazo de cañerías para un correcto funcionamiento del sistema cloacal.\r\nTarea/s que se realizó: Destape, limpieza, colocación de nuevas cañerías con pendiente correcta y prueba de desagote.\r\nMateriales usados: Cañerías, adhesivos, herramientas de limpieza y excavación.\r\nTiempo de trabajo: 1 día aprox.\r\nDificultades: Obstrucción total y cañería mal instalada previamente.\r\nSoluciones: Rediseño de recorrido y correcta instalación sanitaria.', '2025-10-19', 'trab_691a9005adbbb.png, trab_691a9005ae02a.png, trab_691a9005ae375.png, trab_691a9005ae8a7.png', 3),
(37, 'Cambio de flexible en calefón', 'Descripción: Reemplazo de flexible dañado del calefón para asegurar un correcto paso de agua y evitar pérdidas o filtraciones.\r\nTarea/s que se realizó: Retiro del flexible viejo, verificación de conexiones, colocación del nuevo flexible y prueba de funcionamiento.\r\nMateriales usados: Flexible reforzado, teflón, herramientas de ajuste.\r\nTiempo de trabajo: 20-40 minutos.\r\nDificultades: Ajuste en conexión deteriorada por el uso.\r\nSoluciones: Limpieza de roscas, correcta instalación con teflón y prueba final sin fugas.', '2025-11-05', 'trab_691a90a094012.jpeg, trab_691a90a09435e.jpeg', 7);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `calificaciones`
--
ALTER TABLE `calificaciones`
  ADD PRIMARY KEY (`id`),
  ADD KEY `solicitud_id` (`solicitud_id`),
  ADD KEY `personal_id` (`personal_id`);

--
-- Indices de la tabla `clientes`
--
ALTER TABLE `clientes`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `convocatorias`
--
ALTER TABLE `convocatorias`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `oficios`
--
ALTER TABLE `oficios`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `personal`
--
ALTER TABLE `personal`
  ADD PRIMARY KEY (`id`),
  ADD KEY `oficio_id` (`oficio_id`);

--
-- Indices de la tabla `postulaciones`
--
ALTER TABLE `postulaciones`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_postulante` (`id_postulante`),
  ADD KEY `id_convocatoria` (`id_convocatoria`);

--
-- Indices de la tabla `postulantes`
--
ALTER TABLE `postulantes`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `solicitudes`
--
ALTER TABLE `solicitudes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cliente_id` (`id_cliente`);

--
-- Indices de la tabla `solicitud_personal`
--
ALTER TABLE `solicitud_personal`
  ADD PRIMARY KEY (`id`),
  ADD KEY `solicitud_id` (`solicitud_id`),
  ADD KEY `personal_id` (`personal_id`);

--
-- Indices de la tabla `trabajos`
--
ALTER TABLE `trabajos`
  ADD PRIMARY KEY (`id_trabajo`),
  ADD KEY `oficio_id` (`oficio_id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `calificaciones`
--
ALTER TABLE `calificaciones`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT de la tabla `clientes`
--
ALTER TABLE `clientes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT de la tabla `convocatorias`
--
ALTER TABLE `convocatorias`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `oficios`
--
ALTER TABLE `oficios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT de la tabla `personal`
--
ALTER TABLE `personal`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `postulaciones`
--
ALTER TABLE `postulaciones`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT de la tabla `postulantes`
--
ALTER TABLE `postulantes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT de la tabla `solicitudes`
--
ALTER TABLE `solicitudes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT de la tabla `solicitud_personal`
--
ALTER TABLE `solicitud_personal`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT de la tabla `trabajos`
--
ALTER TABLE `trabajos`
  MODIFY `id_trabajo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=42;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `calificaciones`
--
ALTER TABLE `calificaciones`
  ADD CONSTRAINT `calificaciones_ibfk_1` FOREIGN KEY (`solicitud_id`) REFERENCES `solicitudes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `calificaciones_ibfk_2` FOREIGN KEY (`personal_id`) REFERENCES `personal` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `personal`
--
ALTER TABLE `personal`
  ADD CONSTRAINT `personal_ibfk_1` FOREIGN KEY (`oficio_id`) REFERENCES `oficios` (`id`);

--
-- Filtros para la tabla `postulaciones`
--
ALTER TABLE `postulaciones`
  ADD CONSTRAINT `postulaciones_ibfk_1` FOREIGN KEY (`id_postulante`) REFERENCES `postulantes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `postulaciones_ibfk_2` FOREIGN KEY (`id_convocatoria`) REFERENCES `convocatorias` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `solicitudes`
--
ALTER TABLE `solicitudes`
  ADD CONSTRAINT `solicitudes_ibfk_1` FOREIGN KEY (`id_cliente`) REFERENCES `clientes` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `solicitud_personal`
--
ALTER TABLE `solicitud_personal`
  ADD CONSTRAINT `solicitud_personal_ibfk_1` FOREIGN KEY (`solicitud_id`) REFERENCES `solicitudes` (`id`),
  ADD CONSTRAINT `solicitud_personal_ibfk_2` FOREIGN KEY (`personal_id`) REFERENCES `personal` (`id`);

--
-- Filtros para la tabla `trabajos`
--
ALTER TABLE `trabajos`
  ADD CONSTRAINT `trabajos_ibfk_1` FOREIGN KEY (`oficio_id`) REFERENCES `oficios` (`id`);
--
-- Base de datos: `examenes`
--
CREATE DATABASE IF NOT EXISTS `examenes` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `examenes`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `alumnos`
--

CREATE TABLE `alumnos` (
  `registro` int(11) NOT NULL,
  `nombre` varchar(255) NOT NULL,
  `fecha_ingreso` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `alumnos`
--

INSERT INTO `alumnos` (`registro`, `nombre`, `fecha_ingreso`) VALUES
(1, 'sabrina', '2025-03-10'),
(2, 'Facundo', '2025-03-01'),
(3, 'rebeca', '2025-03-11'),
(4, 'Agustin', '2025-03-01');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cursa`
--

CREATE TABLE `cursa` (
  `registro_alumno` int(22) NOT NULL,
  `codigo_materia` int(22) NOT NULL,
  `cuatrimestre` varchar(222) NOT NULL,
  `año` int(22) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cursa`
--

INSERT INTO `cursa` (`registro_alumno`, `codigo_materia`, `cuatrimestre`, `año`) VALUES
(1, 10, 'segundo', 2024),
(2, 20, 'primero', 2025),
(3, 20, 'primero', 2024),
(4, 10, 'primero', 2024),
(5, 10, 'primero', 2024),
(6, 10, 'primero', 2024);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `materias`
--

CREATE TABLE `materias` (
  `codigo` int(11) NOT NULL,
  `nombre` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `materias`
--

INSERT INTO `materias` (`codigo`, `nombre`) VALUES
(10, 'Matematicas'),
(20, 'Lengua');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `roles`
--

CREATE TABLE `roles` (
  `id_rol` int(22) NOT NULL,
  `nombre` varchar(255) NOT NULL,
  `descripcion` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `roles`
--

INSERT INTO `roles` (`id_rol`, `nombre`, `descripcion`) VALUES
(10, 'Tuw', 'tuwwwww'),
(20, 'Delv', 'Delvvvvv'),
(30, 'rere', 'reeeeeee'),
(40, 'teee', 'ewewe');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario`
--

CREATE TABLE `usuario` (
  `id_usuario` int(22) NOT NULL,
  `nombre` varchar(255) NOT NULL,
  `email` varchar(222) NOT NULL,
  `password` varchar(22) NOT NULL,
  `urlFoto` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuario`
--

INSERT INTO `usuario` (`id_usuario`, `nombre`, `email`, `password`, `urlFoto`) VALUES
(1, 'Sabrina', 's@gmail.com', '1111', '\"https://www.youtube.com/\"'),
(2, 'facundo', 'f@gmail.com', '2222', '');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario_rol`
--

CREATE TABLE `usuario_rol` (
  `id_rol` int(22) NOT NULL,
  `id_usuario` int(22) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuario_rol`
--

INSERT INTO `usuario_rol` (`id_rol`, `id_usuario`) VALUES
(30, 2),
(10, 1),
(20, 1),
(40, 1);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `alumnos`
--
ALTER TABLE `alumnos`
  ADD PRIMARY KEY (`registro`);

--
-- Indices de la tabla `cursa`
--
ALTER TABLE `cursa`
  ADD PRIMARY KEY (`registro_alumno`,`codigo_materia`);

--
-- Indices de la tabla `materias`
--
ALTER TABLE `materias`
  ADD PRIMARY KEY (`codigo`);

--
-- Indices de la tabla `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id_rol`);

--
-- Indices de la tabla `usuario`
--
ALTER TABLE `usuario`
  ADD PRIMARY KEY (`id_usuario`);

--
-- Indices de la tabla `usuario_rol`
--
ALTER TABLE `usuario_rol`
  ADD KEY `id_rol` (`id_rol`),
  ADD KEY `id_usuario` (`id_usuario`);

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `cursa`
--
ALTER TABLE `cursa`
  ADD CONSTRAINT `cursa_ibfk_1` FOREIGN KEY (`codigo_materia`) REFERENCES `materias` (`codigo`),
  ADD CONSTRAINT `cursa_ibfk_2` FOREIGN KEY (`registro_alumno`) REFERENCES `alumnos` (`registro`);

--
-- Filtros para la tabla `usuario_rol`
--
ALTER TABLE `usuario_rol`
  ADD CONSTRAINT `usuario_rol_ibfk_1` FOREIGN KEY (`id_rol`) REFERENCES `roles` (`id_rol`),
  ADD CONSTRAINT `usuario_rol_ibfk_2` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`);
--
-- Base de datos: `miveterinaria`
--
CREATE DATABASE IF NOT EXISTS `miveterinaria` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `miveterinaria`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `amos`
--

CREATE TABLE `amos` (
  `id` int(11) NOT NULL,
  `nombre_apellido` varchar(100) NOT NULL,
  `dni` varchar(22) NOT NULL,
  `direccion` varchar(255) DEFAULT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `fecha_alta` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `amos`
--

INSERT INTO `amos` (`id`, `nombre_apellido`, `dni`, `direccion`, `telefono`, `fecha_alta`) VALUES
(1, 'Carlos Pérez', '32900879', 'Calle Falsa 124', '3811234568', '2024-03-01'),
(2, 'Laura Gómez', '36000999', 'Av. Siempre Viva 742', '3817654321', '2023-10-15'),
(7, 'Rebeca Villegas', '48866458', 'Flores 12', '2664238168', '2025-03-12'),
(8, 'Jose Tolay', '17567890', 'Rivadavia 23', '2665789045', '2025-05-16'),
(10, 'Dario Gonzalez', '15625165', 'Flores 230', '2664356789', '2025-05-21'),
(33, 'Facundo Mallea', '18765432', 'Lamadrid 12', '2644187900', '2025-05-24');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `amo_mascota`
--

CREATE TABLE `amo_mascota` (
  `id` int(11) NOT NULL,
  `id_amo` int(11) DEFAULT NULL,
  `id_mascota` int(11) DEFAULT NULL,
  `fecha_inicio` date DEFAULT NULL,
  `fecha_fin` date DEFAULT NULL,
  `motivo` enum('venta','fallecimiento') DEFAULT NULL,
  `adoptada` enum('0','1') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `amo_mascota`
--

INSERT INTO `amo_mascota` (`id`, `id_amo`, `id_mascota`, `fecha_inicio`, `fecha_fin`, `motivo`, `adoptada`) VALUES
(1, 1, 1, '2023-11-01', '2025-05-20', 'venta', '0'),
(2, 2, 2, '2024-01-20', '2025-05-20', 'fallecimiento', NULL),
(43, 7, 25, '2025-05-15', NULL, NULL, NULL),
(44, 10, 26, '2025-05-06', NULL, NULL, NULL),
(45, 8, 27, '2025-04-08', NULL, NULL, NULL),
(46, 33, 1, '2025-05-24', NULL, NULL, '1');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `mascotas`
--

CREATE TABLE `mascotas` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `especie` varchar(50) DEFAULT NULL,
  `raza` varchar(50) DEFAULT NULL,
  `nro_registro` varchar(30) DEFAULT NULL,
  `edad` int(11) DEFAULT NULL,
  `fecha_alta` date DEFAULT NULL,
  `fecha_defuncion` date DEFAULT NULL,
  `fecha_venta` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `mascotas`
--

INSERT INTO `mascotas` (`id`, `nombre`, `especie`, `raza`, `nro_registro`, `edad`, `fecha_alta`, `fecha_defuncion`, `fecha_venta`) VALUES
(1, 'Dogy', 'Can', 'Labrador', 'REG1001', 7, '2023-11-01', NULL, '2025-05-22'),
(2, 'Misu', 'Felino', 'Siames', 'REG1002', 3, '2020-01-20', '2025-05-20', NULL),
(25, 'Lula', 'Can', 'Mestizo', 'REG4598', 3, '2025-05-15', NULL, NULL),
(26, 'Bartolo', 'Reptil', 'Tortuga', 'REG6721', 5, '2025-05-06', NULL, NULL),
(27, 'Ramon', 'Ave', 'Loro', 'REG0236', 1, '2025-04-08', NULL, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `veterinarios`
--

CREATE TABLE `veterinarios` (
  `id` int(11) NOT NULL,
  `nombre_apellido` varchar(100) NOT NULL,
  `matricula` varchar(350) NOT NULL,
  `especialidad` varchar(100) DEFAULT NULL,
  `telefono_personal` varchar(20) DEFAULT NULL,
  `fecha_ingreso` date DEFAULT NULL,
  `fecha_egreso` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `veterinarios`
--

INSERT INTO `veterinarios` (`id`, `nombre_apellido`, `matricula`, `especialidad`, `telefono_personal`, `fecha_ingreso`, `fecha_egreso`) VALUES
(1, 'Dr. Juan Martínez', 'CV676789', 'Medicina General', '2665890789', '2023-05-01', '2025-05-20'),
(2, 'Dra. Ana Ruiz', 'CV987670', 'Cirugía', '2664188800', '2024-02-10', '2025-05-21'),
(7, 'Sabrina Tolay', 'CV787895', 'Medicina general', '2664237892', NULL, NULL),
(9, 'Carlos Pérez', 'CV787891', 'Urgencias', '2664237890', '2025-05-19', NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `veterinario_mascota`
--

CREATE TABLE `veterinario_mascota` (
  `id` int(11) NOT NULL,
  `id_veterinario` int(11) DEFAULT NULL,
  `id_mascota` int(11) DEFAULT NULL,
  `fecha_atencion` datetime DEFAULT NULL ON UPDATE current_timestamp(),
  `diagnostico` varchar(2000) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `veterinario_mascota`
--

INSERT INTO `veterinario_mascota` (`id`, `id_veterinario`, `id_mascota`, `fecha_atencion`, `diagnostico`) VALUES
(11, 7, 26, '2025-05-25 07:17:54', 'Bazo inflamado. Se entrega medicacion');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `amos`
--
ALTER TABLE `amos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_nombre_dni` (`nombre_apellido`,`dni`);

--
-- Indices de la tabla `amo_mascota`
--
ALTER TABLE `amo_mascota`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_mascota` (`id_mascota`),
  ADD KEY `amo_mascota_ibfk_1` (`id_amo`);

--
-- Indices de la tabla `mascotas`
--
ALTER TABLE `mascotas`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `veterinarios`
--
ALTER TABLE `veterinarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_matricula` (`matricula`);

--
-- Indices de la tabla `veterinario_mascota`
--
ALTER TABLE `veterinario_mascota`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_veterinario` (`id_veterinario`),
  ADD KEY `id_mascota` (`id_mascota`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `amos`
--
ALTER TABLE `amos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT de la tabla `amo_mascota`
--
ALTER TABLE `amo_mascota`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=48;

--
-- AUTO_INCREMENT de la tabla `mascotas`
--
ALTER TABLE `mascotas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT de la tabla `veterinarios`
--
ALTER TABLE `veterinarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT de la tabla `veterinario_mascota`
--
ALTER TABLE `veterinario_mascota`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `amo_mascota`
--
ALTER TABLE `amo_mascota`
  ADD CONSTRAINT `amo_mascota_ibfk_1` FOREIGN KEY (`id_amo`) REFERENCES `amos` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `amo_mascota_ibfk_2` FOREIGN KEY (`id_mascota`) REFERENCES `mascotas` (`id`);

--
-- Filtros para la tabla `veterinario_mascota`
--
ALTER TABLE `veterinario_mascota`
  ADD CONSTRAINT `veterinario_mascota_ibfk_1` FOREIGN KEY (`id_veterinario`) REFERENCES `veterinarios` (`id`),
  ADD CONSTRAINT `veterinario_mascota_ibfk_2` FOREIGN KEY (`id_mascota`) REFERENCES `mascotas` (`id`);
--
-- Base de datos: `parcial`
--
CREATE DATABASE IF NOT EXISTS `parcial` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `parcial`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `alumno`
--

CREATE TABLE `alumno` (
  `dni` int(11) NOT NULL,
  `nombre` varchar(20) DEFAULT NULL,
  `apellido` varchar(20) DEFAULT NULL,
  `pass` varchar(10) DEFAULT NULL,
  `mail` varchar(50) DEFAULT NULL,
  `foto` varchar(600) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `alumno`
--

INSERT INTO `alumno` (`dni`, `nombre`, `apellido`, `pass`, `mail`, `foto`) VALUES
(30666000, 'Raquel', 'Mendoza', '777', 'r@h.com', 'https://media.istockphoto.com/id/1389348844/es/foto/foto-de-estudio-de-una-hermosa-joven-sonriendo-mientras-est%C3%A1-de-pie-sobre-un-fondo-gris.jpg?s=612x612&w=0&k=20&c=kUufmNoTnDcRbyeHhU1wRiip-fNjTWP9owjHf75frFQ='),
(31100900, 'Rodrigo', 'Montez', '777', 'r@h.com', 'https://media.istockphoto.com/id/1090878494/es/foto/retrato-de-joven-sonriente-a-hombre-guapo-en-camiseta-polo-azul-aislado-sobre-fondo-gris-de.jpg?s=612x612&w=0&k=20&c=dHFsDEJSZ1kuSO4wTDAEaGOJEF-HuToZ6Gt-E2odc6U='),
(32900879, 'Javier ', 'Rosales', '777', 'j@h.com', 'https://media.istockphoto.com/id/1090878494/es/foto/retrato-de-joven-sonriente-a-hombre-guapo-en-camiseta-polo-azul-aislado-sobre-fondo-gris-de.jpg?s=612x612&w=0&k=20&c=dHFsDEJSZ1kuSO4wTDAEaGOJEF-HuToZ6Gt-E2odc6U='),
(36188900, 'Facundo', 'Mallea', '777', 'f@h.com', 'https://media.istockphoto.com/id/1090878494/es/foto/retrato-de-joven-sonriente-a-hombre-guapo-en-camiseta-polo-azul-aislado-sobre-fondo-gris-de.jpg?s=612x612&w=0&k=20&c=dHFsDEJSZ1kuSO4wTDAEaGOJEF-HuToZ6Gt-E2odc6U='),
(39198000, 'Sabrina', 'Tolay', '777', 's@h.com', 'https://media.istockphoto.com/id/1389348844/es/foto/foto-de-estudio-de-una-hermosa-joven-sonriendo-mientras-est%C3%A1-de-pie-sobre-un-fondo-gris.jpg?s=612x612&w=0&k=20&c=kUufmNoTnDcRbyeHhU1wRiip-fNjTWP9owjHf75frFQ=');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cursa`
--

CREATE TABLE `cursa` (
  `dni` int(11) DEFAULT NULL,
  `idmateria` int(11) DEFAULT NULL,
  `añoCursado` int(11) DEFAULT NULL,
  `fecha` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `condicionFinal` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cursa`
--

INSERT INTO `cursa` (`dni`, `idmateria`, `añoCursado`, `fecha`, `condicionFinal`) VALUES
(30666000, 3, 2023, '2024-12-03 02:09:14', 'Aprobado'),
(36188900, 4, 2022, '2024-12-03 02:09:14', 'Regular'),
(31100900, 1, 2024, '2024-12-03 02:09:40', NULL),
(39198000, 2, 2020, '2024-12-03 02:09:40', NULL),
(32900879, 3, 2024, '2024-12-03 23:34:38', NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `materia`
--

CREATE TABLE `materia` (
  `id` int(11) NOT NULL,
  `nombre` varchar(20) DEFAULT NULL,
  `añoCarrera` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `materia`
--

INSERT INTO `materia` (`id`, `nombre`, `añoCarrera`) VALUES
(1, 'Matematicas', 2),
(2, 'Quimica', 3),
(3, 'Fisica', 4),
(4, 'Lengua', 1);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `alumno`
--
ALTER TABLE `alumno`
  ADD PRIMARY KEY (`dni`);

--
-- Indices de la tabla `cursa`
--
ALTER TABLE `cursa`
  ADD KEY `dni` (`dni`),
  ADD KEY `idmateria` (`idmateria`);

--
-- Indices de la tabla `materia`
--
ALTER TABLE `materia`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `materia`
--
ALTER TABLE `materia`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `cursa`
--
ALTER TABLE `cursa`
  ADD CONSTRAINT `cursa_ibfk_1` FOREIGN KEY (`dni`) REFERENCES `alumno` (`dni`) ON DELETE CASCADE,
  ADD CONSTRAINT `cursa_ibfk_2` FOREIGN KEY (`idmateria`) REFERENCES `materia` (`id`) ON DELETE CASCADE;
--
-- Base de datos: `personas`
--
CREATE DATABASE IF NOT EXISTS `personas` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `personas`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `persona`
--

CREATE TABLE `persona` (
  `IDPersona` int(11) NOT NULL,
  `NombreApellido` varchar(100) NOT NULL,
  `Direccion` varchar(150) NOT NULL,
  `Telefono` varchar(15) DEFAULT NULL,
  `Sexo` enum('Masculino','Femenino','Otro') NOT NULL,
  `Edad` int(11) NOT NULL,
  `Email` varchar(100) NOT NULL,
  `Profesion` varchar(50) DEFAULT NULL,
  `Nacionalidad` varchar(50) DEFAULT NULL,
  `Hobbies` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `persona`
--

INSERT INTO `persona` (`IDPersona`, `NombreApellido`, `Direccion`, `Telefono`, `Sexo`, `Edad`, `Email`, `Profesion`, `Nacionalidad`, `Hobbies`) VALUES
(10, 'Sabrina Tolay', 'Calle el Bagual 22', '02664238168', 'Masculino', 31, 'sabrinatolay@gmail.com', 'Estudiante', 'Argentina', 'Leer, Viajar');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `persona`
--
ALTER TABLE `persona`
  ADD PRIMARY KEY (`IDPersona`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `persona`
--
ALTER TABLE `persona`
  MODIFY `IDPersona` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;
--
-- Base de datos: `personasdb`
--
CREATE DATABASE IF NOT EXISTS `personasdb` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `personasdb`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `localidad`
--

CREATE TABLE `localidad` (
  `cod_postal` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `localidad`
--

INSERT INTO `localidad` (`cod_postal`, `nombre`) VALUES
(2015, 'Santa Fe-Rosario'),
(4600, 'San Salvador de Jujuy'),
(5700, 'San Luis-Capital');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `persona`
--

CREATE TABLE `persona` (
  `dni` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `apellido` varchar(100) NOT NULL,
  `cod_postal` int(11) DEFAULT NULL,
  `mail` varchar(100) DEFAULT NULL,
  `urlFoto` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `persona`
--

INSERT INTO `persona` (`dni`, `nombre`, `apellido`, `cod_postal`, `mail`, `urlFoto`) VALUES
(36182867, 'Sabrina', 'Tolay', 2015, 'sabrinatolay@gmail.com', 'https://laboratoriosniam.com/wp-content/uploads/2018/07/michael-dam-258165-unsplash_WEB2.jpg'),
(38900789, 'Renata', 'Perez', 5700, 'sds@gmail.com', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTrtUS7EQjRnLtxLCzM-ejs8r4RMzq-rjyRVkCl7psR_cHMCXgQMERW9A0VyzdBcZuJguE&usqp=CAU');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `localidad`
--
ALTER TABLE `localidad`
  ADD PRIMARY KEY (`cod_postal`);

--
-- Indices de la tabla `persona`
--
ALTER TABLE `persona`
  ADD PRIMARY KEY (`dni`),
  ADD KEY `cod_postal` (`cod_postal`);

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `persona`
--
ALTER TABLE `persona`
  ADD CONSTRAINT `persona_ibfk_1` FOREIGN KEY (`cod_postal`) REFERENCES `localidad` (`cod_postal`) ON DELETE CASCADE;
--
-- Base de datos: `phpmyadmin`
--
CREATE DATABASE IF NOT EXISTS `phpmyadmin` DEFAULT CHARACTER SET utf8 COLLATE utf8_bin;
USE `phpmyadmin`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__bookmark`
--

CREATE TABLE `pma__bookmark` (
  `id` int(10) UNSIGNED NOT NULL,
  `dbase` varchar(255) NOT NULL DEFAULT '',
  `user` varchar(255) NOT NULL DEFAULT '',
  `label` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `query` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Bookmarks';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__central_columns`
--

CREATE TABLE `pma__central_columns` (
  `db_name` varchar(64) NOT NULL,
  `col_name` varchar(64) NOT NULL,
  `col_type` varchar(64) NOT NULL,
  `col_length` text DEFAULT NULL,
  `col_collation` varchar(64) NOT NULL,
  `col_isNull` tinyint(1) NOT NULL,
  `col_extra` varchar(255) DEFAULT '',
  `col_default` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Central list of columns';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__column_info`
--

CREATE TABLE `pma__column_info` (
  `id` int(5) UNSIGNED NOT NULL,
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `table_name` varchar(64) NOT NULL DEFAULT '',
  `column_name` varchar(64) NOT NULL DEFAULT '',
  `comment` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `mimetype` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `transformation` varchar(255) NOT NULL DEFAULT '',
  `transformation_options` varchar(255) NOT NULL DEFAULT '',
  `input_transformation` varchar(255) NOT NULL DEFAULT '',
  `input_transformation_options` varchar(255) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Column information for phpMyAdmin';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__designer_settings`
--

CREATE TABLE `pma__designer_settings` (
  `username` varchar(64) NOT NULL,
  `settings_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Settings related to Designer';

--
-- Volcado de datos para la tabla `pma__designer_settings`
--

INSERT INTO `pma__designer_settings` (`username`, `settings_data`) VALUES
('root', '{\"angular_direct\":\"direct\",\"relation_lines\":\"true\",\"snap_to_grid\":\"off\"}');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__export_templates`
--

CREATE TABLE `pma__export_templates` (
  `id` int(5) UNSIGNED NOT NULL,
  `username` varchar(64) NOT NULL,
  `export_type` varchar(10) NOT NULL,
  `template_name` varchar(64) NOT NULL,
  `template_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Saved export templates';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__favorite`
--

CREATE TABLE `pma__favorite` (
  `username` varchar(64) NOT NULL,
  `tables` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Favorite tables';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__history`
--

CREATE TABLE `pma__history` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `username` varchar(64) NOT NULL DEFAULT '',
  `db` varchar(64) NOT NULL DEFAULT '',
  `table` varchar(64) NOT NULL DEFAULT '',
  `timevalue` timestamp NOT NULL DEFAULT current_timestamp(),
  `sqlquery` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='SQL history for phpMyAdmin';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__navigationhiding`
--

CREATE TABLE `pma__navigationhiding` (
  `username` varchar(64) NOT NULL,
  `item_name` varchar(64) NOT NULL,
  `item_type` varchar(64) NOT NULL,
  `db_name` varchar(64) NOT NULL,
  `table_name` varchar(64) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Hidden items of navigation tree';

--
-- Volcado de datos para la tabla `pma__navigationhiding`
--

INSERT INTO `pma__navigationhiding` (`username`, `item_name`, `item_type`, `db_name`, `table_name`) VALUES
('root', 'vehiculo', 'table', 'verydeli_verydeli', '');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__pdf_pages`
--

CREATE TABLE `pma__pdf_pages` (
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `page_nr` int(10) UNSIGNED NOT NULL,
  `page_descr` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='PDF relation pages for phpMyAdmin';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__recent`
--

CREATE TABLE `pma__recent` (
  `username` varchar(64) NOT NULL,
  `tables` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Recently accessed tables';

--
-- Volcado de datos para la tabla `pma__recent`
--

INSERT INTO `pma__recent` (`username`, `tables`) VALUES
('root', '[{\"db\":\"miveterinaria\",\"table\":\"veterinario_mascota\"},{\"db\":\"miveterinaria\",\"table\":\"veterinarios\"},{\"db\":\"miveterinaria\",\"table\":\"mascotas\"},{\"db\":\"miveterinaria\",\"table\":\"amo_mascota\"},{\"db\":\"miveterinaria\",\"table\":\"amos\"},{\"db\":\"mysql\",\"table\":\"user\"},{\"db\":\"mi_veterinaria\",\"table\":\"mascotas\"},{\"db\":\"mi_veterinaria\",\"table\":\"veterinario_mascota\"},{\"db\":\"mi_veterinaria\",\"table\":\"veterinarios\"},{\"db\":\"mi_veterinaria\",\"table\":\"amo_mascota\"}]');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__relation`
--

CREATE TABLE `pma__relation` (
  `master_db` varchar(64) NOT NULL DEFAULT '',
  `master_table` varchar(64) NOT NULL DEFAULT '',
  `master_field` varchar(64) NOT NULL DEFAULT '',
  `foreign_db` varchar(64) NOT NULL DEFAULT '',
  `foreign_table` varchar(64) NOT NULL DEFAULT '',
  `foreign_field` varchar(64) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Relation table';

--
-- Volcado de datos para la tabla `pma__relation`
--

INSERT INTO `pma__relation` (`master_db`, `master_table`, `master_field`, `foreign_db`, `foreign_table`, `foreign_field`) VALUES
('examenes', 'cursa', 'codigo_materia', 'examenes', 'materias', 'codigo'),
('examenes', 'cursa', 'registro_alumno', 'examenes', 'alumnos', 'registro');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__savedsearches`
--

CREATE TABLE `pma__savedsearches` (
  `id` int(5) UNSIGNED NOT NULL,
  `username` varchar(64) NOT NULL DEFAULT '',
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `search_name` varchar(64) NOT NULL DEFAULT '',
  `search_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Saved searches';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__table_coords`
--

CREATE TABLE `pma__table_coords` (
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `table_name` varchar(64) NOT NULL DEFAULT '',
  `pdf_page_number` int(11) NOT NULL DEFAULT 0,
  `x` float UNSIGNED NOT NULL DEFAULT 0,
  `y` float UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Table coordinates for phpMyAdmin PDF output';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__table_info`
--

CREATE TABLE `pma__table_info` (
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `table_name` varchar(64) NOT NULL DEFAULT '',
  `display_field` varchar(64) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Table information for phpMyAdmin';

--
-- Volcado de datos para la tabla `pma__table_info`
--

INSERT INTO `pma__table_info` (`db_name`, `table_name`, `display_field`) VALUES
('calificacion', 'calificacion_asolicitante', 'comentario'),
('calificacion', 'envio', 'estado'),
('calificacion', 'publicacion', 'origen'),
('calificacion', 'usuarios', 'id_usuario'),
('calificacion', 'vehiculo', 'v_foto'),
('examenes', 'cursa', 'cuatrimestre');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__table_uiprefs`
--

CREATE TABLE `pma__table_uiprefs` (
  `username` varchar(64) NOT NULL,
  `db_name` varchar(64) NOT NULL,
  `table_name` varchar(64) NOT NULL,
  `prefs` text NOT NULL,
  `last_update` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Tables'' UI preferences';

--
-- Volcado de datos para la tabla `pma__table_uiprefs`
--

INSERT INTO `pma__table_uiprefs` (`username`, `db_name`, `table_name`, `prefs`, `last_update`) VALUES
('root', 'calificacion', 'calificacion_asolicitante', '[]', '2024-10-29 21:36:25'),
('root', 'calificacion', 'usuarios', '{\"sorted_col\":\"`calificaciones_negativas` DESC\"}', '2024-11-11 01:48:47');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__tracking`
--

CREATE TABLE `pma__tracking` (
  `db_name` varchar(64) NOT NULL,
  `table_name` varchar(64) NOT NULL,
  `version` int(10) UNSIGNED NOT NULL,
  `date_created` datetime NOT NULL,
  `date_updated` datetime NOT NULL,
  `schema_snapshot` text NOT NULL,
  `schema_sql` text DEFAULT NULL,
  `data_sql` longtext DEFAULT NULL,
  `tracking` set('UPDATE','REPLACE','INSERT','DELETE','TRUNCATE','CREATE DATABASE','ALTER DATABASE','DROP DATABASE','CREATE TABLE','ALTER TABLE','RENAME TABLE','DROP TABLE','CREATE INDEX','DROP INDEX','CREATE VIEW','ALTER VIEW','DROP VIEW') DEFAULT NULL,
  `tracking_active` int(1) UNSIGNED NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Database changes tracking for phpMyAdmin';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__userconfig`
--

CREATE TABLE `pma__userconfig` (
  `username` varchar(64) NOT NULL,
  `timevalue` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `config_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='User preferences storage for phpMyAdmin';

--
-- Volcado de datos para la tabla `pma__userconfig`
--

INSERT INTO `pma__userconfig` (`username`, `timevalue`, `config_data`) VALUES
('root', '2025-05-15 04:38:20', '{\"Console\\/Mode\":\"collapse\",\"lang\":\"es\",\"NavigationWidth\":218}');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__usergroups`
--

CREATE TABLE `pma__usergroups` (
  `usergroup` varchar(64) NOT NULL,
  `tab` varchar(64) NOT NULL,
  `allowed` enum('Y','N') NOT NULL DEFAULT 'N'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='User groups with configured menu items';

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pma__users`
--

CREATE TABLE `pma__users` (
  `username` varchar(64) NOT NULL,
  `usergroup` varchar(64) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Users and their assignments to user groups';

--
-- Volcado de datos para la tabla `pma__users`
--

INSERT INTO `pma__users` (`username`, `usergroup`) VALUES
('userParcial', '');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `pma__bookmark`
--
ALTER TABLE `pma__bookmark`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `pma__central_columns`
--
ALTER TABLE `pma__central_columns`
  ADD PRIMARY KEY (`db_name`,`col_name`);

--
-- Indices de la tabla `pma__column_info`
--
ALTER TABLE `pma__column_info`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `db_name` (`db_name`,`table_name`,`column_name`);

--
-- Indices de la tabla `pma__designer_settings`
--
ALTER TABLE `pma__designer_settings`
  ADD PRIMARY KEY (`username`);

--
-- Indices de la tabla `pma__export_templates`
--
ALTER TABLE `pma__export_templates`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `u_user_type_template` (`username`,`export_type`,`template_name`);

--
-- Indices de la tabla `pma__favorite`
--
ALTER TABLE `pma__favorite`
  ADD PRIMARY KEY (`username`);

--
-- Indices de la tabla `pma__history`
--
ALTER TABLE `pma__history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `username` (`username`,`db`,`table`,`timevalue`);

--
-- Indices de la tabla `pma__navigationhiding`
--
ALTER TABLE `pma__navigationhiding`
  ADD PRIMARY KEY (`username`,`item_name`,`item_type`,`db_name`,`table_name`);

--
-- Indices de la tabla `pma__pdf_pages`
--
ALTER TABLE `pma__pdf_pages`
  ADD PRIMARY KEY (`page_nr`),
  ADD KEY `db_name` (`db_name`);

--
-- Indices de la tabla `pma__recent`
--
ALTER TABLE `pma__recent`
  ADD PRIMARY KEY (`username`);

--
-- Indices de la tabla `pma__relation`
--
ALTER TABLE `pma__relation`
  ADD PRIMARY KEY (`master_db`,`master_table`,`master_field`),
  ADD KEY `foreign_field` (`foreign_db`,`foreign_table`);

--
-- Indices de la tabla `pma__savedsearches`
--
ALTER TABLE `pma__savedsearches`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `u_savedsearches_username_dbname` (`username`,`db_name`,`search_name`);

--
-- Indices de la tabla `pma__table_coords`
--
ALTER TABLE `pma__table_coords`
  ADD PRIMARY KEY (`db_name`,`table_name`,`pdf_page_number`);

--
-- Indices de la tabla `pma__table_info`
--
ALTER TABLE `pma__table_info`
  ADD PRIMARY KEY (`db_name`,`table_name`);

--
-- Indices de la tabla `pma__table_uiprefs`
--
ALTER TABLE `pma__table_uiprefs`
  ADD PRIMARY KEY (`username`,`db_name`,`table_name`);

--
-- Indices de la tabla `pma__tracking`
--
ALTER TABLE `pma__tracking`
  ADD PRIMARY KEY (`db_name`,`table_name`,`version`);

--
-- Indices de la tabla `pma__userconfig`
--
ALTER TABLE `pma__userconfig`
  ADD PRIMARY KEY (`username`);

--
-- Indices de la tabla `pma__usergroups`
--
ALTER TABLE `pma__usergroups`
  ADD PRIMARY KEY (`usergroup`,`tab`,`allowed`);

--
-- Indices de la tabla `pma__users`
--
ALTER TABLE `pma__users`
  ADD PRIMARY KEY (`username`,`usergroup`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `pma__bookmark`
--
ALTER TABLE `pma__bookmark`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `pma__column_info`
--
ALTER TABLE `pma__column_info`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `pma__export_templates`
--
ALTER TABLE `pma__export_templates`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `pma__history`
--
ALTER TABLE `pma__history`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `pma__pdf_pages`
--
ALTER TABLE `pma__pdf_pages`
  MODIFY `page_nr` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `pma__savedsearches`
--
ALTER TABLE `pma__savedsearches`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT;
--
-- Base de datos: `sistema_usuarios`
--
CREATE DATABASE IF NOT EXISTS `sistema_usuarios` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `sistema_usuarios`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `rol`
--

CREATE TABLE `rol` (
  `id_rol` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `descripcion` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `rol`
--

INSERT INTO `rol` (`id_rol`, `nombre`, `descripcion`) VALUES
(1, 'Admin', 'Administrador del sistema'),
(2, 'Editor', 'Puede editar contenido'),
(3, 'Viewer', 'Puede ver contenido');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario`
--

CREATE TABLE `usuario` (
  `id_usuario` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `urlFoto` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuario`
--

INSERT INTO `usuario` (`id_usuario`, `nombre`, `password`, `email`, `urlFoto`) VALUES
(1, 'juanperez', '123456', 'juanperez@example.com', 'juan.jpg'),
(2, 'mariagarcia', 'password', 'mariagarcia@example.com', 'maria.jpg'),
(3, 'carloslopez', 'secret', 'carloslopez@example.com', 'carlos.jpg');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario_rol`
--

CREATE TABLE `usuario_rol` (
  `id_usuario` int(11) NOT NULL,
  `id_rol` int(11) NOT NULL,
  `fecha` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuario_rol`
--

INSERT INTO `usuario_rol` (`id_usuario`, `id_rol`, `fecha`) VALUES
(1, 1, '2024-11-15'),
(1, 3, '2024-11-15'),
(2, 2, '2024-01-03'),
(2, 3, '2024-01-04'),
(3, 3, '2024-01-05');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `rol`
--
ALTER TABLE `rol`
  ADD PRIMARY KEY (`id_rol`);

--
-- Indices de la tabla `usuario`
--
ALTER TABLE `usuario`
  ADD PRIMARY KEY (`id_usuario`),
  ADD UNIQUE KEY `nombre` (`nombre`);

--
-- Indices de la tabla `usuario_rol`
--
ALTER TABLE `usuario_rol`
  ADD PRIMARY KEY (`id_usuario`,`id_rol`),
  ADD KEY `id_rol` (`id_rol`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `rol`
--
ALTER TABLE `rol`
  MODIFY `id_rol` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `usuario`
--
ALTER TABLE `usuario`
  MODIFY `id_usuario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `usuario_rol`
--
ALTER TABLE `usuario_rol`
  ADD CONSTRAINT `usuario_rol_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`) ON DELETE CASCADE,
  ADD CONSTRAINT `usuario_rol_ibfk_2` FOREIGN KEY (`id_rol`) REFERENCES `rol` (`id_rol`) ON DELETE CASCADE;
--
-- Base de datos: `tareasapp`
--
CREATE DATABASE IF NOT EXISTS `tareasapp` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `tareasapp`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `altas_colaboradores`
--

CREATE TABLE `altas_colaboradores` (
  `id` int(11) NOT NULL,
  `nombre_colaborador` varchar(50) NOT NULL,
  `email_colaborador` varchar(200) NOT NULL,
  `password` varchar(255) NOT NULL,
  `fecha_postulacion` datetime DEFAULT current_timestamp(),
  `estado` enum('disponible','no disponible') NOT NULL DEFAULT 'disponible'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `altas_colaboradores`
--

INSERT INTO `altas_colaboradores` (`id`, `nombre_colaborador`, `email_colaborador`, `password`, `fecha_postulacion`, `estado`) VALUES
(1000, 'Ruben Martinez', 'colaborador1@gmail.com', '$2y$10$BE1BW2hn1n69Pzsyf.hq2.tAXrFl3yWWZ6WM0SYly6G5umMintova', '2025-05-17 19:54:42', 'disponible'),
(1005, 'Enrique Segoviano', 'colaborador2@gmail.com', '$2y$10$iuyuelzqG0hpOMPA3XI3CeOgx5.R3ul1O7OOP/36h3GZuDPEaubtS', '2025-05-18 12:39:18', 'no disponible'),
(1006, 'Florencia Torres', 'colaborador3@gmail.com', '$2y$10$6nGVIAgJTLdhJ9XLfZjnHOy7r4az7j/HV20t73Lcu.hz9u0R/tuWq', '2025-05-18 22:14:01', 'disponible'),
(1007, 'Maria Guemes', 'colaborador4@gmail.com', '$2y$10$AWnPrYd7q6cSdv56zqq3fujPyGklBu85fI9EiJlYw.fe5G9oKfiwm', '2025-05-18 22:14:57', 'disponible'),
(1008, 'Dana Rodriguez', 'colaborador5@gmail.com', '$2y$10$bhqcUjTVQyZAU4kQ5fwX2.RlcParlxoVLaQEw8AbQEdd1tIyJaqfu', '2025-05-19 00:25:02', 'disponible'),
(1009, 'Gabriel Funes', 'colaborador6@gmail.com', '$2y$10$SgWyiRag1lR5Y37XMKfk0.dn2UEfr0DnV49MG62J0vMj80dJYcLom', '2025-05-19 00:38:33', 'disponible');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `archivadas`
--

CREATE TABLE `archivadas` (
  `id` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `asunto` varchar(255) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `prioridad` varchar(50) DEFAULT NULL,
  `estado` varchar(50) DEFAULT NULL,
  `fecha_vencimiento` date DEFAULT NULL,
  `fecha_recordatorio` date DEFAULT NULL,
  `color` varchar(50) DEFAULT NULL,
  `archivada` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `subtareas`
--

CREATE TABLE `subtareas` (
  `id` int(11) NOT NULL,
  `id_tarea` int(11) NOT NULL,
  `descripcion` text NOT NULL,
  `estado` enum('En proceso','Completada') DEFAULT 'En proceso',
  `prioridad` enum('Baja','Normal','Alta') DEFAULT 'Normal',
  `fecha_vencimiento` date DEFAULT NULL,
  `comentario` text DEFAULT NULL,
  `id_responsable` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `subtareas`
--

INSERT INTO `subtareas` (`id`, `id_tarea`, `descripcion`, `estado`, `prioridad`, `fecha_vencimiento`, `comentario`, `id_responsable`) VALUES
(12, 10, 'Estilo de pagina logeo y registro', 'En proceso', 'Alta', '2025-05-23', 'Debe utilizar estilos amigables', NULL),
(33, 23, 'sssssssssssssssssssssss', 'En proceso', 'Normal', '2025-06-01', 'sssssssssssssssssssssss', NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tareas`
--

CREATE TABLE `tareas` (
  `id` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `asunto` varchar(255) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `prioridad` enum('Baja','Normal','Alta') DEFAULT 'Normal',
  `estado` enum('Definida','En proceso','Completada') DEFAULT 'Definida',
  `fecha_vencimiento` date DEFAULT NULL,
  `fecha_recordatorio` date DEFAULT NULL,
  `color` varchar(20) DEFAULT NULL,
  `archivada` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `tareas`
--

INSERT INTO `tareas` (`id`, `id_usuario`, `asunto`, `descripcion`, `prioridad`, `estado`, `fecha_vencimiento`, `fecha_recordatorio`, `color`, `archivada`) VALUES
(10, 3, 'Pagina Delivery estilos', 'Implementar los estilos ', 'Alta', 'En proceso', '2025-06-05', '2025-06-01', '#05c2b5', 0),
(21, 1, 'Pagina Banco Base datos', 'Base de datos', 'Normal', 'Definida', '2025-06-13', '2025-06-05', '#d996b4', 0),
(23, 1, 'Pagina Banco logica', 'Implementar logica del banco', 'Alta', 'Definida', '2025-06-17', '2025-06-10', '#c79494', 0),
(24, 1, 'Pagina Banco estilos', 'Estilos del banco', 'Baja', 'Definida', '2025-06-23', '2025-05-20', '#711919', 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL,
  `nombre_usuario` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id`, `nombre_usuario`, `email`, `password`) VALUES
(1, 'Sabrina Tolay', 'sa@gmail.com', '$2y$10$mrsja5s4H6DbI.YUQPpC6uIUeDHCrFD02buBh2VoHDXlqLDZl.Au6'),
(3, 'Facundo Mallea', 'fm@gmail.com', '$2y$10$SvwQdpEU44yo3JtcWB0fFO6oSY3CmW/9AUeCvr.hRuXPdsh3He6hW'),
(4, 'Rebeca Villegas', 'rv@gmail.com', '$2y$10$V3Q.uvAGjtBqL2KEtSv7Z.I8iq8UFvjklvhG7KJAKKH2Fl1BLt85q'),
(5, 'Noelia Tolay', 'no@gmail.com', '$2y$10$JHuq69twqrEkJ7S7cHOCVepaXs98FgX4KAP177jqvm9Jc2u5mFTOC'),
(6, 'Exequiel Mallea', 'ex@gmail.com', '$2y$10$7RxRjY3l3XitgyDTPYJuUOlfwiYayxigCn8XJU5niO.pkSqHNeDka');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `altas_colaboradores`
--
ALTER TABLE `altas_colaboradores`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `archivadas`
--
ALTER TABLE `archivadas`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `subtareas`
--
ALTER TABLE `subtareas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_tarea` (`id_tarea`),
  ADD KEY `id_responsable` (`id_responsable`);

--
-- Indices de la tabla `tareas`
--
ALTER TABLE `tareas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_usuario` (`id_usuario`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `altas_colaboradores`
--
ALTER TABLE `altas_colaboradores`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1011;

--
-- AUTO_INCREMENT de la tabla `archivadas`
--
ALTER TABLE `archivadas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de la tabla `subtareas`
--
ALTER TABLE `subtareas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT de la tabla `tareas`
--
ALTER TABLE `tareas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `subtareas`
--
ALTER TABLE `subtareas`
  ADD CONSTRAINT `subtareas_ibfk_1` FOREIGN KEY (`id_tarea`) REFERENCES `tareas` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `subtareas_ibfk_2` FOREIGN KEY (`id_responsable`) REFERENCES `altas_colaboradores` (`id`);

--
-- Filtros para la tabla `tareas`
--
ALTER TABLE `tareas`
  ADD CONSTRAINT `tareas_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;
--
-- Base de datos: `tarea_planner`
--
CREATE DATABASE IF NOT EXISTS `tarea_planner` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `tarea_planner`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `colaboracion`
--

CREATE TABLE `colaboracion` (
  `tarea_id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `rol` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `colaboracion`
--

INSERT INTO `colaboracion` (`tarea_id`, `usuario_id`, `rol`) VALUES
(1, 3, 'colaborador');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `invitacion`
--

CREATE TABLE `invitacion` (
  `id` int(11) NOT NULL,
  `correo` varchar(255) DEFAULT NULL,
  `codigo` varchar(20) DEFAULT NULL,
  `tarea_id` int(11) DEFAULT NULL,
  `estado` varchar(20) DEFAULT NULL,
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `invitacion`
--

INSERT INTO `invitacion` (`id`, `correo`, `codigo`, `tarea_id`, `estado`, `creado_en`) VALUES
(1, 'sabrinatolay@gmail.com', '695539', 1, 'aceptada', '2025-06-24 01:31:47');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `miembro_subtarea`
--

CREATE TABLE `miembro_subtarea` (
  `subtarea_id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `miembro_subtarea`
--

INSERT INTO `miembro_subtarea` (`subtarea_id`, `usuario_id`) VALUES
(1, 3);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `subtarea`
--

CREATE TABLE `subtarea` (
  `id` int(11) NOT NULL,
  `tarea_id` int(11) DEFAULT NULL,
  `titulo` varchar(255) DEFAULT NULL,
  `descripcion` text DEFAULT NULL,
  `estado` enum('creada','en_proceso','completada') DEFAULT NULL,
  `prioridad` enum('baja','normal','alta') DEFAULT NULL,
  `fecha_vencimiento` date DEFAULT NULL,
  `fecha_recordatorio` date DEFAULT NULL,
  `color` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `subtarea`
--

INSERT INTO `subtarea` (`id`, `tarea_id`, `titulo`, `descripcion`, `estado`, `prioridad`, `fecha_vencimiento`, `fecha_recordatorio`, `color`) VALUES
(1, 1, 'hkhhkjh', 'subtarea de prueba', 'completada', '', '2025-06-23', '0000-00-00', 'naranja');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tarea`
--

CREATE TABLE `tarea` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) DEFAULT NULL,
  `titulo` varchar(255) DEFAULT NULL,
  `descripcion` text DEFAULT NULL,
  `estado` enum('definida','en_proceso','completada') DEFAULT NULL,
  `prioridad` enum('baja','normal','alta') DEFAULT NULL,
  `fecha_vencimiento` date DEFAULT NULL,
  `fecha_recordatorio` date DEFAULT NULL,
  `color` varchar(20) DEFAULT NULL,
  `archivada` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `tarea`
--

INSERT INTO `tarea` (`id`, `usuario_id`, `titulo`, `descripcion`, `estado`, `prioridad`, `fecha_vencimiento`, `fecha_recordatorio`, `color`, `archivada`) VALUES
(1, 1, 'Tarea prueba', 'tarea de prueba', 'completada', 'normal', '2025-06-17', '2025-06-23', 'rojo', 0),
(13, 1, 'dasdadada', 'daadadadaeww', NULL, 'alta', '2023-02-01', '2025-06-23', 'rojo', 0),
(14, 1, 'hola', '', 'definida', 'normal', '2025-06-23', '2025-06-23', '', 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario`
--

CREATE TABLE `usuario` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) DEFAULT NULL,
  `correo` varchar(150) DEFAULT NULL,
  `contrasenia` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuario`
--

INSERT INTO `usuario` (`id`, `nombre`, `correo`, `contrasenia`) VALUES
(1, 'Sabrina', 'sa@gmail.com', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92'),
(2, 'Facundo', 'fa@gmail.com', '481f6cc0511143ccdd7e2d1b1b94faf0a700a8b49cd13922a70b5ae28acaa8c5'),
(3, 's', 'sabrinatolay@gmail.com', 'de7ab4d82c3be421154b3293f9298a7061c8ea0c03c62e9bcb40bf25fc4e119f');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `colaboracion`
--
ALTER TABLE `colaboracion`
  ADD PRIMARY KEY (`tarea_id`,`usuario_id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Indices de la tabla `invitacion`
--
ALTER TABLE `invitacion`
  ADD PRIMARY KEY (`id`),
  ADD KEY `tarea_id` (`tarea_id`);

--
-- Indices de la tabla `miembro_subtarea`
--
ALTER TABLE `miembro_subtarea`
  ADD PRIMARY KEY (`subtarea_id`,`usuario_id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Indices de la tabla `subtarea`
--
ALTER TABLE `subtarea`
  ADD PRIMARY KEY (`id`),
  ADD KEY `tarea_id` (`tarea_id`);

--
-- Indices de la tabla `tarea`
--
ALTER TABLE `tarea`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Indices de la tabla `usuario`
--
ALTER TABLE `usuario`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `invitacion`
--
ALTER TABLE `invitacion`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `subtarea`
--
ALTER TABLE `subtarea`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `tarea`
--
ALTER TABLE `tarea`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT de la tabla `usuario`
--
ALTER TABLE `usuario`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `colaboracion`
--
ALTER TABLE `colaboracion`
  ADD CONSTRAINT `colaboracion_ibfk_1` FOREIGN KEY (`tarea_id`) REFERENCES `tarea` (`id`),
  ADD CONSTRAINT `colaboracion_ibfk_2` FOREIGN KEY (`usuario_id`) REFERENCES `usuario` (`id`);

--
-- Filtros para la tabla `invitacion`
--
ALTER TABLE `invitacion`
  ADD CONSTRAINT `invitacion_ibfk_1` FOREIGN KEY (`tarea_id`) REFERENCES `tarea` (`id`);

--
-- Filtros para la tabla `miembro_subtarea`
--
ALTER TABLE `miembro_subtarea`
  ADD CONSTRAINT `miembro_subtarea_ibfk_1` FOREIGN KEY (`subtarea_id`) REFERENCES `subtarea` (`id`),
  ADD CONSTRAINT `miembro_subtarea_ibfk_2` FOREIGN KEY (`usuario_id`) REFERENCES `usuario` (`id`);

--
-- Filtros para la tabla `subtarea`
--
ALTER TABLE `subtarea`
  ADD CONSTRAINT `subtarea_ibfk_1` FOREIGN KEY (`tarea_id`) REFERENCES `tarea` (`id`);

--
-- Filtros para la tabla `tarea`
--
ALTER TABLE `tarea`
  ADD CONSTRAINT `tarea_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuario` (`id`);
--
-- Base de datos: `test`
--
CREATE DATABASE IF NOT EXISTS `test` DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci;
USE `test`;
--
-- Base de datos: `verydeli_verydeli`
--
CREATE DATABASE IF NOT EXISTS `verydeli_verydeli` DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci;
USE `verydeli_verydeli`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `argentina`
--

CREATE TABLE `argentina` (
  `arg_id` int(11) NOT NULL,
  `provincia` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `argentina`
--

INSERT INTO `argentina` (`arg_id`, `provincia`) VALUES
(1, 'Bs.As(CABA)'),
(2, 'Buenos Aires'),
(3, 'Catamarca'),
(4, 'Chaco'),
(5, 'Chubut'),
(6, 'Córdoba'),
(7, 'Corrientes'),
(8, 'Entre Ríos'),
(9, 'Formosa'),
(10, 'Jujuy'),
(11, 'La Pampa'),
(12, 'La Rioja'),
(13, 'Mendoza'),
(14, 'Misiones'),
(15, 'Neuquén'),
(16, 'Río Negro'),
(17, 'Salta'),
(18, 'San Juan'),
(19, 'San Luis'),
(20, 'Santa Cruz'),
(21, 'Santa Fe'),
(22, 'Santiago del Estero'),
(23, 'Tierra del Fuego, Antártida e '),
(24, 'Tucumán');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `avatar`
--

CREATE TABLE `avatar` (
  `a_id` int(11) NOT NULL,
  `a_url` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `avatar`
--

INSERT INTO `avatar` (`a_id`, `a_url`) VALUES
(1, 'Imagenes/avatarUsuario.png'),
(2, 'Imagenes/avatarLobo.png'),
(3, 'Imagenes/avatarAbeja.jpg'),
(4, 'Imagenes/avatarBufon.jpg'),
(5, 'Imagenes/avatarDama.jpg'),
(6, 'Imagenes/avatarHombreBarba.png'),
(7, 'Imagenes/avatarPulpo.jpg');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `calificacion`
--

CREATE TABLE `calificacion` (
  `ca_id` int(11) NOT NULL,
  `ca_calificado` int(11) NOT NULL,
  `ca_califica` int(11) NOT NULL,
  `ca_id_envio` int(11) NOT NULL,
  `ca_puntaje` int(10) DEFAULT NULL,
  `ca_comentario` varchar(50) DEFAULT NULL,
  `ca_fecha` timestamp NOT NULL DEFAULT current_timestamp(),
  `ca_contado_negativo` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `denuncias`
--

CREATE TABLE `denuncias` (
  `d_id` int(11) NOT NULL,
  `d_fk_u_id` int(11) NOT NULL,
  `d_fk_pu_id` int(11) NOT NULL,
  `d_tag` varchar(20) NOT NULL,
  `d_comentario` varchar(100) DEFAULT NULL,
  `d_estado` varchar(20) NOT NULL DEFAULT 'En espera'
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `envio`
--

CREATE TABLE `envio` (
  `env_id_envio` int(11) NOT NULL,
  `env_id_solicitante` int(11) NOT NULL,
  `env_id_postulante` int(11) NOT NULL,
  `env_fecha_envio` timestamp NOT NULL DEFAULT current_timestamp(),
  `env_estado` enum('pendiente','entregado') DEFAULT 'pendiente',
  `env_id_publicacion` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `postulacion`
--

CREATE TABLE `postulacion` (
  `po_id` int(11) NOT NULL,
  `po_fk_pu_id` int(11) NOT NULL,
  `po_fk_u_id` int(11) NOT NULL,
  `po_monto` int(50) NOT NULL,
  `po_comentario` varchar(500) DEFAULT 'Sin comentario'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `postulacion`
--

INSERT INTO `postulacion` (`po_id`, `po_fk_pu_id`, `po_fk_u_id`, `po_monto`, `po_comentario`) VALUES
(1, 9, 35, 600, 'Estoy interesado en esta publicación y tengo la experiencia necesaria.'),
(2, 10, 36, 750, 'Me gustaría postularme para este trabajo. Estoy disponible.'),
(4, 9, 35, 600, 'Estoy interesado en esta publicación y tengo la experiencia necesaria.'),
(5, 10, 36, 750, 'Me gustaría postularme para este trabajo. Estoy disponible.'),
(6, 11, 37, 500, 'Confío en poder realizar esta tarea de manera efectiva.');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `publicacion`
--

CREATE TABLE `publicacion` (
  `pu_id` int(11) NOT NULL,
  `pu_fk_u_id` int(11) NOT NULL,
  `pu_fk_origen` int(11) NOT NULL,
  `pu_fk_destino` int(11) NOT NULL,
  `pu_volumen` int(10) NOT NULL,
  `pu_peso` int(10) NOT NULL,
  `pu_descripcion` varchar(300) DEFAULT NULL,
  `pu_foto` varchar(250) DEFAULT NULL,
  `pu_fecha` date NOT NULL DEFAULT current_timestamp(),
  `pu_estado` varchar(50) NOT NULL DEFAULT '''publicada'''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `publicacion`
--

INSERT INTO `publicacion` (`pu_id`, `pu_fk_u_id`, `pu_fk_origen`, `pu_fk_destino`, `pu_volumen`, `pu_peso`, `pu_descripcion`, `pu_foto`, `pu_fecha`, `pu_estado`) VALUES
(1, 14, 1, 19, 20, 30, 'caja carton', 'foto/foto2.png', '2024-10-27', '\'publicada\''),
(2, 14, 1, 19, 20, 30, 'llll', 'foto/foto2.png', '2024-10-27', '\'publicada\''),
(3, 15, 19, 13, 99, 40, 'excelente estado, es fragil', 'foto/foto2.png', '2024-10-27', '\'publicada\''),
(4, 16, 19, 6, 20, 10, 'jardinería', 'foto/foto3.jpg', '2024-10-27', '\'publicada\''),
(5, 15, 19, 13, 60, 7, 'electodomestico', 'foto/foto2.png', '2024-10-27', '\'publicada\''),
(6, 15, 19, 6, 4, 3, 'paquete pequeño', 'foto/foto3.jpg', '2024-10-27', '\'publicada\''),
(7, 15, 19, 6, 5, 3, 'paquete pequeño', 'foto/foto1.jpg', '2024-10-27', '\'publicada\''),
(8, 35, 5, 15, 4, 13, 'Descripción de la publicación 1', 'foto/foto3.jpg', '2024-10-27', '\'publicada\''),
(9, 36, 8, 20, 4, 8, 'Descripción de la publicación 2', 'foto/foto2.png', '2024-10-27', '\'publicada\''),
(10, 37, 12, 3, 2, 5, 'Descripción de la publicación 3', 'foto/foto3.jpg', '2024-10-27', '\'publicada\''),
(11, 35, 18, 23, 6, 10, 'Descripción de la publicación 4', 'foto/foto1.jpg', '2024-10-27', '\'publicada\''),
(12, 36, 2, 16, 6, 15, 'Descripción de la publicación 5', 'foto/foto1.jpg', '2024-10-27', '\'publicada\'');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario`
--

CREATE TABLE `usuario` (
  `u_id` int(11) NOT NULL,
  `u_nombre` varchar(50) NOT NULL,
  `u_apellido` varchar(50) NOT NULL,
  `u_userName` varchar(50) NOT NULL,
  `u_pwd` varchar(255) CHARACTER SET utf8 COLLATE utf8_bin NOT NULL,
  `u_email` varchar(200) NOT NULL,
  `u_vehiculo` int(11) DEFAULT NULL,
  `u_responsable` tinyint(1) DEFAULT 0,
  `u_calificaciones_negativas` int(11) DEFAULT 0,
  `u_telefono` int(13) DEFAULT NULL,
  `u_domicilio` varchar(50) DEFAULT NULL,
  `u_avatar` int(250) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuario`
--

INSERT INTO `usuario` (`u_id`, `u_nombre`, `u_apellido`, `u_userName`, `u_pwd`, `u_email`, `u_vehiculo`, `u_responsable`, `u_calificaciones_negativas`, `u_telefono`, `u_domicilio`, `u_avatar`) VALUES
(14, 'Ana', 'Garis', 'agaris', '$2y$10$uDcfqi3zHPV8AfOEF/H.Te7UqsXH8HySdiy4TqThFsTccCryo7BZa', 'ani@gmail.com', NULL, NULL, 0, 0, '', 1),
(15, 'Alf', 'Galván', 'af', '$2y$10$RocufXru2ALaQdRU1dESOOsSi3KiDAmtelPWqOwNeLNehCcTsxW2K', 'adgalvan999@gmail.com', NULL, NULL, 0, 0, '', 1),
(16, 'Ivo', 'Galván', 'ivo', '$2y$10$wEou6temQtlJx3JHRklQmOeRzh5MJ25hXhsPkL8vTexVeyU2ShZ8.', 'i@gmail.com', NULL, NULL, 0, 0, '', 1),
(17, 'Angela', 'Virulon', 'angela', '$2y$10$zFvqC4kq7ehfuHvGPSvUa.NCKRBoJGiHPiJWJv2WLAKMlqknWGZ26', 'av@gmailcom', NULL, NULL, 0, 0, '', 1),
(18, 'Emma', 'Galván', 'emma', '$2y$10$NPFBO9bOs4bGpvFjtUmAkuza/ZSTiQAoTR6xjb1QyJ6i.ahbyFYQq', 'emma@gmail.com', NULL, NULL, 0, 0, '', 1),
(19, 'Tobias', 'Galván', 'tobias', '$2y$10$3tsar3OTp/X1LdLEdvbns.gwd600QpWq27XdzmqIp2kgyExQ/zSrG', 'tob@gmail.com', NULL, NULL, 0, 0, '', 1),
(20, 'a', 'a', 'a', '$2y$10$aADJ5PN3v398ZKBlWz7Yb.5PidWdqoZLx1mgrE.JcNHou5wdSQqLa', 'a@a', NULL, NULL, 0, 0, '', 1),
(21, 'Pepa', 'Pic', 'pepa', '$2y$10$ExFXPSocONgXWYjWy72uRuv1OXsQ441b.85pDw1R.tPDuOrZ5/JcK', 'pepa@gmail.com', NULL, NULL, 0, 0, '', 1),
(22, 'David', 'Galvan', 'david', '$2y$10$46llYjcKJVMGyIwwKoFZpO9J3XQI9gxHTrG7GzNfIMW1Ef/JeolZi', 'dav@gmail.com', NULL, NULL, 0, 0, '', 1),
(23, 'angela', 'viluron', 'angelaviluron', '$2y$10$h0lfOLZPI0wmZsNeSGnwSu8w5x/4YT1CBo9kgdXcZ0wGRVyzknz2W', 'angelaagustina04@gmail.com', NULL, NULL, 0, 0, 'Rivadavia 300', 4),
(24, 'juan', 'gomez', 'juanGomez', '$2y$10$X5YunCoA.S8SY4zMwaEAeOMGYQSdFr.MP7PM2rZ1xIGlbRaskQNdq', 'jgomez@gmail.com', NULL, NULL, 0, 0, '', 1),
(34, 'jazmin', 'sosa', 'jsosa', '$2y$10$iYyOoKoi3RgIsdokho6TWu17q4UAkvzZPyZ2Z59vBa2COBo8fQqom', 'jsosa@gmail.com', NULL, NULL, 0, 0, '', 1),
(35, 'martin', 'torres', 'mtorres', '$2y$10$25vGkVRRwnCEWiXf6uITu.254INYm51OyF6DZuLBsw2Z7/wjfeooG', 'mtorres@gmail.com', NULL, NULL, 0, 0, 'San Luis 455', 6),
(36, 'juan', 'sosa', 'jsosa', '$2y$10$4kQ7dxo2alV.oA/LEFhQVurFZH8TaAHn2EDrjKsXVF5tyPFQRCY4y', 'jsosa@gmail.com', NULL, NULL, 0, NULL, NULL, 1),
(37, 'marta', 'sosa', 'msosa', '$2y$10$dumQ60MPWuKOtM9PzUSonOr/Qgv63pz90i/0yttpK23EoKU2WwyGu', 'msosa@gmail.com', NULL, NULL, 0, 299292929, 'Las Heras 100', 3);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `vehiculo`
--

CREATE TABLE `vehiculo` (
  `v_id` int(11) NOT NULL,
  `v_foto` varchar(300) NOT NULL,
  `v_modelo` varchar(45) NOT NULL,
  `v_patente` int(12) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `argentina`
--
ALTER TABLE `argentina`
  ADD PRIMARY KEY (`arg_id`);

--
-- Indices de la tabla `avatar`
--
ALTER TABLE `avatar`
  ADD PRIMARY KEY (`a_id`);

--
-- Indices de la tabla `calificacion`
--
ALTER TABLE `calificacion`
  ADD PRIMARY KEY (`ca_id`),
  ADD KEY `ca_califica` (`ca_califica`),
  ADD KEY `ca_calificado` (`ca_calificado`),
  ADD KEY `ca_publicacion` (`ca_id_envio`);

--
-- Indices de la tabla `denuncias`
--
ALTER TABLE `denuncias`
  ADD PRIMARY KEY (`d_id`),
  ADD KEY `d_fk_pu_id` (`d_fk_pu_id`),
  ADD KEY `d_fk_u_id` (`d_fk_u_id`);

--
-- Indices de la tabla `envio`
--
ALTER TABLE `envio`
  ADD PRIMARY KEY (`env_id_envio`);

--
-- Indices de la tabla `postulacion`
--
ALTER TABLE `postulacion`
  ADD PRIMARY KEY (`po_id`),
  ADD KEY `po_fk_pu_id` (`po_fk_pu_id`),
  ADD KEY `po_fk_u_id` (`po_fk_u_id`);

--
-- Indices de la tabla `publicacion`
--
ALTER TABLE `publicacion`
  ADD PRIMARY KEY (`pu_id`),
  ADD KEY `pu_fk_destino` (`pu_fk_destino`),
  ADD KEY `pu_fk_origen` (`pu_fk_origen`),
  ADD KEY `pu_fk_u_id` (`pu_fk_u_id`);

--
-- Indices de la tabla `usuario`
--
ALTER TABLE `usuario`
  ADD PRIMARY KEY (`u_id`),
  ADD KEY `fk_avatar` (`u_avatar`),
  ADD KEY `u_vehiculo` (`u_vehiculo`);

--
-- Indices de la tabla `vehiculo`
--
ALTER TABLE `vehiculo`
  ADD PRIMARY KEY (`v_id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `calificacion`
--
ALTER TABLE `calificacion`
  MODIFY `ca_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `denuncias`
--
ALTER TABLE `denuncias`
  MODIFY `d_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `envio`
--
ALTER TABLE `envio`
  MODIFY `env_id_envio` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `postulacion`
--
ALTER TABLE `postulacion`
  MODIFY `po_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `publicacion`
--
ALTER TABLE `publicacion`
  MODIFY `pu_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT de la tabla `usuario`
--
ALTER TABLE `usuario`
  MODIFY `u_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- AUTO_INCREMENT de la tabla `vehiculo`
--
ALTER TABLE `vehiculo`
  MODIFY `v_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `calificacion`
--
ALTER TABLE `calificacion`
  ADD CONSTRAINT `calificacion_ibfk_1` FOREIGN KEY (`ca_califica`) REFERENCES `usuario` (`u_id`),
  ADD CONSTRAINT `calificacion_ibfk_2` FOREIGN KEY (`ca_calificado`) REFERENCES `usuario` (`u_id`),
  ADD CONSTRAINT `calificacion_ibfk_3` FOREIGN KEY (`ca_id_envio`) REFERENCES `publicacion` (`pu_id`);

--
-- Filtros para la tabla `denuncias`
--
ALTER TABLE `denuncias`
  ADD CONSTRAINT `denuncias_ibfk_1` FOREIGN KEY (`d_fk_pu_id`) REFERENCES `publicacion` (`pu_id`),
  ADD CONSTRAINT `denuncias_ibfk_2` FOREIGN KEY (`d_fk_u_id`) REFERENCES `usuario` (`u_id`);

--
-- Filtros para la tabla `postulacion`
--
ALTER TABLE `postulacion`
  ADD CONSTRAINT `postulacion_ibfk_2` FOREIGN KEY (`po_fk_pu_id`) REFERENCES `publicacion` (`pu_id`),
  ADD CONSTRAINT `postulacion_ibfk_3` FOREIGN KEY (`po_fk_u_id`) REFERENCES `usuario` (`u_id`);

--
-- Filtros para la tabla `publicacion`
--
ALTER TABLE `publicacion`
  ADD CONSTRAINT `publicacion_ibfk_2` FOREIGN KEY (`pu_fk_destino`) REFERENCES `argentina` (`arg_id`),
  ADD CONSTRAINT `publicacion_ibfk_3` FOREIGN KEY (`pu_fk_origen`) REFERENCES `argentina` (`arg_id`),
  ADD CONSTRAINT `publicacion_ibfk_4` FOREIGN KEY (`pu_fk_u_id`) REFERENCES `usuario` (`u_id`);

--
-- Filtros para la tabla `usuario`
--
ALTER TABLE `usuario`
  ADD CONSTRAINT `fk_avatar` FOREIGN KEY (`u_avatar`) REFERENCES `avatar` (`a_id`),
  ADD CONSTRAINT `usuario_ibfk_1` FOREIGN KEY (`u_vehiculo`) REFERENCES `vehiculo` (`v_id`);
--
-- Base de datos: `vuelos`
--
CREATE DATABASE IF NOT EXISTS `vuelos` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `vuelos`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `aerolinea`
--

CREATE TABLE `aerolinea` (
  `IDAerolinea` int(10) UNSIGNED NOT NULL,
  `Descripcion` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `aerolinea`
--

INSERT INTO `aerolinea` (`IDAerolinea`, `Descripcion`) VALUES
(1, 'Aerolínea A'),
(2, 'Aerolínea B'),
(3, 'Aerolinea 3'),
(4, 'Aerolinea 4');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `vuelo`
--

CREATE TABLE `vuelo` (
  `IdVuelo` int(10) UNSIGNED NOT NULL,
  `Origen` varchar(100) NOT NULL,
  `Destino` varchar(100) NOT NULL,
  `FechaPartida` date NOT NULL,
  `Precio` decimal(10,2) NOT NULL,
  `IDAerolinea` int(10) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `vuelo`
--

INSERT INTO `vuelo` (`IdVuelo`, `Origen`, `Destino`, `FechaPartida`, `Precio`, `IDAerolinea`) VALUES
(1, 'Buenos Aires', 'Córdoba', '2024-12-01', 210.00, 1),
(2, 'Mendoza', 'Buenos Aires', '2024-11-15', 190.00, 2),
(4, 'Neuquén', 'Bariloche', '2024-12-05', 220.00, 1),
(5, 'Salta', 'Mendoza', '2024-11-10', 190.00, 2),
(7, 'Buenos Aires', 'Rosario', '2024-11-01', 250.00, 1),
(10, 'Buenos Aires', 'Jujuy', '2024-12-21', 250.00, 3);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `aerolinea`
--
ALTER TABLE `aerolinea`
  ADD PRIMARY KEY (`IDAerolinea`);

--
-- Indices de la tabla `vuelo`
--
ALTER TABLE `vuelo`
  ADD PRIMARY KEY (`IdVuelo`),
  ADD UNIQUE KEY `Origen` (`Origen`,`Destino`,`FechaPartida`),
  ADD KEY `fk_aerolinea` (`IDAerolinea`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `aerolinea`
--
ALTER TABLE `aerolinea`
  MODIFY `IDAerolinea` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `vuelo`
--
ALTER TABLE `vuelo`
  MODIFY `IdVuelo` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `vuelo`
--
ALTER TABLE `vuelo`
  ADD CONSTRAINT `fk_aerolinea` FOREIGN KEY (`IDAerolinea`) REFERENCES `aerolinea` (`IDAerolinea`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
