-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: localhost    Database: havirkesht_hossein
-- ------------------------------------------------------
-- Server version	8.0.44

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `alembic_version`
--

DROP TABLE IF EXISTS `alembic_version`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `alembic_version` (
  `version_num` varchar(32) NOT NULL,
  PRIMARY KEY (`version_num`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `alembic_version`
--

LOCK TABLES `alembic_version` WRITE;
/*!40000 ALTER TABLE `alembic_version` DISABLE KEYS */;
/*!40000 ALTER TABLE `alembic_version` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bulk_sms_job`
--

DROP TABLE IF EXISTS `bulk_sms_job`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bulk_sms_job` (
  `job_id` varchar(36) DEFAULT NULL,
  `status` varchar(20) DEFAULT NULL,
  `pattern_code` varchar(50) DEFAULT NULL,
  `total_farmers` int DEFAULT NULL,
  `processed_farmers` int DEFAULT NULL,
  `succeeded_farmers` int DEFAULT NULL,
  `failed_farmers` int DEFAULT NULL,
  `completed_at` timestamp NULL DEFAULT NULL,
  `farmer_ids` json DEFAULT NULL,
  `succeeded_farmer_ids` json DEFAULT NULL,
  `failed_farmer_ids` json DEFAULT NULL,
  `failed_sms_details` json DEFAULT NULL,
  `config` json DEFAULT NULL,
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bulk_sms_job`
--

LOCK TABLES `bulk_sms_job` WRITE;
/*!40000 ALTER TABLE `bulk_sms_job` DISABLE KEYS */;
/*!40000 ALTER TABLE `bulk_sms_job` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `carriage`
--

DROP TABLE IF EXISTS `carriage`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `carriage` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `farmer_id` bigint unsigned DEFAULT NULL,
  `village_id` bigint unsigned DEFAULT NULL,
  `loading_date` varchar(255) DEFAULT NULL,
  `weight` double DEFAULT NULL,
  `destination` bigint unsigned DEFAULT NULL,
  `carriage_fee_per_ton` double DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `farmer_id` (`farmer_id`),
  KEY `village_id` (`village_id`),
  CONSTRAINT `carriage_ibfk_1` FOREIGN KEY (`farmer_id`) REFERENCES `farmer` (`farmer_id`),
  CONSTRAINT `carriage_ibfk_2` FOREIGN KEY (`village_id`) REFERENCES `village` (`village_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `carriage`
--

LOCK TABLES `carriage` WRITE;
/*!40000 ALTER TABLE `carriage` DISABLE KEYS */;
/*!40000 ALTER TABLE `carriage` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `carriage_status`
--

DROP TABLE IF EXISTS `carriage_status`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `carriage_status` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `carriage_id` bigint unsigned DEFAULT NULL,
  `driver_id` bigint DEFAULT NULL,
  `carried` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `carriage_id` (`carriage_id`),
  KEY `driver_id` (`driver_id`),
  CONSTRAINT `carriage_status_ibfk_1` FOREIGN KEY (`carriage_id`) REFERENCES `carriage` (`id`),
  CONSTRAINT `carriage_status_ibfk_2` FOREIGN KEY (`driver_id`) REFERENCES `driver` (`driver_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `carriage_status`
--

LOCK TABLES `carriage_status` WRITE;
/*!40000 ALTER TABLE `carriage_status` DISABLE KEYS */;
/*!40000 ALTER TABLE `carriage_status` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cars`
--

DROP TABLE IF EXISTS `cars`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cars` (
  `car_id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`car_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cars`
--

LOCK TABLES `cars` WRITE;
/*!40000 ALTER TABLE `cars` DISABLE KEYS */;
/*!40000 ALTER TABLE `cars` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `city`
--

DROP TABLE IF EXISTS `city`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `city` (
  `city_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `city` varchar(255) DEFAULT NULL,
  `province_id` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`city_id`),
  KEY `province_id` (`province_id`),
  CONSTRAINT `city_ibfk_1` FOREIGN KEY (`province_id`) REFERENCES `province` (`province_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `city`
--

LOCK TABLES `city` WRITE;
/*!40000 ALTER TABLE `city` DISABLE KEYS */;
INSERT INTO `city` VALUES (2,'khorramabad',5,'2025-12-19 14:05:30','2025-12-19 14:05:30'),(4,'tafresh',8,'2025-12-19 16:09:11','2025-12-19 16:09:11'),(5,'mashhad',10,'2026-02-01 12:21:52','2026-02-01 12:21:52');
/*!40000 ALTER TABLE `city` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `commitment`
--

DROP TABLE IF EXISTS `commitment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `commitment` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `crop_year_id` bigint unsigned DEFAULT NULL,
  `farmer_id` bigint unsigned DEFAULT NULL,
  `amount` double DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `crop_year_id` (`crop_year_id`),
  KEY `farmer_id` (`farmer_id`),
  CONSTRAINT `commitment_ibfk_1` FOREIGN KEY (`crop_year_id`) REFERENCES `crop_year` (`crop_year_id`),
  CONSTRAINT `commitment_ibfk_2` FOREIGN KEY (`farmer_id`) REFERENCES `farmer` (`farmer_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `commitment`
--

LOCK TABLES `commitment` WRITE;
/*!40000 ALTER TABLE `commitment` DISABLE KEYS */;
/*!40000 ALTER TABLE `commitment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `crop_year`
--

DROP TABLE IF EXISTS `crop_year`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `crop_year` (
  `crop_year_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `crop_year_name` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`crop_year_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `crop_year`
--

LOCK TABLES `crop_year` WRITE;
/*!40000 ALTER TABLE `crop_year` DISABLE KEYS */;
/*!40000 ALTER TABLE `crop_year` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `driver`
--

DROP TABLE IF EXISTS `driver`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `driver` (
  `driver_id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `last_name` varchar(255) DEFAULT NULL,
  `national_code` varchar(10) DEFAULT NULL,
  `phone_number` varchar(11) DEFAULT NULL,
  `car_id` bigint DEFAULT NULL,
  `license_plate` varchar(255) DEFAULT NULL,
  `capacity_ton` double DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`driver_id`),
  KEY `car_id` (`car_id`),
  CONSTRAINT `driver_ibfk_1` FOREIGN KEY (`car_id`) REFERENCES `cars` (`car_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `driver`
--

LOCK TABLES `driver` WRITE;
/*!40000 ALTER TABLE `driver` DISABLE KEYS */;
/*!40000 ALTER TABLE `driver` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `factory`
--

DROP TABLE IF EXISTS `factory`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `factory` (
  `factory_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `factory_name` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`factory_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `factory`
--

LOCK TABLES `factory` WRITE;
/*!40000 ALTER TABLE `factory` DISABLE KEYS */;
INSERT INTO `factory` VALUES (2,'havir','2025-12-19 16:10:04','2025-12-19 16:10:04');
/*!40000 ALTER TABLE `factory` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `factory_commitment_tonnage`
--

DROP TABLE IF EXISTS `factory_commitment_tonnage`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `factory_commitment_tonnage` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `factory_id` bigint unsigned DEFAULT NULL,
  `crop_year_id` bigint unsigned DEFAULT NULL,
  `committed_tonnage_amount` double DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `factory_id` (`factory_id`),
  KEY `crop_year_id` (`crop_year_id`),
  CONSTRAINT `factory_commitment_tonnage_ibfk_1` FOREIGN KEY (`factory_id`) REFERENCES `factory` (`factory_id`),
  CONSTRAINT `factory_commitment_tonnage_ibfk_2` FOREIGN KEY (`crop_year_id`) REFERENCES `crop_year` (`crop_year_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `factory_commitment_tonnage`
--

LOCK TABLES `factory_commitment_tonnage` WRITE;
/*!40000 ALTER TABLE `factory_commitment_tonnage` DISABLE KEYS */;
/*!40000 ALTER TABLE `factory_commitment_tonnage` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `factory_payment`
--

DROP TABLE IF EXISTS `factory_payment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `factory_payment` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned DEFAULT NULL,
  `crop_year_id` bigint unsigned DEFAULT NULL,
  `factory_id` bigint unsigned DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `date_factory` datetime DEFAULT NULL,
  `price` double DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  KEY `factory_id` (`factory_id`),
  KEY `crop_year_id` (`crop_year_id`),
  CONSTRAINT `factory_payment_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`),
  CONSTRAINT `factory_payment_ibfk_2` FOREIGN KEY (`factory_id`) REFERENCES `factory` (`factory_id`),
  CONSTRAINT `factory_payment_ibfk_3` FOREIGN KEY (`crop_year_id`) REFERENCES `crop_year` (`crop_year_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `factory_payment`
--

LOCK TABLES `factory_payment` WRITE;
/*!40000 ALTER TABLE `factory_payment` DISABLE KEYS */;
/*!40000 ALTER TABLE `factory_payment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `factory_pesticide`
--

DROP TABLE IF EXISTS `factory_pesticide`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `factory_pesticide` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `factory_id` bigint unsigned DEFAULT NULL,
  `pesticide_id` bigint unsigned DEFAULT NULL,
  `crop_year_id` bigint unsigned DEFAULT NULL,
  `amount` double DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `factory_id` (`factory_id`),
  KEY `pesticide_id` (`pesticide_id`),
  KEY `crop_year_id` (`crop_year_id`),
  CONSTRAINT `factory_pesticide_ibfk_1` FOREIGN KEY (`factory_id`) REFERENCES `factory` (`factory_id`),
  CONSTRAINT `factory_pesticide_ibfk_2` FOREIGN KEY (`pesticide_id`) REFERENCES `pesticide` (`pesticide_id`),
  CONSTRAINT `factory_pesticide_ibfk_3` FOREIGN KEY (`crop_year_id`) REFERENCES `crop_year` (`crop_year_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `factory_pesticide`
--

LOCK TABLES `factory_pesticide` WRITE;
/*!40000 ALTER TABLE `factory_pesticide` DISABLE KEYS */;
/*!40000 ALTER TABLE `factory_pesticide` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `factory_seed`
--

DROP TABLE IF EXISTS `factory_seed`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `factory_seed` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `factory_id` bigint unsigned DEFAULT NULL,
  `seed_id` bigint unsigned DEFAULT NULL,
  `crop_year_id` bigint unsigned DEFAULT NULL,
  `amount` double DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `factory_id` (`factory_id`),
  KEY `seed_id` (`seed_id`),
  KEY `crop_year_id` (`crop_year_id`),
  CONSTRAINT `factory_seed_ibfk_1` FOREIGN KEY (`factory_id`) REFERENCES `factory` (`factory_id`),
  CONSTRAINT `factory_seed_ibfk_2` FOREIGN KEY (`seed_id`) REFERENCES `seed` (`seed_id`),
  CONSTRAINT `factory_seed_ibfk_3` FOREIGN KEY (`crop_year_id`) REFERENCES `crop_year` (`crop_year_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `factory_seed`
--

LOCK TABLES `factory_seed` WRITE;
/*!40000 ALTER TABLE `factory_seed` DISABLE KEYS */;
/*!40000 ALTER TABLE `factory_seed` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `factory_sugar`
--

DROP TABLE IF EXISTS `factory_sugar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `factory_sugar` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `factory_id` bigint unsigned DEFAULT NULL,
  `crop_year_id` bigint unsigned DEFAULT NULL,
  `sugar_weight_received_factory` double DEFAULT NULL,
  `sugar_price_received_factory` double DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `factory_id` (`factory_id`),
  KEY `crop_year_id` (`crop_year_id`),
  CONSTRAINT `factory_sugar_ibfk_1` FOREIGN KEY (`factory_id`) REFERENCES `factory` (`factory_id`),
  CONSTRAINT `factory_sugar_ibfk_2` FOREIGN KEY (`crop_year_id`) REFERENCES `crop_year` (`crop_year_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `factory_sugar`
--

LOCK TABLES `factory_sugar` WRITE;
/*!40000 ALTER TABLE `factory_sugar` DISABLE KEYS */;
/*!40000 ALTER TABLE `factory_sugar` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `factory_waste`
--

DROP TABLE IF EXISTS `factory_waste`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `factory_waste` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `factory_id` bigint unsigned DEFAULT NULL,
  `crop_year_id` bigint unsigned DEFAULT NULL,
  `waste_weight_received_factory` double DEFAULT NULL,
  `waste_price_received_factory` double DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `factory_id` (`factory_id`),
  KEY `crop_year_id` (`crop_year_id`),
  CONSTRAINT `factory_waste_ibfk_1` FOREIGN KEY (`factory_id`) REFERENCES `factory` (`factory_id`),
  CONSTRAINT `factory_waste_ibfk_2` FOREIGN KEY (`crop_year_id`) REFERENCES `crop_year` (`crop_year_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `factory_waste`
--

LOCK TABLES `factory_waste` WRITE;
/*!40000 ALTER TABLE `factory_waste` DISABLE KEYS */;
/*!40000 ALTER TABLE `factory_waste` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `farmer`
--

DROP TABLE IF EXISTS `farmer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `farmer` (
  `farmer_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `national_id` varchar(255) DEFAULT NULL,
  `full_name` varchar(255) DEFAULT NULL,
  `father_name` varchar(255) DEFAULT NULL,
  `phone_number` varchar(255) DEFAULT NULL,
  `sheba_number_1` varchar(255) DEFAULT NULL,
  `sheba_number_2` varchar(255) DEFAULT NULL,
  `card_number` varchar(255) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`farmer_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `farmer`
--

LOCK TABLES `farmer` WRITE;
/*!40000 ALTER TABLE `farmer` DISABLE KEYS */;
/*!40000 ALTER TABLE `farmer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `farmers_guarantee`
--

DROP TABLE IF EXISTS `farmers_guarantee`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `farmers_guarantee` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `guarantor_farmer_id` bigint unsigned DEFAULT NULL,
  `guaranteed_farmer_id` bigint unsigned DEFAULT NULL,
  `guarantee_price` double DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `guarantor_farmer_id` (`guarantor_farmer_id`),
  KEY `guaranteed_farmer_id` (`guaranteed_farmer_id`),
  CONSTRAINT `farmers_guarantee_ibfk_1` FOREIGN KEY (`guarantor_farmer_id`) REFERENCES `farmer` (`farmer_id`),
  CONSTRAINT `farmers_guarantee_ibfk_2` FOREIGN KEY (`guaranteed_farmer_id`) REFERENCES `farmer` (`farmer_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `farmers_guarantee`
--

LOCK TABLES `farmers_guarantee` WRITE;
/*!40000 ALTER TABLE `farmers_guarantee` DISABLE KEYS */;
/*!40000 ALTER TABLE `farmers_guarantee` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `farmers_invoice_paid`
--

DROP TABLE IF EXISTS `farmers_invoice_paid`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `farmers_invoice_paid` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `farmer_id` bigint unsigned DEFAULT NULL,
  `crop_year_id` bigint unsigned DEFAULT NULL,
  `paid` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `farmer_id` (`farmer_id`),
  KEY `crop_year_id` (`crop_year_id`),
  CONSTRAINT `farmers_invoice_paid_ibfk_1` FOREIGN KEY (`farmer_id`) REFERENCES `farmer` (`farmer_id`),
  CONSTRAINT `farmers_invoice_paid_ibfk_2` FOREIGN KEY (`crop_year_id`) REFERENCES `crop_year` (`crop_year_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `farmers_invoice_paid`
--

LOCK TABLES `farmers_invoice_paid` WRITE;
/*!40000 ALTER TABLE `farmers_invoice_paid` DISABLE KEYS */;
/*!40000 ALTER TABLE `farmers_invoice_paid` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `farmers_load`
--

DROP TABLE IF EXISTS `farmers_load`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `farmers_load` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `farmer_id` bigint unsigned DEFAULT NULL,
  `factory_id` bigint unsigned DEFAULT NULL,
  `date` varchar(255) DEFAULT NULL,
  `load_number` varchar(255) DEFAULT NULL,
  `driver_number` varchar(255) DEFAULT NULL,
  `phone_number` varchar(255) DEFAULT NULL,
  `total_weight` double DEFAULT NULL,
  `dirt_weight` double DEFAULT NULL,
  `pest_weight` double DEFAULT NULL,
  `pure_weight` double DEFAULT NULL,
  `sugar_beet_polarity` double DEFAULT NULL,
  `price_per_kilo` double DEFAULT NULL,
  `rent_help` double DEFAULT NULL,
  `transportation_cost` double DEFAULT NULL,
  `quota_sugar_price` double DEFAULT NULL,
  `quota_pulp_price` double DEFAULT NULL,
  `pure_payable` double DEFAULT NULL,
  `crop_year_id` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `farmer_id` (`farmer_id`),
  KEY `factory_id` (`factory_id`),
  KEY `crop_year_id` (`crop_year_id`),
  CONSTRAINT `farmers_load_ibfk_1` FOREIGN KEY (`farmer_id`) REFERENCES `farmer` (`farmer_id`),
  CONSTRAINT `farmers_load_ibfk_2` FOREIGN KEY (`factory_id`) REFERENCES `factory` (`factory_id`),
  CONSTRAINT `farmers_load_ibfk_3` FOREIGN KEY (`crop_year_id`) REFERENCES `crop_year` (`crop_year_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `farmers_load`
--

LOCK TABLES `farmers_load` WRITE;
/*!40000 ALTER TABLE `farmers_load` DISABLE KEYS */;
/*!40000 ALTER TABLE `farmers_load` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `farmers_payment`
--

DROP TABLE IF EXISTS `farmers_payment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `farmers_payment` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `payment_lyte` bigint unsigned DEFAULT NULL,
  `farmer_id` bigint unsigned DEFAULT NULL,
  `price` double DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `farmer_id` (`farmer_id`),
  CONSTRAINT `farmers_payment_ibfk_1` FOREIGN KEY (`farmer_id`) REFERENCES `farmer` (`farmer_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `farmers_payment`
--

LOCK TABLES `farmers_payment` WRITE;
/*!40000 ALTER TABLE `farmers_payment` DISABLE KEYS */;
/*!40000 ALTER TABLE `farmers_payment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `farmers_pesticide`
--

DROP TABLE IF EXISTS `farmers_pesticide`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `farmers_pesticide` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `commitment_id` bigint unsigned DEFAULT NULL,
  `pesticide_id` bigint unsigned DEFAULT NULL,
  `pesticide_amount` double DEFAULT NULL,
  `crop_year_id` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `factory_id` bigint unsigned DEFAULT NULL,
  `price` double DEFAULT NULL,
  `price_for_all_farmers_check` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `commitment_id` (`commitment_id`),
  KEY `pesticide_id` (`pesticide_id`),
  KEY `crop_year_id` (`crop_year_id`),
  KEY `factory_id` (`factory_id`),
  CONSTRAINT `farmers_pesticide_ibfk_1` FOREIGN KEY (`commitment_id`) REFERENCES `commitment` (`id`),
  CONSTRAINT `farmers_pesticide_ibfk_2` FOREIGN KEY (`pesticide_id`) REFERENCES `pesticide` (`pesticide_id`),
  CONSTRAINT `farmers_pesticide_ibfk_3` FOREIGN KEY (`crop_year_id`) REFERENCES `crop_year` (`crop_year_id`),
  CONSTRAINT `farmers_pesticide_ibfk_4` FOREIGN KEY (`factory_id`) REFERENCES `factory` (`factory_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `farmers_pesticide`
--

LOCK TABLES `farmers_pesticide` WRITE;
/*!40000 ALTER TABLE `farmers_pesticide` DISABLE KEYS */;
/*!40000 ALTER TABLE `farmers_pesticide` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `farmers_seed`
--

DROP TABLE IF EXISTS `farmers_seed`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `farmers_seed` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `commitment_id` bigint unsigned DEFAULT NULL,
  `seed_id` bigint unsigned DEFAULT NULL,
  `seed_amount` double DEFAULT NULL,
  `crop_year_id` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `factory_id` bigint unsigned DEFAULT NULL,
  `price` double DEFAULT NULL,
  `price_for_all_farmers_check` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `commitment_id` (`commitment_id`),
  KEY `seed_id` (`seed_id`),
  KEY `crop_year_id` (`crop_year_id`),
  KEY `factory_id` (`factory_id`),
  CONSTRAINT `farmers_seed_ibfk_1` FOREIGN KEY (`commitment_id`) REFERENCES `commitment` (`id`),
  CONSTRAINT `farmers_seed_ibfk_2` FOREIGN KEY (`seed_id`) REFERENCES `seed` (`seed_id`),
  CONSTRAINT `farmers_seed_ibfk_3` FOREIGN KEY (`crop_year_id`) REFERENCES `crop_year` (`crop_year_id`),
  CONSTRAINT `farmers_seed_ibfk_4` FOREIGN KEY (`factory_id`) REFERENCES `factory` (`factory_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `farmers_seed`
--

LOCK TABLES `farmers_seed` WRITE;
/*!40000 ALTER TABLE `farmers_seed` DISABLE KEYS */;
/*!40000 ALTER TABLE `farmers_seed` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `farmers_sugar_delivery`
--

DROP TABLE IF EXISTS `farmers_sugar_delivery`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `farmers_sugar_delivery` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `farmer_id` bigint unsigned DEFAULT NULL,
  `sugar_delivered` double DEFAULT NULL,
  `sugar_price_per_kilo` double DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `farmer_id` (`farmer_id`),
  CONSTRAINT `farmers_sugar_delivery_ibfk_1` FOREIGN KEY (`farmer_id`) REFERENCES `farmer` (`farmer_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `farmers_sugar_delivery`
--

LOCK TABLES `farmers_sugar_delivery` WRITE;
/*!40000 ALTER TABLE `farmers_sugar_delivery` DISABLE KEYS */;
/*!40000 ALTER TABLE `farmers_sugar_delivery` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `farmers_waste_delivery`
--

DROP TABLE IF EXISTS `farmers_waste_delivery`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `farmers_waste_delivery` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `farmer_id` bigint unsigned DEFAULT NULL,
  `waste_delivered` double DEFAULT NULL,
  `waste_price_per_kilo` double DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `farmer_id` (`farmer_id`),
  CONSTRAINT `farmers_waste_delivery_ibfk_1` FOREIGN KEY (`farmer_id`) REFERENCES `farmer` (`farmer_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `farmers_waste_delivery`
--

LOCK TABLES `farmers_waste_delivery` WRITE;
/*!40000 ALTER TABLE `farmers_waste_delivery` DISABLE KEYS */;
/*!40000 ALTER TABLE `farmers_waste_delivery` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `measure_unit`
--

DROP TABLE IF EXISTS `measure_unit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `measure_unit` (
  `measure_unit_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `unit_name` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`measure_unit_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `measure_unit`
--

LOCK TABLES `measure_unit` WRITE;
/*!40000 ALTER TABLE `measure_unit` DISABLE KEYS */;
INSERT INTO `measure_unit` VALUES (2,'havir','2025-12-19 16:10:28','2025-12-19 16:10:28');
/*!40000 ALTER TABLE `measure_unit` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payment_reason`
--

DROP TABLE IF EXISTS `payment_reason`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment_reason` (
  `payment_reason_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `reason_name` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`payment_reason_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment_reason`
--

LOCK TABLES `payment_reason` WRITE;
/*!40000 ALTER TABLE `payment_reason` DISABLE KEYS */;
/*!40000 ALTER TABLE `payment_reason` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pesticide`
--

DROP TABLE IF EXISTS `pesticide`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pesticide` (
  `pesticide_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `pesticide_name` varchar(255) DEFAULT NULL,
  `measure_unit_id` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`pesticide_id`),
  KEY `measure_unit_id` (`measure_unit_id`),
  CONSTRAINT `pesticide_ibfk_1` FOREIGN KEY (`measure_unit_id`) REFERENCES `measure_unit` (`measure_unit_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pesticide`
--

LOCK TABLES `pesticide` WRITE;
/*!40000 ALTER TABLE `pesticide` DISABLE KEYS */;
/*!40000 ALTER TABLE `pesticide` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product`
--

DROP TABLE IF EXISTS `product`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `product_name` varchar(255) DEFAULT NULL,
  `crop_year_id` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `crop_year_id` (`crop_year_id`),
  CONSTRAINT `product_ibfk_1` FOREIGN KEY (`crop_year_id`) REFERENCES `crop_year` (`crop_year_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product`
--

LOCK TABLES `product` WRITE;
/*!40000 ALTER TABLE `product` DISABLE KEYS */;
/*!40000 ALTER TABLE `product` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_price`
--

DROP TABLE IF EXISTS `product_price`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_price` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `crop_year_id` bigint unsigned DEFAULT NULL,
  `product_price` double DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `crop_year_id` (`crop_year_id`),
  CONSTRAINT `product_price_ibfk_1` FOREIGN KEY (`crop_year_id`) REFERENCES `crop_year` (`crop_year_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_price`
--

LOCK TABLES `product_price` WRITE;
/*!40000 ALTER TABLE `product_price` DISABLE KEYS */;
/*!40000 ALTER TABLE `product_price` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `province`
--

DROP TABLE IF EXISTS `province`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `province` (
  `province_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `province` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`province_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `province`
--

LOCK TABLES `province` WRITE;
/*!40000 ALTER TABLE `province` DISABLE KEYS */;
INSERT INTO `province` VALUES (5,'lorestan','2025-12-19 14:05:15','2025-12-19 14:05:15'),(8,'markazi','2025-12-19 16:08:46','2025-12-19 16:08:46'),(9,'Tehran','2026-01-23 07:45:29','2026-01-23 07:45:29'),(10,'khorasan razavi','2026-02-01 12:21:41','2026-02-01 12:21:41');
/*!40000 ALTER TABLE `province` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `purity_price`
--

DROP TABLE IF EXISTS `purity_price`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `purity_price` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `crop_year_id` bigint unsigned DEFAULT NULL,
  `price` double DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `crop_year_id` (`crop_year_id`),
  CONSTRAINT `purity_price_ibfk_1` FOREIGN KEY (`crop_year_id`) REFERENCES `crop_year` (`crop_year_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `purity_price`
--

LOCK TABLES `purity_price` WRITE;
/*!40000 ALTER TABLE `purity_price` DISABLE KEYS */;
/*!40000 ALTER TABLE `purity_price` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `roles` (
  `role_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `scopes` text,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`role_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES (1,'admin','[\"users:read\",\"users:write\",\"roles:read\",\"roles:write\",\"all\"]','2025-11-22 22:40:09','2025-11-22 22:40:09'),(2,'supervisor','[\"users:read\",\"farmers:read\",\"farmers:write\"]','2025-11-22 22:40:09','2025-11-22 22:40:09'),(3,'operator','[\"users:read\",\"farmers:read\"]','2025-11-22 22:40:09','2025-11-22 22:40:09'),(4,'viewer','[\"users:read\"]','2025-11-22 22:40:09','2025-11-22 22:40:09');
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `seed`
--

DROP TABLE IF EXISTS `seed`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `seed` (
  `seed_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `seed_name` varchar(255) DEFAULT NULL,
  `measure_unit_id` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`seed_id`),
  KEY `measure_unit_id` (`measure_unit_id`),
  CONSTRAINT `seed_ibfk_1` FOREIGN KEY (`measure_unit_id`) REFERENCES `measure_unit` (`measure_unit_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `seed`
--

LOCK TABLES `seed` WRITE;
/*!40000 ALTER TABLE `seed` DISABLE KEYS */;
/*!40000 ALTER TABLE `seed` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `supervisor`
--

DROP TABLE IF EXISTS `supervisor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `supervisor` (
  `supervisor_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `national_id` bigint DEFAULT NULL,
  `degree` varchar(255) DEFAULT NULL,
  `phone` bigint DEFAULT NULL,
  `shaba_id` varchar(255) DEFAULT NULL,
  `bank_name` varchar(255) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `capacity` int DEFAULT NULL,
  `supervision_permit` varchar(255) DEFAULT NULL,
  `lat` double DEFAULT NULL,
  `lng` double DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`supervisor_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `supervisor`
--

LOCK TABLES `supervisor` WRITE;
/*!40000 ALTER TABLE `supervisor` DISABLE KEYS */;
/*!40000 ALTER TABLE `supervisor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `token_blacklist`
--

DROP TABLE IF EXISTS `token_blacklist`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `token_blacklist` (
  `token_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `token` varchar(255) DEFAULT NULL,
  `blacklisted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`token_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `token_blacklist`
--

LOCK TABLES `token_blacklist` WRITE;
/*!40000 ALTER TABLE `token_blacklist` DISABLE KEYS */;
/*!40000 ALTER TABLE `token_blacklist` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `user_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `username` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `fullname` varchar(255) DEFAULT NULL,
  `phone_number` varchar(15) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `disabled` tinyint(1) DEFAULT NULL,
  `role_id` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`user_id`),
  KEY `role_id` (`role_id`),
  CONSTRAINT `users_ibfk_1` FOREIGN KEY (`role_id`) REFERENCES `roles` (`role_id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'hossein1','hossein59','Hossein Test','09123456789','hossein@example.com',0,1,'2025-11-22 23:21:15','2025-11-22 23:21:15'),(2,'hossein65','','hosseinkhaleghi','09199256874','hosseinkhkh@example.com',0,2,'2025-11-22 20:15:58','2025-12-19 16:11:01'),(3,'hamidreza','','hamidmusa','09368965547','hamiid@yahoo.com',0,4,'2025-11-23 05:49:09','2025-12-19 15:51:55'),(4,'amirhossein5','','amirhosseintaheri','09166587845','amirhh256@example.com',0,1,'2025-12-14 07:50:16','2026-02-01 12:21:04'),(5,'asdafs','jkassa','delsakhanaki','09212986547','delsa1393@example.com',0,1,'2025-12-15 02:25:02','2025-12-15 02:25:02'),(6,'hossein','hossein','hosseinkhanaki','09104256236','hosseinkhanaki02@gmail.com.com',0,1,'2025-12-19 14:48:17','2025-12-19 14:48:17'),(7,'soheil1380','@Soheil','soheilahmadi','09166996197','soheilahmadi@gmail.com',0,2,'2025-12-29 03:36:33','2025-12-29 03:36:33');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `village`
--

DROP TABLE IF EXISTS `village`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `village` (
  `village_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `village` varchar(255) DEFAULT NULL,
  `city_id` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`village_id`),
  KEY `city_id` (`city_id`),
  CONSTRAINT `village_ibfk_1` FOREIGN KEY (`city_id`) REFERENCES `city` (`city_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `village`
--

LOCK TABLES `village` WRITE;
/*!40000 ALTER TABLE `village` DISABLE KEYS */;
INSERT INTO `village` VALUES (2,'khhanak',4,'2025-12-19 16:09:38','2025-12-19 16:09:38');
/*!40000 ALTER TABLE `village` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-02-01 20:47:47
