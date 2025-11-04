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
-- Table structure for table `buy_v_policy`
--

DROP TABLE IF EXISTS `buy_v_policy`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `buy_v_policy` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `p_id` int(11) NOT NULL,
  `policy_id` int(11) NOT NULL,
  `policy_name` varchar(45) NOT NULL,
  `holder_name` varchar(45) NOT NULL,
  `car_name` varchar(45) DEFAULT NULL,
  `car_price` varchar(45) NOT NULL,
  `engin_cc` int(11) DEFAULT NULL,
  `car_no` varchar(45) DEFAULT NULL,
  `policy_category` varchar(45) DEFAULT NULL,
  `p_price` varchar(45) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `buy_v_policy`
--

LOCK TABLES `buy_v_policy` WRITE;
/*!40000 ALTER TABLE `buy_v_policy` DISABLE KEYS */;
INSERT INTO `buy_v_policy` VALUES (1,1,1,'Car Insurance','Ajit Appa Kundekar','Royal Enfield 350','300000',1000,'MH09CZ6745','Third Party','4250','2023-05-09','2024-05-08'),(2,2,2,'Car Insurance','Prathamesh Patil ','MT15 v3','400000',1000,'MH09CZ6745','Third Party','5250','2023-05-18','2024-05-17'),(3,4,2,'Car Insurance','Ajit Appa Kundekar','ninja','400000',1000,'mh09cz6745','Third Party','5250','2023-05-18','2024-05-17'),(4,1,1,'Car Insurance','Ajit Appa Kundekar','Royal Enfield 350','300000',1000,'MH09CZ6745','Third Party','4250','2023-05-19','2024-05-18');
/*!40000 ALTER TABLE `buy_v_policy` ENABLE KEYS */;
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
