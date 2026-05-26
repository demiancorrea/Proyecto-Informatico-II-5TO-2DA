-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 22-05-2026 a las 22:19:16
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
-- Base de datos: `pokemons`
--
DROP DATABASE IF EXISTS `pokemons`;
CREATE DATABASE IF NOT EXISTS `pokemons` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `pokemons`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cartas`
--

DROP TABLE IF EXISTS `cartas`;
CREATE TABLE `cartas` (
  `carta_id` int(11) NOT NULL,
  `nombre_meme` varchar(200) DEFAULT NULL,
  `mecanica` varchar(25) DEFAULT NULL,
  `HP` bigint(20) DEFAULT NULL,
  `rareza` varchar(50) DEFAULT NULL,
  `tipo` varchar(50) DEFAULT NULL,
  `habilidad` varchar(100) DEFAULT NULL,
  `generacion` int(11) DEFAULT NULL,
  `fase_evolucion` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cartas`
--

INSERT INTO `cartas` (`carta_id`, `nombre_meme`, `mecanica`, `HP`, `rareza`, `tipo`, `habilidad`, `generacion`, `fase_evolucion`) VALUES
(1, 'Pibble influencer', 'Estándar', 100, 'Rara', 'Fuego', '1: Vuela, Cae y hace poco daño 2: Empieza a bailar', 9, 'Básico'),
(2, 'Camisa PIBBLE', 'Estándar', 30, 'Infrecuente', 'Fuego', '1: Se pone de camisa(Vuela, cae en tí y se pone de camisa) 2: I AM PIBBLE(se cae y se pone triste)', 9, 'Fase 1'),
(3, 'Chamoy', 'Estándar', 30, 'Rara', 'Planta', '1: Sabrosote(soy muy sabrosón) 2: Salsita(Me gusta la Salsita)', 8, 'Básico'),
(4, 'Hola(Disaster Girl)', 'EX', 200, 'Ultra Rara', 'Fuego', 'Quemar colegio', 4, 'Básico'),
(5, 'Jeffrey Epstein', 'EX', 1000, 'Ultra hiper mega rarísima', 'Oscuro', '1. Archivos(En sus archivos tiene ataques poderosos) 2: Isla Privada(Te invita y sales traumado de a', 8, 'Fase 2');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `diseño`
--

DROP TABLE IF EXISTS `diseño`;
CREATE TABLE `diseño` (
  `diseño_id` int(11) NOT NULL,
  `arte_carta` varchar(50) DEFAULT NULL,
  `color_carta` varchar(50) DEFAULT NULL,
  `carta_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `informacion`
--

DROP TABLE IF EXISTS `informacion`;
CREATE TABLE `informacion` (
  `info_id` int(11) NOT NULL,
  `ataques` varchar(100) DEFAULT NULL,
  `fecha_creación` date DEFAULT NULL,
  `serie` varchar(50) DEFAULT NULL,
  `carta_id` int(11) DEFAULT NULL,
  `historia` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `informacion`
--

INSERT INTO `informacion` (`info_id`, `ataques`, `fecha_creación`, `serie`, `carta_id`, `historia`) VALUES
(1, 'Vuelaaaaaaaaaaaa: vuela cae y hace poco daño. / Se cura: empieza a bailar', '2023-10-01', 'IA Virales', 1, 'Este perrito regordete generado por IA conquistó internet gracias a sus bailes hipnóticos y su aparente falta de huesos.'),
(2, 'Vuela cae en ti y es tu camisa / Se cae y se pone triste', '2023-11-01', 'IA Virales', 2, 'Cuando Pibble decide saltar y convertirse en una prenda de vestir, no hay marcha atrás.'),
(3, 'Soy muy sabrosón / Me gusta la salsita', '2022-05-15', 'TikTok Era', 3, 'Originado por un audio viral en TikTok, este roedor cubierto de chamoy es visualmente irresistible pero peligrosamente picante.'),
(4, 'Quemar colegio', '2004-01-01', 'Clásicos de Internet', 4, 'Zoe Roth fue fotografiada frente a un incendio controlado en 2004. Su sonrisa malévola la convirtió en la legendaria Disaster Girl.'),
(5, '1. Archivos(En sus archivos tiene ataques poderosos) 2: Isla Privada(Te invita y sales traumado de a', '2019-08-10', 'Eventos Oscuros', 5, 'Multimillonario envuelto en polémicas. Su misterioso final en 2019 desató una avalancha de memes y teorías en todo internet.');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `cartas`
--
ALTER TABLE `cartas`
  ADD PRIMARY KEY (`carta_id`);

--
-- Indices de la tabla `diseño`
--
ALTER TABLE `diseño`
  ADD PRIMARY KEY (`diseño_id`),
  ADD KEY `carta_id` (`carta_id`);

--
-- Indices de la tabla `informacion`
--
ALTER TABLE `informacion`
  ADD PRIMARY KEY (`info_id`),
  ADD KEY `carta_id` (`carta_id`);

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `diseño`
--
ALTER TABLE `diseño`
  ADD CONSTRAINT `diseño_ibfk_1` FOREIGN KEY (`carta_id`) REFERENCES `cartas` (`carta_id`);

--
-- Filtros para la tabla `informacion`
--
ALTER TABLE `informacion`
  ADD CONSTRAINT `informacion_ibfk_1` FOREIGN KEY (`carta_id`) REFERENCES `cartas` (`carta_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
