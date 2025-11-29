-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Nov 29, 2025 at 03:54 PM
-- Server version: 8.0.30
-- PHP Version: 8.2.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `api_simara`
--

-- --------------------------------------------------------

--
-- Table structure for table `jadwal_suscatin`
--

CREATE TABLE `jadwal_suscatin` (
  `id` int NOT NULL,
  `hari` enum('Senin','Kamis') DEFAULT NULL,
  `sesi` enum('09:00 - 11:00','13:00 - 16:00') DEFAULT NULL,
  `konsultan` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `jadwal_suscatin`
--

INSERT INTO `jadwal_suscatin` (`id`, `hari`, `sesi`, `konsultan`) VALUES
(1, 'Senin', '09:00 - 11:00', 'H. Hamid Dulmajid,SH'),
(2, 'Senin', '13:00 - 16:00', 'H. Eman Sulaeman,S.Ag'),
(3, 'Kamis', '09:00 - 11:00', 'H. Eman Sulaeman,S.Ag'),
(4, 'Kamis', '13:00 - 16:00', 'H. Hamid Dulmajid,SH');

-- --------------------------------------------------------

--
-- Table structure for table `konsultan`
--

CREATE TABLE `konsultan` (
  `id` int NOT NULL,
  `name` varchar(100) NOT NULL,
  `title` varchar(50) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `konsultan`
--

INSERT INTO `konsultan` (`id`, `name`, `title`, `created_at`) VALUES
(1, 'H. Hamid Dulmajid', 'SH', '2025-04-13 01:42:52'),
(2, 'H. Eman Sulaeman', 'S.Ag', '2025-04-13 01:42:52');

-- --------------------------------------------------------

--
-- Table structure for table `pemesanan_suscatin`
--

CREATE TABLE `pemesanan_suscatin` (
  `id` int NOT NULL,
  `user_id` int DEFAULT NULL,
  `jadwal_id` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `suscatin_sessions`
--

CREATE TABLE `suscatin_sessions` (
  `id` int NOT NULL,
  `konsultan_id` int NOT NULL,
  `session_date` date NOT NULL,
  `session_time` varchar(50) NOT NULL,
  `max_participants` int NOT NULL DEFAULT '10',
  `current_participants` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `nohp` varchar(15) DEFAULT NULL,
  `domisili` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `nohp`, `domisili`, `password`, `created_at`) VALUES
(4, 'akiw', 'abi@gmail.com', '083870631247', 'klari', '$2y$10$CwyMsQRJ.H0ozGdq.RWF2.SowwEP/WZYtDz4jzsstilmUT8Q.hZrS', '2025-04-18 02:28:38'),
(5, 'jati', 'jati@gmail.com', '083870631248', 'pancawati', '$2y$10$fvpQUZhlX.o/s9skwrRkx.7ce9trPYLs/SQpjmxq9yR1jdDkG3TRe', '2025-04-25 08:39:07'),
(6, 'abi', 'abi0@gmail.com', '083870631240', 'klari', '$2y$10$A1tP1xNs9BVPq.843s454uiUFXi8Q2WoqPArZG4YLCgVGL3JkAbpO', '2025-04-30 04:32:56');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `jadwal_suscatin`
--
ALTER TABLE `jadwal_suscatin`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `konsultan`
--
ALTER TABLE `konsultan`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pemesanan_suscatin`
--
ALTER TABLE `pemesanan_suscatin`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `jadwal_id` (`jadwal_id`);

--
-- Indexes for table `suscatin_sessions`
--
ALTER TABLE `suscatin_sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `konsultan_id` (`konsultan_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `gmail` (`email`),
  ADD UNIQUE KEY `nohp` (`nohp`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `jadwal_suscatin`
--
ALTER TABLE `jadwal_suscatin`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `konsultan`
--
ALTER TABLE `konsultan`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `pemesanan_suscatin`
--
ALTER TABLE `pemesanan_suscatin`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `suscatin_sessions`
--
ALTER TABLE `suscatin_sessions`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `pemesanan_suscatin`
--
ALTER TABLE `pemesanan_suscatin`
  ADD CONSTRAINT `pemesanan_suscatin_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `pemesanan_suscatin_ibfk_2` FOREIGN KEY (`jadwal_id`) REFERENCES `jadwal_suscatin` (`id`);

--
-- Constraints for table `suscatin_sessions`
--
ALTER TABLE `suscatin_sessions`
  ADD CONSTRAINT `suscatin_sessions_ibfk_1` FOREIGN KEY (`konsultan_id`) REFERENCES `konsultan` (`id`) ON DELETE RESTRICT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
