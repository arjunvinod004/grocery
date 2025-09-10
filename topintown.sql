-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Sep 10, 2025 at 12:10 PM
-- Server version: 8.2.0
-- PHP Version: 8.2.13

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `topintown`
--

-- --------------------------------------------------------

--
-- Table structure for table `bannerimages`
--

DROP TABLE IF EXISTS `bannerimages`;
CREATE TABLE IF NOT EXISTS `bannerimages` (
  `id` int NOT NULL AUTO_INCREMENT,
  `slider_banner_image` varchar(255) NOT NULL,
  `offer_image_1` varchar(255) NOT NULL,
  `offer_image_2` varchar(255) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `bannerimages`
--

INSERT INTO `bannerimages` (`id`, `slider_banner_image`, `offer_image_1`, `offer_image_2`) VALUES
(1, 'top_in_town_(1).png', 'banner images.jpeg', 'banner images.jpeg');

-- --------------------------------------------------------

--
-- Table structure for table `brands`
--

DROP TABLE IF EXISTS `brands`;
CREATE TABLE IF NOT EXISTS `brands` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `brands`
--

INSERT INTO `brands` (`id`, `name`, `image`) VALUES
(4, 'zusman', '1748078163_1.png'),
(3, 'col', '1748078103_1.png'),
(5, 'darkside', '1748078182_1.png');

-- --------------------------------------------------------

--
-- Table structure for table `cart`
--

DROP TABLE IF EXISTS `cart`;
CREATE TABLE IF NOT EXISTS `cart` (
  `id` int NOT NULL AUTO_INCREMENT,
  `product_id` int NOT NULL,
  `user_id` int DEFAULT NULL,
  `guest_token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `product_price` int NOT NULL,
  `quantity` int NOT NULL,
  `price` int NOT NULL,
  `image` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=39 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
CREATE TABLE IF NOT EXISTS `categories` (
  `category_id` int NOT NULL AUTO_INCREMENT,
  `store_id` int NOT NULL,
  `category_name` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `category_desc` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `category_img` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_header` int NOT NULL COMMENT ' show category in header menu',
  `is_footer` int NOT NULL COMMENT 'show category in footer section\r\n',
  `order_index` int NOT NULL,
  `is_active` int NOT NULL,
  PRIMARY KEY (`category_id`)
) ENGINE=MyISAM AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`category_id`, `store_id`, `category_name`, `category_desc`, `category_img`, `is_header`, `is_footer`, `order_index`, `is_active`) VALUES
(8, 1, 'snacks', 'snacks', 'banana.jpg', 0, 0, 2, 1),
(7, 1, 'Rice', 'Rice', 'Periyar-Matta-Rice.jpg', 0, 0, 1, 1),
(9, 1, 'pickles', 'pickles', 'pickel.jpg', 0, 0, 3, 1),
(10, 1, 'frozen items', 'frozen items', 'FROZEN1.png', 0, 0, 4, 1),
(11, 1, 'Flour Items', 'Flour Items', 'Flour_items.png', 0, 0, 5, 1),
(12, 1, 'Ground Species', 'Ground Species', 'ground-spices.jpg', 0, 0, 6, 1),
(13, 1, 'Whole  Spices', 'Whole  Spices', 'WHOLE_SPICES__.jpg', 0, 0, 7, 1),
(14, 1, 'Canned Curries', 'Canned Curries', 'canned_curries.png', 0, 0, 8, 1),
(16, 1, 'Lentils and Pulses', 'Lentils and Pulses', 'lentils_and_pulses.jpg', 0, 0, 9, 1),
(17, 1, 'Biscute', 'Biscute', 'lentils_and_pulses1.jpg', 0, 0, 10, 1),
(18, 1, 'Newcategoryy', 'Newcategoryy', 'lentils_and_pulses2.jpg', 0, 0, 11, 1);

-- --------------------------------------------------------

--
-- Table structure for table `cities`
--

DROP TABLE IF EXISTS `cities`;
CREATE TABLE IF NOT EXISTS `cities` (
  `id` int NOT NULL AUTO_INCREMENT,
  `state_id` int NOT NULL,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  KEY `state_id` (`state_id`)
) ENGINE=MyISAM AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cities`
--

INSERT INTO `cities` (`id`, `state_id`, `name`) VALUES
(1, 1, 'Thiruvananthapuram'),
(2, 1, 'Kollam'),
(3, 2, 'Salem'),
(4, 2, 'Thirunelveli');

-- --------------------------------------------------------

--
-- Table structure for table `combo_items`
--

DROP TABLE IF EXISTS `combo_items`;
CREATE TABLE IF NOT EXISTS `combo_items` (
  `combo_item_id` int NOT NULL AUTO_INCREMENT,
  `product_id` int NOT NULL COMMENT 'combo productid',
  `item_id` int NOT NULL COMMENT 'each combo itemid',
  `quantity` int NOT NULL,
  `store_id` int NOT NULL,
  PRIMARY KEY (`combo_item_id`)
) ENGINE=MyISAM AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `combo_items`
--

INSERT INTO `combo_items` (`combo_item_id`, `product_id`, `item_id`, `quantity`, `store_id`) VALUES
(2, 2, 11, 2, 41),
(7, 1, 12, 1, 41),
(6, 1, 3, 2, 41),
(8, 2, 10, 1, 41),
(10, 37, 40, 2, 55),
(11, 37, 39, 1, 55),
(14, 70, 73, 3, 41),
(15, 70, 72, 1, 41),
(17, 69, 72, 1, 41);

-- --------------------------------------------------------

--
-- Table structure for table `contact`
--

DROP TABLE IF EXISTS `contact`;
CREATE TABLE IF NOT EXISTS `contact` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(200) NOT NULL,
  `email` varchar(200) NOT NULL,
  `description` varchar(200) NOT NULL,
  `phone_no` varchar(200) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `contact`
--

INSERT INTO `contact` (`id`, `name`, `email`, `description`, `phone_no`) VALUES
(5, 'vishnu', 'vishnukv@gmail.com', 'test', '1234567890'),
(8, 'alan', 'alan@gmail.com', 'about frozen items', '7510949135'),
(9, 'arjun', 'Arjunvt004@gmail.com', 'about frozen items', '7510949135'),
(10, 'Saumya', 'saumya@gmail.com', 'order ', '5678345677');

-- --------------------------------------------------------

--
-- Table structure for table `cookings`
--

DROP TABLE IF EXISTS `cookings`;
CREATE TABLE IF NOT EXISTS `cookings` (
  `id` int NOT NULL AUTO_INCREMENT,
  `store_id` int DEFAULT NULL,
  `name_ma` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name_en` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name_hi` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name_ar` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_active` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cookings`
--

INSERT INTO `cookings` (`id`, `store_id`, `name_ma`, `name_en`, `name_hi`, `name_ar`, `is_active`) VALUES
(1, NULL, 'മസാലയില്ല', 'Non Spicy', 'बिना मसाले', 'غير حار', 1),
(2, NULL, 'കുറച്ച് മസാല', 'Less Spicy', 'कम मसालेदार', 'أقل حرارة', 1),
(4, NULL, 'നേരിയ മസാലകൾ', 'Mild spicy', 'हल्का मसालेदार', 'حار معتدل', 1),
(5, NULL, ' അധിക മസാല', 'Extra Masala', 'अतिरिक्त मसाला', 'ماسالا اضافية', 1),
(18, NULL, 'spicy masala', 'spicy masala', 'spicy masala', 'spicy masala', 1),
(17, NULL, 'extra spicy', 'extra spicy', 'extra spicy', 'extra spicy', 1);

-- --------------------------------------------------------

--
-- Table structure for table `countries`
--

DROP TABLE IF EXISTS `countries`;
CREATE TABLE IF NOT EXISTS `countries` (
  `country_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `currency` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `support_no` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `support_email` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` int NOT NULL,
  PRIMARY KEY (`country_id`)
) ENGINE=MyISAM AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `countries`
--

INSERT INTO `countries` (`country_id`, `name`, `code`, `currency`, `support_no`, `support_email`, `is_active`) VALUES
(28, 'qatarr', '471', 'QAR', '33334567', 'supportqatar@gmail.com', 1),
(27, 'india', '91', '₹', '1234567890', 'supportindia@gmail.com', 1),
(29, 'United Kingdom', '44', '£', '1234567890', 'Arjunvt004@gmail.com', 1);

-- --------------------------------------------------------

--
-- Table structure for table `coupon_code`
--

DROP TABLE IF EXISTS `coupon_code`;
CREATE TABLE IF NOT EXISTS `coupon_code` (
  `id` int NOT NULL AUTO_INCREMENT,
  `code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `discount_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `discount_value` int NOT NULL,
  `status` int NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `coupon_code`
--

INSERT INTO `coupon_code` (`id`, `code`, `discount_type`, `discount_value`, `status`) VALUES
(4, '12345', 'percentage', 5, 1),
(3, '123', 'discount', 10, 1),
(6, '1234', 'discount', 20, 1);

-- --------------------------------------------------------

--
-- Table structure for table `customer`
--

DROP TABLE IF EXISTS `customer`;
CREATE TABLE IF NOT EXISTS `customer` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `gender` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `age` int NOT NULL,
  `username` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `address` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_active` int NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `customer`
--

INSERT INTO `customer` (`id`, `name`, `email`, `phone`, `gender`, `age`, `username`, `password`, `address`, `is_active`) VALUES
(4, 'Catt berri', 'cattberri@gmail.com', '9845678908', '', 0, '', '', 'catt berri address', 1),
(5, 'Gcc ompp', 'gcc@gmail.com', '7012713312', '', 0, '', '', 'address', 1),
(6, 'vinu', 'vinu@gmail.com', '9847421081', '', 0, '', '', 'ddsd', 0),
(7, 'Petrojet', 'petrojet@gmail.com', '7012713312', '', 0, '', '', 'petrojet address', 1),
(8, 'Saipem', 'client@gmail.com', '9867465432', '', 0, '', '', 'dgfgdfgd', 1),
(9, 'Bpcl', 'gfdgfdg@gmail.com', '98674567453', '', 0, '', '', 'dfgdfgdfg', 1),
(10, 'NSH', 'nsh@gmail.com', '7012713312', '', 0, '', '', 'eweqweqwe', 1),
(11, 'GALAXY -1', 'galaxy1@gpda.com', '966573750807', '', 0, '', '', 'KHOBHAR, DAMMAM, SAUDI ARABIA', 1),
(19, 'Alan', 'alan@gmail.com', '7012713312', 'male', 25, 'alan', 'alan', 'alan address', 0),
(23, 'Rajesh', 'rajesh@gmail.com', '', '', 0, 'rajesh', '$2y$10$CnV1csrqxSHN9GJocEkuc.yAaGf9xLf4itqEbypbRZ.NXTWNwqYVG', '', 1),
(24, 'sivasankar', 'siva@gmail.com', '', '', 0, 'siva', '$2y$10$c8YdsqGVUx6VdtvvmR.z9.p3TbwhgxRuoGtdwH3kgslnAGNjJNqFS', '', 1);

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

DROP TABLE IF EXISTS `customers`;
CREATE TABLE IF NOT EXISTS `customers` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_token` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `order_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `city` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `state` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `postal_code` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `country` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `coupon_code` int DEFAULT NULL,
  `shipping_charge` int DEFAULT NULL,
  `user_id` int NOT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `customers`
--

INSERT INTO `customers` (`id`, `user_token`, `order_type`, `name`, `email`, `password`, `phone`, `address`, `city`, `state`, `postal_code`, `country`, `is_active`, `coupon_code`, `shipping_charge`, `user_id`, `created_at`, `updated_at`) VALUES
(10, 'a4a85f76a77c9588', 'rt', 'Arjun Vt', 'Arjunvt004@gmail.com', NULL, '7510949135', 'Theruvath(h), kizhathiri p. o, ramapuram, kottayam(dist)', NULL, NULL, NULL, NULL, 0, NULL, NULL, 6, '2025-09-09 11:10:51', '2025-09-10 11:01:38'),
(9, 'e2c9ae90bc6ae94d', 'rt', 'Arjun Vt', 'Arjunvt004@gmail.com', NULL, '7510949135', 'Theruvath(h), kizhathiri p. o, ramapuram, kottayam(dist)', NULL, NULL, NULL, NULL, 0, NULL, NULL, 6, '2025-09-09 11:07:10', '2025-09-10 11:01:38'),
(29, '2067c5509ac6a254', 'rt', 'Arjun Vt', 'Arjunvt004@gmail.com', NULL, '7510949135', 'Theruvath(h), kizhathiri p. o, ramapuram, kottayam(dist)', NULL, NULL, NULL, NULL, 0, NULL, NULL, 6, '2025-09-09 17:58:35', '2025-09-10 11:01:38'),
(11, '62251d468902ce03', 'rt', 'Arjun Vt', 'Arjunvt004@gmail.com', NULL, '7510949135', 'Theruvath(h), kizhathiri p. o, ramapuram, kottayam(dist)', NULL, NULL, NULL, NULL, 0, NULL, NULL, 6, '2025-09-09 11:19:12', '2025-09-10 11:01:38'),
(14, '1f7804dd7e168219', 'rt', 'Arjun Vt', 'Arjunvt004@gmail.com', NULL, '7510949135', 'Theruvath(h), kizhathiri p. o, ramapuram, kottayam(dist)', NULL, NULL, NULL, NULL, 0, NULL, NULL, 6, '2025-09-09 15:03:21', '2025-09-10 11:01:38'),
(28, '54ef0b109db459f3', 'rt', 'Arjun Vt', 'Arjunvt004@gmail.com', NULL, '7510949135', 'Theruvath(h), kizhathiri p. o, ramapuram, kottayam(dist)', NULL, NULL, NULL, NULL, 0, NULL, NULL, 6, '2025-09-09 15:46:11', '2025-09-10 11:01:38'),
(15, 'aa8edbefd23ca9fd', 'rt', 'Arjun Vt', 'Arjunvt004@gmail.com', NULL, '7510949135', 'Theruvath(h), kizhathiri p. o, ramapuram, kottayam(dist)', NULL, NULL, NULL, NULL, 0, NULL, NULL, 6, '2025-09-09 15:29:09', '2025-09-10 11:01:38'),
(30, '84263c29f9f285bd', 'rt', 'Arjun Vt', 'Arjunvt004@gmail.com', NULL, '7510949135', 'Theruvath(h), kizhathiri p. o, ramapuram, kottayam(dist)', NULL, NULL, NULL, NULL, 0, NULL, NULL, 6, '2025-09-10 10:12:26', '2025-09-10 11:01:38'),
(31, '75e3a20f8e06026a', 'rt', 'Arjun Vt', 'Arjunvt004@gmail.com', NULL, '7510949135', 'Theruvath(h), kizhathiri p. o, ramapuram, kottayam(dist)', NULL, NULL, NULL, NULL, 0, NULL, NULL, 6, '2025-09-10 10:55:52', '2025-09-10 11:01:38'),
(32, '4849eedfb1963bd8', 'rt', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, 0, '2025-09-10 11:01:43', '2025-09-10 11:01:43');

-- --------------------------------------------------------

--
-- Table structure for table `dealer`
--

DROP TABLE IF EXISTS `dealer`;
CREATE TABLE IF NOT EXISTS `dealer` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `address` varchar(255) NOT NULL,
  `phone_number` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `dealer`
--

INSERT INTO `dealer` (`id`, `name`, `address`, `phone_number`, `email`, `username`, `password`) VALUES
(6, 'Arjun Vt', 'Theruvath(h), kizhathiri p. o, ramapuram, kottayam(dist)', '7510949135', 'Arjunvt004@gmail.com', 'arjun', '21232f297a57a5a743894a0e4a801fc3'),
(7, 'Vishnu', 'Thodupuzha', '9876543345', 'vishnu@gmail.com', 'vishnu', '9baea88a52d949f8f2680b0c1c922552'),
(8, 'Alan', 'Theruvath(h), kizhathiri p. o, ramapuram, kottayam(dist)', '7510949135', 'Arjunvt004@gmail.com', 'alan', '21232f297a57a5a743894a0e4a801fc3');

-- --------------------------------------------------------

--
-- Table structure for table `holidays`
--

DROP TABLE IF EXISTS `holidays`;
CREATE TABLE IF NOT EXISTS `holidays` (
  `id` int NOT NULL AUTO_INCREMENT,
  `store_id` int NOT NULL,
  `holiday_date` date NOT NULL,
  `holiday_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `holiday_description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=55 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `module`
--

DROP TABLE IF EXISTS `module`;
CREATE TABLE IF NOT EXISTS `module` (
  `moduleid` int NOT NULL AUTO_INCREMENT,
  `modulename` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `modulecode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'controller name started with small letter',
  `ordernumber` int NOT NULL COMMENT 'Display main menus with this order',
  `parent_id` int NOT NULL DEFAULT '0',
  `moduletype` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `icon` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_active` int NOT NULL DEFAULT '1',
  `enable_add` int NOT NULL,
  `enable_edit` int NOT NULL,
  `enable_delete` int NOT NULL,
  `enable_view` int NOT NULL,
  `enable_approve` int NOT NULL,
  PRIMARY KEY (`moduleid`)
) ENGINE=InnoDB AUTO_INCREMENT=68 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `module`
--

INSERT INTO `module` (`moduleid`, `modulename`, `modulecode`, `ordernumber`, `parent_id`, `moduletype`, `icon`, `is_active`, `enable_add`, `enable_edit`, `enable_delete`, `enable_view`, `enable_approve`) VALUES
(1, 'Dashboard', 'admin/dashboard', 1, 0, 'Leftmenu', 'home', 1, 0, 0, 0, 1, 0),
(3, 'Role', 'admin/role', 2, 0, 'Leftmenu', 'check', 1, 1, 1, 1, 1, 0),
(4, 'Modules', 'module', 0, 0, 'Leftmenu', 'book', 0, 0, 0, 0, 0, 0),
(37, 'Client', 'admin/client', 4, 0, 'Leftmenu', 'user', 1, 1, 1, 1, 1, 0),
(40, 'Projects', 'project', 0, 0, 'Leftmenu', 'clipboard', 0, 1, 1, 1, 1, 0),
(41, 'ewww', 'eqweqweww', 0, 0, 'Leftmenu', 'qweqweww', 0, 0, 0, 0, 0, 0),
(42, 'Job types', 'jobs', 0, 58, 'Leftmenu', 'book', 1, 1, 1, 1, 1, 0),
(43, 'Projector', 'projector', 0, 58, 'Leftmenu', 'window-maximize', 1, 1, 1, 0, 1, 0),
(44, 'Staff', 'staff', 3, 0, 'Leftmenu', 'users', 1, 1, 1, 1, 1, 0),
(45, 'Plant', 'plant', 0, 46, 'Leftmenu', 'book', 1, 1, 1, 1, 1, 0),
(46, 'Vehicles', 'vehicle', 6, 0, 'Leftmenu', 'truck', 1, 0, 0, 0, 1, 0),
(47, 'Technicians', 'cordinator/technicians', 7, 0, 'Leftmenu', 'book', 1, 0, 0, 0, 1, 0),
(48, 'Punch', 'punch', 0, 0, 'Leftmenu', 'book', 1, 1, 0, 0, 0, 0),
(49, 'Vehicletype', 'vehicletype', 0, 46, '', '', 1, 1, 1, 1, 1, 0),
(50, 'Vehicle', 'vehicle', 0, 46, '', '', 1, 1, 1, 1, 1, 0),
(51, 'Drivers', 'cordinator/drivers', 8, 0, '', 'book', 1, 0, 0, 0, 1, 0),
(52, 'Task', 'cordinator/tasks', 5, 0, '', 'tasks', 1, 1, 1, 1, 1, 1),
(53, 'Consumables', '', 7, 0, '', 'book', 1, 0, 0, 0, 1, 0),
(54, 'Consumable', 'consumables', 0, 53, '', '', 1, 1, 1, 1, 1, 0),
(55, 'Stock', 'stock', 0, 53, '', 'book', 1, 1, 1, 1, 1, 0),
(56, 'Diameter', 'diameter', 0, 58, '', 'book', 1, 1, 1, 1, 1, 0),
(57, 'Wall thickness', 'wall_thickness', 0, 58, '', 'book', 1, 1, 1, 1, 1, 0),
(58, 'settings', '', 16, 0, '', 'cogs', 1, 0, 0, 0, 1, 0),
(59, 'Projector locations', 'projector/locations', 0, 58, '0', 'book', 1, 1, 1, 1, 1, 0),
(60, 'Requested Consumables', 'Consumables/requested', 0, 53, '', 'book', 1, 0, 0, 0, 1, 0),
(61, 'Reports', 'Reports', 17, 0, 'rr', 'book', 1, 0, 0, 0, 1, 0),
(62, 'Other Approvals', 'cordinator/approve', 18, 0, '', 'book', 1, 0, 0, 0, 1, 0),
(64, 'Timesheet Management', '', 0, 0, '', 'book', 1, 1, 1, 1, 1, 1),
(65, 'Upload Job Request', '', 0, 0, '', '', 1, 1, 0, 1, 1, 1),
(66, 'Upload Job Reports', '', 0, 0, '', '', 1, 1, 0, 1, 1, 1),
(67, 'Vehicle logs', 'Vehicle/logs', 0, 46, '', 'book', 1, 0, 0, 0, 1, 0);

-- --------------------------------------------------------

--
-- Table structure for table `notification`
--

DROP TABLE IF EXISTS `notification`;
CREATE TABLE IF NOT EXISTS `notification` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `message` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `sender` int NOT NULL,
  `reciever` int NOT NULL,
  `created_date` date NOT NULL,
  `status` int NOT NULL COMMENT 'unread = 0 read=1',
  `task_id` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=61 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `notification`
--

INSERT INTO `notification` (`id`, `title`, `message`, `sender`, `reciever`, `created_date`, `status`, `task_id`) VALUES
(3, 'work started', 'work message', 96, 81, '2023-05-06', 0, 9),
(4, 'Task Id- 3 started by 96', 'work message', 96, 0, '2023-05-22', 0, 3),
(5, 'Task Id- 3 started by Anoop', 'work message', 96, 81, '2023-05-22', 1, 3),
(6, 'Task Id- 3 ended by Anoop', 'work message', 96, 81, '2023-05-22', 1, 3),
(23, 'Task Id- 13 started by Kripa', 'work message', 103, 50, '2023-05-29', 0, 13),
(24, 'Task Id- 9 started by Kripa', 'work message', 103, 50, '2023-05-29', 0, 9),
(25, 'Task Id- 13 started by Kripa', 'work message', 103, 50, '2023-05-29', 0, 13),
(26, 'Task Id- 13 ended by Kripa', 'work message', 103, 50, '2023-05-29', 0, 13),
(27, 'Task Id- 13 ended by Kripa', 'work message', 103, 50, '2023-05-29', 0, 13),
(28, 'Task Id- 9 started by Kripa', 'work message', 103, 50, '2023-05-29', 0, 9),
(29, 'Task Id- 9 ended by Kripa', 'work message', 103, 50, '2023-05-29', 0, 9),
(30, 'Task Id- 13 ended by Kripa', 'work message', 103, 50, '2023-05-29', 0, 13),
(31, 'Task Id- 12 started by Kripa', 'work message', 103, 50, '2023-05-29', 0, 12),
(32, 'Task Id- 12 ended by Kripa', 'work message', 103, 50, '2023-05-29', 0, 12),
(33, 'Task Id- 14 started by Kripa', 'work message', 103, 50, '2023-05-29', 0, 14),
(34, 'Task Id- 11 started by Kripa', 'work message', 103, 50, '2023-05-29', 0, 11),
(35, 'Task Id- 11 started by Kripa', 'work message', 103, 50, '2023-05-29', 0, 11),
(36, 'Task Id- 11 started by Kripa', 'work message', 103, 50, '2023-05-29', 0, 11),
(37, 'Task Id- 11 ended by Kripa', 'work message', 103, 50, '2023-05-29', 0, 11),
(38, 'Task Id- 15 started by niza', 'work message', 105, 50, '2023-05-29', 0, 15),
(39, 'Task Id- 15 ended by niza', 'work message', 105, 50, '2023-05-29', 0, 15),
(40, 'Task Id- 15 started by niza', 'work message', 105, 50, '2023-05-29', 0, 15),
(41, 'Task Id- 15 ended by niza', 'work message', 105, 50, '2023-05-29', 0, 15),
(42, 'Task Id- 15 started by niza', 'work message', 105, 50, '2023-05-29', 0, 15),
(43, 'Task Id- 15 ended by niza', 'work message', 105, 50, '2023-05-29', 0, 15),
(44, 'Task Id- 17 started by vishnu', 'work message', 106, 50, '2023-06-19', 0, 17),
(45, 'Task Id- 18 started by Alvin', 'work message', 107, 50, '2023-06-19', 0, 18),
(46, 'Task Id- 22 started by Alvin', 'work message', 107, 50, '2023-06-26', 0, 22),
(47, 'Task Id- 22 ended by Alvin', 'work message', 107, 50, '2023-06-26', 0, 22),
(48, 'Task Id- 22 started by Alvin', 'work message', 107, 50, '2023-06-26', 0, 22),
(49, 'Task Id- 22 ended by Alvin', 'work message', 107, 50, '2023-06-26', 0, 22),
(50, 'Task Id- 27 started by vishnu k v', 'work message', 108, 50, '2023-06-28', 0, 27),
(51, 'Task Id- 28 started by vishnu', 'work message', 109, 50, '2023-07-03', 0, 28),
(52, 'Task Id- 28 started by niza', 'work message', 110, 50, '2023-07-03', 0, 28),
(53, 'Task Id- 53 started by vishnu', 'work message', 109, 50, '2023-07-11', 0, 53),
(54, 'Task Id- 53 ended by vishnu', 'work message', 109, 50, '2023-07-11', 0, 53),
(55, 'Task Id- 54 started by Manu', 'work message', 112, 50, '2023-07-11', 0, 54),
(56, 'Task Id- 56 started by Alvin', 'work message', 107, 50, '2023-07-12', 1, 56),
(57, 'Task Id- 56 ended by Alvin', 'work message', 107, 50, '2023-07-12', 0, 56),
(58, 'Task Id- 66 started by vishnu', 'work message', 109, 50, '2023-07-15', 0, 66),
(59, 'Task Id- 70 started by Alvin', 'work message', 107, 107, '2023-07-24', 0, 70),
(60, 'Task Id- 70 ended by Alvin', 'work message', 107, 107, '2023-07-24', 0, 70);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
CREATE TABLE IF NOT EXISTS `orders` (
  `id` int NOT NULL AUTO_INCREMENT,
  `order_no` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `customer_id` int NOT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `date` date NOT NULL,
  `status` enum('pending','confirmed','shipped','delivered','cancelled') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'pending',
  `order_date` date DEFAULT NULL,
  `delivery_date` datetime DEFAULT NULL,
  `order_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payment_status` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_paid` int NOT NULL,
  `shipping_charge` int NOT NULL,
  `coupon_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `store_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `customer_id` (`customer_id`)
) ENGINE=MyISAM AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `order_no`, `customer_id`, `total_amount`, `date`, `status`, `order_date`, `delivery_date`, `order_type`, `name`, `phone`, `payment_status`, `is_paid`, `shipping_charge`, `coupon_code`, `store_id`) VALUES
(1, 'ORD1009BD', 8, 740.00, '2025-09-10', '', '2025-09-10', '0000-00-00 00:00:00', 'rt', 'Alan', '7510949135', '0', 0, 0, '0', 1),
(2, 'ORD10096A', 6, 120.00, '2025-09-10', '', '2025-09-10', '0000-00-00 00:00:00', 'rt', 'Arjun Vt', '7510949135', '0', 0, 0, '0', 1);

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

DROP TABLE IF EXISTS `order_items`;
CREATE TABLE IF NOT EXISTS `order_items` (
  `id` int NOT NULL AUTO_INCREMENT,
  `order_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `product_id` int NOT NULL,
  `quantity` int NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `total_price` decimal(10,2) NOT NULL,
  `order_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_paid` int NOT NULL,
  `shipping_charge` int NOT NULL,
  `coupon_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  KEY `product_id` (`product_id`)
) ENGINE=MyISAM AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `quantity`, `price`, `amount`, `total_price`, `order_type`, `is_paid`, `shipping_charge`, `coupon_code`) VALUES
(1, 'ORD1009BD', 2, 2, 240.00, 120.00, 740.00, 'rt', 0, 0, '0'),
(2, 'ORD1009BD', 3, 4, 500.00, 125.00, 740.00, 'rt', 0, 0, '0'),
(3, 'ORD10096A', 2, 1, 120.00, 120.00, 120.00, 'rt', 0, 0, '0');

-- --------------------------------------------------------

--
-- Table structure for table `packages`
--

DROP TABLE IF EXISTS `packages`;
CREATE TABLE IF NOT EXISTS `packages` (
  `package_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `no_of_quantity` int NOT NULL,
  `remarks` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_active` int NOT NULL,
  PRIMARY KEY (`package_id`)
) ENGINE=MyISAM AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `packages`
--

INSERT INTO `packages` (`package_id`, `name`, `no_of_quantity`, `remarks`, `is_active`) VALUES
(1, '5 Tables', 5, '5 tables here', 1),
(2, '10 Tables', 10, '10 Tables here', 1),
(3, '2 Tables', 2, '2 tables', 1),
(4, '11 Tables', 11, '11 Tables', 1);

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

DROP TABLE IF EXISTS `payments`;
CREATE TABLE IF NOT EXISTS `payments` (
  `id` int NOT NULL AUTO_INCREMENT,
  `order_id` int NOT NULL,
  `payment_method` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payment_date` datetime DEFAULT CURRENT_TIMESTAMP,
  `amount_paid` decimal(10,2) NOT NULL,
  `transaction_id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `order_id` (`order_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `privilege`
--

DROP TABLE IF EXISTS `privilege`;
CREATE TABLE IF NOT EXISTS `privilege` (
  `privilegeid` int NOT NULL AUTO_INCREMENT,
  `roleid` int NOT NULL,
  `moduleid` int NOT NULL,
  `can_add` int NOT NULL,
  `can_edit` int NOT NULL,
  `can_delete` int NOT NULL,
  `can_view` int NOT NULL,
  `can_approve` int NOT NULL,
  PRIMARY KEY (`privilegeid`)
) ENGINE=InnoDB AUTO_INCREMENT=201 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `privilege`
--

INSERT INTO `privilege` (`privilegeid`, `roleid`, `moduleid`, `can_add`, `can_edit`, `can_delete`, `can_view`, `can_approve`) VALUES
(1, 1, 44, 1, 1, 1, 1, 0),
(2, 1, 43, 1, 1, 0, 1, 0),
(3, 1, 42, 1, 1, 1, 1, 0),
(4, 1, 39, 1, 1, 1, 1, 0),
(5, 1, 37, 1, 1, 1, 1, 0),
(6, 1, 4, 1, 1, 1, 1, 0),
(7, 1, 3, 1, 1, 1, 1, 0),
(8, 1, 1, 0, 0, 0, 1, 0),
(9, 42, 44, 0, 0, 0, 0, 0),
(10, 42, 43, 0, 0, 0, 0, 0),
(11, 42, 42, 0, 0, 0, 0, 0),
(12, 42, 39, 0, 0, 0, 0, 0),
(13, 42, 37, 0, 0, 0, 0, 0),
(14, 42, 4, 0, 0, 0, 0, 0),
(15, 42, 3, 0, 0, 0, 0, 0),
(16, 42, 1, 0, 0, 0, 1, 0),
(17, 1, 45, 1, 1, 1, 1, 0),
(18, 39, 46, 0, 0, 0, 1, 0),
(19, 39, 45, 0, 0, 0, 0, 0),
(20, 39, 44, 1, 0, 0, 0, 0),
(21, 39, 43, 0, 0, 0, 0, 0),
(22, 39, 42, 0, 1, 0, 0, 0),
(23, 39, 39, 0, 0, 0, 0, 0),
(24, 39, 37, 0, 0, 1, 0, 0),
(25, 39, 4, 0, 0, 0, 1, 0),
(26, 39, 3, 1, 0, 0, 0, 0),
(27, 39, 1, 1, 0, 0, 1, 0),
(28, 1, 46, 0, 0, 0, 1, 0),
(29, 42, 46, 0, 0, 0, 0, 0),
(30, 42, 45, 0, 0, 0, 0, 0),
(31, 43, 48, 1, 0, 0, 0, 0),
(32, 43, 47, 0, 0, 0, 0, 0),
(33, 43, 46, 0, 0, 0, 1, 0),
(34, 43, 45, 0, 0, 0, 0, 0),
(35, 43, 44, 1, 1, 1, 0, 0),
(36, 43, 43, 0, 0, 0, 0, 0),
(37, 43, 42, 0, 0, 0, 1, 0),
(38, 43, 37, 1, 0, 0, 0, 0),
(39, 43, 4, 0, 0, 0, 0, 0),
(40, 43, 3, 0, 1, 0, 1, 0),
(41, 43, 1, 0, 0, 0, 1, 0),
(42, 1, 48, 1, 0, 0, 0, 0),
(43, 1, 47, 0, 0, 0, 0, 0),
(44, 35, 48, 1, 0, 0, 0, 0),
(45, 35, 47, 0, 0, 0, 0, 0),
(46, 35, 46, 0, 0, 0, 0, 0),
(47, 35, 45, 0, 0, 0, 0, 0),
(48, 35, 44, 0, 0, 0, 1, 0),
(49, 35, 43, 0, 0, 0, 0, 0),
(50, 35, 42, 0, 0, 0, 0, 0),
(51, 35, 37, 0, 0, 0, 0, 0),
(52, 35, 3, 0, 0, 0, 0, 0),
(53, 35, 1, 0, 0, 0, 1, 0),
(54, 5, 48, 1, 0, 0, 0, 0),
(55, 5, 47, 0, 0, 0, 1, 0),
(56, 5, 46, 0, 0, 0, 0, 0),
(57, 5, 45, 0, 0, 0, 0, 0),
(58, 5, 44, 0, 0, 0, 0, 0),
(59, 5, 43, 0, 0, 0, 0, 0),
(60, 5, 42, 0, 0, 0, 0, 0),
(61, 5, 37, 0, 0, 0, 0, 0),
(62, 5, 3, 0, 0, 0, 0, 0),
(63, 5, 1, 0, 0, 0, 1, 0),
(64, 1, 50, 1, 1, 1, 1, 0),
(65, 1, 49, 1, 1, 1, 1, 0),
(66, 1, 51, 0, 0, 0, 0, 0),
(67, 5, 51, 0, 0, 0, 1, 0),
(68, 5, 50, 0, 0, 0, 0, 0),
(69, 5, 49, 0, 0, 0, 0, 0),
(70, 30, 51, 0, 0, 0, 0, 0),
(71, 30, 50, 0, 0, 0, 0, 0),
(72, 30, 49, 0, 0, 0, 0, 0),
(73, 30, 48, 0, 0, 0, 0, 0),
(74, 30, 47, 0, 0, 0, 0, 0),
(75, 30, 46, 0, 0, 0, 0, 0),
(76, 30, 45, 0, 0, 0, 0, 0),
(77, 30, 44, 0, 0, 0, 0, 0),
(78, 30, 43, 0, 0, 0, 0, 0),
(79, 30, 42, 0, 0, 0, 0, 0),
(80, 30, 37, 1, 1, 1, 1, 0),
(81, 30, 3, 0, 0, 0, 0, 0),
(82, 30, 1, 0, 0, 0, 0, 0),
(83, 37, 51, 0, 0, 0, 0, 0),
(84, 37, 50, 1, 1, 1, 1, 0),
(85, 37, 49, 1, 1, 1, 1, 0),
(86, 37, 48, 0, 0, 0, 0, 0),
(87, 37, 47, 0, 0, 0, 0, 0),
(88, 37, 46, 1, 1, 1, 1, 0),
(89, 37, 45, 0, 0, 0, 0, 0),
(90, 37, 44, 0, 0, 0, 0, 0),
(91, 37, 43, 0, 0, 0, 0, 0),
(92, 37, 42, 0, 0, 0, 0, 0),
(93, 37, 37, 0, 0, 0, 0, 0),
(94, 37, 3, 0, 0, 0, 0, 0),
(95, 37, 1, 0, 0, 0, 0, 0),
(96, 5, 52, 1, 0, 0, 1, 0),
(97, 1, 52, 1, 1, 1, 1, 1),
(98, 38, 53, 0, 0, 0, 1, 0),
(99, 38, 52, 0, 0, 0, 0, 0),
(100, 38, 51, 0, 0, 0, 0, 0),
(101, 38, 50, 0, 0, 0, 0, 0),
(102, 38, 49, 0, 0, 0, 0, 0),
(103, 38, 48, 1, 0, 0, 0, 0),
(104, 38, 47, 0, 0, 0, 0, 0),
(105, 38, 46, 0, 0, 0, 0, 0),
(106, 38, 45, 0, 0, 0, 0, 0),
(107, 38, 44, 0, 0, 0, 0, 0),
(108, 38, 43, 0, 0, 0, 0, 0),
(109, 38, 42, 0, 0, 0, 0, 0),
(110, 38, 37, 0, 0, 0, 0, 0),
(111, 38, 3, 0, 0, 0, 0, 0),
(112, 38, 1, 0, 0, 0, 1, 0),
(113, 1, 57, 1, 1, 1, 1, 0),
(114, 1, 56, 1, 1, 1, 1, 0),
(115, 1, 55, 1, 1, 1, 1, 0),
(116, 1, 54, 1, 1, 1, 1, 0),
(117, 1, 53, 0, 0, 0, 1, 0),
(118, 42, 57, 1, 1, 1, 1, 0),
(119, 42, 56, 1, 1, 1, 1, 0),
(120, 42, 55, 0, 0, 0, 1, 0),
(121, 42, 54, 0, 0, 0, 1, 0),
(122, 42, 53, 0, 0, 0, 1, 0),
(123, 42, 52, 0, 0, 0, 0, 0),
(124, 42, 51, 0, 0, 0, 0, 0),
(125, 42, 50, 0, 0, 0, 0, 0),
(126, 42, 49, 0, 0, 0, 0, 0),
(127, 42, 48, 0, 0, 0, 0, 0),
(128, 42, 47, 0, 0, 0, 0, 0),
(129, 1, 58, 0, 0, 0, 1, 0),
(130, 42, 58, 0, 0, 0, 1, 0),
(131, 1, 59, 1, 1, 1, 1, 0),
(132, 38, 60, 0, 0, 0, 1, 0),
(133, 38, 59, 0, 0, 0, 0, 0),
(134, 38, 58, 0, 0, 0, 0, 0),
(135, 38, 57, 0, 0, 0, 0, 0),
(136, 38, 56, 0, 0, 0, 0, 0),
(137, 38, 55, 0, 0, 0, 0, 0),
(138, 38, 54, 0, 0, 0, 0, 0),
(139, 1, 61, 0, 0, 0, 1, 0),
(140, 1, 60, 0, 0, 0, 1, 0),
(141, 1, 62, 0, 0, 0, 1, 0),
(142, 34, 64, 0, 0, 0, 1, 0),
(143, 34, 63, 0, 0, 0, 1, 0),
(144, 34, 62, 0, 0, 0, 0, 0),
(145, 34, 61, 0, 0, 0, 1, 0),
(146, 34, 60, 0, 0, 0, 1, 0),
(147, 34, 59, 1, 1, 1, 1, 0),
(148, 34, 58, 0, 0, 0, 1, 0),
(149, 34, 57, 1, 1, 1, 1, 0),
(150, 34, 56, 1, 1, 1, 1, 0),
(151, 34, 55, 1, 1, 1, 1, 0),
(152, 34, 54, 1, 1, 1, 1, 0),
(153, 34, 53, 0, 0, 0, 1, 0),
(154, 34, 52, 1, 1, 1, 1, 0),
(155, 34, 51, 0, 0, 0, 1, 0),
(156, 34, 50, 1, 1, 1, 1, 0),
(157, 34, 49, 1, 1, 1, 1, 0),
(158, 34, 48, 1, 0, 0, 0, 0),
(159, 34, 47, 0, 0, 0, 1, 0),
(160, 34, 46, 0, 0, 0, 1, 0),
(161, 34, 45, 1, 1, 1, 1, 0),
(162, 34, 44, 1, 1, 1, 1, 0),
(163, 34, 43, 1, 1, 0, 1, 0),
(164, 34, 42, 1, 1, 1, 1, 0),
(165, 34, 37, 1, 1, 1, 1, 0),
(166, 34, 3, 1, 1, 1, 1, 0),
(167, 34, 1, 0, 0, 0, 1, 0),
(168, 1, 64, 0, 1, 0, 1, 1),
(169, 1, 63, 0, 0, 0, 1, 0),
(170, 1, 66, 1, 0, 1, 1, 1),
(171, 1, 65, 1, 0, 1, 1, 1),
(172, 1, 67, 0, 0, 0, 1, 0),
(173, 2, 67, 0, 0, 0, 0, 0),
(174, 2, 66, 1, 0, 1, 1, 1),
(175, 2, 65, 1, 0, 1, 1, 0),
(176, 2, 64, 0, 0, 0, 1, 0),
(177, 2, 62, 0, 0, 0, 0, 0),
(178, 2, 61, 0, 0, 0, 1, 0),
(179, 2, 60, 0, 0, 0, 0, 0),
(180, 2, 59, 0, 0, 0, 0, 0),
(181, 2, 58, 0, 0, 0, 0, 0),
(182, 2, 57, 0, 0, 0, 0, 0),
(183, 2, 56, 0, 0, 0, 0, 0),
(184, 2, 55, 0, 0, 0, 0, 0),
(185, 2, 54, 0, 0, 0, 0, 0),
(186, 2, 53, 0, 0, 0, 0, 0),
(187, 2, 52, 0, 0, 0, 1, 0),
(188, 2, 51, 0, 0, 0, 0, 0),
(189, 2, 50, 0, 0, 0, 0, 0),
(190, 2, 49, 0, 0, 0, 0, 0),
(191, 2, 48, 0, 0, 0, 0, 0),
(192, 2, 47, 0, 0, 0, 0, 0),
(193, 2, 46, 0, 0, 0, 0, 0),
(194, 2, 45, 0, 0, 0, 0, 0),
(195, 2, 44, 0, 0, 0, 0, 0),
(196, 2, 43, 0, 0, 0, 0, 0),
(197, 2, 42, 0, 0, 0, 0, 0),
(198, 2, 37, 0, 0, 0, 0, 0),
(199, 2, 3, 0, 0, 0, 0, 0),
(200, 2, 1, 0, 0, 0, 1, 0);

-- --------------------------------------------------------

--
-- Table structure for table `product`
--

DROP TABLE IF EXISTS `product`;
CREATE TABLE IF NOT EXISTS `product` (
  `product_id` int NOT NULL AUTO_INCREMENT,
  `parent_id` int NOT NULL DEFAULT '0',
  `category_id` int NOT NULL,
  `subcategory_id` int DEFAULT NULL,
  `store_id` int NOT NULL COMMENT 'If added by the admin store id will be 0 otherwise logged store id',
  `product_name` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image1` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image2` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image3` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `price` int NOT NULL COMMENT ' price (LC)',
  `wholesale_price` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `retail_price` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `franchise_price` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `export_price` int NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `weight` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `kg_g` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_active` int NOT NULL,
  `is_home` int DEFAULT NULL,
  `is_bestseller` int DEFAULT NULL,
  `is_seasonaloffer` int DEFAULT NULL,
  `is_new` int NOT NULL DEFAULT '0' COMMENT ' new image uploaded from erp application',
  `out_of_stock` int NOT NULL,
  `seasonal_percentage` int NOT NULL,
  `erp_product_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`product_id`)
) ENGINE=MyISAM AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `product`
--

INSERT INTO `product` (`product_id`, `parent_id`, `category_id`, `subcategory_id`, `store_id`, `product_name`, `image`, `image1`, `image2`, `image3`, `price`, `wholesale_price`, `retail_price`, `franchise_price`, `export_price`, `description`, `weight`, `kg_g`, `is_active`, `is_home`, `is_bestseller`, `is_seasonaloffer`, `is_new`, `out_of_stock`, `seasonal_percentage`, `erp_product_name`) VALUES
(2, 0, 10, 7, 1, 'Aviyal mix', 'Aviyal-Mix.png', NULL, NULL, NULL, 120, '', '', NULL, 0, '<p><span style=\"margin: 0px; padding: 0px; color: rgb(0, 0, 0); font-family: &quot;Open Sans&quot;, Arial, sans-serif; font-size: 14px; text-align: justify;\">Lorem Ipsum</span><span style=\"color: rgb(0, 0, 0); font-family: &quot;Open Sans&quot;, Arial, sans-serif; font-size: 14px; text-align: justify;\">&nbsp;is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book</span></p>', NULL, '', 1, NULL, NULL, NULL, 0, 0, 0, ''),
(3, 0, 10, 7, 1, 'Sambar mix', 'Sambar-Mix.png', NULL, NULL, NULL, 125, '', '', NULL, 0, '<p>Sambar mix</p>', NULL, '', 1, NULL, NULL, NULL, 0, 0, 0, ''),
(4, 0, 10, 8, 1, 'Baby okra', 'Baby-Okra.png', NULL, NULL, NULL, 130, '', '', NULL, 0, '<p>Baby okra</p>', NULL, '', 1, NULL, NULL, NULL, 0, 0, 0, ''),
(5, 0, 8, 12, 1, 'Banana Chips', 'bannana.png', NULL, NULL, NULL, 140, '', '', NULL, 0, '<p>Banana</p>', NULL, '', 1, NULL, NULL, NULL, 0, 0, 0, ''),
(6, 0, 17, 17, 1, 'Good day cashew', 'top_in_town_(1).png', NULL, NULL, NULL, 60, '', '', NULL, 0, '<p>test test</p>', NULL, '', 1, NULL, NULL, NULL, 0, 0, 0, ''),
(7, 0, 18, 18, 1, 'test name', 'lentils_and_pulses.jpg', NULL, NULL, NULL, 290, '', '', NULL, 0, '<p>fsdfdfsdf</p>', NULL, '', 1, NULL, NULL, NULL, 0, 0, 0, '');

-- --------------------------------------------------------

--
-- Table structure for table `products_addons`
--

DROP TABLE IF EXISTS `products_addons`;
CREATE TABLE IF NOT EXISTS `products_addons` (
  `addon_id` int NOT NULL AUTO_INCREMENT,
  `store_id` int NOT NULL,
  `store_product_id` int NOT NULL,
  `addon_item_id` int NOT NULL,
  `price` double NOT NULL DEFAULT '0',
  `tax_id` double NOT NULL DEFAULT '0',
  `tax_amount` double NOT NULL DEFAULT '0',
  `total_amount` double NOT NULL DEFAULT '0',
  `is_active` int NOT NULL,
  `date_created` datetime NOT NULL,
  `created_by` int NOT NULL,
  `date_modified` datetime NOT NULL,
  `modified_by` int NOT NULL,
  PRIMARY KEY (`addon_id`)
) ENGINE=MyISAM AUTO_INCREMENT=87 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products_addons`
--

INSERT INTO `products_addons` (`addon_id`, `store_id`, `store_product_id`, `addon_item_id`, `price`, `tax_id`, `tax_amount`, `total_amount`, `is_active`, `date_created`, `created_by`, `date_modified`, `modified_by`) VALUES
(78, 41, 68, 50, 270, 5, 13.5, 283.5, 0, '2025-02-05 17:39:05', 0, '2025-02-05 17:39:05', 0),
(77, 41, 68, 49, 380, 5, 19, 399, 1, '2025-02-05 17:38:51', 0, '2025-02-05 17:38:51', 0),
(76, 41, 67, 50, 270, 5, 13.5, 283.5, 1, '2025-02-05 15:14:50', 0, '2025-02-05 15:14:50', 0),
(75, 41, 67, 49, 380, 5, 19, 399, 1, '2025-02-05 15:13:44', 0, '2025-02-05 15:13:44', 0),
(74, 41, 57, 47, 350, 5, 17.5, 367.5, 1, '2025-02-05 14:33:40', 0, '2025-02-05 14:33:40', 0),
(73, 41, 57, 49, 380, 5, 19, 399, 1, '2025-02-05 14:33:34', 0, '2025-02-05 14:33:34', 0),
(72, 41, 59, 50, 270, 5, 13.5, 283.5, 1, '2025-02-04 17:24:59', 0, '2025-02-04 17:24:59', 0),
(71, 41, 59, 49, 380, 5, 19, 399, 1, '2025-02-04 17:24:55', 0, '2025-02-04 17:24:55', 0),
(70, 41, 54, 50, 270, 5, 13.5, 283.5, 1, '2025-02-04 17:07:32', 0, '2025-02-04 17:07:32', 0),
(69, 41, 54, 49, 380, 5, 19, 399, 1, '2025-02-04 17:07:26', 0, '2025-02-04 17:07:26', 0),
(68, 41, 55, 50, 270, 5, 13.5, 283.5, 1, '2025-02-04 17:06:53', 0, '2025-02-04 17:06:53', 0),
(67, 41, 55, 49, 380, 5, 19, 399, 1, '2025-02-04 17:06:46', 0, '2025-02-04 17:06:46', 0),
(64, 41, 58, 49, 380, 5, 19, 399, 1, '2025-02-04 16:23:54', 0, '2025-02-04 16:23:54', 0),
(65, 41, 58, 50, 270, 5, 13.5, 283.5, 1, '2025-02-04 16:23:59', 0, '2025-02-04 16:23:59', 0),
(66, 41, 58, 46, 290, 5, 14.5, 304.5, 1, '2025-02-04 16:24:04', 0, '2025-02-04 16:24:04', 0),
(79, 41, 75, 49, 380, 5, 19, 399, 1, '2025-03-20 17:19:15', 0, '2025-03-20 17:19:15', 0),
(80, 64, 5, 7, 150, 5, 7.5, 157.5, 1, '2025-04-28 15:51:01', 0, '2025-04-28 15:51:01', 0),
(81, 64, 1, 5, 0, 5, 0, 0, 1, '2025-04-29 12:06:48', 0, '2025-04-29 12:06:48', 0),
(82, 64, 9, 9, 0, 5, 0, 0, 0, '2025-04-29 15:10:56', 0, '2025-04-29 15:10:56', 0),
(83, 64, 12, 15, 150, 5, 7.5, 157.5, 1, '2025-04-29 16:04:28', 0, '2025-04-29 16:04:28', 0),
(84, 64, 20, 31, 0, 5, 0, 0, 0, '2025-04-30 16:41:53', 0, '2025-04-30 16:41:53', 0),
(85, 64, 26, 31, 0, 5, 0, 0, 0, '2025-04-30 16:44:22', 0, '2025-04-30 16:44:22', 0),
(86, 64, 20, 33, 0, 5, 0, 0, 1, '2025-04-30 16:46:53', 0, '2025-04-30 16:46:53', 0);

-- --------------------------------------------------------

--
-- Table structure for table `product_translations`
--

DROP TABLE IF EXISTS `product_translations`;
CREATE TABLE IF NOT EXISTS `product_translations` (
  `id` int NOT NULL AUTO_INCREMENT,
  `product_id` int DEFAULT NULL,
  `language` varchar(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`id`),
  KEY `product_id` (`product_id`)
) ENGINE=MyISAM AUTO_INCREMENT=55 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `product_translations`
--

INSERT INTO `product_translations` (`id`, `product_id`, `language`, `title`, `description`) VALUES
(7, 3, 'ma', 'പൊറോട്ട', 'മൈദാ മാവും മുട്ട, ഡാൽഡാ (അല്ലെങ്കിൽ എണ്ണ), യീസ്റ്റ് (പുളിപ്പിക്കുന്നതിന്) എന്നിവയും ചേർത്തുണ്ടാക്കുന്ന ആഹാരമാണ് കേരള പൊറോട്ട (പറോട്ട). മാവ് അല്പം പതഞ്ഞതിനുശേഷം കുഴച്ചു പരത്തി വായുവിൽ വീശി എണ്ണ പുരട്ടിയ ഒരു മേശയിൽ അടിച്ച് രണ്ടാക്കി കീറി ...\r\n'),
(3, 2, 'ma', 'ബിരിയാണി', 'അരി കൊണ്ടുണ്ടാക്കുന്ന ഒരു ഭക്ഷണവിഭവമാണ് ബിരിയാണി. അരി, സുഗന്ധവ്യഞ്ജനങ്ങൾ, ഇറച്ചി, പച്ചക്കറികൾ, തൈര് എന്നിവയുടെ'),
(4, 2, 'en', 'Biriyani', 'The term biryani comes from the Farsi phrase birinj biriyan, “fried rice.” Rice is fried'),
(5, 2, 'hi', 'बिरयानी', 'भारतीय उपमहाद्वीप का एक लोकप्रिय व्यंजन है. यह चावल, मसाले, मांस या सब्ज़ियों से मिलकर बना होता है. बिरयानी के बारे में कुछ खास बातेंः'),
(6, 2, 'ar', 'boha', 'The Arabic name for biryani is boha. Biryani is a South Asian dish of meat, fish, eggs, or veg'),
(8, 3, 'en', 'Porotta', 'A layered flatbread from southern India, made with ghee or oil and usually maida or white flour'),
(9, 3, 'hi', 'पराठा', 'परांठा भारतीय रोटी का विशिष्ट रूप है। प्रतिदिन के उत्तरी भारतीय उपमहाद्वीपीय कलेवे में सबसे लोकप्रिय पदार्थ यदि कोई है तो वह परांठा ही ..'),
(10, 3, 'ar', 'باراثا', '-أنظروا إلى هذا ، فطائر بالبطاطا معجون الباذنجان ، حلوى'),
(11, 4, 'ma', NULL, NULL),
(12, 4, 'en', NULL, NULL),
(13, 4, 'hi', NULL, NULL),
(14, 4, 'ar', NULL, NULL),
(15, 5, 'ma', NULL, NULL),
(16, 5, 'en', NULL, NULL),
(17, 5, 'hi', NULL, NULL),
(18, 5, 'ar', NULL, NULL),
(19, 6, 'ma', NULL, NULL),
(20, 6, 'en', NULL, NULL),
(21, 6, 'hi', NULL, NULL),
(22, 6, 'ar', NULL, NULL),
(23, 7, 'ma', NULL, NULL),
(24, 7, 'en', NULL, NULL),
(25, 7, 'hi', NULL, NULL),
(26, 7, 'ar', NULL, NULL),
(27, 8, 'ma', NULL, NULL),
(28, 8, 'en', NULL, NULL),
(29, 8, 'hi', NULL, NULL),
(30, 8, 'ar', NULL, NULL),
(31, 9, 'ma', NULL, NULL),
(32, 9, 'en', NULL, NULL),
(33, 9, 'hi', NULL, NULL),
(34, 9, 'ar', NULL, NULL),
(35, 10, 'ma', NULL, NULL),
(36, 10, 'en', NULL, NULL),
(37, 10, 'hi', NULL, NULL),
(38, 10, 'ar', NULL, NULL),
(39, 11, 'ma', NULL, NULL),
(40, 11, 'en', NULL, NULL),
(41, 11, 'hi', NULL, NULL),
(42, 11, 'ar', NULL, NULL),
(43, 12, 'ma', NULL, NULL),
(44, 12, 'en', NULL, NULL),
(45, 12, 'hi', NULL, NULL),
(46, 12, 'ar', NULL, NULL),
(47, 13, 'ma', NULL, NULL),
(48, 13, 'en', NULL, NULL),
(49, 13, 'hi', NULL, NULL),
(50, 13, 'ar', NULL, NULL),
(51, 14, 'ma', NULL, NULL),
(52, 14, 'en', NULL, NULL),
(53, 14, 'hi', NULL, NULL),
(54, 14, 'ar', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `qrcode_item_assign`
--

DROP TABLE IF EXISTS `qrcode_item_assign`;
CREATE TABLE IF NOT EXISTS `qrcode_item_assign` (
  `id` int NOT NULL AUTO_INCREMENT,
  `store_id` int NOT NULL,
  `store_product_id` int NOT NULL,
  `qr_code_id` int NOT NULL,
  `remarks` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `date_created` datetime NOT NULL,
  `created_by` int NOT NULL,
  `date_modify` datetime NOT NULL,
  `modified_by` int NOT NULL,
  `is_active` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `role`
--

DROP TABLE IF EXISTS `role`;
CREATE TABLE IF NOT EXISTS `role` (
  `roleid` int NOT NULL AUTO_INCREMENT,
  `rolename` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `roleDesc` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_active` int NOT NULL DEFAULT '1',
  PRIMARY KEY (`roleid`)
) ENGINE=InnoDB AUTO_INCREMENT=53 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `role`
--

INSERT INTO `role` (`roleid`, `rolename`, `roleDesc`, `is_active`) VALUES
(1, 'Managing Director', 'Managing Director', 1),
(3, 'Operations Manager', '', 1),
(4, 'Operation Supervisor', 'Operation Supervisor', 0),
(5, 'Co ordinator', 'Co ordinator', 1),
(6, 'Technician', '', 1),
(28, 'Super admin', 'Super admin have all permissions', 1),
(30, 'Operations Manager', 'Operations Manager', 0),
(31, 'Driver', 'Driver', 1),
(34, 'Admin', 'Admin', 1),
(35, 'Technical Manager', 'Technical Manager', 1),
(36, 'Finance', 'Finance', 0),
(37, 'Vehicle Co Ordinator', 'Vehicle Co Ordinator', 1),
(39, 'RSO', 'RSO', 1),
(40, 'Store Management', 'Store Management', 1),
(41, 'Office Assistant', 'Office Assistant', 0),
(42, 'IT Department', 'IT Department', 1),
(50, 'test', 'test desc', 0),
(51, 'tester', 'test descer', 0),
(52, 'test', 'fgdgd', 0);

-- --------------------------------------------------------

--
-- Table structure for table `shipping_charges`
--

DROP TABLE IF EXISTS `shipping_charges`;
CREATE TABLE IF NOT EXISTS `shipping_charges` (
  `id` int NOT NULL AUTO_INCREMENT,
  `country` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `state` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `shipping_charge` double NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `shipping_charges`
--

INSERT INTO `shipping_charges` (`id`, `country`, `state`, `shipping_charge`) VALUES
(1, 'India', 'Kerala', 100),
(2, 'India', 'TamilNadu', 80);

-- --------------------------------------------------------

--
-- Table structure for table `slider`
--

DROP TABLE IF EXISTS `slider`;
CREATE TABLE IF NOT EXISTS `slider` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `image` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `slider`
--

INSERT INTO `slider` (`id`, `title`, `description`, `image`) VALUES
(5, 'Daily Delight', 'Daily Delight', 'daily_delight.png'),
(6, 'India Gate', 'India Gate', 'india_gate.png'),
(7, 'Mayil', 'Mayil', 'mayil.png'),
(8, 'Kitchen Express', 'Kitchen Express', 'kitchen_express.png'),
(9, 'Delicious Delight', 'Delicious Delight', 'Delicious_delight.png'),
(11, 'Grandmas', 'Grandmas', 'grandmas.png'),
(12, 'Periyar', 'Periyar', 'periyar.png'),
(13, 'SeaFood Delight', 'SeaFood Delight', 'Seafood-Delight-Logo.png');

-- --------------------------------------------------------

--
-- Table structure for table `states`
--

DROP TABLE IF EXISTS `states`;
CREATE TABLE IF NOT EXISTS `states` (
  `id` int NOT NULL AUTO_INCREMENT,
  `country_id` int NOT NULL,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  KEY `country_id` (`country_id`)
) ENGINE=MyISAM AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `states`
--

INSERT INTO `states` (`id`, `country_id`, `name`) VALUES
(1, 1, 'Kerala'),
(2, 1, 'Tamilnadu'),
(3, 2, 'Victoria'),
(4, 2, 'Tasmania'),
(5, 3, 'Bali'),
(6, 3, 'Banten');

-- --------------------------------------------------------

--
-- Table structure for table `stock`
--

DROP TABLE IF EXISTS `stock`;
CREATE TABLE IF NOT EXISTS `stock` (
  `id` int NOT NULL AUTO_INCREMENT,
  `consumable_id` int NOT NULL,
  `qty` int NOT NULL,
  `stock_add_date` date NOT NULL,
  `is_active` int NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `stock`
--

INSERT INTO `stock` (`id`, `consumable_id`, `qty`, `stock_add_date`, `is_active`) VALUES
(2, 1, 8, '2023-05-03', 1),
(3, 2, 10, '2023-05-03', 1),
(4, 1, 10, '2023-05-03', 1),
(5, 2, 10, '2023-05-11', 1),
(9, 9, 4, '2023-05-19', 0),
(10, 8, 2, '2023-05-18', 1),
(11, 3, 4, '2023-05-10', 0),
(12, 6, 2, '2023-05-19', 1),
(13, 6, 6, '2023-05-15', 1),
(14, 15, 7, '2023-05-06', 1);

-- --------------------------------------------------------

--
-- Table structure for table `store`
--

DROP TABLE IF EXISTS `store`;
CREATE TABLE IF NOT EXISTS `store` (
  `store_id` int NOT NULL AUTO_INCREMENT,
  `store_disp_name` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'display name',
  `store_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `store_desc` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `store_email` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `store_phone` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `store_address` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `store_opening_time` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `store_closing_time` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `store_country` int NOT NULL,
  `gst_or_tax` int NOT NULL COMMENT 'GST OR TAX',
  `store_logo_image` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_active` int NOT NULL,
  PRIMARY KEY (`store_id`)
) ENGINE=MyISAM AUTO_INCREMENT=66 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `store`
--

INSERT INTO `store` (`store_id`, `store_disp_name`, `store_name`, `store_desc`, `store_email`, `store_phone`, `store_address`, `store_opening_time`, `store_closing_time`, `store_country`, `gst_or_tax`, `store_logo_image`, `is_active`) VALUES
(1, 'Top in Town', 'vishnu', 'Ireland', 'topintown@gmail.com', '1234567890', 'Unit 6 Fonthill Business ParkThe Courtyard, Fonthill Rd,Dublin 22, D22 F2PO, Ireland', '12:00', '21:00', 27, 19, '1756442849_1.png', 1);

-- --------------------------------------------------------

--
-- Table structure for table `store_recipe`
--

DROP TABLE IF EXISTS `store_recipe`;
CREATE TABLE IF NOT EXISTS `store_recipe` (
  `store_recipe_id` int NOT NULL AUTO_INCREMENT,
  `store_id` int NOT NULL,
  `store_product_id` int NOT NULL,
  `recipe_id` int NOT NULL,
  `is_active` int NOT NULL,
  PRIMARY KEY (`store_recipe_id`)
) ENGINE=MyISAM AUTO_INCREMENT=55 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `store_recipe`
--

INSERT INTO `store_recipe` (`store_recipe_id`, `store_id`, `store_product_id`, `recipe_id`, `is_active`) VALUES
(1, 28, 8, 2, 1),
(2, 28, 8, 1, 1),
(3, 29, 22, 2, 1),
(4, 29, 22, 1, 1),
(5, 29, 24, 2, 1),
(6, 29, 24, 1, 1),
(7, 28, 20, 2, 1),
(8, 28, 20, 1, 1),
(36, 41, 24, 1, 1),
(35, 41, 24, 2, 1),
(34, 41, 24, 4, 1),
(12, 41, 46, 4, 1),
(13, 46, 142, 5, 1),
(14, 46, 142, 4, 1),
(15, 46, 142, 2, 1),
(16, 46, 142, 1, 1),
(17, 46, 143, 2, 1),
(18, 46, 143, 1, 1),
(19, 46, 144, 4, 1),
(20, 46, 144, 1, 1),
(21, 2, 159, 5, 1),
(22, 2, 159, 4, 1),
(23, 41, 32, 4, 1),
(24, 41, 32, 2, 1),
(25, 41, 41, 2, 1),
(26, 41, 41, 1, 1),
(27, 41, 6, 2, 1),
(28, 41, 6, 1, 1),
(29, 41, 3, 4, 1),
(30, 41, 3, 2, 1),
(31, 41, 3, 1, 1),
(32, 41, 23, 4, 1),
(33, 41, 23, 2, 1),
(37, 41, 58, 4, 1),
(38, 41, 58, 2, 1),
(39, 41, 58, 1, 1),
(40, 41, 59, 4, 1),
(41, 41, 59, 2, 1),
(42, 41, 59, 1, 1),
(43, 41, 57, 2, 1),
(44, 41, 57, 1, 1),
(45, 41, 54, 4, 1),
(46, 41, 54, 2, 1),
(47, 41, 54, 1, 1),
(48, 41, 55, 4, 1),
(49, 41, 55, 2, 1),
(50, 41, 55, 1, 1),
(51, 41, 68, 4, 1),
(52, 41, 68, 2, 1),
(53, 41, 68, 1, 1),
(54, 41, 75, 2, 1);

-- --------------------------------------------------------

--
-- Table structure for table `store_stock`
--

DROP TABLE IF EXISTS `store_stock`;
CREATE TABLE IF NOT EXISTS `store_stock` (
  `id` int NOT NULL AUTO_INCREMENT,
  `product_id` int NOT NULL,
  `tr_date` date NOT NULL,
  `order_id` int NOT NULL,
  `ttype` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT ' where Sk = add product\r\nSL = Sale product',
  `pu_qty` int NOT NULL,
  `sl_qty` int NOT NULL,
  `created_by` int NOT NULL,
  `created_date` datetime NOT NULL,
  `modified_by` int NOT NULL,
  `modified_date` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `store_stock`
--

INSERT INTO `store_stock` (`id`, `product_id`, `tr_date`, `order_id`, `ttype`, `pu_qty`, `sl_qty`, `created_by`, `created_date`, `modified_by`, `modified_date`) VALUES
(1, 2, '2025-09-08', 0, 'SK', 10, 0, 176, '2025-09-08 12:44:23', 176, '2025-09-08 12:44:23'),
(2, 2, '2025-09-08', 0, 'SK', 2, 0, 176, '2025-09-08 12:58:21', 176, '2025-09-08 12:58:21'),
(3, 2, '2025-09-08', 0, 'SL', 0, 6, 0, '2025-09-08 17:22:12', 0, '2025-09-08 17:22:12'),
(4, 2, '2025-09-08', 0, 'SL', 0, 2, 0, '2025-09-08 17:32:26', 0, '2025-09-08 17:32:26'),
(5, 2, '2025-09-09', 0, 'SL', 0, 2, 0, '2025-09-09 11:10:49', 0, '2025-09-09 11:10:49'),
(6, 3, '2025-09-09', 0, 'SK', 10, 0, 176, '2025-09-09 11:18:16', 176, '2025-09-09 11:18:16'),
(7, 3, '2025-09-09', 0, 'SL', 0, 4, 0, '2025-09-09 11:19:10', 0, '2025-09-09 11:19:10'),
(8, 2, '2025-09-09', 0, 'SL', 0, 2, 0, '2025-09-09 11:19:10', 0, '2025-09-09 11:19:10'),
(9, 2, '2025-09-09', 0, 'SK', 10, 0, 176, '2025-09-09 12:02:32', 176, '2025-09-09 12:02:32'),
(10, 3, '2025-09-09', 0, 'SK', 4, 0, 176, '2025-09-09 12:02:38', 176, '2025-09-09 12:02:38'),
(11, 4, '2025-09-09', 0, 'SK', 10, 0, 176, '2025-09-09 12:02:47', 176, '2025-09-09 12:02:47'),
(12, 5, '2025-09-09', 0, 'SK', 10, 0, 176, '2025-09-09 12:02:53', 176, '2025-09-09 12:02:53'),
(13, 3, '2025-09-09', 0, 'SL', 0, 2, 0, '2025-09-09 12:05:05', 0, '2025-09-09 12:05:05'),
(14, 2, '2025-09-09', 0, 'SL', 0, 2, 0, '2025-09-09 12:05:05', 0, '2025-09-09 12:05:05'),
(15, 4, '2025-09-09', 0, 'SL', 0, 2, 0, '2025-09-09 12:05:05', 0, '2025-09-09 12:05:05'),
(16, 5, '2025-09-09', 0, 'SL', 0, 2, 0, '2025-09-09 12:05:05', 0, '2025-09-09 12:05:05'),
(17, 6, '2025-09-09', 0, 'SK', 0, 0, 176, '2025-09-09 15:22:21', 176, '2025-09-09 15:22:21'),
(18, 6, '2025-09-09', 0, 'SK', 0, 0, 176, '2025-09-09 15:22:34', 176, '2025-09-09 15:22:34'),
(19, 6, '2025-09-09', 0, 'SK', 5, 0, 176, '2025-09-09 15:23:29', 176, '2025-09-09 15:23:29'),
(20, 6, '2025-09-09', 0, 'SL', 0, 2, 0, '2025-09-09 15:29:08', 0, '2025-09-09 15:29:08'),
(21, 2, '2025-09-09', 0, 'SL', 0, 2, 0, '2025-09-09 15:29:08', 0, '2025-09-09 15:29:08'),
(22, 4, '2025-09-09', 0, 'SL', 0, 2, 0, '2025-09-09 15:38:35', 0, '2025-09-09 15:38:35'),
(23, 5, '2025-09-09', 0, 'SK', 2, 0, 176, '2025-09-09 15:43:49', 176, '2025-09-09 15:43:49'),
(24, 7, '2025-09-10', 0, 'SK', 10, 0, 176, '2025-09-10 10:05:59', 176, '2025-09-10 10:05:59'),
(25, 7, '2025-09-10', 0, 'SK', 0, 0, 176, '2025-09-10 10:06:35', 176, '2025-09-10 10:06:35'),
(26, 7, '2025-09-10', 0, 'SL', 0, 3, 0, '2025-09-10 10:12:25', 0, '2025-09-10 10:12:25'),
(27, 2, '2025-09-10', 0, 'SL', 0, 2, 0, '2025-09-10 10:12:25', 0, '2025-09-10 10:12:25'),
(28, 2, '2025-09-10', 0, 'SK', 0, 0, 176, '2025-09-10 10:48:44', 176, '2025-09-10 10:48:44'),
(29, 2, '2025-09-10', 0, 'SL', 0, 2, 0, '2025-09-10 10:55:50', 0, '2025-09-10 10:55:50'),
(30, 3, '2025-09-10', 0, 'SL', 0, 4, 0, '2025-09-10 10:55:50', 0, '2025-09-10 10:55:50'),
(31, 2, '2025-09-10', 0, 'SL', 0, 1, 0, '2025-09-10 11:01:42', 0, '2025-09-10 11:01:42');

-- --------------------------------------------------------

--
-- Table structure for table `store_stock_history`
--

DROP TABLE IF EXISTS `store_stock_history`;
CREATE TABLE IF NOT EXISTS `store_stock_history` (
  `id` int NOT NULL AUTO_INCREMENT,
  `store_id` int NOT NULL,
  `tr_date` date NOT NULL,
  `order_id` int NOT NULL,
  `ttype` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `product_id` int NOT NULL,
  `is_combo` int NOT NULL DEFAULT '0',
  `pu_qty` int NOT NULL,
  `sl_qty` int NOT NULL,
  `minqty` int NOT NULL DEFAULT '0',
  `remarks` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_by` int NOT NULL,
  `created_date` datetime NOT NULL,
  `modified_by` int NOT NULL,
  `modified_date` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `store_stock_history`
--

INSERT INTO `store_stock_history` (`id`, `store_id`, `tr_date`, `order_id`, `ttype`, `product_id`, `is_combo`, `pu_qty`, `sl_qty`, `minqty`, `remarks`, `created_by`, `created_date`, `modified_by`, `modified_date`) VALUES
(1, 41, '2025-03-15', 0, 'SK', 58, 0, 19, 0, 2, '', 131, '2025-03-15 10:41:17', 131, '2025-03-15 10:41:17'),
(2, 41, '2025-03-15', 0, 'SK', 74, 0, 4, 0, 2, '', 131, '2025-03-15 10:08:42', 131, '2025-03-15 10:08:42'),
(3, 41, '2025-03-15', 0, 'SK', 68, 0, 5, 0, 0, '', 131, '2025-03-15 15:28:09', 131, '2025-03-15 15:28:09');

-- --------------------------------------------------------

--
-- Table structure for table `store_table`
--

DROP TABLE IF EXISTS `store_table`;
CREATE TABLE IF NOT EXISTS `store_table` (
  `table_id` int NOT NULL AUTO_INCREMENT,
  `store_id` int NOT NULL,
  `table_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `store_table_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `secret_code` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qr_code` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `store_table_token` int NOT NULL,
  `is_reserved` int NOT NULL DEFAULT '0' COMMENT 'is reserved =1',
  `is_active` int NOT NULL,
  PRIMARY KEY (`table_id`)
) ENGINE=MyISAM AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `store_table`
--

INSERT INTO `store_table` (`table_id`, `store_id`, `table_name`, `store_table_name`, `secret_code`, `qr_code`, `store_table_token`, `is_reserved`, `is_active`) VALUES
(1, 63, 'Table 1', NULL, NULL, 'http://localhost/emigo-restaurant-application/uploads/qr_codes/vishnu_1.png', 202504281, 0, 1),
(2, 63, 'Table 2', NULL, NULL, 'http://localhost/emigo-restaurant-application/uploads/qr_codes/vishnu_2.png', 202504282, 0, 1),
(3, 63, 'Table 3', NULL, NULL, 'http://localhost/emigo-restaurant-application/uploads/qr_codes/vishnu_3.png', 202504283, 0, 1),
(4, 41, 'Table 1', NULL, NULL, 'http://localhost/emigo-restaurant-application/uploads/qr_codes/Mehrab Mandhi Restuarant_4.png', 202504284, 0, 1),
(5, 41, 'Table 2', NULL, NULL, 'http://localhost/emigo-restaurant-application/uploads/qr_codes/Mehrab Mandhi Restuarant_5.png', 202504285, 0, 1),
(6, 41, 'Table 3', NULL, NULL, 'http://localhost/emigo-restaurant-application/uploads/qr_codes/Mehrab Mandhi Restuarant_6.png', 202504286, 0, 1),
(7, 41, 'Table 4', NULL, NULL, 'http://localhost/emigo-restaurant-application/uploads/qr_codes/Mehrab Mandhi Restuarant_7.png', 202504287, 0, 1),
(8, 41, 'Table 5', NULL, NULL, 'http://localhost/emigo-restaurant-application/uploads/qr_codes/Mehrab Mandhi Restuarant_8.png', 202504288, 0, 1),
(9, 64, 'Table 1', 'My Table 11', '', 'http://localhost/emigo-restaurant-application/uploads/qr_codes/vishnu_9.png', 202504289, 0, 1),
(10, 64, 'Table 2', 'My Table 12', '', 'http://localhost/emigo-restaurant-application/uploads/qr_codes/vishnu_10.png', 2025042810, 0, 1),
(11, 65, 'Table 1', NULL, NULL, 'http://localhost/emigo-restaurant-application/uploads/qr_codes/aaareg_11.png', 2025042911, 0, 1),
(12, 65, 'Table 2', NULL, NULL, 'http://localhost/emigo-restaurant-application/uploads/qr_codes/aaareg_12.png', 2025042912, 0, 1);

-- --------------------------------------------------------

--
-- Table structure for table `store_table_assign`
--

DROP TABLE IF EXISTS `store_table_assign`;
CREATE TABLE IF NOT EXISTS `store_table_assign` (
  `id` int NOT NULL AUTO_INCREMENT,
  `table_id` int NOT NULL,
  `user_id` int NOT NULL,
  `store_id` int NOT NULL,
  `is_pickup` int NOT NULL DEFAULT '0' COMMENT 'is 1 = enabled',
  `is_delivery` int NOT NULL DEFAULT '0' COMMENT 'is 1 = enabled',
  `date` date NOT NULL,
  `status` int NOT NULL,
  `created_at` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=204 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `store_table_assign`
--

INSERT INTO `store_table_assign` (`id`, `table_id`, `user_id`, `store_id`, `is_pickup`, `is_delivery`, `date`, `status`, `created_at`) VALUES
(110, 0, 131, 41, 0, 1, '2025-03-03', 1, '2025-03-03 10:59:36'),
(109, 85, 131, 41, 0, 0, '2025-03-03', 1, '2025-03-03 10:59:36'),
(108, 84, 131, 41, 0, 0, '2025-03-03', 1, '2025-03-03 10:59:36'),
(107, 83, 131, 41, 0, 0, '2025-03-03', 1, '2025-03-03 10:59:36'),
(106, 52, 131, 41, 0, 0, '2025-03-03', 1, '2025-03-03 10:59:36'),
(105, 51, 131, 41, 0, 0, '2025-03-03', 1, '2025-03-03 10:59:36'),
(201, 0, 156, 41, 1, 0, '2025-03-20', 1, '2025-03-20 15:07:08'),
(200, 85, 156, 41, 0, 0, '2025-03-20', 1, '2025-03-20 15:07:08'),
(198, 83, 156, 41, 0, 0, '2025-03-20', 1, '2025-03-20 15:07:08'),
(199, 84, 156, 41, 0, 0, '2025-03-20', 1, '2025-03-20 15:07:08'),
(203, 0, 157, 41, 1, 1, '2025-04-28', 1, '2025-04-28 14:32:03'),
(202, 4, 157, 41, 0, 0, '2025-04-28', 1, '2025-04-28 14:32:03');

-- --------------------------------------------------------

--
-- Table structure for table `store_variants`
--

DROP TABLE IF EXISTS `store_variants`;
CREATE TABLE IF NOT EXISTS `store_variants` (
  `store_variant_id` int NOT NULL AUTO_INCREMENT,
  `store_id` int NOT NULL,
  `store_product_id` int NOT NULL,
  `variant_id` int NOT NULL,
  `variant_value` int NOT NULL DEFAULT '0' COMMENT 'Variant value',
  `rate` double NOT NULL DEFAULT '0',
  `tax` double NOT NULL DEFAULT '0',
  `tax_amount` double NOT NULL DEFAULT '0',
  `total_amount` double NOT NULL DEFAULT '0',
  `is_default` int NOT NULL,
  `is_active` int NOT NULL,
  PRIMARY KEY (`store_variant_id`)
) ENGINE=MyISAM AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `store_variants`
--

INSERT INTO `store_variants` (`store_variant_id`, `store_id`, `store_product_id`, `variant_id`, `variant_value`, `rate`, `tax`, `tax_amount`, `total_amount`, `is_default`, `is_active`) VALUES
(8, 64, 26, 3, 2, 240, 5, 12, 252, 0, 1),
(7, 64, 26, 4, 1, 120, 5, 6, 126, 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `store_wise_product_assign`
--

DROP TABLE IF EXISTS `store_wise_product_assign`;
CREATE TABLE IF NOT EXISTS `store_wise_product_assign` (
  `store_product_id` int NOT NULL AUTO_INCREMENT,
  `store_id` int NOT NULL,
  `product_id` int NOT NULL,
  `subcategory_id` int NOT NULL DEFAULT '0',
  `vat_id` int NOT NULL,
  `type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `rate` double NOT NULL DEFAULT '0',
  `tax` double NOT NULL DEFAULT '0',
  `tax_amount` double NOT NULL DEFAULT '0',
  `total_amount` double NOT NULL DEFAULT '0',
  `category_id` int NOT NULL,
  `is_addon` int NOT NULL,
  `is_customizable` int NOT NULL,
  `image` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_admin` int NOT NULL COMMENT 'if 1=added by admin 0=added by shop owner',
  `store_product_name_ma` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `store_product_name_en` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `store_product_name_hi` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `store_product_name_ar` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `store_product_desc_ma` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `store_product_desc_en` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `store_product_desc_hi` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `store_product_desc_ar` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `date_created` datetime NOT NULL,
  `created_by` int NOT NULL,
  `date_modified` datetime NOT NULL,
  `modified_by` int NOT NULL,
  `remarks` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Available soon	',
  `is_active` int NOT NULL COMMENT '0 active 1 inactive',
  `availability` int NOT NULL DEFAULT '0' COMMENT 'This is for quickly change status of product(0 is active and 1 is Inactive\r\n)',
  PRIMARY KEY (`store_product_id`)
) ENGINE=MyISAM AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `store_wise_product_assign`
--

INSERT INTO `store_wise_product_assign` (`store_product_id`, `store_id`, `product_id`, `subcategory_id`, `vat_id`, `type`, `rate`, `tax`, `tax_amount`, `total_amount`, `category_id`, `is_addon`, `is_customizable`, `image`, `is_admin`, `store_product_name_ma`, `store_product_name_en`, `store_product_name_hi`, `store_product_name_ar`, `store_product_desc_ma`, `store_product_desc_en`, `store_product_desc_hi`, `store_product_desc_ar`, `date_created`, `created_by`, `date_modified`, `modified_by`, `remarks`, `is_active`, `availability`) VALUES
(36, 64, 145, 0, 19, 'non-veg', 140, 5, 7, 147, 23, 0, 0, 'Screenshot 2025-04-30 120452.png', 0, 'പൊറോട്ടയും ബീഫും', 'Poratta  and Beef', 'Poratta  and Beef', 'Poratta  and Beef', 'Poratta  and Beef', 'Poratta  and Beef', 'Poratta  and Beef', 'Poratta  and Beef', '2025-05-02 11:08:01', 176, '2025-05-02 11:08:01', 176, 'Available soon	', 1, 0),
(18, 64, 139, 0, 19, 'non-veg', 0, 5, 0, 0, 15, 0, 1, 'chickeen haneed.png', 1, 'ചിക്കൻ ഹനീദ്', 'Chicken Haneed', ' चिकन हनीद', ' حنيذ الدجاج', 'ചിക്കൻ ഹനീത് എന്നത് യെമനിയുടെ പരമ്പരാഗത ഹനീത്തിന്റെ (സാധാരണയായി ആട്ടിറച്ചി) ഒരു വകഭേദമാണ്. ഇത് മസാലകളിൽ മുക്കിയ ചിക്കൻ അതിസാവധാനം ഒവനിൽ ചുട്ട് തയ്യാറാക്കുന്നതാണ്, സാധാരണയായി അരിയും മിശ്രിത കറിയുമൊത്ത് പരിമാണിക്കും.', 'Chicken Haneeth is a slow-roasted chicken dish, a variation of the traditional Yemeni Haneeth (usually lamb), featuring marinated chicken baked in an oven, often served with rice and a mixed vegetable stew', 'चिकन हनीथ एक धीमी आंच पर पकाया जाने वाला चिकन व्यंजन है, जो पारंपरिक यमनी हनीथ (आमतौर पर मेमना) का एक प्रकार है। इसमें मसालों में मैरीनेट किया हुआ चिकन ओवन में बेक किया जाता है और आमतौर पर चावल और मिश्रित सब्जी स्टू के साथ परोसा जाता है।', 'الحنيذ بالدجاج هو طبق دجاج مشوي ببطء، وهو نسخة من الحنيذ اليمني التقليدي (الذي يكون عادةً من لحم الضأن)، حيث يتم تتبيل الدجاج وطهيه في الفرن، وغالبًا ما يُقدم مع الأرز واليخنة المشكلة.', '2025-04-29 17:59:38', 0, '2025-04-29 17:59:38', 0, 'Available soon	', 0, 0),
(19, 64, 138, 0, 19, 'veg', 0, 5, 0, 0, 20, 0, 0, 'french fries.png', 1, 'ഫ്രെഞ്ച് ഫ്രൈസ്', 'French Fries', 'फ़्रेंच फ्राइज़', 'بطاطس مقلية', 'ഫ്രെഞ്ച് ഫ്രൈസ് എന്നത് സാധാരണയായി ആലൂ പൊടിയായി മുറിച്ച് എരിവ് ചേർത്ത് പൊരിച്ചെടുത്തൊരു ചിറകായ ഭക്ഷണമോ സൈഡ് ഡിഷുമാണ്.', 'French fries are a popular snack or side dish made from potatoes that are cut into thin strips and deep-fried until golden brown and crispy', 'फ़्रेंच फ्राइज़ एक लोकप्रिय स्नैक या साइड डिश है, जिसे आलू को पतली स्ट्रिप्स में काटकर सुनहरा भूरा और कुरकुरा होने तक डीप-फ्राई किया जाता है।', 'البطاطس المقلية هي وجبة خفيفة أو طبق جانبي شهير مصنوع من البطاطس التي تُقطع إلى شرائح رفيعة وتُقلى بعمق حتى تصبح ذهبية ومقرمشة.', '2025-04-29 17:59:38', 0, '2025-04-29 17:59:38', 0, 'Available soon	', 0, 0),
(20, 64, 137, 0, 19, 'non-veg', 0, 5, 0, 0, 8, 0, 1, 'beef-mandi.jpg', 1, 'Beef mandi', 'Beef mandi', 'Beef mandi', 'Beef mandi', 'Beef mandi', 'Beef mandi', 'Beef mandi', 'Beef mandi', '2025-04-29 17:59:38', 0, '2025-04-29 17:59:38', 0, 'Available soon	', 0, 0),
(21, 64, 136, 0, 19, 'veg', 0, 5, 0, 0, 19, 0, 0, 'mandi-rice.jpg', 1, 'Mandi rice', 'Mandi rice', 'Mandi rice', 'Mandi rice', 'Mandi rice', 'Mandi rice', 'Mandi rice', 'Mandi rice', '2025-04-29 17:59:38', 0, '2025-04-29 17:59:38', 0, 'Available soon	', 0, 0),
(22, 64, 135, 0, 19, 'veg', 0, 5, 0, 0, 19, 0, 0, 'white-rice.jpg', 1, 'White rice', 'White rice', 'White rice', 'White rice', 'White rice', 'White rice', 'White rice', 'White rice', '2025-04-29 17:59:38', 0, '2025-04-29 17:59:38', 0, 'Available soon	', 0, 0),
(23, 64, 134, 0, 19, 'non-veg', 0, 5, 0, 0, 15, 0, 0, 'oqda.jpg', 1, 'Oqda chicken', 'Oqda chicken', 'Oqda chicken', 'Oqda chicken', 'Oqda chicken', 'Oqda chicken', 'Oqda chicken', 'Oqda chicken', '2025-04-29 17:59:38', 0, '2025-04-29 17:59:38', 0, 'Available soon	', 0, 0),
(24, 64, 133, 0, 19, 'veg', 0, 5, 0, 0, 19, 0, 0, 'Alfatha.png', 1, 'Fatha veg', 'Fatha veg', 'Fatha veg', 'Fatha veg', 'Fatha veg', 'Fatha veg', 'Fatha veg', 'Fatha veg', '2025-04-29 17:59:38', 0, '2025-04-29 17:59:38', 0, 'Available soon	', 0, 0),
(33, 64, 55, 0, 19, 'veg', 0, 5, 0, 0, 20, 1, 0, 'imresizer-1733552512083.jpg', 1, ' മിന്‍റ് ലൈം', 'Mint Lime', ' पुदीना नींबू ', 'نعناع ليمون ', 'മിന്‍റ് ലൈം ഒരു താസ്സും പുതുമുള്ള ദ്രാവകമാണ്, പുതിയ മിൻറ് ഇലകൾ, നാരങ്ങാനീർ, ഒരു ചെറിയ മധുരം എന്നിവ ചേർത്ത് തയ്യാറാക്കുന്നു. മിൻറ് ഇലകൾ തണുത്തും സുഗന്ധവുമുള്ള രുചി നൽകുന്നു, അതേ സമയം നാരങ്ങാനീർ ഇതിന് കഷ്ണമായയും വൃദ്ധനായി ചൂടോടെ രുചിയുണ്ട്. ഇത് എത്രയാണെങ്കിൽ തണുപ്പിക്കാൻ, ഐസുമായി ചേർത്ത് കുടിക്കാൻ ഒരു മികച്ച തിരഞ്ഞെടുപ്പാണ്.', 'A refreshing and healthy drink with freshly squeezed juice of mint and lemon. The delicate and tender texture of mint with its flavour adding purposes makes the dish.', 'पुदीना नींबू एक ताजगी से भरपूर और खट्टा-मीठा पेय है, जो ताजे पुदीने के पत्तों, नींबू के रस, और थोड़े से मीठे तत्वों से तैयार किया जाता है। पुदीना पत्तियां इसे ठंडा और खुशबूदार स्वाद देती हैं, जबकि नींबू का रस इसे तीव्र और खट्टा बनाता है। यह गर्मियों में ताजगी देने वाला पेय है और बर्फ के साथ ठंडा परोसा जाता है।', 'نعناع ليمون هو مشروب منعش وحامض يتكون من أوراق النعناع الطازجة وعصير الليمون ولمسة من التحلية. تضيف أوراق النعناع نكهة باردة وعطرية، بينما يمنح عصير الليمون طعماً حامضاً ولاذعاً. إنه المشروب المثالي للتغلب على حرارة الصيف، وعادةً ما يُقدّم بارداً مع مكعبات الثلج ليكون منعشاً ومرويّاً.\r\n\r\n', '2025-04-30 16:46:22', 0, '2025-04-30 16:46:22', 0, 'Available soon	', 0, 0),
(26, 64, 129, 0, 19, 'non-veg', 0, 5, 0, 0, 15, 0, 1, 'mehrab-chicken.png', 1, 'Mehrab chicken malayalam', 'Mehrab chicken', 'Mehrab chicken hindi', 'Mehrab chicken arabic', 'Mehrab chicken malayalam', 'Mehrab chicken', 'Mehrab chicken hindi', 'Mehrab chicken arabic', '2025-04-29 17:59:38', 0, '2025-04-29 17:59:38', 0, 'Available soon	', 0, 0),
(27, 64, 124, 0, 19, 'veg', 100, 5, 5, 105, 18, 0, 0, 'fattah.jpg', 1, 'Fatah tamr malayalam', 'Fatah tamr', 'Fatah tamr hindi', 'Fatah tamr arabic', 'Fatah tamr malayalam', 'Fatah tamr', 'Fatah tamr hindi', 'Fatah tamr arabic', '2025-04-29 17:59:38', 0, '2025-04-29 17:59:38', 0, 'Available soon	', 0, 0),
(28, 64, 123, 0, 19, 'veg', 0, 5, 0, 0, 18, 0, 0, 'masoob2.jpg', 1, 'മാസൂബ്', 'Masoob', ' Masoob Hindi', 'Massob Arabic', '', 'Masoob', ' Masoob Hindi', 'Massob Arabic', '2025-04-29 17:59:38', 0, '2025-04-29 17:59:38', 0, 'Available soon	', 0, 0),
(29, 64, 122, 0, 19, 'veg', 0, 5, 0, 0, 18, 0, 0, 'kunafe.jpg', 1, 'കുനാഫ', 'Kunafe', ' कुनाफा', 'Arabic name', 'കുനാഫ  ഒരു പ്രശസ്തമായ മധ്യപൗരസ്ത്യ മിഠായിയാണ്', 'Kunafa (or Knafeh) is a popular Middle Eastern dessert made with a base of shredded phyllo dough or semolina, soaked in sweet syrup, and often topped with pistachios or other nuts.', 'एक लोकप्रिय मध्य पूर्वी मिठाई है, जिसे कटा हुआ फिलो आटा (कताीफ) या सूजी से बनाया जाता है', 'Arabic description', '2025-04-29 17:59:38', 0, '2025-04-29 17:59:38', 0, 'Available soon	', 0, 0),
(31, 64, 121, 0, 19, 'veg', 0, 5, 0, 0, 20, 1, 0, 'jerjeer-salad.jpg', 1, 'അരുഗുല സലാഡ്', 'Jarjeer salad', 'अरुगुला सलाद', 'سلطة جرجير', 'ഈ സലാഡിന് ചിക്കൻ ഗ്രിൽ അല്ലെങ്കിൽ പനീർ ഗ്രിൽ ചെയ്യുന്നതിൽ കൂടി തുണിയാകും.', 'This salad pairs well with grilled chicken or grilled paneer.', 'यह सलाद ग्रिल्ड चिकन या ग्रिल्ड पनीर के साथ अच्छा लगता है।', 'تتناسب هذه السلطة بشكل جيد مع الدجاج المشوي أو الجبن المشوي.', '2025-04-29 17:59:48', 0, '2025-04-29 17:59:48', 0, 'Available soon	', 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `subcategories`
--

DROP TABLE IF EXISTS `subcategories`;
CREATE TABLE IF NOT EXISTS `subcategories` (
  `id` int NOT NULL AUTO_INCREMENT,
  `category_id` int NOT NULL,
  `store_id` int NOT NULL,
  `name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `image` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `order_index` int NOT NULL,
  `is_active` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `subcategories`
--

INSERT INTO `subcategories` (`id`, `category_id`, `store_id`, `name`, `image`, `order_index`, `is_active`) VALUES
(7, 10, 1, 'Daily Delight', 'daily_delight.png', 1, 1),
(8, 10, 1, 'Seafood Delight', 'Seafood-Delight-Logo.png', 2, 1),
(9, 7, 1, 'Mayil', 'mayil.png', 3, 1),
(12, 8, 1, 'Delicious Delight', 'Delicious_delight.png', 6, 1),
(11, 7, 1, 'India Gate', 'india_gate.png', 5, 1),
(13, 8, 1, 'Mayil', 'mayil1.png', 7, 1),
(14, 11, 1, 'periyar', 'periyar.png', 8, 1),
(15, 11, 1, 'mayil', 'mayil2.png', 9, 1),
(16, 11, 1, 'Palat', 'Palat-Logo.png', 10, 1),
(17, 17, 1, 'Goodday', 'Sambar-Mix.png', 11, 1),
(18, 18, 1, 'new subcategory', 'WhatsApp_Image_2025-08-03_at_21_53_17_1379c936.jpg', 12, 1);

-- --------------------------------------------------------

--
-- Table structure for table `tax`
--

DROP TABLE IF EXISTS `tax`;
CREATE TABLE IF NOT EXISTS `tax` (
  `tax_id` int NOT NULL AUTO_INCREMENT,
  `country_id` int NOT NULL,
  `tax_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tax_rate` int NOT NULL,
  `is_active` int NOT NULL,
  PRIMARY KEY (`tax_id`)
) ENGINE=MyISAM AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tax`
--

INSERT INTO `tax` (`tax_id`, `country_id`, `tax_type`, `tax_rate`, `is_active`) VALUES
(22, 29, 'vat', 5, 1),
(19, 27, 'gst', 5, 1),
(17, 28, 'vat', 5, 1);

-- --------------------------------------------------------

--
-- Table structure for table `testimonials`
--

DROP TABLE IF EXISTS `testimonials`;
CREATE TABLE IF NOT EXISTS `testimonials` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `position` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `testimonials`
--

INSERT INTO `testimonials` (`id`, `name`, `position`, `image`, `description`) VALUES
(2, 'Arjun', 'Salesman', '1748077768_1.jpg', 'it was very womnderfull experience i have bought wall decors it is excellent product'),
(9, 'Linto', 'Businessman', '1754023081_1.png', 'The best part about my experience with Woodsberg  is that they always went above and beyond to make sure my needs were met. ');

-- --------------------------------------------------------

--
-- Table structure for table `token_generation`
--

DROP TABLE IF EXISTS `token_generation`;
CREATE TABLE IF NOT EXISTS `token_generation` (
  `id` int NOT NULL AUTO_INCREMENT,
  `token_id` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `token_generation`
--

INSERT INTO `token_generation` (`id`, `token_id`) VALUES
(1, 1350);

-- --------------------------------------------------------

--
-- Table structure for table `transactions`
--

DROP TABLE IF EXISTS `transactions`;
CREATE TABLE IF NOT EXISTS `transactions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `order_id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `customer_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `customer_email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `customer_phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `currency` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'INR',
  `status` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'pending',
  `transaction_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payment_method` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `gateway_response` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `order_id` (`order_id`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `transactions`
--

INSERT INTO `transactions` (`id`, `order_id`, `customer_name`, `customer_email`, `customer_phone`, `amount`, `currency`, `status`, `transaction_id`, `payment_method`, `gateway_response`, `created_at`, `updated_at`) VALUES
(1, 'ORD17492752212643', 'Arjun Vt', 'Arjunvt004@gmail.com', '07510949135', 3000.00, 'INR', 'pending', NULL, NULL, NULL, '2025-06-07 05:47:01', '2025-06-07 05:47:01');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
CREATE TABLE IF NOT EXISTS `users` (
  `userid` int NOT NULL AUTO_INCREMENT,
  `userroleid` int NOT NULL COMMENT '1=Admin 2=Shop Owner 3=Employee 4=Delivery boy 5=Supplier 6=Kitchen',
  `store_id` int NOT NULL COMMENT 'If store_id 0 admin otherwise shop owner',
  `Name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `userEmail` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `userName` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `userPassword` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `UserPhoneNumber` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_active` int NOT NULL COMMENT '1 active 0 inactive',
  PRIMARY KEY (`userid`)
) ENGINE=InnoDB AUTO_INCREMENT=193 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`userid`, `userroleid`, `store_id`, `Name`, `userEmail`, `userName`, `userPassword`, `UserPhoneNumber`, `is_active`) VALUES
(176, 1, 1, 'Top In Town', 'support@coinoneglobal.com', 'topintown', '21232f297a57a5a743894a0e4a801fc3', '+91 80787 82730', 1);

-- --------------------------------------------------------

--
-- Table structure for table `user_login_logout`
--

DROP TABLE IF EXISTS `user_login_logout`;
CREATE TABLE IF NOT EXISTS `user_login_logout` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `store_id` int NOT NULL,
  `date` date NOT NULL,
  `login_time` datetime NOT NULL,
  `logout_time` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=1055 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_login_logout`
--

INSERT INTO `user_login_logout` (`id`, `user_id`, `store_id`, `date`, `login_time`, `logout_time`, `created_at`) VALUES
(1, 131, 41, '2025-01-04', '2025-01-04 15:43:37', '2025-05-02 10:31:35', '2025-01-04 10:13:37'),
(2, 131, 41, '2025-01-04', '2025-01-04 15:53:04', '2025-05-02 10:31:35', '2025-01-04 10:23:04'),
(3, 131, 41, '2025-01-04', '2025-01-04 18:36:02', '2025-05-02 10:31:35', '2025-01-04 13:06:02'),
(4, 131, 41, '2025-01-07', '2025-01-07 10:09:27', '2025-05-02 10:31:35', '2025-01-07 04:39:27'),
(5, 50, 0, '2025-01-07', '2025-01-07 10:12:04', '2025-05-02 12:02:41', '2025-01-07 04:42:04'),
(6, 131, 41, '2025-01-07', '2025-01-07 10:12:53', '2025-05-02 10:31:35', '2025-01-07 04:42:53'),
(7, 50, 0, '2025-01-07', '2025-01-07 10:19:07', '2025-05-02 12:02:41', '2025-01-07 04:49:07'),
(8, 131, 41, '2025-01-07', '2025-01-07 10:22:49', '2025-05-02 10:31:35', '2025-01-07 04:52:49'),
(9, 131, 41, '2025-01-07', '2025-01-07 10:47:55', '2025-05-02 10:31:35', '2025-01-07 05:17:55'),
(10, 50, 0, '2025-01-07', '2025-01-07 10:48:08', '2025-05-02 12:02:41', '2025-01-07 05:18:08'),
(11, 131, 41, '2025-01-07', '2025-01-07 11:00:32', '2025-05-02 10:31:35', '2025-01-07 05:30:32'),
(12, 131, 41, '2025-01-07', '2025-01-07 11:24:19', '2025-05-02 10:31:35', '2025-01-07 05:54:19'),
(13, 131, 41, '2025-01-07', '2025-01-07 11:27:10', '2025-05-02 10:31:35', '2025-01-07 05:57:10'),
(14, 50, 0, '2025-01-07', '2025-01-07 11:28:30', '2025-05-02 12:02:41', '2025-01-07 05:58:30'),
(15, 131, 41, '2025-01-07', '2025-01-07 11:28:56', '2025-05-02 10:31:35', '2025-01-07 05:58:56'),
(16, 50, 0, '2025-01-07', '2025-01-07 12:47:10', '2025-05-02 12:02:41', '2025-01-07 07:17:10'),
(17, 131, 41, '2025-01-07', '2025-01-07 12:47:48', '2025-05-02 10:31:35', '2025-01-07 07:17:48'),
(18, 131, 41, '2025-01-07', '2025-01-07 13:54:19', '2025-05-02 10:31:35', '2025-01-07 08:24:19'),
(19, 131, 41, '2025-01-07', '2025-01-07 17:27:43', '2025-05-02 10:31:35', '2025-01-07 11:57:43'),
(20, 50, 0, '2025-01-08', '2025-01-08 09:10:57', '2025-05-02 12:02:41', '2025-01-08 03:40:57'),
(21, 131, 41, '2025-01-08', '2025-01-08 09:11:47', '2025-05-02 10:31:35', '2025-01-08 03:41:47'),
(22, 131, 41, '2025-01-08', '2025-01-08 09:43:06', '2025-05-02 10:31:35', '2025-01-08 04:13:06'),
(23, 131, 41, '2025-01-08', '2025-01-08 10:05:30', '2025-05-02 10:31:35', '2025-01-08 04:35:30'),
(24, 50, 0, '2025-01-08', '2025-01-08 13:49:33', '2025-05-02 12:02:41', '2025-01-08 08:19:33'),
(25, 131, 41, '2025-01-08', '2025-01-08 13:51:28', '2025-05-02 10:31:35', '2025-01-08 08:21:28'),
(26, 50, 0, '2025-01-08', '2025-01-08 14:26:22', '2025-05-02 12:02:41', '2025-01-08 08:56:22'),
(27, 131, 41, '2025-01-08', '2025-01-08 14:27:14', '2025-05-02 10:31:35', '2025-01-08 08:57:14'),
(28, 131, 41, '2025-01-09', '2025-01-09 09:18:14', '2025-05-02 10:31:35', '2025-01-09 03:48:14'),
(29, 50, 0, '2025-01-09', '2025-01-09 12:22:31', '2025-05-02 12:02:41', '2025-01-09 06:52:31'),
(30, 131, 41, '2025-01-09', '2025-01-09 12:26:14', '2025-05-02 10:31:35', '2025-01-09 06:56:14'),
(31, 50, 0, '2025-01-09', '2025-01-09 14:25:10', '2025-05-02 12:02:41', '2025-01-09 08:55:10'),
(32, 131, 41, '2025-01-09', '2025-01-09 14:26:37', '2025-05-02 10:31:35', '2025-01-09 08:56:37'),
(33, 131, 41, '2025-01-09', '2025-01-09 16:21:52', '2025-05-02 10:31:35', '2025-01-09 10:51:52'),
(34, 131, 41, '2025-01-10', '2025-01-10 09:12:43', '2025-05-02 10:31:35', '2025-01-10 03:42:43'),
(35, 50, 0, '2025-01-10', '2025-01-10 16:49:04', '2025-05-02 12:02:41', '2025-01-10 11:19:04'),
(36, 131, 41, '2025-01-10', '2025-01-10 16:57:13', '2025-05-02 10:31:35', '2025-01-10 11:27:13'),
(37, 131, 41, '2025-01-10', '2025-01-10 17:02:01', '2025-05-02 10:31:35', '2025-01-10 11:32:01'),
(38, 50, 0, '2025-01-13', '2025-01-13 09:11:06', '2025-05-02 12:02:41', '2025-01-13 03:41:06'),
(39, 131, 41, '2025-01-13', '2025-01-13 09:11:23', '2025-05-02 10:31:35', '2025-01-13 03:41:23'),
(40, 50, 0, '2025-01-13', '2025-01-13 09:39:57', '2025-05-02 12:02:41', '2025-01-13 04:09:57'),
(41, 131, 41, '2025-01-13', '2025-01-13 10:56:53', '2025-05-02 10:31:35', '2025-01-13 05:26:53'),
(42, 50, 0, '2025-01-13', '2025-01-13 10:58:15', '2025-05-02 12:02:41', '2025-01-13 05:28:15'),
(43, 50, 0, '2025-01-13', '2025-01-13 12:35:00', '2025-05-02 12:02:41', '2025-01-13 07:05:00'),
(44, 131, 41, '2025-01-13', '2025-01-13 12:35:09', '2025-05-02 10:31:35', '2025-01-13 07:05:09'),
(45, 50, 0, '2025-01-13', '2025-01-13 12:58:46', '2025-05-02 12:02:41', '2025-01-13 07:28:46'),
(46, 131, 41, '2025-01-13', '2025-01-13 12:58:55', '2025-05-02 10:31:35', '2025-01-13 07:28:55'),
(47, 131, 41, '2025-01-13', '2025-01-13 16:58:01', '2025-05-02 10:31:35', '2025-01-13 11:28:01'),
(48, 50, 0, '2025-01-14', '2025-01-14 09:16:28', '2025-05-02 12:02:41', '2025-01-14 03:46:28'),
(49, 131, 41, '2025-01-14', '2025-01-14 09:43:34', '2025-05-02 10:31:35', '2025-01-14 04:13:34'),
(50, 131, 41, '2025-01-14', '2025-01-14 15:07:30', '2025-05-02 10:31:35', '2025-01-14 09:37:30'),
(51, 131, 41, '2025-01-15', '2025-01-15 09:17:55', '2025-05-02 10:31:35', '2025-01-15 03:47:55'),
(52, 131, 41, '2025-01-15', '2025-01-15 12:35:52', '2025-05-02 10:31:35', '2025-01-15 07:05:52'),
(53, 131, 41, '2025-01-15', '2025-01-15 14:10:53', '2025-05-02 10:31:35', '2025-01-15 08:40:53'),
(54, 131, 41, '2025-01-15', '2025-01-15 14:55:39', '2025-05-02 10:31:35', '2025-01-15 09:25:39'),
(55, 131, 41, '2025-01-16', '2025-01-16 09:17:43', '2025-05-02 10:31:35', '2025-01-16 03:47:43'),
(56, 131, 41, '2025-01-16', '2025-01-16 10:11:35', '2025-05-02 10:31:35', '2025-01-16 04:41:35'),
(57, 131, 41, '2025-01-16', '2025-01-16 10:20:14', '2025-05-02 10:31:35', '2025-01-16 04:50:14'),
(58, 131, 41, '2025-01-16', '2025-01-16 10:23:23', '2025-05-02 10:31:35', '2025-01-16 04:53:23'),
(59, 50, 0, '2025-01-17', '2025-01-17 09:15:07', '2025-05-02 12:02:41', '2025-01-17 03:45:07'),
(60, 131, 41, '2025-01-17', '2025-01-17 09:15:17', '2025-05-02 10:31:35', '2025-01-17 03:45:17'),
(61, 50, 0, '2025-01-17', '2025-01-17 09:55:50', '2025-05-02 12:02:41', '2025-01-17 04:25:50'),
(62, 50, 0, '2025-01-17', '2025-01-17 09:57:07', '2025-05-02 12:02:41', '2025-01-17 04:27:07'),
(63, 131, 41, '2025-01-17', '2025-01-17 09:59:25', '2025-05-02 10:31:35', '2025-01-17 04:29:25'),
(64, 131, 41, '2025-01-18', '2025-01-18 09:14:39', '2025-05-02 10:31:35', '2025-01-18 03:44:39'),
(65, 131, 41, '2025-01-18', '2025-01-18 09:28:10', '2025-05-02 10:31:35', '2025-01-18 03:58:10'),
(66, 50, 0, '2025-01-18', '2025-01-18 09:45:04', '2025-05-02 12:02:41', '2025-01-18 04:15:04'),
(67, 50, 0, '2025-01-18', '2025-01-18 09:46:09', '2025-05-02 12:02:41', '2025-01-18 04:16:09'),
(68, 131, 41, '2025-01-18', '2025-01-18 09:46:16', '2025-05-02 10:31:35', '2025-01-18 04:16:16'),
(69, 131, 41, '2025-01-18', '2025-01-18 09:47:34', '2025-05-02 10:31:35', '2025-01-18 04:17:34'),
(70, 131, 41, '2025-01-18', '2025-01-18 10:59:13', '2025-05-02 10:31:35', '2025-01-18 05:29:13'),
(71, 131, 41, '2025-01-18', '2025-01-18 11:25:15', '2025-05-02 10:31:35', '2025-01-18 05:55:15'),
(72, 131, 41, '2025-01-18', '2025-01-18 14:08:39', '2025-05-02 10:31:35', '2025-01-18 08:38:39'),
(73, 131, 41, '2025-01-18', '2025-01-18 18:12:19', '2025-05-02 10:31:35', '2025-01-18 12:42:19'),
(74, 131, 41, '2025-01-20', '2025-01-20 09:20:04', '2025-05-02 10:31:35', '2025-01-20 03:50:04'),
(75, 131, 41, '2025-01-20', '2025-01-20 11:33:49', '2025-05-02 10:31:35', '2025-01-20 06:03:49'),
(76, 131, 41, '2025-01-20', '2025-01-20 12:00:09', '2025-05-02 10:31:35', '2025-01-20 06:30:09'),
(77, 131, 41, '2025-01-20', '2025-01-20 15:32:09', '2025-05-02 10:31:35', '2025-01-20 10:02:09'),
(78, 131, 41, '2025-01-20', '2025-01-20 15:51:18', '2025-05-02 10:31:35', '2025-01-20 10:21:18'),
(79, 131, 41, '2025-01-21', '2025-01-21 09:12:58', '2025-05-02 10:31:35', '2025-01-21 03:42:58'),
(80, 131, 41, '2025-01-21', '2025-01-21 09:15:18', '2025-05-02 10:31:35', '2025-01-21 03:45:18'),
(81, 131, 41, '2025-01-21', '2025-01-21 09:57:20', '2025-05-02 10:31:35', '2025-01-21 04:27:20'),
(82, 131, 41, '2025-01-21', '2025-01-21 17:04:40', '2025-05-02 10:31:35', '2025-01-21 11:34:40'),
(83, 131, 41, '2025-01-21', '2025-01-21 17:05:45', '2025-05-02 10:31:35', '2025-01-21 11:35:45'),
(84, 131, 41, '2025-01-22', '2025-01-22 09:06:47', '2025-05-02 10:31:35', '2025-01-22 03:36:47'),
(85, 50, 0, '2025-01-22', '2025-01-22 12:13:22', '2025-05-02 12:02:41', '2025-01-22 06:43:22'),
(86, 127, 37, '2025-01-22', '2025-01-22 12:35:46', '0000-00-00 00:00:00', '2025-01-22 07:05:46'),
(87, 127, 37, '2025-01-22', '2025-01-22 12:36:00', '0000-00-00 00:00:00', '2025-01-22 07:06:00'),
(88, 127, 37, '2025-01-22', '2025-01-22 12:36:40', '0000-00-00 00:00:00', '2025-01-22 07:06:40'),
(89, 131, 41, '2025-01-22', '2025-01-22 12:36:56', '2025-05-02 10:31:35', '2025-01-22 07:06:56'),
(90, 127, 37, '2025-01-22', '2025-01-22 12:37:11', '0000-00-00 00:00:00', '2025-01-22 07:07:11'),
(91, 127, 37, '2025-01-22', '2025-01-22 12:42:53', '0000-00-00 00:00:00', '2025-01-22 07:12:53'),
(92, 131, 41, '2025-01-22', '2025-01-22 12:47:18', '2025-05-02 10:31:35', '2025-01-22 07:17:18'),
(93, 127, 37, '2025-01-22', '2025-01-22 12:47:30', '0000-00-00 00:00:00', '2025-01-22 07:17:30'),
(94, 127, 37, '2025-01-22', '2025-01-22 12:50:11', '0000-00-00 00:00:00', '2025-01-22 07:20:11'),
(95, 127, 37, '2025-01-22', '2025-01-22 12:52:18', '0000-00-00 00:00:00', '2025-01-22 07:22:18'),
(96, 127, 37, '2025-01-22', '2025-01-22 12:52:55', '0000-00-00 00:00:00', '2025-01-22 07:22:55'),
(97, 127, 37, '2025-01-22', '2025-01-22 12:55:12', '0000-00-00 00:00:00', '2025-01-22 07:25:12'),
(98, 127, 37, '2025-01-22', '2025-01-22 12:55:16', '0000-00-00 00:00:00', '2025-01-22 07:25:16'),
(99, 127, 37, '2025-01-22', '2025-01-22 12:55:37', '0000-00-00 00:00:00', '2025-01-22 07:25:37'),
(100, 127, 37, '2025-01-22', '2025-01-22 12:55:58', '0000-00-00 00:00:00', '2025-01-22 07:25:58'),
(101, 131, 41, '2025-01-22', '2025-01-22 12:56:06', '2025-05-02 10:31:35', '2025-01-22 07:26:06'),
(102, 127, 37, '2025-01-22', '2025-01-22 12:56:14', '0000-00-00 00:00:00', '2025-01-22 07:26:14'),
(103, 127, 37, '2025-01-22', '2025-01-22 13:00:26', '0000-00-00 00:00:00', '2025-01-22 07:30:26'),
(104, 151, 55, '2025-01-22', '2025-01-22 13:03:57', '2025-01-22 16:08:33', '2025-01-22 07:33:57'),
(105, 151, 55, '2025-01-22', '2025-01-22 13:04:13', '2025-01-22 16:08:33', '2025-01-22 07:34:13'),
(106, 151, 55, '2025-01-22', '2025-01-22 13:52:23', '2025-01-22 16:08:33', '2025-01-22 08:22:23'),
(107, 131, 41, '2025-01-22', '2025-01-22 14:07:33', '2025-05-02 10:31:35', '2025-01-22 08:37:33'),
(108, 151, 55, '2025-01-22', '2025-01-22 14:07:50', '2025-01-22 16:08:33', '2025-01-22 08:37:50'),
(109, 151, 55, '2025-01-22', '2025-01-22 14:13:12', '2025-01-22 16:08:33', '2025-01-22 08:43:12'),
(110, 131, 41, '2025-01-22', '2025-01-22 15:29:10', '2025-05-02 10:31:35', '2025-01-22 09:59:10'),
(111, 151, 55, '2025-01-22', '2025-01-22 15:29:29', '2025-01-22 16:08:33', '2025-01-22 09:59:29'),
(112, 131, 41, '2025-01-22', '2025-01-22 16:08:36', '2025-05-02 10:31:35', '2025-01-22 10:38:36'),
(113, 131, 41, '2025-01-23', '2025-01-23 09:33:55', '2025-05-02 10:31:35', '2025-01-23 04:03:55'),
(114, 50, 0, '2025-01-23', '2025-01-23 09:41:52', '2025-05-02 12:02:41', '2025-01-23 04:11:52'),
(115, 131, 41, '2025-01-23', '2025-01-23 09:45:28', '2025-05-02 10:31:35', '2025-01-23 04:15:28'),
(116, 131, 41, '2025-01-23', '2025-01-23 12:58:30', '2025-05-02 10:31:35', '2025-01-23 07:28:30'),
(117, 131, 41, '2025-01-24', '2025-01-24 09:11:38', '2025-05-02 10:31:35', '2025-01-24 03:41:38'),
(118, 131, 41, '2025-01-24', '2025-01-24 10:44:12', '2025-05-02 10:31:35', '2025-01-24 05:14:12'),
(119, 131, 41, '2025-01-24', '2025-01-24 10:47:04', '2025-05-02 10:31:35', '2025-01-24 05:17:04'),
(120, 131, 41, '2025-01-25', '2025-01-25 14:35:07', '2025-05-02 10:31:35', '2025-01-25 09:05:07'),
(121, 50, 0, '2025-01-25', '2025-01-25 14:45:47', '2025-05-02 12:02:41', '2025-01-25 09:15:47'),
(122, 131, 41, '2025-01-25', '2025-01-25 14:51:32', '2025-05-02 10:31:35', '2025-01-25 09:21:32'),
(123, 50, 0, '2025-01-25', '2025-01-25 14:59:07', '2025-05-02 12:02:41', '2025-01-25 09:29:07'),
(124, 131, 41, '2025-01-25', '2025-01-25 15:19:12', '2025-05-02 10:31:35', '2025-01-25 09:49:12'),
(125, 131, 41, '2025-01-25', '2025-01-25 15:25:02', '2025-05-02 10:31:35', '2025-01-25 09:55:02'),
(126, 50, 0, '2025-01-25', '2025-01-25 15:37:11', '2025-05-02 12:02:41', '2025-01-25 10:07:11'),
(127, 131, 41, '2025-01-25', '2025-01-25 15:43:27', '2025-05-02 10:31:35', '2025-01-25 10:13:27'),
(128, 131, 41, '2025-01-25', '2025-01-25 15:55:40', '2025-05-02 10:31:35', '2025-01-25 10:25:40'),
(129, 50, 0, '2025-01-25', '2025-01-25 15:56:28', '2025-05-02 12:02:41', '2025-01-25 10:26:28'),
(130, 131, 41, '2025-01-25', '2025-01-25 16:02:06', '2025-05-02 10:31:35', '2025-01-25 10:32:06'),
(131, 50, 0, '2025-01-25', '2025-01-25 16:10:45', '2025-05-02 12:02:41', '2025-01-25 10:40:45'),
(132, 131, 41, '2025-01-25', '2025-01-25 16:14:49', '2025-05-02 10:31:35', '2025-01-25 10:44:49'),
(133, 131, 41, '2025-01-27', '2025-01-27 09:20:21', '2025-05-02 10:31:35', '2025-01-27 03:50:21'),
(134, 131, 41, '2025-01-27', '2025-01-27 09:24:08', '2025-05-02 10:31:35', '2025-01-27 03:54:08'),
(135, 131, 41, '2025-01-27', '2025-01-27 10:25:00', '2025-05-02 10:31:35', '2025-01-27 04:55:00'),
(136, 131, 41, '2025-01-27', '2025-01-27 11:09:02', '2025-05-02 10:31:35', '2025-01-27 05:39:02'),
(137, 131, 41, '2025-01-28', '2025-01-28 09:47:40', '2025-05-02 10:31:35', '2025-01-28 04:17:40'),
(138, 50, 0, '2025-01-29', '2025-01-29 09:57:57', '2025-05-02 12:02:41', '2025-01-29 04:27:57'),
(139, 131, 41, '2025-01-29', '2025-01-29 09:58:07', '2025-05-02 10:31:35', '2025-01-29 04:28:07'),
(140, 50, 0, '2025-01-29', '2025-01-29 10:37:36', '2025-05-02 12:02:41', '2025-01-29 05:07:36'),
(141, 131, 41, '2025-01-29', '2025-01-29 10:41:19', '2025-05-02 10:31:35', '2025-01-29 05:11:19'),
(142, 50, 0, '2025-01-29', '2025-01-29 10:41:48', '2025-05-02 12:02:41', '2025-01-29 05:11:48'),
(143, 131, 41, '2025-01-29', '2025-01-29 10:45:33', '2025-05-02 10:31:35', '2025-01-29 05:15:33'),
(144, 131, 41, '2025-01-29', '2025-01-29 11:12:53', '2025-05-02 10:31:35', '2025-01-29 05:42:53'),
(145, 131, 41, '2025-01-30', '2025-01-30 09:16:48', '2025-05-02 10:31:35', '2025-01-30 03:46:48'),
(146, 50, 0, '2025-01-30', '2025-01-30 15:55:10', '2025-05-02 12:02:41', '2025-01-30 10:25:10'),
(147, 131, 41, '2025-01-30', '2025-01-30 15:57:17', '2025-05-02 10:31:35', '2025-01-30 10:27:17'),
(148, 50, 0, '2025-01-31', '2025-01-31 09:17:27', '2025-05-02 12:02:41', '2025-01-31 03:47:27'),
(149, 131, 41, '2025-01-31', '2025-01-31 09:17:37', '2025-05-02 10:31:35', '2025-01-31 03:47:37'),
(150, 50, 0, '2025-01-31', '2025-01-31 18:36:31', '2025-05-02 12:02:41', '2025-01-31 13:06:31'),
(151, 131, 41, '2025-01-31', '2025-01-31 18:40:14', '2025-05-02 10:31:35', '2025-01-31 13:10:14'),
(152, 50, 0, '2025-01-31', '2025-01-31 18:57:10', '2025-05-02 12:02:41', '2025-01-31 13:27:10'),
(153, 131, 41, '2025-01-31', '2025-01-31 18:57:18', '2025-05-02 10:31:35', '2025-01-31 13:27:18'),
(154, 131, 41, '2025-02-01', '2025-02-01 09:18:00', '2025-05-02 10:31:35', '2025-02-01 03:48:00'),
(155, 50, 0, '2025-02-01', '2025-02-01 09:21:36', '2025-05-02 12:02:41', '2025-02-01 03:51:36'),
(156, 131, 41, '2025-02-01', '2025-02-01 09:43:02', '2025-05-02 10:31:35', '2025-02-01 04:13:02'),
(157, 131, 41, '2025-02-01', '2025-02-01 12:31:21', '2025-05-02 10:31:35', '2025-02-01 07:01:21'),
(158, 50, 0, '2025-02-01', '2025-02-01 14:07:34', '2025-05-02 12:02:41', '2025-02-01 08:37:34'),
(159, 131, 41, '2025-02-01', '2025-02-01 14:07:45', '2025-05-02 10:31:35', '2025-02-01 08:37:45'),
(160, 131, 41, '2025-02-01', '2025-02-01 14:24:25', '2025-05-02 10:31:35', '2025-02-01 08:54:25'),
(161, 131, 41, '2025-02-01', '2025-02-01 15:00:50', '2025-05-02 10:31:35', '2025-02-01 09:30:50'),
(162, 131, 41, '2025-02-01', '2025-02-01 15:11:41', '2025-05-02 10:31:35', '2025-02-01 09:41:41'),
(163, 131, 41, '2025-02-01', '2025-02-01 15:49:54', '2025-05-02 10:31:35', '2025-02-01 10:19:54'),
(164, 131, 41, '2025-02-01', '2025-02-01 17:23:57', '2025-05-02 10:31:35', '2025-02-01 11:53:57'),
(165, 50, 0, '2025-02-01', '2025-02-01 17:24:45', '2025-05-02 12:02:41', '2025-02-01 11:54:45'),
(166, 131, 41, '2025-02-01', '2025-02-01 17:27:07', '2025-05-02 10:31:35', '2025-02-01 11:57:07'),
(167, 131, 41, '2025-02-01', '2025-02-01 17:37:05', '2025-05-02 10:31:35', '2025-02-01 12:07:05'),
(168, 131, 41, '2025-02-03', '2025-02-03 09:09:23', '2025-05-02 10:31:35', '2025-02-03 03:39:23'),
(169, 131, 41, '2025-02-03', '2025-02-03 09:25:26', '2025-05-02 10:31:35', '2025-02-03 03:55:26'),
(170, 131, 41, '2025-02-03', '2025-02-03 10:55:24', '2025-05-02 10:31:35', '2025-02-03 05:25:24'),
(171, 131, 41, '2025-02-03', '2025-02-03 11:13:24', '2025-05-02 10:31:35', '2025-02-03 05:43:24'),
(172, 131, 41, '2025-02-03', '2025-02-03 12:14:29', '2025-05-02 10:31:35', '2025-02-03 06:44:29'),
(173, 131, 41, '2025-02-03', '2025-02-03 12:17:57', '2025-05-02 10:31:35', '2025-02-03 06:47:57'),
(174, 131, 41, '2025-02-03', '2025-02-03 12:18:14', '2025-05-02 10:31:35', '2025-02-03 06:48:14'),
(175, 131, 41, '2025-02-03', '2025-02-03 12:26:22', '2025-05-02 10:31:35', '2025-02-03 06:56:22'),
(176, 131, 41, '2025-02-03', '2025-02-03 12:27:36', '2025-05-02 10:31:35', '2025-02-03 06:57:36'),
(177, 131, 41, '2025-02-03', '2025-02-03 12:29:22', '2025-05-02 10:31:35', '2025-02-03 06:59:22'),
(178, 131, 41, '2025-02-03', '2025-02-03 12:39:57', '2025-05-02 10:31:35', '2025-02-03 07:09:57'),
(179, 131, 41, '2025-02-03', '2025-02-03 12:40:46', '2025-05-02 10:31:35', '2025-02-03 07:10:46'),
(180, 131, 41, '2025-02-03', '2025-02-03 12:47:28', '2025-05-02 10:31:35', '2025-02-03 07:17:28'),
(181, 131, 41, '2025-02-03', '2025-02-03 12:56:20', '2025-05-02 10:31:35', '2025-02-03 07:26:20'),
(182, 131, 41, '2025-02-03', '2025-02-03 12:59:30', '2025-05-02 10:31:35', '2025-02-03 07:29:30'),
(183, 50, 0, '2025-02-03', '2025-02-03 16:50:17', '2025-05-02 12:02:41', '2025-02-03 11:20:17'),
(184, 131, 41, '2025-02-04', '2025-02-04 09:22:02', '2025-05-02 10:31:35', '2025-02-04 03:52:02'),
(185, 152, 41, '2025-02-04', '2025-02-04 10:22:15', '2025-02-04 10:22:55', '2025-02-04 04:52:15'),
(186, 131, 41, '2025-02-04', '2025-02-04 10:22:59', '2025-05-02 10:31:35', '2025-02-04 04:52:59'),
(187, 152, 41, '2025-02-04', '2025-02-04 10:23:54', '0000-00-00 00:00:00', '2025-02-04 04:53:54'),
(188, 131, 41, '2025-02-04', '2025-02-04 10:24:55', '2025-05-02 10:31:35', '2025-02-04 04:54:55'),
(189, 50, 0, '2025-02-04', '2025-02-04 12:51:49', '2025-05-02 12:02:41', '2025-02-04 07:21:49'),
(190, 131, 41, '2025-02-04', '2025-02-04 12:58:20', '2025-05-02 10:31:35', '2025-02-04 07:28:20'),
(191, 131, 41, '2025-02-04', '2025-02-04 16:04:14', '2025-05-02 10:31:35', '2025-02-04 10:34:14'),
(192, 131, 41, '2025-02-05', '2025-02-05 09:13:11', '2025-05-02 10:31:35', '2025-02-05 03:43:11'),
(193, 131, 41, '2025-02-05', '2025-02-05 18:10:44', '2025-05-02 10:31:35', '2025-02-05 12:40:44'),
(194, 131, 41, '2025-02-05', '2025-02-05 20:07:55', '2025-05-02 10:31:35', '2025-02-05 14:37:55'),
(195, 131, 41, '2025-02-06', '2025-02-06 09:14:16', '2025-05-02 10:31:35', '2025-02-06 03:44:16'),
(196, 131, 41, '2025-02-06', '2025-02-06 09:27:30', '2025-05-02 10:31:35', '2025-02-06 03:57:30'),
(197, 50, 0, '2025-02-06', '2025-02-06 10:22:35', '2025-05-02 12:02:41', '2025-02-06 04:52:35'),
(198, 131, 41, '2025-02-06', '2025-02-06 11:42:20', '2025-05-02 10:31:35', '2025-02-06 06:12:20'),
(199, 50, 0, '2025-02-06', '2025-02-06 14:34:20', '2025-05-02 12:02:41', '2025-02-06 09:04:20'),
(200, 131, 41, '2025-02-06', '2025-02-06 14:57:51', '2025-05-02 10:31:35', '2025-02-06 09:27:51'),
(201, 131, 41, '2025-02-10', '2025-02-10 10:27:15', '2025-05-02 10:31:35', '2025-02-10 04:57:15'),
(202, 50, 0, '2025-02-10', '2025-02-10 10:32:41', '2025-05-02 12:02:41', '2025-02-10 05:02:41'),
(203, 131, 41, '2025-02-11', '2025-02-11 14:23:28', '2025-05-02 10:31:35', '2025-02-11 08:53:28'),
(204, 131, 41, '2025-02-12', '2025-02-12 10:23:22', '2025-05-02 10:31:35', '2025-02-12 04:53:22'),
(205, 50, 0, '2025-02-12', '2025-02-12 10:48:09', '2025-05-02 12:02:41', '2025-02-12 05:18:09'),
(206, 131, 41, '2025-02-12', '2025-02-12 11:08:13', '2025-05-02 10:31:35', '2025-02-12 05:38:13'),
(207, 50, 0, '2025-02-12', '2025-02-12 12:48:09', '2025-05-02 12:02:41', '2025-02-12 07:18:09'),
(208, 50, 0, '2025-02-12', '2025-02-12 16:44:12', '2025-05-02 12:02:41', '2025-02-12 11:14:12'),
(209, 50, 0, '2025-02-12', '2025-02-12 17:37:47', '2025-05-02 12:02:41', '2025-02-12 12:07:47'),
(210, 154, 57, '2025-02-12', '2025-02-12 17:47:32', '2025-02-12 17:50:38', '2025-02-12 12:17:32'),
(211, 155, 57, '2025-02-12', '2025-02-12 17:51:08', '0000-00-00 00:00:00', '2025-02-12 12:21:08'),
(212, 131, 41, '2025-02-14', '2025-02-14 16:32:42', '2025-05-02 10:31:35', '2025-02-14 11:02:42'),
(213, 131, 41, '2025-02-15', '2025-02-15 09:27:18', '2025-05-02 10:31:35', '2025-02-15 03:57:18'),
(214, 50, 0, '2025-02-21', '2025-02-21 12:23:05', '2025-05-02 12:02:41', '2025-02-21 06:53:05'),
(215, 131, 41, '2025-02-21', '2025-02-21 12:23:43', '2025-05-02 10:31:35', '2025-02-21 06:53:43'),
(216, 131, 41, '2025-02-21', '2025-02-21 12:29:56', '2025-05-02 10:31:35', '2025-02-21 06:59:56'),
(217, 131, 41, '2025-02-21', '2025-02-21 14:21:22', '2025-05-02 10:31:35', '2025-02-21 08:51:22'),
(218, 131, 41, '2025-02-21', '2025-02-21 14:53:29', '2025-05-02 10:31:35', '2025-02-21 09:23:29'),
(219, 50, 0, '2025-02-21', '2025-02-21 15:43:04', '2025-05-02 12:02:41', '2025-02-21 10:13:04'),
(220, 131, 41, '2025-02-21', '2025-02-21 16:09:01', '2025-05-02 10:31:35', '2025-02-21 10:39:01'),
(221, 131, 41, '2025-02-22', '2025-02-22 09:11:50', '2025-05-02 10:31:35', '2025-02-22 03:41:50'),
(222, 131, 41, '2025-02-25', '2025-02-25 09:58:34', '2025-05-02 10:31:35', '2025-02-25 04:28:34'),
(223, 131, 41, '2025-02-27', '2025-02-27 09:33:47', '2025-05-02 10:31:35', '2025-02-27 04:03:47'),
(224, 50, 0, '2025-02-27', '2025-02-27 12:11:29', '2025-05-02 12:02:41', '2025-02-27 06:41:29'),
(225, 131, 41, '2025-02-27', '2025-02-27 12:19:56', '2025-05-02 10:31:35', '2025-02-27 06:49:56'),
(226, 50, 0, '2025-02-27', '2025-02-27 15:01:26', '2025-05-02 12:02:41', '2025-02-27 09:31:26'),
(227, 131, 41, '2025-02-27', '2025-02-27 15:02:10', '2025-05-02 10:31:35', '2025-02-27 09:32:10'),
(228, 50, 0, '2025-02-27', '2025-02-27 15:02:45', '2025-05-02 12:02:41', '2025-02-27 09:32:45'),
(229, 131, 41, '2025-02-27', '2025-02-27 15:04:16', '2025-05-02 10:31:35', '2025-02-27 09:34:16'),
(230, 131, 41, '2025-02-28', '2025-02-28 09:21:39', '2025-05-02 10:31:35', '2025-02-28 03:51:39'),
(231, 131, 41, '2025-03-01', '2025-03-01 09:12:12', '2025-05-02 10:31:35', '2025-03-01 03:42:12'),
(232, 131, 41, '2025-03-03', '2025-03-03 09:06:05', '2025-05-02 10:31:35', '2025-03-03 03:36:05'),
(233, 131, 41, '2025-03-03', '2025-03-03 11:30:24', '2025-05-02 10:31:35', '2025-03-03 06:00:24'),
(234, 156, 41, '2025-03-03', '2025-03-03 11:44:53', '2025-03-28 16:32:33', '2025-03-03 06:14:53'),
(235, 156, 41, '2025-03-03', '2025-03-03 12:05:02', '2025-03-28 16:32:33', '2025-03-03 06:35:02'),
(236, 131, 41, '2025-03-03', '2025-03-03 12:27:58', '2025-05-02 10:31:35', '2025-03-03 06:57:58'),
(237, 156, 41, '2025-03-03', '2025-03-03 12:28:21', '2025-03-28 16:32:33', '2025-03-03 06:58:21'),
(238, 50, 0, '2025-03-03', '2025-03-03 12:28:48', '2025-05-02 12:02:41', '2025-03-03 06:58:48'),
(239, 131, 41, '2025-03-03', '2025-03-03 12:28:56', '2025-05-02 10:31:35', '2025-03-03 06:58:56'),
(240, 156, 41, '2025-03-03', '2025-03-03 12:29:21', '2025-03-28 16:32:33', '2025-03-03 06:59:21'),
(241, 131, 41, '2025-03-03', '2025-03-03 12:34:05', '2025-05-02 10:31:35', '2025-03-03 07:04:05'),
(242, 156, 41, '2025-03-03', '2025-03-03 12:34:24', '2025-03-28 16:32:33', '2025-03-03 07:04:24'),
(243, 131, 41, '2025-03-03', '2025-03-03 12:42:19', '2025-05-02 10:31:35', '2025-03-03 07:12:19'),
(244, 157, 41, '2025-03-03', '2025-03-03 12:44:04', '2025-04-28 14:32:31', '2025-03-03 07:14:04'),
(245, 131, 41, '2025-03-03', '2025-03-03 12:44:36', '2025-05-02 10:31:35', '2025-03-03 07:14:36'),
(246, 157, 41, '2025-03-03', '2025-03-03 12:45:00', '2025-04-28 14:32:31', '2025-03-03 07:15:00'),
(247, 131, 41, '2025-03-03', '2025-03-03 12:48:40', '2025-05-02 10:31:35', '2025-03-03 07:18:40'),
(248, 131, 41, '2025-03-03', '2025-03-03 14:27:05', '2025-05-02 10:31:35', '2025-03-03 08:57:05'),
(249, 131, 41, '2025-03-03', '2025-03-03 14:30:03', '2025-05-02 10:31:35', '2025-03-03 09:00:03'),
(250, 156, 41, '2025-03-03', '2025-03-03 17:03:22', '2025-03-28 16:32:33', '2025-03-03 11:33:22'),
(251, 131, 41, '2025-03-03', '2025-03-03 17:04:23', '2025-05-02 10:31:35', '2025-03-03 11:34:23'),
(252, 156, 41, '2025-03-03', '2025-03-03 17:04:41', '2025-03-28 16:32:33', '2025-03-03 11:34:41'),
(253, 131, 41, '2025-03-03', '2025-03-03 17:05:33', '2025-05-02 10:31:35', '2025-03-03 11:35:33'),
(254, 156, 41, '2025-03-03', '2025-03-03 17:23:24', '2025-03-28 16:32:33', '2025-03-03 11:53:24'),
(255, 131, 41, '2025-03-03', '2025-03-03 17:24:10', '2025-05-02 10:31:35', '2025-03-03 11:54:10'),
(256, 156, 41, '2025-03-03', '2025-03-03 17:24:21', '2025-03-28 16:32:33', '2025-03-03 11:54:21'),
(257, 131, 41, '2025-03-03', '2025-03-03 17:26:35', '2025-05-02 10:31:35', '2025-03-03 11:56:35'),
(258, 131, 41, '2025-03-03', '2025-03-03 17:32:33', '2025-05-02 10:31:35', '2025-03-03 12:02:33'),
(259, 156, 41, '2025-03-03', '2025-03-03 17:32:50', '2025-03-28 16:32:33', '2025-03-03 12:02:50'),
(260, 131, 41, '2025-03-03', '2025-03-03 17:40:51', '2025-05-02 10:31:35', '2025-03-03 12:10:51'),
(261, 156, 41, '2025-03-03', '2025-03-03 17:41:19', '2025-03-28 16:32:33', '2025-03-03 12:11:19'),
(262, 156, 41, '2025-03-03', '2025-03-03 17:41:51', '2025-03-28 16:32:33', '2025-03-03 12:11:51'),
(263, 131, 41, '2025-03-03', '2025-03-03 17:43:12', '2025-05-02 10:31:35', '2025-03-03 12:13:12'),
(264, 156, 41, '2025-03-03', '2025-03-03 17:43:21', '2025-03-28 16:32:33', '2025-03-03 12:13:21'),
(265, 131, 41, '2025-03-03', '2025-03-03 17:43:46', '2025-05-02 10:31:35', '2025-03-03 12:13:46'),
(266, 156, 41, '2025-03-03', '2025-03-03 17:47:05', '2025-03-28 16:32:33', '2025-03-03 12:17:05'),
(267, 156, 41, '2025-03-03', '2025-03-03 17:52:21', '2025-03-28 16:32:33', '2025-03-03 12:22:21'),
(268, 156, 41, '2025-03-03', '2025-03-03 17:54:12', '2025-03-28 16:32:33', '2025-03-03 12:24:12'),
(269, 131, 41, '2025-03-03', '2025-03-03 17:54:34', '2025-05-02 10:31:35', '2025-03-03 12:24:34'),
(270, 156, 41, '2025-03-03', '2025-03-03 17:54:59', '2025-03-28 16:32:33', '2025-03-03 12:24:59'),
(271, 157, 41, '2025-03-03', '2025-03-03 17:56:15', '2025-04-28 14:32:31', '2025-03-03 12:26:15'),
(272, 131, 41, '2025-03-03', '2025-03-03 18:14:56', '2025-05-02 10:31:35', '2025-03-03 12:44:56'),
(273, 131, 41, '2025-03-04', '2025-03-04 09:14:35', '2025-05-02 10:31:35', '2025-03-04 03:44:35'),
(274, 156, 41, '2025-03-04', '2025-03-04 09:27:49', '2025-03-28 16:32:33', '2025-03-04 03:57:49'),
(275, 157, 41, '2025-03-04', '2025-03-04 09:27:57', '2025-04-28 14:32:31', '2025-03-04 03:57:57'),
(276, 131, 41, '2025-03-04', '2025-03-04 09:31:19', '2025-05-02 10:31:35', '2025-03-04 04:01:19'),
(277, 158, 41, '2025-03-04', '2025-03-04 09:32:54', '2025-04-28 14:35:10', '2025-03-04 04:02:54'),
(278, 156, 41, '2025-03-04', '2025-03-04 09:43:36', '2025-03-28 16:32:33', '2025-03-04 04:13:36'),
(279, 158, 41, '2025-03-04', '2025-03-04 09:43:47', '2025-04-28 14:35:10', '2025-03-04 04:13:47'),
(280, 131, 41, '2025-03-04', '2025-03-04 09:49:24', '2025-05-02 10:31:35', '2025-03-04 04:19:24'),
(281, 156, 41, '2025-03-04', '2025-03-04 09:54:30', '2025-03-28 16:32:33', '2025-03-04 04:24:30'),
(282, 158, 41, '2025-03-04', '2025-03-04 10:04:16', '2025-04-28 14:35:10', '2025-03-04 04:34:16'),
(283, 131, 41, '2025-03-04', '2025-03-04 10:13:08', '2025-05-02 10:31:35', '2025-03-04 04:43:08'),
(284, 156, 41, '2025-03-04', '2025-03-04 10:14:55', '2025-03-28 16:32:33', '2025-03-04 04:44:55'),
(285, 158, 41, '2025-03-04', '2025-03-04 10:16:32', '2025-04-28 14:35:10', '2025-03-04 04:46:32'),
(286, 131, 41, '2025-03-04', '2025-03-04 10:43:14', '2025-05-02 10:31:35', '2025-03-04 05:13:14'),
(287, 158, 41, '2025-03-04', '2025-03-04 10:46:08', '2025-04-28 14:35:10', '2025-03-04 05:16:08'),
(288, 131, 41, '2025-03-04', '2025-03-04 11:06:14', '2025-05-02 10:31:35', '2025-03-04 05:36:14'),
(289, 158, 41, '2025-03-04', '2025-03-04 11:12:15', '2025-04-28 14:35:10', '2025-03-04 05:42:15'),
(290, 131, 41, '2025-03-04', '2025-03-04 11:54:21', '2025-05-02 10:31:35', '2025-03-04 06:24:21'),
(291, 156, 41, '2025-03-04', '2025-03-04 11:55:17', '2025-03-28 16:32:33', '2025-03-04 06:25:17'),
(292, 158, 41, '2025-03-04', '2025-03-04 11:56:13', '2025-04-28 14:35:10', '2025-03-04 06:26:13'),
(293, 131, 41, '2025-03-04', '2025-03-04 12:04:50', '2025-05-02 10:31:35', '2025-03-04 06:34:50'),
(294, 158, 41, '2025-03-04', '2025-03-04 12:15:00', '2025-04-28 14:35:10', '2025-03-04 06:45:00'),
(295, 131, 41, '2025-03-04', '2025-03-04 12:24:37', '2025-05-02 10:31:35', '2025-03-04 06:54:37'),
(296, 158, 41, '2025-03-04', '2025-03-04 12:33:10', '2025-04-28 14:35:10', '2025-03-04 07:03:10'),
(297, 156, 41, '2025-03-04', '2025-03-04 12:55:57', '2025-03-28 16:32:33', '2025-03-04 07:25:57'),
(298, 131, 41, '2025-03-04', '2025-03-04 14:36:28', '2025-05-02 10:31:35', '2025-03-04 09:06:28'),
(299, 157, 41, '2025-03-04', '2025-03-04 14:36:48', '2025-04-28 14:32:31', '2025-03-04 09:06:48'),
(300, 156, 41, '2025-03-04', '2025-03-04 14:37:14', '2025-03-28 16:32:33', '2025-03-04 09:07:14'),
(301, 131, 41, '2025-03-04', '2025-03-04 15:33:29', '2025-05-02 10:31:35', '2025-03-04 10:03:29'),
(302, 157, 41, '2025-03-04', '2025-03-04 15:33:55', '2025-04-28 14:32:31', '2025-03-04 10:03:55'),
(303, 131, 41, '2025-03-04', '2025-03-04 15:37:45', '2025-05-02 10:31:35', '2025-03-04 10:07:45'),
(304, 156, 41, '2025-03-04', '2025-03-04 15:38:55', '2025-03-28 16:32:33', '2025-03-04 10:08:55'),
(305, 131, 41, '2025-03-04', '2025-03-04 15:45:35', '2025-05-02 10:31:35', '2025-03-04 10:15:35'),
(306, 157, 41, '2025-03-04', '2025-03-04 15:45:49', '2025-04-28 14:32:31', '2025-03-04 10:15:49'),
(307, 158, 41, '2025-03-04', '2025-03-04 15:46:27', '2025-04-28 14:35:10', '2025-03-04 10:16:27'),
(308, 156, 41, '2025-03-04', '2025-03-04 16:01:43', '2025-03-28 16:32:33', '2025-03-04 10:31:43'),
(309, 157, 41, '2025-03-04', '2025-03-04 16:01:57', '2025-04-28 14:32:31', '2025-03-04 10:31:57'),
(310, 131, 41, '2025-03-04', '2025-03-04 16:02:22', '2025-05-02 10:31:35', '2025-03-04 10:32:22'),
(311, 158, 41, '2025-03-04', '2025-03-04 16:29:22', '2025-04-28 14:35:10', '2025-03-04 10:59:22'),
(312, 156, 41, '2025-03-04', '2025-03-04 16:31:31', '2025-03-28 16:32:33', '2025-03-04 11:01:31'),
(313, 158, 41, '2025-03-04', '2025-03-04 16:35:23', '2025-04-28 14:35:10', '2025-03-04 11:05:23'),
(314, 131, 41, '2025-03-04', '2025-03-04 16:54:53', '2025-05-02 10:31:35', '2025-03-04 11:24:53'),
(315, 156, 41, '2025-03-04', '2025-03-04 17:00:07', '2025-03-28 16:32:33', '2025-03-04 11:30:07'),
(316, 158, 41, '2025-03-04', '2025-03-04 17:00:30', '2025-04-28 14:35:10', '2025-03-04 11:30:30'),
(317, 131, 41, '2025-03-04', '2025-03-04 17:14:11', '2025-05-02 10:31:35', '2025-03-04 11:44:11'),
(318, 158, 41, '2025-03-04', '2025-03-04 17:15:09', '2025-04-28 14:35:10', '2025-03-04 11:45:09'),
(319, 156, 41, '2025-03-04', '2025-03-04 17:15:40', '2025-03-28 16:32:33', '2025-03-04 11:45:40'),
(320, 158, 41, '2025-03-04', '2025-03-04 17:16:23', '2025-04-28 14:35:10', '2025-03-04 11:46:23'),
(321, 131, 41, '2025-03-04', '2025-03-04 17:48:19', '2025-05-02 10:31:35', '2025-03-04 12:18:19'),
(322, 156, 41, '2025-03-04', '2025-03-04 18:01:38', '2025-03-28 16:32:33', '2025-03-04 12:31:38'),
(323, 158, 41, '2025-03-04', '2025-03-04 18:01:52', '2025-04-28 14:35:10', '2025-03-04 12:31:52'),
(324, 131, 41, '2025-03-04', '2025-03-04 18:05:38', '2025-05-02 10:31:35', '2025-03-04 12:35:38'),
(325, 158, 41, '2025-03-04', '2025-03-04 18:11:35', '2025-04-28 14:35:10', '2025-03-04 12:41:35'),
(326, 156, 41, '2025-03-04', '2025-03-04 18:15:43', '2025-03-28 16:32:33', '2025-03-04 12:45:43'),
(327, 131, 41, '2025-03-05', '2025-03-05 09:07:11', '2025-05-02 10:31:35', '2025-03-05 03:37:11'),
(328, 156, 41, '2025-03-05', '2025-03-05 09:08:05', '2025-03-28 16:32:33', '2025-03-05 03:38:05'),
(329, 157, 41, '2025-03-05', '2025-03-05 09:08:58', '2025-04-28 14:32:31', '2025-03-05 03:38:58'),
(330, 156, 41, '2025-03-05', '2025-03-05 09:12:44', '2025-03-28 16:32:33', '2025-03-05 03:42:44'),
(331, 158, 41, '2025-03-05', '2025-03-05 09:13:31', '2025-04-28 14:35:10', '2025-03-05 03:43:31'),
(332, 131, 41, '2025-03-05', '2025-03-05 09:16:28', '2025-05-02 10:31:35', '2025-03-05 03:46:28'),
(333, 156, 41, '2025-03-05', '2025-03-05 09:31:04', '2025-03-28 16:32:33', '2025-03-05 04:01:04'),
(334, 157, 41, '2025-03-05', '2025-03-05 09:31:22', '2025-04-28 14:32:31', '2025-03-05 04:01:22'),
(335, 158, 41, '2025-03-05', '2025-03-05 09:31:38', '2025-04-28 14:35:10', '2025-03-05 04:01:38'),
(336, 156, 41, '2025-03-05', '2025-03-05 09:44:06', '2025-03-28 16:32:33', '2025-03-05 04:14:06'),
(337, 131, 41, '2025-03-05', '2025-03-05 10:00:51', '2025-05-02 10:31:35', '2025-03-05 04:30:51'),
(338, 156, 41, '2025-03-05', '2025-03-05 10:51:53', '2025-03-28 16:32:33', '2025-03-05 05:21:53'),
(339, 158, 41, '2025-03-05', '2025-03-05 10:52:13', '2025-04-28 14:35:10', '2025-03-05 05:22:13'),
(340, 131, 41, '2025-03-05', '2025-03-05 11:05:41', '2025-05-02 10:31:35', '2025-03-05 05:35:41'),
(341, 156, 41, '2025-03-05', '2025-03-05 11:24:14', '2025-03-28 16:32:33', '2025-03-05 05:54:14'),
(342, 157, 41, '2025-03-05', '2025-03-05 11:24:24', '2025-04-28 14:32:31', '2025-03-05 05:54:24'),
(343, 158, 41, '2025-03-05', '2025-03-05 11:24:58', '2025-04-28 14:35:10', '2025-03-05 05:54:58'),
(344, 131, 41, '2025-03-05', '2025-03-05 11:30:12', '2025-05-02 10:31:35', '2025-03-05 06:00:12'),
(345, 158, 41, '2025-03-05', '2025-03-05 14:04:39', '2025-04-28 14:35:10', '2025-03-05 08:34:39'),
(346, 131, 41, '2025-03-05', '2025-03-05 14:23:17', '2025-05-02 10:31:35', '2025-03-05 08:53:17'),
(347, 158, 41, '2025-03-05', '2025-03-05 14:23:53', '2025-04-28 14:35:10', '2025-03-05 08:53:53'),
(348, 131, 41, '2025-03-05', '2025-03-05 14:24:25', '2025-05-02 10:31:35', '2025-03-05 08:54:25'),
(349, 156, 41, '2025-03-05', '2025-03-05 14:30:02', '2025-03-28 16:32:33', '2025-03-05 09:00:02'),
(350, 158, 41, '2025-03-05', '2025-03-05 14:30:10', '2025-04-28 14:35:10', '2025-03-05 09:00:10'),
(351, 131, 41, '2025-03-05', '2025-03-05 14:35:54', '2025-05-02 10:31:35', '2025-03-05 09:05:54'),
(352, 156, 41, '2025-03-05', '2025-03-05 14:36:39', '2025-03-28 16:32:33', '2025-03-05 09:06:39'),
(353, 157, 41, '2025-03-05', '2025-03-05 14:36:46', '2025-04-28 14:32:31', '2025-03-05 09:06:46'),
(354, 158, 41, '2025-03-05', '2025-03-05 14:36:54', '2025-04-28 14:35:10', '2025-03-05 09:06:54'),
(355, 131, 41, '2025-03-05', '2025-03-05 14:48:23', '2025-05-02 10:31:35', '2025-03-05 09:18:23'),
(356, 158, 41, '2025-03-05', '2025-03-05 14:50:16', '2025-04-28 14:35:10', '2025-03-05 09:20:16'),
(357, 131, 41, '2025-03-05', '2025-03-05 14:54:36', '2025-05-02 10:31:35', '2025-03-05 09:24:36'),
(358, 158, 41, '2025-03-05', '2025-03-05 14:55:09', '2025-04-28 14:35:10', '2025-03-05 09:25:09'),
(359, 131, 41, '2025-03-05', '2025-03-05 14:56:14', '2025-05-02 10:31:35', '2025-03-05 09:26:14'),
(360, 158, 41, '2025-03-05', '2025-03-05 14:57:54', '2025-04-28 14:35:10', '2025-03-05 09:27:54'),
(361, 131, 41, '2025-03-05', '2025-03-05 15:00:22', '2025-05-02 10:31:35', '2025-03-05 09:30:22'),
(362, 158, 41, '2025-03-05', '2025-03-05 15:01:12', '2025-04-28 14:35:10', '2025-03-05 09:31:12'),
(363, 131, 41, '2025-03-05', '2025-03-05 15:02:06', '2025-05-02 10:31:35', '2025-03-05 09:32:06'),
(364, 158, 41, '2025-03-05', '2025-03-05 15:03:54', '2025-04-28 14:35:10', '2025-03-05 09:33:54'),
(365, 131, 41, '2025-03-05', '2025-03-05 15:04:36', '2025-05-02 10:31:35', '2025-03-05 09:34:36'),
(366, 158, 41, '2025-03-05', '2025-03-05 15:04:59', '2025-04-28 14:35:10', '2025-03-05 09:34:59'),
(367, 131, 41, '2025-03-05', '2025-03-05 15:05:26', '2025-05-02 10:31:35', '2025-03-05 09:35:26'),
(368, 158, 41, '2025-03-05', '2025-03-05 15:16:53', '2025-04-28 14:35:10', '2025-03-05 09:46:53'),
(369, 131, 41, '2025-03-05', '2025-03-05 15:17:22', '2025-05-02 10:31:35', '2025-03-05 09:47:22'),
(370, 158, 41, '2025-03-05', '2025-03-05 15:29:33', '2025-04-28 14:35:10', '2025-03-05 09:59:33'),
(371, 131, 41, '2025-03-05', '2025-03-05 15:30:04', '2025-05-02 10:31:35', '2025-03-05 10:00:04'),
(372, 131, 41, '2025-03-05', '2025-03-05 15:39:38', '2025-05-02 10:31:35', '2025-03-05 10:09:38'),
(373, 158, 41, '2025-03-05', '2025-03-05 15:40:39', '2025-04-28 14:35:10', '2025-03-05 10:10:39'),
(374, 131, 41, '2025-03-05', '2025-03-05 15:43:26', '2025-05-02 10:31:35', '2025-03-05 10:13:26'),
(375, 158, 41, '2025-03-05', '2025-03-05 15:44:18', '2025-04-28 14:35:10', '2025-03-05 10:14:18'),
(376, 131, 41, '2025-03-05', '2025-03-05 15:44:53', '2025-05-02 10:31:35', '2025-03-05 10:14:53'),
(377, 157, 41, '2025-03-05', '2025-03-05 16:04:30', '2025-04-28 14:32:31', '2025-03-05 10:34:30'),
(378, 158, 41, '2025-03-05', '2025-03-05 16:05:08', '2025-04-28 14:35:10', '2025-03-05 10:35:08'),
(379, 157, 41, '2025-03-05', '2025-03-05 16:05:41', '2025-04-28 14:32:31', '2025-03-05 10:35:41'),
(380, 158, 41, '2025-03-05', '2025-03-05 16:09:35', '2025-04-28 14:35:10', '2025-03-05 10:39:35'),
(381, 131, 41, '2025-03-05', '2025-03-05 16:46:16', '2025-05-02 10:31:35', '2025-03-05 11:16:16'),
(382, 158, 41, '2025-03-05', '2025-03-05 16:49:45', '2025-04-28 14:35:10', '2025-03-05 11:19:45'),
(383, 131, 41, '2025-03-05', '2025-03-05 17:23:27', '2025-05-02 10:31:35', '2025-03-05 11:53:27'),
(384, 158, 41, '2025-03-05', '2025-03-05 17:35:04', '2025-04-28 14:35:10', '2025-03-05 12:05:04'),
(385, 131, 41, '2025-03-05', '2025-03-05 17:35:37', '2025-05-02 10:31:35', '2025-03-05 12:05:37'),
(386, 131, 41, '2025-03-07', '2025-03-07 09:25:58', '2025-05-02 10:31:35', '2025-03-07 03:55:58'),
(387, 157, 41, '2025-03-07', '2025-03-07 09:34:19', '2025-04-28 14:32:31', '2025-03-07 04:04:19'),
(388, 158, 41, '2025-03-07', '2025-03-07 09:35:27', '2025-04-28 14:35:10', '2025-03-07 04:05:27'),
(389, 157, 41, '2025-03-07', '2025-03-07 09:43:33', '2025-04-28 14:32:31', '2025-03-07 04:13:33'),
(390, 131, 41, '2025-03-07', '2025-03-07 09:52:50', '2025-05-02 10:31:35', '2025-03-07 04:22:50'),
(391, 157, 41, '2025-03-07', '2025-03-07 09:56:33', '2025-04-28 14:32:31', '2025-03-07 04:26:33'),
(392, 131, 41, '2025-03-07', '2025-03-07 09:56:42', '2025-05-02 10:31:35', '2025-03-07 04:26:42'),
(393, 157, 41, '2025-03-07', '2025-03-07 09:57:08', '2025-04-28 14:32:31', '2025-03-07 04:27:08'),
(394, 131, 41, '2025-03-07', '2025-03-07 10:00:29', '2025-05-02 10:31:35', '2025-03-07 04:30:29'),
(395, 157, 41, '2025-03-07', '2025-03-07 10:06:58', '2025-04-28 14:32:31', '2025-03-07 04:36:58'),
(396, 131, 41, '2025-03-07', '2025-03-07 10:11:16', '2025-05-02 10:31:35', '2025-03-07 04:41:16'),
(397, 157, 41, '2025-03-07', '2025-03-07 10:12:28', '2025-04-28 14:32:31', '2025-03-07 04:42:28'),
(398, 131, 41, '2025-03-07', '2025-03-07 10:12:40', '2025-05-02 10:31:35', '2025-03-07 04:42:40'),
(399, 157, 41, '2025-03-07', '2025-03-07 10:13:00', '2025-04-28 14:32:31', '2025-03-07 04:43:00'),
(400, 158, 41, '2025-03-07', '2025-03-07 10:21:11', '2025-04-28 14:35:10', '2025-03-07 04:51:11'),
(401, 157, 41, '2025-03-07', '2025-03-07 10:22:00', '2025-04-28 14:32:31', '2025-03-07 04:52:00'),
(402, 158, 41, '2025-03-07', '2025-03-07 10:23:57', '2025-04-28 14:35:10', '2025-03-07 04:53:57'),
(403, 157, 41, '2025-03-07', '2025-03-07 10:48:12', '2025-04-28 14:32:31', '2025-03-07 05:18:12'),
(404, 131, 41, '2025-03-07', '2025-03-07 11:30:16', '2025-05-02 10:31:35', '2025-03-07 06:00:16'),
(405, 50, 0, '2025-03-07', '2025-03-07 13:26:50', '2025-05-02 12:02:41', '2025-03-07 07:56:50'),
(406, 131, 41, '2025-03-07', '2025-03-07 13:33:54', '2025-05-02 10:31:35', '2025-03-07 08:03:54'),
(407, 158, 41, '2025-03-07', '2025-03-07 15:04:46', '2025-04-28 14:35:10', '2025-03-07 09:34:46'),
(408, 158, 41, '2025-03-07', '2025-03-07 18:03:20', '2025-04-28 14:35:10', '2025-03-07 12:33:20'),
(409, 131, 41, '2025-03-10', '2025-03-10 09:06:58', '2025-05-02 10:31:35', '2025-03-10 03:36:58'),
(410, 158, 41, '2025-03-10', '2025-03-10 09:23:42', '2025-04-28 14:35:10', '2025-03-10 03:53:42'),
(411, 131, 41, '2025-03-10', '2025-03-10 09:39:16', '2025-05-02 10:31:35', '2025-03-10 04:09:16'),
(412, 131, 41, '2025-03-10', '2025-03-10 09:40:51', '2025-05-02 10:31:35', '2025-03-10 04:10:51'),
(413, 158, 41, '2025-03-10', '2025-03-10 09:41:30', '2025-04-28 14:35:10', '2025-03-10 04:11:30'),
(414, 157, 41, '2025-03-10', '2025-03-10 09:50:50', '2025-04-28 14:32:31', '2025-03-10 04:20:50'),
(415, 158, 41, '2025-03-10', '2025-03-10 09:51:10', '2025-04-28 14:35:10', '2025-03-10 04:21:10'),
(416, 131, 41, '2025-03-10', '2025-03-10 10:19:53', '2025-05-02 10:31:35', '2025-03-10 04:49:53'),
(417, 158, 41, '2025-03-10', '2025-03-10 10:21:34', '2025-04-28 14:35:10', '2025-03-10 04:51:34'),
(418, 131, 41, '2025-03-10', '2025-03-10 10:23:16', '2025-05-02 10:31:35', '2025-03-10 04:53:16'),
(419, 157, 41, '2025-03-10', '2025-03-10 10:27:28', '2025-04-28 14:32:31', '2025-03-10 04:57:28'),
(420, 131, 41, '2025-03-10', '2025-03-10 10:35:14', '2025-05-02 10:31:35', '2025-03-10 05:05:14'),
(421, 157, 41, '2025-03-10', '2025-03-10 10:51:15', '2025-04-28 14:32:31', '2025-03-10 05:21:15'),
(422, 158, 41, '2025-03-10', '2025-03-10 10:51:30', '2025-04-28 14:35:10', '2025-03-10 05:21:30'),
(423, 131, 41, '2025-03-10', '2025-03-10 10:52:58', '2025-05-02 10:31:35', '2025-03-10 05:22:58'),
(424, 158, 41, '2025-03-10', '2025-03-10 10:53:24', '2025-04-28 14:35:10', '2025-03-10 05:23:24'),
(425, 157, 41, '2025-03-10', '2025-03-10 10:53:56', '2025-04-28 14:32:31', '2025-03-10 05:23:56'),
(426, 131, 41, '2025-03-10', '2025-03-10 10:54:17', '2025-05-02 10:31:35', '2025-03-10 05:24:17'),
(427, 157, 41, '2025-03-10', '2025-03-10 10:55:40', '2025-04-28 14:32:31', '2025-03-10 05:25:40'),
(428, 158, 41, '2025-03-10', '2025-03-10 11:13:05', '2025-04-28 14:35:10', '2025-03-10 05:43:05'),
(429, 131, 41, '2025-03-10', '2025-03-10 11:14:12', '2025-05-02 10:31:35', '2025-03-10 05:44:12'),
(430, 158, 41, '2025-03-10', '2025-03-10 11:20:13', '2025-04-28 14:35:10', '2025-03-10 05:50:13'),
(431, 131, 41, '2025-03-10', '2025-03-10 11:29:47', '2025-05-02 10:31:35', '2025-03-10 05:59:47'),
(432, 158, 41, '2025-03-10', '2025-03-10 11:47:37', '2025-04-28 14:35:10', '2025-03-10 06:17:37'),
(433, 131, 41, '2025-03-10', '2025-03-10 11:53:43', '2025-05-02 10:31:35', '2025-03-10 06:23:43'),
(434, 158, 41, '2025-03-10', '2025-03-10 11:59:03', '2025-04-28 14:35:10', '2025-03-10 06:29:03'),
(435, 157, 41, '2025-03-10', '2025-03-10 12:26:09', '2025-04-28 14:32:31', '2025-03-10 06:56:09'),
(436, 131, 41, '2025-03-10', '2025-03-10 14:05:11', '2025-05-02 10:31:35', '2025-03-10 08:35:11'),
(437, 158, 41, '2025-03-10', '2025-03-10 14:05:57', '2025-04-28 14:35:10', '2025-03-10 08:35:57'),
(438, 158, 41, '2025-03-10', '2025-03-10 14:05:57', '2025-04-28 14:35:10', '2025-03-10 08:35:57'),
(439, 131, 41, '2025-03-10', '2025-03-10 14:06:54', '2025-05-02 10:31:35', '2025-03-10 08:36:54'),
(440, 158, 41, '2025-03-10', '2025-03-10 14:07:22', '2025-04-28 14:35:10', '2025-03-10 08:37:22'),
(441, 131, 41, '2025-03-10', '2025-03-10 14:08:36', '2025-05-02 10:31:35', '2025-03-10 08:38:36'),
(442, 131, 41, '2025-03-10', '2025-03-10 14:35:01', '2025-05-02 10:31:35', '2025-03-10 09:05:01'),
(443, 158, 41, '2025-03-10', '2025-03-10 14:39:58', '2025-04-28 14:35:10', '2025-03-10 09:09:58'),
(444, 50, 0, '2025-03-10', '2025-03-10 15:43:02', '2025-05-02 12:02:41', '2025-03-10 10:13:02'),
(445, 131, 41, '2025-03-10', '2025-03-10 15:51:39', '2025-05-02 10:31:35', '2025-03-10 10:21:39'),
(446, 158, 41, '2025-03-10', '2025-03-10 16:04:02', '2025-04-28 14:35:10', '2025-03-10 10:34:02'),
(447, 157, 41, '2025-03-10', '2025-03-10 16:06:52', '2025-04-28 14:32:31', '2025-03-10 10:36:52'),
(448, 131, 41, '2025-03-10', '2025-03-10 16:07:44', '2025-05-02 10:31:35', '2025-03-10 10:37:44'),
(449, 157, 41, '2025-03-10', '2025-03-10 16:10:23', '2025-04-28 14:32:31', '2025-03-10 10:40:23'),
(450, 131, 41, '2025-03-10', '2025-03-10 16:11:49', '2025-05-02 10:31:35', '2025-03-10 10:41:49'),
(451, 157, 41, '2025-03-10', '2025-03-10 16:12:39', '2025-04-28 14:32:31', '2025-03-10 10:42:39'),
(452, 158, 41, '2025-03-10', '2025-03-10 16:14:19', '2025-04-28 14:35:10', '2025-03-10 10:44:19'),
(453, 131, 41, '2025-03-10', '2025-03-10 16:21:40', '2025-05-02 10:31:35', '2025-03-10 10:51:40'),
(454, 131, 41, '2025-03-10', '2025-03-10 16:22:06', '2025-05-02 10:31:35', '2025-03-10 10:52:06'),
(455, 131, 41, '2025-03-10', '2025-03-10 16:23:59', '2025-05-02 10:31:35', '2025-03-10 10:53:59'),
(456, 157, 41, '2025-03-10', '2025-03-10 16:59:04', '2025-04-28 14:32:31', '2025-03-10 11:29:04'),
(457, 131, 41, '2025-03-10', '2025-03-10 17:02:03', '2025-05-02 10:31:35', '2025-03-10 11:32:03'),
(458, 158, 41, '2025-03-10', '2025-03-10 17:05:05', '2025-04-28 14:35:10', '2025-03-10 11:35:05'),
(459, 131, 41, '2025-03-10', '2025-03-10 17:06:25', '2025-05-02 10:31:35', '2025-03-10 11:36:25'),
(460, 131, 41, '2025-03-10', '2025-03-10 17:15:56', '2025-05-02 10:31:35', '2025-03-10 11:45:56'),
(461, 131, 41, '2025-03-10', '2025-03-10 17:19:06', '2025-05-02 10:31:35', '2025-03-10 11:49:06'),
(462, 158, 41, '2025-03-10', '2025-03-10 17:19:49', '2025-04-28 14:35:10', '2025-03-10 11:49:49'),
(463, 157, 41, '2025-03-10', '2025-03-10 17:21:48', '2025-04-28 14:32:31', '2025-03-10 11:51:48'),
(464, 131, 41, '2025-03-10', '2025-03-10 17:23:15', '2025-05-02 10:31:35', '2025-03-10 11:53:15'),
(465, 131, 41, '2025-03-10', '2025-03-10 17:26:52', '2025-05-02 10:31:35', '2025-03-10 11:56:52'),
(466, 158, 41, '2025-03-10', '2025-03-10 17:27:28', '2025-04-28 14:35:10', '2025-03-10 11:57:28'),
(467, 131, 41, '2025-03-10', '2025-03-10 17:27:58', '2025-05-02 10:31:35', '2025-03-10 11:57:58'),
(468, 158, 41, '2025-03-10', '2025-03-10 17:28:53', '2025-04-28 14:35:10', '2025-03-10 11:58:53'),
(469, 131, 41, '2025-03-10', '2025-03-10 17:29:14', '2025-05-02 10:31:35', '2025-03-10 11:59:14'),
(470, 158, 41, '2025-03-10', '2025-03-10 17:33:33', '2025-04-28 14:35:10', '2025-03-10 12:03:33'),
(471, 131, 41, '2025-03-10', '2025-03-10 17:35:13', '2025-05-02 10:31:35', '2025-03-10 12:05:13'),
(472, 158, 41, '2025-03-10', '2025-03-10 17:35:46', '2025-04-28 14:35:10', '2025-03-10 12:05:46'),
(473, 158, 41, '2025-03-10', '2025-03-10 17:35:46', '2025-04-28 14:35:10', '2025-03-10 12:05:46'),
(474, 131, 41, '2025-03-10', '2025-03-10 17:39:25', '2025-05-02 10:31:35', '2025-03-10 12:09:25'),
(475, 131, 41, '2025-03-10', '2025-03-10 17:43:38', '2025-05-02 10:31:35', '2025-03-10 12:13:38'),
(476, 158, 41, '2025-03-10', '2025-03-10 17:47:57', '2025-04-28 14:35:10', '2025-03-10 12:17:57'),
(477, 131, 41, '2025-03-10', '2025-03-10 17:49:16', '2025-05-02 10:31:35', '2025-03-10 12:19:16'),
(478, 158, 41, '2025-03-10', '2025-03-10 17:49:56', '2025-04-28 14:35:10', '2025-03-10 12:19:56'),
(479, 131, 41, '2025-03-10', '2025-03-10 17:50:23', '2025-05-02 10:31:35', '2025-03-10 12:20:23'),
(480, 157, 41, '2025-03-10', '2025-03-10 17:52:21', '2025-04-28 14:32:31', '2025-03-10 12:22:21'),
(481, 131, 41, '2025-03-10', '2025-03-10 17:52:32', '2025-05-02 10:31:35', '2025-03-10 12:22:32'),
(482, 158, 41, '2025-03-10', '2025-03-10 17:53:43', '2025-04-28 14:35:10', '2025-03-10 12:23:43'),
(483, 157, 41, '2025-03-10', '2025-03-10 17:53:58', '2025-04-28 14:32:31', '2025-03-10 12:23:58'),
(484, 131, 41, '2025-03-10', '2025-03-10 17:54:08', '2025-05-02 10:31:35', '2025-03-10 12:24:08'),
(485, 131, 41, '2025-03-10', '2025-03-10 17:54:17', '2025-05-02 10:31:35', '2025-03-10 12:24:17'),
(486, 157, 41, '2025-03-10', '2025-03-10 17:55:28', '2025-04-28 14:32:31', '2025-03-10 12:25:28'),
(487, 131, 41, '2025-03-10', '2025-03-10 17:55:58', '2025-05-02 10:31:35', '2025-03-10 12:25:58'),
(488, 158, 41, '2025-03-10', '2025-03-10 17:55:58', '2025-04-28 14:35:10', '2025-03-10 12:25:58'),
(489, 131, 41, '2025-03-10', '2025-03-10 17:57:02', '2025-05-02 10:31:35', '2025-03-10 12:27:02'),
(490, 131, 41, '2025-03-10', '2025-03-10 17:57:39', '2025-05-02 10:31:35', '2025-03-10 12:27:39'),
(491, 131, 41, '2025-03-10', '2025-03-10 18:00:14', '2025-05-02 10:31:35', '2025-03-10 12:30:14'),
(492, 158, 41, '2025-03-10', '2025-03-10 18:01:13', '2025-04-28 14:35:10', '2025-03-10 12:31:13'),
(493, 158, 41, '2025-03-10', '2025-03-10 18:01:14', '2025-04-28 14:35:10', '2025-03-10 12:31:14'),
(494, 131, 41, '2025-03-10', '2025-03-10 18:03:11', '2025-05-02 10:31:35', '2025-03-10 12:33:11'),
(495, 157, 41, '2025-03-10', '2025-03-10 18:03:16', '2025-04-28 14:32:31', '2025-03-10 12:33:16'),
(496, 131, 41, '2025-03-10', '2025-03-10 18:03:56', '2025-05-02 10:31:35', '2025-03-10 12:33:56'),
(497, 157, 41, '2025-03-10', '2025-03-10 18:34:54', '2025-04-28 14:32:31', '2025-03-10 13:04:54'),
(498, 131, 41, '2025-03-10', '2025-03-10 18:35:41', '2025-05-02 10:31:35', '2025-03-10 13:05:41'),
(499, 157, 41, '2025-03-11', '2025-03-11 09:18:46', '2025-04-28 14:32:31', '2025-03-11 03:48:46'),
(500, 157, 41, '2025-03-11', '2025-03-11 09:43:43', '2025-04-28 14:32:31', '2025-03-11 04:13:43'),
(501, 131, 41, '2025-03-11', '2025-03-11 09:45:41', '2025-05-02 10:31:35', '2025-03-11 04:15:41'),
(502, 131, 41, '2025-03-11', '2025-03-11 09:55:38', '2025-05-02 10:31:35', '2025-03-11 04:25:38'),
(503, 158, 41, '2025-03-11', '2025-03-11 12:02:06', '2025-04-28 14:35:10', '2025-03-11 06:32:06'),
(504, 156, 41, '2025-03-11', '2025-03-11 12:06:20', '2025-03-28 16:32:33', '2025-03-11 06:36:20'),
(505, 157, 41, '2025-03-11', '2025-03-11 12:08:40', '2025-04-28 14:32:31', '2025-03-11 06:38:40'),
(506, 157, 41, '2025-03-11', '2025-03-11 12:14:13', '2025-04-28 14:32:31', '2025-03-11 06:44:13'),
(507, 158, 41, '2025-03-11', '2025-03-11 12:17:13', '2025-04-28 14:35:10', '2025-03-11 06:47:13'),
(508, 158, 41, '2025-03-11', '2025-03-11 12:18:40', '2025-04-28 14:35:10', '2025-03-11 06:48:40'),
(509, 131, 41, '2025-03-11', '2025-03-11 12:40:15', '2025-05-02 10:31:35', '2025-03-11 07:10:15'),
(510, 157, 41, '2025-03-11', '2025-03-11 12:42:01', '2025-04-28 14:32:31', '2025-03-11 07:12:01'),
(511, 158, 41, '2025-03-11', '2025-03-11 12:50:34', '2025-04-28 14:35:10', '2025-03-11 07:20:34'),
(512, 157, 41, '2025-03-11', '2025-03-11 13:02:07', '2025-04-28 14:32:31', '2025-03-11 07:32:07'),
(513, 157, 41, '2025-03-11', '2025-03-11 13:17:29', '2025-04-28 14:32:31', '2025-03-11 07:47:29'),
(514, 157, 41, '2025-03-11', '2025-03-11 14:58:26', '2025-04-28 14:32:31', '2025-03-11 09:28:26'),
(515, 131, 41, '2025-03-11', '2025-03-11 15:03:20', '2025-05-02 10:31:35', '2025-03-11 09:33:20'),
(516, 157, 41, '2025-03-11', '2025-03-11 15:05:08', '2025-04-28 14:32:31', '2025-03-11 09:35:08');
INSERT INTO `user_login_logout` (`id`, `user_id`, `store_id`, `date`, `login_time`, `logout_time`, `created_at`) VALUES
(517, 156, 41, '2025-03-11', '2025-03-11 15:05:34', '2025-03-28 16:32:33', '2025-03-11 09:35:34'),
(518, 157, 41, '2025-03-11', '2025-03-11 15:19:45', '2025-04-28 14:32:31', '2025-03-11 09:49:45'),
(519, 157, 41, '2025-03-11', '2025-03-11 15:22:26', '2025-04-28 14:32:31', '2025-03-11 09:52:26'),
(520, 158, 41, '2025-03-11', '2025-03-11 15:29:08', '2025-04-28 14:35:10', '2025-03-11 09:59:08'),
(521, 131, 41, '2025-03-12', '2025-03-12 09:17:32', '2025-05-02 10:31:35', '2025-03-12 03:47:32'),
(522, 131, 41, '2025-03-12', '2025-03-12 10:50:30', '2025-05-02 10:31:35', '2025-03-12 05:20:30'),
(523, 157, 41, '2025-03-12', '2025-03-12 11:03:03', '2025-04-28 14:32:31', '2025-03-12 05:33:03'),
(524, 158, 41, '2025-03-12', '2025-03-12 11:15:55', '2025-04-28 14:35:10', '2025-03-12 05:45:55'),
(525, 131, 41, '2025-03-12', '2025-03-12 11:16:51', '2025-05-02 10:31:35', '2025-03-12 05:46:51'),
(526, 158, 41, '2025-03-12', '2025-03-12 11:17:58', '2025-04-28 14:35:10', '2025-03-12 05:47:58'),
(527, 131, 41, '2025-03-12', '2025-03-12 15:40:46', '2025-05-02 10:31:35', '2025-03-12 10:10:46'),
(528, 157, 41, '2025-03-12', '2025-03-12 15:48:42', '2025-04-28 14:32:31', '2025-03-12 10:18:42'),
(529, 131, 41, '2025-03-12', '2025-03-12 15:49:21', '2025-05-02 10:31:35', '2025-03-12 10:19:21'),
(530, 156, 41, '2025-03-12', '2025-03-12 15:50:04', '2025-03-28 16:32:33', '2025-03-12 10:20:04'),
(531, 158, 41, '2025-03-12', '2025-03-12 15:52:05', '2025-04-28 14:35:10', '2025-03-12 10:22:05'),
(532, 131, 41, '2025-03-12', '2025-03-12 15:55:59', '2025-05-02 10:31:35', '2025-03-12 10:25:59'),
(533, 158, 41, '2025-03-12', '2025-03-12 15:57:54', '2025-04-28 14:35:10', '2025-03-12 10:27:54'),
(534, 156, 41, '2025-03-12', '2025-03-12 16:08:46', '2025-03-28 16:32:33', '2025-03-12 10:38:46'),
(535, 131, 41, '2025-03-12', '2025-03-12 16:11:25', '2025-05-02 10:31:35', '2025-03-12 10:41:25'),
(536, 156, 41, '2025-03-12', '2025-03-12 16:23:30', '2025-03-28 16:32:33', '2025-03-12 10:53:30'),
(537, 158, 41, '2025-03-12', '2025-03-12 16:23:55', '2025-04-28 14:35:10', '2025-03-12 10:53:55'),
(538, 131, 41, '2025-03-12', '2025-03-12 16:24:57', '2025-05-02 10:31:35', '2025-03-12 10:54:57'),
(539, 158, 41, '2025-03-12', '2025-03-12 16:26:45', '2025-04-28 14:35:10', '2025-03-12 10:56:45'),
(540, 158, 41, '2025-03-12', '2025-03-12 16:46:41', '2025-04-28 14:35:10', '2025-03-12 11:16:41'),
(541, 158, 41, '2025-03-12', '2025-03-12 16:53:03', '2025-04-28 14:35:10', '2025-03-12 11:23:03'),
(542, 156, 41, '2025-03-12', '2025-03-12 16:53:54', '2025-03-28 16:32:33', '2025-03-12 11:23:54'),
(543, 131, 41, '2025-03-12', '2025-03-12 16:54:23', '2025-05-02 10:31:35', '2025-03-12 11:24:23'),
(544, 131, 41, '2025-03-12', '2025-03-12 16:57:17', '2025-05-02 10:31:35', '2025-03-12 11:27:17'),
(545, 158, 41, '2025-03-12', '2025-03-12 17:00:23', '2025-04-28 14:35:10', '2025-03-12 11:30:23'),
(546, 131, 41, '2025-03-13', '2025-03-13 10:29:51', '2025-05-02 10:31:35', '2025-03-13 04:59:51'),
(547, 131, 41, '2025-03-13', '2025-03-13 14:02:54', '2025-05-02 10:31:35', '2025-03-13 08:32:54'),
(548, 158, 41, '2025-03-13', '2025-03-13 14:08:47', '2025-04-28 14:35:10', '2025-03-13 08:38:47'),
(549, 131, 41, '2025-03-13', '2025-03-13 14:10:02', '2025-05-02 10:31:35', '2025-03-13 08:40:02'),
(550, 157, 41, '2025-03-13', '2025-03-13 14:13:15', '2025-04-28 14:32:31', '2025-03-13 08:43:15'),
(551, 156, 41, '2025-03-13', '2025-03-13 14:13:44', '2025-03-28 16:32:33', '2025-03-13 08:43:44'),
(552, 131, 41, '2025-03-13', '2025-03-13 15:08:04', '2025-05-02 10:31:35', '2025-03-13 09:38:04'),
(553, 157, 41, '2025-03-13', '2025-03-13 16:52:58', '2025-04-28 14:32:31', '2025-03-13 11:22:58'),
(554, 158, 41, '2025-03-13', '2025-03-13 17:39:44', '2025-04-28 14:35:10', '2025-03-13 12:09:44'),
(555, 156, 41, '2025-03-13', '2025-03-13 17:40:31', '2025-03-28 16:32:33', '2025-03-13 12:10:31'),
(556, 131, 41, '2025-03-13', '2025-03-13 17:50:30', '2025-05-02 10:31:35', '2025-03-13 12:20:30'),
(557, 131, 41, '2025-03-13', '2025-03-13 17:53:36', '2025-05-02 10:31:35', '2025-03-13 12:23:36'),
(558, 131, 41, '2025-03-13', '2025-03-13 17:55:43', '2025-05-02 10:31:35', '2025-03-13 12:25:43'),
(559, 131, 41, '2025-03-13', '2025-03-13 18:06:06', '2025-05-02 10:31:35', '2025-03-13 12:36:06'),
(560, 156, 41, '2025-03-13', '2025-03-13 18:06:41', '2025-03-28 16:32:33', '2025-03-13 12:36:41'),
(561, 131, 41, '2025-03-13', '2025-03-13 18:52:05', '2025-05-02 10:31:35', '2025-03-13 13:22:05'),
(562, 157, 41, '2025-03-13', '2025-03-13 18:59:02', '2025-04-28 14:32:31', '2025-03-13 13:29:02'),
(563, 156, 41, '2025-03-13', '2025-03-13 18:59:33', '2025-03-28 16:32:33', '2025-03-13 13:29:33'),
(564, 157, 41, '2025-03-13', '2025-03-13 19:00:01', '2025-04-28 14:32:31', '2025-03-13 13:30:01'),
(565, 156, 41, '2025-03-13', '2025-03-13 19:07:34', '2025-03-28 16:32:33', '2025-03-13 13:37:34'),
(566, 131, 41, '2025-03-13', '2025-03-13 19:08:26', '2025-05-02 10:31:35', '2025-03-13 13:38:26'),
(567, 131, 41, '2025-03-14', '2025-03-14 09:17:13', '2025-05-02 10:31:35', '2025-03-14 03:47:13'),
(568, 156, 41, '2025-03-14', '2025-03-14 09:17:57', '2025-03-28 16:32:33', '2025-03-14 03:47:57'),
(569, 131, 41, '2025-03-14', '2025-03-14 09:23:05', '2025-05-02 10:31:35', '2025-03-14 03:53:05'),
(570, 156, 41, '2025-03-14', '2025-03-14 09:23:10', '2025-03-28 16:32:33', '2025-03-14 03:53:10'),
(571, 158, 41, '2025-03-14', '2025-03-14 09:25:17', '2025-04-28 14:35:10', '2025-03-14 03:55:17'),
(572, 157, 41, '2025-03-14', '2025-03-14 09:25:50', '2025-04-28 14:32:31', '2025-03-14 03:55:50'),
(573, 157, 41, '2025-03-14', '2025-03-14 09:28:17', '2025-04-28 14:32:31', '2025-03-14 03:58:17'),
(574, 156, 41, '2025-03-14', '2025-03-14 09:44:19', '2025-03-28 16:32:33', '2025-03-14 04:14:19'),
(575, 158, 41, '2025-03-14', '2025-03-14 09:53:27', '2025-04-28 14:35:10', '2025-03-14 04:23:27'),
(576, 156, 41, '2025-03-14', '2025-03-14 09:54:02', '2025-03-28 16:32:33', '2025-03-14 04:24:02'),
(577, 158, 41, '2025-03-14', '2025-03-14 09:54:54', '2025-04-28 14:35:10', '2025-03-14 04:24:54'),
(578, 158, 41, '2025-03-14', '2025-03-14 09:57:54', '2025-04-28 14:35:10', '2025-03-14 04:27:54'),
(579, 156, 41, '2025-03-14', '2025-03-14 10:00:35', '2025-03-28 16:32:33', '2025-03-14 04:30:35'),
(580, 157, 41, '2025-03-14', '2025-03-14 10:01:02', '2025-04-28 14:32:31', '2025-03-14 04:31:02'),
(581, 158, 41, '2025-03-14', '2025-03-14 10:04:59', '2025-04-28 14:35:10', '2025-03-14 04:34:59'),
(582, 158, 41, '2025-03-14', '2025-03-14 10:05:33', '2025-04-28 14:35:10', '2025-03-14 04:35:33'),
(583, 131, 41, '2025-03-14', '2025-03-14 10:12:52', '2025-05-02 10:31:35', '2025-03-14 04:42:52'),
(584, 131, 41, '2025-03-14', '2025-03-14 10:12:53', '2025-05-02 10:31:35', '2025-03-14 04:42:53'),
(585, 158, 41, '2025-03-14', '2025-03-14 10:14:09', '2025-04-28 14:35:10', '2025-03-14 04:44:09'),
(586, 131, 41, '2025-03-14', '2025-03-14 10:14:55', '2025-05-02 10:31:35', '2025-03-14 04:44:55'),
(587, 156, 41, '2025-03-14', '2025-03-14 10:39:12', '2025-03-28 16:32:33', '2025-03-14 05:09:12'),
(588, 131, 41, '2025-03-14', '2025-03-14 10:53:51', '2025-05-02 10:31:35', '2025-03-14 05:23:51'),
(589, 131, 41, '2025-03-14', '2025-03-14 11:03:37', '2025-05-02 10:31:35', '2025-03-14 05:33:37'),
(590, 131, 41, '2025-03-14', '2025-03-14 11:04:27', '2025-05-02 10:31:35', '2025-03-14 05:34:27'),
(591, 156, 41, '2025-03-14', '2025-03-14 11:20:24', '2025-03-28 16:32:33', '2025-03-14 05:50:24'),
(592, 131, 41, '2025-03-14', '2025-03-14 11:39:30', '2025-05-02 10:31:35', '2025-03-14 06:09:30'),
(593, 131, 41, '2025-03-14', '2025-03-14 12:54:58', '2025-05-02 10:31:35', '2025-03-14 07:24:58'),
(594, 131, 41, '2025-03-14', '2025-03-14 13:02:12', '2025-05-02 10:31:35', '2025-03-14 07:32:12'),
(595, 131, 41, '2025-03-14', '2025-03-14 14:38:39', '2025-05-02 10:31:35', '2025-03-14 09:08:39'),
(596, 50, 0, '2025-03-14', '2025-03-14 14:55:58', '2025-05-02 12:02:41', '2025-03-14 09:25:58'),
(597, 131, 41, '2025-03-14', '2025-03-14 14:58:06', '2025-05-02 10:31:35', '2025-03-14 09:28:06'),
(598, 156, 41, '2025-03-14', '2025-03-14 15:49:06', '2025-03-28 16:32:33', '2025-03-14 10:19:06'),
(599, 158, 41, '2025-03-14', '2025-03-14 15:51:13', '2025-04-28 14:35:10', '2025-03-14 10:21:13'),
(600, 158, 41, '2025-03-14', '2025-03-14 15:54:30', '2025-04-28 14:35:10', '2025-03-14 10:24:30'),
(601, 131, 41, '2025-03-14', '2025-03-14 15:54:49', '2025-05-02 10:31:35', '2025-03-14 10:24:49'),
(602, 131, 41, '2025-03-14', '2025-03-14 15:57:30', '2025-05-02 10:31:35', '2025-03-14 10:27:30'),
(603, 157, 41, '2025-03-14', '2025-03-14 15:58:39', '2025-04-28 14:32:31', '2025-03-14 10:28:39'),
(604, 156, 41, '2025-03-14', '2025-03-14 16:00:14', '2025-03-28 16:32:33', '2025-03-14 10:30:14'),
(605, 131, 41, '2025-03-15', '2025-03-15 09:12:43', '2025-05-02 10:31:35', '2025-03-15 03:42:43'),
(606, 131, 41, '2025-03-15', '2025-03-15 11:18:29', '2025-05-02 10:31:35', '2025-03-15 05:48:29'),
(607, 131, 41, '2025-03-15', '2025-03-15 15:25:20', '2025-05-02 10:31:35', '2025-03-15 09:55:20'),
(608, 50, 0, '2025-03-15', '2025-03-15 15:25:37', '2025-05-02 12:02:41', '2025-03-15 09:55:37'),
(609, 131, 41, '2025-03-15', '2025-03-15 15:27:01', '2025-05-02 10:31:35', '2025-03-15 09:57:01'),
(610, 131, 41, '2025-03-16', '2025-03-16 09:52:06', '2025-05-02 10:31:35', '2025-03-16 04:22:06'),
(611, 131, 41, '2025-03-17', '2025-03-17 06:17:51', '2025-05-02 10:31:35', '2025-03-17 00:47:51'),
(612, 131, 41, '2025-03-17', '2025-03-17 11:26:26', '2025-05-02 10:31:35', '2025-03-17 05:56:26'),
(613, 131, 41, '2025-03-17', '2025-03-17 15:32:32', '2025-05-02 10:31:35', '2025-03-17 10:02:32'),
(614, 156, 41, '2025-03-17', '2025-03-17 15:44:35', '2025-03-28 16:32:33', '2025-03-17 10:14:35'),
(615, 158, 41, '2025-03-17', '2025-03-17 15:45:26', '2025-04-28 14:35:10', '2025-03-17 10:15:26'),
(616, 156, 41, '2025-03-17', '2025-03-17 15:46:48', '2025-03-28 16:32:33', '2025-03-17 10:16:48'),
(617, 131, 41, '2025-03-17', '2025-03-17 15:49:52', '2025-05-02 10:31:35', '2025-03-17 10:19:52'),
(618, 157, 41, '2025-03-17', '2025-03-17 16:17:55', '2025-04-28 14:32:31', '2025-03-17 10:47:55'),
(619, 131, 41, '2025-03-17', '2025-03-17 17:34:31', '2025-05-02 10:31:35', '2025-03-17 12:04:31'),
(620, 156, 41, '2025-03-17', '2025-03-17 17:35:17', '2025-03-28 16:32:33', '2025-03-17 12:05:17'),
(621, 158, 41, '2025-03-17', '2025-03-17 17:35:58', '2025-04-28 14:35:10', '2025-03-17 12:05:58'),
(622, 156, 41, '2025-03-17', '2025-03-17 17:36:36', '2025-03-28 16:32:33', '2025-03-17 12:06:36'),
(623, 158, 41, '2025-03-17', '2025-03-17 17:37:32', '2025-04-28 14:35:10', '2025-03-17 12:07:32'),
(624, 131, 41, '2025-03-17', '2025-03-17 18:56:15', '2025-05-02 10:31:35', '2025-03-17 13:26:15'),
(625, 131, 41, '2025-03-17', '2025-03-17 19:05:42', '2025-05-02 10:31:35', '2025-03-17 13:35:42'),
(626, 131, 41, '2025-03-17', '2025-03-17 19:25:46', '2025-05-02 10:31:35', '2025-03-17 13:55:46'),
(627, 131, 41, '2025-03-18', '2025-03-18 07:45:17', '2025-05-02 10:31:35', '2025-03-18 02:15:17'),
(628, 131, 41, '2025-03-18', '2025-03-18 07:45:46', '2025-05-02 10:31:35', '2025-03-18 02:15:46'),
(629, 131, 41, '2025-03-18', '2025-03-18 09:38:35', '2025-05-02 10:31:35', '2025-03-18 04:08:35'),
(630, 131, 41, '2025-03-18', '2025-03-18 10:11:08', '2025-05-02 10:31:35', '2025-03-18 04:41:08'),
(631, 131, 41, '2025-03-18', '2025-03-18 10:15:33', '2025-05-02 10:31:35', '2025-03-18 04:45:33'),
(632, 131, 41, '2025-03-18', '2025-03-18 10:21:19', '2025-05-02 10:31:35', '2025-03-18 04:51:19'),
(633, 158, 41, '2025-03-18', '2025-03-18 10:24:51', '2025-04-28 14:35:10', '2025-03-18 04:54:51'),
(634, 131, 41, '2025-03-18', '2025-03-18 10:24:53', '2025-05-02 10:31:35', '2025-03-18 04:54:53'),
(635, 131, 41, '2025-03-18', '2025-03-18 10:25:43', '2025-05-02 10:31:35', '2025-03-18 04:55:43'),
(636, 131, 41, '2025-03-18', '2025-03-18 10:36:31', '2025-05-02 10:31:35', '2025-03-18 05:06:31'),
(637, 131, 41, '2025-03-18', '2025-03-18 11:40:54', '2025-05-02 10:31:35', '2025-03-18 06:10:54'),
(638, 131, 41, '2025-03-18', '2025-03-18 11:51:12', '2025-05-02 10:31:35', '2025-03-18 06:21:12'),
(639, 131, 41, '2025-03-18', '2025-03-18 12:46:53', '2025-05-02 10:31:35', '2025-03-18 07:16:53'),
(640, 131, 41, '2025-03-18', '2025-03-18 17:33:50', '2025-05-02 10:31:35', '2025-03-18 12:03:50'),
(641, 131, 41, '2025-03-19', '2025-03-19 09:06:38', '2025-05-02 10:31:35', '2025-03-19 03:36:38'),
(642, 131, 41, '2025-03-19', '2025-03-19 12:31:58', '2025-05-02 10:31:35', '2025-03-19 07:01:58'),
(643, 131, 41, '2025-03-19', '2025-03-19 14:46:56', '2025-05-02 10:31:35', '2025-03-19 09:16:56'),
(644, 131, 41, '2025-03-19', '2025-03-19 15:39:55', '2025-05-02 10:31:35', '2025-03-19 10:09:55'),
(645, 158, 41, '2025-03-19', '2025-03-19 15:49:20', '2025-04-28 14:35:10', '2025-03-19 10:19:20'),
(646, 131, 41, '2025-03-19', '2025-03-19 15:49:30', '2025-05-02 10:31:35', '2025-03-19 10:19:30'),
(647, 131, 41, '2025-03-20', '2025-03-20 09:01:38', '2025-05-02 10:31:35', '2025-03-20 03:31:38'),
(648, 131, 41, '2025-03-20', '2025-03-20 09:07:49', '2025-05-02 10:31:35', '2025-03-20 03:37:49'),
(649, 156, 41, '2025-03-20', '2025-03-20 09:27:24', '2025-03-28 16:32:33', '2025-03-20 03:57:24'),
(650, 158, 41, '2025-03-20', '2025-03-20 09:36:34', '2025-04-28 14:35:10', '2025-03-20 04:06:34'),
(651, 156, 41, '2025-03-20', '2025-03-20 09:37:54', '2025-03-28 16:32:33', '2025-03-20 04:07:54'),
(652, 131, 41, '2025-03-20', '2025-03-20 09:42:52', '2025-05-02 10:31:35', '2025-03-20 04:12:52'),
(653, 131, 41, '2025-03-20', '2025-03-20 10:19:45', '2025-05-02 10:31:35', '2025-03-20 04:49:45'),
(654, 156, 41, '2025-03-20', '2025-03-20 11:00:37', '2025-03-28 16:32:33', '2025-03-20 05:30:37'),
(655, 157, 41, '2025-03-20', '2025-03-20 11:01:15', '2025-04-28 14:32:31', '2025-03-20 05:31:15'),
(656, 131, 41, '2025-03-20', '2025-03-20 11:01:34', '2025-05-02 10:31:35', '2025-03-20 05:31:34'),
(657, 131, 41, '2025-03-20', '2025-03-20 11:04:00', '2025-05-02 10:31:35', '2025-03-20 05:34:00'),
(658, 157, 41, '2025-03-20', '2025-03-20 11:04:12', '2025-04-28 14:32:31', '2025-03-20 05:34:12'),
(659, 131, 41, '2025-03-20', '2025-03-20 11:05:34', '2025-05-02 10:31:35', '2025-03-20 05:35:34'),
(660, 158, 41, '2025-03-20', '2025-03-20 11:10:17', '2025-04-28 14:35:10', '2025-03-20 05:40:17'),
(661, 131, 41, '2025-03-20', '2025-03-20 11:12:36', '2025-05-02 10:31:35', '2025-03-20 05:42:36'),
(662, 158, 41, '2025-03-20', '2025-03-20 11:27:27', '2025-04-28 14:35:10', '2025-03-20 05:57:27'),
(663, 158, 41, '2025-03-20', '2025-03-20 11:33:49', '2025-04-28 14:35:10', '2025-03-20 06:03:49'),
(664, 156, 41, '2025-03-20', '2025-03-20 11:34:25', '2025-03-28 16:32:33', '2025-03-20 06:04:25'),
(665, 131, 41, '2025-03-20', '2025-03-20 11:39:51', '2025-05-02 10:31:35', '2025-03-20 06:09:51'),
(666, 131, 41, '2025-03-20', '2025-03-20 11:54:27', '2025-05-02 10:31:35', '2025-03-20 06:24:27'),
(667, 158, 41, '2025-03-20', '2025-03-20 12:29:21', '2025-04-28 14:35:10', '2025-03-20 06:59:21'),
(668, 131, 41, '2025-03-20', '2025-03-20 12:31:22', '2025-05-02 10:31:35', '2025-03-20 07:01:22'),
(669, 156, 41, '2025-03-20', '2025-03-20 12:32:10', '2025-03-28 16:32:33', '2025-03-20 07:02:10'),
(670, 157, 41, '2025-03-20', '2025-03-20 12:32:27', '2025-04-28 14:32:31', '2025-03-20 07:02:27'),
(671, 131, 41, '2025-03-20', '2025-03-20 12:32:36', '2025-05-02 10:31:35', '2025-03-20 07:02:36'),
(672, 157, 41, '2025-03-20', '2025-03-20 12:33:05', '2025-04-28 14:32:31', '2025-03-20 07:03:05'),
(673, 131, 41, '2025-03-20', '2025-03-20 12:33:41', '2025-05-02 10:31:35', '2025-03-20 07:03:41'),
(674, 156, 41, '2025-03-20', '2025-03-20 15:06:18', '2025-03-28 16:32:33', '2025-03-20 09:36:18'),
(675, 131, 41, '2025-03-20', '2025-03-20 15:06:49', '2025-05-02 10:31:35', '2025-03-20 09:36:49'),
(676, 156, 41, '2025-03-20', '2025-03-20 15:07:18', '2025-03-28 16:32:33', '2025-03-20 09:37:18'),
(677, 131, 41, '2025-03-20', '2025-03-20 15:07:40', '2025-05-02 10:31:35', '2025-03-20 09:37:40'),
(678, 156, 41, '2025-03-20', '2025-03-20 15:09:39', '2025-03-28 16:32:33', '2025-03-20 09:39:39'),
(679, 131, 41, '2025-03-20', '2025-03-20 15:18:09', '2025-05-02 10:31:35', '2025-03-20 09:48:09'),
(680, 131, 41, '2025-03-20', '2025-03-20 16:26:20', '2025-05-02 10:31:35', '2025-03-20 10:56:20'),
(681, 131, 41, '2025-03-21', '2025-03-21 05:54:09', '2025-05-02 10:31:35', '2025-03-21 00:24:09'),
(682, 131, 41, '2025-03-21', '2025-03-21 09:03:58', '2025-05-02 10:31:35', '2025-03-21 03:33:58'),
(683, 131, 41, '2025-03-21', '2025-03-21 09:05:14', '2025-05-02 10:31:35', '2025-03-21 03:35:14'),
(684, 131, 41, '2025-03-21', '2025-03-21 09:39:54', '2025-05-02 10:31:35', '2025-03-21 04:09:54'),
(685, 131, 41, '2025-03-21', '2025-03-21 09:57:23', '2025-05-02 10:31:35', '2025-03-21 04:27:23'),
(686, 131, 41, '2025-03-21', '2025-03-21 10:19:37', '2025-05-02 10:31:35', '2025-03-21 04:49:37'),
(687, 131, 41, '2025-03-21', '2025-03-21 10:57:48', '2025-05-02 10:31:35', '2025-03-21 05:27:48'),
(688, 131, 41, '2025-03-21', '2025-03-21 11:11:51', '2025-05-02 10:31:35', '2025-03-21 05:41:51'),
(689, 131, 41, '2025-03-21', '2025-03-21 11:14:18', '2025-05-02 10:31:35', '2025-03-21 05:44:18'),
(690, 131, 41, '2025-03-21', '2025-03-21 11:16:32', '2025-05-02 10:31:35', '2025-03-21 05:46:32'),
(691, 131, 41, '2025-03-21', '2025-03-21 13:01:48', '2025-05-02 10:31:35', '2025-03-21 07:31:48'),
(692, 131, 41, '2025-03-21', '2025-03-21 13:16:00', '2025-05-02 10:31:35', '2025-03-21 07:46:00'),
(693, 131, 41, '2025-03-21', '2025-03-21 17:12:16', '2025-05-02 10:31:35', '2025-03-21 11:42:16'),
(694, 131, 41, '2025-03-21', '2025-03-21 17:23:50', '2025-05-02 10:31:35', '2025-03-21 11:53:50'),
(695, 50, 0, '2025-03-21', '2025-03-21 17:33:11', '2025-05-02 12:02:41', '2025-03-21 12:03:11'),
(696, 131, 41, '2025-03-21', '2025-03-21 17:39:59', '2025-05-02 10:31:35', '2025-03-21 12:09:59'),
(697, 50, 0, '2025-03-21', '2025-03-21 17:40:08', '2025-05-02 12:02:41', '2025-03-21 12:10:08'),
(698, 131, 41, '2025-03-21', '2025-03-21 18:01:58', '2025-05-02 10:31:35', '2025-03-21 12:31:58'),
(699, 131, 41, '2025-03-22', '2025-03-22 09:24:20', '2025-05-02 10:31:35', '2025-03-22 03:54:20'),
(700, 131, 41, '2025-03-24', '2025-03-24 10:48:47', '2025-05-02 10:31:35', '2025-03-24 05:18:47'),
(701, 131, 41, '2025-03-24', '2025-03-24 11:09:47', '2025-05-02 10:31:35', '2025-03-24 05:39:47'),
(702, 50, 0, '2025-03-25', '2025-03-25 14:24:57', '2025-05-02 12:02:41', '2025-03-25 08:54:57'),
(703, 131, 41, '2025-03-25', '2025-03-25 14:25:07', '2025-05-02 10:31:35', '2025-03-25 08:55:07'),
(704, 131, 41, '2025-03-25', '2025-03-25 15:20:06', '2025-05-02 10:31:35', '2025-03-25 09:50:06'),
(705, 131, 41, '2025-03-27', '2025-03-27 17:11:23', '2025-05-02 10:31:35', '2025-03-27 11:41:23'),
(706, 131, 41, '2025-03-28', '2025-03-28 10:31:47', '2025-05-02 10:31:35', '2025-03-28 05:01:47'),
(707, 131, 41, '2025-03-28', '2025-03-28 11:00:15', '2025-05-02 10:31:35', '2025-03-28 05:30:15'),
(708, 50, 0, '2025-03-28', '2025-03-28 14:47:59', '2025-05-02 12:02:41', '2025-03-28 09:17:59'),
(709, 131, 41, '2025-03-28', '2025-03-28 14:54:24', '2025-05-02 10:31:35', '2025-03-28 09:24:24'),
(710, 131, 41, '2025-03-28', '2025-03-28 15:45:34', '2025-05-02 10:31:35', '2025-03-28 10:15:34'),
(711, 156, 41, '2025-03-28', '2025-03-28 15:46:16', '2025-03-28 16:32:33', '2025-03-28 10:16:16'),
(712, 131, 41, '2025-03-28', '2025-03-28 16:32:40', '2025-05-02 10:31:35', '2025-03-28 11:02:40'),
(713, 131, 41, '2025-03-31', '2025-03-31 14:35:49', '2025-05-02 10:31:35', '2025-03-31 09:05:49'),
(714, 131, 41, '2025-04-01', '2025-04-01 11:36:00', '2025-05-02 10:31:35', '2025-04-01 06:06:00'),
(715, 131, 41, '2025-04-01', '2025-04-01 14:25:12', '2025-05-02 10:31:35', '2025-04-01 08:55:12'),
(716, 131, 41, '2025-04-01', '2025-04-01 14:54:46', '2025-05-02 10:31:35', '2025-04-01 09:24:46'),
(717, 131, 41, '2025-04-01', '2025-04-01 15:33:29', '2025-05-02 10:31:35', '2025-04-01 10:03:29'),
(718, 131, 41, '2025-04-02', '2025-04-02 11:49:53', '2025-05-02 10:31:35', '2025-04-02 06:19:53'),
(719, 131, 41, '2025-04-02', '2025-04-02 18:04:08', '2025-05-02 10:31:35', '2025-04-02 12:34:08'),
(720, 50, 0, '2025-04-19', '2025-04-19 10:59:37', '2025-05-02 12:02:41', '2025-04-19 05:29:37'),
(721, 50, 0, '2025-04-19', '2025-04-19 11:14:42', '2025-05-02 12:02:41', '2025-04-19 05:44:42'),
(722, 131, 41, '2025-04-19', '2025-04-19 11:14:57', '2025-05-02 10:31:35', '2025-04-19 05:44:57'),
(723, 50, 0, '2025-04-19', '2025-04-19 11:22:42', '2025-05-02 12:02:41', '2025-04-19 05:52:42'),
(724, 50, 0, '2025-04-19', '2025-04-19 11:24:40', '2025-05-02 12:02:41', '2025-04-19 05:54:40'),
(725, 50, 0, '2025-04-19', '2025-04-19 11:34:12', '2025-05-02 12:02:41', '2025-04-19 06:04:12'),
(726, 50, 0, '2025-04-19', '2025-04-19 12:24:15', '2025-05-02 12:02:41', '2025-04-19 06:54:15'),
(727, 131, 41, '2025-04-19', '2025-04-19 12:29:38', '2025-05-02 10:31:35', '2025-04-19 06:59:38'),
(728, 50, 0, '2025-04-19', '2025-04-19 12:30:45', '2025-05-02 12:02:41', '2025-04-19 07:00:45'),
(729, 131, 41, '2025-04-19', '2025-04-19 12:54:31', '2025-05-02 10:31:35', '2025-04-19 07:24:31'),
(730, 50, 0, '2025-04-19', '2025-04-19 12:55:21', '2025-05-02 12:02:41', '2025-04-19 07:25:21'),
(731, 50, 0, '2025-04-19', '2025-04-19 14:11:03', '2025-05-02 12:02:41', '2025-04-19 08:41:03'),
(732, 50, 0, '2025-04-21', '2025-04-21 10:39:47', '2025-05-02 12:02:41', '2025-04-21 05:09:47'),
(733, 50, 0, '2025-04-22', '2025-04-22 09:14:34', '2025-05-02 12:02:41', '2025-04-22 03:44:34'),
(734, 131, 41, '2025-04-22', '2025-04-22 17:28:03', '2025-05-02 10:31:35', '2025-04-22 11:58:03'),
(735, 50, 0, '2025-04-22', '2025-04-22 17:29:47', '2025-05-02 12:02:41', '2025-04-22 11:59:47'),
(736, 131, 41, '2025-04-22', '2025-04-22 17:59:20', '2025-05-02 10:31:35', '2025-04-22 12:29:20'),
(737, 50, 0, '2025-04-22', '2025-04-22 18:06:46', '2025-05-02 12:02:41', '2025-04-22 12:36:46'),
(738, 131, 41, '2025-04-22', '2025-04-22 18:10:00', '2025-05-02 10:31:35', '2025-04-22 12:40:00'),
(739, 50, 0, '2025-04-22', '2025-04-22 18:11:25', '2025-05-02 12:02:41', '2025-04-22 12:41:25'),
(740, 50, 0, '2025-04-23', '2025-04-23 09:09:56', '2025-05-02 12:02:41', '2025-04-23 03:39:56'),
(741, 50, 0, '2025-04-24', '2025-04-24 09:07:02', '2025-05-02 12:02:41', '2025-04-24 03:37:02'),
(742, 50, 0, '2025-04-25', '2025-04-25 09:16:28', '2025-05-02 12:02:41', '2025-04-25 03:46:28'),
(743, 50, 0, '2025-04-26', '2025-04-26 09:07:34', '2025-05-02 12:02:41', '2025-04-26 03:37:34'),
(744, 50, 0, '2025-04-28', '2025-04-28 09:09:10', '2025-05-02 12:02:41', '2025-04-28 03:39:10'),
(745, 131, 41, '2025-04-28', '2025-04-28 11:03:47', '2025-05-02 10:31:35', '2025-04-28 05:33:47'),
(746, 50, 0, '2025-04-28', '2025-04-28 11:04:22', '2025-05-02 12:02:41', '2025-04-28 05:34:22'),
(747, 131, 41, '2025-04-28', '2025-04-28 11:04:43', '2025-05-02 10:31:35', '2025-04-28 05:34:43'),
(748, 50, 0, '2025-04-28', '2025-04-28 11:09:40', '2025-05-02 12:02:41', '2025-04-28 05:39:40'),
(749, 131, 41, '2025-04-28', '2025-04-28 11:10:11', '2025-05-02 10:31:35', '2025-04-28 05:40:11'),
(750, 50, 0, '2025-04-28', '2025-04-28 11:42:26', '2025-05-02 12:02:41', '2025-04-28 06:12:26'),
(751, 131, 41, '2025-04-28', '2025-04-28 12:17:07', '2025-05-02 10:31:35', '2025-04-28 06:47:07'),
(752, 50, 0, '2025-04-28', '2025-04-28 12:18:34', '2025-05-02 12:02:41', '2025-04-28 06:48:34'),
(753, 131, 41, '2025-04-28', '2025-04-28 12:18:54', '2025-05-02 10:31:35', '2025-04-28 06:48:54'),
(754, 50, 0, '2025-04-28', '2025-04-28 12:36:46', '2025-05-02 12:02:41', '2025-04-28 07:06:46'),
(755, 131, 41, '2025-04-28', '2025-04-28 12:53:46', '2025-05-02 10:31:35', '2025-04-28 07:23:46'),
(756, 50, 0, '2025-04-28', '2025-04-28 14:15:16', '2025-05-02 12:02:41', '2025-04-28 08:45:16'),
(757, 131, 41, '2025-04-28', '2025-04-28 14:28:56', '2025-05-02 10:31:35', '2025-04-28 08:58:56'),
(758, 131, 41, '2025-04-28', '2025-04-28 14:29:46', '2025-05-02 10:31:35', '2025-04-28 08:59:46'),
(759, 157, 41, '2025-04-28', '2025-04-28 14:32:24', '2025-04-28 14:32:31', '2025-04-28 09:02:24'),
(760, 131, 41, '2025-04-28', '2025-04-28 14:32:40', '2025-05-02 10:31:35', '2025-04-28 09:02:40'),
(761, 158, 41, '2025-04-28', '2025-04-28 14:33:00', '2025-04-28 14:35:10', '2025-04-28 09:03:00'),
(762, 131, 41, '2025-04-28', '2025-04-28 14:35:23', '2025-05-02 10:31:35', '2025-04-28 09:05:23'),
(763, 161, 58, '2025-04-28', '2025-04-28 14:47:37', '2025-04-28 14:47:49', '2025-04-28 09:17:37'),
(764, 161, 58, '2025-04-28', '2025-04-28 14:50:24', '0000-00-00 00:00:00', '2025-04-28 09:20:24'),
(765, 161, 58, '2025-04-28', '2025-04-28 14:51:09', '0000-00-00 00:00:00', '2025-04-28 09:21:09'),
(766, 131, 41, '2025-04-28', '2025-04-28 14:52:37', '2025-05-02 10:31:35', '2025-04-28 09:22:37'),
(767, 50, 0, '2025-04-28', '2025-04-28 14:52:58', '2025-05-02 12:02:41', '2025-04-28 09:22:58'),
(768, 131, 41, '2025-04-28', '2025-04-28 14:55:29', '2025-05-02 10:31:35', '2025-04-28 09:25:29'),
(769, 131, 41, '2025-04-28', '2025-04-28 14:57:12', '2025-05-02 10:31:35', '2025-04-28 09:27:12'),
(770, 50, 0, '2025-04-28', '2025-04-28 15:08:09', '2025-05-02 12:02:41', '2025-04-28 09:38:09'),
(771, 161, 58, '2025-04-28', '2025-04-28 15:12:08', '0000-00-00 00:00:00', '2025-04-28 09:42:08'),
(772, 131, 41, '2025-04-28', '2025-04-28 15:13:36', '2025-05-02 10:31:35', '2025-04-28 09:43:36'),
(773, 161, 58, '2025-04-28', '2025-04-28 15:15:13', '0000-00-00 00:00:00', '2025-04-28 09:45:13'),
(774, 161, 58, '2025-04-28', '2025-04-28 15:18:06', '0000-00-00 00:00:00', '2025-04-28 09:48:06'),
(775, 176, 64, '2025-04-28', '2025-04-28 15:20:02', '2025-05-02 15:00:38', '2025-04-28 09:50:02'),
(776, 50, 0, '2025-04-28', '2025-04-28 15:24:34', '2025-05-02 12:02:41', '2025-04-28 09:54:34'),
(777, 50, 0, '2025-04-28', '2025-04-28 15:27:56', '2025-05-02 12:02:41', '2025-04-28 09:57:56'),
(778, 131, 41, '2025-04-28', '2025-04-28 15:28:53', '2025-05-02 10:31:35', '2025-04-28 09:58:53'),
(779, 176, 64, '2025-04-28', '2025-04-28 15:29:02', '2025-05-02 15:00:38', '2025-04-28 09:59:02'),
(780, 176, 64, '2025-04-28', '2025-04-28 15:29:46', '2025-05-02 15:00:38', '2025-04-28 09:59:46'),
(781, 176, 64, '2025-04-28', '2025-04-28 15:31:03', '2025-05-02 15:00:38', '2025-04-28 10:01:03'),
(782, 178, 64, '2025-04-28', '2025-04-28 15:32:38', '2025-04-30 18:00:24', '2025-04-28 10:02:38'),
(783, 176, 64, '2025-04-28', '2025-04-28 15:33:08', '2025-05-02 15:00:38', '2025-04-28 10:03:08'),
(784, 176, 64, '2025-04-28', '2025-04-28 15:49:53', '2025-05-02 15:00:38', '2025-04-28 10:19:53'),
(785, 50, 0, '2025-04-28', '2025-04-28 15:56:37', '2025-05-02 12:02:41', '2025-04-28 10:26:37'),
(786, 131, 41, '2025-04-28', '2025-04-28 16:23:43', '2025-05-02 10:31:35', '2025-04-28 10:53:43'),
(787, 50, 0, '2025-04-28', '2025-04-28 16:29:31', '2025-05-02 12:02:41', '2025-04-28 10:59:31'),
(788, 176, 64, '2025-04-28', '2025-04-28 16:29:51', '2025-05-02 15:00:38', '2025-04-28 10:59:51'),
(789, 50, 0, '2025-04-28', '2025-04-28 17:01:11', '2025-05-02 12:02:41', '2025-04-28 11:31:11'),
(790, 131, 41, '2025-04-28', '2025-04-28 17:40:14', '2025-05-02 10:31:35', '2025-04-28 12:10:14'),
(791, 176, 64, '2025-04-28', '2025-04-28 17:41:22', '2025-05-02 15:00:38', '2025-04-28 12:11:22'),
(792, 176, 64, '2025-04-29', '2025-04-29 10:17:24', '2025-05-02 15:00:38', '2025-04-29 04:47:24'),
(793, 176, 64, '2025-04-29', '2025-04-29 11:33:09', '2025-05-02 15:00:38', '2025-04-29 06:03:09'),
(794, 50, 0, '2025-04-29', '2025-04-29 11:53:33', '2025-05-02 12:02:41', '2025-04-29 06:23:33'),
(795, 176, 64, '2025-04-29', '2025-04-29 12:00:13', '2025-05-02 15:00:38', '2025-04-29 06:30:13'),
(796, 50, 0, '2025-04-29', '2025-04-29 12:00:29', '2025-05-02 12:02:41', '2025-04-29 06:30:29'),
(797, 50, 0, '2025-04-29', '2025-04-29 12:05:17', '2025-05-02 12:02:41', '2025-04-29 06:35:17'),
(798, 176, 64, '2025-04-29', '2025-04-29 12:06:38', '2025-05-02 15:00:38', '2025-04-29 06:36:38'),
(799, 50, 0, '2025-04-29', '2025-04-29 12:13:42', '2025-05-02 12:02:41', '2025-04-29 06:43:42'),
(800, 176, 64, '2025-04-29', '2025-04-29 12:14:25', '2025-05-02 15:00:38', '2025-04-29 06:44:25'),
(801, 50, 0, '2025-04-29', '2025-04-29 12:20:06', '2025-05-02 12:02:41', '2025-04-29 06:50:06'),
(802, 50, 0, '2025-04-29', '2025-04-29 14:22:42', '2025-05-02 12:02:41', '2025-04-29 08:52:42'),
(803, 50, 0, '2025-04-29', '2025-04-29 15:08:09', '2025-05-02 12:02:41', '2025-04-29 09:38:09'),
(804, 176, 64, '2025-04-29', '2025-04-29 15:09:25', '2025-05-02 15:00:38', '2025-04-29 09:39:25'),
(805, 50, 0, '2025-04-29', '2025-04-29 15:13:19', '2025-05-02 12:02:41', '2025-04-29 09:43:19'),
(806, 176, 64, '2025-04-29', '2025-04-29 15:55:59', '2025-05-02 15:00:38', '2025-04-29 10:25:59'),
(807, 50, 0, '2025-04-29', '2025-04-29 15:58:33', '2025-05-02 12:02:41', '2025-04-29 10:28:33'),
(808, 131, 41, '2025-04-29', '2025-04-29 15:59:04', '2025-05-02 10:31:35', '2025-04-29 10:29:04'),
(809, 176, 64, '2025-04-29', '2025-04-29 15:59:50', '2025-05-02 15:00:38', '2025-04-29 10:29:50'),
(810, 50, 0, '2025-04-29', '2025-04-29 16:00:13', '2025-05-02 12:02:41', '2025-04-29 10:30:13'),
(811, 176, 64, '2025-04-29', '2025-04-29 16:00:34', '2025-05-02 15:00:38', '2025-04-29 10:30:34'),
(812, 176, 64, '2025-04-29', '2025-04-29 16:19:15', '2025-05-02 15:00:38', '2025-04-29 10:49:15'),
(813, 176, 64, '2025-04-29', '2025-04-29 16:20:03', '2025-05-02 15:00:38', '2025-04-29 10:50:03'),
(814, 176, 64, '2025-04-29', '2025-04-29 16:22:45', '2025-05-02 15:00:38', '2025-04-29 10:52:45'),
(815, 176, 64, '2025-04-29', '2025-04-29 16:28:23', '2025-05-02 15:00:38', '2025-04-29 10:58:23'),
(816, 176, 64, '2025-04-29', '2025-04-29 17:00:35', '2025-05-02 15:00:38', '2025-04-29 11:30:35'),
(817, 178, 64, '2025-04-29', '2025-04-29 17:03:01', '2025-04-30 18:00:24', '2025-04-29 11:33:01'),
(818, 178, 64, '2025-04-29', '2025-04-29 17:03:49', '2025-04-30 18:00:24', '2025-04-29 11:33:49'),
(819, 176, 64, '2025-04-29', '2025-04-29 17:05:32', '2025-05-02 15:00:38', '2025-04-29 11:35:32'),
(820, 176, 64, '2025-04-29', '2025-04-29 17:11:05', '2025-05-02 15:00:38', '2025-04-29 11:41:05'),
(821, 50, 0, '2025-04-29', '2025-04-29 17:24:57', '2025-05-02 12:02:41', '2025-04-29 11:54:57'),
(822, 176, 64, '2025-04-29', '2025-04-29 17:59:58', '2025-05-02 15:00:38', '2025-04-29 12:29:58'),
(823, 50, 0, '2025-04-29', '2025-04-29 18:00:22', '2025-05-02 12:02:41', '2025-04-29 12:30:22'),
(824, 50, 0, '2025-04-30', '2025-04-30 09:29:44', '2025-05-02 12:02:41', '2025-04-30 03:59:44'),
(825, 176, 64, '2025-04-30', '2025-04-30 09:39:45', '2025-05-02 15:00:38', '2025-04-30 04:09:45'),
(826, 50, 0, '2025-04-30', '2025-04-30 09:40:31', '2025-05-02 12:02:41', '2025-04-30 04:10:31'),
(827, 176, 64, '2025-04-30', '2025-04-30 10:49:26', '2025-05-02 15:00:38', '2025-04-30 05:19:26'),
(828, 50, 0, '2025-04-30', '2025-04-30 10:56:58', '2025-05-02 12:02:41', '2025-04-30 05:26:58'),
(829, 131, 41, '2025-04-30', '2025-04-30 14:11:12', '2025-05-02 10:31:35', '2025-04-30 08:41:12'),
(830, 176, 64, '2025-04-30', '2025-04-30 14:11:28', '2025-05-02 15:00:38', '2025-04-30 08:41:28'),
(831, 50, 0, '2025-04-30', '2025-04-30 14:15:36', '2025-05-02 12:02:41', '2025-04-30 08:45:36'),
(832, 176, 64, '2025-04-30', '2025-04-30 14:28:50', '2025-05-02 15:00:38', '2025-04-30 08:58:50'),
(833, 50, 0, '2025-04-30', '2025-04-30 14:29:01', '2025-05-02 12:02:41', '2025-04-30 08:59:01'),
(834, 131, 41, '2025-04-30', '2025-04-30 14:52:25', '2025-05-02 10:31:35', '2025-04-30 09:22:25'),
(835, 176, 64, '2025-04-30', '2025-04-30 14:52:35', '2025-05-02 15:00:38', '2025-04-30 09:22:35'),
(836, 50, 0, '2025-04-30', '2025-04-30 15:04:28', '2025-05-02 12:02:41', '2025-04-30 09:34:28'),
(837, 131, 41, '2025-04-30', '2025-04-30 15:28:57', '2025-05-02 10:31:35', '2025-04-30 09:58:57'),
(838, 176, 64, '2025-04-30', '2025-04-30 15:29:08', '2025-05-02 15:00:38', '2025-04-30 09:59:08'),
(839, 50, 0, '2025-04-30', '2025-04-30 16:45:41', '2025-05-02 12:02:41', '2025-04-30 11:15:41'),
(840, 176, 64, '2025-04-30', '2025-04-30 16:46:36', '2025-05-02 15:00:38', '2025-04-30 11:16:36'),
(841, 178, 64, '2025-04-30', '2025-04-30 16:48:27', '2025-04-30 18:00:24', '2025-04-30 11:18:27'),
(842, 178, 64, '2025-04-30', '2025-04-30 16:49:09', '2025-04-30 18:00:24', '2025-04-30 11:19:09'),
(843, 50, 0, '2025-04-30', '2025-04-30 16:56:01', '2025-05-02 12:02:41', '2025-04-30 11:26:01'),
(844, 176, 64, '2025-04-30', '2025-04-30 16:57:49', '2025-05-02 15:00:38', '2025-04-30 11:27:49'),
(845, 176, 64, '2025-04-30', '2025-04-30 16:58:31', '2025-05-02 15:00:38', '2025-04-30 11:28:31'),
(846, 178, 64, '2025-04-30', '2025-04-30 16:59:29', '2025-04-30 18:00:24', '2025-04-30 11:29:29'),
(847, 176, 64, '2025-04-30', '2025-04-30 17:25:05', '2025-05-02 15:00:38', '2025-04-30 11:55:05'),
(848, 176, 64, '2025-04-30', '2025-04-30 17:34:38', '2025-05-02 15:00:38', '2025-04-30 12:04:38'),
(849, 178, 64, '2025-04-30', '2025-04-30 17:35:11', '2025-04-30 18:00:24', '2025-04-30 12:05:11'),
(850, 176, 64, '2025-04-30', '2025-04-30 17:48:03', '2025-05-02 15:00:38', '2025-04-30 12:18:03'),
(851, 178, 64, '2025-04-30', '2025-04-30 17:48:23', '2025-04-30 18:00:24', '2025-04-30 12:18:23'),
(852, 176, 64, '2025-04-30', '2025-04-30 18:00:36', '2025-05-02 15:00:38', '2025-04-30 12:30:36'),
(853, 50, 0, '2025-05-02', '2025-05-02 09:13:22', '2025-05-02 12:02:41', '2025-05-02 03:43:22'),
(854, 50, 0, '2025-05-02', '2025-05-02 10:16:37', '2025-05-02 12:02:41', '2025-05-02 04:46:37'),
(855, 131, 41, '2025-05-02', '2025-05-02 10:30:46', '2025-05-02 10:31:35', '2025-05-02 05:00:46'),
(856, 176, 64, '2025-05-02', '2025-05-02 10:31:43', '2025-05-02 15:00:38', '2025-05-02 05:01:43'),
(857, 50, 0, '2025-05-02', '2025-05-02 10:47:53', '2025-05-02 12:02:41', '2025-05-02 05:17:53'),
(858, 176, 64, '2025-05-02', '2025-05-02 10:50:26', '2025-05-02 15:00:38', '2025-05-02 05:20:26'),
(859, 50, 0, '2025-05-02', '2025-05-02 11:46:29', '2025-05-02 12:02:41', '2025-05-02 06:16:29'),
(860, 50, 0, '2025-05-02', '2025-05-02 11:58:28', '2025-05-02 12:02:41', '2025-05-02 06:28:28'),
(861, 50, 0, '2025-05-02', '2025-05-02 12:00:28', '2025-05-02 12:02:41', '2025-05-02 06:30:28'),
(862, 50, 0, '2025-05-02', '2025-05-02 12:01:41', '2025-05-02 12:02:41', '2025-05-02 06:31:41'),
(863, 131, 41, '2025-05-02', '2025-05-02 12:02:47', '0000-00-00 00:00:00', '2025-05-02 06:32:47'),
(864, 131, 41, '2025-05-02', '2025-05-02 12:11:59', '0000-00-00 00:00:00', '2025-05-02 06:41:59'),
(865, 176, 64, '2025-05-02', '2025-05-02 12:15:25', '2025-05-02 15:00:38', '2025-05-02 06:45:25'),
(866, 176, 64, '2025-05-02', '2025-05-02 14:27:47', '2025-05-02 15:00:38', '2025-05-02 08:57:47'),
(867, 176, 64, '2025-05-02', '2025-05-02 15:00:47', '0000-00-00 00:00:00', '2025-05-02 09:30:47'),
(868, 176, 64, '2025-05-02', '2025-05-02 15:06:16', '0000-00-00 00:00:00', '2025-05-02 09:36:16'),
(869, 176, 64, '2025-05-02', '2025-05-02 15:07:15', '0000-00-00 00:00:00', '2025-05-02 09:37:15'),
(870, 176, 1, '2025-05-02', '2025-05-02 15:09:41', '0000-00-00 00:00:00', '2025-05-02 09:39:41'),
(871, 176, 1, '2025-05-02', '2025-05-02 15:12:34', '0000-00-00 00:00:00', '2025-05-02 09:42:34'),
(872, 176, 1, '2025-05-02', '2025-05-02 15:59:05', '0000-00-00 00:00:00', '2025-05-02 10:29:05'),
(873, 176, 1, '2025-05-02', '2025-05-02 16:08:11', '0000-00-00 00:00:00', '2025-05-02 10:38:11'),
(874, 176, 1, '2025-05-02', '2025-05-02 16:09:39', '0000-00-00 00:00:00', '2025-05-02 10:39:39'),
(875, 176, 1, '2025-05-02', '2025-05-02 16:11:57', '0000-00-00 00:00:00', '2025-05-02 10:41:57'),
(876, 176, 1, '2025-05-02', '2025-05-02 16:19:02', '0000-00-00 00:00:00', '2025-05-02 10:49:02'),
(877, 176, 1, '2025-05-02', '2025-05-02 17:04:10', '0000-00-00 00:00:00', '2025-05-02 11:34:10'),
(878, 176, 1, '2025-05-02', '2025-05-02 17:11:12', '0000-00-00 00:00:00', '2025-05-02 11:41:12'),
(879, 176, 1, '2025-05-03', '2025-05-03 09:15:21', '0000-00-00 00:00:00', '2025-05-03 03:45:21'),
(880, 176, 1, '2025-05-03', '2025-05-03 12:25:52', '0000-00-00 00:00:00', '2025-05-03 06:55:52'),
(881, 176, 1, '2025-05-03', '2025-05-03 15:32:12', '0000-00-00 00:00:00', '2025-05-03 10:02:12'),
(882, 176, 1, '2025-05-03', '2025-05-03 17:12:38', '0000-00-00 00:00:00', '2025-05-03 11:42:38'),
(883, 176, 1, '2025-05-03', '2025-05-03 17:13:07', '0000-00-00 00:00:00', '2025-05-03 11:43:07'),
(884, 176, 1, '2025-05-05', '2025-05-05 09:14:14', '0000-00-00 00:00:00', '2025-05-05 03:44:14'),
(885, 176, 1, '2025-05-05', '2025-05-05 09:23:41', '0000-00-00 00:00:00', '2025-05-05 03:53:41'),
(886, 190, 1, '2025-05-05', '2025-05-05 11:18:03', '0000-00-00 00:00:00', '2025-05-05 05:48:03'),
(887, 190, 1, '2025-05-05', '2025-05-05 11:20:27', '0000-00-00 00:00:00', '2025-05-05 05:50:27'),
(888, 190, 1, '2025-05-05', '2025-05-05 11:22:58', '0000-00-00 00:00:00', '2025-05-05 05:52:58'),
(889, 190, 1, '2025-05-05', '2025-05-05 11:23:33', '0000-00-00 00:00:00', '2025-05-05 05:53:33'),
(890, 190, 1, '2025-05-05', '2025-05-05 11:24:49', '0000-00-00 00:00:00', '2025-05-05 05:54:49'),
(891, 190, 1, '2025-05-05', '2025-05-05 11:26:53', '0000-00-00 00:00:00', '2025-05-05 05:56:53'),
(892, 176, 1, '2025-05-05', '2025-05-05 11:27:25', '0000-00-00 00:00:00', '2025-05-05 05:57:25'),
(893, 190, 1, '2025-05-05', '2025-05-05 11:30:56', '0000-00-00 00:00:00', '2025-05-05 06:00:56'),
(894, 190, 1, '2025-05-05', '2025-05-05 11:31:17', '0000-00-00 00:00:00', '2025-05-05 06:01:17'),
(895, 176, 1, '2025-05-05', '2025-05-05 11:35:27', '0000-00-00 00:00:00', '2025-05-05 06:05:27'),
(896, 176, 1, '2025-05-05', '2025-05-05 15:50:41', '0000-00-00 00:00:00', '2025-05-05 10:20:41'),
(897, 176, 1, '2025-05-05', '2025-05-05 16:09:26', '0000-00-00 00:00:00', '2025-05-05 10:39:26'),
(898, 176, 1, '2025-05-06', '2025-05-06 14:20:07', '0000-00-00 00:00:00', '2025-05-06 08:50:07'),
(899, 176, 1, '2025-05-07', '2025-05-07 14:38:14', '0000-00-00 00:00:00', '2025-05-07 09:08:14'),
(900, 176, 1, '2025-05-08', '2025-05-08 09:25:11', '0000-00-00 00:00:00', '2025-05-08 03:55:11'),
(901, 176, 1, '2025-05-08', '2025-05-08 14:15:18', '0000-00-00 00:00:00', '2025-05-08 08:45:18'),
(902, 176, 1, '2025-05-09', '2025-05-09 09:16:40', '0000-00-00 00:00:00', '2025-05-09 03:46:40'),
(903, 190, 1, '2025-05-09', '2025-05-09 09:29:22', '0000-00-00 00:00:00', '2025-05-09 03:59:22'),
(904, 190, 1, '2025-05-09', '2025-05-09 09:30:52', '0000-00-00 00:00:00', '2025-05-09 04:00:52'),
(905, 176, 1, '2025-05-09', '2025-05-09 09:33:53', '0000-00-00 00:00:00', '2025-05-09 04:03:53'),
(906, 176, 1, '2025-05-09', '2025-05-09 10:39:28', '0000-00-00 00:00:00', '2025-05-09 05:09:28'),
(907, 176, 1, '2025-05-09', '2025-05-09 10:52:35', '0000-00-00 00:00:00', '2025-05-09 05:22:35'),
(908, 176, 1, '2025-05-12', '2025-05-12 09:13:45', '0000-00-00 00:00:00', '2025-05-12 03:43:45'),
(909, 176, 1, '2025-05-14', '2025-05-14 09:20:46', '0000-00-00 00:00:00', '2025-05-14 03:50:46'),
(910, 176, 1, '2025-05-15', '2025-05-15 09:19:04', '0000-00-00 00:00:00', '2025-05-15 03:49:04'),
(911, 176, 1, '2025-05-15', '2025-05-15 14:48:55', '0000-00-00 00:00:00', '2025-05-15 09:18:55'),
(912, 176, 1, '2025-05-15', '2025-05-15 17:30:39', '0000-00-00 00:00:00', '2025-05-15 12:00:39'),
(913, 176, 1, '2025-05-16', '2025-05-16 09:12:13', '0000-00-00 00:00:00', '2025-05-16 03:42:13'),
(914, 176, 1, '2025-05-17', '2025-05-17 09:20:07', '0000-00-00 00:00:00', '2025-05-17 03:50:07'),
(915, 176, 1, '2025-05-19', '2025-05-19 18:14:22', '0000-00-00 00:00:00', '2025-05-19 12:44:22'),
(916, 176, 1, '2025-05-20', '2025-05-20 18:08:18', '0000-00-00 00:00:00', '2025-05-20 12:38:18'),
(917, 176, 1, '2025-05-21', '2025-05-21 10:38:24', '0000-00-00 00:00:00', '2025-05-21 05:08:24'),
(918, 176, 1, '2025-05-22', '2025-05-22 12:41:54', '0000-00-00 00:00:00', '2025-05-22 07:11:54'),
(919, 176, 1, '2025-05-23', '2025-05-23 14:03:03', '0000-00-00 00:00:00', '2025-05-23 08:33:03'),
(920, 176, 1, '2025-05-24', '2025-05-24 09:36:42', '0000-00-00 00:00:00', '2025-05-24 04:06:42'),
(921, 176, 1, '2025-05-24', '2025-05-24 10:40:10', '0000-00-00 00:00:00', '2025-05-24 05:10:10'),
(922, 176, 1, '2025-05-24', '2025-05-24 11:41:13', '0000-00-00 00:00:00', '2025-05-24 06:11:13'),
(923, 176, 1, '2025-05-26', '2025-05-26 09:37:29', '0000-00-00 00:00:00', '2025-05-26 04:07:29'),
(924, 176, 1, '2025-05-26', '2025-05-26 17:02:19', '0000-00-00 00:00:00', '2025-05-26 11:32:19'),
(925, 176, 1, '2025-05-29', '2025-05-29 10:43:39', '0000-00-00 00:00:00', '2025-05-29 05:13:39'),
(926, 176, 1, '2025-05-30', '2025-05-30 09:32:34', '0000-00-00 00:00:00', '2025-05-30 04:02:34'),
(927, 176, 1, '2025-05-30', '2025-05-30 16:15:47', '0000-00-00 00:00:00', '2025-05-30 10:45:47'),
(928, 176, 1, '2025-05-31', '2025-05-31 09:26:18', '0000-00-00 00:00:00', '2025-05-31 03:56:18'),
(929, 176, 1, '2025-05-31', '2025-05-31 12:11:30', '0000-00-00 00:00:00', '2025-05-31 06:41:30'),
(930, 176, 1, '2025-06-02', '2025-06-02 15:56:33', '0000-00-00 00:00:00', '2025-06-02 10:26:33'),
(931, 176, 1, '2025-06-03', '2025-06-03 12:53:17', '0000-00-00 00:00:00', '2025-06-03 07:23:17'),
(932, 176, 1, '2025-06-03', '2025-06-03 13:14:52', '0000-00-00 00:00:00', '2025-06-03 07:44:52'),
(933, 176, 1, '2025-06-03', '2025-06-03 15:26:40', '0000-00-00 00:00:00', '2025-06-03 09:56:40'),
(934, 176, 1, '2025-06-03', '2025-06-03 15:37:47', '0000-00-00 00:00:00', '2025-06-03 10:07:47'),
(935, 176, 1, '2025-06-04', '2025-06-04 15:34:51', '0000-00-00 00:00:00', '2025-06-04 10:04:51'),
(936, 176, 1, '2025-06-09', '2025-06-09 15:20:22', '0000-00-00 00:00:00', '2025-06-09 09:50:22'),
(937, 176, 1, '2025-06-09', '2025-06-09 17:55:59', '0000-00-00 00:00:00', '2025-06-09 12:25:59'),
(938, 176, 1, '2025-06-10', '2025-06-10 12:16:28', '0000-00-00 00:00:00', '2025-06-10 06:46:28'),
(939, 176, 1, '2025-06-11', '2025-06-11 10:16:20', '0000-00-00 00:00:00', '2025-06-11 17:16:20'),
(940, 176, 1, '2025-06-11', '2025-06-11 11:42:35', '0000-00-00 00:00:00', '2025-06-11 18:42:35'),
(941, 176, 1, '2025-06-11', '2025-06-11 12:50:28', '0000-00-00 00:00:00', '2025-06-11 19:50:28'),
(942, 176, 1, '2025-06-11', '2025-06-11 14:08:02', '0000-00-00 00:00:00', '2025-06-11 21:08:02'),
(943, 176, 1, '2025-06-11', '2025-06-11 14:32:42', '0000-00-00 00:00:00', '2025-06-11 21:32:42'),
(944, 176, 1, '2025-06-11', '2025-06-11 14:45:20', '0000-00-00 00:00:00', '2025-06-11 21:45:20'),
(945, 176, 1, '2025-06-11', '2025-06-11 14:51:09', '0000-00-00 00:00:00', '2025-06-11 21:51:09'),
(946, 176, 1, '2025-06-11', '2025-06-11 15:26:35', '0000-00-00 00:00:00', '2025-06-11 22:26:35'),
(947, 176, 1, '2025-06-11', '2025-06-11 15:30:47', '0000-00-00 00:00:00', '2025-06-11 22:30:47'),
(948, 176, 1, '2025-06-11', '2025-06-11 15:43:00', '0000-00-00 00:00:00', '2025-06-11 22:43:00'),
(949, 176, 1, '2025-06-11', '2025-06-11 15:45:28', '0000-00-00 00:00:00', '2025-06-11 22:45:28'),
(950, 176, 1, '2025-06-11', '2025-06-11 16:56:49', '0000-00-00 00:00:00', '2025-06-11 23:56:49'),
(951, 176, 1, '2025-06-11', '2025-06-11 17:24:49', '0000-00-00 00:00:00', '2025-06-12 00:24:49'),
(952, 176, 1, '2025-06-11', '2025-06-11 21:40:27', '0000-00-00 00:00:00', '2025-06-12 04:40:27'),
(953, 176, 1, '2025-06-11', '2025-06-11 22:09:52', '0000-00-00 00:00:00', '2025-06-12 05:09:52'),
(954, 176, 1, '2025-06-12', '2025-06-12 09:42:11', '0000-00-00 00:00:00', '2025-06-12 16:42:11'),
(955, 176, 1, '2025-06-12', '2025-06-12 10:19:18', '0000-00-00 00:00:00', '2025-06-12 17:19:18'),
(956, 176, 1, '2025-06-12', '2025-06-12 12:08:54', '0000-00-00 00:00:00', '2025-06-12 19:08:54'),
(957, 176, 1, '2025-06-26', '2025-06-26 17:59:29', '0000-00-00 00:00:00', '2025-06-27 00:59:29'),
(958, 176, 1, '2025-06-30', '2025-06-30 12:10:02', '0000-00-00 00:00:00', '2025-06-30 19:10:02'),
(959, 176, 1, '2025-07-01', '2025-07-01 13:16:14', '0000-00-00 00:00:00', '2025-07-01 20:16:14'),
(960, 176, 1, '2025-07-01', '2025-07-01 15:17:04', '0000-00-00 00:00:00', '2025-07-01 22:17:04'),
(961, 176, 1, '2025-07-02', '2025-07-02 09:37:36', '0000-00-00 00:00:00', '2025-07-02 16:37:36'),
(962, 176, 1, '2025-07-02', '2025-07-02 17:19:44', '0000-00-00 00:00:00', '2025-07-03 00:19:44'),
(963, 176, 1, '2025-07-03', '2025-07-03 11:00:19', '0000-00-00 00:00:00', '2025-07-03 18:00:19'),
(964, 176, 1, '2025-07-03', '2025-07-03 11:11:07', '0000-00-00 00:00:00', '2025-07-03 18:11:07'),
(965, 176, 1, '2025-07-03', '2025-07-03 11:40:00', '0000-00-00 00:00:00', '2025-07-03 18:40:00'),
(966, 176, 1, '2025-07-08', '2025-07-08 09:07:44', '0000-00-00 00:00:00', '2025-07-08 16:07:44'),
(967, 176, 1, '2025-07-08', '2025-07-08 09:27:30', '0000-00-00 00:00:00', '2025-07-08 16:27:30'),
(968, 176, 1, '2025-07-08', '2025-07-08 09:33:37', '0000-00-00 00:00:00', '2025-07-08 16:33:37'),
(969, 176, 1, '2025-07-08', '2025-07-08 18:48:38', '0000-00-00 00:00:00', '2025-07-09 01:48:38'),
(970, 176, 1, '2025-07-08', '2025-07-08 18:49:50', '0000-00-00 00:00:00', '2025-07-09 01:49:50'),
(971, 176, 1, '2025-07-08', '2025-07-08 18:51:11', '0000-00-00 00:00:00', '2025-07-09 01:51:11'),
(972, 176, 1, '2025-07-11', '2025-07-11 14:16:33', '0000-00-00 00:00:00', '2025-07-11 21:16:33'),
(973, 176, 1, '2025-07-11', '2025-07-11 17:06:13', '0000-00-00 00:00:00', '2025-07-12 00:06:13'),
(974, 176, 1, '2025-07-14', '2025-07-14 10:23:39', '0000-00-00 00:00:00', '2025-07-14 17:23:39'),
(975, 176, 1, '2025-07-16', '2025-07-16 10:13:46', '0000-00-00 00:00:00', '2025-07-16 17:13:46'),
(976, 176, 1, '2025-07-16', '2025-07-16 12:42:57', '0000-00-00 00:00:00', '2025-07-16 19:42:57'),
(977, 176, 1, '2025-07-16', '2025-07-16 15:19:33', '0000-00-00 00:00:00', '2025-07-16 22:19:33'),
(978, 176, 1, '2025-07-16', '2025-07-16 17:18:26', '0000-00-00 00:00:00', '2025-07-17 00:18:26'),
(979, 176, 1, '2025-07-16', '2025-07-16 18:21:22', '0000-00-00 00:00:00', '2025-07-17 01:21:22'),
(980, 176, 1, '2025-07-17', '2025-07-17 11:06:10', '0000-00-00 00:00:00', '2025-07-17 18:06:10'),
(981, 176, 1, '2025-07-17', '2025-07-17 17:28:13', '0000-00-00 00:00:00', '2025-07-18 00:28:13'),
(982, 190, 1, '2025-07-18', '2025-07-18 10:12:07', '0000-00-00 00:00:00', '2025-07-18 17:12:07'),
(983, 176, 1, '2025-07-18', '2025-07-18 10:12:44', '0000-00-00 00:00:00', '2025-07-18 17:12:44'),
(984, 176, 1, '2025-07-18', '2025-07-18 10:15:42', '0000-00-00 00:00:00', '2025-07-18 17:15:42'),
(985, 176, 1, '2025-07-28', '2025-07-28 15:20:17', '0000-00-00 00:00:00', '2025-07-28 22:20:17'),
(986, 176, 1, '2025-07-31', '2025-07-31 12:03:54', '0000-00-00 00:00:00', '2025-07-31 19:03:54'),
(987, 176, 1, '2025-07-31', '2025-07-31 17:37:44', '0000-00-00 00:00:00', '2025-08-01 00:37:44'),
(988, 176, 1, '2025-08-01', '2025-08-01 09:34:47', '0000-00-00 00:00:00', '2025-08-01 16:34:47'),
(989, 176, 1, '2025-08-01', '2025-08-01 09:36:34', '0000-00-00 00:00:00', '2025-08-01 16:36:34'),
(990, 176, 1, '2025-08-01', '2025-08-01 10:27:00', '0000-00-00 00:00:00', '2025-08-01 17:27:00'),
(991, 176, 1, '2025-08-01', '2025-08-01 12:13:34', '0000-00-00 00:00:00', '2025-08-01 19:13:34'),
(992, 176, 1, '2025-08-01', '2025-08-01 12:45:26', '0000-00-00 00:00:00', '2025-08-01 19:45:26'),
(993, 176, 1, '2025-08-01', '2025-08-01 13:19:25', '0000-00-00 00:00:00', '2025-08-01 20:19:25'),
(994, 176, 1, '2025-08-01', '2025-08-01 14:11:29', '0000-00-00 00:00:00', '2025-08-01 21:11:29'),
(995, 176, 1, '2025-08-01', '2025-08-01 14:38:35', '0000-00-00 00:00:00', '2025-08-01 21:38:35'),
(996, 176, 1, '2025-08-01', '2025-08-01 15:15:45', '0000-00-00 00:00:00', '2025-08-01 22:15:45'),
(997, 176, 1, '2025-08-01', '2025-08-01 15:25:29', '0000-00-00 00:00:00', '2025-08-01 22:25:29'),
(998, 176, 1, '2025-08-01', '2025-08-01 17:32:30', '0000-00-00 00:00:00', '2025-08-02 00:32:30'),
(999, 176, 1, '2025-08-02', '2025-08-02 09:25:43', '0000-00-00 00:00:00', '2025-08-02 16:25:43'),
(1000, 176, 1, '2025-08-02', '2025-08-02 11:39:53', '0000-00-00 00:00:00', '2025-08-02 18:39:53'),
(1001, 176, 1, '2025-08-02', '2025-08-02 14:43:55', '0000-00-00 00:00:00', '2025-08-02 21:43:55'),
(1002, 176, 1, '2025-08-02', '2025-08-02 15:03:17', '0000-00-00 00:00:00', '2025-08-02 22:03:17'),
(1003, 176, 1, '2025-08-02', '2025-08-02 15:13:50', '0000-00-00 00:00:00', '2025-08-02 22:13:50'),
(1004, 176, 1, '2025-08-02', '2025-08-02 16:10:29', '0000-00-00 00:00:00', '2025-08-02 23:10:29'),
(1005, 176, 1, '2025-08-02', '2025-08-02 18:54:01', '0000-00-00 00:00:00', '2025-08-03 01:54:01'),
(1006, 176, 1, '2025-08-05', '2025-08-05 16:39:51', '0000-00-00 00:00:00', '2025-08-05 11:09:51'),
(1007, 176, 1, '2025-08-05', '2025-08-05 16:40:20', '0000-00-00 00:00:00', '2025-08-05 11:10:20'),
(1008, 176, 1, '2025-08-05', '2025-08-05 16:41:00', '0000-00-00 00:00:00', '2025-08-05 11:11:00'),
(1009, 176, 1, '2025-08-05', '2025-08-05 16:55:35', '0000-00-00 00:00:00', '2025-08-05 11:25:35'),
(1010, 176, 1, '2025-08-05', '2025-08-05 16:56:19', '0000-00-00 00:00:00', '2025-08-05 11:26:19'),
(1011, 176, 1, '2025-08-05', '2025-08-05 16:58:06', '0000-00-00 00:00:00', '2025-08-05 11:28:06'),
(1012, 176, 1, '2025-08-06', '2025-08-06 15:15:53', '0000-00-00 00:00:00', '2025-08-06 09:45:53'),
(1013, 176, 1, '2025-08-06', '2025-08-06 15:17:18', '0000-00-00 00:00:00', '2025-08-06 09:47:18'),
(1014, 176, 1, '2025-08-06', '2025-08-06 15:18:09', '0000-00-00 00:00:00', '2025-08-06 09:48:09'),
(1015, 176, 1, '2025-08-06', '2025-08-06 15:29:38', '0000-00-00 00:00:00', '2025-08-06 09:59:38'),
(1016, 176, 1, '2025-08-06', '2025-08-06 15:32:05', '0000-00-00 00:00:00', '2025-08-06 10:02:05'),
(1017, 176, 1, '2025-08-06', '2025-08-06 15:32:43', '0000-00-00 00:00:00', '2025-08-06 10:02:43'),
(1018, 176, 1, '2025-08-06', '2025-08-06 15:34:31', '0000-00-00 00:00:00', '2025-08-06 10:04:31'),
(1019, 176, 1, '2025-08-06', '2025-08-06 15:37:21', '0000-00-00 00:00:00', '2025-08-06 10:07:21'),
(1020, 176, 1, '2025-08-06', '2025-08-06 15:37:59', '0000-00-00 00:00:00', '2025-08-06 10:07:59'),
(1021, 176, 1, '2025-08-06', '2025-08-06 15:38:39', '0000-00-00 00:00:00', '2025-08-06 10:08:39'),
(1022, 176, 1, '2025-08-06', '2025-08-06 15:39:45', '0000-00-00 00:00:00', '2025-08-06 10:09:45'),
(1023, 176, 1, '2025-08-08', '2025-08-08 09:41:48', '0000-00-00 00:00:00', '2025-08-08 04:11:48'),
(1024, 176, 1, '2025-08-08', '2025-08-08 09:57:07', '0000-00-00 00:00:00', '2025-08-08 04:27:07'),
(1025, 176, 1, '2025-08-08', '2025-08-08 18:34:46', '0000-00-00 00:00:00', '2025-08-08 13:04:46'),
(1026, 176, 1, '2025-08-11', '2025-08-11 10:00:46', '0000-00-00 00:00:00', '2025-08-11 04:30:46'),
(1027, 176, 1, '2025-08-12', '2025-08-12 09:14:37', '0000-00-00 00:00:00', '2025-08-12 03:44:37'),
(1028, 176, 1, '2025-08-12', '2025-08-12 09:25:13', '0000-00-00 00:00:00', '2025-08-12 03:55:13'),
(1029, 176, 1, '2025-08-12', '2025-08-12 09:52:19', '0000-00-00 00:00:00', '2025-08-12 04:22:19'),
(1030, 176, 1, '2025-08-12', '2025-08-12 10:00:22', '0000-00-00 00:00:00', '2025-08-12 04:30:22'),
(1031, 176, 1, '2025-08-13', '2025-08-13 11:36:40', '0000-00-00 00:00:00', '2025-08-13 06:06:40'),
(1032, 176, 1, '2025-08-14', '2025-08-14 12:17:37', '0000-00-00 00:00:00', '2025-08-14 06:47:37');
INSERT INTO `user_login_logout` (`id`, `user_id`, `store_id`, `date`, `login_time`, `logout_time`, `created_at`) VALUES
(1033, 176, 1, '2025-08-14', '2025-08-14 15:44:55', '0000-00-00 00:00:00', '2025-08-14 10:14:55'),
(1034, 176, 1, '2025-08-16', '2025-08-16 10:14:14', '0000-00-00 00:00:00', '2025-08-16 04:44:14'),
(1035, 176, 1, '2025-08-21', '2025-08-21 12:54:01', '0000-00-00 00:00:00', '2025-08-21 07:24:01'),
(1036, 176, 1, '2025-08-22', '2025-08-22 09:14:38', '0000-00-00 00:00:00', '2025-08-22 03:44:38'),
(1037, 176, 1, '2025-08-29', '2025-08-29 09:29:07', '0000-00-00 00:00:00', '2025-08-29 03:59:07'),
(1038, 176, 1, '2025-08-29', '2025-08-29 09:33:08', '0000-00-00 00:00:00', '2025-08-29 04:03:08'),
(1039, 176, 1, '2025-08-29', '2025-08-29 11:06:35', '0000-00-00 00:00:00', '2025-08-29 05:36:35'),
(1040, 176, 1, '2025-08-30', '2025-08-30 10:48:55', '0000-00-00 00:00:00', '2025-08-30 05:18:55'),
(1041, 176, 1, '2025-09-01', '2025-09-01 09:14:49', '0000-00-00 00:00:00', '2025-09-01 03:44:49'),
(1042, 176, 1, '2025-09-01', '2025-09-01 14:37:24', '0000-00-00 00:00:00', '2025-09-01 09:07:24'),
(1043, 176, 1, '2025-09-02', '2025-09-02 09:49:14', '0000-00-00 00:00:00', '2025-09-02 04:19:14'),
(1044, 176, 1, '2025-09-03', '2025-09-03 17:41:03', '0000-00-00 00:00:00', '2025-09-03 12:11:03'),
(1045, 176, 1, '2025-09-08', '2025-09-08 09:28:02', '0000-00-00 00:00:00', '2025-09-08 03:58:02'),
(1046, 176, 1, '2025-09-08', '2025-09-08 14:45:53', '0000-00-00 00:00:00', '2025-09-08 09:15:53'),
(1047, 176, 1, '2025-09-08', '2025-09-08 17:26:41', '0000-00-00 00:00:00', '2025-09-08 11:56:41'),
(1048, 176, 1, '2025-09-09', '2025-09-09 09:14:07', '0000-00-00 00:00:00', '2025-09-09 03:44:07'),
(1049, 176, 1, '2025-09-09', '2025-09-09 11:11:13', '0000-00-00 00:00:00', '2025-09-09 05:41:13'),
(1050, 176, 1, '2025-09-09', '2025-09-09 12:07:43', '0000-00-00 00:00:00', '2025-09-09 06:37:43'),
(1051, 176, 1, '2025-09-09', '2025-09-09 15:17:07', '0000-00-00 00:00:00', '2025-09-09 09:47:07'),
(1052, 176, 1, '2025-09-09', '2025-09-09 15:47:18', '0000-00-00 00:00:00', '2025-09-09 10:17:18'),
(1053, 176, 1, '2025-09-09', '2025-09-09 16:14:33', '0000-00-00 00:00:00', '2025-09-09 10:44:33'),
(1054, 176, 1, '2025-09-10', '2025-09-10 09:58:55', '0000-00-00 00:00:00', '2025-09-10 04:28:55');

-- --------------------------------------------------------

--
-- Table structure for table `variants`
--

DROP TABLE IF EXISTS `variants`;
CREATE TABLE IF NOT EXISTS `variants` (
  `variant_id` int NOT NULL AUTO_INCREMENT,
  `store_id` int NOT NULL,
  `variant_name` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` int NOT NULL,
  PRIMARY KEY (`variant_id`)
) ENGINE=MyISAM AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `variants`
--

INSERT INTO `variants` (`variant_id`, `store_id`, `variant_name`, `code`, `is_active`) VALUES
(2, 0, 'Full', 'F', 1),
(3, 0, 'Half', 'H', 1),
(4, 0, 'Quarter', 'Q', 1),
(20, 0, '3/4', '3/4', 1);

-- --------------------------------------------------------

--
-- Table structure for table `wishlist`
--

DROP TABLE IF EXISTS `wishlist`;
CREATE TABLE IF NOT EXISTS `wishlist` (
  `id` int NOT NULL AUTO_INCREMENT,
  `product_id` int NOT NULL,
  `guest_token` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `image` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `quantity` int NOT NULL,
  `product_price` int NOT NULL,
  `price` int NOT NULL,
  `full_weight` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `default_weight` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=55 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `wishlist`
--

INSERT INTO `wishlist` (`id`, `product_id`, `guest_token`, `name`, `image`, `quantity`, `product_price`, `price`, `full_weight`, `default_weight`) VALUES
(54, 53, 'd6dc39e4dec31bc0', 'Ceramic Flower vase', 'WhatsApp_Image_2025-08-02_at_06_21_12_05d26796.jpg', 7, 7200, 50400, '15.61kg', '2.230Kg');
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
