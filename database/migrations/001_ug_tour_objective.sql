-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: billing-app-db:3306
-- Generation Time: Mar 04, 2026 at 09:07 AM
-- Server version: 10.6.24-MariaDB-ubu2204
-- PHP Version: 8.2.27

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `user_guide`
--

-- --------------------------------------------------------

--
-- Table structure for table `ug_tour_objective`
--

CREATE TABLE `ug_tour_objective` (
  `id` int(11) NOT NULL,
  `code` varchar(45) NOT NULL,
  `project_code` varchar(45) NOT NULL,
  `objective` varchar(500) NOT NULL,
  `remarks` text DEFAULT NULL,
  `created_by` int(10) UNSIGNED NOT NULL,
  `updated_by` int(10) UNSIGNED NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `is_deleted` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ug_tour_objective`
--

INSERT INTO `ug_tour_objective` (`id`, `code`, `project_code`, `objective`, `remarks`, `created_by`, `updated_by`, `created_at`, `updated_at`, `is_deleted`) VALUES
(1, 'CNT_001', 'PURTA_01', 'Create New Ticket', 'Guide for ticketing system', 1, 1, '2026-03-02 17:49:03', '2026-03-02 17:49:03', 0),
(3, 'DAILY_LOG_01', 'PURTA_DL', 'User Daily Log', 'Workflow for reporting daily task progress.', 1, 1, '2026-03-03 12:20:43', '2026-03-03 12:20:43', 0);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `ug_tour_objective`
--
ALTER TABLE `ug_tour_objective`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `ug_tour_objective_code_uniq` (`code`),
  ADD UNIQUE KEY `ug_tour_objective_objective_uniq` (`objective`),
  ADD KEY `ug_tour_objective_code_ind` (`code`),
  ADD KEY `ug_tour_objective_objective_ind` (`objective`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `ug_tour_objective`
--
ALTER TABLE `ug_tour_objective`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
