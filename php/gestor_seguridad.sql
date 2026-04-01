-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Mar 30, 2026 at 11:02 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `gestor_seguridad`
--

-- --------------------------------------------------------

--
-- Table structure for table `contrasena`
--

CREATE TABLE `contrasena` (
  `id` int(11) NOT NULL,
  `valor` varchar(255) NOT NULL,
  `fecha_ingreso` date NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `contrasena`
--

INSERT INTO `contrasena` (`id`, `valor`, `fecha_ingreso`) VALUES
(1, 'abwhdbah', '2026-03-28'),
(2, '941a2d2e2134beee4d18d2fbd72920be5748b755', '2026-03-28'),
(3, '941a2d2e2134beee4d18d2fbd72920be5748b755', '2026-03-28'),
(4, 'f3c4082dec85caf714fd07948a923885a2f8598a', '2026-03-29'),
(5, 'f3c4082dec85caf714fd07948a923885a2f8598a', '2026-03-29'),
(6, 'ce953c61b2dab014eed5bed6932f1a86853cbcb6', '2026-03-29'),
(7, 'ce953c61b2dab014eed5bed6932f1a86853cbcb6', '2026-03-29'),
(8, '7cfa1347c8436b9509e657585d87fc37f8e609ef', '2026-03-29'),
(9, '7cfa1347c8436b9509e657585d87fc37f8e609ef', '2026-03-29'),
(10, '7cfa1347c8436b9509e657585d87fc37f8e609ef', '2026-03-29');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `contrasena`
--
ALTER TABLE `contrasena`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `contrasena`
--
ALTER TABLE `contrasena`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
