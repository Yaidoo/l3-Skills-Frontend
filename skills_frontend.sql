-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Gegenereerd op: 24 sep 2025 om 12:14
-- Serverversie: 10.4.27-MariaDB
-- PHP-versie: 8.2.0

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `skills_frontend`
--

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `cards`
--

CREATE TABLE `cards` (
  `card_id` int(11) NOT NULL,
  `age_group` varchar(50) NOT NULL,
  `name` varchar(100) NOT NULL,
  `image` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Gegevens worden geëxporteerd voor tabel `cards`
--

INSERT INTO `cards` (`card_id`, `age_group`, `name`, `image`) VALUES
(1, 'child', 'Cat Baby', 'cat_baby.png'),
(2, 'adult', 'Cat Adult', 'cat_adult.png'),
(3, 'adult', 'Cow Adult', 'cow_adult.png'),
(4, 'child', 'Cow Baby', 'cow_baby.png'),
(5, 'adult', 'Dog Adult', 'dog_adult.png'),
(6, 'child', 'Dog Baby', 'dog_baby.png'),
(7, 'adult', 'Duck Adult', 'duck_adult.png'),
(8, 'child', 'Duck Baby', 'duck_baby.png'),
(9, 'adult', 'Elephant Adult', 'elephant_adult.png'),
(10, 'child', 'Elephant Baby', 'elephant_baby.png'),
(11, 'adult', 'Goat Adult', 'goat_adult.png'),
(12, 'child', 'Goat Baby', 'goat_baby.png'),
(13, 'adult', 'Horse Adult', 'horse_adult.png'),
(14, 'child', 'Horse Baby', 'horse_baby.png'),
(15, 'adult', 'Pig Adult', 'pig_adult.png'),
(16, 'child', 'Pig Baby', 'pig_baby.png'),
(17, 'child', 'Seal Baby', 'seal_baby.png'),
(18, 'adult', 'Seal Adult', 'seal_adult.png');

--
-- Indexen voor geëxporteerde tabellen
--

--
-- Indexen voor tabel `cards`
--
ALTER TABLE `cards`
  ADD PRIMARY KEY (`card_id`);

--
-- AUTO_INCREMENT voor geëxporteerde tabellen
--

--
-- AUTO_INCREMENT voor een tabel `cards`
--
ALTER TABLE `cards`
  MODIFY `card_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
