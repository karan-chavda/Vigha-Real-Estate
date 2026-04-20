-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 20, 2026 at 09:59 AM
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
-- Database: `vigha_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `activity_log`
--

CREATE TABLE `activity_log` (
  `log_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `action` varchar(50) NOT NULL,
  `entity_type` varchar(30) DEFAULT NULL,
  `entity_id` int(11) DEFAULT NULL,
  `description` varchar(500) DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` varchar(500) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `activity_log`
--

INSERT INTO `activity_log` (`log_id`, `user_id`, `action`, `entity_type`, `entity_id`, `description`, `ip_address`, `user_agent`, `created_at`) VALUES
(1, NULL, 'LOGIN_FAILED', NULL, NULL, 'Failed login attempt for: admin@vigha.com', '0:0:0:0:0:0:0:1', 'Mozilla&#x2F;5.0 (Windows NT 10.0; Win64; x64) AppleWebKit&#x2F;537.36 (KHTML, like Gecko) Chrome&#x2F;147.0.0.0 Safari&#x2F;537.36', '2026-04-16 01:49:22'),
(2, NULL, 'LOGIN_FAILED', NULL, NULL, 'Failed login attempt for: admin@vigha.com', '0:0:0:0:0:0:0:1', 'Mozilla&#x2F;5.0 (Windows NT 10.0; Win64; x64) AppleWebKit&#x2F;537.36 (KHTML, like Gecko) Chrome&#x2F;147.0.0.0 Safari&#x2F;537.36', '2026-04-16 01:49:28'),
(3, NULL, 'LOGIN_FAILED', NULL, NULL, 'Failed login attempt for: admin@vigha.com', '0:0:0:0:0:0:0:1', 'Mozilla&#x2F;5.0 (Windows NT 10.0; Win64; x64) AppleWebKit&#x2F;537.36 (KHTML, like Gecko) Chrome&#x2F;147.0.0.0 Safari&#x2F;537.36', '2026-04-16 01:54:15'),
(4, 1, 'LOGIN', NULL, NULL, 'Logged in successfully', '0:0:0:0:0:0:0:1', 'Mozilla&#x2F;5.0 (Windows NT 10.0; Win64; x64) AppleWebKit&#x2F;537.36 (KHTML, like Gecko) Chrome&#x2F;147.0.0.0 Safari&#x2F;537.36', '2026-04-16 01:56:31'),
(5, 1, 'LOGOUT', NULL, NULL, 'User logged out', '0:0:0:0:0:0:0:1', 'Mozilla&#x2F;5.0 (Windows NT 10.0; Win64; x64) AppleWebKit&#x2F;537.36 (KHTML, like Gecko) Chrome&#x2F;147.0.0.0 Safari&#x2F;537.36', '2026-04-16 01:56:50'),
(6, 2, 'REGISTER', NULL, NULL, 'New user registered: karanchavda11388@gmail.com', '0:0:0:0:0:0:0:1', 'Mozilla&#x2F;5.0 (Windows NT 10.0; Win64; x64) AppleWebKit&#x2F;537.36 (KHTML, like Gecko) Chrome&#x2F;147.0.0.0 Safari&#x2F;537.36', '2026-04-16 01:57:26'),
(7, 2, 'LOGIN', NULL, NULL, 'Logged in successfully', '0:0:0:0:0:0:0:1', 'Mozilla&#x2F;5.0 (Windows NT 10.0; Win64; x64) AppleWebKit&#x2F;537.36 (KHTML, like Gecko) Chrome&#x2F;147.0.0.0 Safari&#x2F;537.36', '2026-04-16 01:58:15'),
(8, 1, 'LOGIN', NULL, NULL, 'Logged in successfully', '0:0:0:0:0:0:0:1', 'Mozilla&#x2F;5.0 (Windows NT 10.0; Win64; x64) AppleWebKit&#x2F;537.36 (KHTML, like Gecko) Chrome&#x2F;147.0.0.0 Safari&#x2F;537.36', '2026-04-16 02:01:42'),
(9, 1, 'LOGOUT', NULL, NULL, 'User logged out', '0:0:0:0:0:0:0:1', 'Mozilla&#x2F;5.0 (Windows NT 10.0; Win64; x64) AppleWebKit&#x2F;537.36 (KHTML, like Gecko) Chrome&#x2F;147.0.0.0 Safari&#x2F;537.36', '2026-04-16 02:01:49'),
(10, 2, 'LOGIN', NULL, NULL, 'Logged in successfully', '0:0:0:0:0:0:0:1', 'Mozilla&#x2F;5.0 (Windows NT 10.0; Win64; x64) AppleWebKit&#x2F;537.36 (KHTML, like Gecko) Chrome&#x2F;147.0.0.0 Safari&#x2F;537.36', '2026-04-16 02:01:52'),
(11, 2, 'LOGIN', NULL, NULL, 'Logged in successfully', '0:0:0:0:0:0:0:1', 'Mozilla&#x2F;5.0 (Windows NT 10.0; Win64; x64) AppleWebKit&#x2F;537.36 (KHTML, like Gecko) Chrome&#x2F;147.0.0.0 Safari&#x2F;537.36', '2026-04-16 02:03:01'),
(12, 2, 'LOGIN', NULL, NULL, 'Logged in successfully', '0:0:0:0:0:0:0:1', 'Mozilla&#x2F;5.0 (Windows NT 10.0; Win64; x64) AppleWebKit&#x2F;537.36 (KHTML, like Gecko) Chrome&#x2F;147.0.0.0 Safari&#x2F;537.36', '2026-04-16 02:11:03'),
(13, 2, 'CREATE_PROPERTY', 'property', 1, 'Created property: Kural Vista', '0:0:0:0:0:0:0:1', 'Mozilla&#x2F;5.0 (Windows NT 10.0; Win64; x64) AppleWebKit&#x2F;537.36 (KHTML, like Gecko) Chrome&#x2F;147.0.0.0 Safari&#x2F;537.36', '2026-04-16 02:12:46'),
(14, 2, 'LOGIN', NULL, NULL, 'Logged in successfully', '0:0:0:0:0:0:0:1', 'Mozilla&#x2F;5.0 (Windows NT 10.0; Win64; x64) AppleWebKit&#x2F;537.36 (KHTML, like Gecko) Chrome&#x2F;147.0.0.0 Safari&#x2F;537.36', '2026-04-16 02:53:26'),
(15, 2, 'VIEW_PROPERTY', 'property', 1, 'Viewed property: Kural Vista', '0:0:0:0:0:0:0:1', 'Mozilla&#x2F;5.0 (Windows NT 10.0; Win64; x64) AppleWebKit&#x2F;537.36 (KHTML, like Gecko) Chrome&#x2F;147.0.0.0 Safari&#x2F;537.36', '2026-04-16 02:53:33'),
(16, 3, 'REGISTER', NULL, NULL, 'New user registered: iditasinhaa@gmail.com', '0:0:0:0:0:0:0:1', 'Mozilla&#x2F;5.0 (Windows NT 10.0; Win64; x64) AppleWebKit&#x2F;537.36 (KHTML, like Gecko) Chrome&#x2F;147.0.0.0 Safari&#x2F;537.36', '2026-04-16 02:55:32'),
(17, 2, 'VIEW_PROPERTY', 'property', 1, 'Viewed property: Kural Vista', '0:0:0:0:0:0:0:1', 'Mozilla&#x2F;5.0 (Windows NT 10.0; Win64; x64) AppleWebKit&#x2F;537.36 (KHTML, like Gecko) Chrome&#x2F;147.0.0.0 Safari&#x2F;537.36', '2026-04-16 02:55:44'),
(18, 2, 'VIEW_PROPERTY', 'property', 1, 'Viewed property: Kural Vista', '0:0:0:0:0:0:0:1', 'Mozilla&#x2F;5.0 (Windows NT 10.0; Win64; x64) AppleWebKit&#x2F;537.36 (KHTML, like Gecko) Chrome&#x2F;147.0.0.0 Safari&#x2F;537.36', '2026-04-16 02:55:54'),
(19, 1, 'LOGIN', NULL, NULL, 'Logged in successfully', '0:0:0:0:0:0:0:1', 'Mozilla&#x2F;5.0 (Windows NT 10.0; Win64; x64) AppleWebKit&#x2F;537.36 (KHTML, like Gecko) Chrome&#x2F;147.0.0.0 Safari&#x2F;537.36', '2026-04-16 03:49:39'),
(20, 2, 'LOGIN', NULL, NULL, 'Logged in successfully', '0:0:0:0:0:0:0:1', 'Mozilla&#x2F;5.0 (Windows NT 10.0; Win64; x64) AppleWebKit&#x2F;537.36 (KHTML, like Gecko) Chrome&#x2F;147.0.0.0 Safari&#x2F;537.36', '2026-04-16 03:50:43'),
(21, NULL, 'LOGIN_FAILED', NULL, NULL, 'Failed login attempt for: iditasinhaa@gmail.com', '0:0:0:0:0:0:0:1', 'Mozilla&#x2F;5.0 (Windows NT 10.0; Win64; x64) AppleWebKit&#x2F;537.36 (KHTML, like Gecko) Chrome&#x2F;147.0.0.0 Safari&#x2F;537.36', '2026-04-16 03:51:35'),
(22, 3, 'LOGIN', NULL, NULL, 'Logged in successfully', '0:0:0:0:0:0:0:1', 'Mozilla&#x2F;5.0 (Windows NT 10.0; Win64; x64) AppleWebKit&#x2F;537.36 (KHTML, like Gecko) Chrome&#x2F;147.0.0.0 Safari&#x2F;537.36', '2026-04-16 03:51:48'),
(23, 1, 'LOGIN', NULL, NULL, 'Logged in successfully', '0:0:0:0:0:0:0:1', 'Mozilla&#x2F;5.0 (Windows NT 10.0; Win64; x64) AppleWebKit&#x2F;537.36 (KHTML, like Gecko) Chrome&#x2F;147.0.0.0 Safari&#x2F;537.36', '2026-04-18 07:19:37'),
(24, 2, 'LOGIN', NULL, NULL, 'Logged in successfully', '0:0:0:0:0:0:0:1', 'Mozilla&#x2F;5.0 (Windows NT 10.0; Win64; x64) AppleWebKit&#x2F;537.36 (KHTML, like Gecko) Chrome&#x2F;147.0.0.0 Safari&#x2F;537.36', '2026-04-18 07:20:01'),
(25, 2, 'VIEW_PROPERTY', 'property', 1, 'Viewed property: Kural Vista', '0:0:0:0:0:0:0:1', 'Mozilla&#x2F;5.0 (Windows NT 10.0; Win64; x64) AppleWebKit&#x2F;537.36 (KHTML, like Gecko) Chrome&#x2F;147.0.0.0 Safari&#x2F;537.36', '2026-04-18 07:20:05'),
(26, 2, 'VIEW_PROPERTY', 'property', 1, 'Viewed property: Kural Vista', '0:0:0:0:0:0:0:1', 'Mozilla&#x2F;5.0 (Windows NT 10.0; Win64; x64) AppleWebKit&#x2F;537.36 (KHTML, like Gecko) Chrome&#x2F;147.0.0.0 Safari&#x2F;537.36', '2026-04-18 07:20:11'),
(27, 3, 'LOGIN', NULL, NULL, 'Logged in successfully', '0:0:0:0:0:0:0:1', 'Mozilla&#x2F;5.0 (Windows NT 10.0; Win64; x64) AppleWebKit&#x2F;537.36 (KHTML, like Gecko) Chrome&#x2F;147.0.0.0 Safari&#x2F;537.36', '2026-04-18 07:20:29'),
(28, 3, 'VIEW_PROPERTY', 'property', 1, 'Viewed property: Kural Vista', '0:0:0:0:0:0:0:1', 'Mozilla&#x2F;5.0 (Windows NT 10.0; Win64; x64) AppleWebKit&#x2F;537.36 (KHTML, like Gecko) Chrome&#x2F;147.0.0.0 Safari&#x2F;537.36', '2026-04-18 07:20:31'),
(29, 3, 'VIEW_PROPERTY', 'property', 1, 'Viewed property: Kural Vista', '0:0:0:0:0:0:0:1', 'Mozilla&#x2F;5.0 (Windows NT 10.0; Win64; x64) AppleWebKit&#x2F;537.36 (KHTML, like Gecko) Chrome&#x2F;147.0.0.0 Safari&#x2F;537.36', '2026-04-18 07:20:34'),
(30, 1, 'LOGOUT', NULL, NULL, 'User logged out', '0:0:0:0:0:0:0:1', 'Mozilla&#x2F;5.0 (Windows NT 10.0; Win64; x64) AppleWebKit&#x2F;537.36 (KHTML, like Gecko) Chrome&#x2F;147.0.0.0 Safari&#x2F;537.36', '2026-04-18 07:59:38'),
(31, 2, 'LOGIN', NULL, NULL, 'Logged in successfully', '0:0:0:0:0:0:0:1', 'Mozilla&#x2F;5.0 (Windows NT 10.0; Win64; x64) AppleWebKit&#x2F;537.36 (KHTML, like Gecko) Chrome&#x2F;147.0.0.0 Safari&#x2F;537.36', '2026-04-18 07:59:44'),
(32, 1, 'LOGIN', NULL, NULL, 'Logged in successfully', '0:0:0:0:0:0:0:1', 'Mozilla&#x2F;5.0 (Windows NT 10.0; Win64; x64) AppleWebKit&#x2F;537.36 (KHTML, like Gecko) Chrome&#x2F;147.0.0.0 Safari&#x2F;537.36', '2026-04-18 14:09:24'),
(33, 2, 'LOGIN', NULL, NULL, 'Logged in successfully', '0:0:0:0:0:0:0:1', 'Mozilla&#x2F;5.0 (Windows NT 10.0; Win64; x64) AppleWebKit&#x2F;537.36 (KHTML, like Gecko) Chrome&#x2F;147.0.0.0 Safari&#x2F;537.36', '2026-04-18 14:10:09'),
(34, 2, 'VIEW_PROPERTY', 'property', 1, 'Viewed property: Kural Vista', '0:0:0:0:0:0:0:1', 'Mozilla&#x2F;5.0 (Windows NT 10.0; Win64; x64) AppleWebKit&#x2F;537.36 (KHTML, like Gecko) Chrome&#x2F;147.0.0.0 Safari&#x2F;537.36', '2026-04-18 14:10:13'),
(35, 3, 'LOGIN', NULL, NULL, 'Logged in successfully', '0:0:0:0:0:0:0:1', 'Mozilla&#x2F;5.0 (Windows NT 10.0; Win64; x64) AppleWebKit&#x2F;537.36 (KHTML, like Gecko) Chrome&#x2F;147.0.0.0 Safari&#x2F;537.36', '2026-04-18 14:10:32'),
(36, 3, 'VIEW_PROPERTY', 'property', 1, 'Viewed property: Kural Vista', '0:0:0:0:0:0:0:1', 'Mozilla&#x2F;5.0 (Windows NT 10.0; Win64; x64) AppleWebKit&#x2F;537.36 (KHTML, like Gecko) Chrome&#x2F;147.0.0.0 Safari&#x2F;537.36', '2026-04-18 14:10:49'),
(37, 3, 'LOGIN', NULL, NULL, 'Logged in successfully', '0:0:0:0:0:0:0:1', 'Mozilla&#x2F;5.0 (Windows NT 10.0; Win64; x64) AppleWebKit&#x2F;537.36 (KHTML, like Gecko) Chrome&#x2F;147.0.0.0 Safari&#x2F;537.36', '2026-04-18 14:13:28'),
(38, 1, 'LOGIN', NULL, NULL, 'Logged in successfully', '0:0:0:0:0:0:0:1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-20 04:59:32'),
(39, 1, 'LOGIN', NULL, NULL, 'Logged in successfully', '0:0:0:0:0:0:0:1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-20 05:00:18'),
(40, 2, 'LOGIN', NULL, NULL, 'Logged in successfully', '0:0:0:0:0:0:0:1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-20 05:00:54'),
(41, 2, 'CREATE_PROPERTY', 'property', 2, 'Created property: Penthouse', '0:0:0:0:0:0:0:1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-20 05:04:53'),
(42, 2, 'VIEW_PROPERTY', 'property', 2, 'Viewed property: Penthouse', '0:0:0:0:0:0:0:1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-20 05:06:07'),
(43, 3, 'LOGIN', NULL, NULL, 'Logged in successfully', '0:0:0:0:0:0:0:1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-20 05:08:01'),
(44, 3, 'VIEW_PROPERTY', 'property', 2, 'Viewed property: Penthouse', '0:0:0:0:0:0:0:1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-20 05:08:11'),
(45, 3, 'SEND_INQUIRY', 'property', 2, 'Sent inquiry for: Penthouse', '0:0:0:0:0:0:0:1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-20 05:08:23'),
(46, 3, 'VIEW_PROPERTY', 'property', 2, 'Viewed property: Penthouse', '0:0:0:0:0:0:0:1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-20 05:08:23'),
(47, 3, 'SCHEDULE_VISIT', 'property', 2, 'Scheduled visit for: Penthouse', '0:0:0:0:0:0:0:1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-20 05:09:14'),
(48, 3, 'VIEW_PROPERTY', 'property', 2, 'Viewed property: Penthouse', '0:0:0:0:0:0:0:1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-20 05:09:14'),
(49, 3, 'VIEW_PROPERTY', 'property', 2, 'Viewed property: Penthouse', '0:0:0:0:0:0:0:1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-20 05:09:45'),
(50, 3, 'VIEW_PROPERTY', 'property', 2, 'Viewed property: Penthouse', '0:0:0:0:0:0:0:1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-20 05:10:13'),
(51, 1, 'LOGIN', NULL, NULL, 'Logged in successfully', '0:0:0:0:0:0:0:1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-20 07:30:00'),
(52, 2, 'LOGIN', NULL, NULL, 'Logged in successfully', '0:0:0:0:0:0:0:1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-20 07:30:39'),
(53, 2, 'CREATE_PROPERTY', 'property', 3, 'Created property: Beverly Estate', '0:0:0:0:0:0:0:1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-20 07:34:48'),
(54, 3, 'LOGIN', NULL, NULL, 'Logged in successfully', '0:0:0:0:0:0:0:1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-20 07:35:18'),
(55, 3, 'VIEW_PROPERTY', 'property', 3, 'Viewed property: Beverly Estate', '0:0:0:0:0:0:0:1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-20 07:35:37'),
(56, 3, 'VIEW_PROPERTY', 'property', 3, 'Viewed property: Beverly Estate', '0:0:0:0:0:0:0:1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-20 07:35:49'),
(57, 2, 'VIEW_PROPERTY', 'property', 3, 'Viewed property: Beverly Estate', '0:0:0:0:0:0:0:1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-20 07:38:37'),
(58, 2, 'VIEW_PROPERTY', 'property', 3, 'Viewed property: Beverly Estate', '0:0:0:0:0:0:0:1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-20 07:38:41'),
(59, 2, 'VIEW_PROPERTY', 'property', 3, 'Viewed property: Beverly Estate', '0:0:0:0:0:0:0:1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-20 07:38:56');

-- --------------------------------------------------------

--
-- Table structure for table `area_units`
--

CREATE TABLE `area_units` (
  `unit_id` int(11) NOT NULL,
  `unit_name` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `area_units`
--

INSERT INTO `area_units` (`unit_id`, `unit_name`) VALUES
(3, 'Acre'),
(7, 'Cent'),
(6, 'Guntha'),
(4, 'Hectare'),
(8, 'Kanal'),
(1, 'sq ft'),
(2, 'sq m'),
(5, 'Vigha');

-- --------------------------------------------------------

--
-- Table structure for table `brokers`
--

CREATE TABLE `brokers` (
  `broker_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `agency_name` varchar(100) NOT NULL,
  `is_verified` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `brokers`
--

INSERT INTO `brokers` (`broker_id`, `user_id`, `agency_name`, `is_verified`, `created_at`) VALUES
(1, 2, 'Alpago', 0, '2026-04-16 01:57:26');

-- --------------------------------------------------------

--
-- Table structure for table `broker_reviews`
--

CREATE TABLE `broker_reviews` (
  `review_id` int(11) NOT NULL,
  `broker_user_id` int(11) NOT NULL,
  `reviewer_id` int(11) NOT NULL,
  `rating` int(11) NOT NULL,
  `review_text` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `buy_requirements`
--

CREATE TABLE `buy_requirements` (
  `requirement_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `land_type_id` int(11) DEFAULT NULL,
  `preferred_name` varchar(100) DEFAULT NULL,
  `target_zone` varchar(100) DEFAULT NULL,
  `additional_requirements` text DEFAULT NULL,
  `country_id` int(11) DEFAULT NULL,
  `sp_id` int(11) DEFAULT NULL,
  `city_id` int(11) DEFAULT NULL,
  `locality_id` int(11) DEFAULT NULL,
  `area_unit_id` int(11) DEFAULT NULL,
  `min_area` decimal(10,2) DEFAULT NULL,
  `max_area` decimal(10,2) DEFAULT NULL,
  `currency_code` varchar(5) DEFAULT 'INR',
  `min_budget` decimal(15,2) DEFAULT NULL,
  `max_budget` decimal(15,2) DEFAULT NULL,
  `road_type_id` int(11) DEFAULT NULL,
  `notes_for_broker` text DEFAULT NULL,
  `status` varchar(20) DEFAULT 'ACTIVE',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `buy_requirement_features`
--

CREATE TABLE `buy_requirement_features` (
  `requirement_id` int(11) NOT NULL,
  `feature_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `chat_conversations`
--

CREATE TABLE `chat_conversations` (
  `conversation_id` int(11) NOT NULL,
  `user1_id` int(11) NOT NULL,
  `user2_id` int(11) NOT NULL,
  `last_message_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `chat_messages`
--

CREATE TABLE `chat_messages` (
  `message_id` int(11) NOT NULL,
  `conversation_id` int(11) NOT NULL,
  `sender_id` int(11) NOT NULL,
  `content` text NOT NULL,
  `message_type` varchar(20) DEFAULT 'TEXT',
  `is_read` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cities`
--

CREATE TABLE `cities` (
  `city_id` int(11) NOT NULL,
  `city_name` varchar(100) NOT NULL,
  `sp_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cities`
--

INSERT INTO `cities` (`city_id`, `city_name`, `sp_id`) VALUES
(40, 'Abu Dhabi City', 22),
(1, 'Ahmedabad', 1),
(32, 'Austin', 13),
(13, 'Bangalore', 4),
(49, 'Berlin City', 33),
(38, 'Birmingham', 18),
(29, 'Buffalo', 12),
(15, 'Chennai', 5),
(16, 'Coimbatore', 5),
(31, 'Dallas', 13),
(39, 'Dubai City', 21),
(5, 'Gandhinagar', 1),
(30, 'Houston', 13),
(20, 'Hyderabad', 8),
(10, 'Jaipur', 3),
(52, 'Jeddah', 38),
(12, 'Jodhpur', 3),
(53, 'Kathmandu', 40),
(22, 'Kochi', 10),
(21, 'Kolkata', 9),
(36, 'London', 18),
(24, 'Los Angeles', 11),
(18, 'Lucknow', 7),
(37, 'Manchester', 18),
(46, 'Melbourne', 29),
(33, 'Miami', 14),
(6, 'Mumbai', 2),
(48, 'Munich', 32),
(14, 'Mysore', 4),
(8, 'Nagpur', 2),
(9, 'Nashik', 2),
(17, 'New Delhi', 6),
(28, 'New York City', 12),
(45, 'Newcastle', 28),
(19, 'Noida', 7),
(34, 'Orlando', 14),
(42, 'Ottawa', 24),
(50, 'Paris', 35),
(7, 'Pune', 2),
(4, 'Rajkot', 1),
(51, 'Riyadh', 37),
(26, 'San Diego', 11),
(25, 'San Francisco', 11),
(27, 'San Jose', 11),
(47, 'Singapore City', 31),
(2, 'Surat', 1),
(44, 'Sydney', 28),
(35, 'Tampa', 14),
(23, 'Thiruvananthapuram', 10),
(41, 'Toronto', 24),
(11, 'Udaipur', 3),
(3, 'Vadodara', 1),
(43, 'Vancouver', 25);

-- --------------------------------------------------------

--
-- Table structure for table `countries`
--

CREATE TABLE `countries` (
  `country_id` int(11) NOT NULL,
  `country_name` varchar(100) NOT NULL,
  `country_code` varchar(3) NOT NULL,
  `currency_code` varchar(5) DEFAULT 'USD',
  `currency_symbol` varchar(5) DEFAULT '$',
  `phone_code` varchar(6) DEFAULT '+1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `countries`
--

INSERT INTO `countries` (`country_id`, `country_name`, `country_code`, `currency_code`, `currency_symbol`, `phone_code`) VALUES
(1, 'India', 'IN', 'INR', '₹', '+91'),
(2, 'United States', 'US', 'USD', '$', '+1'),
(3, 'United Kingdom', 'GB', 'GBP', '£', '+44'),
(4, 'United Arab Emirates', 'AE', 'AED', 'د.إ', '+971'),
(5, 'Canada', 'CA', 'CAD', 'C$', '+1'),
(6, 'Australia', 'AU', 'AUD', 'A$', '+61'),
(7, 'Singapore', 'SG', 'SGD', 'S$', '+65'),
(8, 'Germany', 'DE', 'EUR', '€', '+49'),
(9, 'France', 'FR', 'EUR', '€', '+33'),
(10, 'Saudi Arabia', 'SA', 'SAR', '﷼', '+966'),
(11, 'Qatar', 'QA', 'QAR', '﷼', '+974'),
(12, 'Malaysia', 'MY', 'MYR', 'RM', '+60'),
(13, 'South Africa', 'ZA', 'ZAR', 'R', '+27'),
(14, 'Nepal', 'NP', 'NPR', 'रू', '+977'),
(15, 'Sri Lanka', 'LK', 'LKR', 'Rs', '+94'),
(16, 'Japan', 'JP', 'JPY', '¥', '+81'),
(17, 'Thailand', 'TH', 'THB', '฿', '+66');

-- --------------------------------------------------------

--
-- Table structure for table `document_access`
--

CREATE TABLE `document_access` (
  `access_id` int(11) NOT NULL,
  `document_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `granted_by` int(11) NOT NULL,
  `granted_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `favorites`
--

CREATE TABLE `favorites` (
  `favorite_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `property_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `features`
--

CREATE TABLE `features` (
  `feature_id` int(11) NOT NULL,
  `feature_name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `features`
--

INSERT INTO `features` (`feature_id`, `feature_name`) VALUES
(13, 'CCTV'),
(1, 'Electricity'),
(12, 'Elevator'),
(6, 'Farm House'),
(3, 'Fencing'),
(15, 'Furnished'),
(10, 'Garden'),
(4, 'Irrigation'),
(7, 'Near Highway'),
(8, 'Parking'),
(14, 'Power Backup'),
(5, 'Road Access'),
(9, 'Security'),
(11, 'Swimming Pool'),
(2, 'Water Supply');

-- --------------------------------------------------------

--
-- Table structure for table `land_types`
--

CREATE TABLE `land_types` (
  `land_type_id` int(11) NOT NULL,
  `type_name` varchar(50) NOT NULL,
  `icon_name` varchar(50) DEFAULT 'terrain'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `land_types`
--

INSERT INTO `land_types` (`land_type_id`, `type_name`, `icon_name`) VALUES
(1, 'Residential', 'home'),
(2, 'Commercial', 'storefront'),
(3, 'Agricultural', 'agriculture'),
(4, 'Industrial', 'factory'),
(5, 'Mixed Use', 'domain'),
(6, 'Vacant Land', 'landscape');

-- --------------------------------------------------------

--
-- Table structure for table `languages`
--

CREATE TABLE `languages` (
  `lang_id` int(11) NOT NULL,
  `lang_code` varchar(5) NOT NULL,
  `lang_name` varchar(30) NOT NULL,
  `native_name` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `languages`
--

INSERT INTO `languages` (`lang_id`, `lang_code`, `lang_name`, `native_name`) VALUES
(1, 'en', 'English', 'English'),
(2, 'hi', 'Hindi', 'हिंदी'),
(3, 'gu', 'Gujarati', 'ગુજરાતી');

-- --------------------------------------------------------

--
-- Table structure for table `localities`
--

CREATE TABLE `localities` (
  `locality_id` int(11) NOT NULL,
  `locality_name` varchar(100) NOT NULL,
  `city_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `localities`
--

INSERT INTO `localities` (`locality_id`, `locality_name`, `city_id`) VALUES
(12, 'Adajan', 2),
(14, 'Andheri', 6),
(15, 'Bandra', 6),
(21, 'Beverly Hills', 26),
(38, 'Bondi', 46),
(1, 'Bopal', 1),
(25, 'Brooklyn', 30),
(10, 'Chandkheda', 1),
(28, 'Chelsea', 38),
(30, 'Downtown Dubai', 41),
(34, 'Downtown Toronto', 43),
(31, 'Dubai Marina', 41),
(9, 'Gota', 1),
(19, 'Hinjawadi', 7),
(22, 'Hollywood', 26),
(33, 'JBR', 41),
(29, 'Kensington', 38),
(20, 'Kharadi', 7),
(18, 'Koregaon Park', 7),
(24, 'Manhattan', 30),
(35, 'North York', 43),
(32, 'Palm Jumeirah', 41),
(39, 'Parramatta', 46),
(13, 'Piplod', 2),
(17, 'Powai', 6),
(7, 'Prahlad Nagar', 1),
(26, 'Queens', 30),
(3, 'Sanand', 1),
(23, 'Santa Monica', 26),
(5, 'Satellite', 1),
(36, 'Scarborough', 43),
(4, 'SG Highway', 1),
(2, 'Shela', 1),
(37, 'Surry Hills', 46),
(8, 'Thaltej', 1),
(6, 'Vastrapur', 1),
(11, 'Vesu', 2),
(27, 'Westminster', 38),
(16, 'Worli', 6);

-- --------------------------------------------------------

--
-- Table structure for table `login_attempts`
--

CREATE TABLE `login_attempts` (
  `attempt_id` int(11) NOT NULL,
  `ip_address` varchar(45) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `success` tinyint(1) DEFAULT 0,
  `attempted_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `login_attempts`
--

INSERT INTO `login_attempts` (`attempt_id`, `ip_address`, `email`, `success`, `attempted_at`) VALUES
(1, '0:0:0:0:0:0:0:1', 'admin@vigha.com', 0, '2026-04-16 01:49:22'),
(2, '0:0:0:0:0:0:0:1', 'admin@vigha.com', 0, '2026-04-16 01:49:28'),
(3, '0:0:0:0:0:0:0:1', 'admin@vigha.com', 0, '2026-04-16 01:54:15'),
(4, '0:0:0:0:0:0:0:1', 'admin@vigha.com', 1, '2026-04-16 01:56:31'),
(5, '0:0:0:0:0:0:0:1', 'karanchavda11388@gmail.com', 1, '2026-04-16 01:58:15'),
(6, '0:0:0:0:0:0:0:1', 'admin@vigha.com', 1, '2026-04-16 02:01:42'),
(7, '0:0:0:0:0:0:0:1', 'karanchavda11388@gmail.com', 1, '2026-04-16 02:01:52'),
(8, '0:0:0:0:0:0:0:1', 'karanchavda11388@gmail.com', 1, '2026-04-16 02:03:01'),
(9, '0:0:0:0:0:0:0:1', 'karanchavda11388@gmail.com', 1, '2026-04-16 02:11:03'),
(10, '0:0:0:0:0:0:0:1', 'karanchavda11388@gmail.com', 1, '2026-04-16 02:53:26'),
(11, '0:0:0:0:0:0:0:1', 'admin@vigha.com', 1, '2026-04-16 03:49:39'),
(12, '0:0:0:0:0:0:0:1', 'karanchavda11388@gmail.com', 1, '2026-04-16 03:50:43'),
(13, '0:0:0:0:0:0:0:1', 'iditasinhaa@gmail.com', 0, '2026-04-16 03:51:35'),
(14, '0:0:0:0:0:0:0:1', 'iditasinhaa@gmail.com', 1, '2026-04-16 03:51:48'),
(15, '0:0:0:0:0:0:0:1', 'admin@vigha.com', 1, '2026-04-18 07:19:37'),
(16, '0:0:0:0:0:0:0:1', 'karanchavda11388@gmail.com', 1, '2026-04-18 07:20:01'),
(17, '0:0:0:0:0:0:0:1', 'iditasinhaa@gmail.com', 1, '2026-04-18 07:20:29'),
(18, '0:0:0:0:0:0:0:1', 'karanchavda11388@gmail.com', 1, '2026-04-18 07:59:44'),
(19, '0:0:0:0:0:0:0:1', 'admin@vigha.com', 1, '2026-04-18 14:09:24'),
(20, '0:0:0:0:0:0:0:1', 'karanchavda11388@gmail.com', 1, '2026-04-18 14:10:09'),
(21, '0:0:0:0:0:0:0:1', 'iditasinhaa@gmail.com', 1, '2026-04-18 14:10:32'),
(22, '0:0:0:0:0:0:0:1', 'iditasinhaa@gmail.com', 1, '2026-04-18 14:13:28'),
(23, '0:0:0:0:0:0:0:1', 'admin@vigha.com', 1, '2026-04-20 04:59:32'),
(24, '0:0:0:0:0:0:0:1', 'admin@vigha.com', 1, '2026-04-20 05:00:18'),
(25, '0:0:0:0:0:0:0:1', 'karanchavda11388@gmail.com', 1, '2026-04-20 05:00:54'),
(26, '0:0:0:0:0:0:0:1', 'iditasinhaa@gmail.com', 1, '2026-04-20 05:08:01'),
(27, '0:0:0:0:0:0:0:1', 'admin@vigha.com', 1, '2026-04-20 07:30:00'),
(28, '0:0:0:0:0:0:0:1', 'karanchavda11388@gmail.com', 1, '2026-04-20 07:30:39'),
(29, '0:0:0:0:0:0:0:1', 'iditasinhaa@gmail.com', 1, '2026-04-20 07:35:18');

-- --------------------------------------------------------

--
-- Table structure for table `matches`
--

CREATE TABLE `matches` (
  `match_id` int(11) NOT NULL,
  `requirement_id` int(11) NOT NULL,
  `property_id` int(11) NOT NULL,
  `match_score` decimal(5,2) DEFAULT 0.00,
  `status` varchar(20) DEFAULT 'NEW',
  `buyer_status` varchar(20) DEFAULT 'NEW',
  `seller_status` varchar(20) DEFAULT 'NEW',
  `notified_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `negotiation_offers`
--

CREATE TABLE `negotiation_offers` (
  `offer_id` int(11) NOT NULL,
  `negotiation_id` int(11) NOT NULL,
  `offered_by` int(11) NOT NULL,
  `amount` decimal(15,2) NOT NULL,
  `message` text DEFAULT NULL,
  `status` varchar(20) DEFAULT 'PENDING',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `negotiation_offers`
--

INSERT INTO `negotiation_offers` (`offer_id`, `negotiation_id`, `offered_by`, `amount`, `message`, `status`, `created_at`) VALUES
(1, 1, 3, 47500000.00, '', 'PENDING', '2026-04-20 05:10:43');

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `notification_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `notif_type` varchar(30) NOT NULL,
  `title` varchar(200) NOT NULL,
  `message` varchar(500) DEFAULT NULL,
  `link` varchar(300) DEFAULT NULL,
  `is_read` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`notification_id`, `user_id`, `notif_type`, `title`, `message`, `link`, `is_read`, `created_at`) VALUES
(1, 2, 'New Inquiry', 'Idita Sinha sent an inquiry about Penthouse', 'mail', '/user/inquiries/inbox', 0, '2026-04-20 05:08:23'),
(2, 2, 'Visit Request', 'Idita Sinha wants to visit Penthouse', 'event', '/user/visits/my-visits', 0, '2026-04-20 05:09:14'),
(3, 2, 'Price Offer', 'Idita Sinha made an offer on Penthouse', 'payments', '/user/negotiations/view?id=1', 0, '2026-04-20 05:10:43');

-- --------------------------------------------------------

--
-- Table structure for table `price_negotiations`
--

CREATE TABLE `price_negotiations` (
  `negotiation_id` int(11) NOT NULL,
  `property_id` int(11) NOT NULL,
  `buyer_id` int(11) NOT NULL,
  `seller_id` int(11) NOT NULL,
  `status` varchar(20) DEFAULT 'OPEN',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `price_negotiations`
--

INSERT INTO `price_negotiations` (`negotiation_id`, `property_id`, `buyer_id`, `seller_id`, `status`, `created_at`, `updated_at`) VALUES
(1, 2, 3, 2, 'OPEN', '2026-04-20 05:10:43', '2026-04-20 05:10:43');

-- --------------------------------------------------------

--
-- Table structure for table `properties`
--

CREATE TABLE `properties` (
  `property_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `land_type_id` int(11) NOT NULL,
  `property_name` varchar(200) NOT NULL,
  `survey_number` varchar(50) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `country_id` int(11) DEFAULT NULL,
  `sp_id` int(11) DEFAULT NULL,
  `city_id` int(11) DEFAULT NULL,
  `locality_id` int(11) DEFAULT NULL,
  `address_line` varchar(300) DEFAULT NULL,
  `currency_code` varchar(5) DEFAULT 'INR',
  `currency_symbol` varchar(5) DEFAULT '₹',
  `asking_price` decimal(15,2) DEFAULT 0.00,
  `is_negotiable` tinyint(1) DEFAULT 1,
  `latitude` decimal(10,8) DEFAULT NULL,
  `longitude` decimal(11,8) DEFAULT NULL,
  `view_count` int(11) DEFAULT 0,
  `status` varchar(20) DEFAULT 'PENDING_REVIEW',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `properties`
--

INSERT INTO `properties` (`property_id`, `user_id`, `land_type_id`, `property_name`, `survey_number`, `description`, `country_id`, `sp_id`, `city_id`, `locality_id`, `address_line`, `currency_code`, `currency_symbol`, `asking_price`, `is_negotiable`, `latitude`, `longitude`, `view_count`, `status`, `created_at`, `updated_at`) VALUES
(1, 2, 1, 'Kural Vista', '123', 'sdasd', 4, 21, 39, NULL, 'Palm Jumeirah', 'USD', '$', 70000000.00, 1, NULL, NULL, 9, 'ACTIVE', '2026-04-16 02:12:46', '2026-04-18 14:10:49'),
(2, 2, 1, 'Penthouse', '27', 'Sea Facing', 2, 14, 33, NULL, 'Near Star Island', 'USD', '$', 49999810.00, 1, NULL, NULL, 6, 'ACTIVE', '2026-04-20 05:04:53', '2026-04-20 05:10:13'),
(3, 2, 1, 'Beverly Estate', '74', 'Mansion on Beverly Hills', 2, 11, 24, NULL, 'Overlooking LA from Beverly Hills', 'USD', '$', 74000000.00, 1, NULL, NULL, 5, 'ACTIVE', '2026-04-20 07:34:48', '2026-04-20 07:38:55');

-- --------------------------------------------------------

--
-- Table structure for table `property_areas`
--

CREATE TABLE `property_areas` (
  `area_id` int(11) NOT NULL,
  `property_id` int(11) NOT NULL,
  `unit_id` int(11) NOT NULL,
  `area_value` decimal(10,2) DEFAULT 0.00,
  `price_per_unit` decimal(15,2) DEFAULT 0.00,
  `total_price` decimal(15,2) DEFAULT 0.00,
  `is_direct_price` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `property_areas`
--

INSERT INTO `property_areas` (`area_id`, `property_id`, `unit_id`, `area_value`, `price_per_unit`, `total_price`, `is_direct_price`) VALUES
(1, 1, 1, 19000.00, 3684.21, 70000000.00, 0),
(2, 2, 1, 15000.00, 3333.32, 49999810.00, 0),
(3, 3, 1, 20000.00, 3700.00, 74000000.00, 0);

-- --------------------------------------------------------

--
-- Table structure for table `property_documents`
--

CREATE TABLE `property_documents` (
  `document_id` int(11) NOT NULL,
  `property_id` int(11) NOT NULL,
  `uploaded_by` int(11) NOT NULL,
  `file_name` varchar(255) NOT NULL,
  `file_path` varchar(500) NOT NULL,
  `file_type` varchar(50) DEFAULT NULL,
  `file_size` bigint(20) DEFAULT 0,
  `access_level` varchar(20) DEFAULT 'PRIVATE',
  `description` varchar(500) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `property_features`
--

CREATE TABLE `property_features` (
  `property_id` int(11) NOT NULL,
  `feature_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `property_features`
--

INSERT INTO `property_features` (`property_id`, `feature_id`) VALUES
(1, 1),
(1, 2),
(1, 3),
(1, 8),
(1, 11),
(2, 1),
(2, 2),
(2, 3),
(2, 4),
(2, 5),
(2, 6),
(2, 7),
(2, 8),
(2, 9),
(2, 10),
(2, 11),
(2, 12),
(2, 13),
(2, 14),
(2, 15),
(3, 1),
(3, 2),
(3, 3),
(3, 4),
(3, 5),
(3, 6),
(3, 7),
(3, 8),
(3, 9),
(3, 10),
(3, 11),
(3, 12),
(3, 13),
(3, 14),
(3, 15);

-- --------------------------------------------------------

--
-- Table structure for table `property_images`
--

CREATE TABLE `property_images` (
  `image_id` int(11) NOT NULL,
  `property_id` int(11) NOT NULL,
  `image_path` varchar(255) NOT NULL,
  `is_primary` tinyint(1) DEFAULT 0,
  `uploaded_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `property_images`
--

INSERT INTO `property_images` (`image_id`, `property_id`, `image_path`, `is_primary`, `uploaded_at`) VALUES
(1, 1, 'properties/1_1776305566556_AE_DXB_KuralVista_Ext_001_001_CG_WM.jpg', 1, '2026-04-16 02:12:46'),
(2, 2, 'properties/2_1776661493230_Screenshot_2026-04-20_103418.png', 1, '2026-04-20 05:04:53'),
(3, 3, 'properties/3_1776670488633_Screenshot_2026-04-20_130206.png', 1, '2026-04-20 07:34:48');

-- --------------------------------------------------------

--
-- Table structure for table `property_inquiries`
--

CREATE TABLE `property_inquiries` (
  `inquiry_id` int(11) NOT NULL,
  `property_id` int(11) NOT NULL,
  `sender_id` int(11) NOT NULL,
  `owner_id` int(11) NOT NULL,
  `message` text NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `inquiry_type` varchar(20) DEFAULT 'GENERAL',
  `status` varchar(20) DEFAULT 'NEW',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `property_inquiries`
--

INSERT INTO `property_inquiries` (`inquiry_id`, `property_id`, `sender_id`, `owner_id`, `message`, `phone`, `inquiry_type`, `status`, `created_at`, `updated_at`) VALUES
(1, 2, 3, 2, 'Hello', '', 'GENERAL', 'RESPONDED', '2026-04-20 05:08:23', '2026-04-20 05:08:38');

-- --------------------------------------------------------

--
-- Table structure for table `property_reports`
--

CREATE TABLE `property_reports` (
  `report_id` int(11) NOT NULL,
  `property_id` int(11) NOT NULL,
  `reporter_id` int(11) NOT NULL,
  `reason` varchar(50) NOT NULL,
  `description` text DEFAULT NULL,
  `status` varchar(20) DEFAULT 'PENDING',
  `admin_notes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `property_views`
--

CREATE TABLE `property_views` (
  `view_id` int(11) NOT NULL,
  `property_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `viewed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `property_visits`
--

CREATE TABLE `property_visits` (
  `visit_id` int(11) NOT NULL,
  `property_id` int(11) NOT NULL,
  `visitor_id` int(11) NOT NULL,
  `owner_id` int(11) NOT NULL,
  `visit_date` date NOT NULL,
  `visit_time` varchar(30) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `status` varchar(20) DEFAULT 'REQUESTED',
  `owner_notes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `property_visits`
--

INSERT INTO `property_visits` (`visit_id`, `property_id`, `visitor_id`, `owner_id`, `visit_date`, `visit_time`, `message`, `status`, `owner_notes`, `created_at`, `updated_at`) VALUES
(1, 2, 3, 2, '2026-04-20', 'Afternoon (12-3)', 'I would like to visit', 'CONFIRMED', NULL, '2026-04-20 05:09:14', '2026-04-20 05:09:35');

-- --------------------------------------------------------

--
-- Table structure for table `recently_viewed`
--

CREATE TABLE `recently_viewed` (
  `view_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `property_id` int(11) NOT NULL,
  `viewed_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `recently_viewed`
--

INSERT INTO `recently_viewed` (`view_id`, `user_id`, `property_id`, `viewed_at`) VALUES
(1, 2, 1, '2026-04-18 14:10:13'),
(6, 3, 1, '2026-04-18 14:10:49'),
(10, 2, 2, '2026-04-20 05:06:07'),
(11, 3, 2, '2026-04-20 05:10:13'),
(16, 3, 3, '2026-04-20 07:35:49'),
(18, 2, 3, '2026-04-20 07:38:56');

-- --------------------------------------------------------

--
-- Table structure for table `road_types`
--

CREATE TABLE `road_types` (
  `road_type_id` int(11) NOT NULL,
  `road_name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `road_types`
--

INSERT INTO `road_types` (`road_type_id`, `road_name`) VALUES
(3, 'Highway Adjacent'),
(4, 'Internal Road'),
(1, 'Paved / Tar Road'),
(2, 'Unpaved / Dirt Road');

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `role_id` int(11) NOT NULL,
  `role_name` varchar(30) NOT NULL,
  `description` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`role_id`, `role_name`, `description`) VALUES
(1, 'USER', 'Regular buyer user'),
(2, 'BROKER', 'Real estate broker/seller'),
(3, 'ADMIN', 'System administrator');

-- --------------------------------------------------------

--
-- Table structure for table `saved_searches`
--

CREATE TABLE `saved_searches` (
  `search_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `search_name` varchar(100) DEFAULT NULL,
  `keyword` varchar(200) DEFAULT NULL,
  `land_type_id` int(11) DEFAULT NULL,
  `city_id` int(11) DEFAULT NULL,
  `min_price` decimal(15,2) DEFAULT NULL,
  `max_price` decimal(15,2) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `last_notified_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `states_provinces`
--

CREATE TABLE `states_provinces` (
  `sp_id` int(11) NOT NULL,
  `sp_name` varchar(100) NOT NULL,
  `country_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `states_provinces`
--

INSERT INTO `states_provinces` (`sp_id`, `sp_name`, `country_id`) VALUES
(22, 'Abu Dhabi', 4),
(26, 'Alberta', 5),
(40, 'Bagmati', 14),
(32, 'Bavaria', 8),
(33, 'Berlin', 8),
(25, 'British Columbia', 5),
(11, 'California', 2),
(6, 'Delhi', 1),
(21, 'Dubai', 4),
(39, 'Eastern Province', 10),
(18, 'England', 3),
(14, 'Florida', 2),
(41, 'Gandaki', 14),
(1, 'Gujarat', 1),
(34, 'Hamburg', 8),
(35, 'Île-de-France', 9),
(15, 'Illinois', 2),
(4, 'Karnataka', 1),
(10, 'Kerala', 1),
(2, 'Maharashtra', 1),
(38, 'Makkah Province', 10),
(17, 'Massachusetts', 2),
(28, 'New South Wales', 6),
(12, 'New York', 2),
(24, 'Ontario', 5),
(36, 'Provence-Alpes-Côte d\'Azur', 9),
(27, 'Quebec', 5),
(30, 'Queensland', 6),
(3, 'Rajasthan', 1),
(37, 'Riyadh Province', 10),
(19, 'Scotland', 3),
(23, 'Sharjah', 4),
(31, 'Singapore', 7),
(5, 'Tamil Nadu', 1),
(8, 'Telangana', 1),
(13, 'Texas', 2),
(7, 'Uttar Pradesh', 1),
(29, 'Victoria', 6),
(20, 'Wales', 3),
(16, 'Washington', 2),
(9, 'West Bengal', 1);

-- --------------------------------------------------------

--
-- Table structure for table `translations`
--

CREATE TABLE `translations` (
  `translation_id` int(11) NOT NULL,
  `lang_code` varchar(5) NOT NULL,
  `message_key` varchar(100) NOT NULL,
  `message_value` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `translations`
--

INSERT INTO `translations` (`translation_id`, `lang_code`, `message_key`, `message_value`) VALUES
(1, 'en', 'nav.home', 'Home'),
(2, 'en', 'nav.browse', 'Browse'),
(3, 'en', 'nav.chat', 'Chat'),
(4, 'en', 'nav.matches', 'Matches'),
(5, 'en', 'nav.profile', 'Profile'),
(6, 'en', 'dashboard.welcome', 'Welcome back'),
(7, 'en', 'property.sell', 'Sell Property'),
(8, 'en', 'property.buy', 'Buy Property'),
(9, 'hi', 'nav.home', 'होम'),
(10, 'hi', 'nav.browse', 'ब्राउज़'),
(11, 'hi', 'nav.chat', 'चैट'),
(12, 'hi', 'nav.matches', 'मैच'),
(13, 'hi', 'nav.profile', 'प्रोफ़ाइल'),
(14, 'hi', 'dashboard.welcome', 'वापसी पर स्वागत'),
(15, 'hi', 'property.sell', 'संपत्ति बेचें'),
(16, 'hi', 'property.buy', 'संपत्ति खरीदें'),
(17, 'gu', 'nav.home', 'હોમ'),
(18, 'gu', 'nav.browse', 'બ્રાઉઝ'),
(19, 'gu', 'nav.chat', 'ચેટ'),
(20, 'gu', 'nav.matches', 'મેચ'),
(21, 'gu', 'nav.profile', 'પ્રોફાઇલ'),
(22, 'gu', 'dashboard.welcome', 'પાછા આવ્યાનું સ્વાગત છે'),
(23, 'gu', 'property.sell', 'મિલકત વેચો'),
(24, 'gu', 'property.buy', 'મિલકત ખરીદો');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `mobile` varchar(15) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role_id` int(11) NOT NULL DEFAULT 1,
  `preferred_lang` varchar(5) DEFAULT 'en',
  `preferred_theme` varchar(10) DEFAULT 'light',
  `status` varchar(20) DEFAULT 'ACTIVE',
  `aadhaar_last4` varchar(4) DEFAULT NULL,
  `profile_image` varchar(255) DEFAULT NULL,
  `last_login_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `first_name`, `last_name`, `email`, `mobile`, `password`, `role_id`, `preferred_lang`, `preferred_theme`, `status`, `aadhaar_last4`, `profile_image`, `last_login_at`, `created_at`, `updated_at`) VALUES
(1, 'Admin', 'Vigha', 'admin@vigha.com', '9999999999', 'e86f78a8a3caf0b60d8e74e5942aa6d86dc150cd3c03338aef25b7d2d7e3acc7', 3, 'en', 'light', 'ACTIVE', NULL, NULL, '2026-04-20 07:30:00', '2026-04-16 01:48:48', '2026-04-20 07:30:00'),
(2, 'Karan', 'Chavda', 'karanchavda11388@gmail.com', '8866809722', 'cffc40a41506f2c412c1d5a27e39503165d6ecba3f3f64ff57fc5c0417666ddb', 2, 'en', 'light', 'ACTIVE', NULL, NULL, '2026-04-20 07:30:39', '2026-04-16 01:57:26', '2026-04-20 07:30:39'),
(3, 'Idita', 'Sinha', 'iditasinhaa@gmail.com', '8745675642', 'cffc40a41506f2c412c1d5a27e39503165d6ecba3f3f64ff57fc5c0417666ddb', 1, 'en', 'light', 'ACTIVE', NULL, NULL, '2026-04-20 07:35:18', '2026-04-16 02:55:32', '2026-04-20 07:35:18');

-- --------------------------------------------------------

--
-- Table structure for table `user_sessions`
--

CREATE TABLE `user_sessions` (
  `session_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `session_token` varchar(100) DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` varchar(500) DEFAULT NULL,
  `login_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `logout_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activity_log`
--
ALTER TABLE `activity_log`
  ADD PRIMARY KEY (`log_id`),
  ADD KEY `idx_activity_user` (`user_id`),
  ADD KEY `idx_activity_action` (`action`),
  ADD KEY `idx_activity_date` (`created_at`);

--
-- Indexes for table `area_units`
--
ALTER TABLE `area_units`
  ADD PRIMARY KEY (`unit_id`),
  ADD UNIQUE KEY `unit_name` (`unit_name`);

--
-- Indexes for table `brokers`
--
ALTER TABLE `brokers`
  ADD PRIMARY KEY (`broker_id`),
  ADD UNIQUE KEY `user_id` (`user_id`);

--
-- Indexes for table `broker_reviews`
--
ALTER TABLE `broker_reviews`
  ADD PRIMARY KEY (`review_id`),
  ADD UNIQUE KEY `uq_review` (`broker_user_id`,`reviewer_id`),
  ADD KEY `reviewer_id` (`reviewer_id`);

--
-- Indexes for table `buy_requirements`
--
ALTER TABLE `buy_requirements`
  ADD PRIMARY KEY (`requirement_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `land_type_id` (`land_type_id`),
  ADD KEY `country_id` (`country_id`),
  ADD KEY `sp_id` (`sp_id`),
  ADD KEY `city_id` (`city_id`),
  ADD KEY `locality_id` (`locality_id`),
  ADD KEY `area_unit_id` (`area_unit_id`),
  ADD KEY `road_type_id` (`road_type_id`);

--
-- Indexes for table `buy_requirement_features`
--
ALTER TABLE `buy_requirement_features`
  ADD PRIMARY KEY (`requirement_id`,`feature_id`),
  ADD KEY `feature_id` (`feature_id`);

--
-- Indexes for table `chat_conversations`
--
ALTER TABLE `chat_conversations`
  ADD PRIMARY KEY (`conversation_id`),
  ADD UNIQUE KEY `uq_conversation` (`user1_id`,`user2_id`),
  ADD KEY `user2_id` (`user2_id`);

--
-- Indexes for table `chat_messages`
--
ALTER TABLE `chat_messages`
  ADD PRIMARY KEY (`message_id`),
  ADD KEY `conversation_id` (`conversation_id`),
  ADD KEY `sender_id` (`sender_id`);

--
-- Indexes for table `cities`
--
ALTER TABLE `cities`
  ADD PRIMARY KEY (`city_id`),
  ADD UNIQUE KEY `uq_city` (`city_name`,`sp_id`),
  ADD KEY `sp_id` (`sp_id`);

--
-- Indexes for table `countries`
--
ALTER TABLE `countries`
  ADD PRIMARY KEY (`country_id`),
  ADD UNIQUE KEY `country_name` (`country_name`),
  ADD UNIQUE KEY `country_code` (`country_code`);

--
-- Indexes for table `document_access`
--
ALTER TABLE `document_access`
  ADD PRIMARY KEY (`access_id`),
  ADD UNIQUE KEY `uq_doc_user` (`document_id`,`user_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `granted_by` (`granted_by`);

--
-- Indexes for table `favorites`
--
ALTER TABLE `favorites`
  ADD PRIMARY KEY (`favorite_id`),
  ADD UNIQUE KEY `unique_fav` (`user_id`,`property_id`),
  ADD KEY `property_id` (`property_id`);

--
-- Indexes for table `features`
--
ALTER TABLE `features`
  ADD PRIMARY KEY (`feature_id`),
  ADD UNIQUE KEY `feature_name` (`feature_name`);

--
-- Indexes for table `land_types`
--
ALTER TABLE `land_types`
  ADD PRIMARY KEY (`land_type_id`),
  ADD UNIQUE KEY `type_name` (`type_name`);

--
-- Indexes for table `languages`
--
ALTER TABLE `languages`
  ADD PRIMARY KEY (`lang_id`),
  ADD UNIQUE KEY `lang_code` (`lang_code`);

--
-- Indexes for table `localities`
--
ALTER TABLE `localities`
  ADD PRIMARY KEY (`locality_id`),
  ADD UNIQUE KEY `uq_locality` (`locality_name`,`city_id`),
  ADD KEY `city_id` (`city_id`);

--
-- Indexes for table `login_attempts`
--
ALTER TABLE `login_attempts`
  ADD PRIMARY KEY (`attempt_id`),
  ADD KEY `idx_login_ip` (`ip_address`,`attempted_at`);

--
-- Indexes for table `matches`
--
ALTER TABLE `matches`
  ADD PRIMARY KEY (`match_id`),
  ADD UNIQUE KEY `uq_match` (`requirement_id`,`property_id`),
  ADD KEY `property_id` (`property_id`);

--
-- Indexes for table `negotiation_offers`
--
ALTER TABLE `negotiation_offers`
  ADD PRIMARY KEY (`offer_id`),
  ADD KEY `negotiation_id` (`negotiation_id`),
  ADD KEY `offered_by` (`offered_by`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`notification_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `price_negotiations`
--
ALTER TABLE `price_negotiations`
  ADD PRIMARY KEY (`negotiation_id`),
  ADD KEY `property_id` (`property_id`),
  ADD KEY `buyer_id` (`buyer_id`),
  ADD KEY `seller_id` (`seller_id`);

--
-- Indexes for table `properties`
--
ALTER TABLE `properties`
  ADD PRIMARY KEY (`property_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `land_type_id` (`land_type_id`),
  ADD KEY `sp_id` (`sp_id`),
  ADD KEY `locality_id` (`locality_id`),
  ADD KEY `idx_prop_status` (`status`),
  ADD KEY `idx_prop_country` (`country_id`),
  ADD KEY `idx_prop_city` (`city_id`);

--
-- Indexes for table `property_areas`
--
ALTER TABLE `property_areas`
  ADD PRIMARY KEY (`area_id`),
  ADD KEY `property_id` (`property_id`),
  ADD KEY `unit_id` (`unit_id`);

--
-- Indexes for table `property_documents`
--
ALTER TABLE `property_documents`
  ADD PRIMARY KEY (`document_id`),
  ADD KEY `property_id` (`property_id`),
  ADD KEY `uploaded_by` (`uploaded_by`);

--
-- Indexes for table `property_features`
--
ALTER TABLE `property_features`
  ADD PRIMARY KEY (`property_id`,`feature_id`),
  ADD KEY `feature_id` (`feature_id`);

--
-- Indexes for table `property_images`
--
ALTER TABLE `property_images`
  ADD PRIMARY KEY (`image_id`),
  ADD KEY `property_id` (`property_id`);

--
-- Indexes for table `property_inquiries`
--
ALTER TABLE `property_inquiries`
  ADD PRIMARY KEY (`inquiry_id`),
  ADD KEY `property_id` (`property_id`),
  ADD KEY `sender_id` (`sender_id`),
  ADD KEY `owner_id` (`owner_id`);

--
-- Indexes for table `property_reports`
--
ALTER TABLE `property_reports`
  ADD PRIMARY KEY (`report_id`),
  ADD UNIQUE KEY `uq_report` (`property_id`,`reporter_id`),
  ADD KEY `reporter_id` (`reporter_id`);

--
-- Indexes for table `property_views`
--
ALTER TABLE `property_views`
  ADD PRIMARY KEY (`view_id`),
  ADD KEY `property_id` (`property_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `property_visits`
--
ALTER TABLE `property_visits`
  ADD PRIMARY KEY (`visit_id`),
  ADD KEY `property_id` (`property_id`),
  ADD KEY `visitor_id` (`visitor_id`),
  ADD KEY `owner_id` (`owner_id`);

--
-- Indexes for table `recently_viewed`
--
ALTER TABLE `recently_viewed`
  ADD PRIMARY KEY (`view_id`),
  ADD UNIQUE KEY `uq_user_property` (`user_id`,`property_id`),
  ADD KEY `property_id` (`property_id`);

--
-- Indexes for table `road_types`
--
ALTER TABLE `road_types`
  ADD PRIMARY KEY (`road_type_id`),
  ADD UNIQUE KEY `road_name` (`road_name`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`role_id`),
  ADD UNIQUE KEY `role_name` (`role_name`);

--
-- Indexes for table `saved_searches`
--
ALTER TABLE `saved_searches`
  ADD PRIMARY KEY (`search_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `states_provinces`
--
ALTER TABLE `states_provinces`
  ADD PRIMARY KEY (`sp_id`),
  ADD UNIQUE KEY `uq_sp` (`sp_name`,`country_id`),
  ADD KEY `country_id` (`country_id`);

--
-- Indexes for table `translations`
--
ALTER TABLE `translations`
  ADD PRIMARY KEY (`translation_id`),
  ADD UNIQUE KEY `uq_translation` (`lang_code`,`message_key`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `role_id` (`role_id`);

--
-- Indexes for table `user_sessions`
--
ALTER TABLE `user_sessions`
  ADD PRIMARY KEY (`session_id`),
  ADD KEY `user_id` (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `activity_log`
--
ALTER TABLE `activity_log`
  MODIFY `log_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=60;

--
-- AUTO_INCREMENT for table `area_units`
--
ALTER TABLE `area_units`
  MODIFY `unit_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `brokers`
--
ALTER TABLE `brokers`
  MODIFY `broker_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `broker_reviews`
--
ALTER TABLE `broker_reviews`
  MODIFY `review_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `buy_requirements`
--
ALTER TABLE `buy_requirements`
  MODIFY `requirement_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `chat_conversations`
--
ALTER TABLE `chat_conversations`
  MODIFY `conversation_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `chat_messages`
--
ALTER TABLE `chat_messages`
  MODIFY `message_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `cities`
--
ALTER TABLE `cities`
  MODIFY `city_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=54;

--
-- AUTO_INCREMENT for table `countries`
--
ALTER TABLE `countries`
  MODIFY `country_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `document_access`
--
ALTER TABLE `document_access`
  MODIFY `access_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `favorites`
--
ALTER TABLE `favorites`
  MODIFY `favorite_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `features`
--
ALTER TABLE `features`
  MODIFY `feature_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `land_types`
--
ALTER TABLE `land_types`
  MODIFY `land_type_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `languages`
--
ALTER TABLE `languages`
  MODIFY `lang_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `localities`
--
ALTER TABLE `localities`
  MODIFY `locality_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=40;

--
-- AUTO_INCREMENT for table `login_attempts`
--
ALTER TABLE `login_attempts`
  MODIFY `attempt_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT for table `matches`
--
ALTER TABLE `matches`
  MODIFY `match_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `negotiation_offers`
--
ALTER TABLE `negotiation_offers`
  MODIFY `offer_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `notification_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `price_negotiations`
--
ALTER TABLE `price_negotiations`
  MODIFY `negotiation_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `properties`
--
ALTER TABLE `properties`
  MODIFY `property_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `property_areas`
--
ALTER TABLE `property_areas`
  MODIFY `area_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `property_documents`
--
ALTER TABLE `property_documents`
  MODIFY `document_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `property_images`
--
ALTER TABLE `property_images`
  MODIFY `image_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `property_inquiries`
--
ALTER TABLE `property_inquiries`
  MODIFY `inquiry_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `property_reports`
--
ALTER TABLE `property_reports`
  MODIFY `report_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `property_views`
--
ALTER TABLE `property_views`
  MODIFY `view_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `property_visits`
--
ALTER TABLE `property_visits`
  MODIFY `visit_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `recently_viewed`
--
ALTER TABLE `recently_viewed`
  MODIFY `view_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `road_types`
--
ALTER TABLE `road_types`
  MODIFY `road_type_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `role_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `saved_searches`
--
ALTER TABLE `saved_searches`
  MODIFY `search_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `states_provinces`
--
ALTER TABLE `states_provinces`
  MODIFY `sp_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=42;

--
-- AUTO_INCREMENT for table `translations`
--
ALTER TABLE `translations`
  MODIFY `translation_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `user_sessions`
--
ALTER TABLE `user_sessions`
  MODIFY `session_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `activity_log`
--
ALTER TABLE `activity_log`
  ADD CONSTRAINT `activity_log_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE SET NULL;

--
-- Constraints for table `brokers`
--
ALTER TABLE `brokers`
  ADD CONSTRAINT `brokers_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `broker_reviews`
--
ALTER TABLE `broker_reviews`
  ADD CONSTRAINT `broker_reviews_ibfk_1` FOREIGN KEY (`broker_user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `broker_reviews_ibfk_2` FOREIGN KEY (`reviewer_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `buy_requirements`
--
ALTER TABLE `buy_requirements`
  ADD CONSTRAINT `buy_requirements_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `buy_requirements_ibfk_2` FOREIGN KEY (`land_type_id`) REFERENCES `land_types` (`land_type_id`),
  ADD CONSTRAINT `buy_requirements_ibfk_3` FOREIGN KEY (`country_id`) REFERENCES `countries` (`country_id`),
  ADD CONSTRAINT `buy_requirements_ibfk_4` FOREIGN KEY (`sp_id`) REFERENCES `states_provinces` (`sp_id`),
  ADD CONSTRAINT `buy_requirements_ibfk_5` FOREIGN KEY (`city_id`) REFERENCES `cities` (`city_id`),
  ADD CONSTRAINT `buy_requirements_ibfk_6` FOREIGN KEY (`locality_id`) REFERENCES `localities` (`locality_id`),
  ADD CONSTRAINT `buy_requirements_ibfk_7` FOREIGN KEY (`area_unit_id`) REFERENCES `area_units` (`unit_id`),
  ADD CONSTRAINT `buy_requirements_ibfk_8` FOREIGN KEY (`road_type_id`) REFERENCES `road_types` (`road_type_id`);

--
-- Constraints for table `buy_requirement_features`
--
ALTER TABLE `buy_requirement_features`
  ADD CONSTRAINT `buy_requirement_features_ibfk_1` FOREIGN KEY (`requirement_id`) REFERENCES `buy_requirements` (`requirement_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `buy_requirement_features_ibfk_2` FOREIGN KEY (`feature_id`) REFERENCES `features` (`feature_id`);

--
-- Constraints for table `chat_conversations`
--
ALTER TABLE `chat_conversations`
  ADD CONSTRAINT `chat_conversations_ibfk_1` FOREIGN KEY (`user1_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `chat_conversations_ibfk_2` FOREIGN KEY (`user2_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `chat_messages`
--
ALTER TABLE `chat_messages`
  ADD CONSTRAINT `chat_messages_ibfk_1` FOREIGN KEY (`conversation_id`) REFERENCES `chat_conversations` (`conversation_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `chat_messages_ibfk_2` FOREIGN KEY (`sender_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `cities`
--
ALTER TABLE `cities`
  ADD CONSTRAINT `cities_ibfk_1` FOREIGN KEY (`sp_id`) REFERENCES `states_provinces` (`sp_id`);

--
-- Constraints for table `document_access`
--
ALTER TABLE `document_access`
  ADD CONSTRAINT `document_access_ibfk_1` FOREIGN KEY (`document_id`) REFERENCES `property_documents` (`document_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `document_access_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `document_access_ibfk_3` FOREIGN KEY (`granted_by`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `favorites`
--
ALTER TABLE `favorites`
  ADD CONSTRAINT `favorites_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `favorites_ibfk_2` FOREIGN KEY (`property_id`) REFERENCES `properties` (`property_id`) ON DELETE CASCADE;

--
-- Constraints for table `localities`
--
ALTER TABLE `localities`
  ADD CONSTRAINT `localities_ibfk_1` FOREIGN KEY (`city_id`) REFERENCES `cities` (`city_id`);

--
-- Constraints for table `matches`
--
ALTER TABLE `matches`
  ADD CONSTRAINT `matches_ibfk_1` FOREIGN KEY (`requirement_id`) REFERENCES `buy_requirements` (`requirement_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `matches_ibfk_2` FOREIGN KEY (`property_id`) REFERENCES `properties` (`property_id`) ON DELETE CASCADE;

--
-- Constraints for table `negotiation_offers`
--
ALTER TABLE `negotiation_offers`
  ADD CONSTRAINT `negotiation_offers_ibfk_1` FOREIGN KEY (`negotiation_id`) REFERENCES `price_negotiations` (`negotiation_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `negotiation_offers_ibfk_2` FOREIGN KEY (`offered_by`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `price_negotiations`
--
ALTER TABLE `price_negotiations`
  ADD CONSTRAINT `price_negotiations_ibfk_1` FOREIGN KEY (`property_id`) REFERENCES `properties` (`property_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `price_negotiations_ibfk_2` FOREIGN KEY (`buyer_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `price_negotiations_ibfk_3` FOREIGN KEY (`seller_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `properties`
--
ALTER TABLE `properties`
  ADD CONSTRAINT `properties_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `properties_ibfk_2` FOREIGN KEY (`land_type_id`) REFERENCES `land_types` (`land_type_id`),
  ADD CONSTRAINT `properties_ibfk_3` FOREIGN KEY (`country_id`) REFERENCES `countries` (`country_id`),
  ADD CONSTRAINT `properties_ibfk_4` FOREIGN KEY (`sp_id`) REFERENCES `states_provinces` (`sp_id`),
  ADD CONSTRAINT `properties_ibfk_5` FOREIGN KEY (`city_id`) REFERENCES `cities` (`city_id`),
  ADD CONSTRAINT `properties_ibfk_6` FOREIGN KEY (`locality_id`) REFERENCES `localities` (`locality_id`);

--
-- Constraints for table `property_areas`
--
ALTER TABLE `property_areas`
  ADD CONSTRAINT `property_areas_ibfk_1` FOREIGN KEY (`property_id`) REFERENCES `properties` (`property_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `property_areas_ibfk_2` FOREIGN KEY (`unit_id`) REFERENCES `area_units` (`unit_id`);

--
-- Constraints for table `property_documents`
--
ALTER TABLE `property_documents`
  ADD CONSTRAINT `property_documents_ibfk_1` FOREIGN KEY (`property_id`) REFERENCES `properties` (`property_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `property_documents_ibfk_2` FOREIGN KEY (`uploaded_by`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `property_features`
--
ALTER TABLE `property_features`
  ADD CONSTRAINT `property_features_ibfk_1` FOREIGN KEY (`property_id`) REFERENCES `properties` (`property_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `property_features_ibfk_2` FOREIGN KEY (`feature_id`) REFERENCES `features` (`feature_id`);

--
-- Constraints for table `property_images`
--
ALTER TABLE `property_images`
  ADD CONSTRAINT `property_images_ibfk_1` FOREIGN KEY (`property_id`) REFERENCES `properties` (`property_id`) ON DELETE CASCADE;

--
-- Constraints for table `property_inquiries`
--
ALTER TABLE `property_inquiries`
  ADD CONSTRAINT `property_inquiries_ibfk_1` FOREIGN KEY (`property_id`) REFERENCES `properties` (`property_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `property_inquiries_ibfk_2` FOREIGN KEY (`sender_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `property_inquiries_ibfk_3` FOREIGN KEY (`owner_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `property_reports`
--
ALTER TABLE `property_reports`
  ADD CONSTRAINT `property_reports_ibfk_1` FOREIGN KEY (`property_id`) REFERENCES `properties` (`property_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `property_reports_ibfk_2` FOREIGN KEY (`reporter_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `property_views`
--
ALTER TABLE `property_views`
  ADD CONSTRAINT `property_views_ibfk_1` FOREIGN KEY (`property_id`) REFERENCES `properties` (`property_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `property_views_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE SET NULL;

--
-- Constraints for table `property_visits`
--
ALTER TABLE `property_visits`
  ADD CONSTRAINT `property_visits_ibfk_1` FOREIGN KEY (`property_id`) REFERENCES `properties` (`property_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `property_visits_ibfk_2` FOREIGN KEY (`visitor_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `property_visits_ibfk_3` FOREIGN KEY (`owner_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `recently_viewed`
--
ALTER TABLE `recently_viewed`
  ADD CONSTRAINT `recently_viewed_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `recently_viewed_ibfk_2` FOREIGN KEY (`property_id`) REFERENCES `properties` (`property_id`) ON DELETE CASCADE;

--
-- Constraints for table `saved_searches`
--
ALTER TABLE `saved_searches`
  ADD CONSTRAINT `saved_searches_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `states_provinces`
--
ALTER TABLE `states_provinces`
  ADD CONSTRAINT `states_provinces_ibfk_1` FOREIGN KEY (`country_id`) REFERENCES `countries` (`country_id`);

--
-- Constraints for table `translations`
--
ALTER TABLE `translations`
  ADD CONSTRAINT `translations_ibfk_1` FOREIGN KEY (`lang_code`) REFERENCES `languages` (`lang_code`);

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_ibfk_1` FOREIGN KEY (`role_id`) REFERENCES `roles` (`role_id`);

--
-- Constraints for table `user_sessions`
--
ALTER TABLE `user_sessions`
  ADD CONSTRAINT `user_sessions_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
