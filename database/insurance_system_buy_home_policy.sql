-- MySQL dump 10.13  Distrib 8.0.32, for Win64 (x86_64)
--
-- Host: localhost    Database: insurance_system
-- ------------------------------------------------------
-- Server version	5.7.41-log

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `buy_home_policy`
--

DROP TABLE IF EXISTS `buy_home_policy`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `buy_home_policy` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `p_id` int(11) DEFAULT NULL,
  `p_name` varchar(45) DEFAULT NULL,
  `holder_name` varchar(45) DEFAULT NULL,
  `nominee` varchar(45) DEFAULT NULL,
  `category` varchar(45) DEFAULT NULL,
  `approx_home_price` varchar(45) DEFAULT NULL,
  `p_price` varchar(45) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `cover_type` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `buy_home_policy`
--

LOCK TABLES `buy_home_policy` WRITE;
/*!40000 ALTER TABLE `buy_home_policy` DISABLE KEYS */;
INSERT INTO `buy_home_policy` VALUES (1,1,'Home Insurance','Ajit Appa Kundekar','ketan patil','Owner','1000000','10852.1','2023-05-08','2024-05-07','Both'),(2,2,'Home Insurance','Ajit Appa Kundekar','Aditya Hajare','Owner','1000000','5525.54','2023-05-08','2024-05-07','Only Building'),(3,3,'Home Insurance','Ketan Kiran Patil','kiran patil','Owner','1000000','5525.54','2023-05-08','2024-05-07','Only Building'),(4,1,'Home Insurance','Ajit Appa Kundekar','chetan ','Owner','1000000','5326.54','2023-05-09','2024-05-08','Only Household Items'),(5,1,'Home Insurance','Ajit Appa Kundekar','ketan patil','Owner','1000000','5525.54','2023-05-27','2024-05-26','Only Building');
/*!40000 ALTER TABLE `buy_home_policy` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2023-06-11  6:38:47
