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
-- Table structure for table `health_profile_details`
--

DROP TABLE IF EXISTS `health_profile_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `health_profile_details` (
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
  `txt_Mobile2` bigint(20) DEFAULT NULL,
  `txt_Taluka` varchar(45) NOT NULL,
  `txt_State` varchar(100) NOT NULL,
  `txt_Country` varchar(100) NOT NULL,
  `txt_PIN_Code` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `health_profile_details`
--

LOCK TABLES `health_profile_details` WRITE;
/*!40000 ALTER TABLE `health_profile_details` DISABLE KEYS */;
INSERT INTO `health_profile_details` VALUES (1,1,'Ajit Appa Kundekar',467575867537,'AFD9595DS8','2023-05-09','Female','Unmarried','student','At- Mouje Shirgaon Tal-Chandgad, Post-Naganwadi','ajitkundekar6745@gmail.com',8275008417,8275008417,'chandgad','Maharashtra ','India',416509),(2,1,'Ajit Appa Kundekar',467575867537,'AFD9595DS8','2023-05-09','Female','Unmarried','student','At- Mouje Shirgaon Tal-Chandgad, Post-Naganwadi','ajitkundekar6745@gmail.com',8275008417,8275008417,'chandgad','Maharashtra ','India',416509),(3,1,'Ajit Appa Kundekar',738362604872,'AFD9595DS8','2023-05-02','male','Unmarried','student','At- Mouje Shirgaon Tal-Chandgad, Post-Naganwadi','ajitkundekar6745@gmail.com',8275008417,8275008417,'gadhinglaj','Maharashtra ','India',416502),(4,1,'Ajit Appa Kundekar',738362604872,'AFD9595DS8','2023-05-02','male','Unmarried','student','At- Mouje Shirgaon Tal-Chandgad, Post-Naganwadi','ajitkundekar6745@gmail.com',8275008417,8275008417,'gadhinglaj','Maharashtra ','India',416502),(5,2,'Parathmesh Patil ',458359548626,'SRD4654fe','2002-05-04','male','Unmarried','student','At- Mouje Shirgaon Tal-Chandgad, Post-Naganwadi','ajitkundekar6745@gmail.com',9858458475,8276862682,'gadhinglaj','Maharashtra ','India',416509),(6,2,'Parathmesh Patil ',458359548626,'SRD4654fe','2002-05-04','male','Unmarried','student','At- Mouje Shirgaon Tal-Chandgad, Post-Naganwadi','ajitkundekar6745@gmail.com',9858458475,8276862682,'gadhinglaj','Maharashtra ','India',416509);
/*!40000 ALTER TABLE `health_profile_details` ENABLE KEYS */;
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
