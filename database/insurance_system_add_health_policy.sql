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
-- Table structure for table `add_health_policy`
--

DROP TABLE IF EXISTS `add_health_policy`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `add_health_policy` (
  `txt_PolicyId` bigint(20) NOT NULL,
  `txt_Policy_Name` varchar(100) NOT NULL,
  `txt_Cname` varchar(100) DEFAULT NULL,
  `txt_Policy_Image` varchar(900) DEFAULT NULL,
  `txt_Timeperiod` varchar(45) DEFAULT NULL,
  `coverprice` varchar(120) DEFAULT NULL,
  `txt_Price` float DEFAULT NULL,
  `txt_description` varchar(500) DEFAULT NULL,
  PRIMARY KEY (`txt_PolicyId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `add_health_policy`
--

LOCK TABLES `add_health_policy` WRITE;
/*!40000 ALTER TABLE `add_health_policy` DISABLE KEYS */;
INSERT INTO `add_health_policy` VALUES (1,'Health policy ','Owner ,Spouse ,','img/istockphoto-1012323872-612x612.jpg','17','100000',1802,'Health insurance is a contract where an insurance company provides medical coverage.'),(2,'Health policy ','Owner ,Spouse ,Son ,Daughter ,Father ,','img/istockphoto-1012323872-612x612.jpg','45','500000',6181,'Health insurance is a contract where an insurance company provides medical coverage.\r\n'),(3,'Health policy ','Owner ,Spouse ,Son ,Daughter ,Father ,','img/istockphoto-1012323872-612x612.jpg','35','300000',4016,'Health insurance is a contract where an insurance company provides medical coverage.\r\n'),(4,'Health policy ','Owner ,Spouse ,Son ,Daughter ,Father ,','img/istockphoto-1012323872-612x612.jpg','35','200000',3213,'Health insurance is a contract where an insurance company provides medical coverage.\r\n'),(5,'Health policy ','Owner ,Spouse ,Son ,Daughter ,Father ,','img/img.jpeg','45','400000',5636,'Health insurance is a contract where an insurance company provides medical coverage.\r\n');
/*!40000 ALTER TABLE `add_health_policy` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2023-06-11  6:38:46
