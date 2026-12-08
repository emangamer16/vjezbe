-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Dec 08, 2026 at 05:40 PM
-- Server version: 9.1.0
-- PHP Version: 8.3.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `studentska_platforma`
--

-- --------------------------------------------------------

--
-- Table structure for table `blog_clanci`
--

DROP TABLE IF EXISTS `blog_clanci`;
CREATE TABLE IF NOT EXISTS `blog_clanci` (
  `id_clanka` int NOT NULL AUTO_INCREMENT,
  `autor_id` int NOT NULL,
  `kategorija_id` int NOT NULL,
  `naslov` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `uvodni_tekst` text COLLATE utf8mb4_unicode_ci,
  `sadrzaj` text COLLATE utf8mb4_unicode_ci,
  `slika_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `datum_objave` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_clanka`),
  UNIQUE KEY `slug` (`slug`),
  KEY `fk_blog_autor` (`autor_id`),
  KEY `fk_blog_kategorija` (`kategorija_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `kategorije_bloga`
--

DROP TABLE IF EXISTS `kategorije_bloga`;
CREATE TABLE IF NOT EXISTS `kategorije_bloga` (
  `id_kategorije` int NOT NULL AUTO_INCREMENT,
  `naziv` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id_kategorije`),
  UNIQUE KEY `slug` (`slug`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `korisnici`
--

DROP TABLE IF EXISTS `korisnici`;
CREATE TABLE IF NOT EXISTS `korisnici` (
  `korisnicki_broj` int NOT NULL AUTO_INCREMENT,
  `korisnicko_ime` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `lozinka_hash` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fakultet` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `uloga` enum('admin','student') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'student',
  `datum_kreiranja` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`korisnicki_broj`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `lokacije`
--

DROP TABLE IF EXISTS `lokacije`;
CREATE TABLE IF NOT EXISTS `lokacije` (
  `id_lokacije` int NOT NULL AUTO_INCREMENT,
  `naziv` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tip` enum('kafić','pub','klub','bašta') COLLATE utf8mb4_unicode_ci NOT NULL,
  `adresa` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `naselje` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `opis` text COLLATE utf8mb4_unicode_ci,
  `ocjena` decimal(2,1) DEFAULT NULL,
  `ima_wifi` tinyint(1) DEFAULT '0',
  `ima_uticnice` tinyint(1) DEFAULT '0',
  `studentski_popust` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `radno_vrijeme` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `google_maps_link` text COLLATE utf8mb4_unicode_ci,
  `datum_kreiranja` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_lokacije`),
  UNIQUE KEY `naziv` (`naziv`),
  UNIQUE KEY `slug` (`slug`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `recenzije`
--

DROP TABLE IF EXISTS `recenzije`;
CREATE TABLE IF NOT EXISTS `recenzije` (
  `id_recenzije` int NOT NULL AUTO_INCREMENT,
  `lokacija_id` int NOT NULL,
  `korisnik_id` int NOT NULL,
  `ocjena` tinyint NOT NULL,
  `komentar` text COLLATE utf8mb4_unicode_ci,
  `datum_kreiranja` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_recenzije`),
  KEY `fk_recenzije_lokacija` (`lokacija_id`),
  KEY `fk_recenzije_korisnik` (`korisnik_id`)
) ;

-- --------------------------------------------------------

--
-- Table structure for table `slike_smjestaja`
--

DROP TABLE IF EXISTS `slike_smjestaja`;
CREATE TABLE IF NOT EXISTS `slike_smjestaja` (
  `id_slike` int NOT NULL AUTO_INCREMENT,
  `smjestaj_id` int NOT NULL,
  `slika_url` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `je_glavna` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`id_slike`),
  KEY `fk_slike_smjestaja` (`smjestaj_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `smjestaj`
--

DROP TABLE IF EXISTS `smjestaj`;
CREATE TABLE IF NOT EXISTS `smjestaj` (
  `id_smjestaja` int NOT NULL AUTO_INCREMENT,
  `korisnik_id` int NOT NULL,
  `naslov` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tip` enum('stan','soba','dom') COLLATE utf8mb4_unicode_ci NOT NULL,
  `cijena_bam` decimal(7,2) NOT NULL,
  `adresa` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `naselje` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `opis` text COLLATE utf8mb4_unicode_ci,
  `je_zauzet` tinyint(1) DEFAULT '0',
  `zauzet_od` timestamp NULL DEFAULT NULL,
  `kontakt_telefon` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `datum_objave` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_smjestaja`),
  KEY `fk_smjestaj_korisnik` (`korisnik_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `stavke_menija`
--

DROP TABLE IF EXISTS `stavke_menija`;
CREATE TABLE IF NOT EXISTS `stavke_menija` (
  `id_stavke` int NOT NULL AUTO_INCREMENT,
  `lokacija_id` int NOT NULL,
  `naziv_artikla` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cijena_bam` decimal(5,2) NOT NULL,
  `je_izdvojeno` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`id_stavke`),
  KEY `fk_stavke_lokacija` (`lokacija_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `blog_clanci`
--
ALTER TABLE `blog_clanci`
  ADD CONSTRAINT `fk_blog_autor` FOREIGN KEY (`autor_id`) REFERENCES `korisnici` (`korisnicki_broj`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_blog_kategorija` FOREIGN KEY (`kategorija_id`) REFERENCES `kategorije_bloga` (`id_kategorije`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `recenzije`
--
ALTER TABLE `recenzije`
  ADD CONSTRAINT `fk_recenzije_korisnik` FOREIGN KEY (`korisnik_id`) REFERENCES `korisnici` (`korisnicki_broj`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_recenzije_lokacija` FOREIGN KEY (`lokacija_id`) REFERENCES `lokacije` (`id_lokacije`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `slike_smjestaja`
--
ALTER TABLE `slike_smjestaja`
  ADD CONSTRAINT `fk_slike_smjestaja` FOREIGN KEY (`smjestaj_id`) REFERENCES `smjestaj` (`id_smjestaja`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `smjestaj`
--
ALTER TABLE `smjestaj`
  ADD CONSTRAINT `fk_smjestaj_korisnik` FOREIGN KEY (`korisnik_id`) REFERENCES `korisnici` (`korisnicki_broj`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `stavke_menija`
--
ALTER TABLE `stavke_menija`
  ADD CONSTRAINT `fk_stavke_lokacija` FOREIGN KEY (`lokacija_id`) REFERENCES `lokacije` (`id_lokacije`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
