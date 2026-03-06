-- phpMyAdmin SQL Dump
-- version 4.7.4
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 06, 2026 at 08:51 AM
-- Server version: 10.1.30-MariaDB
-- PHP Version: 7.2.1

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `system game`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `username`, `password`, `created_at`) VALUES
(1, 'ADMIN', 'ICT', '2026-03-04 03:03:52'),
(2, 'ADMIN', '123', '2026-03-04 03:31:48');

-- --------------------------------------------------------

--
-- Table structure for table `leaderboard_iqgame`
--

CREATE TABLE `leaderboard_iqgame` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `username` varchar(255) NOT NULL,
  `user_id_number` varchar(50) NOT NULL,
  `time_recorded` varchar(50) NOT NULL,
  `level_reached` int(11) DEFAULT NULL,
  `time_seconds` decimal(10,2) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `leaderboard_maze`
--

CREATE TABLE `leaderboard_maze` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `username` varchar(255) NOT NULL,
  `user_id_number` varchar(50) NOT NULL,
  `time_recorded` varchar(50) NOT NULL,
  `level_reached` int(11) DEFAULT NULL,
  `time_seconds` decimal(10,2) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `leaderboard_maze`
--

INSERT INTO `leaderboard_maze` (`id`, `user_id`, `username`, `user_id_number`, `time_recorded`, `level_reached`, `time_seconds`, `created_at`) VALUES
(1, 2, 'mike', '', '1.17s', NULL, '1.17', '2026-03-06 04:49:37'),
(2, 2, 'mike', '', '17.00s', NULL, '17.00', '2026-03-06 04:50:19'),
(3, 2, 'mike', '2', '39.59s', NULL, '39.59', '2026-03-06 04:55:16');

-- --------------------------------------------------------

--
-- Table structure for table `leaderboard_platform`
--

CREATE TABLE `leaderboard_platform` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `username` varchar(255) NOT NULL,
  `user_id_number` varchar(50) NOT NULL,
  `time_recorded` varchar(50) NOT NULL,
  `level_reached` int(11) DEFAULT NULL,
  `time_seconds` decimal(10,2) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `leaderboard_platform`
--

INSERT INTO `leaderboard_platform` (`id`, `user_id`, `username`, `user_id_number`, `time_recorded`, `level_reached`, `time_seconds`, `created_at`) VALUES
(1, 1, 'Rickban', '', '28.10s', 2, '28.10', '2026-03-06 04:38:23'),
(2, 1, 'Rickban', '1', '28.10s', 2, '28.10', '2026-03-06 07:23:45'),
(3, 1, 'Rickban', '1', '9.45s', 1, '9.45', '2026-03-06 07:24:09');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(100) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `password`, `created_at`) VALUES
(1, 'Rickban', 'rickban@gmail.com', '$2y$10$Y9l9hCTZl7M/LwNw1gJsYO7eCMJv27q0CuU6z54GF4mTeTjr1TdMe', '2026-03-04 02:46:58'),
(2, 'mike', 'michael@gmail.com', '$2y$10$QANV8A3.F0vk9lqI9SkXNezHKxgl913bKawyGhpY6xglSrdx4x/UO', '2026-03-04 02:49:32'),
(3, 'as', 'sad@gmail.com', '$2y$10$D4QBthqiRzB3OSS8mr7T9OF/TBaw3gTimt8Z7S7lJKVvguJNm9NN6', '2026-03-06 03:15:00'),
(4, 'asd', 'asdsad@gmail.com', '$2y$10$08f2ehPq4tXg31PEbsErtOvNBS17S67oocle1RK73y3rmsjyPM8wy', '2026-03-06 03:15:35'),
(5, 'lak', 'kannechan14@gmail.com', '$2y$10$GBxUdpq8xxsN0QXDXNREz.xQkM5Svv8xdnmV9wp0aeMcD2vi45oDW', '2026-03-06 03:16:16'),
(6, 'haha', 'pot@gmail.com', '$2y$10$g17qvVtPXjUnlGAk2jDrheb4AjFYKmhDxOsqSvqZUANZavJY2SJxq', '2026-03-06 03:16:38'),
(7, 'adsafdsadfas', 'baba@gmail.com', '$2y$10$yQFZOS5DZBid.mD1Pp//O.vuWI1jSlGpaI27jv8eB6edhC2FOLni2', '2026-03-06 03:17:39');

-- --------------------------------------------------------

--
-- Table structure for table `user_progress`
--

CREATE TABLE `user_progress` (
  `user_id` int(11) NOT NULL,
  `level` int(11) NOT NULL DEFAULT '0',
  `coins` int(11) NOT NULL DEFAULT '0',
  `gems` int(11) NOT NULL DEFAULT '0',
  `stars` int(11) NOT NULL DEFAULT '0',
  `iq_high_score` int(11) NOT NULL DEFAULT '0',
  `platform_level` int(11) NOT NULL DEFAULT '1',
  `platform_points` int(11) NOT NULL DEFAULT '0',
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `user_progress`
--

INSERT INTO `user_progress` (`user_id`, `level`, `coins`, `gems`, `stars`, `iq_high_score`, `platform_level`, `platform_points`, `updated_at`) VALUES
(1, 0, 0, 0, 0, 0, 1, 0, '2026-03-05 03:01:51'),
(2, 0, 0, 0, 0, 0, 1, 0, '2026-03-05 03:03:09');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `leaderboard_iqgame`
--
ALTER TABLE `leaderboard_iqgame`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `leaderboard_maze`
--
ALTER TABLE `leaderboard_maze`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `leaderboard_platform`
--
ALTER TABLE `leaderboard_platform`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `user_progress`
--
ALTER TABLE `user_progress`
  ADD PRIMARY KEY (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `leaderboard_iqgame`
--
ALTER TABLE `leaderboard_iqgame`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `leaderboard_maze`
--
ALTER TABLE `leaderboard_maze`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `leaderboard_platform`
--
ALTER TABLE `leaderboard_platform`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
