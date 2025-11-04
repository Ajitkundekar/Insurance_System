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
-- Table structure for table `vechicle_document`
--

DROP TABLE IF EXISTS `vechicle_document`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vechicle_document` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `D_id` int(11) NOT NULL,
  `txt_Document_Name1` varchar(100) NOT NULL,
  `txt_document1` varchar(945) NOT NULL,
  `txt_Document_Name2` varchar(100) NOT NULL,
  `txt_Document2` varchar(945) NOT NULL,
  `txt_Sign` varchar(945) NOT NULL,
  `license` varchar(800) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vechicle_document`
--

LOCK TABLES `vechicle_document` WRITE;
/*!40000 ALTER TABLE `vechicle_document` DISABLE KEYS */;
INSERT INTO `vechicle_document` VALUES (1,1,'Registration Certificate','Sample.pdf','Aadhar Card','Sample.pdf','Sample.pdf','Sample.pdf'),(2,2,'Pollution Test Certificate','Sample.pdf','Aadhar Card','Sample.pdf','img/Sample.pdf','Sample.pdf'),(3,4,'Registration Certificate','Sample.pdf','--select--','Sample.pdf','img/Sample.pdf','Sample.pdf'),(4,1,'Registration Certificate','Sample.pdf','Aadhar Card','Sample.pdf','img/istockphoto-1129877279-612x612.jpg','Sample.pdf');
/*!40000 ALTER TABLE `vechicle_document` ENABLE KEYS */;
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
