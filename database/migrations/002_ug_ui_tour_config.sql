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
-- Table structure for table `ug_ui_tour_config`
--

CREATE TABLE `ug_ui_tour_config` (
  `id` int(11) NOT NULL,
  `code` varchar(45) NOT NULL,
  `ug_tour_objective` varchar(45) NOT NULL,
  `target_id` varchar(100) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` varchar(1000) NOT NULL,
  `shape` varchar(50) NOT NULL,
  `padding` int(11) NOT NULL,
  `radius` int(11) NOT NULL,
  `align` varchar(50) NOT NULL,
  `show_hand` tinyint(1) NOT NULL DEFAULT 0,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `sample_value` varchar(255) DEFAULT NULL,
  `created_by` int(10) UNSIGNED NOT NULL,
  `updated_by` int(10) UNSIGNED NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `is_deleted` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ug_ui_tour_config`
--

INSERT INTO `ug_ui_tour_config` (`id`, `code`, `ug_tour_objective`, `target_id`, `title`, `description`, `shape`, `padding`, `radius`, `align`, `show_hand`, `sort_order`, `sample_value`, `created_by`, `updated_by`, `created_at`, `updated_at`, `is_deleted`) VALUES
(1, 'ACT_001', 'CNT_001', 'ticket-company', 'Select Company', 'Please select the client company for this ticket.', 'rrect', 10, 8, 'bottom', 1, 6, 'MN Service Providers', 1, 1, '2026-03-02 18:06:09', '2026-03-03 16:46:13', 0),
(2, 'ACT_002', 'CNT_001', 'ticket-project', 'Select Project', 'Choose which project this task is related to.', 'rrect', 10, 8, 'bottom', 1, 7, 'Purta Net', 1, 1, '2026-03-02 18:06:09', '2026-03-03 11:37:02', 0),
(3, 'ACT_003', 'CNT_001', 'ticket-name', 'Ticket Task Name', 'Type a descriptive title for this task.', 'rrect', 10, 8, 'right', 0, 3, 'Fix URL routing bug', 1, 1, '2026-03-02 18:06:09', '2026-03-02 18:06:09', 0),
(4, 'ACT_004', 'CNT_001', 'ticket-contact', 'Contact Person', 'Who is the person we should contact?', 'rrect', 10, 8, 'bottom', 1, 4, 'John Doe', 1, 1, '2026-03-02 18:06:09', '2026-03-03 11:34:31', 0),
(5, 'ACT_005', 'CNT_001', 'ticket-priority', 'Set Priority', 'Choose Low, Medium or High priority.', 'circle', 10, 10, 'left', 0, 5, 'High', 1, 1, '2026-03-02 18:06:09', '2026-03-03 11:35:30', 0),
(6, 'ACT_006', 'CNT_001', 'ticket-duration', 'Expected Duration', 'How long will this task take to complete?', 'rrect', 10, 8, 'top', 0, 1, '4 Hours', 1, 1, '2026-03-02 18:06:09', '2026-03-03 16:46:10', 0),
(10, 'DL_01', 'DAILY_LOG_01', 'daily-supervisor', 'Select Supervisor', 'Choose your reporting manager for today s logs.', 'mrect', 8, 10, 'bottom', 1, 1, '', 1, 1, '2026-03-03 12:20:56', '2026-03-03 12:20:56', 0),
(11, 'DL_02', 'DAILY_LOG_01', 'daily-project', 'Active Project', 'Select the project you were assigned to today.', 'mrect', 8, 10, 'bottom', 1, 2, '', 1, 1, '2026-03-03 12:20:56', '2026-03-03 12:20:56', 0),
(12, 'DL_03', 'DAILY_LOG_01', 'daily-worktype', 'Work Category', 'Define the type of work performed (e.g., Development, Meeting).', 'mrect', 8, 10, 'bottom', 0, 3, '', 1, 1, '2026-03-03 12:20:56', '2026-03-03 12:25:59', 0),
(13, 'DL_04', 'DAILY_LOG_01', 'daily-mywork', 'Detail Your Work', 'Provide a clear summary of the major tasks you completed today.', 'mrect', 15, 12, 'bottom', 1, 4, 'Completed the User Guide integration.', 1, 1, '2026-03-03 12:20:56', '2026-03-03 12:27:08', 0),
(14, 'DL_05', 'DAILY_LOG_01', 'daily-nextplan', 'Tomorrow s Plan', 'What are your key priorities for the next working day?', 'mrect', 15, 12, 'top', 1, 5, 'Final testing and code cleanup.', 1, 1, '2026-03-03 12:20:56', '2026-03-03 12:20:56', 0),
(15, 'DL_06', 'DAILY_LOG_01', 'daily-start-btn', 'Submit Your Log', 'Click this button to officially log your work session.', 'circle', 5, 50, 'left', 1, 6, '', 1, 1, '2026-03-03 12:20:56', '2026-03-03 12:20:56', 0);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `ug_ui_tour_config`
--
ALTER TABLE `ug_ui_tour_config`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ug_ui_tour_target_ind` (`target_id`),
  ADD KEY `ug_ui_tour_code_ind` (`code`),
  ADD KEY `ug_ui_tour_title_ind` (`title`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `ug_ui_tour_config`
--
ALTER TABLE `ug_ui_tour_config`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
