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
-- Table structure for table `vechicle`
--

DROP TABLE IF EXISTS `vechicle`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vechicle` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `vid` int(11) NOT NULL,
  `_Model_Name` varchar(100) NOT NULL,
  `txt_Model_No` varchar(45) NOT NULL,
  `txt_Manufacture` int(11) NOT NULL,
  `txt_Registration_No` varchar(45) NOT NULL,
  `txt_Type_Of_Body` varchar(45) NOT NULL,
  `txt_Colour_OF_Vechical` varchar(45) NOT NULL,
  `txt_Chessis_No` varchar(45) NOT NULL,
  `Engine_No1` varchar(90) NOT NULL,
  `txt_Date_Of_Registration` date NOT NULL,
  `txt_Fuel_Use` varchar(45) NOT NULL,
  `rto_city` varchar(45) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vechicle`
--

LOCK TABLES `vechicle` WRITE;
/*!40000 ALTER TABLE `vechicle` DISABLE KEYS */;
INSERT INTO `vechicle` VALUES (1,1,'Royal Enfield 350','MH09CZ6745',2020,'DHD7845ADKDK','asdfdf','black','dfgfa54587fsdf','f84d4dsfas25s','2023-05-03','Petrol','KOLHAPUR'),(2,2,'MT15 v3','MH09CZ6745',2020,'DHI7FH56gf','fiber','white','SF665FD698','65ds4f64d6','2023-05-09','Petrol','KOLHAPUR'),(3,4,'ninja','mh09cz6745',2022,'KN545grg5','fiber','white','dfgfas54sdfa','65ds4f656465','2023-05-10','Petrol','kolhapur'),(4,1,'Royal Enfield 350','MH09CZ6745',2015,'DHD7845ADKDK','fiber','black and green','SF665FD698','65ds4f656465','2023-05-02','Petrol','kolhapur');
/*!40000 ALTER TABLE `vechicle` ENABLE KEYS */;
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
