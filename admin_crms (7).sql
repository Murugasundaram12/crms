-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 14, 2026 at 05:08 AM
-- Server version: 10.11.20-MariaDB-ubu2204
-- PHP Version: 8.1.31

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `admin_crms`
--

-- --------------------------------------------------------

--
-- Table structure for table `advance_history`
--

CREATE TABLE `advance_history` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `labour_id` bigint(20) UNSIGNED DEFAULT NULL,
  `vendor_id` bigint(20) UNSIGNED DEFAULT NULL,
  `labour_expense_transaction_id` bigint(20) UNSIGNED DEFAULT NULL,
  `labour_salary_id` bigint(20) UNSIGNED DEFAULT NULL,
  `amount` decimal(14,2) NOT NULL,
  `entry_type` varchar(255) NOT NULL COMMENT 'credit,settle,withdraw',
  `notes` text DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `payment_method_id` bigint(20) UNSIGNED DEFAULT NULL,
  `current_date` date DEFAULT NULL,
  `current_time` varchar(20) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `app_settings`
--

CREATE TABLE `app_settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `group` varchar(255) NOT NULL,
  `key` varchar(255) NOT NULL,
  `value` text DEFAULT NULL,
  `type` varchar(255) NOT NULL DEFAULT 'string',
  `description` text DEFAULT NULL,
  `is_public` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `app_settings`
--

INSERT INTO `app_settings` (`id`, `group`, `key`, `value`, `type`, `description`, `is_public`, `created_at`, `updated_at`) VALUES
(1, 'mobile_app', 'app_version', '1.0.0', 'string', 'Current mobile app version.', 1, '2026-09-04 13:43:49', '2026-09-04 13:43:49'),
(2, 'mobile_app', 'minimum_supported_version', '1.0.0', 'string', 'Minimum allowed mobile app version.', 1, '2026-09-04 13:43:49', '2026-09-04 13:43:49'),
(3, 'mobile_app', 'force_update', 'false', 'boolean', 'Force users to update old app versions.', 1, '2026-09-04 13:43:49', '2026-09-04 13:43:49'),
(4, 'mobile_app', 'privacy_policy_url', '', 'string', 'Privacy policy URL shown in mobile app.', 1, '2026-09-04 13:43:49', '2026-09-04 13:43:49'),
(5, 'mobile_app', 'attendance_time_type', 'server_time', 'string', 'server_time or device_time.', 1, '2026-09-04 13:43:49', '2026-09-04 13:43:49'),
(6, 'tracking', 'tracking_enabled', 'true', 'boolean', 'Enable employee tracking.', 1, '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(7, 'tracking', 'tracking_interval_seconds', '15', 'integer', 'Computed mobile GPS update interval in seconds.', 1, '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(8, 'tracking', 'minimum_distance_meters', '30', 'float', 'Minimum movement distance in meters.', 1, '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(9, 'tracking', 'max_accuracy_meters', '50', 'float', 'Maximum raw GPS accuracy accepted by mobile API.', 1, '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(10, 'tracking', 'mock_location_allowed', 'false', 'boolean', 'Allow mock locations.', 1, '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(11, 'tracking', 'history_retention_days', '90', 'integer', 'Tracking history retention days.', 1, '2026-09-04 13:43:49', '2026-09-04 13:43:49'),
(12, 'tracking', 'offline_tracking_enabled', 'true', 'boolean', 'Allow offline queue sync.', 1, '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(13, 'tracking', 'online_threshold_seconds', '900', 'integer', 'Computed online/offline threshold in seconds.', 1, '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(14, 'attendance', 'attendance_enabled', 'true', 'boolean', 'Enable attendance module.', 1, '2026-09-04 13:43:49', '2026-09-04 13:43:49'),
(15, 'attendance', 'check_in_enabled', 'true', 'boolean', 'Enable check-in.', 1, '2026-09-04 13:43:49', '2026-09-04 13:43:49'),
(16, 'attendance', 'check_out_enabled', 'true', 'boolean', 'Enable check-out.', 1, '2026-09-04 13:43:49', '2026-09-04 13:43:49'),
(17, 'attendance', 'geofence_enabled', 'false', 'boolean', 'Require geofence attendance.', 1, '2026-09-04 13:43:49', '2026-09-04 13:43:49'),
(18, 'attendance', 'geofence_radius_meters', '100', 'integer', 'Allowed geofence radius.', 1, '2026-09-04 13:43:49', '2026-09-04 13:43:49'),
(19, 'attendance', 'qr_attendance_enabled', 'false', 'boolean', 'Require QR attendance.', 1, '2026-09-04 13:43:49', '2026-09-04 13:43:49'),
(20, 'attendance', 'ip_attendance_enabled', 'false', 'boolean', 'Require IP based attendance.', 1, '2026-09-04 13:43:49', '2026-09-04 13:43:49'),
(21, 'attendance', 'allowed_attendance_ips', '[]', 'json', 'Allowed IP list for attendance.', 1, '2026-09-04 13:43:49', '2026-09-04 13:43:49'),
(22, 'modules', 'tasks_enabled', 'true', 'boolean', 'Enable tasks module.', 1, '2026-09-04 13:43:49', '2026-09-04 13:43:49'),
(23, 'modules', 'expenses_enabled', 'true', 'boolean', 'Enable expenses module.', 1, '2026-09-04 13:43:49', '2026-09-04 13:43:49'),
(24, 'modules', 'wallet_enabled', 'true', 'boolean', 'Enable wallet module.', 1, '2026-09-04 13:43:49', '2026-09-04 13:43:49'),
(25, 'modules', 'leave_requests_enabled', 'true', 'boolean', 'Enable leave requests module.', 1, '2026-09-04 13:43:49', '2026-09-04 13:43:49'),
(26, 'map', 'map_center_latitude', '9.9252', 'float', 'Dashboard map center latitude.', 1, '2026-09-04 13:43:49', '2026-09-04 13:43:49'),
(27, 'map', 'map_center_longitude', '78.1198', 'float', 'Dashboard map center longitude.', 1, '2026-09-04 13:43:49', '2026-09-04 13:43:49'),
(28, 'map', 'map_zoom_level', '12', 'integer', 'Default map zoom level.', 1, '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(29, 'map', 'google_maps_api_key', 'AIzaSyDNZMjI6BykptQrTCZJiPX2iEwBmd9UZUU', 'string', 'Google Maps JavaScript API key.', 1, '2026-09-04 13:43:49', '2026-09-04 13:43:49'),
(30, 'tracking', 'timeline_minimum_distance_meters', '30', 'float', 'Minimum timeline movement distance in meters.', 1, '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(31, 'tracking', 'timeline_max_accuracy_meters', '50', 'float', 'Maximum GPS accuracy accepted by timeline.', 1, '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(32, 'tracking', 'timeline_simplify_after_points', '1000', 'integer', 'Simplify timeline polylines after this many filtered points.', 1, '2026-09-04 13:43:49', '2026-09-04 13:43:49'),
(33, 'tracking', 'timeline_simplification_tolerance_meters', '8', 'integer', 'Douglas-Peucker simplification tolerance for timeline polylines.', 1, '2026-09-04 13:43:49', '2026-09-04 13:43:49'),
(34, 'tracking', 'timeline_bearing_drift_distance_meters', '10', 'integer', 'Distance below which sharp bearing changes are treated as GPS drift.', 1, '2026-09-04 13:43:49', '2026-09-04 13:43:49'),
(35, 'tracking', 'timeline_bearing_change_degrees', '60', 'integer', 'Bearing change threshold used to reject short GPS drift points.', 1, '2026-09-04 13:43:49', '2026-09-04 13:43:49'),
(36, 'tracking', 'timeline_max_bearing_change_degrees', '170', 'integer', 'Maximum bearing change allowed between timeline points before treating the point as drift.', 1, '2026-09-04 13:43:49', '2026-09-04 13:43:49'),
(37, 'tracking', 'timeline_max_computed_speed_kmh', '120', 'float', 'Maximum timeline computed speed in km/h.', 1, '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(38, 'tracking', 'gps_max_accuracy_metres', '50', 'float', 'Maximum GPS accuracy accepted by validator.', 1, '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(39, 'tracking', 'gps_min_distance_metres', '30', 'float', 'Minimum validator movement distance in meters.', 1, '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(40, 'tracking', 'gps_max_speed_mps', '33.333333', 'float', 'Maximum allowed GPS speed in m/s.', 1, '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(41, 'tracking', 'gps_max_bearing_change_degrees', '45', 'integer', 'Bearing change threshold for marking a movement candidate as suspicious before spike filtering.', 1, '2026-09-04 13:43:49', '2026-09-04 13:43:49'),
(42, 'tracking', 'gps_bearing_min_distance_metres', '10', 'integer', 'Legacy alias for minimum segment distance used in GPS bearing validation.', 1, '2026-09-04 13:43:49', '2026-09-04 13:43:49'),
(43, 'tracking', 'gps_max_inactive_gap_seconds', '600', 'integer', 'Computed inactive route gap threshold in seconds.', 1, '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(44, 'tracking', 'gps_bearing_min_segment_distance_metres', '10', 'integer', 'Minimum segment distance required before bearing or angle validation is considered reliable.', 1, '2026-09-04 13:43:49', '2026-09-04 13:43:49'),
(45, 'tracking', 'gps_douglas_peucker_tolerance_metres', '15', 'integer', 'Display-only Douglas-Peucker tolerance applied independently per employee tracking segment.', 1, '2026-09-04 13:43:49', '2026-09-04 13:43:49'),
(46, 'tracking', 'live_location_enabled', 'true', 'boolean', 'Enable live location views.', 1, '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(47, 'tracking', 'timeline_enabled', 'true', 'boolean', 'Enable employee tracking timeline.', 1, '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(48, 'tracking', 'location_update_interval', '15', 'integer', 'Mobile GPS update interval value.', 1, '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(49, 'tracking', 'location_update_interval_type', 'seconds', 'string', 'Mobile GPS update interval unit.', 1, '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(50, 'tracking', 'background_tracking_required', 'true', 'boolean', 'Require background tracking after check-in.', 1, '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(51, 'tracking', 'minimum_accuracy', '50', 'float', 'Maximum accepted GPS accuracy in meters.', 1, '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(52, 'tracking', 'maximum_speed_kmph', '120', 'float', 'Maximum allowed GPS speed in km/h.', 1, '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(53, 'tracking', 'allow_sync_after_checkout', 'true', 'boolean', 'Allow queued points to sync after checkout if recorded inside attendance time.', 1, '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(54, 'tracking', 'max_offline_sync_age_hours', '72', 'integer', 'Maximum offline sync age in hours.', 1, '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(55, 'tracking', 'bulk_upload_limit', '100', 'integer', 'Maximum mobile bulk upload points.', 1, '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(56, 'map', 'map_provider', 'google', 'string', 'Map provider.', 1, '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(57, 'map', 'distance_unit', 'km', 'string', 'Distance display unit.', 1, '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(58, 'tracking', 'default_route_mode', 'actual', 'string', 'Default route mode.', 1, '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(59, 'tracking', 'actual_gps_route_enabled', 'true', 'boolean', 'Enable Actual GPS route mode.', 1, '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(60, 'tracking', 'road_route_enabled', 'true', 'boolean', 'Enable Estimated Road route mode.', 1, '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(61, 'tracking', 'show_offline_points', 'true', 'boolean', 'Show offline synced points.', 1, '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(62, 'tracking', 'show_low_signal_points', 'true', 'boolean', 'Show low signal points.', 1, '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(63, 'tracking', 'show_gaps', 'true', 'boolean', 'Show route gap indicators.', 1, '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(64, 'tracking', 'offline_check_time', '15', 'integer', 'Online/offline check value.', 1, '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(65, 'tracking', 'offline_check_time_type', 'minutes', 'string', 'Online/offline check unit.', 1, '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(66, 'tracking', 'large_gap_minutes', '10', 'float', 'Large route gap time threshold.', 1, '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(67, 'tracking', 'large_gap_distance_meters', '2000', 'float', 'Large route gap distance threshold.', 1, '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(68, 'tracking', 'low_signal_threshold', '2', 'integer', 'Low signal warning threshold.', 1, '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(69, 'tracking', 'show_ignored_reason_count', 'true', 'boolean', 'Show ignored GPS reason count in debug metrics.', 1, '2026-09-04 13:43:50', '2026-09-04 13:43:50');

-- --------------------------------------------------------

--
-- Table structure for table `attendances`
--

CREATE TABLE `attendances` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `attendance_date` date NOT NULL,
  `check_in_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `check_out_at` timestamp NULL DEFAULT NULL,
  `worked_minutes` int(10) UNSIGNED DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'present',
  `notes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `main_category_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `main_category_id`, `name`, `created_at`, `updated_at`) VALUES
(45, 1, 'TEST', '2026-04-18 02:53:10', '2026-04-18 02:53:10'),
(46, 1, 'TEST2', '2026-04-18 02:53:10', '2026-04-18 02:53:10'),
(48, 2, 'ASDFGHJ', '2026-04-19 23:46:14', '2026-07-07 05:56:16'),
(49, 2, 'WATER', '2026-04-29 06:47:39', '2026-07-07 05:56:16'),
(50, NULL, 'PETROL', '2026-06-13 07:19:18', '2026-06-13 07:19:18'),
(51, NULL, 'PAINTING MATERIALS', '2026-06-13 07:19:18', '2026-06-13 07:19:18'),
(52, NULL, 'PAINTER SALARY', '2026-06-13 07:19:18', '2026-06-13 07:19:18'),
(53, NULL, 'ROOF TILE', '2026-06-13 07:19:19', '2026-06-13 07:19:19'),
(54, NULL, 'EMI LOAN (OFFICE)', '2026-06-13 07:19:19', '2026-06-13 07:19:19'),
(55, NULL, 'TEA', '2026-06-13 07:19:19', '2026-06-13 07:19:19'),
(56, NULL, 'B.S.PERSONAL', '2026-06-13 07:19:19', '2026-06-13 07:19:19'),
(57, NULL, 'MATERIALS', '2026-06-13 07:19:19', '2026-06-13 07:19:19'),
(58, NULL, 'POOJA MATERIALS', '2026-06-13 07:19:19', '2026-06-13 07:19:19'),
(59, NULL, 'ELECTRICAL MATERIALS', '2026-06-13 07:19:19', '2026-06-13 07:19:19'),
(60, NULL, 'BROOM STICK', '2026-06-13 07:19:19', '2026-06-13 07:19:19'),
(61, NULL, 'TOOLS REPAIR', '2026-06-13 07:19:19', '2026-06-13 07:19:19'),
(62, NULL, 'ARALDITE PASTE', '2026-06-13 07:19:19', '2026-06-13 07:19:19'),
(63, NULL, 'SR ER SALARY', '2026-06-13 07:19:20', '2026-06-13 07:19:20'),
(64, NULL, 'MAISTRY SALARY', '2026-06-13 07:19:20', '2026-06-13 07:19:20'),
(65, NULL, 'TOOL PURCHASE', '2026-06-13 07:19:20', '2026-06-13 07:19:20'),
(66, NULL, 'SINK', '2026-06-13 07:19:20', '2026-06-13 07:19:20'),
(67, NULL, 'TOOL RENT', '2026-06-13 07:19:20', '2026-06-13 07:19:20'),
(68, NULL, 'M SAND', '2026-06-13 07:19:20', '2026-06-13 07:19:20'),
(69, NULL, 'OTHERS', '2026-06-13 07:19:20', '2026-06-13 07:19:20'),
(70, NULL, 'STATIONARY', '2026-06-13 07:19:20', '2026-06-13 07:19:20'),
(71, NULL, 'SCOFFOLDING WOOD', '2026-06-13 07:19:20', '2026-06-13 07:19:20'),
(72, NULL, 'GREAZE', '2026-06-13 07:19:21', '2026-06-13 07:19:21'),
(73, NULL, 'PLUMBING MATERIALS', '2026-06-13 07:19:21', '2026-06-13 07:19:21'),
(74, NULL, 'TILE GROUT', '2026-06-13 07:19:21', '2026-06-13 07:19:21'),
(75, NULL, 'DEBRIS', '2026-06-13 07:19:21', '2026-06-13 07:19:21'),
(76, NULL, 'STEEL/REINFORCEMENT', '2026-06-13 07:19:21', '2026-06-13 07:19:21'),
(77, NULL, 'BLADE', '2026-06-13 07:19:21', '2026-06-13 07:19:21'),
(78, NULL, 'DRUM', '2026-06-13 07:19:22', '2026-06-13 07:19:22'),
(79, NULL, 'BRICKS', '2026-06-13 07:19:22', '2026-06-13 07:19:22'),
(80, NULL, 'JCB/HITACHI', '2026-06-13 07:19:22', '2026-06-13 07:19:22'),
(81, NULL, 'FENCING', '2026-06-13 07:19:22', '2026-06-13 07:19:22'),
(82, NULL, 'TILES', '2026-06-13 07:19:22', '2026-06-13 07:19:22'),
(83, NULL, 'AUTO RENT', '2026-06-13 07:19:22', '2026-06-13 07:19:22'),
(84, NULL, 'SOLID BLOCK', '2026-06-13 07:19:23', '2026-06-13 07:19:23'),
(85, NULL, 'LABOUR SALARY', '2026-06-13 07:19:23', '2026-06-13 07:19:23'),
(86, NULL, 'P SAND', '2026-06-13 07:19:23', '2026-06-13 07:19:23'),
(87, NULL, 'CEMENT', '2026-06-13 07:19:23', '2026-06-13 07:19:23'),
(88, NULL, 'ELEVATION', '2026-06-13 07:19:23', '2026-06-13 07:19:23'),
(89, NULL, 'GRANITE', '2026-06-13 07:19:23', '2026-06-13 07:19:23'),
(90, NULL, 'SWEEPER SALARY', '2026-06-13 07:19:23', '2026-06-13 07:19:23'),
(91, NULL, 'PVC DOOR', '2026-06-13 07:19:24', '2026-06-13 07:19:24'),
(92, NULL, 'TRANSPORT', '2026-06-13 07:19:24', '2026-06-13 07:19:24'),
(93, NULL, 'GRAVEL', '2026-06-13 07:19:24', '2026-06-13 07:19:24'),
(94, NULL, 'COIR', '2026-06-13 07:19:24', '2026-06-13 07:19:24'),
(95, NULL, 'SOAK PIT RINGS', '2026-06-13 07:19:24', '2026-06-13 07:19:24'),
(96, NULL, 'FOOD', '2026-06-13 07:19:24', '2026-06-13 07:19:24'),
(97, NULL, 'TICKET (TRAIN/BUS/FLIGHT)', '2026-06-13 07:19:25', '2026-06-13 07:19:25'),
(98, NULL, 'KADAPPA SLAB', '2026-06-13 07:19:25', '2026-06-13 07:19:25'),
(99, NULL, 'WALL CUTTING BLADE', '2026-06-13 07:19:25', '2026-06-13 07:19:25'),
(100, NULL, 'SITE ER SALARY', '2026-06-13 07:19:26', '2026-06-13 07:19:26'),
(101, NULL, 'ADMIXTURE', '2026-06-13 07:19:26', '2026-06-13 07:19:26'),
(102, NULL, 'XEROX', '2026-06-13 07:19:27', '2026-06-13 07:19:27'),
(103, NULL, 'LOAN RETURN', '2026-06-13 07:19:27', '2026-06-13 07:19:27'),
(104, NULL, 'OFFICE EB BILL', '2026-06-13 07:19:28', '2026-06-13 07:19:28'),
(105, NULL, 'LOAN', '2026-06-13 07:19:28', '2026-06-13 07:19:28'),
(106, NULL, 'NAIL', '2026-06-13 07:19:28', '2026-06-13 07:19:28'),
(107, NULL, 'TILER', '2026-06-13 07:19:29', '2026-06-13 07:19:29'),
(108, NULL, 'TILE PASTE', '2026-06-13 07:19:30', '2026-06-13 07:19:30'),
(109, NULL, 'CAR EMI BALA SIR', '2026-06-13 07:19:30', '2026-06-13 07:19:30'),
(110, NULL, 'LMS SIR PERSONAL', '2026-06-13 07:19:31', '2026-06-13 07:19:31'),
(111, NULL, 'ASSET', '2026-06-13 07:19:31', '2026-06-13 07:19:31'),
(112, NULL, 'CHIT FUND', '2026-06-13 07:19:31', '2026-06-13 07:19:31'),
(113, NULL, 'CLEANING LABORERS', '2026-06-13 07:19:32', '2026-06-13 07:19:32'),
(114, NULL, 'PAVER BLOCK', '2026-06-13 07:19:33', '2026-06-13 07:19:33'),
(115, NULL, 'LOAD MAN', '2026-06-13 07:19:33', '2026-06-13 07:19:33'),
(116, NULL, 'AAC BLOCKS', '2026-06-13 07:19:33', '2026-06-13 07:19:33'),
(117, NULL, 'BRUSH', '2026-06-13 07:19:36', '2026-06-13 07:19:36'),
(118, 2, '20 MM AGGREGATE', '2026-06-13 07:19:36', '2026-07-07 05:56:16'),
(119, NULL, 'WHITE CEMENT', '2026-06-13 07:19:39', '2026-06-13 07:19:39'),
(120, NULL, 'HOSPITAL', '2026-06-13 11:37:31', '2026-06-13 11:37:31'),
(121, NULL, 'OFFICE RENT', '2026-06-13 11:37:35', '2026-06-13 11:37:35'),
(122, NULL, 'SUPERVISOR SALARY', '2026-06-13 11:37:53', '2026-06-13 11:37:53'),
(123, NULL, 'GRILL WORKS', '2026-06-13 11:37:55', '2026-06-13 11:37:55'),
(124, NULL, 'STONE RUBBLES', '2026-06-13 11:38:16', '2026-06-13 11:38:16'),
(125, NULL, 'FRP PANEL', '2026-06-13 11:38:18', '2026-06-13 11:38:18'),
(126, NULL, 'WATER FOR BUILDING', '2026-06-13 11:58:03', '2026-06-13 11:58:03'),
(127, 2, 'CHIEF ER SALARY', '2026-06-13 11:58:03', '2026-07-07 05:56:16'),
(128, NULL, 'ELECTRICIAN SALARY', '2026-06-13 11:58:03', '2026-06-13 11:58:03'),
(129, NULL, 'ELECTRICIAN ADVANCE', '2026-06-13 11:58:03', '2026-06-13 11:58:03'),
(130, NULL, 'PLUMBER SALARY', '2026-06-13 11:58:03', '2026-06-13 11:58:03'),
(131, NULL, 'BINDING WIRE', '2026-06-13 11:58:03', '2026-06-13 11:58:03'),
(132, NULL, 'KUMARESAN CARPENTER', '2026-06-13 11:58:03', '2026-06-13 11:58:03'),
(133, NULL, 'EMPLOYEE WELLFARE', '2026-06-13 11:58:03', '2026-06-13 11:58:03'),
(134, NULL, 'CARPENTER', '2026-06-13 11:58:03', '2026-06-13 11:58:03'),
(135, NULL, 'COVER BLOCK', '2026-06-13 11:58:03', '2026-06-13 11:58:03'),
(136, 2, '40 MM AGGREGATE', '2026-06-13 11:58:03', '2026-07-07 05:56:16'),
(137, NULL, 'HOTEL', '2026-06-13 11:58:03', '2026-06-13 11:58:03'),
(138, NULL, 'PRINTOUT', '2026-06-13 11:58:03', '2026-06-13 11:58:03'),
(139, NULL, 'EARTH WORKS (EXCAVATION)', '2026-06-13 11:58:03', '2026-06-13 11:58:03'),
(140, NULL, 'DESIGNERS', '2026-06-13 11:58:04', '2026-06-13 11:58:04'),
(141, NULL, 'WELFARE LABOURS', '2026-06-13 11:58:04', '2026-06-13 11:58:04'),
(142, NULL, 'BIKE SERVICE', '2026-06-13 11:58:04', '2026-06-13 11:58:04'),
(143, NULL, 'VENKAT UNCLE', '2026-06-13 11:58:04', '2026-06-13 11:58:04'),
(144, NULL, 'CAR SERVICE', '2026-06-13 11:58:04', '2026-06-13 11:58:04'),
(145, NULL, 'BIKE INSURANCE', '2026-06-13 11:58:04', '2026-06-13 11:58:04'),
(146, NULL, 'SLAKED LIME POWDER', '2026-06-13 11:58:05', '2026-06-13 11:58:05'),
(147, NULL, 'CLEANING MATERIALS', '2026-06-13 11:58:05', '2026-06-13 11:58:05'),
(148, NULL, 'BONUS', '2026-06-13 11:58:05', '2026-06-13 11:58:05'),
(149, NULL, 'SALARY', '2026-06-13 11:58:05', '2026-06-13 11:58:05'),
(150, NULL, 'CONSULTATION', '2026-06-13 11:58:05', '2026-06-13 11:58:05'),
(151, NULL, 'REAPER WOOD', '2026-06-13 11:58:05', '2026-06-13 11:58:05'),
(152, NULL, 'BANNER', '2026-06-13 11:58:05', '2026-06-13 11:58:05'),
(153, NULL, 'MISC', '2026-06-13 11:58:06', '2026-06-13 11:58:06'),
(154, NULL, 'ANNIVERSARY CELEBRATION', '2026-06-13 11:58:06', '2026-06-13 11:58:06'),
(155, NULL, 'EB BILL', '2026-06-13 11:58:06', '2026-06-13 11:58:06'),
(156, NULL, 'SPUN PIPE', '2026-06-13 11:58:06', '2026-06-13 11:58:06'),
(157, NULL, 'FIBER MESH', '2026-06-13 11:58:06', '2026-06-13 11:58:06'),
(158, NULL, 'EPOXY', '2026-06-13 11:58:06', '2026-06-13 11:58:06'),
(159, NULL, 'OFFICE SNACKS', '2026-06-13 11:58:06', '2026-06-13 11:58:06'),
(160, NULL, 'PARCEL', '2026-06-13 11:58:06', '2026-06-13 11:58:06'),
(161, NULL, 'SS WORKS', '2026-06-13 11:58:07', '2026-06-13 11:58:07'),
(162, NULL, 'WELDING', '2026-06-13 11:58:07', '2026-06-13 11:58:07'),
(163, NULL, 'TOLL', '2026-06-13 11:58:07', '2026-06-13 11:58:07'),
(164, NULL, 'DIWALI BONUS', '2026-06-13 11:58:07', '2026-06-13 11:58:07'),
(165, NULL, 'SUBMERSIBLE MOTOR 1.5 HP', '2026-06-13 11:58:08', '2026-06-13 11:58:08'),
(166, NULL, 'PENSION BALA SIR', '2026-06-13 11:58:08', '2026-06-13 11:58:08'),
(167, NULL, 'ELECTRICAL WAGE', '2026-06-13 11:58:08', '2026-06-13 11:58:08'),
(168, NULL, 'LABOUR ADVANCE', '2026-06-13 11:58:08', '2026-06-13 11:58:08'),
(169, NULL, 'ZINC CHROMITE', '2026-06-13 11:58:08', '2026-06-13 11:58:08'),
(170, NULL, 'SNACKS', '2026-06-13 11:58:08', '2026-06-13 11:58:08'),
(171, NULL, 'CREDIT CARD SBI', '2026-06-13 11:58:08', '2026-06-13 11:58:08'),
(172, NULL, 'ACID', '2026-06-13 11:58:08', '2026-06-13 11:58:08'),
(173, NULL, 'CAT 6 CABLE', '2026-06-13 11:58:08', '2026-06-13 11:58:08'),
(174, NULL, 'ACCOUNTANT SALARY', '2026-06-13 11:58:08', '2026-06-13 11:58:08'),
(175, NULL, 'DIESEL', '2026-06-13 11:58:08', '2026-06-13 11:58:08'),
(176, 2, 'CHEMICAL', '2026-06-13 11:58:08', '2026-07-07 05:56:16'),
(177, NULL, 'CREDIT CARD ICICI', '2026-06-13 11:58:08', '2026-06-13 11:58:08'),
(178, NULL, 'CLOSET', '2026-06-13 11:58:08', '2026-06-13 11:58:08'),
(179, NULL, 'CREDIT CARD HDFC', '2026-06-13 11:58:08', '2026-06-13 11:58:08'),
(180, NULL, 'ASWIN SALARY', '2026-06-13 11:58:08', '2026-06-13 11:58:08'),
(181, NULL, 'THREAD', '2026-06-13 11:58:08', '2026-06-13 11:58:08'),
(182, NULL, 'STEEL', '2026-06-13 11:58:08', '2026-06-13 11:58:08'),
(183, NULL, 'CLEANER ADVANCE', '2026-06-13 11:58:08', '2026-06-13 11:58:08'),
(184, NULL, 'AC SERVICE', '2026-06-13 11:58:08', '2026-06-13 11:58:08'),
(185, NULL, 'LOUVER', '2026-06-13 11:58:09', '2026-06-13 11:58:09'),
(186, NULL, 'BUS FARE', '2026-06-13 11:58:09', '2026-06-13 11:58:09'),
(187, NULL, 'MOSQUITO NET', '2026-06-13 11:58:09', '2026-06-13 11:58:09'),
(188, NULL, 'MACHINE RENT', '2026-06-13 11:58:09', '2026-06-13 11:58:09'),
(189, NULL, 'CAR EMI LMS SIR', '2026-06-13 11:58:09', '2026-06-13 11:58:09'),
(190, NULL, 'TAPE', '2026-06-13 11:58:10', '2026-06-13 11:58:10'),
(191, NULL, 'TILER ARUMUGAM', '2026-06-13 11:58:10', '2026-06-13 11:58:10'),
(192, NULL, 'STONE', '2026-06-13 11:58:10', '2026-06-13 11:58:10'),
(193, NULL, 'LIME POWDER', '2026-06-13 11:58:10', '2026-06-13 11:58:10'),
(194, 2, '3/4\" AGGREGATE', '2026-06-13 11:58:10', '2026-07-07 05:56:16'),
(195, NULL, 'MACHINE REPAIR', '2026-06-13 11:58:10', '2026-06-13 11:58:10'),
(196, NULL, 'GUNNY BAGS', '2026-06-13 11:58:10', '2026-06-13 11:58:10'),
(197, 2, '4\'\' BLADE', '2026-06-13 11:58:10', '2026-07-07 05:56:16'),
(198, NULL, 'FITTINGS', '2026-06-13 11:58:12', '2026-06-13 11:58:12'),
(199, NULL, 'MOHAMMED SALARY', '2026-06-13 11:58:12', '2026-06-13 11:58:12'),
(200, NULL, 'KRISHNAMOORTHY AC MACHANIC', '2026-06-13 11:58:12', '2026-06-13 11:58:12'),
(201, NULL, 'GURU SIR PERSONAL', '2026-06-13 11:58:12', '2026-06-13 11:58:12'),
(202, NULL, 'PAINTER KARTHI', '2026-06-13 11:58:12', '2026-06-13 11:58:12'),
(203, NULL, 'PERUMAL CLEANER SALARY', '2026-06-13 11:58:12', '2026-06-13 11:58:12'),
(204, NULL, 'READYMADE COMPOUND WALL', '2026-06-13 11:58:12', '2026-06-13 11:58:12'),
(205, NULL, 'OIL', '2026-06-13 11:58:12', '2026-06-13 11:58:12'),
(206, NULL, 'PASTE', '2026-06-13 11:58:12', '2026-06-13 11:58:12'),
(207, NULL, 'CEMENT BAG', '2026-06-13 11:58:12', '2026-06-13 11:58:12'),
(208, NULL, 'BIO SEPTIC TANK', '2026-06-13 11:58:12', '2026-06-13 11:58:12'),
(209, NULL, 'LOCAL MASON', '2026-06-13 11:58:12', '2026-06-13 11:58:12'),
(210, NULL, 'PIPE', '2026-06-13 11:58:13', '2026-06-13 11:58:13'),
(211, NULL, 'BIKE', '2026-06-13 11:58:14', '2026-06-13 11:58:14'),
(212, NULL, 'RED BRICKS', '2026-06-13 11:58:14', '2026-06-13 11:58:14'),
(213, NULL, 'BALA HELPER SALARY', '2026-06-13 11:58:14', '2026-06-13 11:58:14'),
(214, NULL, 'LOAN RETURN LMS', '2026-06-13 11:58:14', '2026-06-13 11:58:14'),
(215, 2, 'CLAMP', '2026-06-13 11:58:15', '2026-07-07 05:56:16'),
(216, NULL, 'BALA HELPER ADVANCE', '2026-06-13 11:58:16', '2026-06-13 11:58:16'),
(217, NULL, 'LOAN RETURN HOUSE', '2026-06-13 11:58:16', '2026-06-13 11:58:16'),
(218, NULL, 'DIWALI DRESS', '2026-06-13 11:58:16', '2026-06-13 11:58:16'),
(219, NULL, 'KAMBI', '2026-06-13 11:58:16', '2026-06-13 11:58:16'),
(220, NULL, '4” BLADE', '2026-06-13 11:58:16', '2026-06-13 11:58:16'),
(221, NULL, 'ADVERTISEMENT', '2026-06-13 11:58:16', '2026-06-13 11:58:16'),
(222, NULL, 'FALSE CEILING', '2026-06-13 11:58:18', '2026-06-13 11:58:18'),
(223, NULL, 'VEHICLE RENT', '2026-06-13 11:58:18', '2026-06-13 11:58:18'),
(224, NULL, 'TIMBER WOODS (PALAGAI)', '2026-06-13 11:58:18', '2026-06-13 11:58:18'),
(225, NULL, 'WOOD PIECE', '2026-06-13 11:58:18', '2026-06-13 11:58:18'),
(226, NULL, 'PILE', '2026-06-13 11:58:19', '2026-06-13 11:58:19'),
(227, NULL, 'CUTTING BLADE', '2026-06-13 11:58:20', '2026-06-13 11:58:20'),
(228, NULL, 'KARTHIKEYAN SALARY', '2026-06-13 11:58:20', '2026-06-13 11:58:20'),
(229, NULL, 'SACK BAG', '2026-06-13 11:58:20', '2026-06-13 11:58:20'),
(230, NULL, 'PANDI PLUMBER', '2026-06-13 11:58:20', '2026-06-13 11:58:20'),
(231, 2, '1 1/2\" AGGREGATE', '2026-06-13 11:58:20', '2026-07-07 05:56:16'),
(232, NULL, 'LAPTOP EMI', '2026-06-13 11:58:20', '2026-06-13 11:58:20'),
(233, NULL, 'EXCAVATION LABOURS', '2026-06-13 11:58:21', '2026-06-13 11:58:21'),
(234, NULL, 'INSULATION TAPE', '2026-06-13 11:58:21', '2026-06-13 11:58:21'),
(235, NULL, 'PILE LABOURS', '2026-06-13 11:58:21', '2026-06-13 11:58:21'),
(236, NULL, 'MAN HOLE', '2026-06-13 11:58:21', '2026-06-13 11:58:21'),
(237, NULL, 'READYMADE REINFORMENT', '2026-06-13 11:58:21', '2026-06-13 11:58:21'),
(238, NULL, 'SAND PLATE', '2026-06-13 11:58:21', '2026-06-13 11:58:21'),
(239, NULL, 'FASTAG', '2026-06-13 11:58:21', '2026-06-13 11:58:21'),
(240, NULL, 'FASTAG MONTHLY PLAN', '2026-06-13 11:58:21', '2026-06-13 11:58:21'),
(241, NULL, 'BLUE SHEET', '2026-06-23 07:26:18', '2026-06-23 07:26:18'),
(242, NULL, 'GRILL', '2026-06-23 07:26:18', '2026-06-23 07:26:18'),
(243, NULL, 'DEWATERING', '2026-06-23 07:26:19', '2026-06-23 07:26:19'),
(244, NULL, 'INTERIORS WORKS', '2026-06-23 07:26:19', '2026-06-23 07:26:19'),
(245, NULL, 'SARAVANAN SUPPLIER', '2026-06-23 07:26:19', '2026-06-23 07:26:19'),
(246, NULL, 'NANDHINI SUPPLIERS', '2026-06-23 07:26:19', '2026-06-23 07:26:19'),
(247, NULL, 'COT', '2026-06-23 07:26:19', '2026-06-23 07:26:19');

-- --------------------------------------------------------

--
-- Table structure for table `category_main_category`
--

CREATE TABLE `category_main_category` (
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `main_category_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `category_main_category`
--

INSERT INTO `category_main_category` (`category_id`, `main_category_id`, `created_at`, `updated_at`) VALUES
(45, 3, '2026-04-29 06:49:03', '2026-04-29 06:49:03'),
(45, 5, '2026-04-29 06:49:10', '2026-04-29 06:49:10'),
(48, 2, '2026-04-29 06:48:39', '2026-04-29 06:48:39'),
(48, 3, '2026-04-29 06:48:50', '2026-04-29 06:48:50'),
(49, 1, '2026-04-29 06:48:03', '2026-04-29 06:48:03'),
(49, 2, '2026-04-29 06:47:50', '2026-04-29 06:47:50'),
(49, 3, '2026-04-29 06:48:12', '2026-04-29 06:48:12'),
(49, 5, '2026-04-29 06:48:22', '2026-04-29 06:48:22'),
(118, 2, '2026-07-07 05:47:27', '2026-07-07 05:47:27'),
(127, 2, '2026-07-07 05:47:27', '2026-07-07 05:47:27'),
(136, 2, '2026-07-07 05:56:16', '2026-07-07 05:56:16'),
(176, 2, '2026-07-07 05:47:27', '2026-07-07 05:47:27'),
(194, 2, '2026-07-07 05:47:27', '2026-07-07 05:47:27'),
(197, 2, '2026-07-07 05:55:32', '2026-07-07 05:55:32'),
(215, 2, '2026-07-07 05:47:27', '2026-07-07 05:47:27'),
(231, 2, '2026-07-07 05:47:27', '2026-07-07 05:47:27');

-- --------------------------------------------------------

--
-- Table structure for table `clients`
--

CREATE TABLE `clients` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `company_name` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `city` varchar(255) DEFAULT NULL,
  `state` varchar(255) DEFAULT NULL,
  `country` varchar(255) DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'active',
  `notes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `daily_activities`
--

CREATE TABLE `daily_activities` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `project_id` bigint(20) UNSIGNED NOT NULL,
  `stage_id` bigint(20) UNSIGNED NOT NULL,
  `date` date NOT NULL,
  `work_type` enum('sft','cft','nos','others') NOT NULL DEFAULT 'sft',
  `description` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `daily_labours`
--

CREATE TABLE `daily_labours` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `daily_activity_id` bigint(20) UNSIGNED NOT NULL,
  `site_engineer` decimal(5,2) NOT NULL DEFAULT 0.00,
  `maistry` decimal(5,2) NOT NULL DEFAULT 0.00,
  `bar_bender` decimal(5,2) NOT NULL DEFAULT 0.00,
  `mason` decimal(5,2) NOT NULL DEFAULT 0.00,
  `male_helper` decimal(5,2) NOT NULL DEFAULT 0.00,
  `female_helper` decimal(5,2) NOT NULL DEFAULT 0.00,
  `others` decimal(5,2) NOT NULL DEFAULT 0.00,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `daily_materials`
--

CREATE TABLE `daily_materials` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `daily_activity_id` bigint(20) UNSIGNED NOT NULL,
  `cement_bags` decimal(8,2) NOT NULL DEFAULT 0.00,
  `m_sand_cft` decimal(8,2) NOT NULL DEFAULT 0.00,
  `agg_20mm_cft` decimal(8,2) NOT NULL DEFAULT 0.00,
  `agg_40mm_cft` decimal(8,2) NOT NULL DEFAULT 0.00,
  `steel_qty` decimal(8,2) NOT NULL DEFAULT 0.00,
  `bricks_nos` int(11) NOT NULL DEFAULT 0,
  `shuttering_nos` int(11) NOT NULL DEFAULT 0,
  `column_box` decimal(8,2) NOT NULL DEFAULT 0.00,
  `others_qty` decimal(8,2) NOT NULL DEFAULT 0.00,
  `others_unit` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `employees`
--

CREATE TABLE `employees` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `designation` varchar(255) DEFAULT NULL,
  `role` varchar(255) NOT NULL DEFAULT 'Site Engineer',
  `address` varchar(255) DEFAULT NULL,
  `hourly_rate` decimal(12,2) NOT NULL DEFAULT 0.00,
  `hire_date` date DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'active',
  `wallet` decimal(14,2) NOT NULL DEFAULT 0.00,
  `avatar` varchar(255) DEFAULT NULL,
  `salary_name` varchar(255) DEFAULT NULL,
  `salary_amount` decimal(10,2) DEFAULT NULL,
  `salary_type` enum('daily','weekly','monthly') DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `employees`
--

INSERT INTO `employees` (`id`, `user_id`, `name`, `email`, `phone`, `designation`, `role`, `address`, `hourly_rate`, `hire_date`, `status`, `wallet`, `avatar`, `salary_name`, `salary_amount`, `salary_type`, `created_at`, `updated_at`, `password`) VALUES
(1, 1, 'BALAMURUGAN', 'mbalamurugan431@gmail.com', '8807342425', 'CHAIRMAN', 'Super Admin', 'Plot no 5, Pillaiyar Koil Mid Street, Mullau Nagar, Thanakkankulam, Madurai', 0.00, '2016-12-12', 'active', 0.00, 'images/20261111103600_6af3f7b8caa91.png', NULL, NULL, 'monthly', '2026-03-27 06:46:16', '2026-11-11 10:36:00', '$2y$12$jUQt2RWN4waEWgHK25ymV.TOZUgERTdIsqgKQt2BkSn2mbp9Pafta');

-- --------------------------------------------------------

--
-- Table structure for table `employee_devices`
--

CREATE TABLE `employee_devices` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `employee_id` bigint(20) UNSIGNED NOT NULL,
  `device_id` varchar(255) NOT NULL,
  `device_name` varchar(255) DEFAULT NULL,
  `device_type` varchar(255) DEFAULT NULL,
  `brand` varchar(255) DEFAULT NULL,
  `board` varchar(255) DEFAULT NULL,
  `sdk_version` varchar(255) DEFAULT NULL,
  `model` varchar(255) DEFAULT NULL,
  `messaging_token` text DEFAULT NULL,
  `latitude` decimal(10,7) DEFAULT NULL,
  `longitude` decimal(10,7) DEFAULT NULL,
  `accuracy` decimal(8,2) DEFAULT NULL,
  `speed` decimal(8,2) DEFAULT NULL,
  `bearing` decimal(6,2) DEFAULT NULL,
  `activity` varchar(255) DEFAULT NULL,
  `is_gps_on` tinyint(1) NOT NULL DEFAULT 1,
  `is_wifi_on` tinyint(1) NOT NULL DEFAULT 0,
  `is_mock_location` tinyint(1) NOT NULL DEFAULT 0,
  `battery_percentage` tinyint(3) UNSIGNED DEFAULT NULL,
  `signal_strength` varchar(255) DEFAULT NULL,
  `last_seen_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `employee_locations`
--

CREATE TABLE `employee_locations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `latitude` decimal(10,7) NOT NULL,
  `longitude` decimal(10,7) NOT NULL,
  `accuracy` decimal(8,2) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `tracked_at` timestamp NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `employee_salaries`
--

CREATE TABLE `employee_salaries` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `salary_period` varchar(50) DEFAULT NULL,
  `salary_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `monthly_salary` decimal(12,2) NOT NULL DEFAULT 0.00,
  `working_days` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `present_days` decimal(5,2) NOT NULL DEFAULT 0.00,
  `half_days` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `paid_leave_days` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `unpaid_leave_days` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `absent_days` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `per_day_salary` decimal(12,2) NOT NULL DEFAULT 0.00,
  `gross_salary` decimal(12,2) NOT NULL DEFAULT 0.00,
  `half_day_deduction` decimal(12,2) NOT NULL DEFAULT 0.00,
  `unpaid_leave_deduction` decimal(12,2) NOT NULL DEFAULT 0.00,
  `absent_deduction` decimal(12,2) NOT NULL DEFAULT 0.00,
  `attendance_deduction` decimal(12,2) NOT NULL DEFAULT 0.00,
  `other_deductions` decimal(12,2) NOT NULL DEFAULT 0.00,
  `overtime_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `net_salary` decimal(12,2) NOT NULL DEFAULT 0.00,
  `calculated_at` timestamp NULL DEFAULT NULL,
  `paid_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `remaining_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `payment_date` date DEFAULT NULL,
  `payment_method_id` bigint(20) UNSIGNED DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `status` varchar(30) NOT NULL DEFAULT 'paid',
  `paid_by` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `salary` decimal(12,2) NOT NULL,
  `salary_type` enum('daily','weekly','monthly') NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `excel_imports`
--

CREATE TABLE `excel_imports` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `module` varchar(255) NOT NULL,
  `filename` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'queued',
  `total_rows` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `imported_rows` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `skipped_rows` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `failed_rows` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `errors` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`errors`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `expenses`
--

CREATE TABLE `expenses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `amount` decimal(14,2) NOT NULL,
  `main_category_id` int(11) DEFAULT NULL,
  `category_id` int(10) UNSIGNED NOT NULL,
  `project_id` int(10) UNSIGNED DEFAULT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `current_date` datetime NOT NULL,
  `description` text DEFAULT NULL,
  `paid_amt` decimal(14,2) NOT NULL DEFAULT 0.00,
  `unpaid_amt` decimal(14,2) NOT NULL DEFAULT 0.00,
  `extra_amt` decimal(14,2) DEFAULT 0.00,
  `image` varchar(250) DEFAULT NULL,
  `editedBy` int(11) DEFAULT NULL,
  `payment_mode` int(11) DEFAULT NULL,
  `payment_method_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `reason` varchar(255) DEFAULT NULL,
  `labour_id` int(11) DEFAULT NULL,
  `vendor_id` int(11) DEFAULT NULL,
  `is_advance` int(11) DEFAULT NULL,
  `source_type` varchar(50) DEFAULT NULL,
  `source_id` bigint(20) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `expenses_unpaid_date`
--

CREATE TABLE `expenses_unpaid_date` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `expense_id` bigint(20) UNSIGNED NOT NULL,
  `vendor_expense_transaction_id` bigint(20) UNSIGNED DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `paid_amount` decimal(14,2) NOT NULL,
  `current_date` date DEFAULT NULL,
  `current_time` varchar(20) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `expense_transactions`
--

CREATE TABLE `expense_transactions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `main_category_id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `image_path` varchar(255) DEFAULT NULL,
  `project_id` bigint(20) UNSIGNED DEFAULT NULL,
  `description` text DEFAULT NULL,
  `paid_amount` decimal(18,2) NOT NULL DEFAULT 0.00,
  `payment_mode` varchar(255) DEFAULT NULL,
  `payment_method_id` bigint(20) UNSIGNED DEFAULT NULL,
  `current_date` date NOT NULL,
  `current_time` varchar(20) NOT NULL,
  `active_status` tinyint(1) NOT NULL DEFAULT 1,
  `delete_status` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `source_type` varchar(50) DEFAULT NULL,
  `source_id` bigint(20) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `labours`
--

CREATE TABLE `labours` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `job_title` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `phone_number` varchar(255) NOT NULL,
  `labour_role_id` bigint(20) UNSIGNED NOT NULL,
  `gender` enum('male','female','other') NOT NULL,
  `salary` decimal(12,2) NOT NULL,
  `advance_amt` decimal(14,2) NOT NULL DEFAULT 0.00,
  `labour_role` varchar(255) DEFAULT NULL,
  `government_photo` varchar(255) DEFAULT NULL,
  `government_image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `labour_assignments`
--

CREATE TABLE `labour_assignments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `labour_id` bigint(20) UNSIGNED NOT NULL,
  `project_id` bigint(20) UNSIGNED NOT NULL,
  `employee_id` bigint(20) UNSIGNED DEFAULT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'active',
  `notes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `labour_attendances`
--

CREATE TABLE `labour_attendances` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `labour_id` bigint(20) UNSIGNED NOT NULL,
  `employee_id` bigint(20) UNSIGNED NOT NULL,
  `attendance_date` date NOT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'present',
  `notes` text DEFAULT NULL,
  `labour_salary_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `labour_expense_transactions`
--

CREATE TABLE `labour_expense_transactions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `main_category_id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `image_path` varchar(255) DEFAULT NULL,
  `project_id` bigint(20) UNSIGNED DEFAULT NULL,
  `description` text DEFAULT NULL,
  `amount` decimal(14,2) NOT NULL DEFAULT 0.00,
  `paid_amount` decimal(18,2) NOT NULL DEFAULT 0.00,
  `unpaid_amount` decimal(14,2) NOT NULL DEFAULT 0.00,
  `extra_amount` decimal(14,2) NOT NULL DEFAULT 0.00,
  `payment_mode` varchar(255) DEFAULT NULL,
  `payment_method_id` bigint(20) UNSIGNED DEFAULT NULL,
  `labour_id` bigint(20) UNSIGNED NOT NULL,
  `salary` decimal(18,2) NOT NULL DEFAULT 0.00,
  `current_date` date NOT NULL,
  `current_time` varchar(20) NOT NULL,
  `active_status` tinyint(1) NOT NULL DEFAULT 1,
  `delete_status` tinyint(1) NOT NULL DEFAULT 0,
  `delete_reason` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `labour_roles`
--

CREATE TABLE `labour_roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `salary_type` enum('daily','weekly','monthly') NOT NULL,
  `salary` decimal(12,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `labour_roles`
--

INSERT INTO `labour_roles` (`id`, `name`, `salary_type`, `salary`, `created_at`, `updated_at`) VALUES
(1, 'Barbender', 'daily', 1200.00, '2026-04-02 00:49:47', '2026-04-02 00:49:47'),
(2, 'MASON TYP 1', 'daily', 1300.00, '2026-04-04 04:33:35', '2026-04-04 04:33:35');

-- --------------------------------------------------------

--
-- Table structure for table `labour_salaries`
--

CREATE TABLE `labour_salaries` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `labour_id` bigint(20) UNSIGNED NOT NULL,
  `salary_period_start` date DEFAULT NULL,
  `salary_period_end` date DEFAULT NULL,
  `salary_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `paid_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `advance_adjusted` decimal(12,2) NOT NULL DEFAULT 0.00,
  `advance_paid` tinyint(1) NOT NULL DEFAULT 0,
  `remaining_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `payment_date` date NOT NULL,
  `payment_method_id` bigint(20) UNSIGNED DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `paid_by` bigint(20) UNSIGNED DEFAULT NULL,
  `status` varchar(30) NOT NULL DEFAULT 'paid',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `labour_wallet_allocations`
--

CREATE TABLE `labour_wallet_allocations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `reversal_transaction_id` bigint(20) UNSIGNED NOT NULL,
  `credit_transaction_id` bigint(20) UNSIGNED NOT NULL,
  `amount` decimal(14,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `labour_wallet_transactions`
--

CREATE TABLE `labour_wallet_transactions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `labour_id` bigint(20) UNSIGNED NOT NULL,
  `employee_id` bigint(20) UNSIGNED NOT NULL,
  `type` varchar(20) NOT NULL COMMENT 'credit, reverse',
  `amount` decimal(14,2) NOT NULL,
  `payment_method_id` bigint(20) UNSIGNED NOT NULL,
  `notes` text DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `current_date` date DEFAULT NULL,
  `current_time` varchar(20) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `leave_requests`
--

CREATE TABLE `leave_requests` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `leave_type_id` bigint(20) UNSIGNED NOT NULL,
  `from_date` date NOT NULL,
  `to_date` date NOT NULL,
  `document` text DEFAULT NULL,
  `remarks` text DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'pending',
  `created_by_id` bigint(20) UNSIGNED DEFAULT NULL,
  `approved_by_id` bigint(20) UNSIGNED DEFAULT NULL,
  `approved_at` timestamp NULL DEFAULT NULL,
  `approver_remarks` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `leave_types`
--

CREATE TABLE `leave_types` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `leave_types`
--

INSERT INTO `leave_types` (`id`, `name`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Casual Leave', 'active', '2026-09-04 13:43:51', '2026-09-04 13:43:51'),
(2, 'Sick Leave', 'active', '2026-09-04 13:43:51', '2026-09-04 13:43:51'),
(3, 'Permission', 'active', '2026-09-04 13:43:51', '2026-09-04 13:43:51');

-- --------------------------------------------------------

--
-- Table structure for table `location_trackings`
--

CREATE TABLE `location_trackings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `attendance_id` bigint(20) UNSIGNED NOT NULL,
  `employee_id` bigint(20) UNSIGNED NOT NULL,
  `device_id` varchar(255) DEFAULT NULL,
  `client_uuid` varchar(255) DEFAULT NULL,
  `latitude` decimal(10,7) NOT NULL,
  `longitude` decimal(10,7) NOT NULL,
  `accuracy` decimal(8,2) DEFAULT NULL,
  `speed` decimal(8,2) DEFAULT NULL,
  `bearing` decimal(6,2) DEFAULT NULL,
  `activity` varchar(255) DEFAULT NULL,
  `is_gps_on` tinyint(1) NOT NULL DEFAULT 1,
  `is_wifi_on` tinyint(1) NOT NULL DEFAULT 0,
  `is_mock_location` tinyint(1) NOT NULL DEFAULT 0,
  `is_offline` tinyint(1) NOT NULL DEFAULT 0,
  `is_ignored` tinyint(1) NOT NULL DEFAULT 0,
  `ignored_reason` varchar(255) DEFAULT NULL,
  `processed_at` timestamp NULL DEFAULT NULL,
  `segment_index` int(10) UNSIGNED DEFAULT NULL,
  `battery_percentage` tinyint(3) UNSIGNED DEFAULT NULL,
  `signal_strength` varchar(255) DEFAULT NULL,
  `type` varchar(255) NOT NULL DEFAULT 'travelling',
  `recorded_at` timestamp NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `main_categories`
--

CREATE TABLE `main_categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `main_categories`
--

INSERT INTO `main_categories` (`id`, `name`, `status`, `created_at`, `updated_at`) VALUES
(1, 'PLUMBING', 'active', '2026-04-03 22:59:39', '2026-04-20 22:54:52'),
(2, 'CIVIL', 'active', '2026-04-04 04:35:16', '2026-04-04 04:35:16'),
(3, 'ELECTRICAL', 'active', '2026-04-04 04:37:57', '2026-04-13 22:40:32'),
(5, 'ELECTRONICS', 'active', '2026-04-17 23:46:48', '2026-04-26 23:50:49'),
(6, 'CIVIL N', 'active', '2026-06-13 07:39:00', '2026-06-13 07:39:00'),
(7, 'PAINTING', 'active', '2026-06-13 07:39:01', '2026-06-13 07:39:01'),
(8, 'CIV MATERIALS', 'active', '2026-06-13 07:39:01', '2026-06-13 07:39:01'),
(9, 'OFF DISBURSEMENTS', 'active', '2026-06-13 07:39:01', '2026-06-13 07:39:01'),
(10, 'CARPENTRY', 'active', '2026-06-13 07:39:02', '2026-06-13 07:39:02'),
(11, 'OTHERS', 'active', '2026-06-13 07:39:02', '2026-06-13 07:39:02'),
(12, 'CLEANING', 'active', '2026-06-13 07:39:15', '2026-06-13 07:39:15'),
(13, 'GRILL', 'active', '2026-06-13 11:37:55', '2026-06-13 11:37:55'),
(14, 'ELE MATERIALS', 'active', '2026-06-15 08:22:51', '2026-06-15 08:22:51'),
(15, 'DEMOS', 'active', '2026-06-15 08:22:51', '2026-06-15 08:22:51');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_03_26_050123_create_clients_table', 1),
(5, '2026_03_26_050124_create_employees_table', 1),
(6, '2026_03_26_050124_create_tasks_table', 1),
(7, '2026_03_26_050127_create_projects_table', 1),
(8, '2026_03_26_050128_create_roles_table', 1),
(9, '2026_03_26_050129_create_permissions_table', 1),
(10, '2026_03_26_050130_create_role_permission_table', 1),
(11, '2026_03_26_050131_create_user_roles_table', 1),
(12, '2026_03_27_100817_add_password_to_employees_table', 1),
(13, '2026_03_26_050125_create_payments_table', 2),
(14, '2026_03_26_050126_create_expenses_table', 2),
(15, '2026_03_27_110000_create_quotations_table', 3),
(16, '2026_03_27_110100_create_quotation_items_table', 3),
(17, '2026_03_27_110200_create_payment_stages_table', 3),
(18, '2026_03_27_110300_create_variations_table', 3),
(19, '2026_03_27_110400_add_stage_id_to_payments_table', 3),
(20, '2026_03_31_000001_add_employee_fields_to_users_table', 4),
(21, '2026_03_31_000002_update_user_roles_table_for_users', 4),
(22, '2026_03_31_000003_create_model_has_permissions_table', 4),
(23, '2026_03_31_000004_change_users_role_default_to_employee', 5),
(24, '2026_03_31_000005_sync_user_roles_from_role_column', 6),
(25, '2026_04_02_000001_create_labour_roles_table', 7),
(26, '2026_04_02_000002_create_labours_table', 7),
(27, '2026_04_03_044811_create_permission_tables', 8),
(28, '2026_04_03_120000_normalize_permission_keys', 8),
(29, '2026_04_03_090959_create_vendors_table', 9),
(30, '2026_04_03_091001_create_main_categories_table', 9),
(31, '2026_04_03_091002_create_categories_table', 9),
(32, '2024_01_01_000000_add_quotation_fields', 10),
(33, '2026_03_27_110150_create_quotation_schedules_table', 10),
(34, '2026_03_27_110160_create_quotation_terms_table', 10),
(35, '2024_11_15_123456_add_new_quotation_fields_to_quotations_table', 11),
(36, '2026_04_09_053738_create_category_main_category_table', 12),
(37, '2026_04_10_000100_create_employee_salaries_table', 13),
(38, '2026_04_10_000110_add_employee_salary_permissions', 13),
(39, '2026_04_10_000120_add_auto_repeat_to_tasks_table', 14),
(40, '2026_04_09_053143_add_invoice_number_to_quotations_table', 15),
(41, '2026_04_15_000003_alter_description_on_quotation_items_table', 16),
(42, '2026_04_15_000001_add_project_and_totals_to_quotations_table', 16),
(43, '2026_04_15_000002_add_grouped_fields_to_quotation_items_table', 16),
(44, '2026_04_17_102800_create_category_main_category_pivot_table', 17),
(45, '2026_04_11_000001_create_stages_table', 18),
(46, '2026_04_11_000002_add_stage_id_to_tasks_table', 19),
(47, '2026_04_04_093331_add_columns_quotation_table', 20),
(48, '2026_04_04_093930_add_client_id_quotatins_table', 21),
(49, '2026_04_09_053412_add_salary_fields_to_users_table', 21),
(50, '2026_04_09_053733_create_category_main_category_table', 22),
(51, '2026_04_09_054048_alter_tasks_type_add_daily_weekly_enum', 22),
(52, '2026_04_11_000003_enhance_tasks_table', 22),
(53, '2026_04_12_000001_create_daily_activities_table', 22),
(54, '2026_04_12_000002_create_daily_materials_table', 22),
(55, '2026_04_12_000003_create_daily_labours_table', 22),
(56, '2024_11_16_000002_simplify_payment_stages_table', 23),
(62, '2026_05_18_151525_create_transfer_details_table', 24),
(63, '2026_05_12_000001_create_attendances_table', 25),
(64, '2026_05_11_000001_create_leave_types_table', 26),
(65, '2026_05_25_000001_add_crm_expense_fields_to_expenses_table', 27),
(66, '2026_05_25_000002_create_wallet_table', 28),
(67, '2026_05_25_000003_create_expenses_unpaid_date_table', 29),
(68, '2026_05_25_000004_add_crm_fields_to_labours_table', 30),
(69, '2026_05_25_000005_add_crm_fields_to_labour_expense_transactions_table', 31),
(70, '2026_05_25_000006_create_advance_history_table', 32),
(71, '2026_05_25_000007_add_advance_amt_to_vendors_table', 33),
(72, '2026_05_25_000008_add_crm_fields_to_vendor_expense_transactions_table', 34),
(73, '2026_06_13_000001_add_crm_balance_columns', 35),
(74, '2026_06_13_000002_rebuild_expenses_to_crm_schema', 36),
(75, '2026_06_13_000003_order_expenses_crm_columns', 37),
(76, '2026_06_13_000004_add_wallet_module_fields', 38),
(77, '2026_06_13_000005_rebuild_wallet_to_requested_schema', 39),
(78, '2024_11_16_000001_drop_invoice_number_add_quotation_number_to_quotations_table', 40),
(79, '2024_11_16_000003_add_quotation_id_update_payment_method_to_payments_table', 41),
(80, '2024_12_01_000001_add_status_to_clients_table', 42),
(81, '2024_12_01_000002_drop_budget_spent_from_projects_table', 42),
(82, '2024_12_01_000003_add_type_status_to_expenses_table', 43),
(83, '2026_04_24_055825_add_transaction_id_to_payments_table', 44),
(84, '2026_04_24_061002_add_quotation_id_to_payments_table', 44),
(85, '2026_04_29_120000_add_invoice_number_to_payments_table', 44),
(86, '2026_05_01_000001_add_due_date_to_payments_table', 45),
(87, '2026_05_11_000002_create_leave_requests_table', 46),
(88, '2026_05_18_200001_create_expense_transactions_table', 47),
(89, '2026_05_18_200002_create_labour_expense_transactions_table', 47),
(90, '2026_05_18_200003_create_vendor_expense_transactions_table', 47),
(91, '2026_07_08_000001_add_report_performance_indexes', 48),
(92, '2026_07_08_000002_add_missing_runtime_columns', 49),
(93, '2026_07_10_000001_create_mobile_api_tokens_table', 49),
(94, '2026_07_10_000002_create_employee_locations_table', 49),
(95, '2026_07_10_000003_create_mobile_wallet_transfers_table', 49),
(96, '2026_07_10_000004_create_employee_devices_table', 49),
(97, '2026_07_10_000005_create_location_trackings_table', 49),
(98, '2026_07_13_000001_create_app_settings_table', 49),
(99, '2026_07_14_000001_add_blocked_status_to_tasks_table', 49),
(100, '2026_07_15_000002_ensure_google_maps_api_key_app_setting', 49),
(101, '2026_07_16_000001_create_tools_materials_tables', 49),
(102, '2026_07_16_000002_upgrade_tools_materials_to_stock_ledger', 49),
(103, '2026_07_16_000003_add_advanced_fields_to_tools_materials', 49),
(104, '2026_07_16_000003_add_online_threshold_setting', 49),
(105, '2026_07_16_000004_add_premium_transfer_fields_to_tool_material_assignments', 49),
(106, '2026_07_17_000001_create_units_table', 49),
(107, '2026_07_21_000001_add_timeline_gps_filter_settings', 49),
(108, '2026_07_21_000002_add_bearing_to_tracking_tables', 49),
(109, '2026_07_21_000003_add_device_management_fields_to_employee_devices', 49),
(110, '2026_07_21_000003_relax_raw_tracking_capture_settings', 49),
(111, '2026_07_21_000004_add_tracking_validation_lookup_index', 49),
(112, '2026_07_21_000005_add_device_id_to_mobile_api_tokens', 49),
(113, '2026_07_21_000006_update_gps_polyline_processing_thresholds', 49),
(114, '2026_07_21_000007_adjust_gps_display_smoothing_tolerance', 49),
(115, '2026_07_22_000001_relax_weak_signal_tracking_thresholds', 49),
(116, '2026_07_22_000002_enforce_tracking_checklist_settings', 49),
(117, '2026_07_22_000003_align_raw_tracking_accuracy_threshold', 49),
(118, '2026_07_22_000004_add_offline_flag_to_location_trackings', 49),
(119, '2026_07_22_000005_add_client_uuid_to_location_trackings', 49),
(120, '2026_07_22_000006_add_employee_tracking_flow_settings', 49),
(121, '2026_07_22_000007_add_processing_flags_to_location_trackings', 49),
(122, '2026_07_23_000001_create_payment_methods_table', 49),
(123, '2026_07_23_000002_create_preorders_table', 49),
(124, '2026_07_23_000003_add_payment_method_to_variations_table', 49),
(125, '2026_07_23_000004_enhance_employee_salaries_table', 49),
(126, '2026_07_23_000005_create_labour_salaries_table', 49),
(127, '2026_07_23_000006_add_preorder_id_to_tool_material_assignments', 49),
(128, '2026_07_23_000007_add_wallet_source_fields_to_wallet_table', 49),
(129, '2026_07_23_153524_add_payment_method_id_to_remaining_tables', 49),
(130, '2026_07_23_170001_enhance_preorders_table', 49),
(131, '2026_07_23_170002_create_preorder_status_histories_table', 49),
(132, '2026_07_23_170003_create_preorder_advances_table', 49),
(133, '2026_07_23_170004_create_preorder_deliveries_table', 49),
(134, '2026_07_23_170005_create_preorder_documents_table', 49),
(135, '2026_07_23_170006_create_preorder_audit_logs_table', 49),
(136, '2026_07_24_103506_change_status_column_in_preorders_table', 49),
(137, '2026_07_24_110935_add_unique_index_to_users_phone_table', 49),
(138, '2026_07_27_000001_repair_missing_wallet_table', 49),
(139, '2026_07_27_000002_repair_missing_payments_table', 49),
(140, '2026_07_27_000003_repair_missing_leave_tables', 49),
(141, '2026_07_27_000004_backfill_wallet_opening_balances', 49),
(142, '2026_07_28_000001_add_source_fields_to_purchase_expense_sync', 49),
(143, '2026_08_03_000001_update_default_map_center_to_madurai', 49),
(144, '2026_08_04_000001_remove_check_in_auto_update_from_attendances', 49),
(145, '2026_08_17_000003_alter_expenses_monetary_columns_to_decimal', 49),
(146, '2026_08_18_000001_add_labour_id_to_transferdetails_table', 49),
(147, '2026_08_25_000001_add_payroll_breakdown_fields_to_employee_salaries', 49),
(148, '2026_08_31_000001_create_labour_attendances_table', 49),
(149, '2026_08_31_000002_create_notifications_table_if_missing', 49),
(150, '2026_08_31_000003_create_excel_imports_table', 49),
(151, '2026_09_02_000001_enhance_labour_salaries_and_advance_history', 49),
(152, '2026_09_04_000001_create_labour_assignments_table', 49),
(153, '2026_09_10_000001_add_labour_salary_id_to_labour_attendances_table', 50),
(154, '2026_09_16_000001_create_labour_wallet_transactions_and_allocations_tables', 51),
(155, '2026_09_07_000001_add_payment_method_id_to_advance_history_table', 52),
(156, '2026_09_08_000001_add_advance_paid_to_labour_salaries_table', 53),
(157, '2026_09_20_000001_alter_wallet_amount_to_decimal', 54),
(158, '2026_09_22_000001_harden_employee_salaries_and_attendances_unique_indexes', 55),
(159, '2026_10_07_000001_add_is_employee_to_users_table', 56),
(160, '2026_10_07_000002_add_user_id_to_employees_table', 56);

-- --------------------------------------------------------

--
-- Table structure for table `mobile_api_tokens`
--

CREATE TABLE `mobile_api_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL DEFAULT 'mobile',
  `device_id` varchar(255) DEFAULT NULL,
  `token_hash` varchar(64) NOT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `mobile_wallet_transfers`
--

CREATE TABLE `mobile_wallet_transfers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `from_user_id` bigint(20) UNSIGNED NOT NULL,
  `to_user_id` bigint(20) UNSIGNED NOT NULL,
  `amount` decimal(14,2) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` char(36) NOT NULL,
  `type` varchar(255) NOT NULL,
  `notifiable_type` varchar(255) NOT NULL,
  `notifiable_id` bigint(20) UNSIGNED NOT NULL,
  `data` text NOT NULL,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `invoice_number` varchar(255) DEFAULT NULL,
  `payment_code` varchar(255) DEFAULT NULL,
  `project_id` bigint(20) UNSIGNED DEFAULT NULL,
  `stage_id` bigint(20) UNSIGNED DEFAULT NULL,
  `client_id` bigint(20) UNSIGNED DEFAULT NULL,
  `quotation_id` bigint(20) UNSIGNED NOT NULL,
  `amount` decimal(14,2) NOT NULL,
  `payment_method` enum('cash','bank_transfer') NOT NULL DEFAULT 'bank_transfer',
  `payment_method_id` bigint(20) UNSIGNED DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'pending',
  `due_date` date DEFAULT NULL,
  `payment_date` date DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `transaction_id` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `payment_methods`
--

CREATE TABLE `payment_methods` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `code` varchar(255) NOT NULL,
  `type` varchar(255) DEFAULT NULL,
  `active_status` tinyint(1) NOT NULL DEFAULT 1,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `payment_methods`
--

INSERT INTO `payment_methods` (`id`, `name`, `code`, `type`, `active_status`, `sort_order`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 'CASH', 'CASH', NULL, 1, 1, NULL, '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(2, 'HDFC', 'HDFC', NULL, 1, 2, NULL, '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(3, 'SBI', 'SBI', NULL, 1, 3, NULL, '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(4, 'GPAY', 'GPAY', NULL, 1, 4, NULL, '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(5, 'PHONE PE', 'PHONE_PE', NULL, 1, 5, NULL, '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(6, 'KVBL', 'KVBL', NULL, 1, 6, NULL, '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(7, 'KOTAK MAHINDRA', 'KOTAK_MAHINDRA', NULL, 1, 7, NULL, '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(8, 'TMB', 'TMB', NULL, 1, 8, NULL, '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(9, 'EQUITAS', 'EQUITAS', NULL, 1, 9, NULL, '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(10, 'BANK TRANSFER', 'BANK_TRANSFER', NULL, 1, 10, NULL, '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(11, 'UPI', 'UPI', NULL, 1, 11, NULL, '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(12, 'NEFT', 'NEFT', NULL, 1, 12, NULL, '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(13, 'RTGS', 'RTGS', NULL, 1, 13, NULL, '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(14, 'IMPS', 'IMPS', NULL, 1, 14, NULL, '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(15, 'CHEQUE', 'CHEQUE', NULL, 1, 15, NULL, '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(16, 'CREDIT CARD', 'CREDIT_CARD', NULL, 1, 16, NULL, '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(17, 'DEBIT CARD', 'DEBIT_CARD', NULL, 1, 17, NULL, '2026-09-04 13:43:50', '2026-09-04 13:43:50');

-- --------------------------------------------------------

--
-- Table structure for table `payment_stages`
--

CREATE TABLE `payment_stages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `stage_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `project_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `payment_stages`
--

INSERT INTO `payment_stages` (`id`, `stage_name`, `created_at`, `updated_at`, `project_id`) VALUES
(1, 'stage1', '2026-04-04 00:14:37', '2026-04-04 00:14:37', 0),
(2, 'stage2', '2026-04-21 23:16:24', '2026-04-21 23:16:24', 0),
(3, 'stage3', '2026-04-28 23:43:41', '2026-04-28 23:43:41', 0),
(4, 'stage4', '2026-04-29 04:21:18', '2026-04-29 04:21:18', 0);

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `key` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `key`, `created_at`, `updated_at`) VALUES
(41, 'List Roles', 'roles-list', '2026-04-02 05:43:11', '2026-04-03 00:40:55'),
(42, 'Create Roles', 'roles-create', '2026-04-02 05:43:12', '2026-04-03 00:40:55'),
(43, 'Edit Roles', 'roles-edit', '2026-04-02 05:43:12', '2026-04-03 00:40:55'),
(44, 'Delete Roles', 'roles-delete', '2026-04-02 05:43:12', '2026-04-03 00:40:55'),
(45, 'List Permissions', 'permissions-list', '2026-04-02 05:43:12', '2026-04-03 00:40:55'),
(46, 'Create Permissions', 'permissions-create', '2026-04-02 05:43:12', '2026-04-03 00:40:55'),
(47, 'Edit Permissions', 'permissions-edit', '2026-04-02 05:43:12', '2026-04-03 00:40:55'),
(48, 'Delete Permissions', 'permissions-delete', '2026-04-02 05:43:13', '2026-04-03 00:40:55'),
(49, 'List Clients', 'clients-list', '2026-04-02 05:43:13', '2026-04-03 00:40:55'),
(50, 'Create Clients', 'clients-create', '2026-04-02 05:43:13', '2026-04-03 00:40:55'),
(51, 'Edit Clients', 'clients-edit', '2026-04-02 05:43:13', '2026-04-03 00:40:56'),
(52, 'Delete Clients', 'clients-delete', '2026-04-02 05:43:13', '2026-04-03 00:40:56'),
(53, 'List Projects', 'projects-list', '2026-04-02 05:43:13', '2026-04-03 00:40:56'),
(54, 'Create Projects', 'projects-create', '2026-04-02 05:43:13', '2026-04-03 00:40:56'),
(55, 'Edit Projects', 'projects-edit', '2026-04-02 05:43:13', '2026-04-03 00:40:56'),
(56, 'Delete Projects', 'projects-delete', '2026-04-02 05:43:13', '2026-04-03 00:40:56'),
(57, 'List Employees', 'employees-list', '2026-04-02 05:43:13', '2026-04-03 00:40:56'),
(58, 'Create Employees', 'employees-create', '2026-04-02 05:43:13', '2026-04-03 00:40:56'),
(59, 'Edit Employees', 'employees-edit', '2026-04-02 05:43:13', '2026-04-03 00:40:56'),
(60, 'Delete Employees', 'employees-delete', '2026-04-02 05:43:13', '2026-04-03 00:40:56'),
(61, 'List Tasks', 'tasks-list', '2026-04-02 05:43:13', '2026-04-03 00:40:56'),
(62, 'Create Tasks', 'tasks-create', '2026-04-02 05:43:13', '2026-04-03 00:40:56'),
(63, 'Edit Tasks', 'tasks-edit', '2026-04-02 05:43:13', '2026-04-03 00:40:56'),
(64, 'Delete Tasks', 'tasks-delete', '2026-04-02 05:43:13', '2026-04-03 00:40:56'),
(65, 'List Payments', 'payments-list', '2026-04-02 05:43:13', '2026-04-03 00:40:56'),
(66, 'Create Payments', 'payments-create', '2026-04-02 05:43:13', '2026-04-03 00:40:56'),
(67, 'Edit Payments', 'payments-edit', '2026-04-02 05:43:13', '2026-04-03 00:40:56'),
(68, 'Delete Payments', 'payments-delete', '2026-04-02 05:43:13', '2026-04-03 00:40:56'),
(69, 'List Payment Stages', 'payment-stages-list', '2026-04-02 05:43:13', '2026-04-03 00:40:56'),
(70, 'Create Payment Stages', 'payment-stages-create', '2026-04-02 05:43:13', '2026-04-03 00:40:56'),
(71, 'Edit Payment Stages', 'payment-stages-edit', '2026-04-02 05:43:13', '2026-04-03 00:40:56'),
(72, 'Delete Payment Stages', 'payment-stages-delete', '2026-04-02 05:43:13', '2026-04-03 00:40:56'),
(73, 'List Variations', 'variations-list', '2026-04-02 05:43:13', '2026-04-03 00:40:57'),
(74, 'Create Variations', 'variations-create', '2026-04-02 05:43:13', '2026-04-03 00:40:57'),
(75, 'Edit Variations', 'variations-edit', '2026-04-02 05:43:13', '2026-04-03 00:40:57'),
(76, 'Delete Variations', 'variations-delete', '2026-04-02 05:43:13', '2026-04-03 00:40:57'),
(77, 'List Labour Roles', 'labour-roles-list', '2026-04-02 05:43:13', '2026-04-03 00:40:57'),
(78, 'Create Labour Roles', 'labour-roles-create', '2026-04-02 05:43:13', '2026-04-03 00:40:57'),
(79, 'Edit Labour Roles', 'labour-roles-edit', '2026-04-02 05:43:13', '2026-04-03 00:40:57'),
(80, 'Delete Labour Roles', 'labour-roles-delete', '2026-04-02 05:43:13', '2026-04-03 00:40:57'),
(81, 'List Labours', 'labours-list', '2026-04-02 05:43:14', '2026-04-03 00:40:57'),
(82, 'Create Labours', 'labours-create', '2026-04-02 05:43:14', '2026-04-03 00:40:57'),
(83, 'Edit Labours', 'labours-edit', '2026-04-02 05:43:14', '2026-04-03 00:40:57'),
(84, 'Delete Labours', 'labours-delete', '2026-04-02 05:43:14', '2026-04-03 00:40:57'),
(85, 'List Quotations', 'quotations-list', '2026-04-02 05:43:14', '2026-04-03 00:40:57'),
(86, 'Create Quotations', 'quotations-create', '2026-04-02 05:43:14', '2026-04-03 00:40:57'),
(87, 'Edit Quotations', 'quotations-edit', '2026-04-02 05:43:14', '2026-04-03 00:40:57'),
(88, 'Delete Quotations', 'quotations-delete', '2026-04-02 05:43:14', '2026-04-03 00:40:57'),
(89, 'List Vendors', 'vendors-list', '2026-04-03 03:39:44', '2026-04-03 03:39:44'),
(90, 'Create Vendors', 'vendors-create', '2026-04-03 03:39:44', '2026-04-03 03:39:44'),
(91, 'Edit Vendors', 'vendors-edit', '2026-04-03 03:39:45', '2026-04-03 03:39:45'),
(92, 'Delete Vendors', 'vendors-delete', '2026-04-03 03:39:45', '2026-04-03 03:39:45'),
(93, 'List Main Categories', 'main-categories-list', '2026-04-03 03:39:45', '2026-04-03 03:39:45'),
(94, 'Create Main Categories', 'main-categories-create', '2026-04-03 03:39:45', '2026-04-03 03:39:45'),
(95, 'Edit Main Categories', 'main-categories-edit', '2026-04-03 03:39:45', '2026-04-03 03:39:45'),
(96, 'Delete Main Categories', 'main-categories-delete', '2026-04-03 03:39:45', '2026-04-03 03:39:45'),
(97, 'List Categories', 'categories-list', '2026-04-03 03:39:45', '2026-04-03 03:39:45'),
(98, 'Create Categories', 'categories-create', '2026-04-03 03:39:45', '2026-04-03 03:39:45'),
(99, 'Edit Categories', 'categories-edit', '2026-04-03 03:39:45', '2026-04-03 03:39:45'),
(100, 'Delete Categories', 'categories-delete', '2026-04-03 03:39:45', '2026-04-03 03:39:45'),
(101, 'List Employee Salary', 'employee-salary-list', '2026-04-09 04:59:59', '2026-04-09 04:59:59'),
(102, 'Create Employee Salary', 'employee-salary-create', '2026-04-09 04:59:59', '2026-04-09 04:59:59'),
(103, 'Edit Employee Salary', 'employee-salary-edit', '2026-04-09 04:59:59', '2026-04-09 04:59:59'),
(104, 'Delete Employee Salary', 'employee-salary-delete', '2026-04-09 04:59:59', '2026-04-09 04:59:59'),
(105, 'List Employee Salary', 'employees-salary-list', NULL, NULL),
(106, 'Create Employee Salary', 'employees-salary-create', NULL, NULL),
(107, 'Edit Employee Salary', 'employees-salary-edit', NULL, NULL),
(108, 'Delete Employee Salary', 'employees-salary-delete', NULL, NULL),
(109, 'List Leave Requests', 'leave-requests-list', '2026-05-11 23:59:46', '2026-05-11 23:59:46'),
(110, 'Create Leave Requests', 'leave-requests-create', '2026-05-11 23:59:46', '2026-05-11 23:59:46'),
(111, 'Edit Leave Requests', 'leave-requests-edit', '2026-05-11 23:59:46', '2026-05-11 23:59:46'),
(112, 'Delete Leave Requests', 'leave-requests-delete', '2026-05-11 23:59:47', '2026-05-11 23:59:47'),
(113, 'List Attendance', 'attendance-list', '2026-05-12 09:56:26', '2026-05-12 09:56:26'),
(114, 'Create Attendance', 'attendance-create', '2026-05-12 09:56:26', '2026-05-12 09:56:26'),
(115, 'Edit Attendance', 'attendance-edit', '2026-05-12 09:56:26', '2026-05-12 09:56:26'),
(116, 'Delete Attendance', 'attendance-delete', '2026-05-12 09:56:26', '2026-05-12 09:56:26'),
(117, 'List Expense Reports', 'expense-reports-list', '2026-05-12 10:00:22', '2026-05-12 10:00:22'),
(118, 'Create Expense Reports', 'expense-reports-create', '2026-05-12 10:00:22', '2026-05-12 10:00:22'),
(119, 'Edit Expense Reports', 'expense-reports-edit', '2026-05-12 10:00:22', '2026-05-12 10:00:22'),
(120, 'Delete Expense Reports', 'expense-reports-delete', '2026-05-12 10:00:22', '2026-05-12 10:00:22'),
(121, 'List Expenses', 'expenses-list', '2026-05-19 10:28:38', '2026-05-19 10:28:38'),
(122, 'Create Expenses', 'expenses-create', '2026-05-19 10:28:38', '2026-05-19 10:28:38'),
(123, 'Edit Expenses', 'expenses-edit', '2026-05-19 10:28:38', '2026-05-19 10:28:38'),
(124, 'Delete Expenses', 'expenses-delete', '2026-05-19 10:28:38', '2026-05-19 10:28:38'),
(125, 'List Transfers', 'transfers-list', '2026-05-19 10:28:38', '2026-05-19 10:28:38'),
(126, 'Create Transfers', 'transfers-create', '2026-05-19 10:28:38', '2026-05-19 10:28:38'),
(127, 'Edit Transfers', 'transfers-edit', '2026-05-19 10:28:38', '2026-05-19 10:28:38'),
(128, 'Delete Transfers', 'transfers-delete', '2026-05-19 10:28:38', '2026-05-19 10:28:38'),
(136, 'List Tools & Materials', 'tools-materials-list', NULL, NULL),
(137, 'Create Tools & Materials', 'tools-materials-create', NULL, NULL),
(138, 'Edit Tools & Materials', 'tools-materials-edit', NULL, NULL),
(139, 'Delete Tools & Materials', 'tools-materials-delete', NULL, NULL),
(140, 'List Units', 'units-list', '2026-09-04 13:43:49', '2026-09-04 13:43:49'),
(141, 'Create Units', 'units-create', '2026-09-04 13:43:49', '2026-09-04 13:43:49'),
(142, 'Edit Units', 'units-edit', '2026-09-04 13:43:49', '2026-09-04 13:43:49'),
(143, 'Delete Units', 'units-delete', '2026-09-04 13:43:49', '2026-09-04 13:43:49'),
(144, 'List Payment Methods', 'payment-methods-list', '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(145, 'Create Payment Methods', 'payment-methods-create', '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(146, 'Edit Payment Methods', 'payment-methods-edit', '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(147, 'Delete Payment Methods', 'payment-methods-delete', '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(148, 'List Labour Salaries', 'labour-salaries-list', '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(149, 'Create Labour Salaries', 'labour-salaries-create', '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(150, 'Edit Labour Salaries', 'labour-salaries-edit', '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(151, 'Delete Labour Salaries', 'labour-salaries-delete', '2026-09-04 13:43:50', '2026-09-04 13:43:50'),
(152, 'List Labour Assignments', 'labour-assignments-list', '2026-09-04 16:01:59', '2026-09-04 16:01:59'),
(153, 'Create Labour Assignments', 'labour-assignments-create', '2026-09-04 16:01:59', '2026-09-04 16:01:59'),
(154, 'Edit Labour Assignments', 'labour-assignments-edit', '2026-09-04 16:01:59', '2026-09-04 16:01:59'),
(155, 'Delete Labour Assignments', 'labour-assignments-delete', '2026-09-04 16:01:59', '2026-09-04 16:01:59');

-- --------------------------------------------------------

--
-- Table structure for table `preorders`
--

CREATE TABLE `preorders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `reference_no` varchar(255) NOT NULL,
  `tool_material_id` bigint(20) UNSIGNED NOT NULL,
  `vendor_id` bigint(20) UNSIGNED DEFAULT NULL,
  `quantity` decimal(12,2) NOT NULL DEFAULT 0.00,
  `unit` varchar(50) NOT NULL DEFAULT 'Nos',
  `rate` decimal(12,2) NOT NULL DEFAULT 0.00,
  `expected_rate` decimal(12,2) DEFAULT NULL,
  `estimated_amount` decimal(12,2) DEFAULT NULL,
  `gst_percent` decimal(5,2) NOT NULL DEFAULT 0.00,
  `gst_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `total_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `advance_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `remaining_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `expected_delivery_date` date DEFAULT NULL,
  `required_date` date DEFAULT NULL,
  `purchase_date` date DEFAULT NULL,
  `preorder_date` date NOT NULL,
  `payment_method_id` bigint(20) UNSIGNED DEFAULT NULL,
  `status` varchar(50) NOT NULL DEFAULT 'pending_approval',
  `notes` text DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `approved_by` bigint(20) UNSIGNED DEFAULT NULL,
  `approval_date` timestamp NULL DEFAULT NULL,
  `rejection_reason` text DEFAULT NULL,
  `delivery_status` varchar(50) NOT NULL DEFAULT 'pending',
  `payment_status` varchar(50) NOT NULL DEFAULT 'unpaid',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `preorder_advances`
--

CREATE TABLE `preorder_advances` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `preorder_id` bigint(20) UNSIGNED NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  `payment_method_id` bigint(20) UNSIGNED NOT NULL,
  `payment_date` date NOT NULL,
  `reference_number` varchar(100) DEFAULT NULL,
  `paid_by` bigint(20) UNSIGNED NOT NULL,
  `notes` text DEFAULT NULL,
  `attachment_path` varchar(255) DEFAULT NULL,
  `wallet_debited` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `preorder_audit_logs`
--

CREATE TABLE `preorder_audit_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `preorder_id` bigint(20) UNSIGNED NOT NULL,
  `action` varchar(100) NOT NULL,
  `description` text NOT NULL,
  `performed_by` bigint(20) UNSIGNED NOT NULL,
  `metadata` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`metadata`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `preorder_deliveries`
--

CREATE TABLE `preorder_deliveries` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `preorder_id` bigint(20) UNSIGNED NOT NULL,
  `delivery_number` varchar(100) NOT NULL,
  `quantity` decimal(12,2) NOT NULL,
  `delivery_date` date NOT NULL,
  `challan_no` varchar(100) DEFAULT NULL,
  `received_by` bigint(20) UNSIGNED NOT NULL,
  `notes` text DEFAULT NULL,
  `assignment_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `preorder_documents`
--

CREATE TABLE `preorder_documents` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `preorder_id` bigint(20) UNSIGNED NOT NULL,
  `document_type` varchar(50) NOT NULL,
  `title` varchar(255) NOT NULL,
  `file_path` varchar(500) NOT NULL,
  `file_size` bigint(20) UNSIGNED DEFAULT NULL,
  `uploaded_by` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `preorder_status_histories`
--

CREATE TABLE `preorder_status_histories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `preorder_id` bigint(20) UNSIGNED NOT NULL,
  `from_status` varchar(50) DEFAULT NULL,
  `to_status` varchar(50) NOT NULL,
  `changed_by` bigint(20) UNSIGNED NOT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `projects`
--

CREATE TABLE `projects` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `project_code` varchar(255) NOT NULL,
  `client_id` bigint(20) UNSIGNED NOT NULL,
  `manager_id` bigint(20) UNSIGNED DEFAULT NULL,
  `type` varchar(255) NOT NULL,
  `priority` varchar(255) NOT NULL DEFAULT 'medium',
  `status` varchar(255) NOT NULL DEFAULT 'planning',
  `progress` int(11) NOT NULL DEFAULT 0,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL,
  `advance_amt` decimal(14,2) NOT NULL DEFAULT 0.00,
  `profit` decimal(14,2) NOT NULL DEFAULT 0.00,
  `description` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `quotations`
--

CREATE TABLE `quotations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `quotation_number` varchar(255) NOT NULL,
  `validity_days` int(11) NOT NULL DEFAULT 30,
  `start_date` date DEFAULT NULL,
  `duration_days` int(11) NOT NULL DEFAULT 0,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `client_id` bigint(20) UNSIGNED DEFAULT NULL,
  `project_id` bigint(20) UNSIGNED DEFAULT NULL,
  `quotation_date` date DEFAULT NULL,
  `amount` decimal(14,2) DEFAULT NULL,
  `total_amount` decimal(14,2) NOT NULL DEFAULT 0.00,
  `sub_total` decimal(14,2) NOT NULL DEFAULT 0.00,
  `status` varchar(255) NOT NULL DEFAULT 'draft',
  `discount_percent` decimal(5,2) NOT NULL DEFAULT 0.00,
  `gst_percent` decimal(5,2) NOT NULL DEFAULT 0.00,
  `quotation_title` varchar(255) DEFAULT NULL,
  `main_title` varchar(255) DEFAULT NULL,
  `sub_title` varchar(255) DEFAULT NULL,
  `proposal_content` longtext DEFAULT NULL,
  `client_name` varchar(255) DEFAULT NULL,
  `client_address` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `quotation_items`
--

CREATE TABLE `quotation_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `quotation_id` bigint(20) UNSIGNED NOT NULL,
  `main_title` varchar(255) DEFAULT NULL,
  `main_title_order` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `item_order` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `description` text NOT NULL,
  `nos` decimal(10,2) DEFAULT NULL,
  `length` decimal(10,2) DEFAULT NULL,
  `breadth` decimal(10,2) DEFAULT NULL,
  `depth` decimal(10,2) DEFAULT NULL,
  `quantity` decimal(10,2) NOT NULL,
  `unit` varchar(50) DEFAULT NULL,
  `price` decimal(14,2) DEFAULT NULL,
  `rate` decimal(14,2) NOT NULL,
  `amount` decimal(14,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `quotation_schedules`
--

CREATE TABLE `quotation_schedules` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `quotation_id` bigint(20) UNSIGNED NOT NULL,
  `date_range` varchar(255) NOT NULL,
  `work_description` text NOT NULL,
  `duration` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `quotation_terms`
--

CREATE TABLE `quotation_terms` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `quotation_id` bigint(20) UNSIGNED NOT NULL,
  `term_text` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `description`, `created_at`, `updated_at`) VALUES
(1, 'Super Admin', 'Full system access', '2026-03-27 06:46:14', '2026-03-27 06:46:14'),
(2, 'Employee', 'test', '2026-03-27 07:08:45', '2026-03-27 07:08:45'),
(3, 'Manager', 'manager', '2026-03-30 23:28:18', '2026-03-30 23:28:18');

-- --------------------------------------------------------

--
-- Table structure for table `role_permission`
--

CREATE TABLE `role_permission` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `role_permission`
--

INSERT INTO `role_permission` (`id`, `role_id`, `permission_id`, `created_at`, `updated_at`) VALUES
(88, 1, 41, NULL, NULL),
(89, 1, 42, NULL, NULL),
(90, 1, 43, NULL, NULL),
(91, 1, 44, NULL, NULL),
(92, 1, 45, NULL, NULL),
(93, 1, 46, NULL, NULL),
(94, 1, 47, NULL, NULL),
(95, 1, 48, NULL, NULL),
(96, 1, 49, NULL, NULL),
(97, 1, 50, NULL, NULL),
(98, 1, 51, NULL, NULL),
(99, 1, 52, NULL, NULL),
(100, 1, 53, NULL, NULL),
(101, 1, 54, NULL, NULL),
(102, 1, 55, NULL, NULL),
(103, 1, 56, NULL, NULL),
(104, 1, 57, NULL, NULL),
(105, 1, 58, NULL, NULL),
(106, 1, 59, NULL, NULL),
(107, 1, 60, NULL, NULL),
(108, 1, 61, NULL, NULL),
(109, 1, 62, NULL, NULL),
(110, 1, 63, NULL, NULL),
(111, 1, 64, NULL, NULL),
(112, 1, 65, NULL, NULL),
(113, 1, 66, NULL, NULL),
(114, 1, 67, NULL, NULL),
(115, 1, 68, NULL, NULL),
(116, 1, 69, NULL, NULL),
(117, 1, 70, NULL, NULL),
(118, 1, 71, NULL, NULL),
(119, 1, 72, NULL, NULL),
(120, 1, 73, NULL, NULL),
(121, 1, 74, NULL, NULL),
(122, 1, 75, NULL, NULL),
(123, 1, 76, NULL, NULL),
(124, 1, 77, NULL, NULL),
(125, 1, 78, NULL, NULL),
(126, 1, 79, NULL, NULL),
(127, 1, 80, NULL, NULL),
(128, 1, 81, NULL, NULL),
(129, 1, 82, NULL, NULL),
(130, 1, 83, NULL, NULL),
(131, 1, 84, NULL, NULL),
(132, 1, 85, NULL, NULL),
(133, 1, 86, NULL, NULL),
(134, 1, 87, NULL, NULL),
(135, 1, 88, NULL, NULL),
(136, 3, 45, NULL, NULL),
(137, 3, 46, NULL, NULL),
(138, 3, 47, NULL, NULL),
(139, 3, 48, NULL, NULL),
(140, 3, 49, NULL, NULL),
(141, 3, 50, NULL, NULL),
(142, 3, 51, NULL, NULL),
(143, 3, 52, NULL, NULL),
(144, 2, 53, NULL, NULL),
(145, 3, 53, NULL, NULL),
(146, 3, 54, NULL, NULL),
(147, 3, 55, NULL, NULL),
(148, 3, 56, NULL, NULL),
(149, 3, 57, NULL, NULL),
(150, 3, 58, NULL, NULL),
(151, 3, 59, NULL, NULL),
(152, 3, 60, NULL, NULL),
(153, 3, 61, NULL, NULL),
(154, 3, 62, NULL, NULL),
(155, 3, 63, NULL, NULL),
(156, 3, 64, NULL, NULL),
(157, 3, 73, NULL, NULL),
(158, 3, 74, NULL, NULL),
(159, 3, 75, NULL, NULL),
(160, 3, 76, NULL, NULL),
(161, 3, 85, NULL, NULL),
(162, 3, 86, NULL, NULL),
(163, 3, 87, NULL, NULL),
(164, 3, 88, NULL, NULL),
(165, 1, 89, NULL, NULL),
(166, 1, 90, NULL, NULL),
(167, 1, 91, NULL, NULL),
(168, 1, 92, NULL, NULL),
(169, 1, 93, NULL, NULL),
(170, 1, 94, NULL, NULL),
(171, 1, 95, NULL, NULL),
(172, 1, 96, NULL, NULL),
(173, 1, 97, NULL, NULL),
(174, 1, 98, NULL, NULL),
(175, 1, 99, NULL, NULL),
(177, 1, 100, NULL, NULL),
(178, 1, 101, NULL, NULL),
(179, 1, 102, NULL, NULL),
(180, 1, 103, NULL, NULL),
(181, 1, 104, NULL, NULL),
(182, 3, 106, NULL, NULL),
(183, 3, 108, NULL, NULL),
(184, 3, 107, NULL, NULL),
(185, 3, 105, NULL, NULL),
(186, 1, 106, NULL, NULL),
(187, 1, 108, NULL, NULL),
(188, 1, 107, NULL, NULL),
(189, 1, 105, NULL, NULL),
(190, 1, 109, NULL, NULL),
(191, 1, 110, NULL, NULL),
(192, 1, 111, NULL, NULL),
(193, 1, 112, NULL, NULL),
(194, 3, 109, NULL, NULL),
(195, 3, 111, NULL, NULL),
(196, 3, 112, NULL, NULL),
(235, 1, 113, NULL, NULL),
(236, 1, 114, NULL, NULL),
(237, 1, 115, NULL, NULL),
(238, 1, 116, NULL, NULL),
(239, 1, 117, NULL, NULL),
(240, 1, 118, NULL, NULL),
(241, 1, 119, NULL, NULL),
(242, 1, 120, NULL, NULL),
(243, 1, 121, NULL, NULL),
(244, 1, 122, NULL, NULL),
(245, 1, 123, NULL, NULL),
(246, 1, 124, NULL, NULL),
(247, 1, 125, NULL, NULL),
(248, 1, 126, NULL, NULL),
(249, 1, 127, NULL, NULL),
(250, 1, 128, NULL, NULL),
(251, 3, 121, NULL, NULL),
(252, 3, 122, NULL, NULL),
(253, 3, 123, NULL, NULL),
(254, 3, 124, NULL, NULL),
(255, 3, 125, NULL, NULL),
(256, 3, 126, NULL, NULL),
(257, 3, 127, NULL, NULL),
(258, 3, 128, NULL, NULL),
(265, 3, 137, NULL, NULL),
(266, 3, 139, NULL, NULL),
(267, 3, 138, NULL, NULL),
(268, 3, 136, NULL, NULL),
(269, 1, 137, NULL, NULL),
(270, 1, 139, NULL, NULL),
(271, 1, 138, NULL, NULL),
(272, 1, 136, NULL, NULL),
(273, 3, 141, NULL, NULL),
(274, 3, 143, NULL, NULL),
(275, 3, 142, NULL, NULL),
(276, 3, 140, NULL, NULL),
(277, 1, 141, NULL, NULL),
(278, 1, 143, NULL, NULL),
(279, 1, 142, NULL, NULL),
(280, 1, 140, NULL, NULL),
(1515, 1, 153, NULL, NULL),
(1516, 1, 155, NULL, NULL),
(1517, 1, 154, NULL, NULL),
(1518, 1, 152, NULL, NULL),
(1519, 1, 149, NULL, NULL),
(1520, 1, 151, NULL, NULL),
(1521, 1, 150, NULL, NULL),
(1522, 1, 148, NULL, NULL),
(1523, 1, 145, NULL, NULL),
(1524, 1, 147, NULL, NULL),
(1525, 1, 146, NULL, NULL),
(1526, 1, 144, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `stages`
--

CREATE TABLE `stages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `project_id` bigint(20) UNSIGNED NOT NULL,
  `name` enum('new_construction','renovation','other_works') NOT NULL,
  `description` text DEFAULT NULL,
  `order` int(11) NOT NULL DEFAULT 0,
  `completion_pct` decimal(5,2) NOT NULL DEFAULT 0.00,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tasks`
--

CREATE TABLE `tasks` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `project_id` bigint(20) UNSIGNED DEFAULT NULL,
  `employee_id` bigint(20) UNSIGNED DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `type` enum('daily','weekly','general') NOT NULL DEFAULT 'general',
  `auto_repeat` tinyint(1) NOT NULL DEFAULT 0,
  `recurring_source_id` bigint(20) UNSIGNED DEFAULT NULL,
  `priority` varchar(255) NOT NULL DEFAULT 'medium',
  `is_parallel` tinyint(1) NOT NULL DEFAULT 0,
  `status` enum('pending','in_progress','completed','blocked') DEFAULT 'pending',
  `due_date` date DEFAULT NULL,
  `completed_at` timestamp NULL DEFAULT NULL,
  `estimated_hours` decimal(8,2) NOT NULL DEFAULT 0.00,
  `logged_hours` decimal(8,2) NOT NULL DEFAULT 0.00,
  `is_important` tinyint(1) NOT NULL DEFAULT 0,
  `sort_order` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `stage_id` bigint(20) UNSIGNED DEFAULT NULL,
  `monitor_id` bigint(20) UNSIGNED DEFAULT NULL,
  `approved_by_id` bigint(20) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tools_materials`
--

CREATE TABLE `tools_materials` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `item_type` varchar(50) NOT NULL DEFAULT 'material',
  `sku` varchar(255) DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `unit` varchar(50) NOT NULL DEFAULT 'Nos',
  `image_path` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `date` date NOT NULL,
  `opening_quantity` decimal(12,2) NOT NULL DEFAULT 0.00,
  `opening_rate` decimal(12,2) NOT NULL DEFAULT 0.00,
  `opening_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `reorder_level` decimal(12,2) NOT NULL DEFAULT 0.00,
  `active_status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tool_material_assignments`
--

CREATE TABLE `tool_material_assignments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `preorder_id` bigint(20) UNSIGNED DEFAULT NULL,
  `reference_no` varchar(255) DEFAULT NULL,
  `status` varchar(30) NOT NULL DEFAULT 'draft',
  `tool_material_id` bigint(20) UNSIGNED NOT NULL,
  `from_project_id` bigint(20) UNSIGNED DEFAULT NULL,
  `to_project_id` bigint(20) UNSIGNED DEFAULT NULL,
  `vendor_id` bigint(20) UNSIGNED DEFAULT NULL,
  `handled_by` bigint(20) UNSIGNED DEFAULT NULL,
  `payment_method_id` bigint(20) UNSIGNED DEFAULT NULL,
  `quantity` decimal(12,2) NOT NULL DEFAULT 0.00,
  `unit` varchar(50) NOT NULL DEFAULT 'Nos',
  `rate` decimal(12,2) NOT NULL DEFAULT 0.00,
  `amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `advance_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `receiver_name` varchar(255) DEFAULT NULL,
  `vehicle_no` varchar(255) DEFAULT NULL,
  `purpose` varchar(255) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `transfer_type` varchar(50) NOT NULL,
  `transaction_type` varchar(50) NOT NULL DEFAULT 'site_to_office',
  `source_type` varchar(50) DEFAULT NULL,
  `destination_type` varchar(50) DEFAULT NULL,
  `transferred_at` datetime NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `transferdetails`
--

CREATE TABLE `transferdetails` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `employee_id` bigint(20) UNSIGNED DEFAULT NULL,
  `vendor_id` bigint(20) UNSIGNED DEFAULT NULL,
  `labour_id` bigint(20) UNSIGNED DEFAULT NULL,
  `transfer_type` varchar(255) NOT NULL,
  `amount` int(11) NOT NULL DEFAULT 0,
  `payment_mode` varchar(255) DEFAULT NULL,
  `payment_method_id` bigint(20) UNSIGNED DEFAULT NULL,
  `description` text DEFAULT NULL,
  `current_date` date NOT NULL,
  `current_time` varchar(255) NOT NULL,
  `active_status` tinyint(1) NOT NULL DEFAULT 1,
  `delete_status` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `units`
--

CREATE TABLE `units` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(100) NOT NULL,
  `code` varchar(50) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `active_status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `units`
--

INSERT INTO `units` (`id`, `name`, `code`, `description`, `active_status`, `created_at`, `updated_at`) VALUES
(1, 'Square Feet', 'sft', 'Area measurement', 1, '2026-09-04 13:43:49', '2026-09-04 13:43:49'),
(2, 'Cubic Feet', 'cft', 'Volume measurement', 1, '2026-09-04 13:43:49', '2026-09-04 13:43:49'),
(3, 'Numbers', 'Nos', 'Count measurement', 1, '2026-09-04 13:43:49', '2026-09-04 13:43:49'),
(4, 'Pieces', 'pcs', 'Piece count', 1, '2026-09-04 13:43:49', '2026-09-04 13:43:49'),
(5, 'Square Meter', 'Sqm', 'Area measurement', 1, '2026-09-04 13:43:49', '2026-09-04 13:43:49'),
(6, 'Cubic Meter', 'Cum', 'Volume measurement', 1, '2026-09-04 13:43:49', '2026-09-04 13:43:49'),
(7, 'Meter', 'm', 'Length measurement', 1, '2026-09-04 13:43:49', '2026-09-04 13:43:49'),
(8, 'Feet', 'ft', 'Length measurement', 1, '2026-09-04 13:43:49', '2026-09-04 13:43:49'),
(9, 'Kilogram', 'kg', 'Weight measurement', 1, '2026-09-04 13:43:49', '2026-09-04 13:43:49'),
(10, 'Bag', 'bag', 'Bag count', 1, '2026-09-04 13:43:49', '2026-09-04 13:43:49'),
(11, 'Velit quas dolorum m', 'Velit quas dolorum m', 'Imported from existing records', 1, '2026-09-04 13:43:49', '2026-09-04 13:43:49'),
(12, 'Totam eveniet ab ul', 'Totam eveniet ab ul', 'Imported from existing records', 1, '2026-09-04 13:43:49', '2026-09-04 13:43:49'),
(13, 'F', 'F', 'Imported from existing records', 1, '2026-09-04 13:43:49', '2026-09-04 13:43:49');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(50) DEFAULT NULL,
  `designation` varchar(255) DEFAULT NULL,
  `role` varchar(255) NOT NULL DEFAULT 'Employee',
  `is_employee` tinyint(1) NOT NULL DEFAULT 0,
  `address` varchar(255) DEFAULT NULL,
  `hourly_rate` decimal(12,2) NOT NULL DEFAULT 0.00,
  `hire_date` date DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'active',
  `wallet` decimal(14,2) NOT NULL DEFAULT 0.00,
  `avatar` varchar(255) DEFAULT NULL,
  `salary_name` varchar(255) DEFAULT NULL,
  `salary_amount` decimal(10,2) DEFAULT NULL,
  `salary_type` enum('daily','weekly','monthly') DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `phone`, `designation`, `role`, `is_employee`, `address`, `hourly_rate`, `hire_date`, `status`, `wallet`, `avatar`, `salary_name`, `salary_amount`, `salary_type`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'BALAMURUGAN', 'mbalamurugan431@gmail.com', '8807342425', 'CHAIRMAN', 'Super Admin', 1, 'Plot no 5, Pillaiyar Koil Mid Street, Mullau Nagar, Thanakkankulam, Madurai', 0.00, '2016-12-12', 'active', 0.00, 'images/20261111103600_6af3f7b8caa91.png', NULL, NULL, 'monthly', NULL, '$2y$12$cGsnwzD06R2/ZVgyF2TUc.uXF/NqHu0vdmfVqZoHvqWah0kC0Zp/C', 'VDMNW9pqIV2ZnoSitTFbTl4fCQZXHoA45Y44I5e4yYrbNreDGdyfqaGaKpo7', '2026-03-27 06:46:16', '2026-11-11 10:36:00'),
(4, 'muruga', 'muruga@gmail.com', NULL, NULL, 'Super Admin', 1, NULL, 0.00, NULL, 'active', 0.00, 'Allse.png', NULL, NULL, 'monthly', NULL, '$2y$12$RvUhShICx1CGPS/EyxMjv.4ZP/EfSHx.3NJqt2Ggk29GgkV4u5rKa', NULL, '2026-03-30 23:05:48', '2026-04-01 05:33:22');

-- --------------------------------------------------------

--
-- Table structure for table `user_roles`
--

CREATE TABLE `user_roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_roles`
--

INSERT INTO `user_roles` (`id`, `user_id`, `role_id`, `created_at`, `updated_at`) VALUES
(1, 1, 1, NULL, NULL),
(6, 4, 1, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `variations`
--

CREATE TABLE `variations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `project_id` bigint(20) UNSIGNED NOT NULL,
  `description` text NOT NULL,
  `type` enum('additional','deduction') NOT NULL,
  `amount` decimal(14,2) NOT NULL,
  `payment_method_id` bigint(20) UNSIGNED DEFAULT NULL,
  `date` date NOT NULL,
  `approved_by` bigint(20) UNSIGNED DEFAULT NULL,
  `employee_id` bigint(20) UNSIGNED DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `vendors`
--

CREATE TABLE `vendors` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `address` text DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `advance_amount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `advance_amt` decimal(14,2) NOT NULL DEFAULT 0.00,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `vendor_expense_transactions`
--

CREATE TABLE `vendor_expense_transactions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `main_category_id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `image_path` varchar(255) DEFAULT NULL,
  `project_id` bigint(20) UNSIGNED DEFAULT NULL,
  `description` text DEFAULT NULL,
  `amount` decimal(14,2) NOT NULL DEFAULT 0.00,
  `paid_amount` decimal(18,2) NOT NULL DEFAULT 0.00,
  `unpaid_amount` decimal(14,2) NOT NULL DEFAULT 0.00,
  `extra_amount` decimal(14,2) NOT NULL DEFAULT 0.00,
  `payment_mode` varchar(255) DEFAULT NULL,
  `payment_method_id` bigint(20) UNSIGNED DEFAULT NULL,
  `vendor_id` bigint(20) UNSIGNED NOT NULL,
  `salary` decimal(18,2) NOT NULL DEFAULT 0.00,
  `current_date` date NOT NULL,
  `current_time` varchar(20) NOT NULL,
  `active_status` tinyint(1) NOT NULL DEFAULT 1,
  `delete_status` tinyint(1) NOT NULL DEFAULT 0,
  `delete_reason` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wallet`
--

CREATE TABLE `wallet` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `amount` decimal(14,2) NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `client_id` int(10) UNSIGNED NOT NULL,
  `project_id` int(10) UNSIGNED NOT NULL,
  `current_date` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `description` text DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `active_status` int(11) NOT NULL DEFAULT 1,
  `delete_status` int(11) NOT NULL DEFAULT 0,
  `payment_mode` int(11) DEFAULT NULL,
  `payment_method_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `stage_id` int(11) DEFAULT NULL,
  `source_type` varchar(50) DEFAULT NULL,
  `source_id` bigint(20) UNSIGNED DEFAULT NULL,
  `transfer_type` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `advance_history`
--
ALTER TABLE `advance_history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `advance_history_labour_id_foreign` (`labour_id`),
  ADD KEY `advance_history_user_id_foreign` (`user_id`),
  ADD KEY `advance_history_vendor_id_idx` (`vendor_id`),
  ADD KEY `advance_history_labour_salary_id_foreign` (`labour_salary_id`),
  ADD KEY `advance_history_payment_method_id_foreign` (`payment_method_id`);

--
-- Indexes for table `app_settings`
--
ALTER TABLE `app_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `app_settings_key_unique` (`key`),
  ADD KEY `app_settings_group_index` (`group`);

--
-- Indexes for table `attendances`
--
ALTER TABLE `attendances`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `attendances_user_date_unique` (`user_id`,`attendance_date`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `categories_main_category_id_foreign` (`main_category_id`);

--
-- Indexes for table `category_main_category`
--
ALTER TABLE `category_main_category`
  ADD PRIMARY KEY (`category_id`,`main_category_id`),
  ADD KEY `category_main_category_main_category_id_foreign` (`main_category_id`);

--
-- Indexes for table `clients`
--
ALTER TABLE `clients`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `clients_email_unique` (`email`);

--
-- Indexes for table `daily_activities`
--
ALTER TABLE `daily_activities`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `daily_activities_project_id_stage_id_date_unique` (`project_id`,`stage_id`,`date`),
  ADD KEY `daily_activities_stage_id_foreign` (`stage_id`);

--
-- Indexes for table `daily_labours`
--
ALTER TABLE `daily_labours`
  ADD PRIMARY KEY (`id`),
  ADD KEY `daily_labours_daily_activity_id_foreign` (`daily_activity_id`);

--
-- Indexes for table `daily_materials`
--
ALTER TABLE `daily_materials`
  ADD PRIMARY KEY (`id`),
  ADD KEY `daily_materials_daily_activity_id_foreign` (`daily_activity_id`);

--
-- Indexes for table `employees`
--
ALTER TABLE `employees`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `employees_email_unique` (`email`),
  ADD UNIQUE KEY `employees_user_id_unique` (`user_id`);

--
-- Indexes for table `employee_devices`
--
ALTER TABLE `employee_devices`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `employee_devices_employee_id_device_id_unique` (`employee_id`,`device_id`),
  ADD KEY `employee_devices_last_seen_at_index` (`last_seen_at`);

--
-- Indexes for table `employee_locations`
--
ALTER TABLE `employee_locations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `employee_locations_user_id_tracked_at_index` (`user_id`,`tracked_at`);

--
-- Indexes for table `employee_salaries`
--
ALTER TABLE `employee_salaries`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `employee_salaries_user_period_unique` (`user_id`,`salary_period`),
  ADD KEY `employee_salaries_report_created_idx` (`created_at`),
  ADD KEY `employee_salaries_payment_method_id_foreign` (`payment_method_id`),
  ADD KEY `employee_salaries_paid_by_foreign` (`paid_by`);

--
-- Indexes for table `excel_imports`
--
ALTER TABLE `excel_imports`
  ADD PRIMARY KEY (`id`),
  ADD KEY `excel_imports_user_id_foreign` (`user_id`);

--
-- Indexes for table `expenses`
--
ALTER TABLE `expenses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `expenses_project_id_foreign` (`project_id`),
  ADD KEY `expenses_report_date_project_deleted_idx` (`current_date`,`project_id`,`deleted_at`),
  ADD KEY `expenses_payment_method_id_foreign` (`payment_method_id`);

--
-- Indexes for table `expenses_unpaid_date`
--
ALTER TABLE `expenses_unpaid_date`
  ADD PRIMARY KEY (`id`),
  ADD KEY `expenses_unpaid_date_expense_id_foreign` (`expense_id`),
  ADD KEY `expenses_unpaid_date_user_id_foreign` (`user_id`),
  ADD KEY `exp_unpaid_vendor_tx_idx` (`vendor_expense_transaction_id`);

--
-- Indexes for table `expense_transactions`
--
ALTER TABLE `expense_transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `expense_transactions_user_id_foreign` (`user_id`),
  ADD KEY `expense_transactions_main_category_id_foreign` (`main_category_id`),
  ADD KEY `expense_transactions_category_id_foreign` (`category_id`),
  ADD KEY `expense_transactions_project_id_foreign` (`project_id`),
  ADD KEY `expense_transactions_payment_method_id_foreign` (`payment_method_id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `labours`
--
ALTER TABLE `labours`
  ADD PRIMARY KEY (`id`),
  ADD KEY `labours_labour_role_id_foreign` (`labour_role_id`),
  ADD KEY `labours_report_created_deleted_idx` (`created_at`,`deleted_at`);

--
-- Indexes for table `labour_assignments`
--
ALTER TABLE `labour_assignments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `labour_assignments_employee_id_foreign` (`employee_id`),
  ADD KEY `labour_assignments_labour_id_status_start_date_end_date_index` (`labour_id`,`status`,`start_date`,`end_date`),
  ADD KEY `labour_assignments_project_id_status_start_date_end_date_index` (`project_id`,`status`,`start_date`,`end_date`);

--
-- Indexes for table `labour_attendances`
--
ALTER TABLE `labour_attendances`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `labour_attendances_labour_id_attendance_date_unique` (`labour_id`,`attendance_date`),
  ADD KEY `labour_attendances_employee_id_foreign` (`employee_id`),
  ADD KEY `labour_attendances_attendance_date_status_index` (`attendance_date`,`status`),
  ADD KEY `labour_attendances_labour_salary_id_foreign` (`labour_salary_id`);

--
-- Indexes for table `labour_expense_transactions`
--
ALTER TABLE `labour_expense_transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `labour_expense_transactions_user_id_foreign` (`user_id`),
  ADD KEY `labour_expense_transactions_main_category_id_foreign` (`main_category_id`),
  ADD KEY `labour_expense_transactions_category_id_foreign` (`category_id`),
  ADD KEY `labour_expense_transactions_project_id_foreign` (`project_id`),
  ADD KEY `labour_expense_transactions_labour_id_foreign` (`labour_id`),
  ADD KEY `labour_expense_transactions_payment_method_id_foreign` (`payment_method_id`);

--
-- Indexes for table `labour_roles`
--
ALTER TABLE `labour_roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `labour_roles_name_unique` (`name`);

--
-- Indexes for table `labour_salaries`
--
ALTER TABLE `labour_salaries`
  ADD PRIMARY KEY (`id`),
  ADD KEY `labour_salaries_labour_id_foreign` (`labour_id`),
  ADD KEY `labour_salaries_payment_method_id_foreign` (`payment_method_id`),
  ADD KEY `labour_salaries_paid_by_foreign` (`paid_by`);

--
-- Indexes for table `labour_wallet_allocations`
--
ALTER TABLE `labour_wallet_allocations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_lwa_reversal` (`reversal_transaction_id`),
  ADD KEY `idx_lwa_credit` (`credit_transaction_id`),
  ADD KEY `idx_lwa_reversal_credit` (`reversal_transaction_id`,`credit_transaction_id`);

--
-- Indexes for table `labour_wallet_transactions`
--
ALTER TABLE `labour_wallet_transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `labour_wallet_transactions_employee_id_foreign` (`employee_id`),
  ADD KEY `labour_wallet_transactions_payment_method_id_foreign` (`payment_method_id`),
  ADD KEY `labour_wallet_transactions_created_by_foreign` (`created_by`),
  ADD KEY `labour_wallet_transactions_labour_id_employee_id_index` (`labour_id`,`employee_id`),
  ADD KEY `labour_wallet_transactions_labour_id_type_index` (`labour_id`,`type`);

--
-- Indexes for table `leave_requests`
--
ALTER TABLE `leave_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `leave_requests_user_id_foreign` (`user_id`);

--
-- Indexes for table `leave_types`
--
ALTER TABLE `leave_types`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `location_trackings`
--
ALTER TABLE `location_trackings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `location_trackings_employee_id_recorded_at_index` (`employee_id`,`recorded_at`),
  ADD KEY `location_trackings_attendance_id_recorded_at_index` (`attendance_id`,`recorded_at`),
  ADD KEY `location_trackings_employee_device_recorded_idx` (`employee_id`,`device_id`,`recorded_at`),
  ADD KEY `location_trackings_client_uuid_idx` (`employee_id`,`device_id`,`client_uuid`);

--
-- Indexes for table `main_categories`
--
ALTER TABLE `main_categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `mobile_api_tokens`
--
ALTER TABLE `mobile_api_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `mobile_api_tokens_token_hash_unique` (`token_hash`),
  ADD KEY `mobile_api_tokens_user_id_expires_at_index` (`user_id`,`expires_at`),
  ADD KEY `mobile_api_tokens_user_device_expires_idx` (`user_id`,`device_id`,`expires_at`);

--
-- Indexes for table `mobile_wallet_transfers`
--
ALTER TABLE `mobile_wallet_transfers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `mobile_wallet_transfers_to_user_id_foreign` (`to_user_id`),
  ADD KEY `mobile_wallet_transfers_from_user_id_to_user_id_index` (`from_user_id`,`to_user_id`);

--
-- Indexes for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  ADD KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notifications_notifiable_type_notifiable_id_index` (`notifiable_type`,`notifiable_id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `payments_payment_code_unique` (`payment_code`),
  ADD UNIQUE KEY `payments_transaction_id_unique` (`transaction_id`),
  ADD UNIQUE KEY `payments_invoice_number_unique` (`invoice_number`),
  ADD KEY `payments_project_id_foreign` (`project_id`),
  ADD KEY `payments_client_id_foreign` (`client_id`),
  ADD KEY `payments_stage_id_foreign` (`stage_id`),
  ADD KEY `payments_quotation_id_foreign` (`quotation_id`),
  ADD KEY `payments_report_status_idx` (`status`),
  ADD KEY `payments_payment_method_id_foreign` (`payment_method_id`);

--
-- Indexes for table `payment_methods`
--
ALTER TABLE `payment_methods`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `payment_methods_name_unique` (`name`),
  ADD UNIQUE KEY `payment_methods_code_unique` (`code`);

--
-- Indexes for table `payment_stages`
--
ALTER TABLE `payment_stages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `permissions_key_unique` (`key`);

--
-- Indexes for table `preorders`
--
ALTER TABLE `preorders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `preorders_reference_no_unique` (`reference_no`),
  ADD KEY `preorders_tool_material_id_foreign` (`tool_material_id`),
  ADD KEY `preorders_vendor_id_foreign` (`vendor_id`),
  ADD KEY `preorders_payment_method_id_foreign` (`payment_method_id`),
  ADD KEY `preorders_created_by_foreign` (`created_by`),
  ADD KEY `preorders_updated_by_foreign` (`updated_by`),
  ADD KEY `preorders_approved_by_foreign` (`approved_by`);

--
-- Indexes for table `preorder_advances`
--
ALTER TABLE `preorder_advances`
  ADD PRIMARY KEY (`id`),
  ADD KEY `preorder_advances_preorder_id_foreign` (`preorder_id`),
  ADD KEY `preorder_advances_payment_method_id_foreign` (`payment_method_id`),
  ADD KEY `preorder_advances_paid_by_foreign` (`paid_by`);

--
-- Indexes for table `preorder_audit_logs`
--
ALTER TABLE `preorder_audit_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `preorder_audit_logs_preorder_id_foreign` (`preorder_id`),
  ADD KEY `preorder_audit_logs_performed_by_foreign` (`performed_by`);

--
-- Indexes for table `preorder_deliveries`
--
ALTER TABLE `preorder_deliveries`
  ADD PRIMARY KEY (`id`),
  ADD KEY `preorder_deliveries_preorder_id_foreign` (`preorder_id`),
  ADD KEY `preorder_deliveries_received_by_foreign` (`received_by`),
  ADD KEY `preorder_deliveries_assignment_id_foreign` (`assignment_id`);

--
-- Indexes for table `preorder_documents`
--
ALTER TABLE `preorder_documents`
  ADD PRIMARY KEY (`id`),
  ADD KEY `preorder_documents_preorder_id_foreign` (`preorder_id`),
  ADD KEY `preorder_documents_uploaded_by_foreign` (`uploaded_by`);

--
-- Indexes for table `preorder_status_histories`
--
ALTER TABLE `preorder_status_histories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `preorder_status_histories_preorder_id_foreign` (`preorder_id`),
  ADD KEY `preorder_status_histories_changed_by_foreign` (`changed_by`);

--
-- Indexes for table `projects`
--
ALTER TABLE `projects`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `projects_project_code_unique` (`project_code`),
  ADD KEY `projects_client_id_foreign` (`client_id`),
  ADD KEY `projects_manager_id_foreign` (`manager_id`);

--
-- Indexes for table `quotations`
--
ALTER TABLE `quotations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `quotations_client_id_foreign` (`client_id`),
  ADD KEY `quotations_project_id_foreign` (`project_id`);

--
-- Indexes for table `quotation_items`
--
ALTER TABLE `quotation_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `quotation_items_quotation_id_foreign` (`quotation_id`);

--
-- Indexes for table `quotation_schedules`
--
ALTER TABLE `quotation_schedules`
  ADD PRIMARY KEY (`id`),
  ADD KEY `quotation_schedules_quotation_id_foreign` (`quotation_id`);

--
-- Indexes for table `quotation_terms`
--
ALTER TABLE `quotation_terms`
  ADD PRIMARY KEY (`id`),
  ADD KEY `quotation_terms_quotation_id_foreign` (`quotation_id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_unique` (`name`);

--
-- Indexes for table `role_permission`
--
ALTER TABLE `role_permission`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `role_permission_role_id_permission_id_unique` (`role_id`,`permission_id`),
  ADD KEY `role_permission_permission_id_foreign` (`permission_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `stages`
--
ALTER TABLE `stages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `stages_project_id_foreign` (`project_id`);

--
-- Indexes for table `tasks`
--
ALTER TABLE `tasks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `tasks_employee_id_foreign` (`employee_id`),
  ADD KEY `tasks_recurring_source_id_foreign` (`recurring_source_id`),
  ADD KEY `tasks_stage_id_foreign` (`stage_id`),
  ADD KEY `tasks_monitor_id_foreign` (`monitor_id`),
  ADD KEY `tasks_approved_by_id_foreign` (`approved_by_id`);

--
-- Indexes for table `tools_materials`
--
ALTER TABLE `tools_materials`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tool_material_assignments`
--
ALTER TABLE `tool_material_assignments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `tool_material_assignments_reference_no_unique` (`reference_no`),
  ADD KEY `tool_material_assignments_tool_material_id_foreign` (`tool_material_id`),
  ADD KEY `tool_material_assignments_to_project_id_foreign` (`to_project_id`),
  ADD KEY `tool_material_assignments_from_project_id_foreign` (`from_project_id`),
  ADD KEY `tool_material_assignments_vendor_id_foreign` (`vendor_id`),
  ADD KEY `tool_material_assignments_handled_by_foreign` (`handled_by`),
  ADD KEY `tool_material_assignments_preorder_id_foreign` (`preorder_id`),
  ADD KEY `tool_material_assignments_payment_method_id_foreign` (`payment_method_id`);

--
-- Indexes for table `transferdetails`
--
ALTER TABLE `transferdetails`
  ADD PRIMARY KEY (`id`),
  ADD KEY `transferdetails_transfer_type_employee_id_vendor_id_index` (`transfer_type`,`employee_id`,`vendor_id`),
  ADD KEY `transferdetails_payment_method_id_foreign` (`payment_method_id`),
  ADD KEY `transferdetails_labour_id_foreign` (`labour_id`),
  ADD KEY `idx_transferdetails_types_recipients` (`transfer_type`,`employee_id`,`vendor_id`,`labour_id`);

--
-- Indexes for table `units`
--
ALTER TABLE `units`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `units_code_unique` (`code`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD UNIQUE KEY `users_phone_unique` (`phone`),
  ADD KEY `users_is_employee_index` (`is_employee`);

--
-- Indexes for table `user_roles`
--
ALTER TABLE `user_roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_roles_user_id_role_id_unique` (`user_id`,`role_id`),
  ADD KEY `user_roles_role_id_foreign` (`role_id`);

--
-- Indexes for table `variations`
--
ALTER TABLE `variations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `variations_project_id_foreign` (`project_id`),
  ADD KEY `variations_payment_method_id_foreign` (`payment_method_id`),
  ADD KEY `variations_employee_id_foreign` (`employee_id`);

--
-- Indexes for table `vendors`
--
ALTER TABLE `vendors`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `vendor_expense_transactions`
--
ALTER TABLE `vendor_expense_transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `vendor_expense_transactions_user_id_foreign` (`user_id`),
  ADD KEY `vendor_expense_transactions_main_category_id_foreign` (`main_category_id`),
  ADD KEY `vendor_expense_transactions_category_id_foreign` (`category_id`),
  ADD KEY `vendor_expense_transactions_project_id_foreign` (`project_id`),
  ADD KEY `vendor_expense_transactions_vendor_id_foreign` (`vendor_id`),
  ADD KEY `vendor_expense_transactions_payment_method_id_foreign` (`payment_method_id`);

--
-- Indexes for table `wallet`
--
ALTER TABLE `wallet`
  ADD PRIMARY KEY (`id`),
  ADD KEY `wallet_payment_method_id_foreign` (`payment_method_id`),
  ADD KEY `wallet_created_by_foreign` (`created_by`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `advance_history`
--
ALTER TABLE `advance_history`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `app_settings`
--
ALTER TABLE `app_settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=70;

--
-- AUTO_INCREMENT for table `attendances`
--
ALTER TABLE `attendances`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=160;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=255;

--
-- AUTO_INCREMENT for table `clients`
--
ALTER TABLE `clients`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1854;

--
-- AUTO_INCREMENT for table `daily_activities`
--
ALTER TABLE `daily_activities`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `daily_labours`
--
ALTER TABLE `daily_labours`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `daily_materials`
--
ALTER TABLE `daily_materials`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `employees`
--
ALTER TABLE `employees`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `employee_devices`
--
ALTER TABLE `employee_devices`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `employee_locations`
--
ALTER TABLE `employee_locations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `employee_salaries`
--
ALTER TABLE `employee_salaries`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `excel_imports`
--
ALTER TABLE `excel_imports`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `expenses`
--
ALTER TABLE `expenses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=59913;

--
-- AUTO_INCREMENT for table `expenses_unpaid_date`
--
ALTER TABLE `expenses_unpaid_date`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `expense_transactions`
--
ALTER TABLE `expense_transactions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `labours`
--
ALTER TABLE `labours`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3066;

--
-- AUTO_INCREMENT for table `labour_assignments`
--
ALTER TABLE `labour_assignments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1439;

--
-- AUTO_INCREMENT for table `labour_attendances`
--
ALTER TABLE `labour_attendances`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3125;

--
-- AUTO_INCREMENT for table `labour_expense_transactions`
--
ALTER TABLE `labour_expense_transactions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `labour_roles`
--
ALTER TABLE `labour_roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2765;

--
-- AUTO_INCREMENT for table `labour_salaries`
--
ALTER TABLE `labour_salaries`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=828;

--
-- AUTO_INCREMENT for table `labour_wallet_allocations`
--
ALTER TABLE `labour_wallet_allocations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=52;

--
-- AUTO_INCREMENT for table `labour_wallet_transactions`
--
ALTER TABLE `labour_wallet_transactions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=123;

--
-- AUTO_INCREMENT for table `leave_requests`
--
ALTER TABLE `leave_requests`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `leave_types`
--
ALTER TABLE `leave_types`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `location_trackings`
--
ALTER TABLE `location_trackings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `main_categories`
--
ALTER TABLE `main_categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=161;

--
-- AUTO_INCREMENT for table `mobile_api_tokens`
--
ALTER TABLE `mobile_api_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `mobile_wallet_transfers`
--
ALTER TABLE `mobile_wallet_transfers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `payment_methods`
--
ALTER TABLE `payment_methods`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=218;

--
-- AUTO_INCREMENT for table `payment_stages`
--
ALTER TABLE `payment_stages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=156;

--
-- AUTO_INCREMENT for table `preorders`
--
ALTER TABLE `preorders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `preorder_advances`
--
ALTER TABLE `preorder_advances`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `preorder_audit_logs`
--
ALTER TABLE `preorder_audit_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `preorder_deliveries`
--
ALTER TABLE `preorder_deliveries`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `preorder_documents`
--
ALTER TABLE `preorder_documents`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `preorder_status_histories`
--
ALTER TABLE `preorder_status_histories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `projects`
--
ALTER TABLE `projects`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1899;

--
-- AUTO_INCREMENT for table `quotations`
--
ALTER TABLE `quotations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `quotation_items`
--
ALTER TABLE `quotation_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT for table `quotation_schedules`
--
ALTER TABLE `quotation_schedules`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `quotation_terms`
--
ALTER TABLE `quotation_terms`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=123;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=210;

--
-- AUTO_INCREMENT for table `role_permission`
--
ALTER TABLE `role_permission`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1527;

--
-- AUTO_INCREMENT for table `stages`
--
ALTER TABLE `stages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tasks`
--
ALTER TABLE `tasks`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `tools_materials`
--
ALTER TABLE `tools_materials`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tool_material_assignments`
--
ALTER TABLE `tool_material_assignments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `transferdetails`
--
ALTER TABLE `transferdetails`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=352;

--
-- AUTO_INCREMENT for table `units`
--
ALTER TABLE `units`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3279;

--
-- AUTO_INCREMENT for table `user_roles`
--
ALTER TABLE `user_roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=934;

--
-- AUTO_INCREMENT for table `variations`
--
ALTER TABLE `variations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `vendors`
--
ALTER TABLE `vendors`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=45;

--
-- AUTO_INCREMENT for table `vendor_expense_transactions`
--
ALTER TABLE `vendor_expense_transactions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wallet`
--
ALTER TABLE `wallet`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `advance_history`
--
ALTER TABLE `advance_history`
  ADD CONSTRAINT `advance_history_labour_id_foreign` FOREIGN KEY (`labour_id`) REFERENCES `labours` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `advance_history_labour_salary_id_foreign` FOREIGN KEY (`labour_salary_id`) REFERENCES `labour_salaries` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `advance_history_payment_method_id_foreign` FOREIGN KEY (`payment_method_id`) REFERENCES `payment_methods` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `advance_history_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `attendances`
--
ALTER TABLE `attendances`
  ADD CONSTRAINT `attendances_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `categories`
--
ALTER TABLE `categories`
  ADD CONSTRAINT `categories_main_category_id_foreign` FOREIGN KEY (`main_category_id`) REFERENCES `main_categories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `category_main_category`
--
ALTER TABLE `category_main_category`
  ADD CONSTRAINT `category_main_category_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `category_main_category_main_category_id_foreign` FOREIGN KEY (`main_category_id`) REFERENCES `main_categories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `daily_activities`
--
ALTER TABLE `daily_activities`
  ADD CONSTRAINT `daily_activities_project_id_foreign` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `daily_activities_stage_id_foreign` FOREIGN KEY (`stage_id`) REFERENCES `stages` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `daily_labours`
--
ALTER TABLE `daily_labours`
  ADD CONSTRAINT `daily_labours_daily_activity_id_foreign` FOREIGN KEY (`daily_activity_id`) REFERENCES `daily_activities` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `daily_materials`
--
ALTER TABLE `daily_materials`
  ADD CONSTRAINT `daily_materials_daily_activity_id_foreign` FOREIGN KEY (`daily_activity_id`) REFERENCES `daily_activities` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `employees`
--
ALTER TABLE `employees`
  ADD CONSTRAINT `employees_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `employee_devices`
--
ALTER TABLE `employee_devices`
  ADD CONSTRAINT `employee_devices_employee_id_foreign` FOREIGN KEY (`employee_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `employee_locations`
--
ALTER TABLE `employee_locations`
  ADD CONSTRAINT `employee_locations_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `employee_salaries`
--
ALTER TABLE `employee_salaries`
  ADD CONSTRAINT `employee_salaries_paid_by_foreign` FOREIGN KEY (`paid_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `employee_salaries_payment_method_id_foreign` FOREIGN KEY (`payment_method_id`) REFERENCES `payment_methods` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `employee_salaries_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `excel_imports`
--
ALTER TABLE `excel_imports`
  ADD CONSTRAINT `excel_imports_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `expenses`
--
ALTER TABLE `expenses`
  ADD CONSTRAINT `expenses_payment_method_id_foreign` FOREIGN KEY (`payment_method_id`) REFERENCES `payment_methods` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `expenses_unpaid_date`
--
ALTER TABLE `expenses_unpaid_date`
  ADD CONSTRAINT `expenses_unpaid_date_expense_id_foreign` FOREIGN KEY (`expense_id`) REFERENCES `expenses` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `expenses_unpaid_date_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `expense_transactions`
--
ALTER TABLE `expense_transactions`
  ADD CONSTRAINT `expense_transactions_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`),
  ADD CONSTRAINT `expense_transactions_main_category_id_foreign` FOREIGN KEY (`main_category_id`) REFERENCES `main_categories` (`id`),
  ADD CONSTRAINT `expense_transactions_payment_method_id_foreign` FOREIGN KEY (`payment_method_id`) REFERENCES `payment_methods` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `expense_transactions_project_id_foreign` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `expense_transactions_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `labours`
--
ALTER TABLE `labours`
  ADD CONSTRAINT `labours_labour_role_id_foreign` FOREIGN KEY (`labour_role_id`) REFERENCES `labour_roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `labour_assignments`
--
ALTER TABLE `labour_assignments`
  ADD CONSTRAINT `labour_assignments_employee_id_foreign` FOREIGN KEY (`employee_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `labour_assignments_labour_id_foreign` FOREIGN KEY (`labour_id`) REFERENCES `labours` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `labour_assignments_project_id_foreign` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `labour_attendances`
--
ALTER TABLE `labour_attendances`
  ADD CONSTRAINT `labour_attendances_employee_id_foreign` FOREIGN KEY (`employee_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `labour_attendances_labour_id_foreign` FOREIGN KEY (`labour_id`) REFERENCES `labours` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `labour_attendances_labour_salary_id_foreign` FOREIGN KEY (`labour_salary_id`) REFERENCES `labour_salaries` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `labour_expense_transactions`
--
ALTER TABLE `labour_expense_transactions`
  ADD CONSTRAINT `labour_expense_transactions_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`),
  ADD CONSTRAINT `labour_expense_transactions_labour_id_foreign` FOREIGN KEY (`labour_id`) REFERENCES `labours` (`id`),
  ADD CONSTRAINT `labour_expense_transactions_main_category_id_foreign` FOREIGN KEY (`main_category_id`) REFERENCES `main_categories` (`id`),
  ADD CONSTRAINT `labour_expense_transactions_payment_method_id_foreign` FOREIGN KEY (`payment_method_id`) REFERENCES `payment_methods` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `labour_expense_transactions_project_id_foreign` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `labour_expense_transactions_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `labour_salaries`
--
ALTER TABLE `labour_salaries`
  ADD CONSTRAINT `labour_salaries_labour_id_foreign` FOREIGN KEY (`labour_id`) REFERENCES `labours` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `labour_salaries_paid_by_foreign` FOREIGN KEY (`paid_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `labour_salaries_payment_method_id_foreign` FOREIGN KEY (`payment_method_id`) REFERENCES `payment_methods` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `labour_wallet_allocations`
--
ALTER TABLE `labour_wallet_allocations`
  ADD CONSTRAINT `labour_wallet_allocations_credit_transaction_id_foreign` FOREIGN KEY (`credit_transaction_id`) REFERENCES `labour_wallet_transactions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `labour_wallet_allocations_reversal_transaction_id_foreign` FOREIGN KEY (`reversal_transaction_id`) REFERENCES `labour_wallet_transactions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `labour_wallet_transactions`
--
ALTER TABLE `labour_wallet_transactions`
  ADD CONSTRAINT `labour_wallet_transactions_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `labour_wallet_transactions_employee_id_foreign` FOREIGN KEY (`employee_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `labour_wallet_transactions_labour_id_foreign` FOREIGN KEY (`labour_id`) REFERENCES `labours` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `labour_wallet_transactions_payment_method_id_foreign` FOREIGN KEY (`payment_method_id`) REFERENCES `payment_methods` (`id`);

--
-- Constraints for table `leave_requests`
--
ALTER TABLE `leave_requests`
  ADD CONSTRAINT `leave_requests_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `location_trackings`
--
ALTER TABLE `location_trackings`
  ADD CONSTRAINT `location_trackings_attendance_id_foreign` FOREIGN KEY (`attendance_id`) REFERENCES `attendances` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `location_trackings_employee_id_foreign` FOREIGN KEY (`employee_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `mobile_api_tokens`
--
ALTER TABLE `mobile_api_tokens`
  ADD CONSTRAINT `mobile_api_tokens_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `mobile_wallet_transfers`
--
ALTER TABLE `mobile_wallet_transfers`
  ADD CONSTRAINT `mobile_wallet_transfers_from_user_id_foreign` FOREIGN KEY (`from_user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `mobile_wallet_transfers_to_user_id_foreign` FOREIGN KEY (`to_user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `payments_client_id_foreign` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `payments_payment_method_id_foreign` FOREIGN KEY (`payment_method_id`) REFERENCES `payment_methods` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `payments_project_id_foreign` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `payments_quotation_id_foreign` FOREIGN KEY (`quotation_id`) REFERENCES `quotations` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `payments_stage_id_foreign` FOREIGN KEY (`stage_id`) REFERENCES `payment_stages` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `preorders`
--
ALTER TABLE `preorders`
  ADD CONSTRAINT `preorders_approved_by_foreign` FOREIGN KEY (`approved_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `preorders_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `preorders_payment_method_id_foreign` FOREIGN KEY (`payment_method_id`) REFERENCES `payment_methods` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `preorders_tool_material_id_foreign` FOREIGN KEY (`tool_material_id`) REFERENCES `tools_materials` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `preorders_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `preorders_vendor_id_foreign` FOREIGN KEY (`vendor_id`) REFERENCES `vendors` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `preorder_advances`
--
ALTER TABLE `preorder_advances`
  ADD CONSTRAINT `preorder_advances_paid_by_foreign` FOREIGN KEY (`paid_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `preorder_advances_payment_method_id_foreign` FOREIGN KEY (`payment_method_id`) REFERENCES `payment_methods` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `preorder_advances_preorder_id_foreign` FOREIGN KEY (`preorder_id`) REFERENCES `preorders` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `preorder_audit_logs`
--
ALTER TABLE `preorder_audit_logs`
  ADD CONSTRAINT `preorder_audit_logs_performed_by_foreign` FOREIGN KEY (`performed_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `preorder_audit_logs_preorder_id_foreign` FOREIGN KEY (`preorder_id`) REFERENCES `preorders` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `preorder_deliveries`
--
ALTER TABLE `preorder_deliveries`
  ADD CONSTRAINT `preorder_deliveries_assignment_id_foreign` FOREIGN KEY (`assignment_id`) REFERENCES `tool_material_assignments` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `preorder_deliveries_preorder_id_foreign` FOREIGN KEY (`preorder_id`) REFERENCES `preorders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `preorder_deliveries_received_by_foreign` FOREIGN KEY (`received_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `preorder_documents`
--
ALTER TABLE `preorder_documents`
  ADD CONSTRAINT `preorder_documents_preorder_id_foreign` FOREIGN KEY (`preorder_id`) REFERENCES `preorders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `preorder_documents_uploaded_by_foreign` FOREIGN KEY (`uploaded_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `preorder_status_histories`
--
ALTER TABLE `preorder_status_histories`
  ADD CONSTRAINT `preorder_status_histories_changed_by_foreign` FOREIGN KEY (`changed_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `preorder_status_histories_preorder_id_foreign` FOREIGN KEY (`preorder_id`) REFERENCES `preorders` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `projects`
--
ALTER TABLE `projects`
  ADD CONSTRAINT `projects_client_id_foreign` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`),
  ADD CONSTRAINT `projects_manager_id_foreign` FOREIGN KEY (`manager_id`) REFERENCES `employees` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `quotations`
--
ALTER TABLE `quotations`
  ADD CONSTRAINT `quotations_client_id_foreign` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`),
  ADD CONSTRAINT `quotations_project_id_foreign` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `quotation_items`
--
ALTER TABLE `quotation_items`
  ADD CONSTRAINT `quotation_items_quotation_id_foreign` FOREIGN KEY (`quotation_id`) REFERENCES `quotations` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `quotation_schedules`
--
ALTER TABLE `quotation_schedules`
  ADD CONSTRAINT `quotation_schedules_quotation_id_foreign` FOREIGN KEY (`quotation_id`) REFERENCES `quotations` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `quotation_terms`
--
ALTER TABLE `quotation_terms`
  ADD CONSTRAINT `quotation_terms_quotation_id_foreign` FOREIGN KEY (`quotation_id`) REFERENCES `quotations` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `role_permission`
--
ALTER TABLE `role_permission`
  ADD CONSTRAINT `role_permission_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_permission_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `stages`
--
ALTER TABLE `stages`
  ADD CONSTRAINT `stages_project_id_foreign` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `tasks`
--
ALTER TABLE `tasks`
  ADD CONSTRAINT `tasks_approved_by_id_foreign` FOREIGN KEY (`approved_by_id`) REFERENCES `employees` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `tasks_employee_id_foreign` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `tasks_monitor_id_foreign` FOREIGN KEY (`monitor_id`) REFERENCES `employees` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `tasks_recurring_source_id_foreign` FOREIGN KEY (`recurring_source_id`) REFERENCES `tasks` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `tasks_stage_id_foreign` FOREIGN KEY (`stage_id`) REFERENCES `stages` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `tool_material_assignments`
--
ALTER TABLE `tool_material_assignments`
  ADD CONSTRAINT `tool_material_assignments_from_project_id_foreign` FOREIGN KEY (`from_project_id`) REFERENCES `projects` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `tool_material_assignments_handled_by_foreign` FOREIGN KEY (`handled_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `tool_material_assignments_payment_method_id_foreign` FOREIGN KEY (`payment_method_id`) REFERENCES `payment_methods` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `tool_material_assignments_preorder_id_foreign` FOREIGN KEY (`preorder_id`) REFERENCES `preorders` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `tool_material_assignments_to_project_id_foreign` FOREIGN KEY (`to_project_id`) REFERENCES `projects` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `tool_material_assignments_tool_material_id_foreign` FOREIGN KEY (`tool_material_id`) REFERENCES `tools_materials` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `tool_material_assignments_vendor_id_foreign` FOREIGN KEY (`vendor_id`) REFERENCES `vendors` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `transferdetails`
--
ALTER TABLE `transferdetails`
  ADD CONSTRAINT `transferdetails_labour_id_foreign` FOREIGN KEY (`labour_id`) REFERENCES `labours` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `transferdetails_payment_method_id_foreign` FOREIGN KEY (`payment_method_id`) REFERENCES `payment_methods` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `user_roles`
--
ALTER TABLE `user_roles`
  ADD CONSTRAINT `user_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `user_roles_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `variations`
--
ALTER TABLE `variations`
  ADD CONSTRAINT `variations_employee_id_foreign` FOREIGN KEY (`employee_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `variations_payment_method_id_foreign` FOREIGN KEY (`payment_method_id`) REFERENCES `payment_methods` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `variations_project_id_foreign` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `vendor_expense_transactions`
--
ALTER TABLE `vendor_expense_transactions`
  ADD CONSTRAINT `vendor_expense_transactions_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`),
  ADD CONSTRAINT `vendor_expense_transactions_main_category_id_foreign` FOREIGN KEY (`main_category_id`) REFERENCES `main_categories` (`id`),
  ADD CONSTRAINT `vendor_expense_transactions_payment_method_id_foreign` FOREIGN KEY (`payment_method_id`) REFERENCES `payment_methods` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `vendor_expense_transactions_project_id_foreign` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `vendor_expense_transactions_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `vendor_expense_transactions_vendor_id_foreign` FOREIGN KEY (`vendor_id`) REFERENCES `vendors` (`id`);

--
-- Constraints for table `wallet`
--
ALTER TABLE `wallet`
  ADD CONSTRAINT `wallet_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `wallet_payment_method_id_foreign` FOREIGN KEY (`payment_method_id`) REFERENCES `payment_methods` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
