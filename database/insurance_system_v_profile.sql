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
-- Table structure for table `v_profile`
--

DROP TABLE IF EXISTS `v_profile`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `v_profile` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `profile_id` int(11) NOT NULL,
  `txt_Full_Name` varchar(100) NOT NULL,
  `txt_Aadhaar` bigint(20) NOT NULL,
  `txt_Pan` varchar(45) NOT NULL,
  `txt_Date` date NOT NULL,
  `txt_Gender` varchar(45) NOT NULL,
  `txt_Maritial` varchar(45) NOT NULL,
  `txt_Occupation` varchar(100) NOT NULL,
  `txt_Address` varchar(345) NOT NULL,
  `txt_Email` varchar(45) NOT NULL,
  `txtMobile1` bigint(20) NOT NULL,
  `txt_Mobile2` varchar(10) DEFAULT NULL,
  `txt_Taluka` varchar(45) NOT NULL,
  `txt_State` varchar(100) NOT NULL,
  `txt_Country` varchar(100) NOT NULL,
  `txt_PIN_Code` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `v_profile`
--

LOCK TABLES `v_profile` WRITE;
/*!40000 ALTER TABLE `v_profile` DISABLE KEYS */;
INSERT INTO `v_profile` VALUES (1,1,'Ajit Appa Kundekar',738362604872,'5F65DJ8454','2023-05-08','male','Unmarried','student','At- Mouje Shirgaon Tal-Chandgad, Post-Naganwadi','ajitkundekar6745@gmail.com',8275008417,'8275008417','chandgad','Maharashtra ','India',416509),(2,2,'Ajit Appa Kundekar',261125395709,'Fe26566df6','2023-02-21','male','Unmarried','student','satawane','ajitkundekar6745@gmail.com',8595659565,'8275008417','gadhinglaj','maharashtra','India',416509),(3,4,'pratik Ingwle',854758958584,'Ef6565d4f5','2023-04-21','male','married','farmer','At- Mouje Shirgaon Tal-Chandgad, Post-Naganwadi','pratk@gmail.com',9856856854,'9865846685','chandgad','maharashtra','India',416502),(4,1,'Ajit Appa Kundekar',467575867537,'5F65DJ8DF','2023-05-10','male','married','student','At- Mouje Shirgaon Tal-Chandgad, Post-Naganwadi','ajitkundekar6745@gmail.com',8275008417,'8275008417','chandgad','Maharashtra ','India',416509);
/*!40000 ALTER TABLE `v_profile` ENABLE KEYS */;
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
