-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 11, 2025 at 08:26 AM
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
-- Database: `testing`
--

-- --------------------------------------------------------

--
-- Table structure for table `contact_messages`
--

CREATE TABLE `contact_messages` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `subject` varchar(255) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `sent_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `contact_messages`
--

INSERT INTO `contact_messages` (`id`, `user_id`, `name`, `email`, `subject`, `message`, `sent_at`) VALUES
(5, 8, 'frdjsar', 'hdkhsfrkk@gai.cfom', 'ehf', 'esdfre', '2025-08-01 07:14:58'),
(6, 10, 'yruhrtdyfh', 'e5thu6rt@gtghm.viufg', 'ghtr', 'tey46t', '2025-08-11 06:17:42');

-- --------------------------------------------------------

--
-- Table structure for table `durability_tests`
--

CREATE TABLE `durability_tests` (
  `id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `drop_test` tinyint(1) DEFAULT NULL,
  `water_resistance` tinyint(1) DEFAULT NULL,
  `material_strength` tinyint(1) DEFAULT NULL,
  `status` enum('Pass','Fail') DEFAULT NULL,
  `remarks` text DEFAULT NULL,
  `tested_by` varchar(100) DEFAULT NULL,
  `tested_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `durability_tests`
--

INSERT INTO `durability_tests` (`id`, `product_id`, `drop_test`, `water_resistance`, `material_strength`, `status`, `remarks`, `tested_by`, `tested_at`) VALUES
(4, 13, 0, 0, 0, 'Fail', '', NULL, '2025-07-29 19:29:23'),
(5, 13, 0, 0, 1, 'Pass', 'hjh', NULL, '2025-07-29 20:04:34'),
(6, 14, 1, 1, 1, 'Pass', '', NULL, '2025-07-29 21:39:37'),
(7, 15, 1, 1, 1, 'Pass', '', NULL, '2025-07-29 22:05:02'),
(8, 16, 0, 0, 1, 'Fail', '', NULL, '2025-07-29 22:10:14'),
(9, 17, 1, 1, 1, 'Pass', 'ytki8', NULL, '2025-08-01 12:06:12'),
(10, 18, 0, 1, 1, 'Fail', 'uh5ty', NULL, '2025-08-11 11:18:37');

-- --------------------------------------------------------

--
-- Table structure for table `heat_tests`
--

CREATE TABLE `heat_tests` (
  `id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `heat_resistance` tinyint(1) DEFAULT NULL,
  `temperature_tolerance` tinyint(1) DEFAULT NULL,
  `overheating_protection` tinyint(1) DEFAULT NULL,
  `status` enum('Pass','Fail') DEFAULT NULL,
  `remarks` text DEFAULT NULL,
  `tested_by` varchar(100) DEFAULT NULL,
  `tested_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `heat_tests`
--

INSERT INTO `heat_tests` (`id`, `product_id`, `heat_resistance`, `temperature_tolerance`, `overheating_protection`, `status`, `remarks`, `tested_by`, `tested_at`) VALUES
(5, 13, 0, 1, 1, 'Fail', '', NULL, '2025-07-29 19:29:19'),
(6, 13, 1, 1, 1, 'Pass', 'jhioli', NULL, '2025-07-29 20:04:31'),
(7, 14, 1, 1, 1, 'Pass', '', NULL, '2025-07-29 21:39:28'),
(8, 15, 1, 1, 1, 'Pass', '', NULL, '2025-07-29 22:04:58'),
(9, 16, 0, 1, 1, 'Pass', '', NULL, '2025-07-29 22:10:11'),
(10, 17, 1, 1, 1, 'Pass', '456ty', NULL, '2025-08-01 12:06:06'),
(11, 18, 0, 1, 1, 'Fail', 'hytgf', NULL, '2025-08-11 11:18:33'),
(12, 19, 0, 0, 0, 'Fail', '', NULL, '2025-08-11 11:22:41');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `product_id` varchar(10) NOT NULL,
  `product_name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `product_code` varchar(20) DEFAULT NULL,
  `revision` varchar(10) DEFAULT NULL,
  `manufacture_no` varchar(10) DEFAULT NULL,
  `status` varchar(20) DEFAULT NULL,
  `remarks` text DEFAULT NULL,
  `test_type` varchar(50) DEFAULT NULL,
  `tested_by` varchar(100) DEFAULT NULL,
  `tested_at` datetime DEFAULT NULL,
  `product_image` varchar(255) DEFAULT NULL,
  `test_id` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `user_id`, `product_id`, `product_name`, `description`, `created_at`, `product_code`, `revision`, `manufacture_no`, `status`, `remarks`, `test_type`, `tested_by`, `tested_at`, `product_image`, `test_id`) VALUES
(13, 8, '8133351741', 'alisha', 'alisha', '2025-07-30 02:16:02', 'alisha', 'alisha', 'alisha', 'tested', NULL, NULL, NULL, NULL, '../uploads/prod_68898062cfe3a__2ed24c7b-8ca3-4bd9-b9fb-9f28782b2b3d.jpg', NULL),
(14, 8, '8861946722', 'edj', 'edj', '2025-07-30 04:38:28', 'edj', 'edj', 'edj', 'Passed', '', NULL, NULL, NULL, '../uploads/prod_6889a1c428456_6393a1a9e36363f52358e32cd8f3b4a5.jpg', NULL),
(15, 8, '5586219883', 'e3rfn', 'e3rfn', '2025-07-30 05:04:14', 'e3rfn', 'e3rfn', 'e3rfn', 'Pending', NULL, NULL, NULL, NULL, '../uploads/prod_6889a7ce3881a_pngtree-ms-initial-handwriting-logo-design-concept-illustration-makeup-vector-png-image_48296536.jpg', NULL),
(16, 8, '8986069758', 'dtbj,', 'dtbj,', '2025-07-30 05:09:30', 'dtbj,', 'dtbj,', 'dtbj,', 'Pending', NULL, NULL, NULL, NULL, '../uploads/prod_6889a90ade273_Blue  and White Simple Modern Web Development Instagram Post.png', NULL),
(17, 8, '8249285426', 'r4tm', 'r4tm', '2025-07-30 17:34:35', 'r4tm', 'r4tm', 'r4tm', 'Pending', NULL, NULL, NULL, NULL, '../uploads/prod_688a57ab6b429_Orange and Purple Modern Illustration Web Development Instagram Post.png', '814767031186'),
(18, 10, '8271736132', 'ftghbjkl', 'ythuj5rt', '2025-08-11 06:17:01', 'ryhg5ty', 'ytufhjtyu', 'tyjuhyt', 'Pending', NULL, NULL, NULL, NULL, '../uploads/prod_68998add6c5fb_logo.webp', '428292758145'),
(19, 10, '6036710065', 'eergtefd', 'efgters', '2025-08-11 06:20:28', 'erytge5r', '5reter', '5rytg3e5r', 'Pending', NULL, NULL, NULL, NULL, '../uploads/prod_68998bac9c7e5_logo.webp', '031091493590'),
(20, 10, '0619835230', 'getfdge', 'fhgtf', '2025-08-11 06:24:51', 'thfet', 'tefyhget', 'teyhgt', 'Pending', NULL, NULL, NULL, NULL, '../uploads/prod_68998cb320748_del logo.webp', '429756817658');

-- --------------------------------------------------------

--
-- Table structure for table `tests`
--

CREATE TABLE `tests` (
  `id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `test_id` varchar(12) DEFAULT NULL,
  `test_type` enum('Voltage','Heat','Durability') NOT NULL,
  `tester_name` varchar(100) NOT NULL,
  `result` enum('Passed','Failed') NOT NULL,
  `remarks` text DEFAULT NULL,
  `tested_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `voltage_level` varchar(255) DEFAULT NULL,
  `temperature` varchar(255) DEFAULT NULL,
  `durability_time` varchar(255) DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL,
  `tested_by` varchar(100) DEFAULT NULL,
  `voltage_tests` text DEFAULT NULL,
  `heat_tests` text DEFAULT NULL,
  `durability_tests` text DEFAULT NULL,
  `test_date` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) DEFAULT NULL,
  `role` enum('admin','manufacturer') NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `company_name` varchar(255) DEFAULT NULL,
  `profile_pic` varchar(255) DEFAULT NULL,
  `profile_picture` varchar(255) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `phone_number` varchar(20) DEFAULT NULL,
  `city` varchar(50) DEFAULT NULL,
  `country` varchar(50) DEFAULT NULL,
  `website` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `gender` varchar(10) DEFAULT NULL,
  `birthday` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `role`, `created_at`, `company_name`, `profile_pic`, `profile_picture`, `address`, `phone_number`, `city`, `country`, `website`, `phone`, `gender`, `birthday`) VALUES
(6, 'Test User', 'test@demo.com', '12345', 'manufacturer', '2025-07-12 18:22:01', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(7, '', '', '123', 'manufacturer', '2025-07-12 18:22:33', NULL, '687c3b380089b_ChatGPT Image Jul 17, 2025, 11_59_34 AM.png', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(8, 'alisha', 'alisha@gmail.com', '123', 'manufacturer', '2025-07-12 18:23:20', '', '687c45bdba939_How to draw a Girl Mask with cap -Hide Face Drawing __ Pencil sketch for beginner __ Girl drawing.jpg', NULL, '', '976421', '', '', '', '97653285', 'Male', '0000-00-00'),
(9, 'Admin', 'admin@example.com', 'admin123', 'admin', '2025-07-12 18:28:12', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(10, 'fatima', 'fatima@gmail.com', '$2y$10$q8RRYtT5rGVH2846Ns3Y4uzQEb8BLzawbjWcn.8Wkqc8X6m4kngVK', 'manufacturer', '2025-08-11 06:16:33', 'fatimaaa', '68998af715be0_del logo.webp', NULL, '', NULL, '', '', '', '0124578369', 'Female', '2024-08-15');

-- --------------------------------------------------------

--
-- Table structure for table `voltage_tests`
--

CREATE TABLE `voltage_tests` (
  `id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `voltage_level` tinyint(1) DEFAULT NULL,
  `voltage_stability` tinyint(1) DEFAULT NULL,
  `voltage_spike_protection` tinyint(1) DEFAULT NULL,
  `status` enum('Pass','Fail') DEFAULT NULL,
  `remarks` text DEFAULT NULL,
  `tested_by` varchar(100) DEFAULT NULL,
  `tested_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `voltage_tests`
--

INSERT INTO `voltage_tests` (`id`, `product_id`, `voltage_level`, `voltage_stability`, `voltage_spike_protection`, `status`, `remarks`, `tested_by`, `tested_at`) VALUES
(5, 13, 0, 1, 0, 'Pass', '', NULL, '2025-07-29 19:29:15'),
(6, 13, 0, 1, 1, 'Pass', '', NULL, '2025-07-29 20:04:26'),
(7, 14, 1, 1, 0, 'Pass', '', NULL, '2025-07-29 21:39:22'),
(8, 15, 0, 1, 1, 'Pass', '', NULL, '2025-07-29 22:04:50'),
(9, 16, 1, 1, 1, 'Pass', '', NULL, '2025-07-29 22:10:07'),
(10, 17, 1, 1, 1, 'Pass', 'ft6y', NULL, '2025-08-01 12:05:58'),
(11, 18, 0, 1, 1, 'Pass', '', NULL, '2025-08-11 11:18:29'),
(12, 19, 0, 0, 0, 'Pass', '', NULL, '2025-08-11 11:21:42'),
(13, 19, 0, 0, 0, 'Pass', '', NULL, '2025-08-11 11:22:39');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `contact_messages`
--
ALTER TABLE `contact_messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `durability_tests`
--
ALTER TABLE `durability_tests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `heat_tests`
--
ALTER TABLE `heat_tests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `product_id` (`product_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `tests`
--
ALTER TABLE `tests`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `test_id` (`test_id`),
  ADD UNIQUE KEY `test_id_2` (`test_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `voltage_tests`
--
ALTER TABLE `voltage_tests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_id` (`product_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `contact_messages`
--
ALTER TABLE `contact_messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `durability_tests`
--
ALTER TABLE `durability_tests`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `heat_tests`
--
ALTER TABLE `heat_tests`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `tests`
--
ALTER TABLE `tests`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `voltage_tests`
--
ALTER TABLE `voltage_tests`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `contact_messages`
--
ALTER TABLE `contact_messages`
  ADD CONSTRAINT `contact_messages_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `durability_tests`
--
ALTER TABLE `durability_tests`
  ADD CONSTRAINT `durability_tests_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`);

--
-- Constraints for table `heat_tests`
--
ALTER TABLE `heat_tests`
  ADD CONSTRAINT `heat_tests_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`);

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `tests`
--
ALTER TABLE `tests`
  ADD CONSTRAINT `fk_test_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `voltage_tests`
--
ALTER TABLE `voltage_tests`
  ADD CONSTRAINT `voltage_tests_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
