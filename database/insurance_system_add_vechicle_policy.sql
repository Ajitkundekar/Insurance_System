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
-- Table structure for table `add_vechicle_policy`
--

DROP TABLE IF EXISTS `add_vechicle_policy`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `add_vechicle_policy` (
  `txt_PolicyId` bigint(20) NOT NULL,
  `txt_Policy_Name` varchar(100) NOT NULL,
  `txt_Cname` varchar(100) NOT NULL,
  `txt_Policy_Image` varchar(900) NOT NULL,
  `car_brand` varchar(45) NOT NULL,
  `use_fule` varchar(45) NOT NULL,
  `model_year` int(11) NOT NULL,
  `txt_Price` float NOT NULL,
  `txt_description` varchar(500) DEFAULT NULL,
  PRIMARY KEY (`txt_PolicyId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `add_vechicle_policy`
--

LOCK TABLES `add_vechicle_policy` WRITE;
/*!40000 ALTER TABLE `add_vechicle_policy` DISABLE KEYS */;
INSERT INTO `add_vechicle_policy` VALUES (1,'Car Insurance','Third Party','img/car-insurance-11899390.jpg','300000','Petrol',1000,4250,'Half comprehensive car insurance is the highest level of cover you can take out to protect your vehicle'),(2,'Car Insurance','Third Party','img/car-insurance-11899390.jpg','400000','Petrol',1000,5250,'Half comprehensive car insurance is the highest level of cover you can take out to protect your vehicle'),(3,'Car Insurance','Third Party','img/car-insurance-11899390.jpg','500000','Petrol',1000,6250,'Half comprehensive car insurance is the highest level of cover you can take out to protect your vehicle'),(4,'Car Insurance','Third Party','img/car-insurance-11899390.jpg','600000','Petrol',1000,6550,'Half comprehensive car insurance is the highest level of cover you can take out to protect your vehicle'),(5,'Car Insurance','Third Party','img/car-insurance-11899390.jpg','700000','Petrol',1000,7650,'Half comprehensive car insurance is the highest level of cover you can take out to protect your vehicle'),(6,'Car Insurance','Third Party','img/car-insurance-11899390.jpg','800000','Petrol',1000,8050,'Half comprehensive car insurance is the highest level of cover you can take out to protect your vehicle'),(7,'Car Insurance','Third Party','img/car-insurance-11899390.jpg','900000','Petrol',1000,8450,'Half comprehensive car insurance is the highest level of cover you can take out to protect your vehicle'),(8,'Car Insurance','Third Party','img/car-insurance-11899390.jpg','1000000','Petrol',1000,8950,'Half comprehensive car insurance is the highest level of cover you can take out to protect your vehicle'),(9,'Car Insurance','Third Party','img/car-insurance-11899390.jpg','1200000','Petrol',1000,9450,'Half comprehensive car insurance is the highest level of cover you can take out to protect your vehicle'),(10,'Car Insurance','Third Party','img/car-insurance-11899390.jpg','1500000','Petrol',1000,12050,'Half comprehensive car insurance is the highest level of cover you can take out to protect your vehicle'),(11,'Car Insurance','Package Cover','img/car-insurance-11899390.jpg','1500000','Petrol',1000,14050,'Half comprehensive car insurance is the highest level of cover you can take out to protect your vehicle'),(12,'Car Insurance','Package Cover','img/car-insurance-11899390.jpg','1200000','Petrol',1000,13050,'Half comprehensive car insurance is the highest level of cover you can take out to protect your vehicle'),(13,'Car Insurance','Package Cover','img/car-insurance-11899390.jpg','1000000','Petrol',1000,12050,'Half comprehensive car insurance is the highest level of cover you can take out to protect your vehicle'),(14,'Car Insurance','Package Cover','img/car-insurance-11899390.jpg','900000','Petrol',1000,11550,'Half comprehensive car insurance is the highest level of cover you can take out to protect your vehicle'),(15,'Car Insurance','Package Cover','img/car-insurance-11899390.jpg','800000','Petrol',1000,10550,'Half comprehensive car insurance is the highest level of cover you can take out to protect your vehicle'),(16,'Car Insurance','Package Cover','img/car-insurance-11899390.jpg','700000','Petrol',1000,9550,'Half comprehensive car insurance is the highest level of cover you can take out to protect your vehicle'),(17,'Car Insurance','Package Cover','img/car-insurance-11899390.jpg','500000','Petrol',1000,8350,'Half comprehensive car insurance is the highest level of cover you can take out to protect your vehicle'),(18,'Car Insurance','Package Cover','img/car-insurance-11899390.jpg','400000','Petrol',1000,7750,'Half comprehensive car insurance is the highest level of cover you can take out to protect your vehicle'),(19,'Car Insurance','Package Cover','img/car-insurance-11899390.jpg','300000','Petrol',1000,5050,'Half comprehensive car insurance is the highest level of cover you can take out to protect your vehicle');
/*!40000 ALTER TABLE `add_vechicle_policy` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2023-06-11  6:38:45
