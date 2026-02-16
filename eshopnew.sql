-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               10.2.7-MariaDB - mariadb.org binary distribution
-- Server OS:                    Win64
-- HeidiSQL Version:             12.13.0.7147
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Dumping database structure for eshop
DROP DATABASE IF EXISTS `eshop`;
CREATE DATABASE IF NOT EXISTS `eshop` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_czech_ci */;
USE `eshop`;

-- Dumping structure for table eshop.dodavatel
DROP TABLE IF EXISTS `dodavatel`;
CREATE TABLE IF NOT EXISTS `dodavatel` (
  `ID_dodavatel` int(50) NOT NULL,
  `Nazev_dodavatele` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`ID_dodavatel`),
  UNIQUE KEY `idx_dodavatel_nazev` (`Nazev_dodavatele`),
  UNIQUE KEY `id_dodavatel_nazev` (`Nazev_dodavatele`),
  UNIQUE KEY `ara_id_dodavatel_nazev` (`Nazev_dodavatele`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Dumping data for table eshop.dodavatel: ~5 rows (approximately)
INSERT INTO `dodavatel` (`ID_dodavatel`, `Nazev_dodavatele`) VALUES
	(1, 'Fiko'),
	(2, 'Mapsex'),
	(3, 'Losan'),
	(4, 'Jar'),
	(5, 'Zara');

-- Dumping structure for function eshop.f_celkovy_obrat
DROP FUNCTION IF EXISTS `f_celkovy_obrat`;
DELIMITER //
CREATE FUNCTION `f_celkovy_obrat`() RETURNS decimal(10,2)
    DETERMINISTIC
RETURN (
    SELECT COALESCE(SUM(celkova_cena), 0)
    FROM fakturace
)//
DELIMITER ;

-- Dumping structure for table eshop.fakturace
DROP TABLE IF EXISTS `fakturace`;
CREATE TABLE IF NOT EXISTS `fakturace` (
  `ID_zbozi` int(50) NOT NULL,
  `ID_objednavka` int(50) NOT NULL,
  `pocet_kusu` int(11) DEFAULT NULL,
  `celkova_cena` decimal(10,0) DEFAULT NULL,
  PRIMARY KEY (`ID_objednavka`,`ID_zbozi`),
  KEY `FK_fakturace_zbozi` (`ID_zbozi`),
  CONSTRAINT `FK_fakturace_objednavka` FOREIGN KEY (`ID_objednavka`) REFERENCES `objednavka` (`ID_objednavka`),
  CONSTRAINT `FK_fakturace_zbozi` FOREIGN KEY (`ID_zbozi`) REFERENCES `zbozi` (`ID_zbozi`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Dumping data for table eshop.fakturace: ~88 rows (approximately)
INSERT INTO `fakturace` (`ID_zbozi`, `ID_objednavka`, `pocet_kusu`, `celkova_cena`) VALUES
	(1, 1, 2, 223),
	(2, 1, 1, 829),
	(8, 1, 4, 2395),
	(12, 1, 7, 1077),
	(19, 1, 1, 419),
	(2, 2, 3, 1918),
	(3, 2, 3, 2746),
	(4, 2, 2, 1665),
	(14, 2, 7, 1399),
	(15, 2, 5, 933),
	(18, 2, 2, 2833),
	(20, 2, 1, 532),
	(1, 3, 1, 223),
	(3, 3, 8, 1862),
	(4, 3, 10, 1885),
	(5, 3, 4, 1092),
	(6, 3, 2, 1983),
	(10, 3, 7, 999),
	(2, 4, 1, 829),
	(7, 4, 3, 2597),
	(8, 4, 2, 2653),
	(15, 4, 7, 644),
	(20, 4, 8, 295),
	(3, 5, 1, 915),
	(8, 5, 1, 350),
	(9, 5, 1, 311),
	(10, 5, 5, 1993),
	(14, 5, 5, 675),
	(18, 5, 4, 396),
	(1, 6, 2, 223),
	(4, 6, 1, 2940),
	(12, 6, 1, 294),
	(17, 6, 9, 1876),
	(2, 7, 2, 829),
	(5, 7, 1, 991),
	(13, 7, 3, 1170),
	(14, 7, 3, 2655),
	(3, 8, 2, 915),
	(6, 8, 1, 273),
	(16, 8, 2, 1517),
	(19, 8, 3, 815),
	(4, 9, 2, 833),
	(7, 9, 1, 866),
	(16, 9, 8, 2250),
	(20, 9, 4, 184),
	(5, 10, 2, 991),
	(8, 10, 1, 852),
	(12, 10, 9, 1210),
	(6, 11, 2, 273),
	(9, 11, 1, 311),
	(7, 12, 2, 866),
	(10, 12, 1, 909),
	(6, 13, 5, 1258),
	(8, 13, 2, 852),
	(11, 13, 1, 390),
	(12, 13, 10, 1827),
	(14, 13, 5, 2326),
	(4, 14, 5, 365),
	(6, 14, 8, 2864),
	(9, 14, 2, 311),
	(12, 14, 1, 34),
	(9, 15, 6, 1224),
	(10, 15, 3, 405),
	(13, 15, 1, 756),
	(6, 16, 2, 456),
	(8, 16, 2, 1476),
	(14, 16, 1, 865),
	(2, 17, 3, 187),
	(7, 17, 2, 2609),
	(15, 17, 1, 895),
	(17, 17, 9, 1423),
	(9, 18, 4, 185),
	(15, 18, 2, 1837),
	(16, 18, 1, 514),
	(1, 19, 6, 2904),
	(17, 19, 1, 456),
	(9, 20, 2, 1719),
	(18, 20, 1, 979),
	(1, 21, 2, 223),
	(5, 22, 1, 991),
	(10, 23, 3, 934),
	(12, 24, 2, 67),
	(3, 25, 4, 3661),
	(8, 26, 1, 852),
	(14, 27, 5, 4325),
	(18, 28, 2, 837),
	(20, 29, 1, 532),
	(7, 30, 2, 1731),
	(10, 31, 2, 499);

-- Dumping structure for table eshop.kategorie
DROP TABLE IF EXISTS `kategorie`;
CREATE TABLE IF NOT EXISTS `kategorie` (
  `ID_kategorie` int(50) NOT NULL,
  `typ` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`ID_kategorie`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Dumping data for table eshop.kategorie: ~4 rows (approximately)
INSERT INTO `kategorie` (`ID_kategorie`, `typ`) VALUES
	(1, 'Potraviny'),
	(2, 'Napoje'),
	(3, 'Elektronika'),
	(4, 'Drogerie'),
	(5, 'Obleceni');

-- Dumping structure for procedure eshop.naplnit_slevy
DROP PROCEDURE IF EXISTS `naplnit_slevy`;
DELIMITER //
CREATE PROCEDURE `naplnit_slevy`()
BEGIN
  DECLARE done INT DEFAULT 0;
  DECLARE v_id_zbozi INT;
  DECLARE v_sleva INT;

  DECLARE cur CURSOR FOR
    SELECT ID_zbozi FROM zbozi;

  DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

  OPEN cur;

  slevy_loop: LOOP
    FETCH cur INTO v_id_zbozi;

    IF done = 1 THEN
      LEAVE slevy_loop;
    END IF;

    SET v_sleva = FLOOR(5 + (RAND() * 26));

    INSERT INTO slevy (ID_zbozi, sleva_procent, datum)
    VALUES (v_id_zbozi, v_sleva, NOW());
  END LOOP;

  CLOSE cur;
END//
DELIMITER ;

-- Dumping structure for table eshop.objednavka
DROP TABLE IF EXISTS `objednavka`;
CREATE TABLE IF NOT EXISTS `objednavka` (
  `ID_objednavka` int(11) NOT NULL AUTO_INCREMENT,
  `Datum` datetime DEFAULT NULL,
  `ID_zamestnanec` int(50) DEFAULT NULL,
  `ID_zakaznika` int(50) DEFAULT NULL,
  PRIMARY KEY (`ID_objednavka`),
  KEY `FK_objednavka_zamestnanec` (`ID_zamestnanec`),
  KEY `FK_objednavka_zakaznici` (`ID_zakaznika`),
  CONSTRAINT `FK_objednavka_zakaznici` FOREIGN KEY (`ID_zakaznika`) REFERENCES `zakaznici` (`ID_zakaznika`),
  CONSTRAINT `FK_objednavka_zamestnanec` FOREIGN KEY (`ID_zamestnanec`) REFERENCES `zamestnanec` (`ID_zamestnanec`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=latin1;

-- Dumping data for table eshop.objednavka: ~30 rows (approximately)
INSERT INTO `objednavka` (`ID_objednavka`, `Datum`, `ID_zamestnanec`, `ID_zakaznika`) VALUES
	(1, '2024-04-27 00:00:00', 9, 18),
	(2, '2024-11-11 00:00:00', 1, 11),
	(3, '2024-11-02 00:00:00', 8, 4),
	(4, '2024-09-03 00:00:00', 4, 5),
	(5, '2024-01-02 00:00:00', 4, 6),
	(6, '2024-01-10 00:00:00', 4, 10),
	(7, '2024-11-24 00:00:00', 7, 4),
	(8, '2024-05-13 00:00:00', 6, 9),
	(9, '2024-03-12 00:00:00', 4, 17),
	(10, '2024-06-20 00:00:00', 3, 11),
	(11, '2024-11-18 00:00:00', 3, 18),
	(12, '2024-09-07 00:00:00', 10, 4),
	(13, '2024-02-19 00:00:00', 9, 17),
	(14, '2024-03-14 00:00:00', 7, 14),
	(15, '2024-11-10 00:00:00', 8, 2),
	(16, '2024-12-31 00:00:00', 10, 14),
	(17, '2024-09-16 00:00:00', 8, 4),
	(18, '2024-03-25 00:00:00', 8, 5),
	(19, '2024-03-22 00:00:00', 4, 4),
	(20, '2024-11-21 00:00:00', 2, 20),
	(21, '2024-05-25 00:00:00', 2, 5),
	(22, '2024-05-26 00:00:00', 4, 8),
	(23, '2024-05-27 00:00:00', 1, 13),
	(24, '2024-05-28 00:00:00', 7, 6),
	(25, '2024-05-29 00:00:00', 3, 12),
	(26, '2024-05-30 00:00:00', 5, 1),
	(27, '2024-06-01 00:00:00', 6, 20),
	(28, '2024-06-02 00:00:00', 8, 3),
	(29, '2024-06-03 00:00:00', 10, 10),
	(30, '2024-06-04 00:00:00', 9, 14),
	(31, '2026-01-10 03:08:46', 5, 1);

-- Dumping structure for table eshop.pozice_zam
DROP TABLE IF EXISTS `pozice_zam`;
CREATE TABLE IF NOT EXISTS `pozice_zam` (
  `ID_pozice` int(50) NOT NULL,
  `nazev_pozice` varchar(255) COLLATE utf8mb4_czech_ci DEFAULT NULL,
  `plat` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`ID_pozice`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_czech_ci;

-- Dumping data for table eshop.pozice_zam: ~2 rows (approximately)
INSERT INTO `pozice_zam` (`ID_pozice`, `nazev_pozice`, `plat`) VALUES
	(1, 'Prodavac', 25000.00),
	(2, 'Manazer', 40000.00),
	(3, 'Skladnik', 28000.00);

-- Dumping structure for table eshop.slevy
DROP TABLE IF EXISTS `slevy`;
CREATE TABLE IF NOT EXISTS `slevy` (
  `ID_sleva` int(11) NOT NULL AUTO_INCREMENT,
  `ID_zbozi` int(11) DEFAULT NULL,
  `sleva_procent` int(11) DEFAULT NULL,
  `datum` datetime DEFAULT NULL,
  PRIMARY KEY (`ID_sleva`),
  KEY `ID_zbozi` (`ID_zbozi`),
  CONSTRAINT `slevy_ibfk_1` FOREIGN KEY (`ID_zbozi`) REFERENCES `zbozi` (`ID_zbozi`)
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_czech_ci;

-- Dumping data for table eshop.slevy: ~100 rows (approximately)
INSERT INTO `slevy` (`ID_sleva`, `ID_zbozi`, `sleva_procent`, `datum`) VALUES
	(1, 1, 24, '2026-01-11 22:34:37'),
	(2, 2, 5, '2026-01-11 22:34:37'),
	(3, 3, 26, '2026-01-11 22:34:37'),
	(4, 4, 7, '2026-01-11 22:34:37'),
	(5, 21, 6, '2026-01-11 22:34:37'),
	(6, 22, 28, '2026-01-11 22:34:37'),
	(7, 23, 14, '2026-01-11 22:34:37'),
	(8, 24, 6, '2026-01-11 22:34:37'),
	(9, 25, 11, '2026-01-11 22:34:38'),
	(10, 26, 6, '2026-01-11 22:34:38'),
	(11, 5, 21, '2026-01-11 22:34:38'),
	(12, 6, 29, '2026-01-11 22:34:38'),
	(13, 7, 24, '2026-01-11 22:34:38'),
	(14, 8, 28, '2026-01-11 22:34:38'),
	(15, 27, 12, '2026-01-11 22:34:38'),
	(16, 28, 24, '2026-01-11 22:34:38'),
	(17, 29, 27, '2026-01-11 22:34:38'),
	(18, 30, 9, '2026-01-11 22:34:38'),
	(19, 31, 9, '2026-01-11 22:34:38'),
	(20, 32, 15, '2026-01-11 22:34:38'),
	(21, 9, 15, '2026-01-11 22:34:38'),
	(22, 10, 26, '2026-01-11 22:34:38'),
	(23, 11, 5, '2026-01-11 22:34:38'),
	(24, 12, 18, '2026-01-11 22:34:38'),
	(25, 33, 21, '2026-01-11 22:34:38'),
	(26, 34, 20, '2026-01-11 22:34:38'),
	(27, 35, 8, '2026-01-11 22:34:38'),
	(28, 36, 25, '2026-01-11 22:34:38'),
	(29, 37, 18, '2026-01-11 22:34:38'),
	(30, 38, 13, '2026-01-11 22:34:38'),
	(31, 13, 5, '2026-01-11 22:34:38'),
	(32, 14, 6, '2026-01-11 22:34:38'),
	(33, 15, 13, '2026-01-11 22:34:38'),
	(34, 16, 18, '2026-01-11 22:34:38'),
	(35, 39, 17, '2026-01-11 22:34:38'),
	(36, 40, 29, '2026-01-11 22:34:38'),
	(37, 41, 13, '2026-01-11 22:34:38'),
	(38, 42, 23, '2026-01-11 22:34:38'),
	(39, 43, 20, '2026-01-11 22:34:38'),
	(40, 44, 27, '2026-01-11 22:34:38'),
	(41, 17, 17, '2026-01-11 22:34:38'),
	(42, 18, 28, '2026-01-11 22:34:38'),
	(43, 19, 30, '2026-01-11 22:34:38'),
	(44, 20, 11, '2026-01-11 22:34:38'),
	(45, 45, 14, '2026-01-11 22:34:38'),
	(46, 46, 5, '2026-01-11 22:34:38'),
	(47, 47, 5, '2026-01-11 22:34:38'),
	(48, 48, 7, '2026-01-11 22:34:38'),
	(49, 49, 15, '2026-01-11 22:34:38'),
	(50, 50, 21, '2026-01-11 22:34:38'),
	(51, 1, 11, '2026-01-12 15:30:23'),
	(52, 2, 20, '2026-01-12 15:30:23'),
	(53, 3, 10, '2026-01-12 15:30:23'),
	(54, 4, 11, '2026-01-12 15:30:23'),
	(55, 21, 22, '2026-01-12 15:30:23'),
	(56, 22, 20, '2026-01-12 15:30:23'),
	(57, 23, 5, '2026-01-12 15:30:23'),
	(58, 24, 10, '2026-01-12 15:30:23'),
	(59, 25, 6, '2026-01-12 15:30:23'),
	(60, 26, 20, '2026-01-12 15:30:23'),
	(61, 5, 25, '2026-01-12 15:30:23'),
	(62, 6, 10, '2026-01-12 15:30:23'),
	(63, 7, 21, '2026-01-12 15:30:23'),
	(64, 8, 19, '2026-01-12 15:30:23'),
	(65, 27, 29, '2026-01-12 15:30:23'),
	(66, 28, 29, '2026-01-12 15:30:23'),
	(67, 29, 29, '2026-01-12 15:30:23'),
	(68, 30, 29, '2026-01-12 15:30:23'),
	(69, 31, 25, '2026-01-12 15:30:23'),
	(70, 32, 6, '2026-01-12 15:30:23'),
	(71, 9, 6, '2026-01-12 15:30:23'),
	(72, 10, 30, '2026-01-12 15:30:23'),
	(73, 11, 26, '2026-01-12 15:30:23'),
	(74, 12, 10, '2026-01-12 15:30:23'),
	(75, 33, 20, '2026-01-12 15:30:23'),
	(76, 34, 11, '2026-01-12 15:30:23'),
	(77, 35, 16, '2026-01-12 15:30:23'),
	(78, 36, 19, '2026-01-12 15:30:23'),
	(79, 37, 18, '2026-01-12 15:30:23'),
	(80, 38, 25, '2026-01-12 15:30:23'),
	(81, 13, 17, '2026-01-12 15:30:23'),
	(82, 14, 30, '2026-01-12 15:30:23'),
	(83, 15, 17, '2026-01-12 15:30:23'),
	(84, 16, 16, '2026-01-12 15:30:23'),
	(85, 39, 24, '2026-01-12 15:30:23'),
	(86, 40, 16, '2026-01-12 15:30:23'),
	(87, 41, 29, '2026-01-12 15:30:23'),
	(88, 42, 17, '2026-01-12 15:30:23'),
	(89, 43, 16, '2026-01-12 15:30:23'),
	(90, 44, 27, '2026-01-12 15:30:23'),
	(91, 17, 28, '2026-01-12 15:30:23'),
	(92, 18, 6, '2026-01-12 15:30:23'),
	(93, 19, 16, '2026-01-12 15:30:23'),
	(94, 20, 7, '2026-01-12 15:30:23'),
	(95, 45, 9, '2026-01-12 15:30:23'),
	(96, 46, 19, '2026-01-12 15:30:23'),
	(97, 47, 12, '2026-01-12 15:30:23'),
	(98, 48, 24, '2026-01-12 15:30:23'),
	(99, 49, 28, '2026-01-12 15:30:23'),
	(100, 50, 9, '2026-01-12 15:30:23');

-- Dumping structure for procedure eshop.test_proc
DROP PROCEDURE IF EXISTS `test_proc`;
DELIMITER //
CREATE PROCEDURE `test_proc`()
BEGIN
  SELECT 1;
END//
DELIMITER ;

-- Dumping structure for view eshop.v_objednavky
DROP VIEW IF EXISTS `v_objednavky`;
-- Creating temporary table to overcome VIEW dependency errors
CREATE TABLE `v_objednavky` (
	`ID_objednavka` INT(11) NOT NULL,
	`Datum` DATETIME NULL,
	`zakaznik` VARCHAR(1) NULL COLLATE 'latin1_swedish_ci',
	`celkova_cena` DECIMAL(32,0) NULL
);

-- Dumping structure for view eshop.v_prehled_objednavek
DROP VIEW IF EXISTS `v_prehled_objednavek`;
-- Creating temporary table to overcome VIEW dependency errors
CREATE TABLE `v_prehled_objednavek` (
	`ID_objednavka` INT(11) NOT NULL,
	`Datum` DATETIME NULL,
	`zakaznik` VARCHAR(1) NULL COLLATE 'latin1_swedish_ci',
	`zamestnanec` VARCHAR(1) NULL COLLATE 'latin1_swedish_ci',
	`celkova_cena` DECIMAL(32,0) NULL
);

-- Dumping structure for table eshop.zakaznici
DROP TABLE IF EXISTS `zakaznici`;
CREATE TABLE IF NOT EXISTS `zakaznici` (
  `ID_zakaznika` int(50) NOT NULL,
  `jmeno_zakaznika` varchar(255) DEFAULT NULL,
  `prijmeni_zakaznika` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`ID_zakaznika`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Dumping data for table eshop.zakaznici: ~20 rows (approximately)
INSERT INTO `zakaznici` (`ID_zakaznika`, `jmeno_zakaznika`, `prijmeni_zakaznika`) VALUES
	(1, 'Jan', 'Novak'),
	(2, 'Petr', 'Svoboda'),
	(3, 'Martin', 'Novotny'),
	(4, 'Jakub', 'Dvorak'),
	(5, 'Tomas', 'Cerny'),
	(6, 'Lukas', 'Prochazka'),
	(7, 'Michal', 'Kucera'),
	(8, 'David', 'Vesely'),
	(9, 'Roman', 'Horak'),
	(10, 'Ondrej', 'Nemec'),
	(11, 'Tereza', 'Marek'),
	(12, 'Lucie', 'Pospisilova'),
	(13, 'Anna', 'Hajek'),
	(14, 'Eliska', 'Jelinek'),
	(15, 'Kristyna', 'Kral'),
	(16, 'Adela', 'Ruzicka'),
	(17, 'Karolina', 'Benes'),
	(18, 'Barbora', 'Fiala'),
	(19, 'Veronika', 'Sedlacek'),
	(20, 'Nikola', 'Simackova');

-- Dumping structure for table eshop.zamestnanec
DROP TABLE IF EXISTS `zamestnanec`;
CREATE TABLE IF NOT EXISTS `zamestnanec` (
  `ID_zamestnanec` int(50) NOT NULL,
  `jmeno` varchar(255) DEFAULT NULL,
  `prijmeni` varchar(255) DEFAULT NULL,
  `ID_pozice` int(50) DEFAULT NULL,
  `ID_nadrizeny` int(11) DEFAULT NULL,
  PRIMARY KEY (`ID_zamestnanec`),
  KEY `ID_pozice` (`ID_pozice`),
  KEY `fk_zamestnanec_nadrizeny` (`ID_nadrizeny`),
  CONSTRAINT `fk_zamestnanec_nadrizeny` FOREIGN KEY (`ID_nadrizeny`) REFERENCES `zamestnanec` (`ID_zamestnanec`),
  CONSTRAINT `zamestnanec_ibfk_1` FOREIGN KEY (`ID_pozice`) REFERENCES `pozice_zam` (`ID_pozice`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Dumping data for table eshop.zamestnanec: ~10 rows (approximately)
INSERT INTO `zamestnanec` (`ID_zamestnanec`, `jmeno`, `prijmeni`, `ID_pozice`, `ID_nadrizeny`) VALUES
	(1, 'Filip', 'Blaha', 2, 5),
	(2, 'Radek', 'Vlach', 3, 5),
	(3, 'Marek', 'Urban', 3, 5),
	(4, 'Karel', 'Simek', 3, 5),
	(5, 'Stanislav', 'Kolar', 1, NULL),
	(6, 'Dominik', 'Barta', 3, 5),
	(7, 'Jiri', 'Vanek', 2, 9),
	(8, 'Matej', 'Kopecky', 3, 9),
	(9, 'Patrik', 'Stepanek', 1, NULL),
	(10, 'Simona', 'Holub', 2, 9);

-- Dumping structure for table eshop.zbozi
DROP TABLE IF EXISTS `zbozi`;
CREATE TABLE IF NOT EXISTS `zbozi` (
  `ID_zbozi` int(50) NOT NULL,
  `nazev` varchar(255) DEFAULT NULL,
  `popis` varchar(255) DEFAULT NULL,
  `cena` decimal(10,0) DEFAULT NULL,
  `mnozstvi_skladem` int(50) DEFAULT NULL,
  `ID_kategorie` int(50) DEFAULT NULL,
  `ID_dodavatel` int(50) DEFAULT NULL,
  PRIMARY KEY (`ID_zbozi`),
  KEY `FK_zbozi_kategorie` (`ID_kategorie`),
  KEY `FK_zbozi_dodavatel` (`ID_dodavatel`),
  FULLTEXT KEY `ara_zbozi_nazev_popis` (`nazev`,`popis`),
  FULLTEXT KEY `zbozi_nazev_popis` (`nazev`,`popis`),
  CONSTRAINT `FK_zbozi_dodavatel` FOREIGN KEY (`ID_dodavatel`) REFERENCES `dodavatel` (`ID_dodavatel`),
  CONSTRAINT `FK_zbozi_kategorie` FOREIGN KEY (`ID_kategorie`) REFERENCES `kategorie` (`ID_kategorie`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Dumping data for table eshop.zbozi: ~50 rows (approximately)
INSERT INTO `zbozi` (`ID_zbozi`, `nazev`, `popis`, `cena`, `mnozstvi_skladem`, `ID_kategorie`, `ID_dodavatel`) VALUES
	(1, 'Chleb', 'Cerstve upeceny psenicny chleb', 111, 4, 1, 1),
	(2, 'Testoviny', 'Kvalitni semolinove testoviny', 829, 3, 1, 1),
	(3, 'Ryze', 'Dlouhozrnna bila ryze', 915, 5, 1, 1),
	(4, 'Maslo', 'Tradicni ceske maslo', 833, 1, 1, 1),
	(5, 'Mineralka', 'Perliva mineralni voda', 991, 5, 2, 2),
	(6, 'Dzus pomeranc', '100% pomerancovy dzus', 273, 4, 2, 2),
	(7, 'Kava', 'Mleta prazena kava', 866, 1, 2, 2),
	(8, 'Cola', 'Slazeny syceny napoj', 852, 1, 2, 2),
	(9, 'Sluchatka', 'Bezdratova sluchatka s mikrofonem', 311, 2, 3, 3),
	(10, 'USB disk', 'Flash disk 64GB', 909, 2, 3, 3),
	(11, 'Notebook', 'Ultrabook 14\'\' SSD', 390, 3, 3, 3),
	(12, 'Monitor', 'LED monitor 24 palcu', 34, 4, 3, 3),
	(13, 'Sampon', 'Sampon proti lupum', 756, 1, 4, 4),
	(14, 'Zubni pasta', 'Belici pasta s fluorem', 865, 2, 4, 4),
	(15, 'Mydlo', 'Tekute antibakterialni mydlo', 895, 1, 4, 4),
	(16, 'Deodorant', 'Kulickovy deodorant bez alkoholu', 514, 3, 4, 4),
	(17, 'Tricko', 'Bavlnene panske tricko', 456, 1, 5, 5),
	(18, 'Mikina', 'Zateplena mikina s kapuci', 979, 2, 5, 5),
	(19, 'Bunda', 'Perova zimni bunda', 419, 5, 5, 5),
	(20, 'Boty', 'Kozene kotnikove boty', 532, 5, 5, 5),
	(21, 'Susene ovoce', 'Mix susenych plodu bez konzervantu', 155, 4, 1, 1),
	(22, 'Krabice cerealii', 'Cokoladove kulicky 500 g', 90, 6, 1, 2),
	(23, 'Psenicna mouka', 'Hladka mouka 1 kg', 32, 10, 1, 3),
	(24, 'Vajicka', 'Bio vajicka M - 10 ks', 69, 3, 1, 1),
	(25, 'Cokoladovy krem', 'Kremova pomazanka s orechy', 118, 7, 1, 4),
	(26, 'Polevka instantni', 'Kuraci polevka s nudlemi', 22, 8, 1, 5),
	(27, 'Energeticky napoj', 'Napoj s kofeinem a taurinem', 45, 10, 2, 2),
	(28, 'Jablkovy dzus', '100 procent jablkovy dzus bez cukru', 52, 5, 2, 3),
	(29, 'Perliva voda', 'Ochucena mineralni voda s citronem', 25, 12, 2, 1),
	(30, 'Zeleny caj', 'Cajovy napoj v PET lahvi', 39, 6, 2, 4),
	(31, 'Ledova kava', 'Kava s mlecnou prichuti', 50, 9, 2, 5),
	(32, 'Smoothie banan-jahoda', 'Chladeny ovocny napoj', 59, 3, 2, 2),
	(33, 'Bezdratova mys', 'Opticka mys 2.4GHz', 369, 5, 3, 3),
	(34, 'USB adapter', 'Napajeci adapter do auta', 120, 15, 3, 2),
	(35, 'Bluetooth reproduktor', 'Prenosny reproduktor s LED', 749, 4, 3, 5),
	(36, 'HDMI kabel', 'HDMI kabel 2 m', 90, 10, 3, 4),
	(37, 'Powerbanka 10000mAh', 'Nabijecka pro mobilni zarizeni', 455, 8, 3, 1),
	(38, 'USB-C nabijecka', 'Rychlonabijecka 30W', 300, 7, 3, 3),
	(39, 'Sampon na vlasy', 'Vyrovnavaci sampon pro kazdodenne myti', 119, 6, 4, 4),
	(40, 'Sprchovy gel', 'Mentolovy sprchovy gel pro muze', 89, 9, 4, 2),
	(41, 'Deodorant roll-on', 'Neutralni deodorant pro citlivou pokozku', 116, 5, 4, 1),
	(42, 'Tekute mydlo', 'Antibakterialni mydlo s aloe', 65, 10, 4, 3),
	(43, 'Pasta na zuby', 'Fluoridova pasta pro beleni', 99, 4, 4, 5),
	(44, 'Kapesnicky', 'Papirky v kapesnim baleni', 32, 20, 4, 1),
	(45, 'Tricko panske', 'Bavlnene tricko L, cerne', 199, 3, 5, 5),
	(46, 'Mikina damska', 'Mikina s kapuci, ruzova', 399, 2, 5, 4),
	(47, 'Kalhoty sportovni', 'Teplaky XL, sede', 299, 7, 5, 2),
	(48, 'Kosile', 'Kostkovana kosile M', 349, 6, 5, 1),
	(49, 'Bunda zimni', 'Zimni bunda s kapuci', 799, 4, 5, 3),
	(50, 'Ponozky', '3 pary bavlnenych ponozek', 70, 12, 5, 5);

-- Dumping structure for trigger eshop.trg_snizeni_skladu
DROP TRIGGER IF EXISTS `trg_snizeni_skladu`;
SET @OLDTMP_SQL_MODE=@@SQL_MODE, SQL_MODE='STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION';
DELIMITER //
CREATE TRIGGER trg_snizeni_skladu
AFTER INSERT ON fakturace
FOR EACH ROW
UPDATE zbozi
SET mnozstvi_skladem = mnozstvi_skladem - NEW.pocet_kusu
WHERE ID_zbozi = NEW.ID_zbozi//
DELIMITER ;
SET SQL_MODE=@OLDTMP_SQL_MODE;

-- Removing temporary table and create final VIEW structure
DROP TABLE IF EXISTS `v_objednavky`;
CREATE ALGORITHM=UNDEFINED SQL SECURITY DEFINER VIEW `v_objednavky` AS SELECT objednavka.ID_objednavka, objednavka.Datum,
CONCAT(zakaznici.jmeno_zakaznika, ' ', zakaznici.prijmeni_zakaznika) AS zakaznik,
SUM(fakturace.celkova_cena) AS celkova_cena
FROM objednavka
JOIN zakaznici ON zakaznici.ID_zakaznika = objednavka.ID_zakaznika
JOIN fakturace ON fakturace.ID_objednavka = objednavka.ID_objednavka
GROUP BY objednavka.ID_objednavka, objednavka.Datum, zakaznik
HAVING SUM(fakturace.celkova_cena) > 1000 
;

-- Removing temporary table and create final VIEW structure
DROP TABLE IF EXISTS `v_prehled_objednavek`;
CREATE ALGORITHM=UNDEFINED SQL SECURITY DEFINER VIEW `v_prehled_objednavek` AS SELECT 
    o.ID_objednavka,
    o.Datum,
    CONCAT(z.jmeno_zakaznika, ' ', z.prijmeni_zakaznika) AS zakaznik,
    CONCAT(za.jmeno, ' ', za.prijmeni) AS zamestnanec,
    SUM(f.celkova_cena) AS celkova_cena
FROM objednavka o
JOIN zakaznici z   ON o.ID_zakaznika   = z.ID_zakaznika
JOIN zamestnanec za ON o.ID_zamestnanec = za.ID_zamestnanec
JOIN fakturace f   ON f.ID_objednavka  = o.ID_objednavka
GROUP BY 
    o.ID_objednavka,
    o.Datum,
    zakaznik,
    zamestnanec 
;

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
