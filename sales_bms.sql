-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: localhost    Database: sales_bms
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
-- Table structure for table `customer`
--

DROP TABLE IF EXISTS `customer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customer` (
  `customer_id` int NOT NULL,
  `fname` varchar(45) NOT NULL,
  `lname` varchar(45) NOT NULL,
  `credit` smallint NOT NULL,
  `work_address` varchar(45) DEFAULT NULL,
  `alt_address` varchar(45) DEFAULT NULL,
  `city` varchar(45) DEFAULT NULL,
  `state` varchar(45) DEFAULT NULL,
  `work_phone` varchar(45) DEFAULT NULL,
  `alt_phone` varchar(45) DEFAULT NULL,
  `company` varchar(40) DEFAULT NULL,
  PRIMARY KEY (`customer_id`),
  KEY `index_customer_city` (`city`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customer`
--

LOCK TABLES `customer` WRITE;
/*!40000 ALTER TABLE `customer` DISABLE KEYS */;
INSERT INTO `customer` VALUES (1,'?ван','Петренко',5000,'Нова робоча адреса',NULL,'Київ','Київська','0441234567',NULL,'ТОВ РемБуд'),(2,'Олекс?й','Беца',3000,'вул. Шевченка 25',NULL,'Льв?в','Льв?вська','0327654321',NULL,'Альфа'),(3,'Мар?я','Сидоренко',2000,NULL,'вул. Центральна 5','Одеса','Одеська',NULL,'0489988776',NULL),(4,'Андр?й','Мельник',4000,'вул. Заводська 8',NULL,'Харк?в','Харк?вська','0573344556',NULL,'БудСерв?с'),(5,'Олена','Гринюк',2500,NULL,'вул. Польова 12','Дн?про','Дн?пропетровська',NULL,'0561122334',NULL);
/*!40000 ALTER TABLE `customer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `items`
--

DROP TABLE IF EXISTS `items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `items` (
  `sale_number` int NOT NULL,
  `item_no` int NOT NULL,
  `part_no` varchar(10) DEFAULT NULL,
  `qty` smallint DEFAULT NULL,
  PRIMARY KEY (`sale_number`,`item_no`),
  KEY `part_no` (`part_no`),
  KEY `idx_items_hard` (`sale_number`,`part_no`),
  CONSTRAINT `items_ibfk_1` FOREIGN KEY (`sale_number`) REFERENCES `sales` (`sale_number`),
  CONSTRAINT `items_ibfk_2` FOREIGN KEY (`part_no`) REFERENCES `part` (`part_number`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `items`
--

LOCK TABLES `items` WRITE;
/*!40000 ALTER TABLE `items` DISABLE KEYS */;
INSERT INTO `items` VALUES (101,1,'P001',10),(101,2,'P002',5),(102,1,'P003',80),(103,1,'P002',10),(104,1,'P004',2);
/*!40000 ALTER TABLE `items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `part`
--

DROP TABLE IF EXISTS `part`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `part` (
  `part_number` varchar(10) NOT NULL,
  `description` varchar(18) DEFAULT NULL,
  `quantity` smallint NOT NULL,
  `list_price` double NOT NULL,
  `dealer_price` double NOT NULL,
  `jobber_price` double NOT NULL,
  PRIMARY KEY (`part_number`),
  KEY `idx_part_description` (`description`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `part`
--

LOCK TABLES `part` WRITE;
/*!40000 ALTER TABLE `part` DISABLE KEYS */;
INSERT INTO `part` VALUES ('P001','Цемент 25кг',100,198.00000000000003,160,157.5),('P002','П?сок 50кг',200,99.00000000000001,80,78.75),('P003','Цегла червона',500,12,10.5,10.5),('P004','Фарба б?ла 10л',60,715.0000000000001,600,609),('P005','Г?псокартон',150,352,300,304.5);
/*!40000 ALTER TABLE `part` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sales`
--

DROP TABLE IF EXISTS `sales`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sales` (
  `sale_number` int NOT NULL,
  `customer_id` int DEFAULT NULL,
  `sale_date` timestamp NULL DEFAULT NULL,
  `total_price` double DEFAULT NULL,
  `store_id` int DEFAULT NULL,
  `staff_id` int DEFAULT NULL,
  PRIMARY KEY (`sale_number`),
  KEY `customer_id` (`customer_id`),
  KEY `idx_sales_date` (`sale_date`),
  CONSTRAINT `sales_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customer` (`customer_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sales`
--

LOCK TABLES `sales` WRITE;
/*!40000 ALTER TABLE `sales` DISABLE KEYS */;
INSERT INTO `sales` VALUES (101,1,'2024-08-01 07:30:00',1800,1,1),(102,2,'2024-05-02 09:15:00',960,2,2),(103,3,'2024-05-03 12:40:00',600,3,3),(104,4,'2024-05-04 08:20:00',1300,4,4),(105,5,'2024-05-05 13:00:00',640,5,5);
/*!40000 ALTER TABLE `sales` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `staffs`
--

DROP TABLE IF EXISTS `staffs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `staffs` (
  `staff_id` int NOT NULL,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(25) DEFAULT NULL,
  `active` tinyint NOT NULL,
  `store_id` int NOT NULL,
  `manager_id` int DEFAULT NULL,
  PRIMARY KEY (`staff_id`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `idx_unique_phone` (`phone`),
  KEY `fk_store_staff` (`store_id`),
  CONSTRAINT `fk_store_staff` FOREIGN KEY (`store_id`) REFERENCES `stores` (`store_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `staffs`
--

LOCK TABLES `staffs` WRITE;
/*!40000 ALTER TABLE `staffs` DISABLE KEYS */;
INSERT INTO `staffs` VALUES (1,'Ivan','Petrenko','ivan.petrenko@store.com','+380931111111',1,1,NULL),(2,'Olena','Shevchenko','olena.shevchenko@store.com','+380932222222',1,1,1),(3,'Andrii','Koval','andrii.koval@store.com','+380933333333',1,2,NULL),(4,'Iryna','Bondar','iryna.bondar@store.com','+380934444444',1,2,3),(5,'Mykola','Tkachenko','mykola.tkachenko@store.com','+380935555555',1,3,NULL),(6,'Natalia','Kravchenko','natalia.kravchenko@store.com','+380936666666',1,3,5),(7,'Oleh','Melnyk','oleh.melnyk@store.com','+380937777777',1,4,NULL),(8,'Tetiana','Savchenko','tetiana.savchenko@store.com','+380938888888',1,4,7),(9,'Viktor','Mazur','viktor.mazur@store.com','+380939999999',1,5,NULL),(10,'Svitlana','Hrytsenko','svitlana.hrytsenko@store.com','+380930000000',1,5,9);
/*!40000 ALTER TABLE `staffs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stores`
--

DROP TABLE IF EXISTS `stores`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stores` (
  `store_id` int NOT NULL,
  `store_name` varchar(255) NOT NULL,
  `phone` varchar(25) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `street` varchar(255) DEFAULT NULL,
  `city` varchar(255) DEFAULT NULL,
  `state` varchar(10) DEFAULT NULL,
  `zip_code` varchar(5) DEFAULT NULL,
  PRIMARY KEY (`store_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stores`
--

LOCK TABLES `stores` WRITE;
/*!40000 ALTER TABLE `stores` DISABLE KEYS */;
INSERT INTO `stores` VALUES (1,'Central Store','+380671234567','central@store.com','Shevchenka 1','Kyiv','KY','01001'),(2,'West Market','+380672345678','west@store.com','Bandery 12','Lviv','LV','79000'),(3,'East Shop','+380673456789','east@store.com','Soborna 45','Kharkiv','KH','61000'),(4,'South Trade','+380674567890','south@store.com','Dniprovska 78','Odesa','OD','65000'),(5,'North Point','+380675678901','north@store.com','Peremohy 21','Chernihiv','CH','14000'),(6,'Dnipro Store','+380676789012','dnipro@store.com','Centralna 15','Dnipro','DP','49000'),(7,'Zaporizhzhia Market','+380677890123','zap@store.com','Metalurhiv 9','Zaporizhzhia','ZP','69000'),(8,'Vinnytsia Shop','+380678901234','vin@store.com','Kotsyubynskoho 3','Vinnytsia','VN','21000'),(9,'Poltava Store','+380679012345','poltava@store.com','Yevropeiska 10','Poltava','PL','36000'),(10,'Ivano Market','+380670123456','ivano@store.com','Hrushevskoho 5','Ivano-Frankivsk','IF','76000');
/*!40000 ALTER TABLE `stores` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-03-20 13:24:02
