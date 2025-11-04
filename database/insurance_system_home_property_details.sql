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
-- Table structure for table `home_property_details`
--

DROP TABLE IF EXISTS `home_property_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `home_property_details` (
  `pro_id` int(11) NOT NULL AUTO_INCREMENT,
  `id` int(11) NOT NULL,
  `txt_House_No` varchar(90) NOT NULL,
  `txt_Block_No` varchar(90) NOT NULL,
  `txt_Building_Name` varchar(90) NOT NULL,
  `txt_Street` varchar(90) NOT NULL,
  `txt_city` varchar(90) NOT NULL,
  `txt_district` varchar(90) NOT NULL,
  `txt_state` varchar(90) NOT NULL,
  `txt_Pin` int(11) NOT NULL,
  `txt_country` varchar(90) NOT NULL,
  `sole_owner` varchar(90) NOT NULL,
  `txt_Co_applicant_Name` varchar(90) DEFAULT NULL,
  `under_construction` varchar(90) DEFAULT NULL,
  `txt_y_OF_Costruction` varchar(90) DEFAULT NULL,
  `txt_comp_date` varchar(45) DEFAULT NULL,
  `txt_Construction_details` varchar(90) DEFAULT NULL,
  `txt_area` float NOT NULL,
  `txt_value` float NOT NULL,
  `txt_Co_applicant_dob` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`pro_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `home_property_details`
--

LOCK TABLES `home_property_details` WRITE;
/*!40000 ALTER TABLE `home_property_details` DISABLE KEYS */;
INSERT INTO `home_property_details` VALUES (1,1,'BF455','14','om Nivas','At- Mouje Shirgaon Tal-Chandgad, Post-Naganwadi','Chandgad','Kolhapur','Maharashtra ',416509,'India','Yes','null','No','2005','null','RCC(Reinforced Cement Concrete)',8548,4556540,'null'),(2,2,'123','90','soham','Kadgaon road','Gadhinglaj','Kolhapur','maharashtra',416502,'India','Yes','null','No','2010','null','RCC(Reinforced Cement Concrete)',654,10000000,'null'),(3,3,'226','13','KP house','Patil Galli','gargoti','Kolhapur','maharashtra',416223,'India','Yes','null','No','2022','null','RCC(Reinforced Cement Concrete)',1000,1500000,'null'),(4,1,'420','45','KP house','satawane','chandgad','Kolhapur','maharashtra',416509,'India','Yes','null','No','2001','null','PCC(Plain Cement Concrete )',45454,45456,'null'),(5,1,'BF455','14','om Nivas','At- Mouje Shirgaon Tal-Chandgad, Post-Naganwadi','Chandgad','Kolhapur','Maharashtra ',416509,'India','Yes','null','No','2010','null','RCC(Reinforced Cement Concrete)',45.65,5615160,'null');
/*!40000 ALTER TABLE `home_property_details` ENABLE KEYS */;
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
