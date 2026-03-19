-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Versión del servidor:         8.0.31 - MySQL Community Server - GPL
-- SO del servidor:              Win64
-- HeidiSQL Versión:             12.15.0.7171
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Volcando estructura de base de datos para labase
CREATE DATABASE IF NOT EXISTS `labase` /*!40100 DEFAULT CHARACTER SET utf32 COLLATE utf32_spanish2_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `labase`;

-- Volcando estructura para tabla labase.tareas
CREATE TABLE IF NOT EXISTS `tareas` (
  `tarea` varchar(250) COLLATE utf32_spanish2_ci NOT NULL,
  `realizada` tinyint NOT NULL DEFAULT (0),
  `tipo` varchar(250) COLLATE utf32_spanish2_ci NOT NULL,
  PRIMARY KEY (`tarea`)
) ENGINE=MyISAM DEFAULT CHARSET=utf32 COLLATE=utf32_spanish2_ci;

-- Volcando datos para la tabla labase.tareas: 0 rows
DELETE FROM `tareas`;
/*!40000 ALTER TABLE `tareas` DISABLE KEYS */;
/*!40000 ALTER TABLE `tareas` ENABLE KEYS */;

-- Volcando estructura para tabla labase.usuarios
CREATE TABLE IF NOT EXISTS `usuarios` (
  `Id_usuario` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) CHARACTER SET utf32 COLLATE utf32_spanish2_ci NOT NULL,
  `apellido` varchar(10) CHARACTER SET utf32 COLLATE utf32_spanish2_ci NOT NULL,
  `email` varchar(150) COLLATE utf32_spanish2_ci NOT NULL,
  `password` varchar(255) COLLATE utf32_spanish2_ci NOT NULL,
  PRIMARY KEY (`Id_usuario`) USING BTREE,
  UNIQUE KEY `email` (`email`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=utf32 COLLATE=utf32_spanish2_ci;

-- Volcando datos para la tabla labase.usuarios: 0 rows
DELETE FROM `usuarios`;
/*!40000 ALTER TABLE `usuarios` DISABLE KEYS */;
INSERT INTO `usuarios` (`Id_usuario`, `nombre`, `apellido`, `email`, `password`) VALUES
	(1, 'admin', 'admin@gmai', '123456789', '');
/*!40000 ALTER TABLE `usuarios` ENABLE KEYS */;

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
