-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Apr 30, 2026 at 04:30 AM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `enslp_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `accounting_transactions`
--

CREATE TABLE `accounting_transactions` (
  `id` int(11) NOT NULL,
  `txn_date` date NOT NULL,
  `type` enum('Income','Expense') NOT NULL,
  `category` varchar(80) NOT NULL,
  `reference_no` varchar(50) DEFAULT NULL,
  `wo_id` int(11) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `payment_method` varchar(40) DEFAULT NULL,
  `amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `accounting_transactions`
--

INSERT INTO `accounting_transactions` (`id`, `txn_date`, `type`, `category`, `reference_no`, `wo_id`, `description`, `payment_method`, `amount`, `created_at`) VALUES
(82, '2026-04-29', 'Expense', 'Production', 'WO-2026-0001', 50, 'Cutting - WO-2026-0001 - Copper Foil Roll', 'Manufacturing', 40000.00, '2026-04-29 18:40:21'),
(83, '2026-04-29', 'Expense', 'Production', 'WO-2026-0001', 50, 'Etching - WO-2026-0001 - Adhesive Film', 'Manufacturing', 12500.00, '2026-04-29 18:41:29'),
(84, '2026-04-29', 'Expense', 'Production', 'WO-2026-0001', 50, 'Lamination - WO-2026-0001 - Polymide Film Sheet', 'Manufacturing', 6000.00, '2026-04-29 18:41:43'),
(85, '2026-04-29', 'Income', 'Delivery', 'DR-27', 50, 'Delivery WO-2026-0001 - FFC Cable 20 Pin (100 pcs)', 'Delivery', 12000.00, '2026-04-29 18:43:10');

-- --------------------------------------------------------

--
-- Table structure for table `attendance`
--

CREATE TABLE `attendance` (
  `id` int(11) NOT NULL,
  `employee_id` int(11) NOT NULL,
  `att_date` date NOT NULL,
  `time_in` time DEFAULT NULL,
  `time_out` time DEFAULT NULL,
  `status` varchar(50) DEFAULT 'Present',
  `remarks` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `attendance`
--

INSERT INTO `attendance` (`id`, `employee_id`, `att_date`, `time_in`, `time_out`, `status`, `remarks`, `created_at`, `updated_at`) VALUES
(33, 14, '2026-04-27', '19:57:01', '19:57:04', 'Present', NULL, '2026-04-27 11:57:01', '2026-04-27 11:57:04'),
(34, 15, '2026-04-27', '20:58:32', '20:58:35', 'Present', NULL, '2026-04-27 12:58:32', '2026-04-27 12:58:35');

-- --------------------------------------------------------

--
-- Table structure for table `cutting_jobs`
--

CREATE TABLE `cutting_jobs` (
  `id` int(11) NOT NULL,
  `work_order_id` int(11) DEFAULT NULL,
  `item_id` int(11) DEFAULT NULL,
  `quantity_cut` int(11) DEFAULT NULL,
  `operator` varchar(100) DEFAULT NULL,
  `date_cut` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cutting_jobs`
--

INSERT INTO `cutting_jobs` (`id`, `work_order_id`, `item_id`, `quantity_cut`, `operator`, `date_cut`) VALUES
(37, 50, 10, 50, 'Meai', '2026-04-29');

-- --------------------------------------------------------

--
-- Table structure for table `deliveries`
--

CREATE TABLE `deliveries` (
  `id` int(11) NOT NULL,
  `dr_no` varchar(30) NOT NULL,
  `wo_id` int(11) NOT NULL,
  `delivered_to` varchar(150) NOT NULL,
  `address` varchar(255) DEFAULT NULL,
  `delivered_date` date NOT NULL,
  `status` enum('Pending','Out for Delivery','Delivered','Cancelled') DEFAULT 'Pending',
  `remarks` varchar(255) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL,
  `delivery_qty` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `deliveries`
--

INSERT INTO `deliveries` (`id`, `dr_no`, `wo_id`, `delivered_to`, `address`, `delivered_date`, `status`, `remarks`, `created_at`, `updated_at`, `delivery_qty`) VALUES
(27, 'DR-2026-0001', 50, 'Brother Industry', 'Ulango, Batangas ', '2026-04-29', 'Delivered', '', '2026-04-29 18:43:00', NULL, 100);

-- --------------------------------------------------------

--
-- Table structure for table `employees`
--

CREATE TABLE `employees` (
  `id` int(11) NOT NULL,
  `full_name` varchar(255) NOT NULL,
  `position` varchar(100) DEFAULT NULL,
  `department` varchar(100) DEFAULT NULL,
  `employment_status` varchar(50) DEFAULT NULL,
  `date_hired` date DEFAULT NULL,
  `salary_type` enum('Daily','Monthly') NOT NULL DEFAULT 'Daily',
  `salary_amount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `contact_no` varchar(20) DEFAULT NULL,
  `daily_rate` decimal(10,2) DEFAULT NULL,
  `status` enum('Active','Inactive') DEFAULT 'Active',
  `monthly_salary` decimal(10,2) NOT NULL DEFAULT 0.00,
  `rfid_uid` varchar(50) DEFAULT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `rate_per_hour` decimal(10,2) DEFAULT 100.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `employees`
--

INSERT INTO `employees` (`id`, `full_name`, `position`, `department`, `employment_status`, `date_hired`, `salary_type`, `salary_amount`, `contact_no`, `daily_rate`, `status`, `monthly_salary`, `rfid_uid`, `photo`, `rate_per_hour`) VALUES
(14, 'Byeon Wooseok', 'Accountant', 'Accounting', 'Regular', '2026-04-01', 'Monthly', 30000.00, '09154782744', NULL, 'Active', 0.00, '0067276823', 'wooseok.jpg', 100.00),
(15, 'Kim Hyeyoon', 'Nurse', 'Medical', 'Probationary', '2026-03-05', 'Monthly', 30000.00, '09123456778', NULL, 'Active', 0.00, '0067157499', 'hyeyoon.jpg', 100.00);

-- --------------------------------------------------------

--
-- Table structure for table `etching_jobs`
--

CREATE TABLE `etching_jobs` (
  `id` int(11) NOT NULL,
  `work_order_id` varchar(50) NOT NULL,
  `item_id` int(11) DEFAULT NULL,
  `design` varchar(100) DEFAULT NULL,
  `operator` varchar(100) DEFAULT NULL,
  `date_etched` timestamp NOT NULL DEFAULT current_timestamp(),
  `quantity` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `etching_jobs`
--

INSERT INTO `etching_jobs` (`id`, `work_order_id`, `item_id`, `design`, `operator`, `date_etched`, `quantity`) VALUES
(38, '50', 12, 'Single Layer Flex', 'Meai', '2026-04-28 16:00:00', 50);

-- --------------------------------------------------------

--
-- Table structure for table `expenses`
--

CREATE TABLE `expenses` (
  `id` int(11) NOT NULL,
  `category` varchar(100) DEFAULT NULL,
  `amount` decimal(10,2) NOT NULL,
  `expense_date` date DEFAULT NULL,
  `description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `inspection_qc`
--

CREATE TABLE `inspection_qc` (
  `id` int(11) NOT NULL,
  `work_order_id` varchar(50) NOT NULL,
  `item_id` int(11) NOT NULL,
  `inspector` varchar(100) DEFAULT NULL,
  `status` enum('Passed','Failed') NOT NULL,
  `remarks` text DEFAULT NULL,
  `date_inspected` timestamp NOT NULL DEFAULT current_timestamp(),
  `passed_qty` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `inspection_qc`
--

INSERT INTO `inspection_qc` (`id`, `work_order_id`, `item_id`, `inspector`, `status`, `remarks`, `date_inspected`, `passed_qty`) VALUES
(39, '50', 24, 'Meai', 'Passed', 'Ready to Deliver', '2026-04-29 10:42:07', 100);

-- --------------------------------------------------------

--
-- Table structure for table `inventory_items`
--

CREATE TABLE `inventory_items` (
  `id` int(11) NOT NULL,
  `item_code` varchar(50) DEFAULT NULL,
  `item_name` varchar(150) NOT NULL,
  `category` varchar(50) DEFAULT NULL,
  `unit` varchar(30) DEFAULT 'pcs',
  `quantity` int(11) NOT NULL DEFAULT 0,
  `reorder_level` int(11) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `cost` decimal(10,2) DEFAULT NULL,
  `selling_price` decimal(10,2) DEFAULT 0.00,
  `status` varchar(20) DEFAULT 'active',
  `value` decimal(10,2) DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `inventory_items`
--

INSERT INTO `inventory_items` (`id`, `item_code`, `item_name`, `category`, `unit`, `quantity`, `reorder_level`, `created_at`, `cost`, `selling_price`, `status`, `value`) VALUES
(10, NULL, 'Copper Foil Roll', 'Raw Material', 'roll', 297, 10, '2026-03-16 10:32:34', 800.00, 0.00, 'active', 237600.00),
(11, NULL, 'Polymide Film Sheet', 'Raw Material', 'sheet', 137, 50, '2026-03-16 10:33:13', 120.00, 0.00, 'active', 16440.00),
(12, NULL, 'Adhesive Film', 'Raw Material', 'roll', 639, 5, '2026-03-16 10:35:38', 250.00, 0.00, 'active', 159750.00),
(13, NULL, 'FFC Connector 20 Pin', 'Component', 'pcs', 500, 100, '2026-03-16 10:36:11', 5.00, 0.00, 'active', 2500.00),
(14, NULL, 'Contact Terminal', 'Component', 'pcs', 1000, 200, '2026-03-16 10:36:42', 0.80, 0.00, 'active', 800.00),
(15, NULL, 'Ferric Chloride Etching Solution ', 'Supply', 'liter', 1020, 5, '2026-03-16 10:37:28', 200.00, 0.00, 'active', 204000.00),
(16, NULL, 'Lamination Glue ', 'Supply', 'bottle', 540, 10, '2026-03-16 10:39:29', 100.00, 0.00, 'active', 54000.00),
(17, NULL, 'Protective Tape Roll', 'Supply', 'roll', 440, 15, '2026-03-16 10:40:05', 30.00, 0.00, 'active', 13200.00),
(20, NULL, 'FFC 80 Pin', 'Finished Good', 'pcs', 1100, 0, '2026-03-19 10:30:10', 0.00, 0.00, 'inactive', 0.00),
(21, NULL, 'FFC 90', 'Finished Good', 'pcs', 1012, 0, '2026-03-19 10:58:50', 0.00, 0.00, 'inactive', 0.00),
(22, NULL, '100 PIN', 'Finished Good', 'pcs', 1005, 0, '2026-03-19 11:21:10', 0.00, 0.00, 'inactive', 0.00),
(23, NULL, '111', 'Finished Good', 'pcs', 996, 0, '2026-03-19 12:07:03', 0.00, 2.00, 'inactive', 0.00),
(24, NULL, 'FFC Cable 20 Pin', 'Finished Good', 'pcs', 80, 20, '2026-04-06 22:18:01', 35.00, 120.00, 'active', 2800.00),
(25, NULL, 'FFC Cable 30 Pin', 'Finished Good', 'pcs', 120, 20, '2026-04-06 22:18:01', 50.00, 180.00, 'active', 6000.00),
(26, NULL, 'FFC Cable 40 Pin', 'Finished Good', 'pcs', 100, 20, '2026-04-06 22:18:01', 70.00, 240.00, 'active', 7000.00),
(27, NULL, 'FFC Cable 50 Pin', 'Finished Good', 'pcs', 50, 20, '2026-04-06 22:18:01', 90.00, 300.00, 'active', 4500.00),
(28, NULL, 'FFC Cable 60 Pin', 'Finished Good', 'pcs', 50, 20, '2026-04-06 22:18:01', 105.00, 360.00, 'active', 5250.00),
(29, NULL, 'FFC Cable 70 Pin', 'Finished Good', 'pcs', 200, 20, '2026-04-06 22:18:01', 120.00, 420.00, 'active', 24000.00),
(30, NULL, 'FFC Cable 80 Pin', 'Finished Good', 'pcs', 100, 20, '2026-04-06 22:18:01', 140.00, 480.00, 'active', 14000.00),
(31, NULL, 'FFC Cable 90 Pin', 'Finished Good', 'pcs', 100, 20, '2026-04-06 22:18:01', 160.00, 540.00, 'active', 16000.00),
(32, NULL, 'FFC Cable 100 Pin', 'Finished Good', 'pcs', 200, 20, '2026-04-06 22:18:01', 180.00, 600.00, 'active', 36000.00),
(33, NULL, 'FFC Cable 120 Pin', 'Finished Good', 'pcs', 200, 20, '2026-04-06 22:18:01', 210.00, 720.00, 'active', 42000.00),
(34, NULL, 'mm', 'Component', 'roll', 5, 10, '2026-04-07 18:56:06', 450.00, 0.00, 'inactive', 2250.00),
(35, NULL, 'nn', 'Raw Material', 'pcs', 0, 10, '2026-04-07 18:57:25', 250.00, 0.00, 'inactive', 0.00);

--
-- Triggers `inventory_items`
--
DELIMITER $$
CREATE TRIGGER `update_value_before_update` BEFORE UPDATE ON `inventory_items` FOR EACH ROW SET NEW.value = NEW.cost * NEW.quantity
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `lamination_jobs`
--

CREATE TABLE `lamination_jobs` (
  `id` int(11) NOT NULL,
  `work_order_id` varchar(50) NOT NULL,
  `item_id` int(11) DEFAULT NULL,
  `adhesive_type` varchar(100) DEFAULT NULL,
  `operator` varchar(100) DEFAULT NULL,
  `date_laminated` timestamp NOT NULL DEFAULT current_timestamp(),
  `quantity` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `lamination_jobs`
--

INSERT INTO `lamination_jobs` (`id`, `work_order_id`, `item_id`, `adhesive_type`, `operator`, `date_laminated`, `quantity`) VALUES
(32, '50', 11, 'Epoxy', 'Meai', '2026-04-28 16:00:00', 50);

-- --------------------------------------------------------

--
-- Table structure for table `logs`
--

CREATE TABLE `logs` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `action` varchar(100) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `timestamp` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `logs`
--

INSERT INTO `logs` (`id`, `user_id`, `action`, `description`, `timestamp`) VALUES
(2, 3, 'Add User', 'Added user: jovan (Role: Production)', '2026-04-08 14:12:44'),
(3, 12, 'Delete User', 'Deleted user: jovan (ID: 11)', '2026-04-08 19:06:54');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `client_name` varchar(100) DEFAULT NULL,
  `contact` varchar(50) DEFAULT NULL,
  `order_details` text DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `status` varchar(20) DEFAULT 'Pending',
  `date_created` timestamp NOT NULL DEFAULT current_timestamp(),
  `email` varchar(100) DEFAULT NULL,
  `target_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `client_name`, `contact`, `order_details`, `quantity`, `status`, `date_created`, `email`, `target_date`) VALUES
(23, 'Brother Industry', '09154782744', 'FFC Cable 20 Pin', 100, 'Confirmed', '2026-04-29 10:39:52', 'prncssrrm11@gmail.com', '2026-04-30');

-- --------------------------------------------------------

--
-- Table structure for table `packing_jobs`
--

CREATE TABLE `packing_jobs` (
  `id` int(11) NOT NULL,
  `work_order_id` varchar(50) NOT NULL,
  `item_id` int(11) DEFAULT NULL,
  `quantity_packed` int(11) NOT NULL,
  `packer` varchar(100) DEFAULT NULL,
  `date_packed` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `packing_jobs`
--

INSERT INTO `packing_jobs` (`id`, `work_order_id`, `item_id`, `quantity_packed`, `packer`, `date_packed`) VALUES
(25, '50', 24, 100, 'Meai', '2026-04-29 10:42:31');

-- --------------------------------------------------------

--
-- Table structure for table `payroll`
--

CREATE TABLE `payroll` (
  `id` int(11) NOT NULL,
  `employee_id` int(11) NOT NULL,
  `period_start` date NOT NULL,
  `period_end` date NOT NULL,
  `days_worked` decimal(5,2) NOT NULL DEFAULT 0.00,
  `overtime_hours` decimal(5,2) NOT NULL DEFAULT 0.00,
  `overtime_rate` decimal(10,2) NOT NULL DEFAULT 0.00,
  `deductions` decimal(10,2) NOT NULL DEFAULT 0.00,
  `gross_pay` decimal(10,2) NOT NULL DEFAULT 0.00,
  `net_pay` decimal(10,2) NOT NULL DEFAULT 0.00,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `pay_type` varchar(20) NOT NULL DEFAULT 'REGULAR',
  `basic_pay` decimal(10,2) NOT NULL DEFAULT 0.00,
  `overtime_pay` decimal(10,2) NOT NULL DEFAULT 0.00,
  `allowances` decimal(10,2) NOT NULL DEFAULT 0.00,
  `sss` decimal(10,2) NOT NULL DEFAULT 0.00,
  `philhealth` decimal(10,2) NOT NULL DEFAULT 0.00,
  `pagibig` decimal(10,2) NOT NULL DEFAULT 0.00,
  `other_deductions` decimal(10,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `production_history`
--

CREATE TABLE `production_history` (
  `id` int(11) NOT NULL,
  `wo_id` int(11) DEFAULT NULL,
  `wo_no` varchar(50) DEFAULT NULL,
  `product_name` varchar(100) DEFAULT NULL,
  `client` varchar(100) DEFAULT NULL,
  `qty` int(11) DEFAULT NULL,
  `selling_price` decimal(10,2) DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL,
  `remarks` text DEFAULT NULL,
  `date_started` date DEFAULT NULL,
  `date_finished` date DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `production_history`
--

INSERT INTO `production_history` (`id`, `wo_id`, `wo_no`, `product_name`, `client`, `qty`, `selling_price`, `status`, `remarks`, `date_started`, `date_finished`, `created_at`) VALUES
(1, 5, 'WO-2026-0001', 'FFC 20 Pin', 'Samsung', 200, 250.00, 'Completed', NULL, '2026-03-16', '2026-03-18', '2026-03-18 13:03:36'),
(2, 6, 'WO-2026-0006', 'FFC 30 Pin', 'Brother Inc.', 20, 150.00, 'Completed', NULL, '2026-03-18', '2026-03-18', '2026-03-18 13:03:36'),
(3, 7, 'WO-2026-0007', 'FFC 40 Pin', 'Mitsubishi', 200, 500.00, 'Completed', NULL, '2026-03-18', '2026-03-18', '2026-03-18 13:03:36');

-- --------------------------------------------------------

--
-- Table structure for table `stock_movements`
--

CREATE TABLE `stock_movements` (
  `id` int(11) NOT NULL,
  `item_id` int(11) DEFAULT NULL,
  `movement_type` varchar(50) DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `reference` varchar(100) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `movement_date` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `stock_movements`
--

INSERT INTO `stock_movements` (`id`, `item_id`, `movement_type`, `quantity`, `reference`, `notes`, `created_at`, `movement_date`) VALUES
(126, 10, 'cutting', 50, '50', NULL, '2026-04-29 18:40:21', '2026-04-29 18:40:21'),
(127, 12, 'etching', 50, '50', NULL, '2026-04-29 18:41:29', '2026-04-29 18:41:29'),
(128, 11, 'lamination', 50, '50', NULL, '2026-04-29 18:41:43', '2026-04-29 18:41:43'),
(129, 24, 'Stock In', 100, '50', 'QC STOCK IN', '2026-04-29 18:42:07', '2026-04-29 18:42:07'),
(130, 24, 'OUT', 100, 'DR-27', 'Delivery WO-2026-0001', '2026-04-29 18:43:10', '2026-04-29 18:43:10');

-- --------------------------------------------------------

--
-- Table structure for table `thirteenth_month`
--

CREATE TABLE `thirteenth_month` (
  `id` int(11) NOT NULL,
  `employee_id` int(11) NOT NULL,
  `year` int(11) NOT NULL,
  `total_basic_salary` decimal(12,2) DEFAULT 0.00,
  `thirteenth_amount` decimal(12,2) DEFAULT 0.00,
  `generated_by` int(11) DEFAULT NULL,
  `date_generated` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `full_name` varchar(100) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `role` varchar(20) DEFAULT 'Admin',
  `status` varchar(20) DEFAULT 'active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `full_name`, `password`, `role`, `status`) VALUES
(3, 'admin', 'System Administrator', '$2y$10$fW7TiiAWFOYO.PSwVGeA2uwZN37uo4Kr7ovWfJKglkxn.i7Ecba5G', 'Admin', 'Active'),
(5, 'meai', NULL, '$2y$10$f1w56eaLbftFJ.8UmbvpxOpn3ab46oVycvM3CNpCNeRNQZx6VH3eO', 'Production', 'active'),
(6, 'lovely', NULL, '$2y$10$tVEt7/a5Pdc7VCS6yzr8kO1EWKV17K2KIkl62WTy9rhrQiFWL3mZW', 'Accounting', 'active'),
(7, 'airish', NULL, '$2y$10$nl3kdqGaJT4dy7OtLGIEI.NoFHTE3r9ApS5t.I3m.ByZ0N4BP0ad.', 'Engineer', 'active'),
(9, 'may', NULL, '$2y$10$byKoHpqLdRX7l5DO3oPND.OYkbAGdwU02dJKTsF714kf/XG05UZ9.', 'Staff', 'active'),
(10, 'meyay', NULL, '$2y$10$S8Cz4iF53P73b.lxAGGGhOozVYwFb/k9rgO/fodJRki5PzFYEINCe', 'Production', 'active');

-- --------------------------------------------------------

--
-- Table structure for table `work_orders`
--

CREATE TABLE `work_orders` (
  `id` int(11) NOT NULL,
  `wo_no` varchar(50) DEFAULT NULL,
  `product_name` varchar(255) DEFAULT NULL,
  `client_name` varchar(150) DEFAULT NULL,
  `qty` int(11) DEFAULT 0,
  `status` varchar(50) DEFAULT NULL,
  `date_started` date NOT NULL,
  `date_completed` date DEFAULT NULL,
  `remarks` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `selling_price` decimal(10,2) DEFAULT 0.00,
  `order_id` int(11) DEFAULT NULL,
  `current_stage` varchar(50) DEFAULT NULL,
  `client_email` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `work_orders`
--

INSERT INTO `work_orders` (`id`, `wo_no`, `product_name`, `client_name`, `qty`, `status`, `date_started`, `date_completed`, `remarks`, `created_at`, `selling_price`, `order_id`, `current_stage`, `client_email`) VALUES
(50, 'WO-2026-0001', 'FFC Cable 20 Pin', 'Brother Industry', 100, 'Completed', '2026-04-29', '2026-04-29', NULL, '2026-04-29 10:40:00', 120.00, 23, 'Cutting', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `accounting_transactions`
--
ALTER TABLE `accounting_transactions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `attendance`
--
ALTER TABLE `attendance`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_emp_date` (`employee_id`,`att_date`);

--
-- Indexes for table `cutting_jobs`
--
ALTER TABLE `cutting_jobs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `deliveries`
--
ALTER TABLE `deliveries`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `dr_no` (`dr_no`),
  ADD KEY `wo_id` (`wo_id`);

--
-- Indexes for table `employees`
--
ALTER TABLE `employees`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `rfid_uid` (`rfid_uid`);

--
-- Indexes for table `etching_jobs`
--
ALTER TABLE `etching_jobs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `expenses`
--
ALTER TABLE `expenses`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `inspection_qc`
--
ALTER TABLE `inspection_qc`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `inventory_items`
--
ALTER TABLE `inventory_items`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `item_name` (`item_name`);

--
-- Indexes for table `lamination_jobs`
--
ALTER TABLE `lamination_jobs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `logs`
--
ALTER TABLE `logs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `packing_jobs`
--
ALTER TABLE `packing_jobs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `payroll`
--
ALTER TABLE `payroll`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_payroll_employee` (`employee_id`);

--
-- Indexes for table `production_history`
--
ALTER TABLE `production_history`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `stock_movements`
--
ALTER TABLE `stock_movements`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `thirteenth_month`
--
ALTER TABLE `thirteenth_month`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_emp_year` (`employee_id`,`year`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `work_orders`
--
ALTER TABLE `work_orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `wo_no` (`wo_no`),
  ADD KEY `fk_order` (`order_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `accounting_transactions`
--
ALTER TABLE `accounting_transactions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=86;

--
-- AUTO_INCREMENT for table `attendance`
--
ALTER TABLE `attendance`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT for table `cutting_jobs`
--
ALTER TABLE `cutting_jobs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- AUTO_INCREMENT for table `deliveries`
--
ALTER TABLE `deliveries`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `employees`
--
ALTER TABLE `employees`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `etching_jobs`
--
ALTER TABLE `etching_jobs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=39;

--
-- AUTO_INCREMENT for table `expenses`
--
ALTER TABLE `expenses`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `inspection_qc`
--
ALTER TABLE `inspection_qc`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=40;

--
-- AUTO_INCREMENT for table `inventory_items`
--
ALTER TABLE `inventory_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT for table `lamination_jobs`
--
ALTER TABLE `lamination_jobs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `logs`
--
ALTER TABLE `logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `packing_jobs`
--
ALTER TABLE `packing_jobs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `payroll`
--
ALTER TABLE `payroll`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `production_history`
--
ALTER TABLE `production_history`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `stock_movements`
--
ALTER TABLE `stock_movements`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=131;

--
-- AUTO_INCREMENT for table `thirteenth_month`
--
ALTER TABLE `thirteenth_month`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `work_orders`
--
ALTER TABLE `work_orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `attendance`
--
ALTER TABLE `attendance`
  ADD CONSTRAINT `attendance_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `deliveries`
--
ALTER TABLE `deliveries`
  ADD CONSTRAINT `deliveries_ibfk_1` FOREIGN KEY (`wo_id`) REFERENCES `work_orders` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `payroll`
--
ALTER TABLE `payroll`
  ADD CONSTRAINT `fk_payroll_employee` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `work_orders`
--
ALTER TABLE `work_orders`
  ADD CONSTRAINT `fk_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
