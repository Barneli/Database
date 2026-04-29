-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: localhost    Database: tovar_bartko
-- ------------------------------------------------------
-- Server version	8.0.43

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
-- Table structure for table `clients`
--

DROP TABLE IF EXISTS `clients`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `clients` (
  `Id_clients` int NOT NULL AUTO_INCREMENT,
  `imya` varchar(50) DEFAULT NULL,
  `prizv` varchar(50) DEFAULT NULL,
  `kontakt_info` varchar(50) DEFAULT NULL,
  `credit` float DEFAULT NULL,
  PRIMARY KEY (`Id_clients`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clients`
--

LOCK TABLES `clients` WRITE;
/*!40000 ALTER TABLE `clients` DISABLE KEYS */;
INSERT INTO `clients` VALUES (1,'Іван','Петренко','ivan_p@ukr.net',5000),(2,'Олена','Коваль','+380637778899',0),(3,'Дмитро','Сидоренко','dima_s@gmail.com',1200.5);
/*!40000 ALTER TABLE `clients` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prodavec`
--

DROP TABLE IF EXISTS `prodavec`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prodavec` (
  `Id_prodavec` int NOT NULL AUTO_INCREMENT,
  `imya` varchar(50) DEFAULT NULL,
  `kontakt_info` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`Id_prodavec`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prodavec`
--

LOCK TABLES `prodavec` WRITE;
/*!40000 ALTER TABLE `prodavec` DISABLE KEYS */;
INSERT INTO `prodavec` VALUES (1,'Олександр','+380971112233'),(2,'Марія','mariya_sales@email.com'),(3,'Андрій','+380504445566');
/*!40000 ALTER TABLE `prodavec` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tovar`
--

DROP TABLE IF EXISTS `tovar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tovar` (
  `Id_tovar` int NOT NULL AUTO_INCREMENT,
  `nazva` varchar(150) DEFAULT NULL,
  `opys` varchar(250) DEFAULT NULL,
  `cena` float DEFAULT NULL,
  `kilkist_na_skladi` int DEFAULT NULL,
  PRIMARY KEY (`Id_tovar`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tovar`
--

LOCK TABLES `tovar` WRITE;
/*!40000 ALTER TABLE `tovar` DISABLE KEYS */;
INSERT INTO `tovar` VALUES (1,'Ноутбук Dell','15.6\", Core i5, 16GB RAM',25000,10),(2,'Мишка Logitech','Бездротова, оптична',850,50),(3,'Монітор Samsung','27\" IPS, Full HD',7200,15);
/*!40000 ALTER TABLE `tovar` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `zamovlennia`
--

DROP TABLE IF EXISTS `zamovlennia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `zamovlennia` (
  `Id_zamovlennia` int NOT NULL AUTO_INCREMENT,
  `id_prodavec` int DEFAULT NULL,
  `id_clients` int DEFAULT NULL,
  `Id_tovar` int DEFAULT NULL,
  `tovar` varchar(150) DEFAULT NULL,
  `kilkist` float DEFAULT NULL,
  `vartist` float DEFAULT NULL,
  PRIMARY KEY (`Id_zamovlennia`),
  KEY `id_prodavec` (`id_prodavec`),
  KEY `id_clients` (`id_clients`),
  KEY `Id_tovar` (`Id_tovar`),
  CONSTRAINT `zamovlennia_ibfk_1` FOREIGN KEY (`id_prodavec`) REFERENCES `prodavec` (`Id_prodavec`),
  CONSTRAINT `zamovlennia_ibfk_2` FOREIGN KEY (`id_clients`) REFERENCES `clients` (`Id_clients`),
  CONSTRAINT `zamovlennia_ibfk_3` FOREIGN KEY (`Id_tovar`) REFERENCES `tovar` (`Id_tovar`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `zamovlennia`
--

LOCK TABLES `zamovlennia` WRITE;
/*!40000 ALTER TABLE `zamovlennia` DISABLE KEYS */;
INSERT INTO `zamovlennia` VALUES (1,1,1,1,'Ноутбук Dell',1,25000),(2,2,2,2,'Мишка Logitech',2,1700),(3,1,3,3,'Монітор Samsung',1,7200);
/*!40000 ALTER TABLE `zamovlennia` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-03-20 13:24:33
