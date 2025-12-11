-- MySQL dump 10.13  Distrib 8.0.43, for Linux (x86_64)
--
-- Host: localhost    Database: tugas_rohmat
-- ------------------------------------------------------
-- Server version	8.0.43-0ubuntu0.24.04.1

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

--
-- Table structure for table `master_barang`
--

DROP TABLE IF EXISTS `master_barang`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `master_barang` (
  `id` int NOT NULL AUTO_INCREMENT,
  `kode_barang` varchar(50) NOT NULL,
  `nama_barang` varchar(255) NOT NULL,
  `tanggal_pembuatan` date DEFAULT NULL,
  `kategori_id` int DEFAULT NULL,
  `satuan` varchar(50) DEFAULT NULL,
  `ada_stock` tinyint(1) DEFAULT '0',
  `keterangan` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kode_barang` (`kode_barang`),
  KEY `kategori_id` (`kategori_id`),
  CONSTRAINT `master_barang_ibfk_1` FOREIGN KEY (`kategori_id`) REFERENCES `master_kategori` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `master_barang`
--

LOCK TABLES `master_barang` WRITE;
/*!40000 ALTER TABLE `master_barang` DISABLE KEYS */;
INSERT INTO `master_barang` VALUES (1,'BRG-001','AC Split 1 PK','2024-01-01',1,'Unit',1,'Pendingin ruangan','2025-12-11 11:36:35'),(2,'BRG-002','Filter Udara Volvo','2024-01-02',2,'Pcs',1,'Filter kendaraan','2025-12-11 11:36:35'),(3,'BRG-003','Aki Heavy Duty','2024-01-03',2,'Pcs',0,'Aki truk','2025-12-11 11:36:35'),(4,'BRG-004','TV LED 32 Inch','2024-01-04',1,'Unit',1,'Televisi LED','2025-12-11 11:36:35'),(5,'BRG-005','Kulkas 2 Pintu','2024-01-05',1,'Unit',1,'Kapasitas besar','2025-12-11 11:36:35'),(6,'BRG-006','Oli Mesin Diesel','2024-01-06',2,'Liter',1,'Oli kendaraan berat','2025-12-11 11:36:35'),(7,'BRG-007','Kabel Listrik 10m','2024-01-07',1,'Roll',1,'Kabel tembaga','2025-12-11 11:36:35'),(8,'BRG-008','Kompressor Mini','2024-01-08',1,'Unit',0,'Kompressor portable','2025-12-11 11:36:35'),(9,'BRG-009','Busi Motor','2024-01-09',2,'Pcs',1,'Busi standar','2025-12-11 11:36:35'),(10,'BRG-010','Headlamp Truck','2024-01-10',2,'Pcs',1,'Lampu depan','2025-12-11 11:36:35'),(11,'BRG-011','Smartphone Android','2024-01-11',1,'Unit',1,'Handphone','2025-12-11 11:36:35'),(12,'BRG-012','Speaker Bluetooth','2024-01-12',1,'Unit',1,'Speaker portable','2025-12-11 11:36:35'),(13,'BRG-013','Router Wifi','2024-01-13',1,'Unit',1,'Router internet','2025-12-11 11:36:35'),(14,'BRG-014','CCTV Indoor','2024-01-14',1,'Unit',1,'Kamera keamanan','2025-12-11 11:36:35'),(15,'BRG-015','Earphone Kabel','2024-01-15',1,'Pcs',1,'Earphone standar','2025-12-11 11:36:35'),(16,'BRG-016','Ban Truk 24 Inch','2024-01-16',2,'Pcs',1,'Ban truk besar','2025-12-11 11:36:35'),(17,'BRG-017','Kampas Rem Motor','2024-01-17',2,'Pcs',1,'Brake pad','2025-12-11 11:36:35'),(18,'BRG-018','Shockbreaker Mobil','2024-01-18',2,'Pcs',0,'Suspensi mobil','2025-12-11 11:36:35'),(19,'BRG-019','Alternator Mobil','2024-01-19',2,'Unit',1,'Pengisi aki','2025-12-11 11:36:35'),(20,'BRG-020','Radiator Mobil','2024-01-20',2,'Unit',1,'Pendingin mesin','2025-12-11 11:36:35'),(21,'BRG-021','Mouse Wireless','2024-01-21',1,'Unit',1,'Mouse tanpa kabel','2025-12-11 11:36:35'),(22,'BRG-022','Keyboard Mechanical','2024-01-22',1,'Unit',1,'Keyboard gaming','2025-12-11 11:36:35'),(23,'BRG-023','Monitor 24 Inch','2024-01-23',1,'Unit',1,'Monitor full HD','2025-12-11 11:36:35'),(24,'BRG-024','Power Supply 650W','2024-01-24',1,'Unit',1,'PSU komputer','2025-12-11 11:36:35'),(25,'BRG-025','Harddisk 1TB','2024-01-25',1,'Unit',1,'Penyimpanan HDD','2025-12-11 11:36:35'),(26,'BRG-026','Kamera DSLR','2024-01-26',1,'Unit',1,'Kamera fotografi','2025-12-11 11:36:35'),(27,'BRG-027','Tripod Kamera','2024-01-27',1,'Unit',1,'Tripod aluminium','2025-12-11 11:36:35'),(28,'BRG-028','Drone Mini','2024-01-28',1,'Unit',0,'Drone kecil','2025-12-11 11:36:35'),(29,'BRG-029','Lampu LED 10W','2024-01-29',1,'Pcs',1,'Lampu hemat energi','2025-12-11 11:36:35'),(30,'BRG-030','Modem USB','2024-01-30',1,'Unit',1,'Modem internet','2025-12-11 11:36:35'),(31,'BRG-031','Suspension Bush','2024-01-31',2,'Pcs',1,'Karet suspensi','2025-12-11 11:36:35'),(32,'BRG-032','Gear Rantai Motor','2024-02-01',2,'Set',1,'Gear set motor','2025-12-11 11:36:35'),(33,'BRG-033','Klakson Mobil','2024-02-02',2,'Unit',1,'Horn mobil','2025-12-11 11:36:35'),(34,'BRG-034','Bearing Roda','2024-02-03',2,'Pcs',1,'Laher roda','2025-12-11 11:36:35'),(35,'BRG-035','Seal Oli','2024-02-04',2,'Pcs',1,'Oil seal mesin','2025-12-11 11:36:35'),(36,'BRG-036','Baut Roda','2024-02-05',2,'Pcs',1,'Baut mobil dan motor','2025-12-11 11:36:35'),(37,'BRG-037','V-Belt Kompresor','2024-02-06',2,'Pcs',0,'V-belt mesin','2025-12-11 11:36:35'),(38,'BRG-038','Air Filter Mobil','2024-02-07',2,'Pcs',1,'Filter udara mesin','2025-12-11 11:36:35'),(39,'BRG-039','Fuel Pump','2024-02-08',2,'Unit',1,'Pompa bahan bakar','2025-12-11 11:36:35'),(40,'BRG-040','Engine Mounting','2024-02-09',2,'Unit',1,'Karet dudukan mesin','2025-12-11 11:36:35'),(41,'BRG-041','Bluetooth Adapter','2024-02-10',1,'Unit',1,'Dongle Bluetooth','2025-12-11 11:36:35'),(42,'BRG-042','Printer Inkjet','2024-02-11',1,'Unit',1,'Printer warna','2025-12-11 11:36:35'),(43,'BRG-043','Scanner Dokumen','2024-02-12',1,'Unit',1,'Scanner A4','2025-12-11 11:36:35'),(44,'BRG-044','Flashdisk 32GB','2024-02-13',1,'Unit',1,'USB storage','2025-12-11 11:36:35'),(45,'BRG-045','RAM 8GB DDR4','2024-02-14',1,'Unit',1,'Memori komputer','2025-12-11 11:36:35'),(46,'BRG-046','Mini UPS','2024-02-15',1,'Unit',1,'UPS kecil','2025-12-11 11:36:35'),(47,'BRG-047','Adaptor 12V','2024-02-16',1,'Unit',1,'Adaptor listrik','2025-12-11 11:36:35'),(48,'BRG-048','Fan Controller','2024-02-17',1,'Unit',1,'Pengatur kipas','2025-12-11 11:36:35'),(49,'BRG-049','Module Relay 4 Channel','2024-02-18',1,'Unit',1,'Module elektronika','2025-12-11 11:36:35'),(50,'BRG-050','ECU Mobil','2024-02-20',2,'Unit',0,'Computer engine','2025-12-11 11:36:35');
/*!40000 ALTER TABLE `master_barang` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `master_kategori`
--

DROP TABLE IF EXISTS `master_kategori`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `master_kategori` (
  `id` int NOT NULL AUTO_INCREMENT,
  `kode_kategori` varchar(50) NOT NULL,
  `nama_kategori` varchar(255) NOT NULL,
  `keterangan` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kode_kategori_barang` (`kode_kategori`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `master_kategori`
--

LOCK TABLES `master_kategori` WRITE;
/*!40000 ALTER TABLE `master_kategori` DISABLE KEYS */;
INSERT INTO `master_kategori` VALUES (1,'KAT-001','Elektronik','Kategori elektronik','2025-12-11 11:35:14'),(2,'KAT-002','Sparepart','Sparepart kendaraan','2025-12-11 11:35:14');
/*!40000 ALTER TABLE `master_kategori` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stock_barang`
--

DROP TABLE IF EXISTS `stock_barang`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stock_barang` (
  `id` int NOT NULL AUTO_INCREMENT,
  `barang_id` int NOT NULL,
  `stock` int NOT NULL DEFAULT '0',
  `satuan` varchar(50) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `barang_id` (`barang_id`),
  CONSTRAINT `stock_barang_ibfk_1` FOREIGN KEY (`barang_id`) REFERENCES `master_barang` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=64 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stock_barang`
--

LOCK TABLES `stock_barang` WRITE;
/*!40000 ALTER TABLE `stock_barang` DISABLE KEYS */;
INSERT INTO `stock_barang` VALUES (1,1,40,'Unit','2025-12-11 11:36:41','2025-12-11 11:36:41'),(2,2,10,'Pcs','2025-12-11 11:36:41','2025-12-11 11:36:41'),(3,4,26,'Unit','2025-12-11 11:36:41','2025-12-11 11:36:41'),(4,5,46,'Unit','2025-12-11 11:36:41','2025-12-11 11:36:41'),(5,6,47,'Liter','2025-12-11 11:36:41','2025-12-11 11:36:41'),(6,7,44,'Roll','2025-12-11 11:36:41','2025-12-11 11:36:41'),(7,9,24,'Pcs','2025-12-11 11:36:41','2025-12-11 11:36:41'),(8,10,33,'Pcs','2025-12-11 11:36:41','2025-12-11 11:36:41'),(9,11,39,'Unit','2025-12-11 11:36:41','2025-12-11 11:36:41'),(10,12,39,'Unit','2025-12-11 11:36:41','2025-12-11 11:36:41'),(11,13,26,'Unit','2025-12-11 11:36:41','2025-12-11 11:36:41'),(12,14,7,'Unit','2025-12-11 11:36:41','2025-12-11 11:36:41'),(13,15,51,'Pcs','2025-12-11 11:36:41','2025-12-11 11:36:41'),(14,16,32,'Pcs','2025-12-11 11:36:41','2025-12-11 11:36:41'),(15,17,50,'Pcs','2025-12-11 11:36:41','2025-12-11 11:36:41'),(16,19,52,'Unit','2025-12-11 11:36:41','2025-12-11 11:36:41'),(17,20,5,'Unit','2025-12-11 11:36:41','2025-12-11 11:36:41'),(18,21,13,'Unit','2025-12-11 11:36:41','2025-12-11 11:36:41'),(19,22,46,'Unit','2025-12-11 11:36:41','2025-12-11 11:36:41'),(20,23,36,'Unit','2025-12-11 11:36:41','2025-12-11 11:36:41'),(21,24,36,'Unit','2025-12-11 11:36:41','2025-12-11 11:36:41'),(22,25,20,'Unit','2025-12-11 11:36:41','2025-12-11 11:36:41'),(23,26,35,'Unit','2025-12-11 11:36:41','2025-12-11 11:36:41'),(24,27,11,'Unit','2025-12-11 11:36:41','2025-12-11 11:36:41'),(25,29,48,'Pcs','2025-12-11 11:36:41','2025-12-11 11:36:41'),(26,30,49,'Unit','2025-12-11 11:36:41','2025-12-11 11:36:41'),(27,31,49,'Pcs','2025-12-11 11:36:41','2025-12-11 11:36:41'),(28,32,43,'Set','2025-12-11 11:36:41','2025-12-11 11:36:41'),(29,33,15,'Unit','2025-12-11 11:36:41','2025-12-11 11:36:41'),(30,34,39,'Pcs','2025-12-11 11:36:41','2025-12-11 11:36:41'),(31,35,48,'Pcs','2025-12-11 11:36:41','2025-12-11 11:36:41'),(32,36,15,'Pcs','2025-12-11 11:36:41','2025-12-11 11:36:41'),(33,38,30,'Pcs','2025-12-11 11:36:41','2025-12-11 11:36:41'),(34,39,50,'Unit','2025-12-11 11:36:41','2025-12-11 11:36:41'),(35,40,54,'Unit','2025-12-11 11:36:41','2025-12-11 11:36:41'),(36,41,14,'Unit','2025-12-11 11:36:41','2025-12-11 11:36:41'),(37,42,6,'Unit','2025-12-11 11:36:41','2025-12-11 11:36:41'),(38,43,34,'Unit','2025-12-11 11:36:41','2025-12-11 11:36:41'),(39,44,47,'Unit','2025-12-11 11:36:41','2025-12-11 11:36:41'),(40,45,27,'Unit','2025-12-11 11:36:41','2025-12-11 11:36:41'),(41,46,42,'Unit','2025-12-11 11:36:41','2025-12-11 11:36:41'),(42,47,23,'Unit','2025-12-11 11:36:41','2025-12-11 11:36:41'),(43,48,34,'Unit','2025-12-11 11:36:41','2025-12-11 11:36:41'),(44,49,46,'Unit','2025-12-11 11:36:41','2025-12-11 11:36:41');
/*!40000 ALTER TABLE `stock_barang` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-12-11 21:38:43
