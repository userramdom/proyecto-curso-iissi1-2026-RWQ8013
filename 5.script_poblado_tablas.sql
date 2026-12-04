-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Versión del servidor:         12.2.2-MariaDB - MariaDB Server
-- SO del servidor:              Win64
-- HeidiSQL Versión:             12.14.0.7165
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

-- Volcando datos para la tabla festivales.asistente: ~4 rows (aproximadamente)
USE festivales;

INSERT INTO `asistente` (`dni`, `nombre`, `apellidos`, `email`, `edad`, `codigoPulsera`, `metodoPago`, `saldo`) VALUES
	('DOC001', 'Claudia', 'Santamaría Pérez', 'claudia@example.com', 20, 'P001', 'Tarjeta', 0.00),
	('DOC002', 'Ana', 'López Martín', 'ana@example.com', 22, 'P002', 'Tarjeta', 0.00),
	('PRUEBA01', 'Lucía', 'García Pérez', 'lucia.prueba@example.com', 18, NULL, NULL, 0.00),
	('PRUEBA02', 'Marta', 'López García', 'marta@example.com', 21, NULL, NULL, 0.00);

-- Volcando datos para la tabla festivales.entrada: ~2 rows (aproximadamente)
INSERT INTO `entrada` (`codigo`, `precio`, `fechaEvento`, `valida`, `dni`, `tipoEntradaId`) VALUES
	('E001', 30.00, '2026-12-10', 1, 'DOC001', 1),
	('E002', 30.00, '2026-12-10', 1, 'DOC002', 1);

-- Volcando datos para la tabla festivales.escenario: ~1 rows (aproximadamente)
INSERT INTO `escenario` (`escenarioId`, `nombre`, `capacidad`, `zonaId`) VALUES
	(1, 'Principal', 800, 1);

-- Volcando datos para la tabla festivales.recinto: ~1 rows (aproximadamente)
INSERT INTO `recinto` (`recintoId`, `nombre`, `ubicacionRec`, `aforoMax`, `asistentesPresentes`) VALUES
	(1, 'Recinto Bahía', 'Cádiz', 1500, 0);

-- Volcando datos para la tabla festivales.registroacceso: ~2 rows (aproximadamente)
INSERT INTO `registroacceso` (`registroAccesoId`, `fechaHora`, `tipoMovimiento`, `dni`, `recintoId`) VALUES
	(1, '2026-12-10 18:00:00', 'ENTRADA', 'DOC001', 1),
	(2, '2026-12-10 23:00:00', 'SALIDA', 'DOC001', 1);

-- Volcando datos para la tabla festivales.tipoentrada: ~1 rows (aproximadamente)
INSERT INTO `tipoentrada` (`tipoEntradaId`, `nombre`, `precio`, `stockMaximo`, `festivalId`) VALUES
	(1, 'General', 30.00, 1000, 1);

-- Volcando datos para la tabla festivales.tipoentradazona: ~1 rows (aproximadamente)
INSERT INTO `tipoentradazona` (`tipoEntradaZonaId`, `tipoEntradaId`, `zonaId`) VALUES
	(1, 1, 1);

-- Volcando datos para la tabla festivales.zona: ~1 rows (aproximadamente)
INSERT INTO `zona` (`zonaId`, `nombreZona`, `capacidad`, `recintoId`) VALUES
	(1, 'General', 1000, 1);

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
