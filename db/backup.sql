-- MySQL dump 10.13  Distrib 8.0.45, for Linux (x86_64)
--
-- Host: edge-security-db.cr0a4uegskf8.ap-northeast-2.rds.amazonaws.com    Database: security_logs
-- ------------------------------------------------------
-- Server version	8.0.40

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
SET @MYSQLDUMP_TEMP_LOG_BIN = @@SESSION.SQL_LOG_BIN;
SET @@SESSION.SQL_LOG_BIN= 0;

--
-- GTID state at the beginning of the backup 
--

SET @@GLOBAL.GTID_PURGED=/*!80000 '+'*/ '';

--
-- Table structure for table `motion_logs`
--

DROP TABLE IF EXISTS `motion_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `motion_logs` (
  `log_id` int NOT NULL AUTO_INCREMENT,
  `file_name` varchar(255) NOT NULL,
  `s3_url` text NOT NULL,
  `detected_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `device_id` varchar(50) DEFAULT 'edge-cam-01',
  PRIMARY KEY (`log_id`)
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `motion_logs`
--

LOCK TABLES `motion_logs` WRITE;
/*!40000 ALTER TABLE `motion_logs` DISABLE KEYS */;
INSERT INTO `motion_logs` VALUES (1,'lake_1.jpg','https://edge-cam-hwangchany0ung-2026.s3.ap-northeast-2.amazonaws.com/lake_1.jpg','2026-03-02 02:13:00','edge-cam-01'),(2,'motion_083254.jpg','https://edge-cam-hwangchany0ung-2026.s3.ap-northeast-2.amazonaws.com/motion_083254.jpg','2026-03-04 08:33:01','edge-cam-01'),(3,'motion_083300.jpg','https://edge-cam-hwangchany0ung-2026.s3.ap-northeast-2.amazonaws.com/motion_083300.jpg','2026-03-04 08:33:01','edge-cam-01'),(4,'motion_083300.jpg','https://edge-cam-hwangchany0ung-2026.s3.ap-northeast-2.amazonaws.com/motion_083300.jpg','2026-03-04 08:33:02','edge-cam-01'),(5,'motion_083301.jpg','https://edge-cam-hwangchany0ung-2026.s3.ap-northeast-2.amazonaws.com/motion_083301.jpg','2026-03-04 08:33:02','edge-cam-01'),(6,'motion_083300.jpg','https://edge-cam-hwangchany0ung-2026.s3.ap-northeast-2.amazonaws.com/motion_083300.jpg','2026-03-04 08:33:02','edge-cam-01'),(7,'motion_083301.jpg','https://edge-cam-hwangchany0ung-2026.s3.ap-northeast-2.amazonaws.com/motion_083301.jpg','2026-03-04 08:33:02','edge-cam-01'),(8,'motion_083301.jpg','https://edge-cam-hwangchany0ung-2026.s3.ap-northeast-2.amazonaws.com/motion_083301.jpg','2026-03-04 08:33:02','edge-cam-01'),(9,'motion_083302.jpg','https://edge-cam-hwangchany0ung-2026.s3.ap-northeast-2.amazonaws.com/motion_083302.jpg','2026-03-04 08:33:02','edge-cam-01'),(10,'motion_083302.jpg','https://edge-cam-hwangchany0ung-2026.s3.ap-northeast-2.amazonaws.com/motion_083302.jpg','2026-03-04 08:33:03','edge-cam-01'),(11,'motion_083302.jpg','https://edge-cam-hwangchany0ung-2026.s3.ap-northeast-2.amazonaws.com/motion_083302.jpg','2026-03-04 08:33:03','edge-cam-01'),(12,'motion_083302.jpg','https://edge-cam-hwangchany0ung-2026.s3.ap-northeast-2.amazonaws.com/motion_083302.jpg','2026-03-04 08:33:03','edge-cam-01'),(13,'motion_083303.jpg','https://edge-cam-hwangchany0ung-2026.s3.ap-northeast-2.amazonaws.com/motion_083303.jpg','2026-03-04 08:33:04','edge-cam-01'),(14,'motion_083303.jpg','https://edge-cam-hwangchany0ung-2026.s3.ap-northeast-2.amazonaws.com/motion_083303.jpg','2026-03-04 08:33:04','edge-cam-01'),(15,'motion_083303.jpg','https://edge-cam-hwangchany0ung-2026.s3.ap-northeast-2.amazonaws.com/motion_083303.jpg','2026-03-04 08:33:04','edge-cam-01'),(16,'motion_083304.jpg','https://edge-cam-hwangchany0ung-2026.s3.ap-northeast-2.amazonaws.com/motion_083304.jpg','2026-03-04 08:33:05','edge-cam-01'),(17,'motion_083304.jpg','https://edge-cam-hwangchany0ung-2026.s3.ap-northeast-2.amazonaws.com/motion_083304.jpg','2026-03-04 08:33:05','edge-cam-01'),(18,'motion_083304.jpg','https://edge-cam-hwangchany0ung-2026.s3.ap-northeast-2.amazonaws.com/motion_083304.jpg','2026-03-04 08:33:05','edge-cam-01'),(19,'motion_083305.jpg','https://edge-cam-hwangchany0ung-2026.s3.ap-northeast-2.amazonaws.com/motion_083305.jpg','2026-03-04 08:33:06','edge-cam-01'),(20,'motion_083305.jpg','https://edge-cam-hwangchany0ung-2026.s3.ap-northeast-2.amazonaws.com/motion_083305.jpg','2026-03-04 08:33:06','edge-cam-01'),(21,'motion_083305.jpg','https://edge-cam-hwangchany0ung-2026.s3.ap-northeast-2.amazonaws.com/motion_083305.jpg','2026-03-04 08:33:07','edge-cam-01'),(22,'motion_083306.jpg','https://edge-cam-hwangchany0ung-2026.s3.ap-northeast-2.amazonaws.com/motion_083306.jpg','2026-03-04 08:33:07','edge-cam-01'),(23,'motion_083306.jpg','https://edge-cam-hwangchany0ung-2026.s3.ap-northeast-2.amazonaws.com/motion_083306.jpg','2026-03-04 08:33:07','edge-cam-01'),(24,'motion_083306.jpg','https://edge-cam-hwangchany0ung-2026.s3.ap-northeast-2.amazonaws.com/motion_083306.jpg','2026-03-04 08:33:08','edge-cam-01'),(25,'motion_083307.jpg','https://edge-cam-hwangchany0ung-2026.s3.ap-northeast-2.amazonaws.com/motion_083307.jpg','2026-03-04 08:33:08','edge-cam-01'),(26,'motion_083308.jpg','https://edge-cam-hwangchany0ung-2026.s3.ap-northeast-2.amazonaws.com/motion_083308.jpg','2026-03-04 08:33:08','edge-cam-01'),(27,'motion_083307.jpg','https://edge-cam-hwangchany0ung-2026.s3.ap-northeast-2.amazonaws.com/motion_083307.jpg','2026-03-04 08:33:08','edge-cam-01'),(28,'motion_083307.jpg','https://edge-cam-hwangchany0ung-2026.s3.ap-northeast-2.amazonaws.com/motion_083307.jpg','2026-03-04 08:33:08','edge-cam-01'),(29,'motion_083308.jpg','https://edge-cam-hwangchany0ung-2026.s3.ap-northeast-2.amazonaws.com/motion_083308.jpg','2026-03-04 08:33:09','edge-cam-01'),(30,'motion_083308.jpg','https://edge-cam-hwangchany0ung-2026.s3.ap-northeast-2.amazonaws.com/motion_083308.jpg','2026-03-04 08:33:09','edge-cam-01'),(31,'motion_083309.jpg','https://edge-cam-hwangchany0ung-2026.s3.ap-northeast-2.amazonaws.com/motion_083309.jpg','2026-03-04 08:33:10','edge-cam-01'),(32,'motion_083309.jpg','https://edge-cam-hwangchany0ung-2026.s3.ap-northeast-2.amazonaws.com/motion_083309.jpg','2026-03-04 08:33:10','edge-cam-01'),(33,'motion_083309.jpg','https://edge-cam-hwangchany0ung-2026.s3.ap-northeast-2.amazonaws.com/motion_083309.jpg','2026-03-04 08:33:10','edge-cam-01'),(34,'motion_083310.jpg','https://edge-cam-hwangchany0ung-2026.s3.ap-northeast-2.amazonaws.com/motion_083310.jpg','2026-03-04 08:33:11','edge-cam-01'),(35,'motion_083310.jpg','https://edge-cam-hwangchany0ung-2026.s3.ap-northeast-2.amazonaws.com/motion_083310.jpg','2026-03-04 08:33:12','edge-cam-01'),(36,'motion_083311.jpg','https://edge-cam-hwangchany0ung-2026.s3.ap-northeast-2.amazonaws.com/motion_083311.jpg','2026-03-04 08:33:12','edge-cam-01'),(37,'motion_083311.jpg','https://edge-cam-hwangchany0ung-2026.s3.ap-northeast-2.amazonaws.com/motion_083311.jpg','2026-03-04 08:33:13','edge-cam-01'),(38,'motion_083312.jpg','https://edge-cam-hwangchany0ung-2026.s3.ap-northeast-2.amazonaws.com/motion_083312.jpg','2026-03-04 08:33:13','edge-cam-01'),(39,'motion_083311.jpg','https://edge-cam-hwangchany0ung-2026.s3.ap-northeast-2.amazonaws.com/motion_083311.jpg','2026-03-04 08:33:13','edge-cam-01'),(40,'motion_083313.jpg','https://edge-cam-hwangchany0ung-2026.s3.ap-northeast-2.amazonaws.com/motion_083313.jpg','2026-03-04 08:33:14','edge-cam-01'),(41,'motion_083312.jpg','https://edge-cam-hwangchany0ung-2026.s3.ap-northeast-2.amazonaws.com/motion_083312.jpg','2026-03-04 08:33:14','edge-cam-01'),(42,'motion_083313.jpg','https://edge-cam-hwangchany0ung-2026.s3.ap-northeast-2.amazonaws.com/motion_083313.jpg','2026-03-04 08:33:14','edge-cam-01'),(43,'motion_083313.jpg','https://edge-cam-hwangchany0ung-2026.s3.ap-northeast-2.amazonaws.com/motion_083313.jpg','2026-03-04 08:33:14','edge-cam-01'),(44,'motion_083314.jpg','https://edge-cam-hwangchany0ung-2026.s3.ap-northeast-2.amazonaws.com/motion_083314.jpg','2026-03-04 08:33:14','edge-cam-01'),(45,'motion_083314.jpg','https://edge-cam-hwangchany0ung-2026.s3.ap-northeast-2.amazonaws.com/motion_083314.jpg','2026-03-04 08:33:15','edge-cam-01'),(46,'motion_083314.jpg','https://edge-cam-hwangchany0ung-2026.s3.ap-northeast-2.amazonaws.com/motion_083314.jpg','2026-03-04 08:33:15','edge-cam-01'),(47,'motion_083315.jpg','https://edge-cam-hwangchany0ung-2026.s3.ap-northeast-2.amazonaws.com/motion_083315.jpg','2026-03-04 08:33:16','edge-cam-01'),(48,'motion_083315.jpg','https://edge-cam-hwangchany0ung-2026.s3.ap-northeast-2.amazonaws.com/motion_083315.jpg','2026-03-04 08:33:16','edge-cam-01'),(49,'motion_083316.jpg','https://edge-cam-hwangchany0ung-2026.s3.ap-northeast-2.amazonaws.com/motion_083316.jpg','2026-03-04 08:33:17','edge-cam-01'),(50,'motion_083315.jpg','https://edge-cam-hwangchany0ung-2026.s3.ap-northeast-2.amazonaws.com/motion_083315.jpg','2026-03-04 08:33:17','edge-cam-01');
/*!40000 ALTER TABLE `motion_logs` ENABLE KEYS */;
UNLOCK TABLES;
SET @@SESSION.SQL_LOG_BIN = @MYSQLDUMP_TEMP_LOG_BIN;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-03-04 19:21:54
