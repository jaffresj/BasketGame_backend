-- MySQL dump 10.13  Distrib 8.0.40, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: basket
-- ------------------------------------------------------
-- Server version	9.2.0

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
-- Table structure for table `player_positions`
--

DROP TABLE IF EXISTS `player_positions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `player_positions` (
  `player_id` int unsigned NOT NULL,
  `position` varchar(2) NOT NULL,
  PRIMARY KEY (`player_id`,`position`),
  KEY `position` (`position`),
  CONSTRAINT `player_positions_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`id`),
  CONSTRAINT `player_positions_ibfk_2` FOREIGN KEY (`position`) REFERENCES `positions` (`position`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_positions`
--

LOCK TABLES `player_positions` WRITE;
/*!40000 ALTER TABLE `player_positions` DISABLE KEYS */;
INSERT INTO `player_positions` VALUES (2,'C'),(4,'C'),(8,'C'),(9,'C'),(23,'C'),(27,'C'),(40,'C'),(41,'C'),(46,'C'),(48,'C'),(51,'C'),(3,'PF'),(7,'PF'),(11,'PF'),(14,'PF'),(15,'PF'),(17,'PF'),(21,'PF'),(24,'PF'),(30,'PF'),(35,'PF'),(47,'PF'),(49,'PF'),(56,'PF'),(57,'PF'),(10,'PG'),(12,'PG'),(16,'PG'),(18,'PG'),(28,'PG'),(33,'PG'),(39,'PG'),(44,'PG'),(52,'PG'),(58,'PG'),(1,'SF'),(3,'SF'),(13,'SF'),(15,'SF'),(17,'SF'),(20,'SF'),(22,'SF'),(26,'SF'),(29,'SF'),(32,'SF'),(37,'SF'),(43,'SF'),(45,'SF'),(53,'SF'),(54,'SF'),(1,'SG'),(5,'SG'),(6,'SG'),(12,'SG'),(19,'SG'),(25,'SG'),(31,'SG'),(34,'SG'),(36,'SG'),(38,'SG'),(42,'SG'),(50,'SG'),(55,'SG');
/*!40000 ALTER TABLE `player_positions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player_skills`
--

DROP TABLE IF EXISTS `player_skills`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `player_skills` (
  `players_id` int unsigned NOT NULL,
  `defense` int NOT NULL,
  `strength` int NOT NULL,
  `speed` int NOT NULL,
  `dribble` int NOT NULL,
  `pass` int NOT NULL,
  `leg_game` int NOT NULL,
  `2pts` int NOT NULL,
  `3pts` int NOT NULL,
  `jump_relaxation` int NOT NULL,
  `qi` int NOT NULL,
  `experience` int DEFAULT NULL,
  PRIMARY KEY (`players_id`),
  KEY `fk_player_skills_players1_idx` (`players_id`),
  CONSTRAINT `fk_player_skills_players1` FOREIGN KEY (`players_id`) REFERENCES `players` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player_skills`
--

LOCK TABLES `player_skills` WRITE;
/*!40000 ALTER TABLE `player_skills` DISABLE KEYS */;
INSERT INTO `player_skills` VALUES (1,20,12,24,22,5,9,14,11,17,19,24),(2,15,30,7,7,5,24,9,3,7,18,26),(3,28,14,15,4,5,9,6,7,7,17,23),(4,24,17,9,5,6,19,11,3,10,18,18),(5,16,9,13,11,10,14,24,20,13,23,24),(6,20,17,15,10,8,8,7,5,22,18,21),(7,10,11,12,10,18,17,17,11,10,26,17),(8,14,21,8,9,6,24,13,5,10,21,23),(9,15,12,6,6,6,14,7,1,11,10,10),(10,12,8,15,19,13,7,14,24,8,24,14),(11,13,19,13,9,5,27,22,7,13,25,22),(12,25,10,24,10,9,7,10,7,11,20,25),(13,14,11,17,21,9,10,24,18,13,20,22),(14,18,16,7,3,7,7,4,1,24,12,16),(15,17,15,13,10,9,21,10,5,12,23,23),(16,19,9,16,20,23,6,10,8,8,25,21),(17,24,18,16,8,7,13,9,14,16,14,17),(18,16,10,25,21,14,7,11,11,16,16,23),(19,17,8,24,17,11,9,12,16,22,19,20),(20,21,13,22,13,14,10,12,10,15,19,23),(21,17,19,11,11,8,17,17,8,17,17,24),(22,20,10,14,14,10,7,12,20,8,24,24),(23,22,25,7,6,6,18,9,2,11,18,26),(24,17,20,9,9,8,14,15,2,19,19,21),(25,17,4,21,22,15,6,13,20,9,19,19),(26,20,16,17,12,9,6,10,16,12,14,21),(27,19,27,5,6,6,16,8,1,14,19,19),(28,15,7,23,14,24,5,12,9,11,21,18),(29,17,12,15,14,11,8,16,14,10,24,18),(30,19,19,10,6,5,16,23,3,16,17,19),(31,13,8,17,14,11,7,17,8,7,20,21),(32,16,15,22,19,9,6,17,12,12,20,22),(33,13,9,15,23,18,7,12,15,14,20,22),(34,15,10,22,15,12,7,20,13,10,16,20),(35,17,14,11,10,8,14,11,17,10,20,20),(36,24,7,20,14,10,6,11,25,4,21,19),(37,20,15,20,7,7,9,10,10,25,14,18),(38,17,15,28,26,24,8,27,24,24,20,18),(39,18,12,29,29,26,5,23,25,24,21,21),(40,28,32,11,9,10,29,28,6,23,23,26),(41,27,31,9,8,6,28,30,5,22,24,26),(42,20,18,26,24,22,9,26,21,23,23,24),(43,21,20,21,15,14,16,24,23,22,22,24),(44,5,3,8,7,6,2,4,3,2,6,2),(45,5,3,6,2,4,1,4,1,2,4,2),(46,8,10,3,2,1,3,7,1,3,6,2),(47,10,6,5,7,8,18,8,4,2,11,5),(48,14,13,5,2,3,5,10,2,5,7,7),(49,12,22,7,6,5,4,12,4,6,10,15),(50,13,7,13,14,9,6,14,11,7,20,11),(51,12,16,8,8,7,11,10,5,14,11,16),(52,13,5,18,8,11,3,12,8,18,11,15),(53,17,13,11,5,9,15,8,6,14,13,17),(54,16,10,10,5,12,11,13,16,11,14,16),(55,20,15,11,13,17,7,10,10,8,17,21),(56,22,14,11,6,10,5,7,8,12,9,17),(57,16,24,8,7,4,11,7,4,6,13,15),(58,10,5,23,20,11,5,12,15,10,19,20);
/*!40000 ALTER TABLE `player_skills` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `players`
--

DROP TABLE IF EXISTS `players`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `players` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `teams_id` int unsigned DEFAULT NULL,
  `first_name` varchar(60) NOT NULL,
  `last_name` varchar(65) NOT NULL,
  `height` int NOT NULL,
  `weight` int NOT NULL,
  `age` int NOT NULL,
  `nationality` varchar(45) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_players_teams_idx` (`teams_id`),
  CONSTRAINT `fk_players_teams` FOREIGN KEY (`teams_id`) REFERENCES `teams` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=59 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `players`
--

LOCK TABLES `players` WRITE;
/*!40000 ALTER TABLE `players` DISABLE KEYS */;
INSERT INTO `players` VALUES (1,NULL,'Alfred','Howard',194,90,28,'USA'),(2,NULL,'Giuseppe','Prodi',208,105,31,'Italie'),(3,NULL,'Nasko','Velkov',207,100,29,'Russie'),(4,NULL,'Lambe','Bozinoski',207,105,26,'Macédoine'),(5,NULL,'Mike','Gepaslabale',197,95,29,'France'),(6,NULL,'Carlos','Montanez',199,96,26,'Colombie'),(7,NULL,'Serhan','Talay',211,110,28,'Turquie'),(8,NULL,'Erikos','Kaketssis',211,115,29,'Grèce'),(9,NULL,'Latif','Kanoglu',211,118,23,'Turquie'),(10,NULL,'Deonisas','Savanevicius',188,82,26,'Lituanie'),(11,NULL,'Herminio','Fidalgo',206,105,26,'Espagne'),(12,NULL,'Jordi','Rejon',188,82,28,'Espagne'),(13,NULL,'Buitre','Benitez',200,95,28,'Espagne'),(14,NULL,'Marcelo','Ariza',201,109,26,'Costa Rica'),(15,NULL,'Swyren','Klosiak',201,102,27,'Pologne'),(16,NULL,'Viktor','Capalijca',182,80,25,'Croatie'),(17,NULL,'Alexei','Volkov',204,99,28,'Russie'),(18,NULL,'Jamal','Turner',186,82,30,'USA'),(19,NULL,'Tyrone','James',193,88,27,'USA'),(20,NULL,'Mateo','Ruiz',201,95,31,'Espagne'),(21,NULL,'Elijah','Grant',206,104,28,'USA'),(22,NULL,'Luca','Bianchi',199,92,29,'Italie'),(23,NULL,'William','Carter',211,117,33,'Canada'),(24,NULL,'Jean-Baptiste','Lefèvre',204,101,28,'France'),(25,NULL,'Koji','Tanaka',192,85,28,'Japon'),(26,NULL,'Carlos','Méndez',200,94,27,'Mexique'),(27,NULL,'Thomas','King',210,113,30,'Royaume-Uni'),(28,NULL,'Hassan','Al-Mansoori',185,81,28,'Émirats Arabes Unis'),(29,NULL,'Ivan','Petrov',198,89,26,'Serbie'),(30,NULL,'Nathan','Clark',205,103,29,'USA'),(31,NULL,'Ryuji','Kobayashi',193,89,29,'Japon'),(32,NULL,'Oliver','Jansen',198,91,28,'Allemagne'),(33,NULL,'Gabriel','Silva',182,80,29,'Brésil'),(34,NULL,'Luca','Moretti',196,88,27,'Italie'),(35,NULL,'Tomasz','Kowalski',206,102,27,'Pologne'),(36,NULL,'Jin-Ho','Kim',192,90,27,'Corée du Sud'),(37,NULL,'Mamadou','Ndiaye',198,93,26,'Sénégal'),(38,NULL,'Zoran','Petrovic',191,87,25,'Serbie'),(39,NULL,'Jackson','Lee',185,80,29,'Australie'),(40,NULL,'Pierre','Dubois',210,115,31,'France'),(41,NULL,'Viktor','Matic',212,118,33,'Croatie'),(42,NULL,'Charles','McBride',194,91,30,'USA'),(43,NULL,'Samir','Haddad',200,93,28,'Liban'),(44,NULL,'Oumar','Diop',180,75,24,'Sénégal'),(45,NULL,'Ali','Al-Farsi',198,92,25,'Émirats Arabes Unis'),(46,NULL,'Marco','Rivas',208,105,27,'Mexique'),(47,NULL,'Rodolfo','Alvarez',202,95,23,'Espagne'),(48,NULL,'Ahmad','Ibrahim',211,115,28,'Égypte'),(49,NULL,'Samuel','Howard',205,98,26,'Royaume-Uni'),(50,NULL,'Milovan','Stefanovic',195,90,22,'Serbie'),(51,NULL,'Benjamin','Michaud',213,108,25,'France'),(52,NULL,'Nicolas','de la Valée',188,78,24,'France'),(53,NULL,'Etienne','Joubert',206,88,25,'France'),(54,NULL,'Nicolas','Maître',208,92,25,'France'),(55,NULL,'Silas','Pavlou',201,88,27,'Grèce'),(56,NULL,'Matheww','Zeze',200,96,26,'Australie'),(57,NULL,'Cracjan','Bednarek',203,100,24,'Pologne'),(58,NULL,'Fynn','Clarck',177,72,28,'USA');
/*!40000 ALTER TABLE `players` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `positions`
--

DROP TABLE IF EXISTS `positions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `positions` (
  `position` varchar(2) NOT NULL,
  PRIMARY KEY (`position`),
  UNIQUE KEY `position_UNIQUE` (`position`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `positions`
--

LOCK TABLES `positions` WRITE;
/*!40000 ALTER TABLE `positions` DISABLE KEYS */;
INSERT INTO `positions` VALUES ('C'),('PF'),('PG'),('SF'),('SG');
/*!40000 ALTER TABLE `positions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `teams`
--

DROP TABLE IF EXISTS `teams`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `teams` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(60) NOT NULL,
  `logo_patch` varchar(255) NOT NULL,
  `budget` double NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name_UNIQUE` (`name`),
  UNIQUE KEY `logo_patch_UNIQUE` (`logo_patch`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `teams`
--

LOCK TABLES `teams` WRITE;
/*!40000 ALTER TABLE `teams` DISABLE KEYS */;
/*!40000 ALTER TABLE `teams` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-05-16 17:10:32
