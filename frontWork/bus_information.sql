-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 10, 2026 at 08:27 PM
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
-- Database: `bus_information`
--

-- --------------------------------------------------------

--
-- Stand-in structure for view `active_sessions`
-- (See below for the actual view)
--
CREATE TABLE `active_sessions` (
`id` int(11)
,`user_id` int(11)
,`user_type` enum('admin','driver')
,`ip_address` varchar(45)
,`login_time` timestamp
,`last_activity` timestamp
,`expires_at` timestamp
,`username` varchar(100)
);

-- --------------------------------------------------------

--
-- Table structure for table `admin_users`
--

CREATE TABLE `admin_users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `full_name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `role` enum('super_admin','admin','viewer') DEFAULT 'admin',
  `last_login` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin_users`
--

INSERT INTO `admin_users` (`id`, `username`, `password_hash`, `full_name`, `email`, `is_active`, `role`, `last_login`, `created_at`, `updated_at`) VALUES
(1, 'admin', '$2y$10$REPLACE_WITH_REAL_HASH', 'System Administrator', 'admin@wetrack.com', 1, 'super_admin', NULL, '2026-02-10 05:55:02', '2026-02-10 05:55:02');

-- --------------------------------------------------------

--
-- Table structure for table `api_keys`
--

CREATE TABLE `api_keys` (
  `id` int(11) NOT NULL,
  `api_key` varchar(64) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `expires_at` timestamp NULL DEFAULT NULL,
  `last_used` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `audit_log`
--

CREATE TABLE `audit_log` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `user_type` enum('admin','driver','system') DEFAULT 'system',
  `action` varchar(100) NOT NULL,
  `details` text DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `buses`
--

CREATE TABLE `buses` (
  `bus_id` int(11) NOT NULL,
  `bus_no` varchar(20) NOT NULL,
  `route_length_km` decimal(5,2) NOT NULL,
  `phase` varchar(50) NOT NULL,
  `route_description` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `buses`
--

INSERT INTO `buses` (`bus_id`, `bus_no`, `route_length_km`, `phase`, `route_description`) VALUES
(1, 'Route 1', 28.00, 'Operational', 'Kholxapar to Dockyard'),
(2, 'Route 2', 30.00, 'Operational', 'Power House to Indus Hospital'),
(3, 'Route 3', 31.00, 'Operational', 'Power House to Nasir Jump'),
(4, 'Route 4', 21.00, 'Operational', 'Power House to Keamari'),
(5, 'Route 8', 17.00, 'Operational', 'Yousuf Goth to Tower'),
(6, 'Route 9', 42.00, 'Operational', 'Gulshan e Hadeed to Tower'),
(7, 'Route 10', 28.00, 'Operational', 'Numash Chowrangi to Ibrahim Hyderi'),
(8, 'Route 11', 19.00, 'Operational', 'Miran Nakka to Shireen Jinnah Colony'),
(9, 'Route 12', 31.00, 'Operational', 'Naddi Kinara to Lucky Star'),
(10, 'Route 13', 20.00, 'Operational', 'Hawksbay to Tower'),
(11, 'EV-1', 28.00, 'Operational', 'Malir Cantt to Dolmen Mall Clifton'),
(12, 'EV-2', 30.00, 'Operational', 'Bahria Town to Malir Halt'),
(13, 'EV-3', 20.00, 'Operational', 'Malir Cantt Check Post 5 to Numaish'),
(14, 'EV-4', 34.00, 'Operational', 'Bahria Town to Ayesha Manzil'),
(15, 'EV-5', 41.00, 'Operational', 'DHA City To Sohrab Goth');

-- --------------------------------------------------------

--
-- Table structure for table `bus_alerts`
--

CREATE TABLE `bus_alerts` (
  `alert_id` int(11) NOT NULL,
  `bus_id` int(11) NOT NULL,
  `alert_type` enum('delay','breakdown','overcrowded','weather') NOT NULL,
  `message` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `bus_drivers`
--

CREATE TABLE `bus_drivers` (
  `driver_id` int(11) NOT NULL,
  `bus_id` int(11) NOT NULL,
  `driver_name` varchar(100) NOT NULL,
  `phone_number` varchar(20) NOT NULL,
  `license_number` varchar(50) NOT NULL,
  `status` enum('active','inactive','on_break') DEFAULT 'active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bus_drivers`
--

INSERT INTO `bus_drivers` (`driver_id`, `bus_id`, `driver_name`, `phone_number`, `license_number`, `status`, `created_at`) VALUES
(1, 1, 'Ali Khan', '03121234567', 'DL-KHI-001', 'active', '2026-02-08 19:15:45'),
(2, 2, 'Ahmed Raza', '03211234568', 'DL-KHI-002', 'active', '2026-02-08 19:15:45'),
(3, 3, 'Bilal Ahmed', '03331234569', 'DL-KHI-003', 'active', '2026-02-08 19:15:45');

-- --------------------------------------------------------

--
-- Table structure for table `bus_route_stops`
--

CREATE TABLE `bus_route_stops` (
  `bus_route_id` int(11) NOT NULL,
  `bus_id` int(11) NOT NULL,
  `stop_id` int(11) NOT NULL,
  `stop_sequence` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bus_route_stops`
--

INSERT INTO `bus_route_stops` (`bus_route_id`, `bus_id`, `stop_id`, `stop_sequence`) VALUES
(1, 1, 1, 1),
(2, 1, 2, 2),
(3, 1, 3, 3),
(4, 1, 4, 4),
(5, 1, 5, 5),
(6, 1, 6, 6),
(7, 1, 7, 7),
(8, 1, 8, 8),
(9, 1, 9, 9),
(10, 1, 10, 10),
(11, 1, 11, 11),
(12, 1, 12, 12),
(13, 1, 13, 13),
(14, 1, 14, 14),
(15, 1, 15, 15),
(16, 1, 16, 16),
(17, 1, 17, 17),
(18, 1, 18, 18),
(19, 1, 19, 19),
(20, 1, 20, 20),
(21, 1, 21, 21),
(22, 1, 22, 22),
(32, 2, 23, 1),
(33, 2, 24, 2),
(34, 2, 25, 3),
(35, 2, 26, 4),
(36, 2, 27, 5),
(37, 2, 28, 6),
(38, 2, 29, 7),
(39, 2, 30, 8),
(40, 2, 31, 9),
(41, 2, 8, 10),
(42, 2, 6, 11),
(43, 2, 32, 12),
(44, 2, 33, 13),
(45, 2, 34, 14),
(46, 2, 35, 15),
(47, 3, 23, 1),
(48, 3, 36, 2),
(49, 3, 25, 3),
(50, 3, 37, 4),
(51, 3, 38, 5),
(52, 3, 39, 6),
(53, 3, 40, 7),
(54, 3, 41, 8),
(55, 3, 42, 9),
(56, 3, 43, 10),
(57, 3, 44, 11),
(58, 3, 45, 12),
(59, 3, 11, 13),
(60, 3, 12, 14),
(61, 3, 13, 15),
(62, 3, 46, 16),
(63, 3, 47, 17),
(64, 3, 48, 18),
(65, 3, 49, 19),
(78, 4, 23, 1),
(79, 4, 24, 2),
(80, 4, 25, 3),
(81, 4, 26, 4),
(82, 4, 27, 5),
(83, 4, 50, 6),
(84, 4, 51, 7),
(85, 4, 52, 8),
(86, 4, 53, 10),
(87, 4, 54, 11),
(88, 4, 55, 12),
(89, 4, 56, 13),
(90, 4, 57, 14),
(91, 4, 58, 15),
(92, 4, 59, 16),
(93, 4, 60, 17),
(94, 4, 61, 18),
(95, 4, 62, 19),
(96, 4, 20, 20),
(97, 4, 63, 21),
(109, 5, 64, 1),
(110, 5, 65, 2),
(111, 5, 66, 3),
(112, 5, 67, 4),
(113, 5, 68, 5),
(114, 5, 69, 6),
(115, 5, 70, 7),
(116, 5, 71, 8),
(117, 5, 20, 9),
(124, 6, 72, 1),
(125, 6, 73, 2),
(126, 6, 74, 3),
(127, 6, 75, 4),
(128, 6, 76, 5),
(129, 6, 77, 6),
(130, 6, 78, 7),
(131, 6, 79, 8),
(132, 6, 80, 9),
(133, 6, 81, 10),
(134, 6, 82, 11),
(135, 6, 83, 12),
(136, 6, 84, 13),
(137, 6, 85, 14),
(138, 6, 86, 15),
(139, 6, 87, 16),
(140, 6, 88, 17),
(141, 6, 89, 18),
(142, 6, 4, 19),
(143, 6, 5, 20),
(144, 6, 6, 21),
(145, 6, 7, 22),
(146, 6, 8, 23),
(147, 6, 9, 24),
(148, 6, 11, 26),
(149, 6, 12, 27),
(150, 6, 13, 28),
(151, 6, 14, 29),
(152, 6, 15, 30),
(153, 6, 16, 31),
(154, 6, 17, 32),
(155, 6, 18, 33),
(156, 6, 91, 34),
(157, 6, 20, 35),
(187, 7, 92, 1),
(188, 7, 57, 2),
(189, 7, 15, 3),
(190, 7, 93, 4),
(191, 7, 94, 5),
(192, 7, 95, 6),
(193, 7, 96, 7),
(194, 7, 97, 8),
(195, 7, 98, 9),
(196, 7, 99, 10),
(197, 7, 100, 11),
(198, 7, 101, 12),
(199, 7, 102, 14),
(200, 7, 103, 15),
(201, 7, 104, 16),
(202, 7, 105, 17),
(218, 8, 106, 1),
(219, 8, 107, 2),
(220, 8, 108, 3),
(221, 8, 109, 4),
(222, 8, 70, 5),
(223, 8, 71, 6),
(224, 8, 110, 7),
(225, 8, 111, 8),
(226, 8, 112, 9),
(227, 8, 113, 10),
(228, 8, 114, 11),
(229, 8, 115, 12),
(230, 8, 96, 13),
(231, 8, 116, 14),
(232, 8, 117, 15),
(233, 8, 118, 16),
(249, 9, 119, 1),
(250, 9, 120, 2),
(251, 9, 121, 3),
(252, 9, 3, 4),
(253, 9, 4, 5),
(254, 9, 89, 6),
(255, 9, 90, 7),
(256, 9, 88, 8),
(257, 9, 85, 9),
(258, 9, 84, 10),
(259, 9, 122, 11),
(260, 9, 123, 12),
(261, 9, 124, 13),
(262, 9, 49, 14),
(263, 9, 35, 15),
(264, 9, 102, 16),
(265, 9, 125, 17),
(266, 9, 126, 18),
(267, 9, 127, 19),
(268, 9, 128, 20),
(269, 9, 13, 21),
(270, 9, 129, 22),
(271, 9, 130, 23),
(272, 9, 131, 24),
(273, 9, 132, 25),
(280, 10, 133, 1),
(281, 10, 134, 2),
(282, 10, 68, 3),
(283, 10, 109, 4),
(284, 10, 70, 5),
(285, 10, 71, 6),
(286, 10, 20, 7),
(287, 11, 135, 1),
(288, 11, 136, 2),
(289, 11, 137, 3),
(290, 11, 138, 4),
(291, 11, 139, 5),
(292, 11, 6, 6),
(293, 11, 7, 7),
(294, 11, 8, 8),
(295, 11, 9, 9),
(296, 11, 11, 11),
(297, 11, 12, 12),
(298, 11, 13, 13),
(299, 11, 46, 14),
(300, 11, 140, 15),
(301, 11, 98, 17),
(302, 12, 141, 1),
(303, 12, 142, 2),
(304, 12, 143, 3),
(305, 12, 144, 4),
(306, 12, 145, 5),
(307, 12, 136, 6),
(308, 12, 138, 8),
(309, 12, 5, 9),
(317, 13, 146, 1),
(318, 13, 147, 2),
(319, 13, 148, 3),
(320, 13, 149, 4),
(321, 13, 150, 5),
(322, 13, 151, 6),
(323, 13, 152, 7),
(324, 13, 153, 9),
(325, 13, 154, 10),
(326, 13, 155, 11),
(327, 13, 45, 12),
(328, 13, 156, 13),
(329, 13, 157, 14),
(330, 13, 158, 15),
(331, 13, 159, 16),
(332, 13, 160, 17),
(333, 13, 161, 18),
(334, 13, 162, 19),
(335, 13, 56, 20),
(348, 14, 141, 1),
(349, 14, 142, 2),
(350, 14, 163, 3),
(351, 14, 164, 4),
(352, 14, 165, 5),
(353, 14, 166, 6),
(354, 14, 50, 8),
(355, 14, 51, 9),
(363, 15, 167, 1),
(364, 15, 141, 2),
(365, 15, 142, 3),
(366, 15, 163, 4),
(367, 15, 164, 5),
(368, 15, 165, 6),
(369, 15, 166, 7);

-- --------------------------------------------------------

--
-- Table structure for table `bus_status`
--

CREATE TABLE `bus_status` (
  `status_id` int(11) NOT NULL,
  `bus_id` int(11) NOT NULL,
  `current_passengers` int(11) DEFAULT 0,
  `temperature` decimal(4,1) DEFAULT NULL,
  `next_stop_id` int(11) DEFAULT NULL,
  `estimated_arrival` time DEFAULT NULL,
  `status` enum('moving','stopped','delayed','breakdown') DEFAULT 'moving',
  `last_updated` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `bus_status_history`
--

CREATE TABLE `bus_status_history` (
  `id` int(11) NOT NULL,
  `bus_id` int(11) DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL,
  `passengers` int(11) DEFAULT NULL,
  `latitude` decimal(10,8) DEFAULT NULL,
  `longitude` decimal(11,8) DEFAULT NULL,
  `recorded_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `bus_stops`
--

CREATE TABLE `bus_stops` (
  `stop_id` int(11) NOT NULL,
  `stop_name` varchar(100) NOT NULL,
  `latitude` decimal(10,8) DEFAULT NULL,
  `longitude` decimal(11,8) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bus_stops`
--

INSERT INTO `bus_stops` (`stop_id`, `stop_name`, `latitude`, `longitude`) VALUES
(1, 'Kholxapar', 24.90360000, 67.21250000),
(2, 'Saudabd', 24.90099230, 67.20113748),
(3, 'RCD Ground', 24.89963562, 67.19750047),
(4, 'Kalaboard', 24.88320000, 67.18272000),
(5, 'Malir Halt', 24.88639000, 67.17571000),
(6, 'Colony Gate', 24.88611000, 67.15054000),
(7, 'Nata Khan Bridge', 24.88731000, 67.13616000),
(8, 'Drigh Road Station', 24.88662000, 67.13015000),
(9, 'PAF Base Faisal', 24.87995000, 67.11572000),
(10, 'Laal Kohli', 24.87588000, 67.09582000),
(11, 'Karsaz', 24.86235000, 67.06968000),
(12, 'Nursery', 24.86152700, 67.06166400),
(13, 'FTC', 24.85858000, 67.05229000),
(14, 'Regent Plaza', 24.85590000, 67.03724000),
(15, 'Metropole', 24.85065000, 67.02997000),
(16, 'Fawwara Chowk', 24.85386329, 67.02829827),
(17, 'Arts Council', 24.85319100, 67.02095400),
(18, 'Shaheen Complex', 24.85127800, 67.01958600),
(19, 'I.I.Chundrigar', 24.84888000, 66.99753000),
(20, 'Tower', 24.84788876, 66.99519445),
(21, 'Fisheries', 24.84891000, 66.97602000),
(22, 'Dockyard', 24.82999000, 66.97057000),
(23, 'Power House', 24.98572110, 67.06605333),
(24, 'UP Mor', 24.97371000, 67.06679000),
(25, 'Nagan Chowrangi', 24.96644000, 67.06735000),
(26, 'Shafiq Morr', 24.95730000, 67.07613000),
(27, 'Sobrab Goth', 24.94525000, 67.08575000),
(28, 'Gulshan Chowrangi', 24.92219000, 67.09417000),
(29, 'NIPA', 24.91798000, 67.09712000),
(30, 'Johar Morr', 24.90475000, 67.11358000),
(31, 'COD', 24.88927580, 67.12395475),
(32, 'Shah Faisal Colony', 24.87942000, 67.15854000),
(33, 'Singer Chowrangi', 24.84910000, 67.15605000),
(34, 'Khaddi Stop', 24.84064000, 67.16136000),
(35, 'Indus Hospital', 24.82518000, 67.11061000),
(36, 'UP More', 24.97371000, 67.06679000),
(37, 'Sakhi Hasan', 24.95403000, 67.05728000),
(38, 'S Star Chowrangi', 24.94617000, 67.05041000),
(39, 'KDA Chowrangi', 24.93132000, 67.03797000),
(40, 'Board Office', 24.92434187, 67.03180585),
(41, 'Nazimabad Eid Gah Ground', 24.91170000, 67.03000000),
(42, 'Liaquatabad 10 Number', 24.90945000, 67.04937000),
(43, 'Essa Nagri', 24.90565000, 67.06769000),
(44, 'Civic Centre', 24.90079000, 67.07313000),
(45, 'National stadium', 24.89117000, 67.08543000),
(46, 'Korangi Road', 24.85281616, 67.05239227),
(47, 'KPT Interchange', 24.83128000, 67.07944000),
(48, 'Shan Chowrangi', 24.83889000, 67.12061000),
(49, 'Nasir Jump', 24.82366000, 67.12445000),
(50, 'Water Pump', 24.93573000, 67.07548000),
(51, 'Ayesha Manzil', 24.92759000, 67.06454000),
(52, 'Karimabad', 24.91854000, 67.05399000),
(53, 'Laloo Khait', 24.91157000, 67.04983000),
(54, 'Teen Hait', 24.89341000, 67.04361000),
(55, 'Jehangir Road', 24.88679000, 67.04141000),
(56, 'Numaish', 24.87342000, 67.03616000),
(57, 'Mobile Market', 24.86371000, 67.02506000),
(58, 'Urdu Bazar', 24.85914000, 67.01741000),
(59, 'Civil Hospital', 24.85974000, 67.01152000),
(60, 'City Court', 24.85617000, 67.00583000),
(61, 'Light House', 24.85576000, 67.01030000),
(62, 'Bolton Market', 24.85274000, 67.00198000),
(63, 'Keamari', 24.82105000, 66.99524000),
(64, 'Yousuf Goth', 24.95711000, 66.93396000),
(65, 'Naval Colony', 24.94818000, 66.93784000),
(66, 'Baldia', 24.92495000, 66.97052000),
(67, 'Sher Shah', 24.89182000, 66.98503000),
(68, 'Gulbai', 24.87698000, 66.96738000),
(69, 'Agra Taj Colony', 24.87318000, 66.97972000),
(70, 'Daryabad', 24.86141000, 66.98929000),
(71, 'Jinnah Brige', 24.84609000, 66.99302000),
(72, 'Gulshan e Hadeed', 24.87488739, 67.36004599),
(73, 'Salah Uddin Ayubi Road', 24.87111051, 67.34928063),
(74, 'Allah Wali Chowrangi', 24.86432363, 67.34980101),
(75, 'National Highway 5', 24.86122514, 67.35097186),
(76, 'Steel Mill More', 24.86173000, 67.32478000),
(77, 'Port Bin Dasim More', 24.86635000, 67.30028000),
(78, 'Razarkabad', 24.86600000, 67.29253000),
(79, 'Abdullah Goth', 24.86341000, 67.28459000),
(80, 'Chowkundi More', 24.85970000, 67.27265000),
(81, 'Fast University', 24.85717000, 67.26472000),
(82, 'Bhains Colony More', 24.85596158, 67.25847015),
(83, 'Manzil Pump', 24.85668000, 67.22902000),
(84, 'Quaidabad', 24.85528000, 67.21167000),
(85, 'Murghi Khana', 24.85986000, 67.20769000),
(86, 'Prince Aly Boys School', 24.86908000, 67.19934000),
(87, 'Nadra Center Malir', 24.87179192, 67.19757170),
(88, 'Malir Session Court', 24.87399000, 67.19438000),
(89, 'Malir IS', 24.87928000, 67.18823000),
(90, 'Malir Mandir', 24.87530060, 67.19332690),
(91, 'LLChundrigar', 24.84872642, 66.99754757),
(92, 'Numash Chowrangi', NULL, NULL),
(93, 'Frere Hall', 24.84759000, 67.03290000),
(94, 'Teen Talwar', 24.83405000, 67.03375000),
(95, 'Do Talwar', 24.82127000, 67.03412000),
(96, 'Abdullah Shah Ghazi', 24.81078000, 67.03085000),
(97, 'Dolmen Mall', 24.80233000, 67.03005000),
(98, 'Clock Tower DHA', 24.77859000, 67.05413000),
(99, '26 Street', 24.78527000, 67.06589000),
(100, 'Masjid-e-Ayesha', 24.80232000, 67.07774000),
(101, 'Rahat Park', 24.81571000, 67.07563000),
(102, 'Korangi Crossing', 24.81728000, 67.10781000),
(103, 'CBM University', 24.81241000, 67.11689000),
(104, 'Parco', 24.80358000, 67.13350000),
(105, 'Ibrahim Hyderi', 24.79493000, 67.14359000),
(106, 'Miran Nakka', 24.87887000, 66.99627000),
(107, 'Gulistan Colony', 24.87848000, 66.99262000),
(108, 'Bihar Colony', 24.87622000, 66.98774000),
(109, 'Agra Taj', 24.87413000, 66.98315000),
(110, 'Bahria Complex', 24.84813000, 66.99620000),
(111, 'M.T.Khan Road', 24.84481000, 69.99965000),
(112, 'PICD', 24.84651000, 67.02510000),
(113, 'Submarine Chowk', 24.82833000, 67.04209000),
(114, 'Bahria Complex 3', 24.84397000, 67.00312000),
(115, 'Khadda Market', 24.81261000, 67.04954000),
(116, 'Bilawal Chowrangi', 24.81604000, 67.02037000),
(117, 'Ziauddin Hospital', 24.81750000, 67.00741000),
(118, 'Shireen Jinnah Colony', 24.81722755, 67.00714684),
(119, 'Naddi Kinara', 24.90873000, 67.21501000),
(120, 'Khokhrapar', 24.90360000, 67.21250000),
(121, 'Saudabad Chowrangi', 24.90072666, 67.20118269),
(122, 'Dawood Chowrangi', 24.85056000, 67.20694000),
(123, 'Bahar Market', 24.84189000, 67.19113000),
(124, 'Landhi Road', 24.84166000, 67.18658000),
(125, 'Dayyumabad', 24.83037000, 67.08098000),
(126, 'Defence Mor', 24.83765000, 67.06791000),
(127, 'National Medical Center', 24.84684000, 67.05574000),
(128, 'Gora Qahristan', 24.85614252, 67.05116956),
(129, 'Jutt Land', 24.85988469, 67.04778606),
(130, 'Lines Area', 24.86115627, 67.04191999),
(131, 'Army Public School', 24.85999368, 67.03843638),
(132, 'Lucky Star Saddar', 24.85716000, 67.03343000),
(133, 'Hawksbay', 24.90122000, 66.86373000),
(134, 'Mauripur', 24.86891000, 66.91952000),
(135, 'CMH Malir Cantt', 24.95058000, 67.21554000),
(136, 'Tank Chowk', 24.91237964, 67.18518977),
(137, 'Model Colony Mor', 24.90324931, 67.18161157),
(138, 'Jinnah Ave', 24.89533003, 67.17893985),
(139, 'Airport', 24.89604000, 67.16955000),
(140, 'DHA Phase I', 24.84091000, 67.06428000),
(141, 'Bahria Town', 25.06898873, 67.31653500),
(142, 'Dumba Goth', 24.97581330, 67.26728599),
(143, 'Toll Plaza', 24.98306545, 67.22740773),
(144, 'Baqai University', 24.99526000, 67.21244000),
(145, 'Malir Cantt Gate 6', 24.98716103, 67.19640051),
(146, 'Malir Cantt Check Post 5', 24.94778000, 67.18302000),
(147, 'Rim Jhim Tower', 24.94056000, 67.16030000),
(148, 'Safoora Chowrangi', 24.93961000, 67.15620000),
(149, 'Mausamiyat Chowrangi', 24.93852000, 67.14403000),
(150, 'Kamran Chowrangi', 24.92385000, 67.13791000),
(151, 'Darul Sehat Hospital', 24.91454000, 67.12732000),
(152, 'Johar Chowrangi', 24.91237000, 67.12575000),
(153, 'Millennium Mall', 24.90146000, 67.11526000),
(154, 'Dalmia Road', 24.90440000, 67.10240000),
(155, 'Bahria University', 24.89353000, 67.08829000),
(156, 'Aga Khan Hospital', 24.89761000, 67.07523000),
(157, 'Liaquat National Hospital', 24.89447000, 67.06848000),
(158, 'PIB Colony', 24.89494000, 67.05487000),
(159, 'Jail Chowrangi', 24.88507000, 67.05697000),
(160, 'Dawood Engineering University', 24.87889000, 67.04774000),
(161, 'Islamia College', 24.87914000, 67.04647000),
(162, 'People Secretariat Chowrangi', 24.87734000, 67.04364000),
(163, 'M9 Toll Plaza', 24.98294000, 67.22766000),
(164, 'Jamali Pull', 24.99611000, 67.15745000),
(165, 'New Sabzi Mandi', 24.97348000, 67.11837000),
(166, 'Al Asif', 24.95355000, 67.09502000),
(167, 'DHA City', 25.04172331, 67.44352400);

-- --------------------------------------------------------

--
-- Table structure for table `driver_alerts`
--

CREATE TABLE `driver_alerts` (
  `id` int(11) NOT NULL,
  `driver_id` int(11) DEFAULT NULL,
  `message_type` enum('alert','message','warning') DEFAULT NULL,
  `message` text DEFAULT NULL,
  `status` enum('sent','delivered','read','failed') DEFAULT 'sent',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `admin_id` int(11) DEFAULT NULL,
  `response` text DEFAULT NULL,
  `responded_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `live_locations`
--

CREATE TABLE `live_locations` (
  `location_id` int(11) NOT NULL,
  `driver_id` int(11) NOT NULL,
  `bus_id` int(11) NOT NULL,
  `latitude` decimal(10,8) NOT NULL,
  `longitude` decimal(11,8) NOT NULL,
  `speed` decimal(5,2) DEFAULT NULL,
  `accuracy` decimal(5,2) DEFAULT NULL,
  `bearing` decimal(5,2) DEFAULT NULL,
  `battery_level` int(11) DEFAULT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp(),
  `is_active` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `live_locations`
--

INSERT INTO `live_locations` (`location_id`, `driver_id`, `bus_id`, `latitude`, `longitude`, `speed`, `accuracy`, `bearing`, `battery_level`, `timestamp`, `is_active`) VALUES
(1, 1, 1, 24.86070000, 67.00110000, NULL, NULL, NULL, NULL, '2026-02-10 11:18:26', 1);

-- --------------------------------------------------------

--
-- Table structure for table `login_attempts`
--

CREATE TABLE `login_attempts` (
  `id` int(11) NOT NULL,
  `username` varchar(100) NOT NULL,
  `ip_address` varchar(45) NOT NULL,
  `attempt_time` timestamp NOT NULL DEFAULT current_timestamp(),
  `success` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `system_settings`
--

CREATE TABLE `system_settings` (
  `id` int(11) NOT NULL,
  `setting_key` varchar(100) NOT NULL,
  `setting_value` text DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `is_public` tinyint(1) DEFAULT 0,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `system_settings`
--

INSERT INTO `system_settings` (`id`, `setting_key`, `setting_value`, `description`, `is_public`, `updated_at`) VALUES
(1, 'session_timeout', '1800', 'Session timeout in seconds', 0, '2026-02-10 05:55:19'),
(2, 'api_rate_limit', '60', 'API requests per minute', 0, '2026-02-10 05:55:19'),
(3, 'maintenance_mode', '0', 'Maintenance mode', 1, '2026-02-10 05:55:19'),
(4, 'system_name', 'WeTrack Bus System', 'System name', 1, '2026-02-10 05:55:19'),
(5, 'contact_email', 'support@wetrack.com', 'Support email', 1, '2026-02-10 05:55:19'),
(6, 'max_login_attempts', '5', 'Max login attempts', 0, '2026-02-10 05:55:19'),
(7, 'lockout_duration', '900', 'Lockout duration', 0, '2026-02-10 05:55:19');

-- --------------------------------------------------------

--
-- Stand-in structure for view `today_activity`
-- (See below for the actual view)
--
CREATE TABLE `today_activity` (
`date` date
,`user_type` enum('admin','driver','system')
,`total_actions` bigint(21)
,`unique_users` bigint(21)
);

-- --------------------------------------------------------

--
-- Table structure for table `user_sessions`
--

CREATE TABLE `user_sessions` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `user_type` enum('admin','driver') NOT NULL,
  `session_token` varchar(255) NOT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `login_time` timestamp NOT NULL DEFAULT current_timestamp(),
  `last_activity` timestamp NOT NULL DEFAULT current_timestamp(),
  `expires_at` timestamp NOT NULL DEFAULT (current_timestamp() + interval 30 minute),
  `is_valid` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure for view `active_sessions`
--
DROP TABLE IF EXISTS `active_sessions`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `active_sessions`  AS SELECT `us`.`id` AS `id`, `us`.`user_id` AS `user_id`, `us`.`user_type` AS `user_type`, `us`.`ip_address` AS `ip_address`, `us`.`login_time` AS `login_time`, `us`.`last_activity` AS `last_activity`, `us`.`expires_at` AS `expires_at`, CASE `us`.`user_type` WHEN 'admin' THEN `au`.`username` WHEN 'driver' THEN `bd`.`driver_name` END AS `username` FROM ((`user_sessions` `us` left join `admin_users` `au` on(`us`.`user_type` = 'admin' and `us`.`user_id` = `au`.`id`)) left join `bus_drivers` `bd` on(`us`.`user_type` = 'driver' and `us`.`user_id` = `bd`.`driver_id`)) WHERE `us`.`is_valid` = 1 AND `us`.`expires_at` > current_timestamp() ;

-- --------------------------------------------------------

--
-- Structure for view `today_activity`
--
DROP TABLE IF EXISTS `today_activity`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `today_activity`  AS SELECT cast(`audit_log`.`created_at` as date) AS `date`, `audit_log`.`user_type` AS `user_type`, count(0) AS `total_actions`, count(distinct `audit_log`.`user_id`) AS `unique_users` FROM `audit_log` WHERE cast(`audit_log`.`created_at` as date) = curdate() GROUP BY cast(`audit_log`.`created_at` as date), `audit_log`.`user_type` ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin_users`
--
ALTER TABLE `admin_users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD KEY `idx_username` (`username`),
  ADD KEY `idx_role` (`role`);

--
-- Indexes for table `api_keys`
--
ALTER TABLE `api_keys`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `api_key` (`api_key`),
  ADD KEY `idx_api_key` (`api_key`),
  ADD KEY `idx_expires_at` (`expires_at`);

--
-- Indexes for table `audit_log`
--
ALTER TABLE `audit_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user` (`user_id`,`user_type`),
  ADD KEY `idx_action` (`action`),
  ADD KEY `idx_created_at` (`created_at`);

--
-- Indexes for table `buses`
--
ALTER TABLE `buses`
  ADD PRIMARY KEY (`bus_id`),
  ADD UNIQUE KEY `unique_bus_no` (`bus_no`);

--
-- Indexes for table `bus_alerts`
--
ALTER TABLE `bus_alerts`
  ADD PRIMARY KEY (`alert_id`),
  ADD KEY `bus_id` (`bus_id`);

--
-- Indexes for table `bus_drivers`
--
ALTER TABLE `bus_drivers`
  ADD PRIMARY KEY (`driver_id`),
  ADD UNIQUE KEY `phone_number` (`phone_number`),
  ADD UNIQUE KEY `license_number` (`license_number`),
  ADD KEY `bus_id` (`bus_id`),
  ADD KEY `idx_bus_drivers_phone` (`phone_number`);

--
-- Indexes for table `bus_route_stops`
--
ALTER TABLE `bus_route_stops`
  ADD PRIMARY KEY (`bus_route_id`),
  ADD UNIQUE KEY `unique_bus_stop_sequence` (`bus_id`,`stop_id`),
  ADD UNIQUE KEY `unique_bus_sequence` (`bus_id`,`stop_sequence`),
  ADD KEY `stop_id` (`stop_id`),
  ADD KEY `idx_route_lookup` (`bus_id`,`stop_sequence`),
  ADD KEY `idx_bus_route_stops_bus_id` (`bus_id`);

--
-- Indexes for table `bus_status`
--
ALTER TABLE `bus_status`
  ADD PRIMARY KEY (`status_id`),
  ADD UNIQUE KEY `unique_bus_status` (`bus_id`),
  ADD KEY `next_stop_id` (`next_stop_id`),
  ADD KEY `idx_bus_status_last_updated` (`last_updated`),
  ADD KEY `idx_bus_status_bus_id` (`bus_id`);

--
-- Indexes for table `bus_status_history`
--
ALTER TABLE `bus_status_history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `bus_id` (`bus_id`);

--
-- Indexes for table `bus_stops`
--
ALTER TABLE `bus_stops`
  ADD PRIMARY KEY (`stop_id`),
  ADD UNIQUE KEY `stop_name` (`stop_name`),
  ADD KEY `idx_bus_stops_name` (`stop_name`);

--
-- Indexes for table `driver_alerts`
--
ALTER TABLE `driver_alerts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `driver_id` (`driver_id`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_admin_id` (`admin_id`);

--
-- Indexes for table `live_locations`
--
ALTER TABLE `live_locations`
  ADD PRIMARY KEY (`location_id`),
  ADD UNIQUE KEY `unique_bus_active` (`bus_id`,`is_active`),
  ADD KEY `driver_id` (`driver_id`),
  ADD KEY `idx_live_locations_bus_id` (`bus_id`),
  ADD KEY `idx_live_locations_lookup` (`bus_id`,`timestamp`),
  ADD KEY `idx_live_locations_timestamp` (`timestamp`);

--
-- Indexes for table `login_attempts`
--
ALTER TABLE `login_attempts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_username` (`username`),
  ADD KEY `idx_ip_address` (`ip_address`),
  ADD KEY `idx_attempt_time` (`attempt_time`);

--
-- Indexes for table `system_settings`
--
ALTER TABLE `system_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `setting_key` (`setting_key`),
  ADD KEY `idx_setting_key` (`setting_key`);

--
-- Indexes for table `user_sessions`
--
ALTER TABLE `user_sessions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `session_token` (`session_token`),
  ADD KEY `idx_session_token` (`session_token`),
  ADD KEY `idx_user` (`user_id`,`user_type`),
  ADD KEY `idx_expires_at` (`expires_at`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin_users`
--
ALTER TABLE `admin_users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `api_keys`
--
ALTER TABLE `api_keys`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `audit_log`
--
ALTER TABLE `audit_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `buses`
--
ALTER TABLE `buses`
  MODIFY `bus_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `bus_alerts`
--
ALTER TABLE `bus_alerts`
  MODIFY `alert_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `bus_drivers`
--
ALTER TABLE `bus_drivers`
  MODIFY `driver_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `bus_route_stops`
--
ALTER TABLE `bus_route_stops`
  MODIFY `bus_route_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=370;

--
-- AUTO_INCREMENT for table `bus_status`
--
ALTER TABLE `bus_status`
  MODIFY `status_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `bus_status_history`
--
ALTER TABLE `bus_status_history`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `bus_stops`
--
ALTER TABLE `bus_stops`
  MODIFY `stop_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=168;

--
-- AUTO_INCREMENT for table `driver_alerts`
--
ALTER TABLE `driver_alerts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `live_locations`
--
ALTER TABLE `live_locations`
  MODIFY `location_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `login_attempts`
--
ALTER TABLE `login_attempts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `system_settings`
--
ALTER TABLE `system_settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `user_sessions`
--
ALTER TABLE `user_sessions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `bus_alerts`
--
ALTER TABLE `bus_alerts`
  ADD CONSTRAINT `bus_alerts_ibfk_1` FOREIGN KEY (`bus_id`) REFERENCES `buses` (`bus_id`);

--
-- Constraints for table `bus_drivers`
--
ALTER TABLE `bus_drivers`
  ADD CONSTRAINT `bus_drivers_ibfk_1` FOREIGN KEY (`bus_id`) REFERENCES `buses` (`bus_id`) ON DELETE CASCADE;

--
-- Constraints for table `bus_route_stops`
--
ALTER TABLE `bus_route_stops`
  ADD CONSTRAINT `bus_route_stops_ibfk_1` FOREIGN KEY (`bus_id`) REFERENCES `buses` (`bus_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `bus_route_stops_ibfk_2` FOREIGN KEY (`stop_id`) REFERENCES `bus_stops` (`stop_id`) ON DELETE CASCADE;

--
-- Constraints for table `bus_status`
--
ALTER TABLE `bus_status`
  ADD CONSTRAINT `bus_status_ibfk_1` FOREIGN KEY (`bus_id`) REFERENCES `buses` (`bus_id`),
  ADD CONSTRAINT `bus_status_ibfk_2` FOREIGN KEY (`next_stop_id`) REFERENCES `bus_stops` (`stop_id`);

--
-- Constraints for table `bus_status_history`
--
ALTER TABLE `bus_status_history`
  ADD CONSTRAINT `bus_status_history_ibfk_1` FOREIGN KEY (`bus_id`) REFERENCES `buses` (`bus_id`);

--
-- Constraints for table `driver_alerts`
--
ALTER TABLE `driver_alerts`
  ADD CONSTRAINT `driver_alerts_ibfk_1` FOREIGN KEY (`driver_id`) REFERENCES `bus_drivers` (`driver_id`),
  ADD CONSTRAINT `fk_driver_alerts_admin` FOREIGN KEY (`admin_id`) REFERENCES `admin_users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `live_locations`
--
ALTER TABLE `live_locations`
  ADD CONSTRAINT `live_locations_ibfk_1` FOREIGN KEY (`driver_id`) REFERENCES `bus_drivers` (`driver_id`),
  ADD CONSTRAINT `live_locations_ibfk_2` FOREIGN KEY (`bus_id`) REFERENCES `buses` (`bus_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
