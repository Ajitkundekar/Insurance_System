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
-- Table structure for table `home_profile_details`
--

DROP TABLE IF EXISTS `home_profile_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `home_profile_details` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `profile_id` int(11) NOT NULL,
  `txt_Full_Name` varchar(100) NOT NULL,
  `txt_Aadhaar` bigint(20) NOT NULL,
  `txt_Pan` varchar(45) NOT NULL,
  `txt_Date` date NOT NULL,
  `txt_Gender` varchar(45) DEFAULT NULL,
  `txt_Maritial` varchar(45) DEFAULT NULL,
  `txt_Occupation` varchar(100) DEFAULT NULL,
  `txt_Address` varchar(345) DEFAULT NULL,
  `txt_Email` varchar(45) DEFAULT NULL,
  `txtMobile1` bigint(20) DEFAULT NULL,
  `txt_Mobile2` bigint(20) DEFAULT NULL,
  `txt_Taluka` varchar(45) DEFAULT NULL,
  `txt_State` varchar(100) DEFAULT NULL,
  `txt_Country` varchar(100) DEFAULT NULL,
  `txt_PIN_Code` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `home_profile_details`
--

LOCK TABLES `home_profile_details` WRITE;
/*!40000 ALTER TABLE `home_profile_details` DISABLE KEYS */;
INSERT INTO `home_profile_details` VALUES (1,1,'Ajit Appa Kundekar',738362604872,'fe54554g54','2001-04-09','Female','Unmarried','student','At- Mouje Shirgaon Tal-Chandgad, Post-Naganwadi','ajitkundekar6745@gmail.com',8275008417,8275008417,'chandgad','Maharashtra ','India',416509),(2,2,'Ajit Appa Kundekar',261125395709,'5F65DJ8DF','2003-07-16','Male','Unmarried','student','Ap  Gadhinglaj ','ajitkundekar6745@gmail.com',9767320230,8275008417,'gadhinglaj','maharashtra','India',416502),(3,3,'Ketan Kiran Patil',331550624774,'FDA1324561','2001-12-11','Male','Unmarried','student','Hedavade','ketanpatil1411@gmail.com',8381012039,8381012039,'Bhudhargad','maharashtra','India',416223),(4,1,'Ajit Appa Kundekar',784563895424,'AFD9595DS8','2023-05-09','Male','Unmarried','Employe','satawane','ajitkundekar6745@gmail.com',8544645646,4564645646,'gadhinglaj','maharashtra','India',416509),(5,1,'Ajit Appa Kundekar',738362604872,'AFD9595DS8','2001-04-09','Male','Unmarried','student','At- Mouje Shirgaon Tal-Chandgad, Post-Naganwadi','ajitkundekar6745@gmail.com',8275008417,8275008417,'chandgad','Maharashtra ','India',416509);
/*!40000 ALTER TABLE `home_profile_details` ENABLE KEYS */;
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
