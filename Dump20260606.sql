CREATE DATABASE  IF NOT EXISTS `sample_library` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `sample_library`;
-- MySQL dump 10.13  Distrib 8.0.44, for macos15 (arm64)
--
-- Host: localhost    Database: sample_library
-- ------------------------------------------------------
-- Server version	8.0.45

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
-- Table structure for table `books`
--

DROP TABLE IF EXISTS `books`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `books` (
  `book_id` int NOT NULL AUTO_INCREMENT,
  `isbn` varchar(20) DEFAULT NULL,
  `book_title` varchar(255) NOT NULL,
  PRIMARY KEY (`book_id`),
  UNIQUE KEY `isbn` (`isbn`)
) ENGINE=InnoDB AUTO_INCREMENT=53 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `books`
--

LOCK TABLES `books` WRITE;
/*!40000 ALTER TABLE `books` DISABLE KEYS */;
INSERT INTO `books` VALUES (1,'9780743273565','The Great Gatsby'),(2,'9780141439518','Pride and Prejudice'),(3,'9780061120084','To Kill a Mockingbird'),(4,'9780140449136','The Odyssey'),(5,'9780451524935','1984'),(6,'9780156012195','The Little Prince'),(7,'9780544003415','The Hobbit'),(8,'9780547928227','The Lord of the Rings'),(9,'9780439139601','Harry Potter and the Goblet of Fire'),(10,'9780439554930','Harry Potter and the Sorcerers Stone'),(11,'9780062315007','The Alchemist'),(12,'9780307474278','The Girl with the Dragon Tattoo'),(13,'9780307387899','The Road'),(14,'9780141182803','Animal Farm'),(15,'9780060850524','Brave New World'),(16,'9780553386790','A Game of Thrones'),(17,'9780553573404','A Clash of Kings'),(18,'9780553573428','A Storm of Swords'),(19,'9780679783268','Crime and Punishment'),(20,'9780140449266','The Brothers Karamazov'),(21,'9780142437230','Moby Dick'),(22,'9780143039433','War and Peace'),(23,'9780679720201','One Hundred Years of Solitude'),(24,'9780307277671','The Kite Runner'),(25,'9781594631931','The Book Thief'),(26,'9781451673319','Fahrenheit 451'),(27,'9780060883287','East of Eden'),(28,'9780140283334','Lord of the Flies'),(29,'9780385754729','The Fault in Our Stars'),(30,'9780553296983','Dune'),(31,'9780765377067','The Name of the Wind'),(32,'9780316769488','The Catcher in the Rye'),(33,'9780143105985','Meditations'),(34,'9780140449273','Anna Karenina'),(35,'9780142437247','Jane Eyre'),(36,'9780141439600','Wuthering Heights'),(37,'9780140449181','The Divine Comedy'),(38,'9780679600848','Don Quixote'),(39,'9780374533557','Thinking Fast and Slow'),(40,'9780062457714','Sapiens'),(41,'9780593419051','Atomic Habits'),(42,'9780735211292','The Psychology of Money'),(43,'9780062316110','Deep Work'),(44,'9781524763138','Becoming'),(45,'9780307465351','The Power of Habit'),(46,'9781982137274','The Silent Patient'),(47,'9781250301697','The Midnight Library'),(48,'9780735219106','Educated'),(50,'9780140177398','Of Mice and Men');
/*!40000 ALTER TABLE `books` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `loans`
--

DROP TABLE IF EXISTS `loans`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `loans` (
  `loan_id` int NOT NULL AUTO_INCREMENT,
  `book_id` int NOT NULL,
  `person_id` int NOT NULL,
  `start_date` date NOT NULL,
  `due_date` date NOT NULL,
  `return_date` date DEFAULT NULL,
  `loan_status` varchar(20) NOT NULL,
  PRIMARY KEY (`loan_id`),
  KEY `book_id` (`book_id`),
  KEY `person_id` (`person_id`),
  CONSTRAINT `loans_ibfk_1` FOREIGN KEY (`book_id`) REFERENCES `books` (`book_id`),
  CONSTRAINT `loans_ibfk_2` FOREIGN KEY (`person_id`) REFERENCES `persons` (`person_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `loans`
--

LOCK TABLES `loans` WRITE;
/*!40000 ALTER TABLE `loans` DISABLE KEYS */;
INSERT INTO `loans` VALUES (1,1,1,'2026-05-01','2026-05-15','2026-05-12','Returned'),(2,2,2,'2026-05-03','2026-05-17','2026-06-05','Returned'),(3,3,3,'2026-05-04','2026-05-18',NULL,'Returned'),(4,4,4,'2026-05-05','2026-05-19','2026-05-15','Returned'),(5,5,5,'2026-05-06','2026-05-20',NULL,'Borrowed'),(6,6,6,'2026-05-07','2026-05-21','2026-05-20','Returned'),(7,7,7,'2026-05-08','2026-05-22',NULL,'Borrowed'),(8,8,8,'2026-05-09','2026-05-23',NULL,'Borrowed'),(9,9,9,'2026-05-10','2026-05-24','2026-05-22','Returned'),(10,10,10,'2026-05-11','2026-05-25',NULL,'Borrowed');
/*!40000 ALTER TABLE `loans` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `persons`
--

DROP TABLE IF EXISTS `persons`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `persons` (
  `person_id` int NOT NULL AUTO_INCREMENT,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone_number` varchar(50) DEFAULT NULL,
  `notes` text,
  PRIMARY KEY (`person_id`)
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `persons`
--

LOCK TABLES `persons` WRITE;
/*!40000 ALTER TABLE `persons` DISABLE KEYS */;
INSERT INTO `persons` VALUES (1,'John','Smith','john.smith@email.com','0401111111','Regular member'),(2,'Emma','Johnson','emma.j@email.com','0401111112',''),(3,'Michael','Brown','michael.b@email.com','0401111113',''),(4,'Sophia','Davis','sophia.d@email.com','0401111114',''),(5,'James','Wilson','james.w@email.com','0401111115',''),(6,'Olivia','Miller','olivia.m@email.com','0401111116',''),(7,'William','Moore','william.m@email.com','0401111117',''),(8,'Ava','Taylor','ava.t@email.com','0401111118',''),(9,'Benjamin','Anderson','ben.and@email.com','0401111119',''),(10,'Charlotte','Thomas','charlotte.t@email.com','0401111120',''),(11,'Lucas','Jackson','lucas.j@email.com','0401111121',''),(12,'Mia','White','mia.w@email.com','0401111122',''),(13,'Henry','Harris','henry.h@email.com','0401111123',''),(14,'Amelia','Martin','amelia.m@email.com','0401111124',''),(15,'Alexander','Thompson','alex.t@email.com','0401111125',''),(16,'Evelyn','Garcia','evelyn.g@email.com','0401111126',''),(17,'Daniel','Martinez','daniel.m@email.com','0401111127',''),(18,'Harper','Robinson','harper.r@email.com','0401111128',''),(19,'Matthew','Clark','matt.c@email.com','0401111129',''),(20,'Abigail','Rodriguez','abigail.r@email.com','0401111130',''),(21,'Joseph','Lewis','joe.l@email.com','0401111131',''),(22,'Emily','Lee','emily.l@email.com','0401111132',''),(23,'David','Walker','david.w@email.com','0401111133',''),(24,'Ella','Hall','ella.h@email.com','0401111134',''),(25,'Samuel','Allen','sam.a@email.com','0401111135','New member');
/*!40000 ALTER TABLE `persons` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-06-06  3:49:58
