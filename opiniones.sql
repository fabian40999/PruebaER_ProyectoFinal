-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 22-10-2025 a las 04:39:53
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `gastronomia_usa2`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `opiniones`
--

CREATE TABLE `opiniones` (
  `id` int(11) NOT NULL,
  `nombre_usuario` varchar(100) NOT NULL,
  `correo` varchar(100) NOT NULL,
  `carrera_universitaria` varchar(100) NOT NULL,
  `platillo` varchar(100) NOT NULL,
  `valoracion` int(11) NOT NULL CHECK (`valoracion` between 1 and 5),
  `comentario` text NOT NULL,
  `fecha_publicacion` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `opiniones`
--

INSERT INTO `opiniones` (`id`, `nombre_usuario`, `correo`, `carrera_universitaria`, `platillo`, `valoracion`, `comentario`, `fecha_publicacion`) VALUES
(1, 'Zacharias', 'zzzbetancio09@gmail.com', 'Biotecnología', 'hamburguesa', 1, 'Comida Chatarra', '2025-10-21 17:44:10'),
(2, 'Emmanuel', 'venomxd12@gmail.com', 'Arquitectura', 'deep_fried_butter', 2, 'De lo peor', '2025-10-21 17:44:56'),
(3, 'Fabian', 'venomxd12@gmail.com', 'Diseño Digital', 'deep_fried_butter', 1, 'Demasiada grasa', '2025-10-21 20:35:30'),
(4, 'Bruno Díaz', 'BruceWayne90@gmail.com', 'Ingeniería Industrial', 'hot_dog', 4, 'Estaba rico', '2025-10-21 20:36:12'),
(5, 'Alberto Moreno', 'Albert900@gmail.com', 'Diseño Gráfico', 'mac_and_cheese', 3, 'Está pasable pero no es la gran cosa', '2025-10-21 20:39:21');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `opiniones`
--
ALTER TABLE `opiniones`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `opiniones`
--
ALTER TABLE `opiniones`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
