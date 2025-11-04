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
-- Table structure for table `client_signup`
--

DROP TABLE IF EXISTS `client_signup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `client_signup` (
  `txt_Id` int(11) NOT NULL AUTO_INCREMENT,
  `txt_Name` varchar(100) NOT NULL,
  `txt_DOB` date NOT NULL,
  `txt_Email` varchar(90) NOT NULL,
  `txt_Gender` varchar(45) NOT NULL,
  `txt_Address` varchar(350) NOT NULL,
  `txt_UserName` varchar(45) NOT NULL,
  `txt_password` varchar(45) NOT NULL,
  PRIMARY KEY (`txt_Id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `client_signup`
--

LOCK TABLES `client_signup` WRITE;
/*!40000 ALTER TABLE `client_signup` DISABLE KEYS */;
INSERT INTO `client_signup` VALUES (1,'Ajit Appa Kundekar','2001-04-09','ajitkundekar6745@gmail.com','male','At- Mouje Shirgaon Tal-Chandgad, Post-Naganwadi','Ajit','12345678'),(2,'prathamesh patil','2003-07-16','prathameshpatil85814@gmail.com','null','AP- Gadhinglaj ','prathamesh','12345678'),(3,'Ketan Kiran Patil','2001-11-14','ketanpatil1411@gmail.com','male','Ap - Hedavade','ketanpatil1411','12345678'),(4,'pratik ingwale','2001-04-17','pratikingawale76@gmail.com','male','','pratik','12345678');
/*!40000 ALTER TABLE `client_signup` ENABLE KEYS */;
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
