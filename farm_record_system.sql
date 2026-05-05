-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: localhost    Database: farm_record_system
-- ------------------------------------------------------
-- Server version	8.0.45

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
-- Table structure for table `crop`
--

DROP TABLE IF EXISTS `crop`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `crop` (
  `crop_id` int NOT NULL AUTO_INCREMENT,
  `crop_name` varchar(100) NOT NULL,
  `variety` varchar(100) DEFAULT NULL,
  `planting_season` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`crop_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `crop`
--

LOCK TABLES `crop` WRITE;
/*!40000 ALTER TABLE `crop` DISABLE KEYS */;
INSERT INTO `crop` VALUES (1,'Maize','Longe 10','Rainy'),(2,'Beans','NABE 15','Dry');
/*!40000 ALTER TABLE `crop` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `farm_plot`
--

DROP TABLE IF EXISTS `farm_plot`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `farm_plot` (
  `plot_id` int NOT NULL AUTO_INCREMENT,
  `farmer_id` int NOT NULL,
  `plot_size` decimal(5,2) DEFAULT NULL,
  `soil_type` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`plot_id`),
  KEY `farmer_id` (`farmer_id`),
  CONSTRAINT `farm_plot_ibfk_1` FOREIGN KEY (`farmer_id`) REFERENCES `farmer` (`farmer_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `farm_plot_chk_1` CHECK ((`plot_size` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `farm_plot`
--

LOCK TABLES `farm_plot` WRITE;
/*!40000 ALTER TABLE `farm_plot` DISABLE KEYS */;
INSERT INTO `farm_plot` VALUES (1,1,2.00,'Loam'),(2,2,3.00,'Sandy');
/*!40000 ALTER TABLE `farm_plot` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `farmer`
--

DROP TABLE IF EXISTS `farmer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `farmer` (
  `farmer_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `phone_number` varchar(15) NOT NULL,
  `location` varchar(100) DEFAULT NULL,
  `farm_size` decimal(5,2) DEFAULT NULL,
  PRIMARY KEY (`farmer_id`),
  UNIQUE KEY `phone_number` (`phone_number`),
  CONSTRAINT `farmer_chk_1` CHECK ((`farm_size` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `farmer`
--

LOCK TABLES `farmer` WRITE;
/*!40000 ALTER TABLE `farmer` DISABLE KEYS */;
INSERT INTO `farmer` VALUES (1,'Marvin','0781234567','Mbarara',3.50),(2,'John','0779876543','Ibanda',5.00);
/*!40000 ALTER TABLE `farmer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fertilizer_application`
--

DROP TABLE IF EXISTS `fertilizer_application`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fertilizer_application` (
  `fertilizer_id` int NOT NULL AUTO_INCREMENT,
  `planting_id` int NOT NULL,
  `fertilizer_type` varchar(100) DEFAULT NULL,
  `quantity` decimal(6,2) DEFAULT NULL,
  `application_date` date DEFAULT NULL,
  PRIMARY KEY (`fertilizer_id`),
  KEY `planting_id` (`planting_id`),
  CONSTRAINT `fertilizer_application_ibfk_1` FOREIGN KEY (`planting_id`) REFERENCES `planting_record` (`planting_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fertilizer_application_chk_1` CHECK ((`quantity` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fertilizer_application`
--

LOCK TABLES `fertilizer_application` WRITE;
/*!40000 ALTER TABLE `fertilizer_application` DISABLE KEYS */;
INSERT INTO `fertilizer_application` VALUES (1,1,'NPK',50.00,'2025-03-10'),(2,2,'Urea',30.00,'2025-04-10');
/*!40000 ALTER TABLE `fertilizer_application` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `full_farm_records`
--

DROP TABLE IF EXISTS `full_farm_records`;
/*!50001 DROP VIEW IF EXISTS `full_farm_records`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `full_farm_records` AS SELECT 
 1 AS `farmer_id`,
 1 AS `farmer_name`,
 1 AS `location`,
 1 AS `crop_name`,
 1 AS `variety`,
 1 AS `plot_id`,
 1 AS `plot_size`,
 1 AS `planting_date`,
 1 AS `expected_harvest_date`,
 1 AS `fertilizer_type`,
 1 AS `fertilizer_quantity`,
 1 AS `pest_or_disease`,
 1 AS `control_method`,
 1 AS `harvest_date`,
 1 AS `quantity_harvested`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `harvest_record`
--

DROP TABLE IF EXISTS `harvest_record`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `harvest_record` (
  `harvest_id` int NOT NULL AUTO_INCREMENT,
  `planting_id` int NOT NULL,
  `harvest_date` date NOT NULL,
  `quantity_harvested` decimal(6,2) DEFAULT NULL,
  PRIMARY KEY (`harvest_id`),
  KEY `planting_id` (`planting_id`),
  CONSTRAINT `harvest_record_ibfk_1` FOREIGN KEY (`planting_id`) REFERENCES `planting_record` (`planting_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `harvest_record_chk_1` CHECK ((`quantity_harvested` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `harvest_record`
--

LOCK TABLES `harvest_record` WRITE;
/*!40000 ALTER TABLE `harvest_record` DISABLE KEYS */;
INSERT INTO `harvest_record` VALUES (1,1,'2025-06-05',120.00),(2,2,'2025-07-05',80.00);
/*!40000 ALTER TABLE `harvest_record` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pest_control`
--

DROP TABLE IF EXISTS `pest_control`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pest_control` (
  `control_id` int NOT NULL AUTO_INCREMENT,
  `planting_id` int NOT NULL,
  `pest_or_disease` varchar(100) DEFAULT NULL,
  `control_method` varchar(100) DEFAULT NULL,
  `date_applied` date DEFAULT NULL,
  PRIMARY KEY (`control_id`),
  KEY `planting_id` (`planting_id`),
  CONSTRAINT `pest_control_ibfk_1` FOREIGN KEY (`planting_id`) REFERENCES `planting_record` (`planting_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pest_control`
--

LOCK TABLES `pest_control` WRITE;
/*!40000 ALTER TABLE `pest_control` DISABLE KEYS */;
INSERT INTO `pest_control` VALUES (1,1,'Armyworms','Pesticide Spray','2025-03-15'),(2,2,'Bean Aphids','Organic Spray','2025-04-15');
/*!40000 ALTER TABLE `pest_control` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `planting_record`
--

DROP TABLE IF EXISTS `planting_record`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `planting_record` (
  `planting_id` int NOT NULL AUTO_INCREMENT,
  `plot_id` int NOT NULL,
  `crop_id` int NOT NULL,
  `planting_date` date NOT NULL,
  `expected_harvest_date` date DEFAULT NULL,
  PRIMARY KEY (`planting_id`),
  KEY `plot_id` (`plot_id`),
  KEY `crop_id` (`crop_id`),
  CONSTRAINT `planting_record_ibfk_1` FOREIGN KEY (`plot_id`) REFERENCES `farm_plot` (`plot_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `planting_record_ibfk_2` FOREIGN KEY (`crop_id`) REFERENCES `crop` (`crop_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `planting_record_chk_1` CHECK ((`expected_harvest_date` > `planting_date`))
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `planting_record`
--

LOCK TABLES `planting_record` WRITE;
/*!40000 ALTER TABLE `planting_record` DISABLE KEYS */;
INSERT INTO `planting_record` VALUES (1,1,1,'2025-03-01','2025-06-01'),(2,2,2,'2025-04-01','2025-07-01');
/*!40000 ALTER TABLE `planting_record` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Final view structure for view `full_farm_records`
--

/*!50001 DROP VIEW IF EXISTS `full_farm_records`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = cp850 */;
/*!50001 SET character_set_results     = cp850 */;
/*!50001 SET collation_connection      = cp850_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `full_farm_records` AS select `f`.`farmer_id` AS `farmer_id`,`f`.`name` AS `farmer_name`,`f`.`location` AS `location`,`c`.`crop_name` AS `crop_name`,`c`.`variety` AS `variety`,`fp`.`plot_id` AS `plot_id`,`fp`.`plot_size` AS `plot_size`,`p`.`planting_date` AS `planting_date`,`p`.`expected_harvest_date` AS `expected_harvest_date`,`fa`.`fertilizer_type` AS `fertilizer_type`,`fa`.`quantity` AS `fertilizer_quantity`,`pc`.`pest_or_disease` AS `pest_or_disease`,`pc`.`control_method` AS `control_method`,`h`.`harvest_date` AS `harvest_date`,`h`.`quantity_harvested` AS `quantity_harvested` from ((((((`farmer` `f` join `farm_plot` `fp` on((`f`.`farmer_id` = `fp`.`farmer_id`))) join `planting_record` `p` on((`fp`.`plot_id` = `p`.`plot_id`))) join `crop` `c` on((`p`.`crop_id` = `c`.`crop_id`))) left join `fertilizer_application` `fa` on((`p`.`planting_id` = `fa`.`planting_id`))) left join `pest_control` `pc` on((`p`.`planting_id` = `pc`.`planting_id`))) left join `harvest_record` `h` on((`p`.`planting_id` = `h`.`planting_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-05-05 11:20:18
