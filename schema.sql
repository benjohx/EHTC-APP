-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Apr 11, 2026 at 03:14 PM
-- Server version: 9.1.0
-- PHP Version: 8.3.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `logistics_platform`
--

-- --------------------------------------------------------

--
-- Table structure for table `apikeys`
--

DROP TABLE IF EXISTS `apikeys`;
CREATE TABLE IF NOT EXISTS `apikeys` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `companyId` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `name` varchar(255) NOT NULL,
  `keyHash` varchar(255) NOT NULL COMMENT 'SHA256 hash of the actual API key',
  `prefix` varchar(255) NOT NULL COMMENT 'First 8 characters of the key for display',
  `status` enum('ACTIVE','REVOKED','EXPIRED') DEFAULT 'ACTIVE',
  `expiresAt` datetime DEFAULT NULL,
  `lastUsedAt` datetime DEFAULT NULL,
  `scopes` json DEFAULT NULL COMMENT 'Array of permission scopes',
  `allowedIps` json DEFAULT NULL COMMENT 'Array of IP addresses that can use this key, null = all IPs',
  `createdAt` datetime DEFAULT NULL,
  `updatedAt` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `keyHash` (`keyHash`),
  UNIQUE KEY `keyHash_2` (`keyHash`),
  UNIQUE KEY `keyHash_3` (`keyHash`),
  UNIQUE KEY `keyHash_4` (`keyHash`),
  UNIQUE KEY `keyHash_5` (`keyHash`),
  UNIQUE KEY `keyHash_6` (`keyHash`),
  UNIQUE KEY `keyHash_7` (`keyHash`),
  UNIQUE KEY `keyHash_8` (`keyHash`),
  UNIQUE KEY `keyHash_9` (`keyHash`),
  UNIQUE KEY `keyHash_10` (`keyHash`),
  UNIQUE KEY `keyHash_11` (`keyHash`),
  UNIQUE KEY `keyHash_12` (`keyHash`),
  UNIQUE KEY `keyHash_13` (`keyHash`),
  UNIQUE KEY `keyHash_14` (`keyHash`),
  UNIQUE KEY `keyHash_15` (`keyHash`),
  UNIQUE KEY `keyHash_16` (`keyHash`),
  UNIQUE KEY `keyHash_17` (`keyHash`),
  UNIQUE KEY `keyHash_18` (`keyHash`),
  UNIQUE KEY `keyHash_19` (`keyHash`),
  UNIQUE KEY `keyHash_20` (`keyHash`),
  UNIQUE KEY `keyHash_21` (`keyHash`),
  UNIQUE KEY `keyHash_22` (`keyHash`),
  UNIQUE KEY `keyHash_23` (`keyHash`),
  UNIQUE KEY `keyHash_24` (`keyHash`),
  UNIQUE KEY `keyHash_25` (`keyHash`),
  UNIQUE KEY `keyHash_26` (`keyHash`),
  UNIQUE KEY `keyHash_27` (`keyHash`),
  UNIQUE KEY `keyHash_28` (`keyHash`),
  UNIQUE KEY `keyHash_29` (`keyHash`),
  UNIQUE KEY `keyHash_30` (`keyHash`),
  UNIQUE KEY `keyHash_31` (`keyHash`),
  KEY `api_keys_company_id` (`companyId`),
  KEY `api_keys_key_hash` (`keyHash`),
  KEY `api_keys_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `branches`
--

DROP TABLE IF EXISTS `branches`;
CREATE TABLE IF NOT EXISTS `branches` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `companyId` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `name` varchar(255) NOT NULL,
  `code` varchar(255) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `address` text,
  `city` varchar(255) DEFAULT NULL,
  `country` varchar(255) DEFAULT 'RW',
  `latitude` decimal(10,8) DEFAULT NULL,
  `longitude` decimal(11,8) DEFAULT NULL,
  `manager` varchar(255) DEFAULT NULL,
  `status` enum('ACTIVE','INACTIVE') DEFAULT 'ACTIVE',
  `createdAt` datetime DEFAULT NULL,
  `updatedAt` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `branches_company_id` (`companyId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `branches`
--

INSERT INTO `branches` (`id`, `companyId`, `name`, `code`, `email`, `phone`, `address`, `city`, `country`, `latitude`, `longitude`, `manager`, `status`, `createdAt`, `updatedAt`) VALUES
('ac444623-8a60-4283-988d-a483edd86715', '9673fa03-c41b-4c94-a157-edf432d8cf69', 'KABUGA', '567', 'info@kaligalo.com', '+25078888834', 'KB345 Ave', 'GASABO', 'RW', NULL, NULL, 'MUKAMUKAMA Jean', 'ACTIVE', '2026-04-09 22:12:30', '2026-04-09 22:12:30'),
('bf7f86a0-2f19-4a95-81e8-21c3784456b1', 'e2f4e20f-03d1-40a6-9c83-1c396990ed4a', 'REMERA', '4567', 'alex@logitrack.com', '+25078988998', 'KG23 Ave', 'KIGALI', 'RW', NULL, NULL, 'ALEX RUKUNDO', 'ACTIVE', '2026-04-07 22:19:32', '2026-04-07 22:19:32'),
('fc4d0b8a-110c-453c-9332-74fc46ed886b', 'e2f4e20f-03d1-40a6-9c83-1c396990ed4a', 'KACYIRU', '5443', 'rukundo@yahoo.fr', '+25078886554126', 'KG24 Ave', 'KIGALI', 'RW', NULL, NULL, 'rukundo rwajye', 'ACTIVE', '2026-04-08 22:20:37', '2026-04-08 22:20:37');

-- --------------------------------------------------------

--
-- Table structure for table `companies`
--

DROP TABLE IF EXISTS `companies`;
CREATE TABLE IF NOT EXISTS `companies` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `name` varchar(255) NOT NULL,
  `registrationNumber` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `country` varchar(255) NOT NULL DEFAULT 'RW',
  `city` varchar(255) DEFAULT NULL,
  `address` text,
  `taxId` varchar(255) DEFAULT NULL,
  `status` enum('ACTIVE','INACTIVE','SUSPENDED') DEFAULT 'ACTIVE',
  `currency` varchar(255) DEFAULT 'RWF',
  `allowApiIntegration` tinyint(1) DEFAULT '0',
  `allowWebhooks` tinyint(1) DEFAULT '0',
  `logoUrl` varchar(255) DEFAULT NULL,
  `createdAt` datetime DEFAULT NULL,
  `updatedAt` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`),
  UNIQUE KEY `name_2` (`name`),
  UNIQUE KEY `name_3` (`name`),
  UNIQUE KEY `name_4` (`name`),
  UNIQUE KEY `name_5` (`name`),
  UNIQUE KEY `name_6` (`name`),
  UNIQUE KEY `name_7` (`name`),
  UNIQUE KEY `name_8` (`name`),
  UNIQUE KEY `name_9` (`name`),
  UNIQUE KEY `name_10` (`name`),
  UNIQUE KEY `name_11` (`name`),
  UNIQUE KEY `name_12` (`name`),
  UNIQUE KEY `name_13` (`name`),
  UNIQUE KEY `name_14` (`name`),
  UNIQUE KEY `name_15` (`name`),
  UNIQUE KEY `name_16` (`name`),
  UNIQUE KEY `name_17` (`name`),
  UNIQUE KEY `name_18` (`name`),
  UNIQUE KEY `name_19` (`name`),
  UNIQUE KEY `name_20` (`name`),
  UNIQUE KEY `name_21` (`name`),
  UNIQUE KEY `name_22` (`name`),
  UNIQUE KEY `name_23` (`name`),
  UNIQUE KEY `name_24` (`name`),
  UNIQUE KEY `name_25` (`name`),
  UNIQUE KEY `name_26` (`name`),
  UNIQUE KEY `name_27` (`name`),
  UNIQUE KEY `name_28` (`name`),
  UNIQUE KEY `name_29` (`name`),
  UNIQUE KEY `name_30` (`name`),
  UNIQUE KEY `name_31` (`name`),
  UNIQUE KEY `name_32` (`name`),
  UNIQUE KEY `registrationNumber` (`registrationNumber`),
  UNIQUE KEY `registrationNumber_2` (`registrationNumber`),
  UNIQUE KEY `registrationNumber_3` (`registrationNumber`),
  UNIQUE KEY `registrationNumber_4` (`registrationNumber`),
  UNIQUE KEY `registrationNumber_5` (`registrationNumber`),
  UNIQUE KEY `registrationNumber_6` (`registrationNumber`),
  UNIQUE KEY `registrationNumber_7` (`registrationNumber`),
  UNIQUE KEY `registrationNumber_8` (`registrationNumber`),
  UNIQUE KEY `registrationNumber_9` (`registrationNumber`),
  UNIQUE KEY `registrationNumber_10` (`registrationNumber`),
  UNIQUE KEY `registrationNumber_11` (`registrationNumber`),
  UNIQUE KEY `registrationNumber_12` (`registrationNumber`),
  UNIQUE KEY `registrationNumber_13` (`registrationNumber`),
  UNIQUE KEY `registrationNumber_14` (`registrationNumber`),
  UNIQUE KEY `registrationNumber_15` (`registrationNumber`),
  UNIQUE KEY `registrationNumber_16` (`registrationNumber`),
  UNIQUE KEY `registrationNumber_17` (`registrationNumber`),
  UNIQUE KEY `registrationNumber_18` (`registrationNumber`),
  UNIQUE KEY `registrationNumber_19` (`registrationNumber`),
  UNIQUE KEY `registrationNumber_20` (`registrationNumber`),
  UNIQUE KEY `registrationNumber_21` (`registrationNumber`),
  UNIQUE KEY `registrationNumber_22` (`registrationNumber`),
  UNIQUE KEY `registrationNumber_23` (`registrationNumber`),
  UNIQUE KEY `registrationNumber_24` (`registrationNumber`),
  UNIQUE KEY `registrationNumber_25` (`registrationNumber`),
  UNIQUE KEY `registrationNumber_26` (`registrationNumber`),
  UNIQUE KEY `registrationNumber_27` (`registrationNumber`),
  UNIQUE KEY `registrationNumber_28` (`registrationNumber`),
  UNIQUE KEY `registrationNumber_29` (`registrationNumber`),
  UNIQUE KEY `registrationNumber_30` (`registrationNumber`),
  UNIQUE KEY `registrationNumber_31` (`registrationNumber`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `companies`
--

INSERT INTO `companies` (`id`, `name`, `registrationNumber`, `email`, `phone`, `country`, `city`, `address`, `taxId`, `status`, `currency`, `allowApiIntegration`, `allowWebhooks`, `logoUrl`, `createdAt`, `updatedAt`) VALUES
('9673fa03-c41b-4c94-a157-edf432d8cf69', 'KALIGALO', '45367', 'info@kaligaro.com', '+250788536778', 'RW', 'BUGESERA', 'BG234 Ave', NULL, 'ACTIVE', 'RWF', 0, 0, NULL, '2026-04-09 19:22:18', '2026-04-09 19:22:18'),
('c793d6b8-85ad-4135-8d0c-015fa3cf9815', 'RUGWIROLOGISTIC', '78922', 'info@logistc.com', '+250786543333', 'RW', 'Gent', 'Rigakaai', NULL, 'ACTIVE', 'RWF', 0, 0, NULL, '2026-04-11 16:19:13', '2026-04-11 16:19:13'),
('e2f4e20f-03d1-40a6-9c83-1c396990ed4a', 'KANYALOG', '2345', 'kanya@logitrack.com', '+25078885516', 'RW', 'KIGALI', 'KIGALI', NULL, 'ACTIVE', 'RWF', 0, 0, NULL, '2026-04-07 21:48:17', '2026-04-09 19:19:08');

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

DROP TABLE IF EXISTS `payments`;
CREATE TABLE IF NOT EXISTS `payments` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `shipmentId` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `amount` decimal(15,2) NOT NULL,
  `currency` varchar(255) DEFAULT 'RWF',
  `status` enum('PENDING','COMPLETED','FAILED','REFUNDED') DEFAULT 'PENDING',
  `paymentMethod` enum('CASH','BANK_TRANSFER','MOBILE_MONEY','CARD','OTHER') NOT NULL,
  `transactionReference` varchar(255) DEFAULT NULL,
  `paidBy` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `paidAt` datetime DEFAULT NULL,
  `dueDate` datetime DEFAULT NULL,
  `notes` text,
  `createdAt` datetime DEFAULT NULL,
  `updatedAt` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `transactionReference` (`transactionReference`),
  UNIQUE KEY `transactionReference_2` (`transactionReference`),
  UNIQUE KEY `transactionReference_3` (`transactionReference`),
  UNIQUE KEY `transactionReference_4` (`transactionReference`),
  UNIQUE KEY `transactionReference_5` (`transactionReference`),
  UNIQUE KEY `transactionReference_6` (`transactionReference`),
  UNIQUE KEY `transactionReference_7` (`transactionReference`),
  UNIQUE KEY `transactionReference_8` (`transactionReference`),
  UNIQUE KEY `transactionReference_9` (`transactionReference`),
  UNIQUE KEY `transactionReference_10` (`transactionReference`),
  UNIQUE KEY `transactionReference_11` (`transactionReference`),
  UNIQUE KEY `transactionReference_12` (`transactionReference`),
  UNIQUE KEY `transactionReference_13` (`transactionReference`),
  UNIQUE KEY `transactionReference_14` (`transactionReference`),
  UNIQUE KEY `transactionReference_15` (`transactionReference`),
  UNIQUE KEY `transactionReference_16` (`transactionReference`),
  UNIQUE KEY `transactionReference_17` (`transactionReference`),
  UNIQUE KEY `transactionReference_18` (`transactionReference`),
  UNIQUE KEY `transactionReference_19` (`transactionReference`),
  UNIQUE KEY `transactionReference_20` (`transactionReference`),
  UNIQUE KEY `transactionReference_21` (`transactionReference`),
  UNIQUE KEY `transactionReference_22` (`transactionReference`),
  UNIQUE KEY `transactionReference_23` (`transactionReference`),
  UNIQUE KEY `transactionReference_24` (`transactionReference`),
  UNIQUE KEY `transactionReference_25` (`transactionReference`),
  UNIQUE KEY `transactionReference_26` (`transactionReference`),
  UNIQUE KEY `transactionReference_27` (`transactionReference`),
  UNIQUE KEY `transactionReference_28` (`transactionReference`),
  UNIQUE KEY `transactionReference_29` (`transactionReference`),
  UNIQUE KEY `transactionReference_30` (`transactionReference`),
  UNIQUE KEY `transactionReference_31` (`transactionReference`),
  KEY `payments_shipment_id` (`shipmentId`),
  KEY `payments_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`id`, `shipmentId`, `amount`, `currency`, `status`, `paymentMethod`, `transactionReference`, `paidBy`, `paidAt`, `dueDate`, `notes`, `createdAt`, `updatedAt`) VALUES
('9348320a-3014-4b57-a429-15b052b04623', '8a581e3d-daeb-450a-a4c2-e636e0f00b07', 5999.94, 'RWF', 'COMPLETED', 'CASH', NULL, '4fed8093-c8cd-4b13-9bef-a0584c539827', '2026-04-09 23:26:59', NULL, NULL, '2026-04-09 21:53:04', '2026-04-09 23:26:59');

-- --------------------------------------------------------

--
-- Table structure for table `sequelizemeta`
--

DROP TABLE IF EXISTS `sequelizemeta`;
CREATE TABLE IF NOT EXISTS `sequelizemeta` (
  `name` varchar(255) COLLATE utf8mb3_unicode_ci NOT NULL,
  PRIMARY KEY (`name`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Dumping data for table `sequelizemeta`
--

INSERT INTO `sequelizemeta` (`name`) VALUES
('001_create_companies.js'),
('002_create_branches.js'),
('003_create_users.js'),
('004_create_shipments.js'),
('005_create_shipment_items.js'),
('006_create_shipment_tracking.js'),
('007_create_payments.js'),
('008_create_api_keys.js'),
('009_create_webhook_events.js'),
('010_add_transporter_role.js');

-- --------------------------------------------------------

--
-- Table structure for table `shipmentitems`
--

DROP TABLE IF EXISTS `shipmentitems`;
CREATE TABLE IF NOT EXISTS `shipmentitems` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `shipmentId` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `commodity` varchar(255) NOT NULL,
  `description` text,
  `quantity` int NOT NULL DEFAULT '1',
  `unit` varchar(255) NOT NULL DEFAULT 'PIECE',
  `unitPrice` decimal(15,2) NOT NULL,
  `totalPrice` decimal(15,2) NOT NULL,
  `weight` decimal(10,2) DEFAULT NULL,
  `weightUnit` enum('KG','LB','G') DEFAULT 'KG',
  `dimensions` json DEFAULT NULL COMMENT 'Stored as JSON: {length, width, height, unit}',
  `currency` varchar(255) DEFAULT 'RWF',
  `createdAt` datetime DEFAULT NULL,
  `updatedAt` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `shipment_items_shipment_id` (`shipmentId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `shipmentitems`
--

INSERT INTO `shipmentitems` (`id`, `shipmentId`, `commodity`, `description`, `quantity`, `unit`, `unitPrice`, `totalPrice`, `weight`, `weightUnit`, `dimensions`, `currency`, `createdAt`, `updatedAt`) VALUES
('41dbc6ff-3923-4701-a35f-66f411268a4f', '8a581e3d-daeb-450a-a4c2-e636e0f00b07', 'Shoes', 'inkweto umeru numukara', 2, 'PIECE', 1499.97, 2999.94, NULL, 'KG', NULL, 'RWF', '2026-04-09 21:53:04', '2026-04-09 21:53:04'),
('e93b291f-e35f-41f0-98da-ffd14b914e01', '8a581e3d-daeb-450a-a4c2-e636e0f00b07', 'Jeans', 'ipantalo umeru numukara', 2, 'PIECE', 1500.00, 3000.00, NULL, 'KG', NULL, 'RWF', '2026-04-09 21:53:04', '2026-04-09 21:53:04');

-- --------------------------------------------------------

--
-- Table structure for table `shipments`
--

DROP TABLE IF EXISTS `shipments`;
CREATE TABLE IF NOT EXISTS `shipments` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `trackingNumber` varchar(255) NOT NULL,
  `senderId` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `senderType` enum('BRANCH','INDEPENDENT_USER') NOT NULL,
  `senderName` varchar(255) NOT NULL,
  `senderEmail` varchar(255) DEFAULT NULL,
  `senderPhone` varchar(255) DEFAULT NULL,
  `senderAddress` text,
  `receiverName` varchar(255) NOT NULL,
  `receiverEmail` varchar(255) DEFAULT NULL,
  `receiverPhone` varchar(255) NOT NULL,
  `receiverAddress` text NOT NULL,
  `receiverCity` varchar(255) DEFAULT NULL,
  `status` enum('PENDING','CONFIRMED','DEPARTED','IN_TRANSIT','DELIVERED','RETURNED','CANCELLED') DEFAULT 'PENDING',
  `priority` enum('LOW','NORMAL','HIGH','URGENT') DEFAULT 'NORMAL',
  `totalWeight` decimal(10,2) DEFAULT NULL,
  `weightUnit` enum('KG','LB','G') DEFAULT 'KG',
  `totalAmount` decimal(15,2) NOT NULL DEFAULT '0.00',
  `currency` varchar(255) DEFAULT 'RWF',
  `companyId` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `departmentBranchId` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `transporterId` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `vehicleId` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `deliveryType` enum('FULL','PARTIAL','REJECT','PENDING') DEFAULT 'PENDING',
  `deliveryNotes` text,
  `deliveredAt` datetime DEFAULT NULL,
  `deliveredBy` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `createdAt` datetime DEFAULT NULL,
  `departureTime` datetime DEFAULT NULL,
  `estimatedDeliveryTime` datetime DEFAULT NULL,
  `updatedAt` datetime DEFAULT NULL,
  `canBeEdited` tinyint(1) DEFAULT '1',
  `insuranceAmount` decimal(15,2) DEFAULT NULL,
  `references` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `trackingNumber` (`trackingNumber`),
  UNIQUE KEY `trackingNumber_2` (`trackingNumber`),
  UNIQUE KEY `trackingNumber_3` (`trackingNumber`),
  UNIQUE KEY `trackingNumber_4` (`trackingNumber`),
  UNIQUE KEY `trackingNumber_5` (`trackingNumber`),
  UNIQUE KEY `trackingNumber_6` (`trackingNumber`),
  UNIQUE KEY `trackingNumber_7` (`trackingNumber`),
  UNIQUE KEY `trackingNumber_8` (`trackingNumber`),
  UNIQUE KEY `trackingNumber_9` (`trackingNumber`),
  UNIQUE KEY `trackingNumber_10` (`trackingNumber`),
  UNIQUE KEY `trackingNumber_11` (`trackingNumber`),
  UNIQUE KEY `trackingNumber_12` (`trackingNumber`),
  UNIQUE KEY `trackingNumber_13` (`trackingNumber`),
  UNIQUE KEY `trackingNumber_14` (`trackingNumber`),
  UNIQUE KEY `trackingNumber_15` (`trackingNumber`),
  UNIQUE KEY `trackingNumber_16` (`trackingNumber`),
  UNIQUE KEY `trackingNumber_17` (`trackingNumber`),
  UNIQUE KEY `trackingNumber_18` (`trackingNumber`),
  UNIQUE KEY `trackingNumber_19` (`trackingNumber`),
  UNIQUE KEY `trackingNumber_20` (`trackingNumber`),
  UNIQUE KEY `trackingNumber_21` (`trackingNumber`),
  UNIQUE KEY `trackingNumber_22` (`trackingNumber`),
  UNIQUE KEY `trackingNumber_23` (`trackingNumber`),
  UNIQUE KEY `trackingNumber_24` (`trackingNumber`),
  UNIQUE KEY `trackingNumber_25` (`trackingNumber`),
  UNIQUE KEY `trackingNumber_26` (`trackingNumber`),
  UNIQUE KEY `trackingNumber_27` (`trackingNumber`),
  UNIQUE KEY `trackingNumber_28` (`trackingNumber`),
  UNIQUE KEY `trackingNumber_29` (`trackingNumber`),
  UNIQUE KEY `trackingNumber_30` (`trackingNumber`),
  UNIQUE KEY `trackingNumber_31` (`trackingNumber`),
  KEY `shipments_tracking_number` (`trackingNumber`),
  KEY `shipments_status` (`status`),
  KEY `shipments_company_id` (`companyId`),
  KEY `shipments_sender_id` (`senderId`),
  KEY `shipments_created_at` (`createdAt`),
  KEY `departmentBranchId` (`departmentBranchId`),
  KEY `deliveredBy` (`deliveredBy`),
  KEY `shipments_transporter_id` (`transporterId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `shipments`
--

INSERT INTO `shipments` (`id`, `trackingNumber`, `senderId`, `senderType`, `senderName`, `senderEmail`, `senderPhone`, `senderAddress`, `receiverName`, `receiverEmail`, `receiverPhone`, `receiverAddress`, `receiverCity`, `status`, `priority`, `totalWeight`, `weightUnit`, `totalAmount`, `currency`, `companyId`, `departmentBranchId`, `transporterId`, `vehicleId`, `deliveryType`, `deliveryNotes`, `deliveredAt`, `deliveredBy`, `createdAt`, `departureTime`, `estimatedDeliveryTime`, `updatedAt`, `canBeEdited`, `insuranceAmount`, `references`) VALUES
('8a581e3d-daeb-450a-a4c2-e636e0f00b07', 'LSP-MNRW9K8R-7JRM6C', '4fed8093-c8cd-4b13-9bef-a0584c539827', 'BRANCH', 'KACYIRU', 'rukundo@yahoo.fr', '+25078886554126', 'KG24 Ave', 'MUSINGA Richard', 'richard@yahoo.fr', '+250788633456', 'KL236 Ave', 'Karongi (Kibuye)', 'DELIVERED', 'NORMAL', 1.36, 'KG', 5999.94, 'RWF', 'e2f4e20f-03d1-40a6-9c83-1c396990ed4a', 'fc4d0b8a-110c-453c-9332-74fc46ed886b', '76fd2276-4093-4ff6-9da4-1edd99f8840e', NULL, 'FULL', NULL, '2026-04-09 23:26:59', '2795322c-32a7-11f1-ab91-00155d06a2c3', '2026-04-09 21:53:04', '2026-04-09 22:49:15', '2026-04-14 21:52:00', '2026-04-09 23:26:59', 0, 1500.00, '00123');

-- --------------------------------------------------------

--
-- Table structure for table `shipmenttrackings`
--

DROP TABLE IF EXISTS `shipmenttrackings`;
CREATE TABLE IF NOT EXISTS `shipmenttrackings` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `shipmentId` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `status` enum('PENDING','CONFIRMED','DEPARTED','IN_TRANSIT','DELIVERED','RETURNED','CANCELLED') NOT NULL,
  `location` varchar(255) DEFAULT NULL,
  `latitude` decimal(10,8) DEFAULT NULL,
  `longitude` decimal(11,8) DEFAULT NULL,
  `description` text,
  `updatedBy` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `proofOfDelivery` json DEFAULT NULL COMMENT 'Signature image, photo, etc.',
  `createdAt` datetime DEFAULT NULL,
  `updatedAt` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `shipment_trackings_shipment_id` (`shipmentId`),
  KEY `shipment_trackings_created_at` (`createdAt`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `shipmenttrackings`
--

INSERT INTO `shipmenttrackings` (`id`, `shipmentId`, `status`, `location`, `latitude`, `longitude`, `description`, `updatedBy`, `proofOfDelivery`, `createdAt`, `updatedAt`) VALUES
('001acbba-0d7b-4a3d-9468-c78bf4f98fe9', '8a581e3d-daeb-450a-a4c2-e636e0f00b07', 'PENDING', NULL, NULL, NULL, 'Shipment created and awaiting confirmation', '4fed8093-c8cd-4b13-9bef-a0584c539827', NULL, '2026-04-09 21:53:04', '2026-04-09 21:53:04'),
('1069d420-7c8d-4ebe-b0cf-033f1e6332a1', '8a581e3d-daeb-450a-a4c2-e636e0f00b07', 'IN_TRANSIT', 'muhanga', NULL, NULL, 'munzira ijya muhanga', '2795322c-32a7-11f1-ab91-00155d06a2c3', NULL, '2026-04-09 23:12:02', '2026-04-09 23:12:02'),
('1ea7eae0-e7d2-4911-b5e0-a623502e2158', '8a581e3d-daeb-450a-a4c2-e636e0f00b07', 'DEPARTED', NULL, NULL, NULL, 'birihutirwa', '2c204b98-696a-450c-9ac5-c1169a4428ee', NULL, '2026-04-09 22:49:15', '2026-04-09 22:49:15'),
('b422e56d-f5a7-4f3d-8f47-d52013ace645', '8a581e3d-daeb-450a-a4c2-e636e0f00b07', 'DELIVERED', NULL, NULL, NULL, 'Shipment delivered (FULL)', '2795322c-32a7-11f1-ab91-00155d06a2c3', NULL, '2026-04-09 23:26:59', '2026-04-09 23:26:59'),
('bc1758df-a4bc-4041-a74b-ef90d8524c77', '8a581e3d-daeb-450a-a4c2-e636e0f00b07', 'CONFIRMED', NULL, NULL, NULL, 'Shipment confirmed', '2c204b98-696a-450c-9ac5-c1169a4428ee', NULL, '2026-04-09 22:48:24', '2026-04-09 22:48:24');

-- --------------------------------------------------------

--
-- Table structure for table `towns`
--

DROP TABLE IF EXISTS `towns`;
CREATE TABLE IF NOT EXISTS `towns` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `state` varchar(100) NOT NULL,
  `createdAt` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `towns`
--

INSERT INTO `towns` (`id`, `name`, `state`, `createdAt`) VALUES
(1, 'Kigali', 'Gasabo', '2026-04-07 20:32:59'),
(2, 'Kigali', 'Nyarugenge', '2026-04-07 20:32:59'),
(3, 'Kigali', 'Kicukiro', '2026-04-07 20:32:59'),
(4, 'Huye (Butare)', 'Huye', '2026-04-07 20:32:59'),
(5, 'Nyanza', 'Nyanza', '2026-04-07 20:32:59'),
(6, 'Muhanga (Gitarama)', 'Muhanga', '2026-04-07 20:32:59'),
(7, 'Ruhango', 'Ruhango', '2026-04-07 20:32:59'),
(8, 'Rubavu (Gisenyi)', 'Rubavu', '2026-04-07 20:32:59'),
(9, 'Karongi (Kibuye)', 'Karongi', '2026-04-07 20:32:59'),
(10, 'Rusizi (Cyangugu)', 'Rusizi', '2026-04-07 20:32:59'),
(11, 'Nyamasheke', 'Nyamasheke', '2026-04-07 20:32:59'),
(12, 'Musanze (Ruhengeri)', 'Musanze', '2026-04-07 20:32:59'),
(13, 'Gicumbi (Byumba)', 'Gicumbi', '2026-04-07 20:32:59'),
(14, 'Burera', 'Burera', '2026-04-07 20:32:59'),
(15, 'Rulindo', 'Rulindo', '2026-04-07 20:32:59'),
(16, 'Rwamagana', 'Rwamagana', '2026-04-07 20:32:59'),
(17, 'Nyagatare', 'Nyagatare', '2026-04-07 20:32:59'),
(18, 'Ngoma (Kibungo)', 'Ngoma', '2026-04-07 20:32:59'),
(19, 'Bugesera', 'Bugesera', '2026-04-07 20:32:59');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
CREATE TABLE IF NOT EXISTS `users` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `firstName` varchar(255) NOT NULL,
  `lastName` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('SUPER_ADMIN','COMPANY_ADMIN','DISPATCH_AGENT','RECOVERY_OFFICER','COMPANY_AGENT','INDEPENDENT_USER','TRANSPORTER') NOT NULL DEFAULT 'INDEPENDENT_USER',
  `status` enum('ACTIVE','INACTIVE','SUSPENDED') DEFAULT 'ACTIVE',
  `companyId` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `branchId` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `lastLogin` datetime DEFAULT NULL,
  `createdAt` datetime DEFAULT NULL,
  `updatedAt` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `email_2` (`email`),
  UNIQUE KEY `email_3` (`email`),
  UNIQUE KEY `email_4` (`email`),
  UNIQUE KEY `email_5` (`email`),
  UNIQUE KEY `email_6` (`email`),
  UNIQUE KEY `email_7` (`email`),
  UNIQUE KEY `email_8` (`email`),
  UNIQUE KEY `email_9` (`email`),
  UNIQUE KEY `email_10` (`email`),
  UNIQUE KEY `email_11` (`email`),
  UNIQUE KEY `email_12` (`email`),
  UNIQUE KEY `email_13` (`email`),
  UNIQUE KEY `email_14` (`email`),
  UNIQUE KEY `email_15` (`email`),
  UNIQUE KEY `email_16` (`email`),
  UNIQUE KEY `email_17` (`email`),
  UNIQUE KEY `email_18` (`email`),
  UNIQUE KEY `email_19` (`email`),
  UNIQUE KEY `email_20` (`email`),
  UNIQUE KEY `email_21` (`email`),
  UNIQUE KEY `email_22` (`email`),
  UNIQUE KEY `email_23` (`email`),
  UNIQUE KEY `email_24` (`email`),
  UNIQUE KEY `email_25` (`email`),
  UNIQUE KEY `email_26` (`email`),
  UNIQUE KEY `email_27` (`email`),
  UNIQUE KEY `email_28` (`email`),
  UNIQUE KEY `email_29` (`email`),
  UNIQUE KEY `email_30` (`email`),
  UNIQUE KEY `email_31` (`email`),
  KEY `users_email` (`email`),
  KEY `users_company_id` (`companyId`),
  KEY `users_role` (`role`),
  KEY `branchId` (`branchId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `firstName`, `lastName`, `email`, `phone`, `password`, `role`, `status`, `companyId`, `branchId`, `lastLogin`, `createdAt`, `updatedAt`) VALUES
('132335cb-06a2-499b-bbf4-a699a2d9ed17', 'Kanyandekwe', 'janvier', 'admin@logitrack.com', '+250784748493', '$2b$10$Sr3gPazbthm8nBYb2aKqauPhhCklON2NdDzg/zwc9e449ZlEcEvjW', 'COMPANY_ADMIN', 'ACTIVE', 'e2f4e20f-03d1-40a6-9c83-1c396990ed4a', 'fc4d0b8a-110c-453c-9332-74fc46ed886b', '2026-04-11 16:20:12', '2026-04-07 21:48:17', '2026-04-11 16:20:12'),
('2795322c-32a7-11f1-ab91-00155d06a2c3', 'BENIMANA', 'Josue', 'johab15@yahoo.fr', '+250788855172', '$2b$10$Im8Y6q8/9joYyJ1onazSbu/4Bsy6ZBY0KqFqBqCtlPbJpwlmmqOFu', 'SUPER_ADMIN', 'ACTIVE', NULL, NULL, '2026-04-11 16:38:37', '2026-04-07 17:28:12', '2026-04-11 16:38:37'),
('2c204b98-696a-450c-9ac5-c1169a4428ee', 'Mukamana ', 'Naila', 'naila@logiteck.com', '+250788856263', '$2b$10$c2iDxJg3ZBXkK0xNd9YHEu7/ZEqx6/CWaPocKaa68Fr/yF/SDTbn2', 'DISPATCH_AGENT', 'ACTIVE', 'e2f4e20f-03d1-40a6-9c83-1c396990ed4a', 'fc4d0b8a-110c-453c-9332-74fc46ed886b', '2026-04-09 22:46:42', '2026-04-07 22:51:05', '2026-04-09 22:46:42'),
('4fed8093-c8cd-4b13-9bef-a0584c539827', 'MUSINGA ', 'Brian', 'brian@gmail.com', '+250788845363', '$2b$10$lg6VofsIHzGHr2O7nXfI8eQrDxHRHINRoflKAN4hAj/RDE9KREnTu', 'INDEPENDENT_USER', 'ACTIVE', 'e2f4e20f-03d1-40a6-9c83-1c396990ed4a', 'fc4d0b8a-110c-453c-9332-74fc46ed886b', '2026-04-09 23:41:42', '2026-04-08 09:14:16', '2026-04-09 23:41:42'),
('5cec9a0f-8d2d-4869-80c4-de2bd016f521', 'KAYIRANGA', 'Ernest', 'kayiranga@logitrack.com', '+2507883762367', '$2b$10$DP4tGs7q2ReBx2xd3ALXuerag4bBtbxPY4HzgwbuHKTcymo7dLUZa', 'RECOVERY_OFFICER', 'ACTIVE', 'e2f4e20f-03d1-40a6-9c83-1c396990ed4a', 'fc4d0b8a-110c-453c-9332-74fc46ed886b', '2026-04-09 13:49:44', '2026-04-07 23:05:50', '2026-04-09 14:01:04'),
('76fd2276-4093-4ff6-9da4-1edd99f8840e', 'KARENGERA ', 'Jackson', 'jackson@logitrack.com', '+250788881234', '$2b$10$dPDfR5MBCeJ0cSEvLjKbbO/GUR5oYXCXygzPvQ00ekyIGF1WTZ4qu', 'TRANSPORTER', 'ACTIVE', 'e2f4e20f-03d1-40a6-9c83-1c396990ed4a', 'fc4d0b8a-110c-453c-9332-74fc46ed886b', NULL, '2026-04-09 13:43:13', '2026-04-09 14:00:21'),
('d1653fab-24da-448e-9ab6-529ed09ef136', 'KARENGERA', 'Gerard', 'karengera@logitrack.com', '+250788633456', '$2b$10$jVLQjPzdVzr/MX9blystCe.WHP7DyecIkB0oH9eT1ABPHaidbPjY2', 'COMPANY_AGENT', 'ACTIVE', 'e2f4e20f-03d1-40a6-9c83-1c396990ed4a', 'fc4d0b8a-110c-453c-9332-74fc46ed886b', '2026-04-09 23:29:36', '2026-04-08 09:03:07', '2026-04-09 23:29:36'),
('d3898fae-4640-49ee-9a7f-8704e925f3fb', 'NDAHIMANA ', 'Joseph', 'admin@kaligalo.com', '+250753647338', '$2b$10$Z/nSGTrAik4LPRz8a9BgAecqsoRO6p3YoyEmqY3E5lNqg9RE31vre', 'COMPANY_ADMIN', 'ACTIVE', '9673fa03-c41b-4c94-a157-edf432d8cf69', NULL, '2026-04-09 22:10:13', '2026-04-09 19:22:18', '2026-04-09 22:10:13'),
('febabe5b-236b-458f-a40d-1001a35dac70', 'Benimana', 'Josue', 'admin@logistics.com', '+250788377383', '$2b$10$NLfITjKyjRnRX6cfjc9VPuBy7XadkzaFjmMXtTembzOe7H/Dy.1cm', 'COMPANY_ADMIN', 'ACTIVE', 'c793d6b8-85ad-4135-8d0c-015fa3cf9815', NULL, NULL, '2026-04-11 16:19:13', '2026-04-11 16:39:05');

-- --------------------------------------------------------

--
-- Table structure for table `webhookevents`
--

DROP TABLE IF EXISTS `webhookevents`;
CREATE TABLE IF NOT EXISTS `webhookevents` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `companyId` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `eventType` enum('shipment.created','shipment.confirmed','shipment.dispatched','shipment.in_transit','shipment.delivered','shipment.returned','shipment.cancelled','payment.created','payment.updated','payment.failed') NOT NULL,
  `shipmentId` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `paymentId` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `payload` json NOT NULL COMMENT 'Complete event data',
  `webhookUrl` varchar(255) DEFAULT NULL,
  `deliveryStatus` enum('PENDING','DELIVERED','FAILED','RETRYING') DEFAULT 'PENDING',
  `deliveryAttempts` int DEFAULT '0',
  `nextRetryAt` datetime DEFAULT NULL,
  `lastError` text,
  `deliveredAt` datetime DEFAULT NULL,
  `createdAt` datetime DEFAULT NULL,
  `updatedAt` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `webhook_events_company_id` (`companyId`),
  KEY `webhook_events_shipment_id` (`shipmentId`),
  KEY `webhook_events_event_type` (`eventType`),
  KEY `webhook_events_delivery_status` (`deliveryStatus`),
  KEY `webhook_events_created_at` (`createdAt`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `webhookevents`
--

INSERT INTO `webhookevents` (`id`, `companyId`, `eventType`, `shipmentId`, `paymentId`, `payload`, `webhookUrl`, `deliveryStatus`, `deliveryAttempts`, `nextRetryAt`, `lastError`, `deliveredAt`, `createdAt`, `updatedAt`) VALUES
('07f38c4f-f1c1-4803-8bf1-b9871019bfe0', 'e2f4e20f-03d1-40a6-9c83-1c396990ed4a', 'shipment.in_transit', '8a581e3d-daeb-450a-a4c2-e636e0f00b07', NULL, '{\"id\": \"8a581e3d-daeb-450a-a4c2-e636e0f00b07\", \"sender\": {\"name\": \"KACYIRU\", \"email\": \"rukundo@yahoo.fr\", \"phone\": \"+25078886554126\"}, \"status\": \"IN_TRANSIT\", \"currency\": \"RWF\", \"receiver\": {\"name\": \"MUSINGA Richard\", \"email\": \"richard@yahoo.fr\", \"phone\": \"+250788633456\"}, \"timestamp\": \"2026-04-09T21:12:02.696Z\", \"totalAmount\": \"5999.94\", \"trackingNumber\": \"LSP-MNRW9K8R-7JRM6C\"}', NULL, 'PENDING', 0, NULL, NULL, NULL, '2026-04-09 23:12:02', '2026-04-09 23:12:02'),
('2ad06a5b-1e04-4521-b2da-b9211a81ac53', 'e2f4e20f-03d1-40a6-9c83-1c396990ed4a', 'shipment.created', NULL, NULL, '{\"id\": \"8a950680-c6c0-48f5-8c72-cbb4206e1974\", \"sender\": {\"name\": \"KACYIRU\", \"email\": \"rukundo@yahoo.fr\", \"phone\": \"+25078886554126\"}, \"status\": \"PENDING\", \"currency\": \"RWF\", \"receiver\": {\"name\": \"MUSINGA Richard\", \"email\": \"richard@yahoo.fr\", \"phone\": \"+250788633456\"}, \"timestamp\": \"2026-04-09T17:39:01.123Z\", \"totalAmount\": 8999.970000000001, \"trackingNumber\": \"LSP-MNRRH5Y8-30E3JC\"}', NULL, 'PENDING', 0, NULL, NULL, NULL, '2026-04-09 19:39:01', '2026-04-09 19:39:01'),
('97e80acd-2e19-427a-8a12-accfba1d6a09', 'e2f4e20f-03d1-40a6-9c83-1c396990ed4a', 'payment.updated', '8a581e3d-daeb-450a-a4c2-e636e0f00b07', NULL, '{\"id\": \"8a581e3d-daeb-450a-a4c2-e636e0f00b07\", \"sender\": {\"name\": \"KACYIRU\", \"email\": \"rukundo@yahoo.fr\", \"phone\": \"+25078886554126\"}, \"status\": \"PENDING\", \"currency\": \"RWF\", \"receiver\": {\"name\": \"MUSINGA Richard\", \"email\": \"richard@yahoo.fr\", \"phone\": \"+250788633456\"}, \"timestamp\": \"2026-04-09T20:24:50.862Z\", \"totalAmount\": \"5999.94\", \"trackingNumber\": \"LSP-MNRW9K8R-7JRM6C\"}', NULL, 'PENDING', 0, NULL, NULL, NULL, '2026-04-09 22:24:50', '2026-04-09 22:24:50'),
('98842439-d5af-482c-a07c-2115f6f50abf', 'e2f4e20f-03d1-40a6-9c83-1c396990ed4a', 'shipment.delivered', '8a581e3d-daeb-450a-a4c2-e636e0f00b07', NULL, '{\"id\": \"8a581e3d-daeb-450a-a4c2-e636e0f00b07\", \"sender\": {\"name\": \"KACYIRU\", \"email\": \"rukundo@yahoo.fr\", \"phone\": \"+25078886554126\"}, \"status\": \"DELIVERED\", \"currency\": \"RWF\", \"receiver\": {\"name\": \"MUSINGA Richard\", \"email\": \"richard@yahoo.fr\", \"phone\": \"+250788633456\"}, \"timestamp\": \"2026-04-09T21:26:59.276Z\", \"totalAmount\": \"5999.94\", \"trackingNumber\": \"LSP-MNRW9K8R-7JRM6C\"}', NULL, 'PENDING', 0, NULL, NULL, NULL, '2026-04-09 23:26:59', '2026-04-09 23:26:59'),
('99405d7e-514e-4f4f-aba9-70dd2988959d', 'e2f4e20f-03d1-40a6-9c83-1c396990ed4a', 'shipment.created', '8a581e3d-daeb-450a-a4c2-e636e0f00b07', NULL, '{\"id\": \"8a581e3d-daeb-450a-a4c2-e636e0f00b07\", \"sender\": {\"name\": \"KACYIRU\", \"email\": \"rukundo@yahoo.fr\", \"phone\": \"+25078886554126\"}, \"status\": \"PENDING\", \"currency\": \"RWF\", \"receiver\": {\"name\": \"MUSINGA Richard\", \"email\": \"richard@yahoo.fr\", \"phone\": \"+250788633456\"}, \"timestamp\": \"2026-04-09T19:53:04.498Z\", \"totalAmount\": 5999.9400000000005, \"trackingNumber\": \"LSP-MNRW9K8R-7JRM6C\"}', NULL, 'PENDING', 0, NULL, NULL, NULL, '2026-04-09 21:53:04', '2026-04-09 21:53:04'),
('baad155d-6d62-4827-8f0f-7cf9776b6dcb', 'e2f4e20f-03d1-40a6-9c83-1c396990ed4a', 'shipment.dispatched', '8a581e3d-daeb-450a-a4c2-e636e0f00b07', NULL, '{\"id\": \"8a581e3d-daeb-450a-a4c2-e636e0f00b07\", \"sender\": {\"name\": \"KACYIRU\", \"email\": \"rukundo@yahoo.fr\", \"phone\": \"+25078886554126\"}, \"status\": \"DEPARTED\", \"currency\": \"RWF\", \"receiver\": {\"name\": \"MUSINGA Richard\", \"email\": \"richard@yahoo.fr\", \"phone\": \"+250788633456\"}, \"timestamp\": \"2026-04-09T20:49:15.092Z\", \"totalAmount\": \"5999.94\", \"trackingNumber\": \"LSP-MNRW9K8R-7JRM6C\"}', NULL, 'PENDING', 0, NULL, NULL, NULL, '2026-04-09 22:49:15', '2026-04-09 22:49:15'),
('c0cc0e1f-12c4-494e-abda-1bb45f4e5cfd', 'e2f4e20f-03d1-40a6-9c83-1c396990ed4a', 'shipment.confirmed', '8a581e3d-daeb-450a-a4c2-e636e0f00b07', NULL, '{\"id\": \"8a581e3d-daeb-450a-a4c2-e636e0f00b07\", \"sender\": {\"name\": \"KACYIRU\", \"email\": \"rukundo@yahoo.fr\", \"phone\": \"+25078886554126\"}, \"status\": \"CONFIRMED\", \"currency\": \"RWF\", \"receiver\": {\"name\": \"MUSINGA Richard\", \"email\": \"richard@yahoo.fr\", \"phone\": \"+250788633456\"}, \"timestamp\": \"2026-04-09T20:48:24.516Z\", \"totalAmount\": \"5999.94\", \"trackingNumber\": \"LSP-MNRW9K8R-7JRM6C\"}', NULL, 'PENDING', 0, NULL, NULL, NULL, '2026-04-09 22:48:24', '2026-04-09 22:48:24');

--
-- Constraints for dumped tables
--

--
-- Constraints for table `apikeys`
--
ALTER TABLE `apikeys`
  ADD CONSTRAINT `apikeys_ibfk_1` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `apikeys_ibfk_10` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `apikeys_ibfk_11` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `apikeys_ibfk_12` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `apikeys_ibfk_13` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `apikeys_ibfk_14` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `apikeys_ibfk_15` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `apikeys_ibfk_16` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `apikeys_ibfk_17` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `apikeys_ibfk_18` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `apikeys_ibfk_19` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `apikeys_ibfk_2` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `apikeys_ibfk_20` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `apikeys_ibfk_21` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `apikeys_ibfk_22` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `apikeys_ibfk_23` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `apikeys_ibfk_24` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `apikeys_ibfk_25` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `apikeys_ibfk_26` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `apikeys_ibfk_27` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `apikeys_ibfk_28` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `apikeys_ibfk_29` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `apikeys_ibfk_3` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `apikeys_ibfk_30` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `apikeys_ibfk_31` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `apikeys_ibfk_32` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `apikeys_ibfk_33` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `apikeys_ibfk_34` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `apikeys_ibfk_35` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `apikeys_ibfk_4` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `apikeys_ibfk_5` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `apikeys_ibfk_6` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `apikeys_ibfk_7` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `apikeys_ibfk_8` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `apikeys_ibfk_9` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `branches`
--
ALTER TABLE `branches`
  ADD CONSTRAINT `branches_ibfk_1` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `branches_ibfk_10` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `branches_ibfk_11` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `branches_ibfk_12` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `branches_ibfk_13` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `branches_ibfk_14` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `branches_ibfk_15` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `branches_ibfk_16` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `branches_ibfk_17` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `branches_ibfk_18` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `branches_ibfk_19` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `branches_ibfk_2` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `branches_ibfk_20` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `branches_ibfk_21` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `branches_ibfk_22` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `branches_ibfk_23` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `branches_ibfk_24` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `branches_ibfk_25` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `branches_ibfk_26` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `branches_ibfk_27` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `branches_ibfk_28` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `branches_ibfk_29` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `branches_ibfk_3` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `branches_ibfk_30` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `branches_ibfk_31` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `branches_ibfk_32` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `branches_ibfk_33` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `branches_ibfk_34` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `branches_ibfk_35` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `branches_ibfk_36` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `branches_ibfk_4` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `branches_ibfk_5` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `branches_ibfk_6` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `branches_ibfk_7` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `branches_ibfk_8` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `branches_ibfk_9` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `payments_ibfk_10` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `payments_ibfk_11` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `payments_ibfk_12` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `payments_ibfk_13` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `payments_ibfk_14` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `payments_ibfk_15` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `payments_ibfk_16` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `payments_ibfk_17` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `payments_ibfk_18` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `payments_ibfk_19` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `payments_ibfk_2` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `payments_ibfk_20` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `payments_ibfk_21` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `payments_ibfk_22` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `payments_ibfk_23` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `payments_ibfk_24` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `payments_ibfk_25` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `payments_ibfk_26` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `payments_ibfk_27` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `payments_ibfk_28` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `payments_ibfk_29` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `payments_ibfk_3` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `payments_ibfk_30` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `payments_ibfk_31` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `payments_ibfk_32` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `payments_ibfk_33` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `payments_ibfk_34` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `payments_ibfk_35` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `payments_ibfk_4` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `payments_ibfk_5` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `payments_ibfk_6` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `payments_ibfk_7` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `payments_ibfk_8` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `payments_ibfk_9` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `shipmentitems`
--
ALTER TABLE `shipmentitems`
  ADD CONSTRAINT `shipmentitems_ibfk_1` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmentitems_ibfk_10` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmentitems_ibfk_11` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmentitems_ibfk_12` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmentitems_ibfk_13` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmentitems_ibfk_14` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmentitems_ibfk_15` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmentitems_ibfk_16` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmentitems_ibfk_17` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmentitems_ibfk_18` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmentitems_ibfk_19` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmentitems_ibfk_2` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmentitems_ibfk_20` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmentitems_ibfk_21` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmentitems_ibfk_22` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmentitems_ibfk_23` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmentitems_ibfk_24` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmentitems_ibfk_25` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmentitems_ibfk_26` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmentitems_ibfk_27` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmentitems_ibfk_28` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmentitems_ibfk_29` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmentitems_ibfk_3` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmentitems_ibfk_30` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmentitems_ibfk_31` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmentitems_ibfk_32` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmentitems_ibfk_33` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmentitems_ibfk_34` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmentitems_ibfk_35` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmentitems_ibfk_4` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmentitems_ibfk_5` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmentitems_ibfk_6` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmentitems_ibfk_7` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmentitems_ibfk_8` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmentitems_ibfk_9` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `shipments`
--
ALTER TABLE `shipments`
  ADD CONSTRAINT `shipments_ibfk_1` FOREIGN KEY (`senderId`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_10` FOREIGN KEY (`deliveredBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_100` FOREIGN KEY (`deliveredBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_101` FOREIGN KEY (`senderId`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_102` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_103` FOREIGN KEY (`departmentBranchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_104` FOREIGN KEY (`transporterId`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_105` FOREIGN KEY (`deliveredBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_106` FOREIGN KEY (`senderId`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_107` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_108` FOREIGN KEY (`departmentBranchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_109` FOREIGN KEY (`transporterId`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_11` FOREIGN KEY (`senderId`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_110` FOREIGN KEY (`deliveredBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_111` FOREIGN KEY (`senderId`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_112` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_113` FOREIGN KEY (`departmentBranchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_114` FOREIGN KEY (`transporterId`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_115` FOREIGN KEY (`deliveredBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_116` FOREIGN KEY (`senderId`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_117` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_118` FOREIGN KEY (`departmentBranchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_119` FOREIGN KEY (`transporterId`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_12` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_120` FOREIGN KEY (`deliveredBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_121` FOREIGN KEY (`senderId`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_122` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_123` FOREIGN KEY (`departmentBranchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_124` FOREIGN KEY (`transporterId`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_125` FOREIGN KEY (`deliveredBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_126` FOREIGN KEY (`senderId`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_127` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_128` FOREIGN KEY (`departmentBranchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_129` FOREIGN KEY (`transporterId`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_13` FOREIGN KEY (`departmentBranchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_130` FOREIGN KEY (`deliveredBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_131` FOREIGN KEY (`senderId`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_132` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_133` FOREIGN KEY (`departmentBranchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_134` FOREIGN KEY (`transporterId`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_135` FOREIGN KEY (`deliveredBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_136` FOREIGN KEY (`senderId`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_137` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_138` FOREIGN KEY (`departmentBranchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_139` FOREIGN KEY (`transporterId`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_14` FOREIGN KEY (`transporterId`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_140` FOREIGN KEY (`deliveredBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_141` FOREIGN KEY (`senderId`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_142` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_143` FOREIGN KEY (`departmentBranchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_144` FOREIGN KEY (`transporterId`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_145` FOREIGN KEY (`deliveredBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_146` FOREIGN KEY (`senderId`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_147` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_148` FOREIGN KEY (`departmentBranchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_149` FOREIGN KEY (`transporterId`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_15` FOREIGN KEY (`deliveredBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_150` FOREIGN KEY (`deliveredBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_151` FOREIGN KEY (`senderId`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_152` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_153` FOREIGN KEY (`departmentBranchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_154` FOREIGN KEY (`transporterId`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_155` FOREIGN KEY (`deliveredBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_156` FOREIGN KEY (`senderId`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_157` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_158` FOREIGN KEY (`departmentBranchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_159` FOREIGN KEY (`transporterId`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_16` FOREIGN KEY (`senderId`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_160` FOREIGN KEY (`deliveredBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_161` FOREIGN KEY (`senderId`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_162` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_163` FOREIGN KEY (`departmentBranchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_164` FOREIGN KEY (`transporterId`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_165` FOREIGN KEY (`deliveredBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_166` FOREIGN KEY (`senderId`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_167` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_168` FOREIGN KEY (`departmentBranchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_169` FOREIGN KEY (`transporterId`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_17` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_170` FOREIGN KEY (`deliveredBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_171` FOREIGN KEY (`senderId`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_172` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_173` FOREIGN KEY (`departmentBranchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_174` FOREIGN KEY (`transporterId`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_175` FOREIGN KEY (`deliveredBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_18` FOREIGN KEY (`departmentBranchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_19` FOREIGN KEY (`transporterId`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_2` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_20` FOREIGN KEY (`deliveredBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_21` FOREIGN KEY (`senderId`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_22` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_23` FOREIGN KEY (`departmentBranchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_24` FOREIGN KEY (`transporterId`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_25` FOREIGN KEY (`deliveredBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_26` FOREIGN KEY (`senderId`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_27` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_28` FOREIGN KEY (`departmentBranchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_29` FOREIGN KEY (`transporterId`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_3` FOREIGN KEY (`departmentBranchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_30` FOREIGN KEY (`deliveredBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_31` FOREIGN KEY (`senderId`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_32` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_33` FOREIGN KEY (`departmentBranchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_34` FOREIGN KEY (`transporterId`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_35` FOREIGN KEY (`deliveredBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_36` FOREIGN KEY (`senderId`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_37` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_38` FOREIGN KEY (`departmentBranchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_39` FOREIGN KEY (`transporterId`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_4` FOREIGN KEY (`transporterId`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_40` FOREIGN KEY (`deliveredBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_41` FOREIGN KEY (`senderId`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_42` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_43` FOREIGN KEY (`departmentBranchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_44` FOREIGN KEY (`transporterId`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_45` FOREIGN KEY (`deliveredBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_46` FOREIGN KEY (`senderId`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_47` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_48` FOREIGN KEY (`departmentBranchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_49` FOREIGN KEY (`transporterId`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_5` FOREIGN KEY (`deliveredBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_50` FOREIGN KEY (`deliveredBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_51` FOREIGN KEY (`senderId`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_52` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_53` FOREIGN KEY (`departmentBranchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_54` FOREIGN KEY (`transporterId`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_55` FOREIGN KEY (`deliveredBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_56` FOREIGN KEY (`senderId`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_57` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_58` FOREIGN KEY (`departmentBranchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_59` FOREIGN KEY (`transporterId`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_6` FOREIGN KEY (`senderId`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_60` FOREIGN KEY (`deliveredBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_61` FOREIGN KEY (`senderId`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_62` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_63` FOREIGN KEY (`departmentBranchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_64` FOREIGN KEY (`transporterId`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_65` FOREIGN KEY (`deliveredBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_66` FOREIGN KEY (`senderId`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_67` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_68` FOREIGN KEY (`departmentBranchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_69` FOREIGN KEY (`transporterId`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_7` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_70` FOREIGN KEY (`deliveredBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_71` FOREIGN KEY (`senderId`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_72` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_73` FOREIGN KEY (`departmentBranchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_74` FOREIGN KEY (`transporterId`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_75` FOREIGN KEY (`deliveredBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_76` FOREIGN KEY (`senderId`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_77` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_78` FOREIGN KEY (`departmentBranchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_79` FOREIGN KEY (`transporterId`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_8` FOREIGN KEY (`departmentBranchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_80` FOREIGN KEY (`deliveredBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_81` FOREIGN KEY (`senderId`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_82` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_83` FOREIGN KEY (`departmentBranchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_84` FOREIGN KEY (`transporterId`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_85` FOREIGN KEY (`deliveredBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_86` FOREIGN KEY (`senderId`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_87` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_88` FOREIGN KEY (`departmentBranchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_89` FOREIGN KEY (`transporterId`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_9` FOREIGN KEY (`transporterId`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_90` FOREIGN KEY (`deliveredBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_91` FOREIGN KEY (`senderId`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_92` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_93` FOREIGN KEY (`departmentBranchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_94` FOREIGN KEY (`transporterId`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_95` FOREIGN KEY (`deliveredBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_96` FOREIGN KEY (`senderId`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_97` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_98` FOREIGN KEY (`departmentBranchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_99` FOREIGN KEY (`transporterId`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `shipmenttrackings`
--
ALTER TABLE `shipmenttrackings`
  ADD CONSTRAINT `shipmenttrackings_ibfk_1` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmenttrackings_ibfk_10` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmenttrackings_ibfk_11` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmenttrackings_ibfk_12` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmenttrackings_ibfk_13` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmenttrackings_ibfk_14` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmenttrackings_ibfk_15` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmenttrackings_ibfk_16` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmenttrackings_ibfk_17` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmenttrackings_ibfk_18` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmenttrackings_ibfk_19` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmenttrackings_ibfk_2` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmenttrackings_ibfk_20` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmenttrackings_ibfk_21` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmenttrackings_ibfk_22` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmenttrackings_ibfk_23` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmenttrackings_ibfk_24` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmenttrackings_ibfk_25` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmenttrackings_ibfk_26` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmenttrackings_ibfk_27` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmenttrackings_ibfk_28` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmenttrackings_ibfk_29` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmenttrackings_ibfk_3` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmenttrackings_ibfk_30` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmenttrackings_ibfk_31` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmenttrackings_ibfk_32` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmenttrackings_ibfk_33` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmenttrackings_ibfk_34` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmenttrackings_ibfk_35` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmenttrackings_ibfk_4` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmenttrackings_ibfk_5` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmenttrackings_ibfk_6` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmenttrackings_ibfk_7` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmenttrackings_ibfk_8` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmenttrackings_ibfk_9` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_ibfk_1` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_10` FOREIGN KEY (`branchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_11` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_12` FOREIGN KEY (`branchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_13` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_14` FOREIGN KEY (`branchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_15` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_16` FOREIGN KEY (`branchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_17` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_18` FOREIGN KEY (`branchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_19` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_2` FOREIGN KEY (`branchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_20` FOREIGN KEY (`branchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_21` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_22` FOREIGN KEY (`branchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_23` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_24` FOREIGN KEY (`branchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_25` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_26` FOREIGN KEY (`branchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_27` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_28` FOREIGN KEY (`branchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_29` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_3` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_30` FOREIGN KEY (`branchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_31` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_32` FOREIGN KEY (`branchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_33` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_34` FOREIGN KEY (`branchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_35` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_36` FOREIGN KEY (`branchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_37` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_38` FOREIGN KEY (`branchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_39` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_4` FOREIGN KEY (`branchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_40` FOREIGN KEY (`branchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_41` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_42` FOREIGN KEY (`branchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_43` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_44` FOREIGN KEY (`branchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_45` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_46` FOREIGN KEY (`branchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_47` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_48` FOREIGN KEY (`branchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_49` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_5` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_50` FOREIGN KEY (`branchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_51` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_52` FOREIGN KEY (`branchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_53` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_54` FOREIGN KEY (`branchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_55` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_56` FOREIGN KEY (`branchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_57` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_58` FOREIGN KEY (`branchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_59` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_6` FOREIGN KEY (`branchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_60` FOREIGN KEY (`branchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_61` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_62` FOREIGN KEY (`branchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_63` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_64` FOREIGN KEY (`branchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_65` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_66` FOREIGN KEY (`branchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_67` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_68` FOREIGN KEY (`branchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_69` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_7` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_70` FOREIGN KEY (`branchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_71` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_72` FOREIGN KEY (`branchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_8` FOREIGN KEY (`branchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_9` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `webhookevents`
--
ALTER TABLE `webhookevents`
  ADD CONSTRAINT `webhookevents_ibfk_1` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_10` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_11` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_12` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_13` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_14` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_15` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_16` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_17` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_18` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_19` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_2` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_20` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_21` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_22` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_23` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_24` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_25` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_26` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_27` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_28` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_29` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_3` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_30` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_31` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_32` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_33` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_34` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_35` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_36` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_37` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_38` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_39` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_4` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_40` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_41` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_42` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_43` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_44` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_45` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_46` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_47` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_48` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_49` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_5` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_50` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_51` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_52` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_53` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_54` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_55` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_56` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_57` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_58` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_59` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_6` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_60` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_61` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_62` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_63` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_64` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_65` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_66` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_67` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_68` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_69` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_7` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_70` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_8` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_9` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
