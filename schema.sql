-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Apr 09, 2026 at 10:13 AM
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
  UNIQUE KEY `registrationNumber_16` (`registrationNumber`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `companies`
--

INSERT INTO `companies` (`id`, `name`, `registrationNumber`, `email`, `phone`, `country`, `city`, `address`, `taxId`, `status`, `currency`, `allowApiIntegration`, `allowWebhooks`, `logoUrl`, `createdAt`, `updatedAt`) VALUES
('e2f4e20f-03d1-40a6-9c83-1c396990ed4a', 'KANYALOG', '2345', 'kanya@logitrack.com', '+250788855165', 'RW', 'KIGALI', 'KIGALI', NULL, 'ACTIVE', 'RWF', 0, 0, NULL, '2026-04-07 21:48:17', '2026-04-07 21:48:17');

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
  KEY `payments_shipment_id` (`shipmentId`),
  KEY `payments_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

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
('009_create_webhook_events.js');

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
  KEY `departmentBranchId` (`departmentBranchId`),
  KEY `transporterId` (`transporterId`),
  KEY `deliveredBy` (`deliveredBy`),
  KEY `shipments_tracking_number` (`trackingNumber`),
  KEY `shipments_status` (`status`),
  KEY `shipments_company_id` (`companyId`),
  KEY `shipments_sender_id` (`senderId`),
  KEY `shipments_created_at` (`createdAt`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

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
  `role` enum('SUPER_ADMIN','COMPANY_ADMIN','DISPATCH_AGENT','RECOVERY_OFFICER','COMPANY_AGENT','INDEPENDENT_USER') NOT NULL DEFAULT 'INDEPENDENT_USER',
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
  KEY `branchId` (`branchId`),
  KEY `users_email` (`email`),
  KEY `users_company_id` (`companyId`),
  KEY `users_role` (`role`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `firstName`, `lastName`, `email`, `phone`, `password`, `role`, `status`, `companyId`, `branchId`, `lastLogin`, `createdAt`, `updatedAt`) VALUES
('132335cb-06a2-499b-bbf4-a699a2d9ed17', 'Kanyandekwe', 'janvier', 'admin@logitrack.com', '+250784748493', '$2b$10$Sr3gPazbthm8nBYb2aKqauPhhCklON2NdDzg/zwc9e449ZlEcEvjW', 'COMPANY_ADMIN', 'ACTIVE', 'e2f4e20f-03d1-40a6-9c83-1c396990ed4a', NULL, '2026-04-08 22:19:31', '2026-04-07 21:48:17', '2026-04-08 22:19:31'),
('2795322c-32a7-11f1-ab91-00155d06a2c3', 'BENIMANA', 'Josue', 'johab15@yahoo.fr', '+250788855172', '$2b$10$Im8Y6q8/9joYyJ1onazSbu/4Bsy6ZBY0KqFqBqCtlPbJpwlmmqOFu', 'SUPER_ADMIN', 'ACTIVE', NULL, NULL, '2026-04-08 22:17:45', '2026-04-07 17:28:12', '2026-04-08 22:17:45'),
('2c204b98-696a-450c-9ac5-c1169a4428ee', 'Mukamana ', 'Naila', 'naila@logiteck.com', '+250788856263', '$2b$10$c2iDxJg3ZBXkK0xNd9YHEu7/ZEqx6/CWaPocKaa68Fr/yF/SDTbn2', 'DISPATCH_AGENT', 'ACTIVE', 'e2f4e20f-03d1-40a6-9c83-1c396990ed4a', NULL, '2026-04-08 22:21:31', '2026-04-07 22:51:05', '2026-04-08 22:21:31'),
('4fed8093-c8cd-4b13-9bef-a0584c539827', 'MUSINGA ', 'Brian', 'brian@gmail.com', '+250788845363', '$2b$10$lg6VofsIHzGHr2O7nXfI8eQrDxHRHINRoflKAN4hAj/RDE9KREnTu', 'INDEPENDENT_USER', 'ACTIVE', 'e2f4e20f-03d1-40a6-9c83-1c396990ed4a', NULL, '2026-04-08 22:22:37', '2026-04-08 09:14:16', '2026-04-08 22:22:37'),
('5cec9a0f-8d2d-4869-80c4-de2bd016f521', 'KAYIRANGA', 'Ernest', 'kayiranga@logitrack.com', '+2507883762367', '$2b$10$DP4tGs7q2ReBx2xd3ALXuerag4bBtbxPY4HzgwbuHKTcymo7dLUZa', 'RECOVERY_OFFICER', 'ACTIVE', 'e2f4e20f-03d1-40a6-9c83-1c396990ed4a', NULL, '2026-04-08 08:33:22', '2026-04-07 23:05:50', '2026-04-08 08:33:22'),
('d1653fab-24da-448e-9ab6-529ed09ef136', 'KARENGERA', 'Gerard', 'karengera@logitrack.com', '+250788633456', '$2b$10$jVLQjPzdVzr/MX9blystCe.WHP7DyecIkB0oH9eT1ABPHaidbPjY2', 'COMPANY_AGENT', 'ACTIVE', 'e2f4e20f-03d1-40a6-9c83-1c396990ed4a', NULL, '2026-04-08 09:10:46', '2026-04-08 09:03:07', '2026-04-08 09:10:46');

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
  ADD CONSTRAINT `apikeys_ibfk_2` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `apikeys_ibfk_3` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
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
  ADD CONSTRAINT `branches_ibfk_2` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `branches_ibfk_3` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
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
  ADD CONSTRAINT `payments_ibfk_2` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `payments_ibfk_3` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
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
  ADD CONSTRAINT `shipmentitems_ibfk_2` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmentitems_ibfk_3` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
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
  ADD CONSTRAINT `shipments_ibfk_11` FOREIGN KEY (`senderId`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_12` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_13` FOREIGN KEY (`departmentBranchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_14` FOREIGN KEY (`transporterId`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_15` FOREIGN KEY (`deliveredBy`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_16` FOREIGN KEY (`senderId`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `shipments_ibfk_17` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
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
  ADD CONSTRAINT `shipments_ibfk_9` FOREIGN KEY (`transporterId`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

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
  ADD CONSTRAINT `shipmenttrackings_ibfk_2` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `shipmenttrackings_ibfk_3` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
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
  ADD CONSTRAINT `users_ibfk_4` FOREIGN KEY (`branchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_5` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_6` FOREIGN KEY (`branchId`) REFERENCES `branches` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_ibfk_7` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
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
  ADD CONSTRAINT `webhookevents_ibfk_4` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_5` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_6` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_7` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_8` FOREIGN KEY (`shipmentId`) REFERENCES `shipments` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `webhookevents_ibfk_9` FOREIGN KEY (`companyId`) REFERENCES `companies` (`id`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
