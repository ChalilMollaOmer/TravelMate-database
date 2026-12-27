/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.20-13.1.2-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: travelMate_db
-- ------------------------------------------------------
-- Server version	13.1.2-MariaDB

SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT;
SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS;
SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION;
SET NAMES utf8mb4;
SET @OLD_TIME_ZONE=@@TIME_ZONE;
SET TIME_ZONE='+00:00';
SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO';
/*M!100616 SET @OLD_NOTE_VERBOSITY=@@NOTE_VERBOSITY, NOTE_VERBOSITY=0 */;

--
-- Table structure for table `activities`
--

DROP TABLE IF EXISTS `activities`;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
CREATE TABLE `activities` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `TITLE` varchar(100) DEFAULT NULL,
  `LOCATION` varchar(100) DEFAULT NULL,
  `DESCRIPTION` varchar(100) DEFAULT NULL,
  `START_AT` date DEFAULT NULL,
  `TRIP_ID` int(11) NOT NULL,
  PRIMARY KEY (`ID`),
  KEY `TRIP_ID` (`TRIP_ID`),
  CONSTRAINT `1` FOREIGN KEY (`TRIP_ID`) REFERENCES `trip` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
SET character_set_client = @saved_cs_client;

--
-- Dumping data for table `activities`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `activities` WRITE;
ALTER TABLE `activities` DISABLE KEYS;
INSERT INTO `activities` VALUES
(1,'Κολοσσαίο','Ρώμη','Ξενάγηση στο αρχαίο αμφιθέατρο','2027-03-11',1),
(2,'Μουσεία Βατικανού','Βατικανό','Επίσκεψη στην Καπέλα Σιξτίνα','2027-03-12',1),
(3,'Δείπνο Τραστέβερε','Ρώμη','Βραδινό σε παραδοσιακή τρατορία','2027-03-13',1),
(4,'Ηλιοβασίλεμα Οία','Οία','Θέα στο ηλιοβασίλεμα από το κάστρο','2027-06-21',2),
(5,'Κρουαζιέρα','Σαντορίνη','Περιήγηση στο ηφαίστειο με πλοίο','2027-06-22',2),
(6,'Γέφυρα Καρόλου','Πράγα','Περίπατος στην παλιά πόλη','2027-04-03',3),
(7,'Μπύρα Πράγας','Πράγα','Γευσιγνωσία σε τοπική μπυραρία','2027-04-04',3);
ALTER TABLE `activities` ENABLE KEYS;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `comments`
--

DROP TABLE IF EXISTS `comments`;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
CREATE TABLE `comments` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `COMMENT` varchar(100) DEFAULT NULL,
  `TRIP_ID` int(11) NOT NULL,
  `USER_ID` int(11) NOT NULL,
  PRIMARY KEY (`ID`),
  KEY `TRIP_ID` (`TRIP_ID`),
  KEY `USER_ID` (`USER_ID`),
  CONSTRAINT `1` FOREIGN KEY (`TRIP_ID`) REFERENCES `trip` (`id`),
  CONSTRAINT `2` FOREIGN KEY (`USER_ID`) REFERENCES `user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
SET character_set_client = @saved_cs_client;

--
-- Dumping data for table `comments`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `comments` WRITE;
ALTER TABLE `comments` DISABLE KEYS;
INSERT INTO `comments` VALUES
(1,'Ποιος κλείνει τα εισιτήρια του Κολοσσαίου;',1,2),
(2,'Τα έκλεισα εγώ, δείτε τα έξοδα.',1,3),
(3,'Να πάμε νωρίς για να αποφύγουμε τον κόσμο!',1,1),
(4,'Η βίλα έχει πισίνα, είναι τέλεια επιλογή.',2,1),
(5,'Μην ξεχάσετε αντηλιακό και καπέλα.',2,4),
(6,'Ποιος έχει διαβάσει τίποτα για την Πράγα;',3,5),
(7,'Η μπυραρία που βρήκα έχει εξαιρετικές κριτικές.',3,4),
(8,'Συμφωνώ, κλείνω τραπέζι για το Σάββατο.',3,3);
ALTER TABLE `comments` ENABLE KEYS;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `expenses`
--

DROP TABLE IF EXISTS `expenses`;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
CREATE TABLE `expenses` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `DESCRIPTION` varchar(100) DEFAULT NULL,
  `TOTAL_PRICE` float DEFAULT NULL,
  `date` date DEFAULT NULL,
  `PAID_BY` int(11) NOT NULL,
  `TRIP_ID` int(11) NOT NULL,
  PRIMARY KEY (`ID`),
  KEY `PAID_BY` (`PAID_BY`),
  KEY `TRIP_ID` (`TRIP_ID`),
  CONSTRAINT `1` FOREIGN KEY (`PAID_BY`) REFERENCES `user` (`id`),
  CONSTRAINT `2` FOREIGN KEY (`TRIP_ID`) REFERENCES `trip` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
SET character_set_client = @saved_cs_client;

--
-- Dumping data for table `expenses`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `expenses` WRITE;
ALTER TABLE `expenses` DISABLE KEYS;
INSERT INTO `expenses` VALUES
(1,'Ξενοδοχείο Ρώμη',480,'2027-03-10',1,1),
(2,'Δείπνο Τραστέβερε',96,'2027-03-13',2,1),
(3,'Εισιτήρια Κολοσσαίου',63,'2027-03-11',3,1),
(4,'Βίλα στην Οία',900,'2027-06-20',2,2),
(5,'Κρουαζιέρα ηφαίστειο',210,'2027-06-22',1,2),
(6,'Hostel Πράγα',270,'2027-04-02',3,3),
(7,'Γευσιγνωσία μπύρας',60,'2027-04-04',4,3);
ALTER TABLE `expenses` ENABLE KEYS;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `expenses_share`
--

DROP TABLE IF EXISTS `expenses_share`;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
CREATE TABLE `expenses_share` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `AMOUNT` float DEFAULT NULL,
  `PAID` tinyint(1) DEFAULT NULL,
  `EXPENSE_ID` int(11) NOT NULL,
  `USER_ID` int(11) NOT NULL,
  PRIMARY KEY (`ID`),
  KEY `EXPENSE_ID` (`EXPENSE_ID`),
  KEY `USER_ID` (`USER_ID`),
  CONSTRAINT `1` FOREIGN KEY (`EXPENSE_ID`) REFERENCES `expenses` (`ID`),
  CONSTRAINT `2` FOREIGN KEY (`USER_ID`) REFERENCES `user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
SET character_set_client = @saved_cs_client;

--
-- Dumping data for table `expenses_share`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `expenses_share` WRITE;
ALTER TABLE `expenses_share` DISABLE KEYS;
INSERT INTO `expenses_share` VALUES
(1,160,1,1,1),
(2,160,0,1,2),
(3,160,1,1,3),
(4,32,0,2,1),
(5,32,1,2,2),
(6,32,0,2,3),
(7,21,0,3,1),
(8,21,1,3,2),
(9,21,1,3,3),
(10,300,0,4,1),
(11,300,1,4,2),
(12,300,1,4,4),
(13,70,1,5,1),
(14,70,1,5,2),
(15,70,0,5,4),
(16,90,1,6,3),
(17,90,0,6,4),
(18,90,0,6,5),
(19,20,0,7,3),
(20,20,1,7,4),
(21,20,1,7,5);
ALTER TABLE `expenses_share` ENABLE KEYS;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `members`
--

DROP TABLE IF EXISTS `members`;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
CREATE TABLE `members` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `ROLE` varchar(10) DEFAULT NULL,
  `INVITE_STATUS` varchar(10) DEFAULT NULL,
  `TRIP_ID` int(11) NOT NULL,
  `USER_ID` int(11) NOT NULL,
  PRIMARY KEY (`ID`),
  KEY `TRIP_ID` (`TRIP_ID`),
  KEY `USER_ID` (`USER_ID`),
  CONSTRAINT `1` FOREIGN KEY (`TRIP_ID`) REFERENCES `trip` (`id`),
  CONSTRAINT `2` FOREIGN KEY (`USER_ID`) REFERENCES `user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
SET character_set_client = @saved_cs_client;

--
-- Dumping data for table `members`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `members` WRITE;
ALTER TABLE `members` DISABLE KEYS;
INSERT INTO `members` VALUES
(1,'ADMIN','ACCEPTED',1,1),
(2,'MEMBER','ACCEPTED',1,2),
(3,'MEMBER','ACCEPTED',1,3),
(4,'MEMBER','PENDING',1,5),
(5,'ADMIN','ACCEPTED',2,2),
(6,'MEMBER','ACCEPTED',2,1),
(7,'MEMBER','ACCEPTED',2,4),
(8,'MEMBER','DECLINED',2,3),
(9,'ADMIN','ACCEPTED',3,3),
(10,'MEMBER','ACCEPTED',3,4),
(11,'MEMBER','ACCEPTED',3,5);
ALTER TABLE `members` ENABLE KEYS;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `trip`
--

DROP TABLE IF EXISTS `trip`;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
CREATE TABLE `trip` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `DESTINATION` varchar(100) DEFAULT NULL,
  `DESCRIPTION` varchar(100) DEFAULT NULL,
  `START_DATE` date DEFAULT NULL,
  `FINISH_DATE` date DEFAULT NULL,
  `CREATED_BY` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `CREATED_BY` (`CREATED_BY`),
  CONSTRAINT `1` FOREIGN KEY (`CREATED_BY`) REFERENCES `user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
SET character_set_client = @saved_cs_client;

--
-- Dumping data for table `trip`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `trip` WRITE;
ALTER TABLE `trip` DISABLE KEYS;
INSERT INTO `trip` VALUES
(1,'Ρώμη','Ταξίδι παρέας στην Ιταλία','2027-03-10','2027-03-15',1),
(2,'Σαντορίνη','Καλοκαιρινές διακοπές','2027-06-20','2027-06-25',2),
(3,'Πράγα','Τριήμερο με φίλους','2027-04-02','2027-04-06',3);
ALTER TABLE `trip` ENABLE KEYS;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
CREATE TABLE `user` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `NAME` varchar(10) NOT NULL,
  `LASTNAME` varchar(10) NOT NULL,
  `EMAIL` varchar(100) NOT NULL,
  `REGISTERED` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
SET character_set_client = @saved_cs_client;

--
-- Dumping data for table `user`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `user` WRITE;
ALTER TABLE `user` DISABLE KEYS;
INSERT INTO `user` VALUES
(1,'Νίκος','Παπαδάκης','nikos.papadakis@gmail.com',1),
(2,'Μαρία','Γεωργίου','maria.georgiou@gmail.com',1),
(3,'Γιώργος','Ιωάννου','giorgos.ioannou@yahoo.gr',1),
(4,'Ελένη','Δημητρίου','eleni.dimitriou@gmail.com',1),
(5,'Κώστας','Νικολάου','kostas.nikolaou@outlook.com',0);
ALTER TABLE `user` ENABLE KEYS;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `votes`
--

DROP TABLE IF EXISTS `votes`;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
CREATE TABLE `votes` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `VOTE` int(11) DEFAULT NULL,
  `USER_ID` int(11) NOT NULL,
  `ACTIVITY_ID` int(11) NOT NULL,
  PRIMARY KEY (`ID`),
  KEY `USER_ID` (`USER_ID`),
  KEY `ACTIVITY_ID` (`ACTIVITY_ID`),
  CONSTRAINT `1` FOREIGN KEY (`USER_ID`) REFERENCES `user` (`id`),
  CONSTRAINT `2` FOREIGN KEY (`ACTIVITY_ID`) REFERENCES `activities` (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
SET character_set_client = @saved_cs_client;

--
-- Dumping data for table `votes`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `votes` WRITE;
ALTER TABLE `votes` DISABLE KEYS;
INSERT INTO `votes` VALUES
(1,5,1,1),
(2,4,2,1),
(3,5,3,1),
(4,3,1,2),
(5,4,2,2),
(6,5,3,3),
(7,5,2,4),
(8,4,1,4),
(9,5,4,4),
(10,3,2,5),
(11,4,1,5),
(12,4,3,6),
(13,5,4,6),
(14,3,5,6),
(15,5,4,7),
(16,4,5,7);
ALTER TABLE `votes` ENABLE KEYS;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
SET TIME_ZONE=@OLD_TIME_ZONE;

SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT;
SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS;
SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed on 2026-12-09 14:59:03
