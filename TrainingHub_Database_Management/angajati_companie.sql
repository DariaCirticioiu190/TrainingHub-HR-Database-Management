-- MySQL dump 10.13  Distrib 8.0.42, for Win64 (x86_64)
--
-- Host: localhost    Database: angajati_companie
-- ------------------------------------------------------
-- Server version	9.3.0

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
-- Table structure for table `angajati`
--

DROP TABLE IF EXISTS `angajati`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `angajati` (
  `IdAngajat` int NOT NULL AUTO_INCREMENT,
  `nume` varchar(255) NOT NULL,
  `prenume` varchar(255) DEFAULT NULL,
  `departament` varchar(255) DEFAULT NULL,
  `functie` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`IdAngajat`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `angajati`
--

LOCK TABLES `angajati` WRITE;
/*!40000 ALTER TABLE `angajati` DISABLE KEYS */;
INSERT INTO `angajati` VALUES (1,'Popescu','Andrei','IT','Software Developer'),(2,'Georgescu','Mihai','Marketing','SEO specialist'),(3,'Dumitru','Elena','Financiar','Contabil'),(4,'Duculescu','Sorin','IT','System Administrator'),(5,'Moraru','Georgian','Marketing','Marketing Specialist'),(6,'Cioaca','Andrei','IT','Software Developer');
/*!40000 ALTER TABLE `angajati` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cursuri`
--

DROP TABLE IF EXISTS `cursuri`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cursuri` (
  `IdCurs` int NOT NULL AUTO_INCREMENT,
  `NumeCurs` varchar(45) DEFAULT NULL,
  `Durata` time DEFAULT NULL,
  `Formator` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`IdCurs`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cursuri`
--

LOCK TABLES `cursuri` WRITE;
/*!40000 ALTER TABLE `cursuri` DISABLE KEYS */;
INSERT INTO `cursuri` VALUES (1,'Excel for Finance','18:00:00','FinanceLab'),(2,'Social Media Marketing','14:00:00','SocialPro'),(3,'SEO Optimization','12:00:00','Marketing School'),(4,'Java Fundamentals','40:00:00','TechAcademy'),(5,'Linux Administration','30:00:00','IT PRO');
/*!40000 ALTER TABLE `cursuri` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `participare`
--

DROP TABLE IF EXISTS `participare`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `participare` (
  `IdParticipare` int NOT NULL AUTO_INCREMENT,
  `IdAngajat` int NOT NULL,
  `IdCurs` int NOT NULL,
  `DataInscriere` date DEFAULT NULL,
  PRIMARY KEY (`IdParticipare`),
  KEY `fk1` (`IdAngajat`),
  KEY `fk2` (`IdCurs`),
  CONSTRAINT `fk1` FOREIGN KEY (`IdAngajat`) REFERENCES `angajati` (`IdAngajat`) ON DELETE CASCADE,
  CONSTRAINT `fk2` FOREIGN KEY (`IdCurs`) REFERENCES `cursuri` (`IdCurs`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `participare`
--

LOCK TABLES `participare` WRITE;
/*!40000 ALTER TABLE `participare` DISABLE KEYS */;
/*!40000 ALTER TABLE `participare` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-01-26 22:17:36
