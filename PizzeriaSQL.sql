CREATE DATABASE  IF NOT EXISTS `pizzeria` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `pizzeria`;
-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: pizzeria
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
-- Table structure for table `alembic_version`
--

DROP TABLE IF EXISTS `alembic_version`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `alembic_version` (
  `version_num` varchar(32) NOT NULL,
  PRIMARY KEY (`version_num`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `alembic_version`
--

LOCK TABLES `alembic_version` WRITE;
/*!40000 ALTER TABLE `alembic_version` DISABLE KEYS */;
/*!40000 ALTER TABLE `alembic_version` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cliente`
--

DROP TABLE IF EXISTS `cliente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cliente` (
  `id_cliente` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `email` varchar(100) NOT NULL,
  `activo` tinyint(1) DEFAULT '1',
  `fecha_registro` datetime DEFAULT CURRENT_TIMESTAMP,
  `password_hash` varchar(255) DEFAULT NULL,
  `direccion_predeterminada` text,
  `codigo_2fa` varchar(6) DEFAULT NULL,
  `expiracion_2fa` datetime DEFAULT NULL,
  `intentos_2fa` int DEFAULT NULL,
  `bloqueado_hasta` datetime DEFAULT NULL,
  PRIMARY KEY (`id_cliente`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `uq_cliente_email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cliente`
--

LOCK TABLES `cliente` WRITE;
/*!40000 ALTER TABLE `cliente` DISABLE KEYS */;
INSERT INTO `cliente` VALUES (1,'Carlos Daniel Chavez','4791102024','jclr20211040100178@gmail.com',1,'2026-04-14 15:09:36','scrypt:32768:8:1$O2BM0FVM4QmEKsy2$cc54e9a1bee155a880b33233674037c160ca8f0e157a95333cc399e5326d67a7d5f7f14c1a81a8ca3ab8c56177f663bba26f43d78a7a66efdeafdf2914fa1d41',NULL,NULL,NULL,0,NULL),(2,'Ana Martínez García','4775412389','ana.martinez@gmail.com',1,'2026-04-15 00:23:36',NULL,NULL,NULL,NULL,NULL,NULL),(3,'Roberto Sánchez López','4776321847','roberto.sanchez@hotmail.com',1,'2026-04-15 00:24:00',NULL,NULL,NULL,NULL,NULL,NULL),(4,'María Elena Flores','4777239456','mflores@gmail.com',1,'2026-04-15 00:24:23',NULL,NULL,NULL,NULL,NULL,NULL),(5,'Diego Ramírez Vega','4778146723','diego.ramirez@outlook.com',1,'2026-04-15 00:24:42',NULL,NULL,NULL,NULL,NULL,NULL),(6,'Sofía Gutiérrez Mora','4779053812','sofia.gutierrez@gmail.com',1,'2026-04-15 00:25:12',NULL,NULL,NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `cliente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `compra`
--

DROP TABLE IF EXISTS `compra`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `compra` (
  `id_compra` int NOT NULL AUTO_INCREMENT,
  `id_proveedor` int NOT NULL,
  `fecha` datetime DEFAULT CURRENT_TIMESTAMP,
  `estado` enum('PENDIENTE','CONFIRMADA','CANCELADA') DEFAULT 'PENDIENTE',
  `activo` tinyint(1) DEFAULT '1',
  `folio` varchar(20) NOT NULL,
  `costo_total` decimal(10,2) DEFAULT '0.00',
  PRIMARY KEY (`id_compra`),
  UNIQUE KEY `folio` (`folio`),
  KEY `id_proveedor` (`id_proveedor`),
  CONSTRAINT `compra_ibfk_1` FOREIGN KEY (`id_proveedor`) REFERENCES `proveedor` (`id_proveedor`)
) ENGINE=InnoDB AUTO_INCREMENT=53 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `compra`
--

LOCK TABLES `compra` WRITE;
/*!40000 ALTER TABLE `compra` DISABLE KEYS */;
INSERT INTO `compra` VALUES (1,1,'2026-04-14 19:54:20','CONFIRMADA',1,'CMP-BD7117D7',4080.00),(2,1,'2026-04-14 19:55:16','CONFIRMADA',1,'CMP-6E14FDE4',540.00),(3,1,'2026-04-14 19:56:01','CONFIRMADA',1,'CMP-72AB1AD5',1040.00),(4,2,'2026-04-14 19:57:22','CONFIRMADA',1,'CMP-73EF7732',736.00),(5,2,'2026-04-14 19:59:02','CONFIRMADA',1,'CMP-71763895',232.00),(6,2,'2026-04-14 19:59:32','CONFIRMADA',1,'CMP-3B8A149A',850.00),(7,3,'2026-04-14 20:00:11','CONFIRMADA',1,'CMP-EC3A4C65',2340.00),(8,3,'2026-04-14 20:01:02','CONFIRMADA',1,'CMP-A4137388',224.00),(9,4,'2026-04-14 20:01:41','CONFIRMADA',1,'CMP-69BC6251',1600.00),(10,4,'2026-04-14 20:02:34','CONFIRMADA',1,'CMP-09CD4E2E',760.00),(11,4,'2026-04-14 20:03:05','CONFIRMADA',1,'CMP-BA75F9A2',870.00),(12,5,'2026-04-14 20:03:46','CONFIRMADA',1,'CMP-C6FA0099',320.00),(13,5,'2026-04-14 20:04:20','CONFIRMADA',1,'CMP-5B63D151',270.00),(14,5,'2026-04-14 20:05:42','CONFIRMADA',1,'CMP-CD61AEA4',144.00),(15,5,'2026-04-14 20:06:09','CONFIRMADA',1,'CMP-550774F9',175.00),(16,6,'2026-04-14 20:06:45','CONFIRMADA',1,'CMP-E32610F1',448.00),(17,6,'2026-04-14 20:07:29','CONFIRMADA',1,'CMP-0C94FAA7',324.00),(18,7,'2026-04-15 01:04:50','CONFIRMADA',1,'CMP-B4614BCF',540.00),(19,7,'2026-04-15 21:17:49','CONFIRMADA',1,'CMP-D7C1FED4',450.00),(20,7,'2026-04-15 21:30:24','CONFIRMADA',1,'CMP-09310E22',20.00),(21,7,'2026-04-15 21:32:23','CONFIRMADA',1,'CMP-046FE3FA',16.00),(22,7,'2026-04-15 21:33:09','CONFIRMADA',1,'CMP-2EA86E42',16.00),(23,7,'2026-04-15 21:33:39','CONFIRMADA',1,'CMP-DF8C960A',16.00),(24,7,'2026-04-15 21:54:15','CONFIRMADA',1,'CMP-CD14BE05',16.00),(27,7,'2026-04-15 22:06:08','CONFIRMADA',1,'CMP-DF7D6B51',16.00),(28,7,'2026-04-15 22:06:37','CONFIRMADA',1,'CMP-6206C9B7',17.00),(29,8,'2026-04-16 15:30:41','CONFIRMADA',1,'CMP-436EF892',288.00),(30,8,'2026-04-16 15:31:13','CONFIRMADA',1,'CMP-CDDEFA35',260.00),(31,8,'2026-04-16 15:31:44','CONFIRMADA',1,'CMP-3C64E02D',288.00),(32,7,'2026-04-16 15:51:18','CONFIRMADA',1,'CMP-387F0290',340.00),(33,8,'2026-04-16 15:57:41','CONFIRMADA',1,'CMP-71387392',203.25),(34,6,'2026-04-16 15:59:16','CONFIRMADA',1,'CMP-B44E738B',112.00),(35,3,'2026-04-16 16:28:03','CONFIRMADA',1,'CMP-EE8221BA',1300.00),(36,6,'2026-04-16 16:31:23','CONFIRMADA',1,'CMP-5A0C9AA4',1320.00),(37,5,'2026-04-16 16:44:26','CONFIRMADA',1,'CMP-E8140527',400.00),(38,7,'2026-04-16 17:06:05','CONFIRMADA',1,'CMP-6AA8891C',320.00),(39,7,'2026-04-16 17:07:22','CONFIRMADA',1,'CMP-AA3D14BA',340.00),(40,7,'2026-04-16 17:10:11','CONFIRMADA',1,'CMP-676F7A0E',179.90),(41,7,'2026-04-16 17:10:39','CONFIRMADA',1,'CMP-A463B8FA',180.00),(42,7,'2026-04-16 17:11:10','CONFIRMADA',1,'CMP-9E906E53',180.00),(43,7,'2026-04-16 17:11:26','CONFIRMADA',1,'CMP-610AAB38',180.00),(44,7,'2026-04-16 17:11:48','CONFIRMADA',1,'CMP-93C25888',180.00),(45,7,'2026-04-16 17:12:05','CONFIRMADA',1,'CMP-EFCC708A',180.00),(46,8,'2026-04-16 19:52:43','CONFIRMADA',1,'CMP-A5AE1BFE',300.00),(47,7,'2026-04-16 19:53:08','CONFIRMADA',1,'CMP-3E809D5E',190.00),(48,7,'2026-04-16 19:53:33','CONFIRMADA',1,'CMP-91E9015A',190.00),(49,7,'2026-04-16 19:55:12','CONFIRMADA',1,'CMP-03E1B767',190.00),(50,7,'2026-04-16 19:55:41','CONFIRMADA',1,'CMP-42C070D1',170.00),(51,7,'2026-04-16 19:56:08','CONFIRMADA',1,'CMP-361C2F27',170.00),(52,7,'2026-04-16 19:56:30','CONFIRMADA',1,'CMP-1F7EDEA5',200.00);
/*!40000 ALTER TABLE `compra` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `tr_compra_confirmada` AFTER UPDATE ON `compra` FOR EACH ROW BEGIN
    IF NEW.estado = 'CONFIRMADA' AND OLD.estado <> 'CONFIRMADA' THEN
        UPDATE materia_prima mp
        JOIN detalle_compra dc ON mp.id_materia = dc.id_materia
        SET mp.stock_actual = mp.stock_actual
                            + (dc.cantidad * dc.equivalencia_unidad_base)
        WHERE dc.id_compra = NEW.id_compra;
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `corte_caja`
--

DROP TABLE IF EXISTS `corte_caja`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `corte_caja` (
  `id_corte` int NOT NULL AUTO_INCREMENT,
  `fecha` date NOT NULL,
  `total_ingresos` decimal(10,2) DEFAULT NULL,
  `total_salidas` decimal(10,2) DEFAULT NULL,
  `utilidad` decimal(10,2) DEFAULT NULL,
  `id_usuario` int DEFAULT NULL,
  `costos_produccion` decimal(10,2) DEFAULT '0.00',
  `num_pedidos` int DEFAULT '0',
  PRIMARY KEY (`id_corte`),
  UNIQUE KEY `fecha` (`fecha`),
  UNIQUE KEY `uq_corte_caja_fecha` (`fecha`),
  KEY `id_usuario` (`id_usuario`),
  CONSTRAINT `corte_caja_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `corte_caja`
--

LOCK TABLES `corte_caja` WRITE;
/*!40000 ALTER TABLE `corte_caja` DISABLE KEYS */;
INSERT INTO `corte_caja` VALUES (1,'2026-04-14',0.00,0.00,0.00,1,0.00,0),(2,'2026-04-15',773.72,0.00,-1102.03,1,1875.75,7),(9,'2026-04-16',0.00,0.00,0.00,1,0.00,0);
/*!40000 ALTER TABLE `corte_caja` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detalle_compra`
--

DROP TABLE IF EXISTS `detalle_compra`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detalle_compra` (
  `id_detalle_compra` int NOT NULL AUTO_INCREMENT,
  `id_compra` int NOT NULL,
  `id_materia` int NOT NULL,
  `cantidad` float NOT NULL,
  `unidad_compra` varchar(20) NOT NULL,
  `costo_unitario` decimal(10,2) NOT NULL,
  `equivalencia_unidad_base` float NOT NULL DEFAULT '1',
  PRIMARY KEY (`id_detalle_compra`),
  KEY `id_compra` (`id_compra`),
  KEY `id_materia` (`id_materia`),
  CONSTRAINT `detalle_compra_ibfk_1` FOREIGN KEY (`id_compra`) REFERENCES `compra` (`id_compra`),
  CONSTRAINT `detalle_compra_ibfk_2` FOREIGN KEY (`id_materia`) REFERENCES `materia_prima` (`id_materia`)
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalle_compra`
--

LOCK TABLES `detalle_compra` WRITE;
/*!40000 ALTER TABLE `detalle_compra` DISABLE KEYS */;
INSERT INTO `detalle_compra` VALUES (1,1,1,6,'costal',680.00,50),(2,2,3,3,'costal',180.00,25),(3,3,5,2,'costal',520.00,25),(4,4,2,8,'bolsa',92.00,0.5),(5,5,7,4,'bolsa',58.00,1),(6,6,4,10,'botella',85.00,1),(7,7,8,18,'bloque',130.00,1),(8,8,17,8,'garrafón',28.00,20),(9,9,9,10,'paquete',160.00,1),(10,10,10,8,'paquete',95.00,1),(11,11,16,6,'paquete',145.00,1),(12,12,11,10,'charola',32.00,0.5),(13,13,12,6,'kg',45.00,1),(14,14,14,8,'kg',18.00,1),(15,15,15,5,'kg',35.00,1),(16,16,13,14,'lata',32.00,0.8),(17,17,6,12,'lata',27.00,0.8),(18,18,18,30,'pieza',18.00,1),(19,19,19,25,'pieza',18.00,1),(20,20,19,1,'pieza',20.00,1),(21,21,18,1,'pieza',16.00,1),(22,22,18,1,'pieza',16.00,1),(23,23,19,1,'pieza',16.00,1),(24,24,19,1,'pieza',16.00,1),(25,27,18,1,'pieza',16.00,1),(26,28,18,1,'pieza',17.00,1),(27,29,20,6,'bolsa',48.00,1),(28,30,21,4,'bolsa',65.00,1),(29,31,22,4,'bolsa',72.00,1),(30,32,23,20,'pieza',17.00,1),(31,33,24,3,'bolsa',67.75,0.97),(32,34,25,4,'botella',28.00,1),(33,35,8,10,'bolsa',130.00,1),(34,36,6,10,'lata',132.00,1),(35,37,11,10,'kg',40.00,1),(36,38,26,20,'pieza',16.00,1),(37,39,27,20,'pieza',17.00,1),(38,40,28,10,'pieza',17.99,1),(39,41,29,10,'pieza',18.00,1),(40,42,30,10,'pieza',18.00,1),(41,43,31,10,'pieza',18.00,1),(42,44,32,10,'pieza',18.00,1),(43,45,33,10,'pieza',18.00,1),(44,46,22,10,'kg',30.00,1),(45,47,28,10,'pieza',19.00,1),(46,48,29,10,'pieza',19.00,1),(47,49,30,10,'pieza',19.00,1),(48,50,31,10,'pieza',17.00,1),(49,51,32,10,'pieza',17.00,1),(50,52,33,10,'pieza',20.00,1);
/*!40000 ALTER TABLE `detalle_compra` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detalle_pedido`
--

DROP TABLE IF EXISTS `detalle_pedido`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detalle_pedido` (
  `id_detalle` int NOT NULL AUTO_INCREMENT,
  `id_pedido` int NOT NULL,
  `id_producto` int NOT NULL,
  `cantidad` int NOT NULL,
  `precio_unitario` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id_detalle`),
  KEY `idx_detalle_pedido_pedido` (`id_pedido`),
  KEY `idx_detalle_pedido_producto` (`id_producto`),
  CONSTRAINT `detalle_pedido_ibfk_1` FOREIGN KEY (`id_pedido`) REFERENCES `pedido` (`id_pedido`),
  CONSTRAINT `detalle_pedido_ibfk_2` FOREIGN KEY (`id_producto`) REFERENCES `producto` (`id_producto`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalle_pedido`
--

LOCK TABLES `detalle_pedido` WRITE;
/*!40000 ALTER TABLE `detalle_pedido` DISABLE KEYS */;
INSERT INTO `detalle_pedido` VALUES (1,1,8,1,175.00),(2,2,8,1,175.00),(3,3,7,1,155.00),(4,4,11,2,28.00),(5,5,11,2,28.00),(6,6,11,1,28.00),(7,7,7,1,155.00),(8,8,12,2,25.00),(9,9,11,2,28.00),(10,10,11,1,28.00),(11,28,13,1,23.00);
/*!40000 ALTER TABLE `detalle_pedido` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detalle_pedido_online`
--

DROP TABLE IF EXISTS `detalle_pedido_online`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detalle_pedido_online` (
  `id_detalle` int NOT NULL AUTO_INCREMENT,
  `id_pedido_online` int NOT NULL,
  `id_item_menu` int NOT NULL,
  `cantidad` int NOT NULL,
  `precio_unitario` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id_detalle`),
  KEY `id_pedido_online` (`id_pedido_online`),
  CONSTRAINT `detalle_pedido_online_ibfk_1` FOREIGN KEY (`id_pedido_online`) REFERENCES `pedido_online` (`id_pedido_online`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalle_pedido_online`
--

LOCK TABLES `detalle_pedido_online` WRITE;
/*!40000 ALTER TABLE `detalle_pedido_online` DISABLE KEYS */;
INSERT INTO `detalle_pedido_online` VALUES (1,1,18,1,20.00),(2,5,18,5,20.00),(3,6,18,1,30.00),(4,7,18,2,30.00),(5,8,19,2,25.00),(6,9,19,1,25.00),(7,10,11,2,155.00),(8,11,18,2,28.00),(9,12,18,2,28.00);
/*!40000 ALTER TABLE `detalle_pedido_online` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detalle_receta`
--

DROP TABLE IF EXISTS `detalle_receta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detalle_receta` (
  `id_detalle_receta` int NOT NULL AUTO_INCREMENT,
  `id_receta` int NOT NULL,
  `id_materia` int NOT NULL,
  `cantidad` decimal(10,3) NOT NULL,
  PRIMARY KEY (`id_detalle_receta`),
  KEY `id_receta` (`id_receta`),
  KEY `id_materia` (`id_materia`),
  CONSTRAINT `detalle_receta_ibfk_1` FOREIGN KEY (`id_receta`) REFERENCES `receta` (`id_receta`),
  CONSTRAINT `detalle_receta_ibfk_2` FOREIGN KEY (`id_materia`) REFERENCES `materia_prima` (`id_materia`)
) ENGINE=InnoDB AUTO_INCREMENT=131 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalle_receta`
--

LOCK TABLES `detalle_receta` WRITE;
/*!40000 ALTER TABLE `detalle_receta` DISABLE KEYS */;
INSERT INTO `detalle_receta` VALUES (1,1,1,0.250),(3,1,2,0.004),(4,1,3,0.005),(5,1,5,0.005),(6,1,6,0.120),(7,1,7,0.002),(8,1,8,0.200),(9,1,9,0.120),(11,1,4,0.015),(12,1,17,0.160),(13,2,1,0.250),(14,2,17,0.160),(15,2,2,0.004),(16,2,3,0.005),(17,2,4,0.015),(18,2,5,0.005),(19,2,6,0.120),(20,2,7,0.002),(21,2,8,0.200),(22,2,10,0.100),(23,2,13,0.080),(24,3,1,0.250),(25,3,17,0.160),(26,3,2,0.004),(27,3,3,0.005),(28,3,4,0.015),(29,3,5,0.005),(30,3,6,0.120),(31,3,7,0.002),(32,3,8,0.200),(33,3,15,0.040),(34,3,14,0.050),(35,3,9,0.080),(36,4,1,0.250),(37,4,17,0.160),(38,4,2,0.004),(39,4,3,0.005),(40,4,4,0.015),(41,4,5,0.005),(42,4,6,0.120),(43,4,7,0.002),(44,4,8,0.200),(45,4,11,0.080),(46,4,12,0.060),(47,4,14,0.050),(48,4,15,0.030),(49,5,1,0.250),(50,5,17,0.160),(51,5,2,0.004),(52,5,3,0.005),(53,5,4,0.015),(54,5,5,0.005),(55,5,6,0.120),(56,5,7,0.002),(57,5,8,0.200),(58,5,10,0.100),(59,5,11,0.080),(60,6,1,0.250),(61,6,17,0.160),(62,6,2,0.004),(63,6,3,0.005),(64,6,4,0.015),(65,6,5,0.005),(66,6,6,0.120),(67,6,7,0.002),(68,6,8,0.200),(69,6,16,0.100),(70,6,14,0.050),(71,7,1,0.250),(72,7,17,0.160),(73,7,2,0.004),(74,7,3,0.005),(75,7,4,0.015),(76,7,5,0.005),(77,7,6,0.120),(78,7,7,0.003),(79,7,8,0.300),(80,8,1,0.250),(81,8,17,0.160),(82,8,2,0.004),(83,8,3,0.005),(84,8,4,0.015),(85,8,5,0.005),(86,8,6,0.120),(87,8,7,0.002),(88,8,8,0.200),(89,8,9,0.070),(90,8,10,0.070),(91,8,11,0.060),(92,8,12,0.050),(93,8,14,0.040),(94,9,1,0.250),(95,9,17,0.160),(96,9,2,0.004),(97,9,3,0.005),(98,9,4,0.015),(99,9,5,0.005),(100,9,6,0.120),(101,9,7,0.002),(102,9,8,0.200),(103,9,16,0.100),(104,9,15,0.050),(105,10,1,0.250),(106,10,17,0.160),(107,10,2,0.004),(108,10,3,0.005),(111,10,4,0.015),(112,10,5,0.005),(113,10,6,0.120),(114,10,7,0.002),(115,10,8,0.200),(116,10,12,0.080),(117,10,11,0.080),(118,11,20,0.200),(119,11,3,0.003),(120,12,21,0.200),(121,11,25,0.035),(122,12,25,0.030),(123,13,22,0.200),(124,13,25,0.030),(126,14,24,0.180),(127,14,25,0.025),(128,15,11,0.200),(129,15,14,0.200),(130,15,1,0.200);
/*!40000 ALTER TABLE `detalle_receta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `materia_prima`
--

DROP TABLE IF EXISTS `materia_prima`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `materia_prima` (
  `id_materia` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `unidad_base` varchar(20) NOT NULL,
  `porcentaje_merma` float DEFAULT '0',
  `stock_actual` float DEFAULT '0',
  `stock_minimo` float NOT NULL DEFAULT '0',
  `costo_unitario` decimal(10,2) DEFAULT NULL,
  `activo` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id_materia`),
  UNIQUE KEY `nombre` (`nombre`),
  KEY `idx_materia_nombre` (`nombre`),
  KEY `idx_materia_stock` (`stock_actual`,`stock_minimo`)
) ENGINE=InnoDB AUTO_INCREMENT=34 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `materia_prima`
--

LOCK TABLES `materia_prima` WRITE;
/*!40000 ALTER TABLE `materia_prima` DISABLE KEYS */;
INSERT INTO `materia_prima` VALUES (1,'Harina de trigo','kg',2,270.675,25,14.00,1),(2,'Levadura seca','kg',0,3.572,0.5,180.00,1),(3,'Sal','kg',0,74.435,2,8.00,1),(4,'Aceite de oliva','lt',1,8.37895,2,85.00,1),(5,'Azúcar','kg',0,49.465,1,22.00,1),(6,'Salsa de tomate','kg',3,6.3748,5,132.00,1),(7,'Orégano','kg',0,3.785,0.2,120.00,1),(8,'Queso mozzarella','kg',4,5.64,5,130.00,1),(9,'Pepperoni','kg',2,7.1746,3,160.00,1),(10,'Jamón','kg',3,3.0869,3,95.00,1),(11,'Champiñones','kg',8,9.5352,2,40.00,1),(12,'Pimiento morrón','kg',10,3.855,1,45.00,1),(13,'Piña en almíbar','kg',2,8.752,2,38.00,1),(14,'Cebolla','kg',8,4.0148,2,18.00,1),(15,'Chile jalapeño','kg',5,3.74,1,35.00,1),(16,'Tocino','kg',3,4.455,2,145.00,1),(17,'Agua','lt',0,142.88,10,0.50,1),(18,'Coca-cola 600ml','pieza',0,18,12,17.00,1),(19,'Pepsi','pieza',0,23,12,16.00,1),(20,'Papa precocida congelada','kg',0,4,3,48.00,1),(21,'Aros de cebolla empanizados','kg',2,4,2,65.00,1),(22,'Dedos de queso empanizados','kg',2,11.96,2,30.00,1),(23,'Fanta','pieza',0,20,10,17.00,1),(24,'Jalapeños empanizados','kg',2,1.074,1,67.75,1),(25,'Aceite vegetal','lt',1,3.091,3,28.00,1),(26,'Agua 600 ml','pieza',0,20,8,16.00,1),(27,'Coca-cola zero 600ml','pieza',0,20,10,17.00,1),(28,'Fuze tea 600 ml','pieza',0,20,10,19.00,1),(29,'Jugo del valle','pieza',0,20,10,19.00,1),(30,'Sidral Mundet','pieza',0,20,10,19.00,1),(31,'Sprite 600 ml','pieza',0,20,10,17.00,1),(32,'Sprite zero 600 ml','pieza',0,20,10,17.00,1),(33,'Topo chico 600 ml','pieza',0,20,10,20.00,1);
/*!40000 ALTER TABLE `materia_prima` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menu_online`
--

DROP TABLE IF EXISTS `menu_online`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `menu_online` (
  `id_item` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `descripcion` text,
  `categoria` varchar(50) DEFAULT NULL,
  `precio_online` decimal(10,2) NOT NULL,
  `imagen_url` varchar(255) DEFAULT NULL,
  `visible_online` tinyint(1) DEFAULT '1',
  `activo` tinyint(1) DEFAULT '1',
  `id_producto` int DEFAULT NULL,
  `fecha_creacion` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_item`),
  KEY `id_producto` (`id_producto`),
  CONSTRAINT `menu_online_ibfk_1` FOREIGN KEY (`id_producto`) REFERENCES `producto` (`id_producto`)
) ENGINE=InnoDB AUTO_INCREMENT=34 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu_online`
--

LOCK TABLES `menu_online` WRITE;
/*!40000 ALTER TABLE `menu_online` DISABLE KEYS */;
INSERT INTO `menu_online` VALUES (1,'Pizza BBQ Tocino','Pizza con tocino crujiente, cebolla y toque de orégano','Pizzas',165.00,NULL,1,0,6,'2026-04-15 00:28:30'),(2,'Pizza Cuatro Quesos','Generosa cantidad de queso mozzarella con orégano','Pizzas',155.00,NULL,1,0,7,'2026-04-15 00:28:36'),(3,'Pizza Especial de la Casa','La más completa: pepperoni, jamón, champiñones, pimiento y cebolla','Pizzas',175.00,NULL,1,0,8,'2026-04-15 00:28:40'),(4,'Pizza Pepperoni','Pizza clásica con abundante pepperoni y queso mozzarella','Pizzas',155.00,NULL,1,0,1,'2026-04-15 00:39:26'),(5,'Pizza Hawaiana','Pizza con jamón y piña en almíbar, equilibrio perfecto entre dulce y salado','Pizzas',150.00,NULL,1,0,2,'2026-04-15 00:40:12'),(6,'Pizza Morrón y Champiñones','Pizza ligera con pimiento morrón colorido y champiñones frescos','Pizzas',148.00,NULL,1,0,10,'2026-04-15 00:40:34'),(7,'Pizza Tocino y Jalapeño','Combinación picante de tocino crujiente con jalapeños frescos','Pizzas',160.00,NULL,1,0,9,'2026-04-15 00:41:06'),(8,'Pizza Morrón y Champiñones','Pizza ligera con pimiento morrón colorido y champiñones frescos','Pizzas',148.00,'uploads/menu/3ac66e0d4b1141489b2a2b4218f9ccac.png',1,1,10,'2026-04-15 00:41:30'),(9,'Pizza Tocino y Jalapeño','Combinación picante de tocino crujiente con jalapeños frescos','Pizzas',160.00,'uploads/menu/3d66c39b8e7646f5b0d434e69d245d44.png',1,1,9,'2026-04-15 00:41:43'),(10,'Pizza Especial de la Casa','La más completa: pepperoni, jamón, champiñones, pimiento y cebolla','Pizzas',175.00,'uploads/menu/96864d9051b047eaaad196c31f47ad60.png',1,1,8,'2026-04-15 00:41:53'),(11,'Pizza Cuatro Quesos','Generosa cantidad de queso mozzarella con orégano','Pizzas',155.00,'uploads/menu/854e9704072a461c9c5e2a27210795ab.png',1,1,7,'2026-04-15 00:42:15'),(12,'Pizza BBQ Tocino','Pizza con tocino crujiente, cebolla y toque de orégano','Pizzas',165.00,'uploads/menu/58b97b9d213d47c0934591f74cc477d2.png',1,1,6,'2026-04-15 00:42:22'),(13,'Pizza Jamón y Champiñones','Combinación clásica de jamón y champiñones frescos','Pizzas',150.00,'uploads/menu/4a3e215468a942cc9862b84921e3fb45.png',1,1,5,'2026-04-15 00:42:32'),(14,'Pizza Vegetal','Pizza con champiñones, pimiento morrón, cebolla y jalapeño','Pizzas',145.00,'uploads/menu/359189ed1d334bf080cd25805b7faaf4.png',1,1,4,'2026-04-15 00:42:43'),(15,'Pizza Mexicana','Pizza con chorizo, jalapeño, cebolla y queso mozzarella','Pizzas',160.00,'uploads/menu/f1b6e58ab09c4284a086d3b44f8cc5aa.png',1,1,3,'2026-04-15 00:42:53'),(16,'Pizza Hawaiana','Pizza con jamón y piña en almíbar, equilibrio perfecto entre dulce y salado','Pizzas',150.00,'uploads/menu/345c4e43e8b94613ba343561cf5b7e3d.png',1,1,2,'2026-04-15 00:43:01'),(17,'Pizza Pepperoni','Pizza clásica con abundante pepperoni y queso mozzarella','Pizzas',155.00,'uploads/menu/b1a790e648c74da0b85fe3b39be946f5.png',1,1,1,'2026-04-15 00:43:08'),(18,'Coca-cola 600ml','Bebida gaseosa sabor cola, contiene azúcar y cafeína embotellada en un embace de 600 ml','Bebidas',28.00,'uploads/menu/e52d80e0c7884487b8e72dd394d70487.png',1,1,11,'2026-04-15 00:45:57'),(19,'Pepsi','Bebida gaseosa sabor cola con cafeína, dulce y efervescente.','Bebidas',25.00,'uploads/menu/a1365e66fe664e59b2ae25b3d1040c9d.png',1,1,12,'2026-04-15 18:09:23'),(20,'Fanta','Rica y deliciosa bebida','Bebidas',23.00,'uploads/menu/0222bea9461f4131823c949a0f92bffc.png',1,1,13,'2026-04-16 13:44:03'),(21,'Aros de Cebolla','Aros de cebolla empanizados y crujientes','Extras',50.00,'uploads/menu/56e931ffff3d413c905f3ca947c25c83.jpeg',1,1,15,'2026-04-16 16:07:12'),(22,'Dedos de queso','Dedos de queso empanizados dorados por fuera, fundidos por dentro','Extras',55.00,'uploads/menu/2a792b75ae0f41a0923b0805255f3256.jpeg',1,1,16,'2026-04-16 16:07:54'),(23,'Jalapeños Empanizados','Jalapeños empanizados crujientes con toque picante','Extras',48.00,'uploads/menu/3ff30d3d7af54a8eb35c836745fa4d92.jpeg',1,1,17,'2026-04-16 16:08:10'),(24,'Papas Fritas',' Papas precocidas crujientes con sal','Extras',45.00,'uploads/menu/8657de951d93459998ea557dce346794.jpeg',1,1,14,'2026-04-16 16:08:20'),(25,'Sprite 600 ml','Refresco transparente con sabor lima-limón, sin cafeína, muy refrescante.','Bebidas',28.00,'uploads/menu/b90dd60cb49646509a2083bfd61ec535.png',1,1,18,'2026-04-16 16:51:49'),(26,'Fuze tea 600 ml','Bebida a base de té negro con toque de limos','Bebidas',28.00,'uploads/menu/14cebb7399f746aabcf7bb63054aa8b1.png',1,1,19,'2026-04-16 16:52:43'),(27,'Sprite zero 600 ml','Bebida sabor lima-limos sin azucar','Bebidas',28.00,'uploads/menu/14f5550041f1472a936d2144aa264e5f.png',1,1,20,'2026-04-16 16:53:37'),(28,'Topo chico 600 ml','Agua carbonatada ','Bebidas',28.00,'uploads/menu/83cc23d7afb34d9f9bc6283a19b2515e.png',1,1,21,'2026-04-16 16:54:24'),(29,'Jugo del valle','Jugo sabor naranja','Bebidas',27.99,'uploads/menu/bfe34ca1a80f4a8caf01fe24879f7481.png',1,1,22,'2026-04-16 16:54:54'),(30,'Coca-cola zero 600ml','Refresco sabor cola sin azucar','Bebidas',27.98,'uploads/menu/b84efb2474744b27aeaf810d29e965cc.png',1,1,23,'2026-04-16 16:55:56'),(31,'Agua 600 ml','Agua natural embotellada en un embace de 600 ml','Bebidas',28.00,'uploads/menu/8e185154abdf45adb1dd5df8dd7b9c85.png',1,1,24,'2026-04-16 16:56:39'),(32,'Sidral Mundet','Refresco sabor manzana ','Bebidas',27.99,'uploads/menu/287ae1abf6e24b859ddd326438fbd23a.png',1,1,25,'2026-04-16 16:57:47'),(33,'Pizza de calamares','Deliciosa pizza de calamares','Pizzas',180.00,'uploads/menu/aa7b0a8587cb45d5bf383ebb31e9ad97.png',1,1,26,'2026-04-16 17:32:50');
/*!40000 ALTER TABLE `menu_online` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menu_online_historial_precio`
--

DROP TABLE IF EXISTS `menu_online_historial_precio`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `menu_online_historial_precio` (
  `id_historial` int NOT NULL AUTO_INCREMENT,
  `id_item` int NOT NULL,
  `precio_anterior` decimal(10,2) DEFAULT NULL,
  `precio_nuevo` decimal(10,2) NOT NULL,
  `id_usuario` int DEFAULT NULL,
  `fecha` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_historial`),
  KEY `id_item` (`id_item`),
  KEY `id_usuario` (`id_usuario`),
  CONSTRAINT `menu_online_historial_precio_ibfk_1` FOREIGN KEY (`id_item`) REFERENCES `menu_online` (`id_item`),
  CONSTRAINT `menu_online_historial_precio_ibfk_2` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu_online_historial_precio`
--

LOCK TABLES `menu_online_historial_precio` WRITE;
/*!40000 ALTER TABLE `menu_online_historial_precio` DISABLE KEYS */;
INSERT INTO `menu_online_historial_precio` VALUES (1,18,20.00,30.00,1,'2026-04-15 14:28:29'),(2,19,20.00,25.00,1,'2026-04-15 21:30:55'),(3,18,30.00,28.00,1,'2026-04-15 21:46:13'),(4,19,25.00,25.00,1,'2026-04-15 21:47:00');
/*!40000 ALTER TABLE `menu_online_historial_precio` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `movimiento_inventario`
--

DROP TABLE IF EXISTS `movimiento_inventario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `movimiento_inventario` (
  `id` int NOT NULL AUTO_INCREMENT,
  `id_producto` int NOT NULL,
  `tipo` varchar(10) NOT NULL,
  `cantidad` int NOT NULL,
  `motivo` varchar(200) DEFAULT NULL,
  `fecha` datetime DEFAULT CURRENT_TIMESTAMP,
  `id_usuario` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `id_producto` (`id_producto`),
  KEY `id_usuario` (`id_usuario`),
  CONSTRAINT `movimiento_inventario_ibfk_1` FOREIGN KEY (`id_producto`) REFERENCES `producto` (`id_producto`),
  CONSTRAINT `movimiento_inventario_ibfk_2` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `movimiento_inventario`
--

LOCK TABLES `movimiento_inventario` WRITE;
/*!40000 ALTER TABLE `movimiento_inventario` DISABLE KEYS */;
/*!40000 ALTER TABLE `movimiento_inventario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orden_produccion`
--

DROP TABLE IF EXISTS `orden_produccion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orden_produccion` (
  `id_orden` int NOT NULL AUTO_INCREMENT,
  `id_producto` int DEFAULT NULL,
  `cantidad` int NOT NULL,
  `estado` enum('PENDIENTE','EN_PROCESO','COMPLETADA','CANCELADA') DEFAULT 'PENDIENTE',
  `fecha_creacion` datetime DEFAULT CURRENT_TIMESTAMP,
  `activo` tinyint(1) DEFAULT '1',
  `folio` varchar(20) NOT NULL,
  `id_receta` int NOT NULL,
  `id_usuario` int DEFAULT NULL,
  PRIMARY KEY (`id_orden`),
  UNIQUE KEY `folio` (`folio`),
  KEY `id_receta` (`id_receta`),
  KEY `id_usuario` (`id_usuario`),
  KEY `idx_orden_estado` (`estado`),
  KEY `idx_orden_producto` (`id_producto`),
  CONSTRAINT `orden_produccion_ibfk_1` FOREIGN KEY (`id_producto`) REFERENCES `producto` (`id_producto`),
  CONSTRAINT `orden_produccion_ibfk_2` FOREIGN KEY (`id_receta`) REFERENCES `receta` (`id_receta`),
  CONSTRAINT `orden_produccion_ibfk_3` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orden_produccion`
--

LOCK TABLES `orden_produccion` WRITE;
/*!40000 ALTER TABLE `orden_produccion` DISABLE KEYS */;
INSERT INTO `orden_produccion` VALUES (1,6,5,'COMPLETADA','2026-04-15 14:36:52',1,'OP-0001',6,2),(2,7,10,'CANCELADA','2026-04-15 18:02:36',1,'OP-0002',7,2),(3,2,30,'COMPLETADA','2026-04-15 18:04:21',1,'OP-0003',2,2),(4,8,1,'COMPLETADA','2026-04-15 18:06:50',1,'OP-AUTO-0004',8,1),(5,8,1,'COMPLETADA','2026-04-15 18:08:29',1,'OP-AUTO-0005',8,1),(6,7,1,'COMPLETADA','2026-04-15 21:00:00',1,'OP-AUTO-0006',7,1),(7,7,1,'CANCELADA','2026-04-15 22:21:30',1,'OP-AUTO-0007',7,1),(8,6,30,'CANCELADA','2026-04-16 02:28:57',1,'OP-0008',6,2),(9,7,10,'COMPLETADA','2026-04-16 16:16:21',1,'OP-0009',7,2),(10,15,10,'COMPLETADA','2026-04-16 16:17:50',1,'OP-0010',12,2),(11,8,10,'CANCELADA','2026-04-16 16:18:49',1,'OP-0011',8,2),(12,8,10,'COMPLETADA','2026-04-16 16:20:07',1,'OP-0012',8,2),(13,1,10,'COMPLETADA','2026-04-16 16:21:08',1,'OP-0013',1,2),(14,10,10,'COMPLETADA','2026-04-16 16:21:22',1,'OP-0014',10,2),(15,3,10,'COMPLETADA','2026-04-16 16:21:33',1,'OP-0015',3,2),(16,5,10,'COMPLETADA','2026-04-16 16:32:52',1,'OP-0016',5,2),(17,9,10,'COMPLETADA','2026-04-16 16:34:01',1,'OP-0017',9,2),(18,4,10,'COMPLETADA','2026-04-16 16:34:32',1,'OP-0018',4,2),(19,16,10,'COMPLETADA','2026-04-16 16:45:27',1,'OP-0019',13,2),(20,17,10,'COMPLETADA','2026-04-16 16:46:34',1,'OP-0020',14,2),(21,14,10,'COMPLETADA','2026-04-16 16:47:14',1,'OP-0021',11,2),(22,7,2,'CANCELADA','2026-04-16 17:24:36',1,'ONL-10-7',7,1),(23,26,10,'COMPLETADA','2026-04-16 17:30:37',1,'OP-0023',15,2);
/*!40000 ALTER TABLE `orden_produccion` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `tr_alta_producto_terminado` AFTER UPDATE ON `orden_produccion` FOR EACH ROW BEGIN
    IF NEW.estado = 'COMPLETADA' AND OLD.estado <> 'COMPLETADA' THEN
        UPDATE producto p
        JOIN receta r ON p.id_producto = r.id_producto
        SET p.stock_actual = p.stock_actual + NEW.cantidad
        WHERE r.id_receta = IFNULL(
            NEW.id_receta,
            (SELECT id_receta FROM receta WHERE id_producto = NEW.id_producto LIMIT 1)
        );
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `tr_descuento_materia_produccion` AFTER UPDATE ON `orden_produccion` FOR EACH ROW BEGIN
    DECLARE v_id_receta    INT DEFAULT NULL;
    DECLARE v_insuficiente VARCHAR(100) DEFAULT NULL;

    IF NEW.estado = 'EN_PROCESO' AND OLD.estado <> 'EN_PROCESO' THEN

        SET v_id_receta = IFNULL(
            NEW.id_receta,
            (SELECT id_receta FROM receta WHERE id_producto = NEW.id_producto LIMIT 1)
        );

        SELECT mp.nombre INTO v_insuficiente
        FROM materia_prima mp
        JOIN detalle_receta dr ON mp.id_materia = dr.id_materia
        WHERE dr.id_receta = v_id_receta
          AND (mp.stock_actual - (dr.cantidad * NEW.cantidad * (1 + mp.porcentaje_merma / 100))) < 0
        LIMIT 1;

        IF v_insuficiente IS NOT NULL THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'MATERIA_INSUFICIENTE';
        END IF;

        UPDATE materia_prima mp
        JOIN detalle_receta dr ON mp.id_materia = dr.id_materia
        SET mp.stock_actual = mp.stock_actual - (dr.cantidad * NEW.cantidad * (1 + mp.porcentaje_merma / 100))
        WHERE dr.id_receta = v_id_receta;

    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `pedido`
--

DROP TABLE IF EXISTS `pedido`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedido` (
  `id_pedido` int NOT NULL AUTO_INCREMENT,
  `id_cliente` int DEFAULT NULL,
  `id_usuario` int DEFAULT NULL,
  `estado` enum('CARRITO','CONFIRMADO','EN_PREPARACION','ENTREGADO','CANCELADO') DEFAULT 'CARRITO',
  `subtotal` decimal(10,2) DEFAULT '0.00',
  `impuestos` decimal(10,2) DEFAULT '0.00',
  `total` decimal(10,2) DEFAULT '0.00',
  `fecha` datetime DEFAULT CURRENT_TIMESTAMP,
  `activo` tinyint(1) DEFAULT '1',
  `folio` varchar(20) NOT NULL,
  `canal` varchar(10) NOT NULL DEFAULT 'sucursal',
  `mesa` int DEFAULT NULL,
  `tipo_entrega` varchar(20) DEFAULT NULL,
  `direccion_entrega` text,
  PRIMARY KEY (`id_pedido`),
  UNIQUE KEY `folio` (`folio`),
  KEY `id_usuario` (`id_usuario`),
  KEY `idx_pedido_estado` (`estado`),
  KEY `idx_pedido_fecha` (`fecha`),
  KEY `idx_pedido_estado_fecha` (`estado`,`fecha`),
  KEY `idx_pedido_cliente` (`id_cliente`),
  CONSTRAINT `pedido_ibfk_1` FOREIGN KEY (`id_cliente`) REFERENCES `cliente` (`id_cliente`),
  CONSTRAINT `pedido_ibfk_2` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedido`
--

LOCK TABLES `pedido` WRITE;
/*!40000 ALTER TABLE `pedido` DISABLE KEYS */;
INSERT INTO `pedido` VALUES (1,NULL,1,'ENTREGADO',175.00,28.00,203.00,'2026-04-15 18:06:50',1,'PED-788FCE8C','sucursal',2,NULL,NULL),(2,NULL,1,'ENTREGADO',175.00,28.00,203.00,'2026-04-15 18:08:29',1,'PED-D0DD8D53','sucursal',2,NULL,NULL),(3,NULL,1,'ENTREGADO',155.00,24.80,179.80,'2026-04-15 21:00:00',1,'PED-8ABB963B','sucursal',2,NULL,NULL),(4,NULL,1,'CANCELADO',56.00,8.96,64.96,'2026-04-15 22:09:54',1,'PED-3DEFAF87','sucursal',2,NULL,NULL),(5,NULL,1,'CANCELADO',56.00,8.96,64.96,'2026-04-15 22:10:45',1,'PED-29068BF9','sucursal',2,NULL,NULL),(6,NULL,1,'ENTREGADO',28.00,4.48,32.48,'2026-04-15 22:20:29',1,'PED-F779C681','sucursal',2,NULL,NULL),(7,NULL,1,'CANCELADO',155.00,24.80,179.80,'2026-04-15 22:21:30',1,'PED-DB3670E7','sucursal',2,NULL,NULL),(8,NULL,1,'ENTREGADO',50.00,8.00,58.00,'2026-04-15 22:21:48',1,'PED-3E8596D8','sucursal',2,NULL,NULL),(9,NULL,1,'ENTREGADO',56.00,8.96,64.96,'2026-04-15 22:30:53',1,'PED-2019E3F9','sucursal',2,NULL,NULL),(10,NULL,1,'ENTREGADO',28.00,4.48,32.48,'2026-04-15 22:36:40',1,'PED-8F9D1DA9','sucursal',2,NULL,NULL),(11,NULL,2,'ENTREGADO',155.00,24.80,179.80,'2026-01-08 13:20:00',1,'PED-ENE001','sucursal',NULL,NULL,NULL),(12,NULL,2,'ENTREGADO',175.00,28.00,203.00,'2026-01-10 14:05:00',1,'PED-ENE002','sucursal',NULL,NULL,NULL),(13,NULL,2,'ENTREGADO',150.00,24.00,174.00,'2026-01-15 19:30:00',1,'PED-ENE003','sucursal',NULL,NULL,NULL),(14,NULL,2,'ENTREGADO',28.00,4.48,32.48,'2026-01-18 20:10:00',1,'PED-ENE004','sucursal',NULL,NULL,NULL),(15,NULL,2,'ENTREGADO',160.00,25.60,185.60,'2026-01-22 18:45:00',1,'PED-ENE005','sucursal',NULL,NULL,NULL),(16,NULL,2,'ENTREGADO',145.00,23.20,168.20,'2026-01-25 21:00:00',1,'PED-ENE006','sucursal',NULL,NULL,NULL),(17,NULL,2,'ENTREGADO',155.00,24.80,179.80,'2026-02-03 12:30:00',1,'PED-FEB001','sucursal',NULL,NULL,NULL),(18,NULL,2,'ENTREGADO',175.00,28.00,203.00,'2026-02-07 18:00:00',1,'PED-FEB002','sucursal',NULL,NULL,NULL),(19,NULL,2,'ENTREGADO',25.00,4.00,29.00,'2026-02-11 20:30:00',1,'PED-FEB003','sucursal',NULL,NULL,NULL),(20,NULL,2,'ENTREGADO',165.00,26.40,191.40,'2026-02-14 19:15:00',1,'PED-FEB004','sucursal',NULL,NULL,NULL),(21,NULL,2,'ENTREGADO',148.00,23.68,171.68,'2026-02-20 17:00:00',1,'PED-FEB005','sucursal',NULL,NULL,NULL),(22,NULL,2,'ENTREGADO',160.00,25.60,185.60,'2026-03-05 13:00:00',1,'PED-MAR001','sucursal',NULL,NULL,NULL),(23,NULL,2,'ENTREGADO',150.00,24.00,174.00,'2026-03-09 19:45:00',1,'PED-MAR002','sucursal',NULL,NULL,NULL),(24,NULL,2,'ENTREGADO',175.00,28.00,203.00,'2026-03-14 20:00:00',1,'PED-MAR003','sucursal',NULL,NULL,NULL),(25,NULL,2,'ENTREGADO',28.00,4.48,32.48,'2026-03-18 21:10:00',1,'PED-MAR004','sucursal',NULL,NULL,NULL),(26,NULL,2,'ENTREGADO',155.00,24.80,179.80,'2026-03-25 18:30:00',1,'PED-MAR005','sucursal',NULL,NULL,NULL),(27,NULL,2,'ENTREGADO',145.00,23.20,168.20,'2026-03-28 17:00:00',1,'PED-MAR006','sucursal',NULL,NULL,NULL),(28,NULL,1,'CANCELADO',23.00,3.68,26.68,'2026-04-16 13:44:19',1,'PED-8B814CB8','sucursal',2,NULL,NULL);
/*!40000 ALTER TABLE `pedido` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `tr_descuento_producto_venta` AFTER UPDATE ON `pedido` FOR EACH ROW BEGIN
    DECLARE v_insuficiente VARCHAR(100) DEFAULT NULL;

    IF NEW.estado = 'ENTREGADO' AND OLD.estado <> 'ENTREGADO' THEN

        -- Verificar stock: productos CON receta en producto.stock_actual,
        -- productos SIN receta (bebidas) en materia_prima.stock_actual
        SELECT p.nombre INTO v_insuficiente
        FROM producto p
        JOIN detalle_pedido dp ON p.id_producto = dp.id_producto
        LEFT JOIN receta r ON r.id_producto = p.id_producto AND r.activo = 1
        LEFT JOIN materia_prima mp ON mp.nombre = p.nombre AND r.id_receta IS NULL
        WHERE dp.id_pedido = NEW.id_pedido
          AND (
              -- Con receta: verificar stock en producto
              (r.id_receta IS NOT NULL AND (p.stock_actual - dp.cantidad) < 0)
              OR
              -- Sin receta: verificar stock en materia_prima
              (r.id_receta IS NULL AND (COALESCE(mp.stock_actual, 0) - dp.cantidad) < 0)
          )
        LIMIT 1;

        IF v_insuficiente IS NOT NULL THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'PRODUCTO_SIN_STOCK';
        END IF;

        -- Descontar productos CON receta de producto.stock_actual
        UPDATE producto p
        JOIN detalle_pedido dp ON p.id_producto = dp.id_producto
        JOIN receta r ON r.id_producto = p.id_producto AND r.activo = 1
        SET p.stock_actual = p.stock_actual - dp.cantidad
        WHERE dp.id_pedido = NEW.id_pedido;

        -- Descontar productos SIN receta de materia_prima.stock_actual (por nombre)
        UPDATE materia_prima mp
        JOIN producto p ON p.nombre = mp.nombre
        JOIN detalle_pedido dp ON dp.id_producto = p.id_producto
        LEFT JOIN receta r ON r.id_producto = p.id_producto AND r.activo = 1
        SET mp.stock_actual = mp.stock_actual - dp.cantidad
        WHERE dp.id_pedido = NEW.id_pedido
          AND r.id_receta IS NULL;

    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `pedido_online`
--

DROP TABLE IF EXISTS `pedido_online`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedido_online` (
  `id_pedido_online` int NOT NULL AUTO_INCREMENT,
  `folio` varchar(20) NOT NULL,
  `cliente_nombre` varchar(100) NOT NULL,
  `cliente_telefono` varchar(20) DEFAULT NULL,
  `direccion_envio` text,
  `tipo_entrega` enum('DOMICILIO','RECOGER_TIENDA') DEFAULT 'DOMICILIO',
  `estatus` enum('NUEVO','PREPARANDO','EN_CAMINO','ENTREGADO','CANCELADO') DEFAULT 'NUEVO',
  `total` decimal(10,2) DEFAULT '0.00',
  `fecha_pedido` datetime DEFAULT CURRENT_TIMESTAMP,
  `id_repartidor` int DEFAULT NULL,
  `fecha_asignacion` datetime DEFAULT NULL,
  `fecha_entrega` datetime DEFAULT NULL,
  `id_usuario_cambio` int DEFAULT NULL,
  `cliente_id` int DEFAULT NULL,
  PRIMARY KEY (`id_pedido_online`),
  UNIQUE KEY `folio` (`folio`),
  KEY `id_repartidor` (`id_repartidor`),
  KEY `id_usuario_cambio` (`id_usuario_cambio`),
  KEY `idx_pedido_online_estatus` (`estatus`),
  KEY `idx_pedido_online_fecha` (`fecha_pedido`),
  KEY `fk_pedido_online_cliente` (`cliente_id`),
  CONSTRAINT `fk_pedido_online_cliente` FOREIGN KEY (`cliente_id`) REFERENCES `cliente` (`id_cliente`),
  CONSTRAINT `pedido_online_ibfk_1` FOREIGN KEY (`id_repartidor`) REFERENCES `repartidor` (`id_repartidor`),
  CONSTRAINT `pedido_online_ibfk_2` FOREIGN KEY (`id_usuario_cambio`) REFERENCES `usuario` (`id_usuario`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedido_online`
--

LOCK TABLES `pedido_online` WRITE;
/*!40000 ALTER TABLE `pedido_online` DISABLE KEYS */;
INSERT INTO `pedido_online` VALUES (1,'ONL-DD9662','Carlos Daniel','4791102024','Villas de San Nicolas','DOMICILIO','ENTREGADO',23.20,'2026-04-15 13:17:19',3,'2026-04-15 13:18:26','2026-04-15 13:18:29',1,1),(5,'ONL-9F3124','Carlos Daniel','4791102024','El molino','DOMICILIO','ENTREGADO',116.00,'2026-04-15 13:59:45',3,'2026-04-15 14:02:09','2026-04-15 14:02:12',1,1),(6,'ONL-9D5259','Juan Carlos','4774163503','Recoger en tienda','RECOGER_TIENDA','ENTREGADO',34.80,'2026-04-15 14:30:21',NULL,NULL,'2026-04-15 14:30:45',1,1),(7,'ONL-2AF36D','Carlos Daniel','4791102024','El molino','DOMICILIO','ENTREGADO',69.60,'2026-04-15 14:34:42',3,'2026-04-15 14:35:11','2026-04-15 14:35:14',1,1),(8,'ONL-CF0DF3','Carlos Daniel','4791102024','El molino','DOMICILIO','ENTREGADO',58.00,'2026-04-15 22:45:29',3,'2026-04-15 22:46:33','2026-04-15 22:46:37',1,1),(9,'ONL-6EF7E3','Carlos Daniel Chavez','4791102024','Recoger en tienda','RECOGER_TIENDA','ENTREGADO',29.00,'2026-04-15 22:55:28',NULL,NULL,'2026-04-15 22:55:50',1,1),(10,'ONL-2BB96B','Carlos Daniel Chavez','4791102024','Recoger en tienda','RECOGER_TIENDA','ENTREGADO',359.60,'2026-04-16 17:23:13',NULL,NULL,'2026-04-16 17:24:38',1,1),(11,'ONL-BACBC2','Carlos Daniel Chavez','4791102024','Recoger en tienda','RECOGER_TIENDA','ENTREGADO',64.96,'2026-04-16 20:32:28',NULL,NULL,'2026-04-16 20:33:40',1,1),(12,'ONL-A32437','Carlos Daniel Chavez','4791102024','El molino','DOMICILIO','ENTREGADO',114.96,'2026-04-16 20:33:05',3,'2026-04-16 20:33:27','2026-04-16 20:33:32',1,1);
/*!40000 ALTER TABLE `pedido_online` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `tr_descontar_stock_pedido_online` AFTER UPDATE ON `pedido_online` FOR EACH ROW BEGIN
    IF NEW.estatus = 'PREPARANDO' AND OLD.estatus = 'NUEVO' THEN
        -- Descuenta productos normales (pizzas)
        UPDATE producto p
        JOIN menu_online m ON m.id_producto = p.id_producto
        JOIN detalle_pedido_online dpo ON dpo.id_item_menu = m.id_item
        SET p.stock_actual = p.stock_actual - dpo.cantidad
        WHERE dpo.id_pedido_online = NEW.id_pedido_online
          AND p.control_stock = 'PRODUCTO'
          AND p.stock_actual >= dpo.cantidad;
        
        -- Descuenta materia prima (bebidas)
        UPDATE materia_prima mp
        JOIN producto p ON LOWER(REPLACE(TRIM(mp.nombre),' ','')) = LOWER(REPLACE(TRIM(p.nombre),' ',''))
        JOIN menu_online m ON m.id_producto = p.id_producto
        JOIN detalle_pedido_online dpo ON dpo.id_item_menu = m.id_item
        SET mp.stock_actual = mp.stock_actual - dpo.cantidad
        WHERE dpo.id_pedido_online = NEW.id_pedido_online
          AND p.control_stock = 'MATERIA_PRIMA'
          AND mp.stock_actual >= dpo.cantidad;
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `pedido_online_historial`
--

DROP TABLE IF EXISTS `pedido_online_historial`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedido_online_historial` (
  `id_historial` int NOT NULL AUTO_INCREMENT,
  `id_pedido_online` int NOT NULL,
  `estatus_anterior` varchar(20) DEFAULT NULL,
  `estatus_nuevo` varchar(20) NOT NULL,
  `id_usuario` int DEFAULT NULL,
  `fecha` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_historial`),
  KEY `id_pedido_online` (`id_pedido_online`),
  KEY `id_usuario` (`id_usuario`),
  CONSTRAINT `pedido_online_historial_ibfk_1` FOREIGN KEY (`id_pedido_online`) REFERENCES `pedido_online` (`id_pedido_online`),
  CONSTRAINT `pedido_online_historial_ibfk_2` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedido_online_historial`
--

LOCK TABLES `pedido_online_historial` WRITE;
/*!40000 ALTER TABLE `pedido_online_historial` DISABLE KEYS */;
INSERT INTO `pedido_online_historial` VALUES (1,1,'NUEVO','PREPARANDO',1,'2026-04-15 13:18:18'),(2,1,'PREPARANDO','EN_CAMINO',1,'2026-04-15 13:18:26'),(3,1,'EN_CAMINO','ENTREGADO',1,'2026-04-15 13:18:29'),(4,5,'NUEVO','PREPARANDO',1,'2026-04-15 14:02:02'),(5,5,'PREPARANDO','EN_CAMINO',1,'2026-04-15 14:02:09'),(6,5,'EN_CAMINO','ENTREGADO',1,'2026-04-15 14:02:12'),(7,6,'NUEVO','PREPARANDO',1,'2026-04-15 14:30:43'),(8,6,'PREPARANDO','ENTREGADO',1,'2026-04-15 14:30:45'),(9,7,'NUEVO','PREPARANDO',1,'2026-04-15 14:35:05'),(10,7,'PREPARANDO','EN_CAMINO',1,'2026-04-15 14:35:11'),(11,7,'EN_CAMINO','ENTREGADO',1,'2026-04-15 14:35:14'),(12,8,'NUEVO','PREPARANDO',1,'2026-04-15 22:46:26'),(13,8,'PREPARANDO','EN_CAMINO',1,'2026-04-15 22:46:33'),(14,8,'EN_CAMINO','ENTREGADO',1,'2026-04-15 22:46:37'),(15,9,'NUEVO','PREPARANDO',1,'2026-04-15 22:55:49'),(16,9,'PREPARANDO','ENTREGADO',1,'2026-04-15 22:55:50'),(17,10,'NUEVO','PREPARANDO',1,'2026-04-16 17:24:36'),(18,10,'PREPARANDO','ENTREGADO',1,'2026-04-16 17:24:38'),(19,12,'NUEVO','PREPARANDO',1,'2026-04-16 20:33:20'),(20,12,'PREPARANDO','EN_CAMINO',1,'2026-04-16 20:33:27'),(21,12,'EN_CAMINO','ENTREGADO',1,'2026-04-16 20:33:32'),(22,11,'NUEVO','PREPARANDO',1,'2026-04-16 20:33:38'),(23,11,'PREPARANDO','ENTREGADO',1,'2026-04-16 20:33:40');
/*!40000 ALTER TABLE `pedido_online_historial` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `producto`
--

DROP TABLE IF EXISTS `producto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `producto` (
  `id_producto` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `descripcion` varchar(255) DEFAULT NULL,
  `precio` decimal(10,2) NOT NULL,
  `stock_actual` int DEFAULT '0',
  `activo` tinyint(1) DEFAULT '1',
  `imagen_url` varchar(255) DEFAULT NULL,
  `visible_online` tinyint(1) DEFAULT '1',
  `control_stock` enum('PRODUCTO','MATERIA_PRIMA') NOT NULL DEFAULT 'PRODUCTO',
  PRIMARY KEY (`id_producto`)
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `producto`
--

LOCK TABLES `producto` WRITE;
/*!40000 ALTER TABLE `producto` DISABLE KEYS */;
INSERT INTO `producto` VALUES (1,'Pizza Pepperoni','Pizza clásica con abundante pepperoni y queso mozzarella',155.00,10,1,NULL,1,'PRODUCTO'),(2,'Pizza Hawaiana','Pizza con jamón y piña en almíbar, equilibrio perfecto entre dulce y salado',150.00,30,1,NULL,1,'PRODUCTO'),(3,'Pizza Mexicana','Pizza con chorizo, jalapeño, cebolla y queso mozzarella',160.00,10,1,NULL,1,'PRODUCTO'),(4,'Pizza Vegetal','Pizza con champiñones, pimiento morrón, cebolla y jalapeño',145.00,10,1,NULL,1,'PRODUCTO'),(5,'Pizza Jamón y Champiñones','Combinación clásica de jamón y champiñones frescos',150.00,10,1,NULL,1,'PRODUCTO'),(6,'Pizza BBQ Tocino','Pizza con tocino crujiente, cebolla y toque de orégano',165.00,5,1,NULL,1,'PRODUCTO'),(7,'Pizza Cuatro Quesos','Generosa cantidad de queso mozzarella con orégano',155.00,8,1,NULL,1,'PRODUCTO'),(8,'Pizza Especial de la Casa','La más completa: pepperoni, jamón, champiñones, pimiento y cebolla',175.00,10,1,NULL,1,'PRODUCTO'),(9,'Pizza Tocino y Jalapeño','Combinación picante de tocino crujiente con jalapeños frescos',160.00,10,1,NULL,1,'PRODUCTO'),(10,'Pizza Morrón y Champiñones','Pizza ligera con pimiento morrón colorido y champiñones frescos',148.00,10,1,NULL,1,'PRODUCTO'),(11,'Coca-cola 600ml','600 ml',28.00,0,1,NULL,1,'MATERIA_PRIMA'),(12,'Pepsi','600 ml',25.00,0,1,NULL,1,'MATERIA_PRIMA'),(13,'Fanta','Rica y deliciosa bebida',23.00,0,1,NULL,1,'MATERIA_PRIMA'),(14,'Papas Fritas',' Papas precocidas crujientes con sal',45.00,10,1,NULL,1,'PRODUCTO'),(15,'Aros de Cebolla','Aros de cebolla empanizados y crujientes',50.00,10,1,NULL,1,'PRODUCTO'),(16,'Dedos de queso','Dedos de queso empanizados dorados por fuera, fundidos por dentro',55.00,10,1,NULL,1,'PRODUCTO'),(17,'Jalapeños Empanizados','Jalapeños empanizados crujientes con toque picante',48.00,10,1,NULL,1,'PRODUCTO'),(18,'Sprite 600 ml','Refresco transparente con sabor lima-limón, sin cafeína, muy refrescante.',28.00,0,1,NULL,1,'MATERIA_PRIMA'),(19,'Fuze tea 600 ml','Bebida a base de té negro con toque de limos',28.00,0,1,NULL,1,'MATERIA_PRIMA'),(20,'Sprite zero 600 ml','Bebida sabor lima-limos sin azucar',28.00,0,1,NULL,1,'MATERIA_PRIMA'),(21,'Topo chico 600 ml','Agua carbonatada ',28.00,0,1,NULL,1,'MATERIA_PRIMA'),(22,'Jugo del valle','Jugo sabor naranja',27.99,0,1,NULL,1,'MATERIA_PRIMA'),(23,'Coca-cola zero 600ml','Refresco sabor cola sin azucar',27.98,0,1,NULL,1,'MATERIA_PRIMA'),(24,'Agua 600 ml','Agua natural',27.98,0,1,NULL,1,'MATERIA_PRIMA'),(25,'Sidral Mundet','Refresco sabor manzana ',27.99,0,1,NULL,1,'MATERIA_PRIMA'),(26,'Pizza de calamares','Deliciosa pizza de calamares',180.00,10,1,NULL,1,'PRODUCTO');
/*!40000 ALTER TABLE `producto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `proveedor`
--

DROP TABLE IF EXISTS `proveedor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `proveedor` (
  `id_proveedor` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `email` varchar(100) NOT NULL,
  `activo` tinyint(1) DEFAULT '1',
  `insumos_suministra` text,
  `fecha_registro` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_proveedor`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `uq_proveedor_email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `proveedor`
--

LOCK TABLES `proveedor` WRITE;
/*!40000 ALTER TABLE `proveedor` DISABLE KEYS */;
INSERT INTO `proveedor` VALUES (1,'Harinera del Centro','4771234567','ventas@harineradelcentro.com.mx',1,'Harina de trigo, Sal, Azúcar','2026-04-14 19:46:03'),(2,'Distribuidora La Italiana','4772345678','pedidos@laitaliana.com.mx',1,'Levadura seca, Orégano, Aceite de oliva','2026-04-14 19:47:17'),(3,'Lácteos del Bajío','4773456789','contacto@lacteosdelbajio.com.mx',1,'Queso mozzarella, Agua','2026-04-14 19:47:51'),(4,'Carnes Selectas MX','4774567890','ventas@carnesselectas.com.mx',1,'Pepperoni, Jamón, Tocino','2026-04-14 19:49:47'),(5,'Frutas y Verduras Frescas','4775678901','surtido@fyvfrescas.com.mx',1,'Champiñones, Pimiento morrón, Cebolla, Chile jalapeño','2026-04-14 19:50:15'),(6,'Abarrotes del Norte','4776789012','pedidos@abarrotesnorte.com.mx',1,'Piña en almíbar, Salsa de tomate','2026-04-14 19:51:00'),(7,'Coca-Cola FEMSA','4776712786','contacto@kof.com.mx',1,'Refresco Coca-Cola','2026-04-15 01:04:21'),(8,'Distribuidora Frozen Foods','4777890123','pedidos@frozenfoods.com.mx',1,'Papa precocida, Aros de cebolla, Dedos de queso, Jalapeños empanizados','2026-04-16 15:27:56');
/*!40000 ALTER TABLE `proveedor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `receta`
--

DROP TABLE IF EXISTS `receta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `receta` (
  `id_receta` int NOT NULL AUTO_INCREMENT,
  `id_producto` int NOT NULL,
  `rendimiento` int NOT NULL,
  `activo` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id_receta`),
  UNIQUE KEY `id_producto` (`id_producto`),
  UNIQUE KEY `uq_receta_id_producto` (`id_producto`),
  CONSTRAINT `receta_ibfk_1` FOREIGN KEY (`id_producto`) REFERENCES `producto` (`id_producto`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `receta`
--

LOCK TABLES `receta` WRITE;
/*!40000 ALTER TABLE `receta` DISABLE KEYS */;
INSERT INTO `receta` VALUES (1,1,1,1),(2,2,1,1),(3,3,1,1),(4,4,1,1),(5,5,1,1),(6,6,1,1),(7,7,1,1),(8,8,1,1),(9,9,1,1),(10,10,1,1),(11,14,1,1),(12,15,1,1),(13,16,1,1),(14,17,1,1),(15,26,1,1);
/*!40000 ALTER TABLE `receta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `receta_historial`
--

DROP TABLE IF EXISTS `receta_historial`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `receta_historial` (
  `id_historial` int NOT NULL AUTO_INCREMENT,
  `id_receta` int NOT NULL,
  `id_usuario` int DEFAULT NULL,
  `fecha` datetime DEFAULT NULL,
  `accion` varchar(50) NOT NULL,
  `detalle` text,
  `snapshot_json` json DEFAULT NULL,
  PRIMARY KEY (`id_historial`),
  KEY `id_receta` (`id_receta`),
  KEY `id_usuario` (`id_usuario`),
  CONSTRAINT `receta_historial_ibfk_1` FOREIGN KEY (`id_receta`) REFERENCES `receta` (`id_receta`),
  CONSTRAINT `receta_historial_ibfk_2` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`)
) ENGINE=InnoDB AUTO_INCREMENT=142 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `receta_historial`
--

LOCK TABLES `receta_historial` WRITE;
/*!40000 ALTER TABLE `receta_historial` DISABLE KEYS */;
INSERT INTO `receta_historial` VALUES (1,1,1,'2026-04-14 22:49:06','INGREDIENTE_AGREGADO','Agregado: Harina de trigo — 250.0 g (0.2500 kg en BD)','[]'),(2,1,1,'2026-04-14 22:49:32','INGREDIENTE_AGREGADO','Agregado: Agua — 160.0 ml (160.0000 lt en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}]'),(3,1,1,'2026-04-14 22:49:57','INGREDIENTE_ELIMINADO','Eliminado detalle 2','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"lt\", \"cantidad\": 160.0, \"id_materia\": 17}]'),(4,1,1,'2026-04-14 22:51:43','INGREDIENTE_AGREGADO','Agregado: Levadura seca — 4.0 g (0.0040 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}]'),(5,1,1,'2026-04-14 22:52:37','INGREDIENTE_AGREGADO','Agregado: Sal — 5.0 g (0.0050 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}]'),(6,1,1,'2026-04-14 22:53:17','INGREDIENTE_AGREGADO','Agregado: Azúcar — 5.0 g (0.0050 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}]'),(7,1,1,'2026-04-14 22:53:34','INGREDIENTE_AGREGADO','Agregado: Salsa de tomate — 120.0 g (0.1200 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Azúcar\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 5}]'),(8,1,1,'2026-04-14 22:54:00','INGREDIENTE_AGREGADO','Agregado: Orégano — 2.0 g (0.0020 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Azúcar\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 5}, {\"nombre\": \"Salsa de tomate\", \"unidad\": \"g\", \"cantidad\": 120, \"id_materia\": 6}]'),(9,1,1,'2026-04-14 22:54:12','INGREDIENTE_AGREGADO','Agregado: Queso mozzarella — 200.0 g (0.2000 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Azúcar\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 5}, {\"nombre\": \"Salsa de tomate\", \"unidad\": \"g\", \"cantidad\": 120, \"id_materia\": 6}, {\"nombre\": \"Orégano\", \"unidad\": \"g\", \"cantidad\": 2, \"id_materia\": 7}]'),(10,1,1,'2026-04-14 22:54:24','INGREDIENTE_AGREGADO','Agregado: Pepperoni — 120.0 g (0.1200 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Azúcar\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 5}, {\"nombre\": \"Salsa de tomate\", \"unidad\": \"g\", \"cantidad\": 120, \"id_materia\": 6}, {\"nombre\": \"Orégano\", \"unidad\": \"g\", \"cantidad\": 2, \"id_materia\": 7}, {\"nombre\": \"Queso mozzarella\", \"unidad\": \"g\", \"cantidad\": 200, \"id_materia\": 8}]'),(11,1,1,'2026-04-14 23:03:44','INGREDIENTE_AGREGADO','Agregado: Aceite de oliva — 15.0 ml (15.0000 lt en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Azúcar\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 5}, {\"nombre\": \"Salsa de tomate\", \"unidad\": \"g\", \"cantidad\": 120, \"id_materia\": 6}, {\"nombre\": \"Orégano\", \"unidad\": \"g\", \"cantidad\": 2, \"id_materia\": 7}, {\"nombre\": \"Queso mozzarella\", \"unidad\": \"g\", \"cantidad\": 200, \"id_materia\": 8}, {\"nombre\": \"Pepperoni\", \"unidad\": \"g\", \"cantidad\": 120, \"id_materia\": 9}]'),(12,1,1,'2026-04-14 23:03:52','INGREDIENTE_ELIMINADO','Eliminado detalle 10','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Azúcar\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 5}, {\"nombre\": \"Salsa de tomate\", \"unidad\": \"g\", \"cantidad\": 120, \"id_materia\": 6}, {\"nombre\": \"Orégano\", \"unidad\": \"g\", \"cantidad\": 2, \"id_materia\": 7}, {\"nombre\": \"Queso mozzarella\", \"unidad\": \"g\", \"cantidad\": 200, \"id_materia\": 8}, {\"nombre\": \"Pepperoni\", \"unidad\": \"g\", \"cantidad\": 120, \"id_materia\": 9}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"lt\", \"cantidad\": 15.0, \"id_materia\": 4}]'),(13,1,1,'2026-04-14 23:09:46','INGREDIENTE_AGREGADO','Agregado: Aceite de oliva — 15.0 ml (0.0150 lt en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Azúcar\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 5}, {\"nombre\": \"Salsa de tomate\", \"unidad\": \"g\", \"cantidad\": 120, \"id_materia\": 6}, {\"nombre\": \"Orégano\", \"unidad\": \"g\", \"cantidad\": 2, \"id_materia\": 7}, {\"nombre\": \"Queso mozzarella\", \"unidad\": \"g\", \"cantidad\": 200, \"id_materia\": 8}, {\"nombre\": \"Pepperoni\", \"unidad\": \"g\", \"cantidad\": 120, \"id_materia\": 9}]'),(14,1,1,'2026-04-14 23:10:01','INGREDIENTE_AGREGADO','Agregado: Agua — 160.0 ml (0.1600 lt en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Azúcar\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 5}, {\"nombre\": \"Salsa de tomate\", \"unidad\": \"g\", \"cantidad\": 120, \"id_materia\": 6}, {\"nombre\": \"Orégano\", \"unidad\": \"g\", \"cantidad\": 2, \"id_materia\": 7}, {\"nombre\": \"Queso mozzarella\", \"unidad\": \"g\", \"cantidad\": 200, \"id_materia\": 8}, {\"nombre\": \"Pepperoni\", \"unidad\": \"g\", \"cantidad\": 120, \"id_materia\": 9}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}]'),(15,2,1,'2026-04-14 23:27:54','INGREDIENTE_AGREGADO','Agregado: Harina de trigo — 250.0 g (0.2500 kg en BD)','[]'),(16,2,1,'2026-04-14 23:28:04','INGREDIENTE_AGREGADO','Agregado: Agua — 160.0 ml (0.1600 lt en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}]'),(17,2,1,'2026-04-14 23:28:20','INGREDIENTE_AGREGADO','Agregado: Levadura seca — 4.0 g (0.0040 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}]'),(18,2,1,'2026-04-14 23:28:32','INGREDIENTE_AGREGADO','Agregado: Sal — 5.0 g (0.0050 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}]'),(19,2,1,'2026-04-14 23:29:08','INGREDIENTE_AGREGADO','Agregado: Aceite de oliva — 15.0 ml (0.0150 lt en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}]'),(20,2,1,'2026-04-14 23:29:25','INGREDIENTE_AGREGADO','Agregado: Azúcar — 5.0 g (0.0050 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}]'),(21,2,1,'2026-04-14 23:29:40','INGREDIENTE_AGREGADO','Agregado: Salsa de tomate — 120.0 g (0.1200 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}, {\"nombre\": \"Azúcar\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 5}]'),(22,2,1,'2026-04-14 23:29:50','INGREDIENTE_AGREGADO','Agregado: Orégano — 2.0 g (0.0020 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}, {\"nombre\": \"Azúcar\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 5}, {\"nombre\": \"Salsa de tomate\", \"unidad\": \"g\", \"cantidad\": 120, \"id_materia\": 6}]'),(23,2,1,'2026-04-14 23:30:02','INGREDIENTE_AGREGADO','Agregado: Queso mozzarella — 200.0 g (0.2000 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}, {\"nombre\": \"Azúcar\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 5}, {\"nombre\": \"Salsa de tomate\", \"unidad\": \"g\", \"cantidad\": 120, \"id_materia\": 6}, {\"nombre\": \"Orégano\", \"unidad\": \"g\", \"cantidad\": 2, \"id_materia\": 7}]'),(24,2,1,'2026-04-14 23:30:59','INGREDIENTE_AGREGADO','Agregado: Jamón — 100.0 g (0.1000 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}, {\"nombre\": \"Azúcar\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 5}, {\"nombre\": \"Salsa de tomate\", \"unidad\": \"g\", \"cantidad\": 120, \"id_materia\": 6}, {\"nombre\": \"Orégano\", \"unidad\": \"g\", \"cantidad\": 2, \"id_materia\": 7}, {\"nombre\": \"Queso mozzarella\", \"unidad\": \"g\", \"cantidad\": 200, \"id_materia\": 8}]'),(25,2,1,'2026-04-14 23:31:35','INGREDIENTE_AGREGADO','Agregado: Piña en almíbar — 80.0 g (0.0800 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}, {\"nombre\": \"Azúcar\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 5}, {\"nombre\": \"Salsa de tomate\", \"unidad\": \"g\", \"cantidad\": 120, \"id_materia\": 6}, {\"nombre\": \"Orégano\", \"unidad\": \"g\", \"cantidad\": 2, \"id_materia\": 7}, {\"nombre\": \"Queso mozzarella\", \"unidad\": \"g\", \"cantidad\": 200, \"id_materia\": 8}, {\"nombre\": \"Jamón\", \"unidad\": \"g\", \"cantidad\": 100, \"id_materia\": 10}]'),(26,3,1,'2026-04-14 23:35:19','INGREDIENTE_AGREGADO','Agregado: Harina de trigo — 250.0 g (0.2500 kg en BD)','[]'),(27,3,1,'2026-04-14 23:35:33','INGREDIENTE_AGREGADO','Agregado: Agua — 160.0 ml (0.1600 lt en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}]'),(28,3,1,'2026-04-14 23:35:45','INGREDIENTE_AGREGADO','Agregado: Levadura seca — 4.0 g (0.0040 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}]'),(29,3,1,'2026-04-14 23:36:20','INGREDIENTE_AGREGADO','Agregado: Sal — 5.0 g (0.0050 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}]'),(30,3,1,'2026-04-14 23:36:31','INGREDIENTE_AGREGADO','Agregado: Aceite de oliva — 15.0 ml (0.0150 lt en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}]'),(31,3,1,'2026-04-14 23:36:55','INGREDIENTE_AGREGADO','Agregado: Azúcar — 5.0 g (0.0050 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}]'),(32,3,1,'2026-04-14 23:37:06','INGREDIENTE_AGREGADO','Agregado: Salsa de tomate — 120.0 g (0.1200 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}, {\"nombre\": \"Azúcar\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 5}]'),(33,3,1,'2026-04-14 23:37:28','INGREDIENTE_AGREGADO','Agregado: Orégano — 2.0 g (0.0020 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}, {\"nombre\": \"Azúcar\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 5}, {\"nombre\": \"Salsa de tomate\", \"unidad\": \"g\", \"cantidad\": 120, \"id_materia\": 6}]'),(34,3,1,'2026-04-14 23:37:38','INGREDIENTE_AGREGADO','Agregado: Queso mozzarella — 200.0 g (0.2000 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}, {\"nombre\": \"Azúcar\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 5}, {\"nombre\": \"Salsa de tomate\", \"unidad\": \"g\", \"cantidad\": 120, \"id_materia\": 6}, {\"nombre\": \"Orégano\", \"unidad\": \"g\", \"cantidad\": 2, \"id_materia\": 7}]'),(35,3,1,'2026-04-14 23:37:49','INGREDIENTE_AGREGADO','Agregado: Chile jalapeño — 40.0 g (0.0400 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}, {\"nombre\": \"Azúcar\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 5}, {\"nombre\": \"Salsa de tomate\", \"unidad\": \"g\", \"cantidad\": 120, \"id_materia\": 6}, {\"nombre\": \"Orégano\", \"unidad\": \"g\", \"cantidad\": 2, \"id_materia\": 7}, {\"nombre\": \"Queso mozzarella\", \"unidad\": \"g\", \"cantidad\": 200, \"id_materia\": 8}]'),(36,3,1,'2026-04-14 23:38:00','INGREDIENTE_AGREGADO','Agregado: Cebolla — 50.0 g (0.0500 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}, {\"nombre\": \"Azúcar\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 5}, {\"nombre\": \"Salsa de tomate\", \"unidad\": \"g\", \"cantidad\": 120, \"id_materia\": 6}, {\"nombre\": \"Orégano\", \"unidad\": \"g\", \"cantidad\": 2, \"id_materia\": 7}, {\"nombre\": \"Queso mozzarella\", \"unidad\": \"g\", \"cantidad\": 200, \"id_materia\": 8}, {\"nombre\": \"Chile jalapeño\", \"unidad\": \"g\", \"cantidad\": 40, \"id_materia\": 15}]'),(37,3,1,'2026-04-14 23:38:09','INGREDIENTE_AGREGADO','Agregado: Pepperoni — 80.0 g (0.0800 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}, {\"nombre\": \"Azúcar\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 5}, {\"nombre\": \"Salsa de tomate\", \"unidad\": \"g\", \"cantidad\": 120, \"id_materia\": 6}, {\"nombre\": \"Orégano\", \"unidad\": \"g\", \"cantidad\": 2, \"id_materia\": 7}, {\"nombre\": \"Queso mozzarella\", \"unidad\": \"g\", \"cantidad\": 200, \"id_materia\": 8}, {\"nombre\": \"Chile jalapeño\", \"unidad\": \"g\", \"cantidad\": 40, \"id_materia\": 15}, {\"nombre\": \"Cebolla\", \"unidad\": \"g\", \"cantidad\": 50, \"id_materia\": 14}]'),(38,4,1,'2026-04-14 23:39:31','INGREDIENTE_AGREGADO','Agregado: Harina de trigo — 250.0 g (0.2500 kg en BD)','[]'),(39,4,1,'2026-04-14 23:39:42','INGREDIENTE_AGREGADO','Agregado: Agua — 160.0 ml (0.1600 lt en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}]'),(40,4,1,'2026-04-14 23:39:51','INGREDIENTE_AGREGADO','Agregado: Levadura seca — 4.0 g (0.0040 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}]'),(41,4,1,'2026-04-14 23:40:01','INGREDIENTE_AGREGADO','Agregado: Sal — 5.0 g (0.0050 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}]'),(42,4,1,'2026-04-14 23:40:21','INGREDIENTE_AGREGADO','Agregado: Aceite de oliva — 15.0 ml (0.0150 lt en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}]'),(43,4,1,'2026-04-14 23:40:34','INGREDIENTE_AGREGADO','Agregado: Azúcar — 5.0 g (0.0050 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}]'),(44,4,1,'2026-04-14 23:40:47','INGREDIENTE_AGREGADO','Agregado: Salsa de tomate — 120.0 g (0.1200 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}, {\"nombre\": \"Azúcar\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 5}]'),(45,4,1,'2026-04-14 23:41:15','INGREDIENTE_AGREGADO','Agregado: Orégano — 2.0 g (0.0020 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}, {\"nombre\": \"Azúcar\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 5}, {\"nombre\": \"Salsa de tomate\", \"unidad\": \"g\", \"cantidad\": 120, \"id_materia\": 6}]'),(46,4,1,'2026-04-14 23:41:29','INGREDIENTE_AGREGADO','Agregado: Queso mozzarella — 200.0 g (0.2000 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}, {\"nombre\": \"Azúcar\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 5}, {\"nombre\": \"Salsa de tomate\", \"unidad\": \"g\", \"cantidad\": 120, \"id_materia\": 6}, {\"nombre\": \"Orégano\", \"unidad\": \"g\", \"cantidad\": 2, \"id_materia\": 7}]'),(47,4,1,'2026-04-14 23:41:41','INGREDIENTE_AGREGADO','Agregado: Champiñones — 80.0 g (0.0800 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}, {\"nombre\": \"Azúcar\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 5}, {\"nombre\": \"Salsa de tomate\", \"unidad\": \"g\", \"cantidad\": 120, \"id_materia\": 6}, {\"nombre\": \"Orégano\", \"unidad\": \"g\", \"cantidad\": 2, \"id_materia\": 7}, {\"nombre\": \"Queso mozzarella\", \"unidad\": \"g\", \"cantidad\": 200, \"id_materia\": 8}]'),(48,4,1,'2026-04-14 23:41:52','INGREDIENTE_AGREGADO','Agregado: Pimiento morrón — 60.0 g (0.0600 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}, {\"nombre\": \"Azúcar\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 5}, {\"nombre\": \"Salsa de tomate\", \"unidad\": \"g\", \"cantidad\": 120, \"id_materia\": 6}, {\"nombre\": \"Orégano\", \"unidad\": \"g\", \"cantidad\": 2, \"id_materia\": 7}, {\"nombre\": \"Queso mozzarella\", \"unidad\": \"g\", \"cantidad\": 200, \"id_materia\": 8}, {\"nombre\": \"Champiñones\", \"unidad\": \"g\", \"cantidad\": 80, \"id_materia\": 11}]'),(49,4,1,'2026-04-14 23:42:01','INGREDIENTE_AGREGADO','Agregado: Cebolla — 50.0 g (0.0500 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}, {\"nombre\": \"Azúcar\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 5}, {\"nombre\": \"Salsa de tomate\", \"unidad\": \"g\", \"cantidad\": 120, \"id_materia\": 6}, {\"nombre\": \"Orégano\", \"unidad\": \"g\", \"cantidad\": 2, \"id_materia\": 7}, {\"nombre\": \"Queso mozzarella\", \"unidad\": \"g\", \"cantidad\": 200, \"id_materia\": 8}, {\"nombre\": \"Champiñones\", \"unidad\": \"g\", \"cantidad\": 80, \"id_materia\": 11}, {\"nombre\": \"Pimiento morrón\", \"unidad\": \"g\", \"cantidad\": 60, \"id_materia\": 12}]'),(50,4,1,'2026-04-14 23:42:09','INGREDIENTE_AGREGADO','Agregado: Chile jalapeño — 30.0 g (0.0300 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}, {\"nombre\": \"Azúcar\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 5}, {\"nombre\": \"Salsa de tomate\", \"unidad\": \"g\", \"cantidad\": 120, \"id_materia\": 6}, {\"nombre\": \"Orégano\", \"unidad\": \"g\", \"cantidad\": 2, \"id_materia\": 7}, {\"nombre\": \"Queso mozzarella\", \"unidad\": \"g\", \"cantidad\": 200, \"id_materia\": 8}, {\"nombre\": \"Champiñones\", \"unidad\": \"g\", \"cantidad\": 80, \"id_materia\": 11}, {\"nombre\": \"Pimiento morrón\", \"unidad\": \"g\", \"cantidad\": 60, \"id_materia\": 12}, {\"nombre\": \"Cebolla\", \"unidad\": \"g\", \"cantidad\": 50, \"id_materia\": 14}]'),(51,5,1,'2026-04-14 23:47:17','INGREDIENTE_AGREGADO','Agregado: Harina de trigo — 250.0 g (0.2500 kg en BD)','[]'),(52,5,1,'2026-04-14 23:47:31','INGREDIENTE_AGREGADO','Agregado: Agua — 160.0 ml (0.1600 lt en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}]'),(53,5,1,'2026-04-14 23:47:44','INGREDIENTE_AGREGADO','Agregado: Levadura seca — 4.0 g (0.0040 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}]'),(54,5,1,'2026-04-14 23:47:53','INGREDIENTE_AGREGADO','Agregado: Sal — 5.0 g (0.0050 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}]'),(55,5,1,'2026-04-14 23:48:12','INGREDIENTE_AGREGADO','Agregado: Aceite de oliva — 15.0 ml (0.0150 lt en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}]'),(56,5,1,'2026-04-14 23:48:19','INGREDIENTE_AGREGADO','Agregado: Azúcar — 5.0 g (0.0050 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}]'),(57,5,1,'2026-04-14 23:48:39','INGREDIENTE_AGREGADO','Agregado: Salsa de tomate — 120.0 g (0.1200 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}, {\"nombre\": \"Azúcar\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 5}]'),(58,5,1,'2026-04-14 23:48:54','INGREDIENTE_AGREGADO','Agregado: Orégano — 2.0 g (0.0020 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}, {\"nombre\": \"Azúcar\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 5}, {\"nombre\": \"Salsa de tomate\", \"unidad\": \"g\", \"cantidad\": 120, \"id_materia\": 6}]'),(59,5,1,'2026-04-14 23:49:02','INGREDIENTE_AGREGADO','Agregado: Queso mozzarella — 200.0 g (0.2000 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}, {\"nombre\": \"Azúcar\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 5}, {\"nombre\": \"Salsa de tomate\", \"unidad\": \"g\", \"cantidad\": 120, \"id_materia\": 6}, {\"nombre\": \"Orégano\", \"unidad\": \"g\", \"cantidad\": 2, \"id_materia\": 7}]'),(60,5,1,'2026-04-14 23:49:11','INGREDIENTE_AGREGADO','Agregado: Jamón — 100.0 g (0.1000 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}, {\"nombre\": \"Azúcar\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 5}, {\"nombre\": \"Salsa de tomate\", \"unidad\": \"g\", \"cantidad\": 120, \"id_materia\": 6}, {\"nombre\": \"Orégano\", \"unidad\": \"g\", \"cantidad\": 2, \"id_materia\": 7}, {\"nombre\": \"Queso mozzarella\", \"unidad\": \"g\", \"cantidad\": 200, \"id_materia\": 8}]'),(61,5,1,'2026-04-14 23:49:21','INGREDIENTE_AGREGADO','Agregado: Champiñones — 80.0 g (0.0800 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}, {\"nombre\": \"Azúcar\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 5}, {\"nombre\": \"Salsa de tomate\", \"unidad\": \"g\", \"cantidad\": 120, \"id_materia\": 6}, {\"nombre\": \"Orégano\", \"unidad\": \"g\", \"cantidad\": 2, \"id_materia\": 7}, {\"nombre\": \"Queso mozzarella\", \"unidad\": \"g\", \"cantidad\": 200, \"id_materia\": 8}, {\"nombre\": \"Jamón\", \"unidad\": \"g\", \"cantidad\": 100, \"id_materia\": 10}]'),(62,6,1,'2026-04-14 23:51:31','INGREDIENTE_AGREGADO','Agregado: Harina de trigo — 250.0 g (0.2500 kg en BD)','[]'),(63,6,1,'2026-04-14 23:51:41','INGREDIENTE_AGREGADO','Agregado: Agua — 160.0 ml (0.1600 lt en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}]'),(64,6,1,'2026-04-14 23:51:49','INGREDIENTE_AGREGADO','Agregado: Levadura seca — 4.0 g (0.0040 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}]'),(65,6,1,'2026-04-14 23:51:56','INGREDIENTE_AGREGADO','Agregado: Sal — 5.0 g (0.0050 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}]'),(66,6,1,'2026-04-14 23:52:24','INGREDIENTE_AGREGADO','Agregado: Aceite de oliva — 15.0 ml (0.0150 lt en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}]'),(67,6,1,'2026-04-14 23:52:44','INGREDIENTE_AGREGADO','Agregado: Azúcar — 5.0 g (0.0050 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}]'),(68,6,1,'2026-04-14 23:53:01','INGREDIENTE_AGREGADO','Agregado: Salsa de tomate — 120.0 g (0.1200 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}, {\"nombre\": \"Azúcar\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 5}]'),(69,6,1,'2026-04-14 23:53:29','INGREDIENTE_AGREGADO','Agregado: Orégano — 2.0 g (0.0020 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}, {\"nombre\": \"Azúcar\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 5}, {\"nombre\": \"Salsa de tomate\", \"unidad\": \"g\", \"cantidad\": 120, \"id_materia\": 6}]'),(70,6,1,'2026-04-14 23:53:38','INGREDIENTE_AGREGADO','Agregado: Queso mozzarella — 200.0 g (0.2000 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}, {\"nombre\": \"Azúcar\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 5}, {\"nombre\": \"Salsa de tomate\", \"unidad\": \"g\", \"cantidad\": 120, \"id_materia\": 6}, {\"nombre\": \"Orégano\", \"unidad\": \"g\", \"cantidad\": 2, \"id_materia\": 7}]'),(71,6,1,'2026-04-14 23:53:46','INGREDIENTE_AGREGADO','Agregado: Tocino — 100.0 g (0.1000 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}, {\"nombre\": \"Azúcar\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 5}, {\"nombre\": \"Salsa de tomate\", \"unidad\": \"g\", \"cantidad\": 120, \"id_materia\": 6}, {\"nombre\": \"Orégano\", \"unidad\": \"g\", \"cantidad\": 2, \"id_materia\": 7}, {\"nombre\": \"Queso mozzarella\", \"unidad\": \"g\", \"cantidad\": 200, \"id_materia\": 8}]'),(72,6,1,'2026-04-14 23:53:55','INGREDIENTE_AGREGADO','Agregado: Cebolla — 50.0 g (0.0500 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}, {\"nombre\": \"Azúcar\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 5}, {\"nombre\": \"Salsa de tomate\", \"unidad\": \"g\", \"cantidad\": 120, \"id_materia\": 6}, {\"nombre\": \"Orégano\", \"unidad\": \"g\", \"cantidad\": 2, \"id_materia\": 7}, {\"nombre\": \"Queso mozzarella\", \"unidad\": \"g\", \"cantidad\": 200, \"id_materia\": 8}, {\"nombre\": \"Tocino\", \"unidad\": \"g\", \"cantidad\": 100, \"id_materia\": 16}]'),(73,7,1,'2026-04-14 23:55:08','INGREDIENTE_AGREGADO','Agregado: Harina de trigo — 250.0 g (0.2500 kg en BD)','[]'),(74,7,1,'2026-04-14 23:55:18','INGREDIENTE_AGREGADO','Agregado: Agua — 160.0 ml (0.1600 lt en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}]'),(75,7,1,'2026-04-14 23:55:25','INGREDIENTE_AGREGADO','Agregado: Levadura seca — 4.0 g (0.0040 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}]'),(76,7,1,'2026-04-14 23:55:31','INGREDIENTE_AGREGADO','Agregado: Sal — 5.0 g (0.0050 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}]'),(77,7,1,'2026-04-14 23:55:46','INGREDIENTE_AGREGADO','Agregado: Aceite de oliva — 15.0 ml (0.0150 lt en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}]'),(78,7,1,'2026-04-14 23:56:06','INGREDIENTE_AGREGADO','Agregado: Azúcar — 5.0 g (0.0050 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}]'),(79,7,1,'2026-04-14 23:56:19','INGREDIENTE_AGREGADO','Agregado: Salsa de tomate — 120.0 g (0.1200 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}, {\"nombre\": \"Azúcar\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 5}]'),(80,7,1,'2026-04-14 23:56:28','INGREDIENTE_AGREGADO','Agregado: Orégano — 3.0 g (0.0030 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}, {\"nombre\": \"Azúcar\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 5}, {\"nombre\": \"Salsa de tomate\", \"unidad\": \"g\", \"cantidad\": 120, \"id_materia\": 6}]'),(81,7,1,'2026-04-14 23:56:41','INGREDIENTE_AGREGADO','Agregado: Queso mozzarella — 300.0 g (0.3000 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}, {\"nombre\": \"Azúcar\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 5}, {\"nombre\": \"Salsa de tomate\", \"unidad\": \"g\", \"cantidad\": 120, \"id_materia\": 6}, {\"nombre\": \"Orégano\", \"unidad\": \"g\", \"cantidad\": 3, \"id_materia\": 7}]'),(82,8,1,'2026-04-14 23:59:16','INGREDIENTE_AGREGADO','Agregado: Harina de trigo — 250.0 g (0.2500 kg en BD)','[]'),(83,8,1,'2026-04-14 23:59:36','INGREDIENTE_AGREGADO','Agregado: Agua — 157.0 ml (0.1570 lt en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}]'),(84,8,1,'2026-04-14 23:59:46','INGREDIENTE_AGREGADO','Agregado: Levadura seca — 4.0 g (0.0040 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 157, \"id_materia\": 17}]'),(85,8,1,'2026-04-15 00:00:09','INGREDIENTE_AGREGADO','Agregado: Sal — 5.0 g (0.0050 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}]'),(86,8,1,'2026-04-15 00:00:58','INGREDIENTE_AGREGADO','Agregado: Aceite de oliva — 15.0 ml (0.0150 lt en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}]'),(87,8,1,'2026-04-15 00:01:08','INGREDIENTE_AGREGADO','Agregado: Azúcar — 5.0 g (0.0050 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}]'),(88,8,1,'2026-04-15 00:01:20','INGREDIENTE_AGREGADO','Agregado: Salsa de tomate — 120.0 g (0.1200 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}, {\"nombre\": \"Azúcar\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 5}]'),(89,8,1,'2026-04-15 00:01:29','INGREDIENTE_AGREGADO','Agregado: Orégano — 2.0 g (0.0020 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}, {\"nombre\": \"Azúcar\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 5}, {\"nombre\": \"Salsa de tomate\", \"unidad\": \"g\", \"cantidad\": 120, \"id_materia\": 6}]'),(90,8,1,'2026-04-15 00:01:44','INGREDIENTE_AGREGADO','Agregado: Queso mozzarella — 200.0 g (0.2000 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}, {\"nombre\": \"Azúcar\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 5}, {\"nombre\": \"Salsa de tomate\", \"unidad\": \"g\", \"cantidad\": 120, \"id_materia\": 6}, {\"nombre\": \"Orégano\", \"unidad\": \"g\", \"cantidad\": 2, \"id_materia\": 7}]'),(91,8,1,'2026-04-15 00:01:52','INGREDIENTE_AGREGADO','Agregado: Pepperoni — 70.0 g (0.0700 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}, {\"nombre\": \"Azúcar\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 5}, {\"nombre\": \"Salsa de tomate\", \"unidad\": \"g\", \"cantidad\": 120, \"id_materia\": 6}, {\"nombre\": \"Orégano\", \"unidad\": \"g\", \"cantidad\": 2, \"id_materia\": 7}, {\"nombre\": \"Queso mozzarella\", \"unidad\": \"g\", \"cantidad\": 200, \"id_materia\": 8}]'),(92,8,1,'2026-04-15 00:02:03','INGREDIENTE_AGREGADO','Agregado: Jamón — 70.0 g (0.0700 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}, {\"nombre\": \"Azúcar\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 5}, {\"nombre\": \"Salsa de tomate\", \"unidad\": \"g\", \"cantidad\": 120, \"id_materia\": 6}, {\"nombre\": \"Orégano\", \"unidad\": \"g\", \"cantidad\": 2, \"id_materia\": 7}, {\"nombre\": \"Queso mozzarella\", \"unidad\": \"g\", \"cantidad\": 200, \"id_materia\": 8}, {\"nombre\": \"Pepperoni\", \"unidad\": \"g\", \"cantidad\": 70, \"id_materia\": 9}]'),(93,8,1,'2026-04-15 00:02:12','INGREDIENTE_AGREGADO','Agregado: Champiñones — 60.0 g (0.0600 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}, {\"nombre\": \"Azúcar\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 5}, {\"nombre\": \"Salsa de tomate\", \"unidad\": \"g\", \"cantidad\": 120, \"id_materia\": 6}, {\"nombre\": \"Orégano\", \"unidad\": \"g\", \"cantidad\": 2, \"id_materia\": 7}, {\"nombre\": \"Queso mozzarella\", \"unidad\": \"g\", \"cantidad\": 200, \"id_materia\": 8}, {\"nombre\": \"Pepperoni\", \"unidad\": \"g\", \"cantidad\": 70, \"id_materia\": 9}, {\"nombre\": \"Jamón\", \"unidad\": \"g\", \"cantidad\": 70, \"id_materia\": 10}]'),(94,8,1,'2026-04-15 00:02:23','INGREDIENTE_AGREGADO','Agregado: Pimiento morrón — 50.0 g (0.0500 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}, {\"nombre\": \"Azúcar\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 5}, {\"nombre\": \"Salsa de tomate\", \"unidad\": \"g\", \"cantidad\": 120, \"id_materia\": 6}, {\"nombre\": \"Orégano\", \"unidad\": \"g\", \"cantidad\": 2, \"id_materia\": 7}, {\"nombre\": \"Queso mozzarella\", \"unidad\": \"g\", \"cantidad\": 200, \"id_materia\": 8}, {\"nombre\": \"Pepperoni\", \"unidad\": \"g\", \"cantidad\": 70, \"id_materia\": 9}, {\"nombre\": \"Jamón\", \"unidad\": \"g\", \"cantidad\": 70, \"id_materia\": 10}, {\"nombre\": \"Champiñones\", \"unidad\": \"g\", \"cantidad\": 60, \"id_materia\": 11}]'),(95,8,1,'2026-04-15 00:02:30','INGREDIENTE_AGREGADO','Agregado: Cebolla — 40.0 g (0.0400 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}, {\"nombre\": \"Azúcar\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 5}, {\"nombre\": \"Salsa de tomate\", \"unidad\": \"g\", \"cantidad\": 120, \"id_materia\": 6}, {\"nombre\": \"Orégano\", \"unidad\": \"g\", \"cantidad\": 2, \"id_materia\": 7}, {\"nombre\": \"Queso mozzarella\", \"unidad\": \"g\", \"cantidad\": 200, \"id_materia\": 8}, {\"nombre\": \"Pepperoni\", \"unidad\": \"g\", \"cantidad\": 70, \"id_materia\": 9}, {\"nombre\": \"Jamón\", \"unidad\": \"g\", \"cantidad\": 70, \"id_materia\": 10}, {\"nombre\": \"Champiñones\", \"unidad\": \"g\", \"cantidad\": 60, \"id_materia\": 11}, {\"nombre\": \"Pimiento morrón\", \"unidad\": \"g\", \"cantidad\": 50, \"id_materia\": 12}]'),(96,9,1,'2026-04-15 00:07:40','INGREDIENTE_AGREGADO','Agregado: Harina de trigo — 250.0 g (0.2500 kg en BD)','[]'),(97,9,1,'2026-04-15 00:07:51','INGREDIENTE_AGREGADO','Agregado: Agua — 160.0 ml (0.1600 lt en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}]'),(98,9,1,'2026-04-15 00:07:57','INGREDIENTE_AGREGADO','Agregado: Levadura seca — 4.0 g (0.0040 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}]'),(99,9,1,'2026-04-15 00:08:04','INGREDIENTE_AGREGADO','Agregado: Sal — 5.0 g (0.0050 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}]'),(100,9,1,'2026-04-15 00:08:12','INGREDIENTE_AGREGADO','Agregado: Aceite de oliva — 15.0 ml (0.0150 lt en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}]'),(101,9,1,'2026-04-15 00:08:25','INGREDIENTE_AGREGADO','Agregado: Azúcar — 5.0 g (0.0050 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}]'),(102,9,1,'2026-04-15 00:08:33','INGREDIENTE_AGREGADO','Agregado: Salsa de tomate — 120.0 g (0.1200 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}, {\"nombre\": \"Azúcar\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 5}]'),(103,9,1,'2026-04-15 00:08:46','INGREDIENTE_AGREGADO','Agregado: Orégano — 2.0 g (0.0020 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}, {\"nombre\": \"Azúcar\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 5}, {\"nombre\": \"Salsa de tomate\", \"unidad\": \"g\", \"cantidad\": 120, \"id_materia\": 6}]'),(104,9,1,'2026-04-15 00:08:53','INGREDIENTE_AGREGADO','Agregado: Queso mozzarella — 200.0 g (0.2000 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}, {\"nombre\": \"Azúcar\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 5}, {\"nombre\": \"Salsa de tomate\", \"unidad\": \"g\", \"cantidad\": 120, \"id_materia\": 6}, {\"nombre\": \"Orégano\", \"unidad\": \"g\", \"cantidad\": 2, \"id_materia\": 7}]'),(105,9,1,'2026-04-15 00:09:00','INGREDIENTE_AGREGADO','Agregado: Tocino — 100.0 g (0.1000 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}, {\"nombre\": \"Azúcar\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 5}, {\"nombre\": \"Salsa de tomate\", \"unidad\": \"g\", \"cantidad\": 120, \"id_materia\": 6}, {\"nombre\": \"Orégano\", \"unidad\": \"g\", \"cantidad\": 2, \"id_materia\": 7}, {\"nombre\": \"Queso mozzarella\", \"unidad\": \"g\", \"cantidad\": 200, \"id_materia\": 8}]'),(106,9,1,'2026-04-15 00:09:09','INGREDIENTE_AGREGADO','Agregado: Chile jalapeño — 50.0 g (0.0500 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}, {\"nombre\": \"Azúcar\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 5}, {\"nombre\": \"Salsa de tomate\", \"unidad\": \"g\", \"cantidad\": 120, \"id_materia\": 6}, {\"nombre\": \"Orégano\", \"unidad\": \"g\", \"cantidad\": 2, \"id_materia\": 7}, {\"nombre\": \"Queso mozzarella\", \"unidad\": \"g\", \"cantidad\": 200, \"id_materia\": 8}, {\"nombre\": \"Tocino\", \"unidad\": \"g\", \"cantidad\": 100, \"id_materia\": 16}]'),(107,10,1,'2026-04-15 00:11:10','INGREDIENTE_AGREGADO','Agregado: Harina de trigo — 250.0 g (0.2500 kg en BD)','[]'),(108,10,1,'2026-04-15 00:11:25','INGREDIENTE_AGREGADO','Agregado: Agua — 160.0 ml (0.1600 lt en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}]'),(109,10,1,'2026-04-15 00:11:33','INGREDIENTE_AGREGADO','Agregado: Levadura seca — 4.0 g (0.0040 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}]'),(110,10,1,'2026-04-15 00:11:40','INGREDIENTE_AGREGADO','Agregado: Sal — 5.0 g (0.0050 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}]'),(111,10,1,'2026-04-15 00:11:49','INGREDIENTE_AGREGADO','Agregado: Aceite de oliva — 15.0 g (0.0150 lt en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}]'),(112,10,1,'2026-04-15 00:11:59','INGREDIENTE_ELIMINADO','Eliminado detalle 109','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}]'),(113,10,1,'2026-04-15 00:12:07','INGREDIENTE_AGREGADO','Agregado: Aceite de oliva — 15.0 g (0.0150 lt en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}]'),(114,10,1,'2026-04-15 00:12:16','INGREDIENTE_ELIMINADO','Eliminado detalle 110','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}]'),(115,10,1,'2026-04-15 00:12:29','INGREDIENTE_AGREGADO','Agregado: Aceite de oliva — 15.0 ml (0.0150 lt en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}]'),(116,10,1,'2026-04-15 00:12:37','INGREDIENTE_AGREGADO','Agregado: Azúcar — 5.0 g (0.0050 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}]'),(117,10,1,'2026-04-15 00:12:54','INGREDIENTE_AGREGADO','Agregado: Salsa de tomate — 120.0 g (0.1200 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}, {\"nombre\": \"Azúcar\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 5}]'),(118,10,1,'2026-04-15 00:13:07','INGREDIENTE_AGREGADO','Agregado: Orégano — 2.0 g (0.0020 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}, {\"nombre\": \"Azúcar\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 5}, {\"nombre\": \"Salsa de tomate\", \"unidad\": \"g\", \"cantidad\": 120, \"id_materia\": 6}]'),(119,10,1,'2026-04-15 00:14:55','INGREDIENTE_AGREGADO','Agregado: Queso mozzarella — 200.0 g (0.2000 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}, {\"nombre\": \"Azúcar\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 5}, {\"nombre\": \"Salsa de tomate\", \"unidad\": \"g\", \"cantidad\": 120, \"id_materia\": 6}, {\"nombre\": \"Orégano\", \"unidad\": \"g\", \"cantidad\": 2, \"id_materia\": 7}]'),(120,10,1,'2026-04-15 00:15:05','INGREDIENTE_AGREGADO','Agregado: Pimiento morrón — 80.0 g (0.0800 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}, {\"nombre\": \"Azúcar\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 5}, {\"nombre\": \"Salsa de tomate\", \"unidad\": \"g\", \"cantidad\": 120, \"id_materia\": 6}, {\"nombre\": \"Orégano\", \"unidad\": \"g\", \"cantidad\": 2, \"id_materia\": 7}, {\"nombre\": \"Queso mozzarella\", \"unidad\": \"g\", \"cantidad\": 200, \"id_materia\": 8}]'),(121,10,1,'2026-04-15 00:15:12','INGREDIENTE_AGREGADO','Agregado: Champiñones — 80.0 g (0.0800 kg en BD)','[{\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 250, \"id_materia\": 1}, {\"nombre\": \"Agua\", \"unidad\": \"ml\", \"cantidad\": 160, \"id_materia\": 17}, {\"nombre\": \"Levadura seca\", \"unidad\": \"g\", \"cantidad\": 4, \"id_materia\": 2}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 3}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 15, \"id_materia\": 4}, {\"nombre\": \"Azúcar\", \"unidad\": \"g\", \"cantidad\": 5, \"id_materia\": 5}, {\"nombre\": \"Salsa de tomate\", \"unidad\": \"g\", \"cantidad\": 120, \"id_materia\": 6}, {\"nombre\": \"Orégano\", \"unidad\": \"g\", \"cantidad\": 2, \"id_materia\": 7}, {\"nombre\": \"Queso mozzarella\", \"unidad\": \"g\", \"cantidad\": 200, \"id_materia\": 8}, {\"nombre\": \"Pimiento morrón\", \"unidad\": \"g\", \"cantidad\": 80, \"id_materia\": 12}]'),(122,11,1,'2026-04-16 15:33:14','INGREDIENTE_AGREGADO','Agregado: Papa precocida congelada — 200.0 g (0.2000 kg en BD)','[]'),(123,11,1,'2026-04-16 15:33:31','INGREDIENTE_AGREGADO','Agregado: Sal — 3.0 g (0.0030 kg en BD)','[{\"nombre\": \"Papa precocida congelada\", \"unidad\": \"g\", \"cantidad\": 200, \"id_materia\": 20}]'),(124,12,1,'2026-04-16 15:34:49','INGREDIENTE_AGREGADO','Agregado: Aros de cebolla empanizados — 200.0 g (0.2000 kg en BD)','[]'),(125,11,1,'2026-04-16 16:00:07','INGREDIENTE_AGREGADO','Agregado: Aceite vegetal — 35.0 ml (0.0350 lt en BD)','[{\"nombre\": \"Papa precocida congelada\", \"unidad\": \"g\", \"cantidad\": 200, \"id_materia\": 20}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 3, \"id_materia\": 3}]'),(126,11,1,'2026-04-16 16:00:18','RECETA_EDITADA','Precio/rendimiento actualizado','[{\"nombre\": \"Papa precocida congelada\", \"unidad\": \"g\", \"cantidad\": 200, \"id_materia\": 20}, {\"nombre\": \"Sal\", \"unidad\": \"g\", \"cantidad\": 3, \"id_materia\": 3}, {\"nombre\": \"Aceite vegetal\", \"unidad\": \"ml\", \"cantidad\": 35, \"id_materia\": 25}]'),(127,12,1,'2026-04-16 16:00:42','INGREDIENTE_AGREGADO','Agregado: Aceite vegetal — 30.0 ml (0.0300 lt en BD)','[{\"nombre\": \"Aros de cebolla empanizados\", \"unidad\": \"g\", \"cantidad\": 200, \"id_materia\": 21}]'),(128,12,1,'2026-04-16 16:00:51','RECETA_EDITADA','Precio/rendimiento actualizado','[{\"nombre\": \"Aros de cebolla empanizados\", \"unidad\": \"g\", \"cantidad\": 200, \"id_materia\": 21}, {\"nombre\": \"Aceite vegetal\", \"unidad\": \"ml\", \"cantidad\": 30, \"id_materia\": 25}]'),(129,13,1,'2026-04-16 16:02:06','INGREDIENTE_AGREGADO','Agregado: Dedos de queso empanizados — 200.0 g (0.2000 kg en BD)','[]'),(130,13,1,'2026-04-16 16:02:18','INGREDIENTE_AGREGADO','Agregado: Aceite vegetal — 30.0 ml (0.0300 lt en BD)','[{\"nombre\": \"Dedos de queso empanizados\", \"unidad\": \"g\", \"cantidad\": 200, \"id_materia\": 22}]'),(131,13,1,'2026-04-16 16:03:00','INGREDIENTE_AGREGADO','Agregado: Aceite de oliva — 100.0 g (0.1000 lt en BD)','[{\"nombre\": \"Dedos de queso empanizados\", \"unidad\": \"g\", \"cantidad\": 200, \"id_materia\": 22}, {\"nombre\": \"Aceite vegetal\", \"unidad\": \"ml\", \"cantidad\": 30, \"id_materia\": 25}]'),(132,13,1,'2026-04-16 16:03:06','INGREDIENTE_ELIMINADO','Eliminado detalle 125','[{\"nombre\": \"Dedos de queso empanizados\", \"unidad\": \"g\", \"cantidad\": 200, \"id_materia\": 22}, {\"nombre\": \"Aceite vegetal\", \"unidad\": \"ml\", \"cantidad\": 30, \"id_materia\": 25}, {\"nombre\": \"Aceite de oliva\", \"unidad\": \"ml\", \"cantidad\": 100, \"id_materia\": 4}]'),(133,13,1,'2026-04-16 16:03:09','RECETA_EDITADA','Precio/rendimiento actualizado','[{\"nombre\": \"Dedos de queso empanizados\", \"unidad\": \"g\", \"cantidad\": 200, \"id_materia\": 22}, {\"nombre\": \"Aceite vegetal\", \"unidad\": \"ml\", \"cantidad\": 30, \"id_materia\": 25}]'),(134,14,1,'2026-04-16 16:04:03','INGREDIENTE_AGREGADO','Agregado: Jalapeños empanizados — 180.0 g (0.1800 kg en BD)','[]'),(135,14,1,'2026-04-16 16:04:19','INGREDIENTE_AGREGADO','Agregado: Aceite vegetal — 25.0 ml (0.0250 lt en BD)','[{\"nombre\": \"Jalapeños empanizados\", \"unidad\": \"g\", \"cantidad\": 180, \"id_materia\": 24}]'),(136,14,1,'2026-04-16 16:04:23','RECETA_EDITADA','Precio/rendimiento actualizado','[{\"nombre\": \"Jalapeños empanizados\", \"unidad\": \"g\", \"cantidad\": 180, \"id_materia\": 24}, {\"nombre\": \"Aceite vegetal\", \"unidad\": \"ml\", \"cantidad\": 25, \"id_materia\": 25}]'),(137,14,1,'2026-04-16 16:04:27','RECETA_EDITADA','Precio/rendimiento actualizado','[{\"nombre\": \"Jalapeños empanizados\", \"unidad\": \"g\", \"cantidad\": 180, \"id_materia\": 24}, {\"nombre\": \"Aceite vegetal\", \"unidad\": \"ml\", \"cantidad\": 25, \"id_materia\": 25}]'),(138,15,1,'2026-04-16 17:27:12','INGREDIENTE_AGREGADO','Agregado: Champiñones — 200.0 g (0.2000 kg en BD)','[]'),(139,15,1,'2026-04-16 17:27:42','INGREDIENTE_AGREGADO','Agregado: Cebolla — 200.0 ml (0.2000 kg en BD)','[{\"nombre\": \"Champiñones\", \"unidad\": \"g\", \"cantidad\": 200, \"id_materia\": 11}]'),(140,15,1,'2026-04-16 17:28:47','INGREDIENTE_AGREGADO','Agregado: Harina de trigo — 200.0 g (0.2000 kg en BD)','[{\"nombre\": \"Champiñones\", \"unidad\": \"g\", \"cantidad\": 200, \"id_materia\": 11}, {\"nombre\": \"Cebolla\", \"unidad\": \"g\", \"cantidad\": 200, \"id_materia\": 14}]'),(141,15,1,'2026-04-16 17:29:30','RECETA_EDITADA','Precio/rendimiento actualizado','[{\"nombre\": \"Champiñones\", \"unidad\": \"g\", \"cantidad\": 200, \"id_materia\": 11}, {\"nombre\": \"Cebolla\", \"unidad\": \"g\", \"cantidad\": 200, \"id_materia\": 14}, {\"nombre\": \"Harina de trigo\", \"unidad\": \"g\", \"cantidad\": 200, \"id_materia\": 1}]');
/*!40000 ALTER TABLE `receta_historial` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `repartidor`
--

DROP TABLE IF EXISTS `repartidor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `repartidor` (
  `id_repartidor` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `vehiculo` varchar(50) DEFAULT NULL,
  `disponible` tinyint(1) DEFAULT '1',
  `activo` tinyint(1) DEFAULT '1',
  `fecha_registro` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_repartidor`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `repartidor`
--

LOCK TABLES `repartidor` WRITE;
/*!40000 ALTER TABLE `repartidor` DISABLE KEYS */;
INSERT INTO `repartidor` VALUES (1,'Miguel Ángel Torres','4771123344','Motocicleta',1,1,'2026-04-15 00:21:07'),(2,'Luis Fernando Ramírez','4772234455','Motocicleta',1,1,'2026-04-15 00:21:32'),(3,'Jorge Hernández','4773345566','Motocicleta',1,1,'2026-04-15 00:21:52');
/*!40000 ALTER TABLE `repartidor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rol`
--

DROP TABLE IF EXISTS `rol`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rol` (
  `id_rol` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  `descripcion` varchar(255) DEFAULT NULL,
  `activo` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id_rol`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rol`
--

LOCK TABLES `rol` WRITE;
/*!40000 ALTER TABLE `rol` DISABLE KEYS */;
INSERT INTO `rol` VALUES (1,'ADMINISTRADOR','Control total del sistema',1),(2,'PRODUCCION','Gestión de órdenes de producción',1),(3,'VENTAS','Registro de pedidos y ventas',1);
/*!40000 ALTER TABLE `rol` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `salida_efectivo`
--

DROP TABLE IF EXISTS `salida_efectivo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `salida_efectivo` (
  `id_salida` int NOT NULL AUTO_INCREMENT,
  `concepto` varchar(255) NOT NULL,
  `monto` decimal(10,2) NOT NULL,
  `fecha` datetime DEFAULT CURRENT_TIMESTAMP,
  `id_usuario` int DEFAULT NULL,
  `id_proveedor` int DEFAULT NULL,
  PRIMARY KEY (`id_salida`),
  KEY `id_usuario` (`id_usuario`),
  KEY `id_proveedor` (`id_proveedor`),
  KEY `idx_salida_fecha` (`fecha`),
  CONSTRAINT `salida_efectivo_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`),
  CONSTRAINT `salida_efectivo_ibfk_2` FOREIGN KEY (`id_proveedor`) REFERENCES `proveedor` (`id_proveedor`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `salida_efectivo`
--

LOCK TABLES `salida_efectivo` WRITE;
/*!40000 ALTER TABLE `salida_efectivo` DISABLE KEYS */;
/*!40000 ALTER TABLE `salida_efectivo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `solicitud_produccion`
--

DROP TABLE IF EXISTS `solicitud_produccion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `solicitud_produccion` (
  `id_solicitud` int NOT NULL AUTO_INCREMENT,
  `id_producto` int NOT NULL,
  `cantidad` int NOT NULL,
  `estado` enum('PENDIENTE','ATENDIDA','CANCELADA') DEFAULT 'PENDIENTE',
  `fecha` datetime DEFAULT CURRENT_TIMESTAMP,
  `id_orden` int DEFAULT NULL,
  `id_usuario` int DEFAULT NULL,
  PRIMARY KEY (`id_solicitud`),
  KEY `id_producto` (`id_producto`),
  KEY `id_orden` (`id_orden`),
  KEY `id_usuario` (`id_usuario`),
  KEY `idx_solicitud_estado` (`estado`),
  CONSTRAINT `solicitud_produccion_ibfk_1` FOREIGN KEY (`id_producto`) REFERENCES `producto` (`id_producto`),
  CONSTRAINT `solicitud_produccion_ibfk_2` FOREIGN KEY (`id_orden`) REFERENCES `orden_produccion` (`id_orden`),
  CONSTRAINT `solicitud_produccion_ibfk_3` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `solicitud_produccion`
--

LOCK TABLES `solicitud_produccion` WRITE;
/*!40000 ALTER TABLE `solicitud_produccion` DISABLE KEYS */;
INSERT INTO `solicitud_produccion` VALUES (1,2,30,'ATENDIDA','2026-04-15 18:04:03',3,3),(2,7,50,'ATENDIDA','2026-04-16 02:30:58',9,3),(3,5,10,'ATENDIDA','2026-04-16 16:25:49',16,3);
/*!40000 ALTER TABLE `solicitud_produccion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `unidades_medida`
--

DROP TABLE IF EXISTS `unidades_medida`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `unidades_medida` (
  `id_unidad` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  `abreviatura` varchar(10) NOT NULL,
  PRIMARY KEY (`id_unidad`),
  UNIQUE KEY `abreviatura` (`abreviatura`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `unidades_medida`
--

LOCK TABLES `unidades_medida` WRITE;
/*!40000 ALTER TABLE `unidades_medida` DISABLE KEYS */;
/*!40000 ALTER TABLE `unidades_medida` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuario`
--

DROP TABLE IF EXISTS `usuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuario` (
  `id_usuario` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `intentos_fallidos` int DEFAULT '0',
  `bloqueado` tinyint(1) DEFAULT '0',
  `ultimo_acceso` datetime DEFAULT NULL,
  `id_rol` int NOT NULL,
  `activo` tinyint(1) DEFAULT '1',
  `fecha_creacion` datetime DEFAULT CURRENT_TIMESTAMP,
  `session_token` varchar(64) DEFAULT NULL,
  PRIMARY KEY (`id_usuario`),
  UNIQUE KEY `username` (`username`),
  KEY `id_rol` (`id_rol`),
  CONSTRAINT `usuario_ibfk_1` FOREIGN KEY (`id_rol`) REFERENCES `rol` (`id_rol`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuario`
--

LOCK TABLES `usuario` WRITE;
/*!40000 ALTER TABLE `usuario` DISABLE KEYS */;
INSERT INTO `usuario` VALUES (1,'Carlos López','Carlos','scrypt:32768:8:1$yMWwHb4ElgitcFSH$9ed00f592e012d780f48f435d61b4250818a5a9496dd962e78331bd534eff2dae0db54b85565a9a6a08d7578ff6ffe85e4eff3584b89283e905a6f389c3f6c32',0,0,'2026-04-17 15:37:20',1,1,'2026-04-14 14:52:15','8398cd9c1d09c4de2b217b0216208894e15a5a06307633a5b51d3dd3f88351ca'),(2,' Cristopher Ramírez','Cristo','scrypt:32768:8:1$3cpjhKuzN6QW5UQn$ab050729e12d84a81b421c00ed6fffa5c5fe5454e70330a49d044af795ce5f3ab231850e305333355382f1c0aa33eae21ce9da49fab8b2615373881d31509f98',0,0,'2026-04-16 17:30:23',2,1,'2026-04-14 14:55:53','4111d23af0729266c435d0df7660d97f4d6eef49c796bf9e4137044ab4464b3d'),(3,'Daniel Nachez','Dany','scrypt:32768:8:1$idZOjYIhso2Uooss$8d01048d3be800f5ddcbe5903827b43b96f95e8fe112664532e023788258c637d713b621f05063bbba99e9063c5e612ec276337996b668305b82ce8470c84a6a',0,0,'2026-04-16 17:39:12',3,1,'2026-04-14 14:57:42',NULL);
/*!40000 ALTER TABLE `usuario` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `tr_usuario_bloqueo` BEFORE UPDATE ON `usuario` FOR EACH ROW BEGIN
    IF NEW.intentos_fallidos >= 5 THEN
        SET NEW.bloqueado = 1;
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Temporary view structure for view `vw_alertas_insumos`
--

DROP TABLE IF EXISTS `vw_alertas_insumos`;
/*!50001 DROP VIEW IF EXISTS `vw_alertas_insumos`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_alertas_insumos` AS SELECT 
 1 AS `nombre`,
 1 AS `stock_actual`,
 1 AS `stock_minimo`,
 1 AS `unidad_base`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_costo_producto`
--

DROP TABLE IF EXISTS `vw_costo_producto`;
/*!50001 DROP VIEW IF EXISTS `vw_costo_producto`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_costo_producto` AS SELECT 
 1 AS `id_producto`,
 1 AS `nombre`,
 1 AS `costo_produccion`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_costo_utilidad_completa`
--

DROP TABLE IF EXISTS `vw_costo_utilidad_completa`;
/*!50001 DROP VIEW IF EXISTS `vw_costo_utilidad_completa`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_costo_utilidad_completa` AS SELECT 
 1 AS `id_producto`,
 1 AS `nombre`,
 1 AS `precio_venta`,
 1 AS `costo_produccion`,
 1 AS `utilidad_unitaria`,
 1 AS `margen_porcentaje`,
 1 AS `unidades_vendidas_total`,
 1 AS `utilidad_total_acumulada`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_dashboard_general`
--

DROP TABLE IF EXISTS `vw_dashboard_general`;
/*!50001 DROP VIEW IF EXISTS `vw_dashboard_general`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_dashboard_general` AS SELECT 
 1 AS `total_ingresos`,
 1 AS `total_pedidos`,
 1 AS `total_clientes`,
 1 AS `total_productos`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_dashboard_hoy`
--

DROP TABLE IF EXISTS `vw_dashboard_hoy`;
/*!50001 DROP VIEW IF EXISTS `vw_dashboard_hoy`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_dashboard_hoy` AS SELECT 
 1 AS `ventas_hoy`,
 1 AS `pedidos_hoy`,
 1 AS `insumos_en_minimo`,
 1 AS `utilidad_hoy`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_dashboard_stats`
--

DROP TABLE IF EXISTS `vw_dashboard_stats`;
/*!50001 DROP VIEW IF EXISTS `vw_dashboard_stats`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_dashboard_stats` AS SELECT 
 1 AS `ventas_hoy`,
 1 AS `pedidos_hoy`,
 1 AS `insumos_en_minimo`,
 1 AS `utilidad_hoy`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_detalle_compra`
--

DROP TABLE IF EXISTS `vw_detalle_compra`;
/*!50001 DROP VIEW IF EXISTS `vw_detalle_compra`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_detalle_compra` AS SELECT 
 1 AS `id_detalle_compra`,
 1 AS `id_compra`,
 1 AS `materia`,
 1 AS `unidad_base`,
 1 AS `cantidad_comprada`,
 1 AS `unidad_compra`,
 1 AS `equivalencia_unidad_base`,
 1 AS `cantidad_base`,
 1 AS `costo_unitario`,
 1 AS `subtotal`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_detalle_pedido_items`
--

DROP TABLE IF EXISTS `vw_detalle_pedido_items`;
/*!50001 DROP VIEW IF EXISTS `vw_detalle_pedido_items`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_detalle_pedido_items` AS SELECT 
 1 AS `id_detalle`,
 1 AS `id_pedido`,
 1 AS `cantidad`,
 1 AS `precio_unitario`,
 1 AS `subtotal_linea`,
 1 AS `producto`,
 1 AS `id_producto`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_detalle_pedido_online`
--

DROP TABLE IF EXISTS `vw_detalle_pedido_online`;
/*!50001 DROP VIEW IF EXISTS `vw_detalle_pedido_online`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_detalle_pedido_online` AS SELECT 
 1 AS `id_pedido_online`,
 1 AS `cantidad`,
 1 AS `precio_unitario`,
 1 AS `nombre`,
 1 AS `imagen_url`,
 1 AS `subtotal_linea`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_entregas_activas`
--

DROP TABLE IF EXISTS `vw_entregas_activas`;
/*!50001 DROP VIEW IF EXISTS `vw_entregas_activas`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_entregas_activas` AS SELECT 
 1 AS `id_pedido_online`,
 1 AS `id`,
 1 AS `folio`,
 1 AS `cliente_nombre`,
 1 AS `cliente_telefono`,
 1 AS `direccion_envio`,
 1 AS `estatus`,
 1 AS `fecha_pedido`,
 1 AS `fecha_asignacion`,
 1 AS `id_repartidor`,
 1 AS `repartidor`,
 1 AS `vehiculo`,
 1 AS `minutos_espera`,
 1 AS `alerta_sin_asignar`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_finanzas_salidas_hoy`
--

DROP TABLE IF EXISTS `vw_finanzas_salidas_hoy`;
/*!50001 DROP VIEW IF EXISTS `vw_finanzas_salidas_hoy`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_finanzas_salidas_hoy` AS SELECT 
 1 AS `id_salida`,
 1 AS `concepto`,
 1 AS `monto`,
 1 AS `fecha`,
 1 AS `proveedor`,
 1 AS `registrado_por`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_historial_detalle`
--

DROP TABLE IF EXISTS `vw_historial_detalle`;
/*!50001 DROP VIEW IF EXISTS `vw_historial_detalle`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_historial_detalle` AS SELECT 
 1 AS `id_pedido`,
 1 AS `id_cliente`,
 1 AS `producto`,
 1 AS `cantidad`,
 1 AS `precio_unitario`,
 1 AS `subtotal_linea`,
 1 AS `canal`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_historial_pedidos`
--

DROP TABLE IF EXISTS `vw_historial_pedidos`;
/*!50001 DROP VIEW IF EXISTS `vw_historial_pedidos`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_historial_pedidos` AS SELECT 
 1 AS `id_pedido`,
 1 AS `id_cliente`,
 1 AS `folio`,
 1 AS `estado`,
 1 AS `subtotal`,
 1 AS `iva`,
 1 AS `total`,
 1 AS `fecha`,
 1 AS `canal`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_ingrediente_existe`
--

DROP TABLE IF EXISTS `vw_ingrediente_existe`;
/*!50001 DROP VIEW IF EXISTS `vw_ingrediente_existe`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_ingrediente_existe` AS SELECT 
 1 AS `id_receta`,
 1 AS `id_materia`,
 1 AS `id_detalle_receta`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_inventario_materia_prima`
--

DROP TABLE IF EXISTS `vw_inventario_materia_prima`;
/*!50001 DROP VIEW IF EXISTS `vw_inventario_materia_prima`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_inventario_materia_prima` AS SELECT 
 1 AS `id_materia`,
 1 AS `nombre`,
 1 AS `unidad_base`,
 1 AS `stock_actual`,
 1 AS `stock_minimo`,
 1 AS `costo_unitario`,
 1 AS `porcentaje_merma`,
 1 AS `estado_stock`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_inventario_producto`
--

DROP TABLE IF EXISTS `vw_inventario_producto`;
/*!50001 DROP VIEW IF EXISTS `vw_inventario_producto`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_inventario_producto` AS SELECT 
 1 AS `id_producto`,
 1 AS `nombre`,
 1 AS `descripcion`,
 1 AS `precio`,
 1 AS `stock_actual`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_inventario_producto_terminado`
--

DROP TABLE IF EXISTS `vw_inventario_producto_terminado`;
/*!50001 DROP VIEW IF EXISTS `vw_inventario_producto_terminado`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_inventario_producto_terminado` AS SELECT 
 1 AS `id_producto`,
 1 AS `nombre`,
 1 AS `descripcion`,
 1 AS `precio`,
 1 AS `stock_actual`,
 1 AS `activo`,
 1 AS `ultima_entrada`,
 1 AS `ultimo_descuento`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_listado_clientes`
--

DROP TABLE IF EXISTS `vw_listado_clientes`;
/*!50001 DROP VIEW IF EXISTS `vw_listado_clientes`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_listado_clientes` AS SELECT 
 1 AS `id_cliente`,
 1 AS `nombre`,
 1 AS `telefono`,
 1 AS `correo`,
 1 AS `activo`,
 1 AS `fecha_registro`,
 1 AS `total_pedidos`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_listado_compras`
--

DROP TABLE IF EXISTS `vw_listado_compras`;
/*!50001 DROP VIEW IF EXISTS `vw_listado_compras`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_listado_compras` AS SELECT 
 1 AS `id_compra`,
 1 AS `folio`,
 1 AS `fecha`,
 1 AS `estado`,
 1 AS `costo_total`,
 1 AS `proveedor`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_listado_materias_primas`
--

DROP TABLE IF EXISTS `vw_listado_materias_primas`;
/*!50001 DROP VIEW IF EXISTS `vw_listado_materias_primas`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_listado_materias_primas` AS SELECT 
 1 AS `id_materia`,
 1 AS `nombre`,
 1 AS `unidad_base`,
 1 AS `stock_actual`,
 1 AS `stock_minimo`,
 1 AS `costo_unitario`,
 1 AS `porcentaje_merma`,
 1 AS `activo`,
 1 AS `estado_stock`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_listado_proveedores`
--

DROP TABLE IF EXISTS `vw_listado_proveedores`;
/*!50001 DROP VIEW IF EXISTS `vw_listado_proveedores`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_listado_proveedores` AS SELECT 
 1 AS `id_proveedor`,
 1 AS `nombre`,
 1 AS `telefono`,
 1 AS `correo`,
 1 AS `insumos_suministra`,
 1 AS `activo`,
 1 AS `fecha_registro`,
 1 AS `compras_activas`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_menu_online`
--

DROP TABLE IF EXISTS `vw_menu_online`;
/*!50001 DROP VIEW IF EXISTS `vw_menu_online`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_menu_online` AS SELECT 
 1 AS `id_item`,
 1 AS `nombre`,
 1 AS `descripcion`,
 1 AS `categoria`,
 1 AS `precio_online`,
 1 AS `imagen_url`,
 1 AS `visible_online`,
 1 AS `activo`,
 1 AS `id_producto`,
 1 AS `stock_actual`,
 1 AS `costo_produccion`,
 1 AS `precio_bajo_costo`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_movimientos_inventario`
--

DROP TABLE IF EXISTS `vw_movimientos_inventario`;
/*!50001 DROP VIEW IF EXISTS `vw_movimientos_inventario`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_movimientos_inventario` AS SELECT 
 1 AS `id`,
 1 AS `fecha`,
 1 AS `tipo`,
 1 AS `cantidad`,
 1 AS `motivo`,
 1 AS `producto`,
 1 AS `id_producto`,
 1 AS `usuario`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_orden_detalle`
--

DROP TABLE IF EXISTS `vw_orden_detalle`;
/*!50001 DROP VIEW IF EXISTS `vw_orden_detalle`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_orden_detalle` AS SELECT 
 1 AS `id_orden`,
 1 AS `folio`,
 1 AS `id_receta`,
 1 AS `id_producto`,
 1 AS `cantidad`,
 1 AS `estado`,
 1 AS `fecha_creacion`,
 1 AS `activo`,
 1 AS `id_usuario`,
 1 AS `usuario_nombre`,
 1 AS `producto_nombre`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_orden_ingredientes`
--

DROP TABLE IF EXISTS `vw_orden_ingredientes`;
/*!50001 DROP VIEW IF EXISTS `vw_orden_ingredientes`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_orden_ingredientes` AS SELECT 
 1 AS `id_orden`,
 1 AS `orden_cantidad`,
 1 AS `id_receta`,
 1 AS `nombre_materia`,
 1 AS `unidad_base`,
 1 AS `cantidad_unitaria`,
 1 AS `cantidad_total`,
 1 AS `porcentaje_merma`,
 1 AS `cantidad_con_merma`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_orden_ultimo_folio`
--

DROP TABLE IF EXISTS `vw_orden_ultimo_folio`;
/*!50001 DROP VIEW IF EXISTS `vw_orden_ultimo_folio`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_orden_ultimo_folio` AS SELECT 
 1 AS `folio`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_orden_verificar_stock`
--

DROP TABLE IF EXISTS `vw_orden_verificar_stock`;
/*!50001 DROP VIEW IF EXISTS `vw_orden_verificar_stock`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_orden_verificar_stock` AS SELECT 
 1 AS `id_receta`,
 1 AS `nombre`,
 1 AS `unidad_base`,
 1 AS `stock_actual`,
 1 AS `cantidad_por_unidad`,
 1 AS `porcentaje_merma`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_ordenes_contadores`
--

DROP TABLE IF EXISTS `vw_ordenes_contadores`;
/*!50001 DROP VIEW IF EXISTS `vw_ordenes_contadores`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_ordenes_contadores` AS SELECT 
 1 AS `PENDIENTE`,
 1 AS `EN_PROCESO`,
 1 AS `COMPLETADA`,
 1 AS `CANCELADA`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_ordenes_disponibles`
--

DROP TABLE IF EXISTS `vw_ordenes_disponibles`;
/*!50001 DROP VIEW IF EXISTS `vw_ordenes_disponibles`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_ordenes_disponibles` AS SELECT 
 1 AS `id_orden`,
 1 AS `folio`,
 1 AS `producto`,
 1 AS `estado`,
 1 AS `cantidad`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_ordenes_listar`
--

DROP TABLE IF EXISTS `vw_ordenes_listar`;
/*!50001 DROP VIEW IF EXISTS `vw_ordenes_listar`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_ordenes_listar` AS SELECT 
 1 AS `id_orden`,
 1 AS `folio`,
 1 AS `estado`,
 1 AS `cantidad`,
 1 AS `fecha_creacion`,
 1 AS `producto`,
 1 AS `es_automatica`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_ordenes_produccion_pendientes_auto`
--

DROP TABLE IF EXISTS `vw_ordenes_produccion_pendientes_auto`;
/*!50001 DROP VIEW IF EXISTS `vw_ordenes_produccion_pendientes_auto`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_ordenes_produccion_pendientes_auto` AS SELECT 
 1 AS `id_orden`,
 1 AS `folio`,
 1 AS `estado`,
 1 AS `cantidad`,
 1 AS `fecha_creacion`,
 1 AS `producto`,
 1 AS `es_automatica`,
 1 AS `stock_actual`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_pedidos_detalle`
--

DROP TABLE IF EXISTS `vw_pedidos_detalle`;
/*!50001 DROP VIEW IF EXISTS `vw_pedidos_detalle`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_pedidos_detalle` AS SELECT 
 1 AS `id_pedido`,
 1 AS `estado`,
 1 AS `subtotal`,
 1 AS `impuestos`,
 1 AS `total`,
 1 AS `fecha`,
 1 AS `cliente`,
 1 AS `vendedor`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_pedidos_online`
--

DROP TABLE IF EXISTS `vw_pedidos_online`;
/*!50001 DROP VIEW IF EXISTS `vw_pedidos_online`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_pedidos_online` AS SELECT 
 1 AS `id`,
 1 AS `folio`,
 1 AS `cliente_nombre`,
 1 AS `cliente_telefono`,
 1 AS `direccion_envio`,
 1 AS `tipo_entrega`,
 1 AS `estatus`,
 1 AS `total`,
 1 AS `fecha_pedido`,
 1 AS `fecha_asignacion`,
 1 AS `fecha_entrega`,
 1 AS `repartidor`,
 1 AS `responsable`,
 1 AS `minutos_espera`,
 1 AS `productos`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_pedidos_online_contadores`
--

DROP TABLE IF EXISTS `vw_pedidos_online_contadores`;
/*!50001 DROP VIEW IF EXISTS `vw_pedidos_online_contadores`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_pedidos_online_contadores` AS SELECT 
 1 AS `NUEVO`,
 1 AS `PREPARANDO`,
 1 AS `EN_CAMINO`,
 1 AS `ENTREGADO`,
 1 AS `CANCELADO`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_pedidos_sucursal`
--

DROP TABLE IF EXISTS `vw_pedidos_sucursal`;
/*!50001 DROP VIEW IF EXISTS `vw_pedidos_sucursal`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_pedidos_sucursal` AS SELECT 
 1 AS `id_pedido`,
 1 AS `folio`,
 1 AS `mesa`,
 1 AS `canal`,
 1 AS `estado`,
 1 AS `subtotal`,
 1 AS `impuestos`,
 1 AS `total`,
 1 AS `fecha`,
 1 AS `tipo_entrega`,
 1 AS `cliente`,
 1 AS `cliente_email`,
 1 AS `cliente_telefono`,
 1 AS `vendedor`,
 1 AS `id_vendedor`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_productos_mas_vendidos`
--

DROP TABLE IF EXISTS `vw_productos_mas_vendidos`;
/*!50001 DROP VIEW IF EXISTS `vw_productos_mas_vendidos`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_productos_mas_vendidos` AS SELECT 
 1 AS `id_producto`,
 1 AS `nombre`,
 1 AS `total_vendido`,
 1 AS `total_ingresos`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_receta_ingredientes`
--

DROP TABLE IF EXISTS `vw_receta_ingredientes`;
/*!50001 DROP VIEW IF EXISTS `vw_receta_ingredientes`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_receta_ingredientes` AS SELECT 
 1 AS `id_receta`,
 1 AS `id_detalle_receta`,
 1 AS `nombre_materia`,
 1 AS `unidad_base`,
 1 AS `cantidad`,
 1 AS `costo_unitario`,
 1 AS `subtotal`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_receta_ordenes_activas`
--

DROP TABLE IF EXISTS `vw_receta_ordenes_activas`;
/*!50001 DROP VIEW IF EXISTS `vw_receta_ordenes_activas`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_receta_ordenes_activas` AS SELECT 
 1 AS `id_receta`,
 1 AS `total_ordenes_activas`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_receta_por_producto`
--

DROP TABLE IF EXISTS `vw_receta_por_producto`;
/*!50001 DROP VIEW IF EXISTS `vw_receta_por_producto`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_receta_por_producto` AS SELECT 
 1 AS `id_receta`,
 1 AS `id_producto`,
 1 AS `producto_nombre`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_receta_total_ingredientes`
--

DROP TABLE IF EXISTS `vw_receta_total_ingredientes`;
/*!50001 DROP VIEW IF EXISTS `vw_receta_total_ingredientes`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_receta_total_ingredientes` AS SELECT 
 1 AS `id_receta`,
 1 AS `total_ingredientes`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_recetas_activas`
--

DROP TABLE IF EXISTS `vw_recetas_activas`;
/*!50001 DROP VIEW IF EXISTS `vw_recetas_activas`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_recetas_activas` AS SELECT 
 1 AS `id_receta`,
 1 AS `id_producto`,
 1 AS `rendimiento`,
 1 AS `producto_nombre`,
 1 AS `descripcion`,
 1 AS `precio`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_recetas_listar`
--

DROP TABLE IF EXISTS `vw_recetas_listar`;
/*!50001 DROP VIEW IF EXISTS `vw_recetas_listar`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_recetas_listar` AS SELECT 
 1 AS `id_receta`,
 1 AS `id_producto`,
 1 AS `nombre`,
 1 AS `descripcion`,
 1 AS `precio`,
 1 AS `rendimiento`,
 1 AS `activo`,
 1 AS `total_ingredientes`,
 1 AS `costo_produccion`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_repartidores_disponibles`
--

DROP TABLE IF EXISTS `vw_repartidores_disponibles`;
/*!50001 DROP VIEW IF EXISTS `vw_repartidores_disponibles`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_repartidores_disponibles` AS SELECT 
 1 AS `id_repartidor`,
 1 AS `nombre`,
 1 AS `vehiculo`,
 1 AS `telefono`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_resumen_corte_hoy`
--

DROP TABLE IF EXISTS `vw_resumen_corte_hoy`;
/*!50001 DROP VIEW IF EXISTS `vw_resumen_corte_hoy`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_resumen_corte_hoy` AS SELECT 
 1 AS `total_ventas`,
 1 AS `total_salidas`,
 1 AS `num_pedidos`,
 1 AS `ticket_promedio`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_solicitud_por_id`
--

DROP TABLE IF EXISTS `vw_solicitud_por_id`;
/*!50001 DROP VIEW IF EXISTS `vw_solicitud_por_id`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_solicitud_por_id` AS SELECT 
 1 AS `id_solicitud`,
 1 AS `id_producto`,
 1 AS `cantidad`,
 1 AS `estado`,
 1 AS `fecha`,
 1 AS `id_orden`,
 1 AS `id_usuario`,
 1 AS `producto_nombre`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_solicitudes_listar`
--

DROP TABLE IF EXISTS `vw_solicitudes_listar`;
/*!50001 DROP VIEW IF EXISTS `vw_solicitudes_listar`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_solicitudes_listar` AS SELECT 
 1 AS `id_solicitud`,
 1 AS `producto`,
 1 AS `cantidad_solicitada`,
 1 AS `estado`,
 1 AS `fecha`,
 1 AS `solicitante`,
 1 AS `orden_folio`,
 1 AS `orden_estado`,
 1 AS `cantidad_producida`,
 1 AS `id_orden`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_top_productos_rango`
--

DROP TABLE IF EXISTS `vw_top_productos_rango`;
/*!50001 DROP VIEW IF EXISTS `vw_top_productos_rango`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_top_productos_rango` AS SELECT 
 1 AS `nombre`,
 1 AS `total_vendido`,
 1 AS `total_ingresos`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_usuarios`
--

DROP TABLE IF EXISTS `vw_usuarios`;
/*!50001 DROP VIEW IF EXISTS `vw_usuarios`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_usuarios` AS SELECT 
 1 AS `id_usuario`,
 1 AS `nombre_completo`,
 1 AS `nombre_usuario`,
 1 AS `activo`,
 1 AS `bloqueado`,
 1 AS `intentos_fallidos`,
 1 AS `ultimo_acceso`,
 1 AS `fecha_creacion`,
 1 AS `id_rol`,
 1 AS `rol_nombre`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_utilidad_producto`
--

DROP TABLE IF EXISTS `vw_utilidad_producto`;
/*!50001 DROP VIEW IF EXISTS `vw_utilidad_producto`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_utilidad_producto` AS SELECT 
 1 AS `id_producto`,
 1 AS `nombre`,
 1 AS `precio_venta`,
 1 AS `costo_produccion`,
 1 AS `utilidad_unitaria`,
 1 AS `margen_porcentaje`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_ventas_diarias`
--

DROP TABLE IF EXISTS `vw_ventas_diarias`;
/*!50001 DROP VIEW IF EXISTS `vw_ventas_diarias`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_ventas_diarias` AS SELECT 
 1 AS `fecha`,
 1 AS `total_ventas`,
 1 AS `cantidad_pedidos`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_ventas_mensuales`
--

DROP TABLE IF EXISTS `vw_ventas_mensuales`;
/*!50001 DROP VIEW IF EXISTS `vw_ventas_mensuales`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_ventas_mensuales` AS SELECT 
 1 AS `anio`,
 1 AS `mes`,
 1 AS `total_ventas`,
 1 AS `cantidad_pedidos`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_ventas_mensuales_rango`
--

DROP TABLE IF EXISTS `vw_ventas_mensuales_rango`;
/*!50001 DROP VIEW IF EXISTS `vw_ventas_mensuales_rango`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_ventas_mensuales_rango` AS SELECT 
 1 AS `anio`,
 1 AS `mes_numero`,
 1 AS `mes`,
 1 AS `total_ventas`,
 1 AS `cantidad_pedidos`*/;
SET character_set_client = @saved_cs_client;

--
-- Dumping events for database 'pizzeria'
--
/*!50106 SET @save_time_zone= @@TIME_ZONE */ ;
/*!50106 DROP EVENT IF EXISTS `ev_reporte_diario` */;
DELIMITER ;;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;;
/*!50003 SET character_set_client  = utf8mb4 */ ;;
/*!50003 SET character_set_results = utf8mb4 */ ;;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;;
/*!50003 SET @saved_time_zone      = @@time_zone */ ;;
/*!50003 SET time_zone             = 'SYSTEM' */ ;;
/*!50106 CREATE*/ /*!50117 DEFINER=`root`@`localhost`*/ /*!50106 EVENT `ev_reporte_diario` ON SCHEDULE EVERY 1 DAY STARTS '2026-03-26 23:59:00' ON COMPLETION NOT PRESERVE ENABLE DO BEGIN
    IF NOT EXISTS (SELECT 1 FROM corte_caja WHERE fecha = CURDATE()) THEN
        CALL sp_corte_caja_generar(CURDATE(), 1);
    END IF;
END */ ;;
/*!50003 SET time_zone             = @saved_time_zone */ ;;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;;
/*!50003 SET character_set_client  = @saved_cs_client */ ;;
/*!50003 SET character_set_results = @saved_cs_results */ ;;
/*!50003 SET collation_connection  = @saved_col_connection */ ;;
/*!50106 DROP EVENT IF EXISTS `ev_reset_intentos` */;;
DELIMITER ;;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;;
/*!50003 SET character_set_client  = utf8mb4 */ ;;
/*!50003 SET character_set_results = utf8mb4 */ ;;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;;
/*!50003 SET @saved_time_zone      = @@time_zone */ ;;
/*!50003 SET time_zone             = 'SYSTEM' */ ;;
/*!50106 CREATE*/ /*!50117 DEFINER=`root`@`localhost`*/ /*!50106 EVENT `ev_reset_intentos` ON SCHEDULE EVERY 1 DAY STARTS '2026-04-01 03:00:00' ON COMPLETION NOT PRESERVE ENABLE DO BEGIN
    UPDATE usuario
    SET intentos_fallidos = 0, bloqueado = 0
    WHERE bloqueado = 1;
END */ ;;
/*!50003 SET time_zone             = @saved_time_zone */ ;;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;;
/*!50003 SET character_set_client  = @saved_cs_client */ ;;
/*!50003 SET character_set_results = @saved_cs_results */ ;;
/*!50003 SET collation_connection  = @saved_col_connection */ ;;
DELIMITER ;
/*!50106 SET TIME_ZONE= @save_time_zone */ ;

--
-- Dumping routines for database 'pizzeria'
--
/*!50003 DROP PROCEDURE IF EXISTS `sp_ajuste_inventario` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ajuste_inventario`(
    IN p_id_producto INT,
    IN p_tipo        VARCHAR(10),
    IN p_cantidad    INT,
    IN p_motivo      VARCHAR(200),
    IN p_id_usuario  INT
)
BEGIN
    DECLARE v_stock_actual INT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    SELECT stock_actual INTO v_stock_actual
    FROM producto
    WHERE id_producto = p_id_producto
    FOR UPDATE;

    IF p_tipo = 'SALIDA' AND v_stock_actual - p_cantidad < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El ajuste dejaría el stock en valores negativos.';
    END IF;

    UPDATE producto
    SET stock_actual = CASE
        WHEN p_tipo = 'ENTRADA' THEN stock_actual + p_cantidad
        ELSE stock_actual - p_cantidad
    END
    WHERE id_producto = p_id_producto;

    INSERT INTO movimiento_inventario(id_producto, tipo, cantidad, motivo, id_usuario)
    VALUES(p_id_producto, p_tipo, p_cantidad, p_motivo, p_id_usuario);

    COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_alertas_insumos` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_alertas_insumos`()
BEGIN
    SELECT nombre, stock_actual, stock_minimo, unidad_base
    FROM vw_alertas_insumos;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_asignar_repartidor` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_asignar_repartidor`(
    IN p_id_pedido      INT,
    IN p_id_repartidor  INT,
    IN p_id_usuario     INT
)
BEGIN
    DECLARE v_estatus VARCHAR(20);

    SELECT estatus INTO v_estatus
    FROM pedido_online WHERE id_pedido_online = p_id_pedido;

    -- Validar que no tenga ya un repartidor asignado
    IF (SELECT id_repartidor FROM pedido_online WHERE id_pedido_online = p_id_pedido) IS NOT NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Este pedido ya tiene un repartidor asignado.';
    END IF;

    -- Registrar historial
    INSERT INTO pedido_online_historial(id_pedido_online, estatus_anterior, estatus_nuevo, id_usuario)
    VALUES(p_id_pedido, v_estatus, 'EN_CAMINO', p_id_usuario);

    -- Asignar repartidor y cambiar estado
    UPDATE pedido_online
    SET id_repartidor     = p_id_repartidor,
        estatus           = 'EN_CAMINO',
        fecha_asignacion  = NOW(),
        id_usuario_cambio = p_id_usuario
    WHERE id_pedido_online = p_id_pedido;

    -- Marcar repartidor como no disponible
    UPDATE repartidor SET disponible = 0 WHERE id_repartidor = p_id_repartidor;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_cliente_delete` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_cliente_delete`(IN p_id INT)
BEGIN
    UPDATE cliente SET activo = 0 WHERE id_cliente = p_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_cliente_getAll` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_cliente_getAll`()
BEGIN
    SELECT * FROM vw_listado_clientes;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_cliente_insert` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_cliente_insert`(
    IN p_nombre   VARCHAR(100),
    IN p_telefono VARCHAR(20),
    IN p_email    VARCHAR(100)
)
BEGIN
    INSERT INTO cliente(nombre, telefono, email)
    VALUES(p_nombre, p_telefono, p_email);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_cliente_update` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_cliente_update`(
    IN p_id       INT,
    IN p_nombre   VARCHAR(100),
    IN p_telefono VARCHAR(20),
    IN p_email    VARCHAR(100),
    IN p_activo   TINYINT
)
BEGIN
    UPDATE cliente
    SET nombre = p_nombre, telefono = p_telefono,
        email  = p_email,  activo   = p_activo
    WHERE id_cliente = p_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_completar_entrega` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_completar_entrega`(
    IN p_id_pedido  INT,
    IN p_id_usuario INT
)
BEGIN
    DECLARE v_id_repartidor INT;

    SELECT id_repartidor INTO v_id_repartidor
    FROM pedido_online WHERE id_pedido_online = p_id_pedido;

    -- Registrar historial
    INSERT INTO pedido_online_historial(id_pedido_online, estatus_anterior, estatus_nuevo, id_usuario)
    VALUES(p_id_pedido, 'EN_CAMINO', 'ENTREGADO', p_id_usuario);

    -- Marcar como entregado
    UPDATE pedido_online
    SET estatus           = 'ENTREGADO',
        fecha_entrega     = NOW(),
        id_usuario_cambio = p_id_usuario
    WHERE id_pedido_online = p_id_pedido;

    -- ── NUEVO: Completar órdenes de producción del pedido ──
    UPDATE orden_produccion
    SET estado = 'COMPLETADA'
    WHERE folio LIKE CONCAT('ONL-', p_id_pedido, '-%')
      AND estado = 'PENDIENTE';

    -- Liberar repartidor
    IF v_id_repartidor IS NOT NULL THEN
        UPDATE repartidor SET disponible = 1 WHERE id_repartidor = v_id_repartidor;
    END IF;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_compra_confirmar` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_compra_confirmar`(IN p_id_compra INT)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
    END;

    START TRANSACTION;

    -- Actualizar costo unitario en materia_prima
    UPDATE materia_prima mp
    JOIN detalle_compra dc ON dc.id_materia = mp.id_materia
    SET mp.costo_unitario = dc.costo_unitario
    WHERE dc.id_compra = p_id_compra;

    -- El trigger tr_compra_confirmada actualiza el stock
    UPDATE compra SET estado = 'CONFIRMADA' WHERE id_compra = p_id_compra;

    COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_corte_caja_generar` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_corte_caja_generar`(
    IN p_fecha      DATE,
    IN p_id_usuario INT
)
BEGIN
    DECLARE v_ingresos          DECIMAL(10,2);
    DECLARE v_salidas           DECIMAL(10,2);
    DECLARE v_num_pedidos       INT;

    IF EXISTS (SELECT 1 FROM corte_caja WHERE fecha = p_fecha) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Ya existe un corte de caja para esta fecha.';
    END IF;

    SELECT IFNULL(SUM(total), 0), IFNULL(COUNT(*), 0)
    INTO   v_ingresos, v_num_pedidos
    FROM   pedido
    WHERE  DATE(fecha) = p_fecha
      AND  estado IN ('ENTREGADO', 'LISTO');

    SELECT IFNULL(SUM(monto), 0)
    INTO   v_salidas
    FROM   salida_efectivo
    WHERE  DATE(fecha) = p_fecha;

    INSERT INTO corte_caja (
        fecha, total_ingresos, total_salidas,
        costos_produccion, utilidad, num_pedidos, id_usuario
    ) VALUES (
        p_fecha,
        v_ingresos,
        v_salidas,
        0,                              -- costos_produccion = 0
        v_ingresos - v_salidas,         -- utilidad = ingresos - salidas
        v_num_pedidos,
        p_id_usuario
    );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_corte_caja_listar` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_corte_caja_listar`(
    IN p_limite INT
)
BEGIN
    IF p_limite IS NULL THEN
        SET p_limite = 30;
    END IF;

    SELECT
        cc.id_corte,
        cc.fecha,
        cc.total_ingresos,
        cc.total_salidas,
        cc.costos_produccion,
        cc.utilidad,
        cc.num_pedidos,
        u.nombre AS usuario
    FROM corte_caja cc
    LEFT JOIN usuario u ON cc.id_usuario = u.id_usuario
    ORDER BY cc.fecha DESC
    LIMIT p_limite;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_detalle_compra_insert` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_detalle_compra_insert`(
    IN p_id_compra    INT,
    IN p_id_materia   INT,
    IN p_cantidad     FLOAT,
    IN p_unidad       VARCHAR(20),
    IN p_equivalencia FLOAT,
    IN p_costo        DECIMAL(10,2)
)
BEGIN
    INSERT INTO detalle_compra(
        id_compra, id_materia, cantidad,
        unidad_compra, equivalencia_unidad_base, costo_unitario
    )
    VALUES(p_id_compra, p_id_materia, p_cantidad, p_unidad, p_equivalencia, p_costo);

    -- Recalcular costo total de la compra
    UPDATE compra
    SET costo_total = (
        SELECT COALESCE(SUM(cantidad * costo_unitario), 0)
        FROM detalle_compra
        WHERE id_compra = p_id_compra
    )
    WHERE id_compra = p_id_compra;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ingrediente_delete` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ingrediente_delete`(IN p_id_detalle INT)
BEGIN
    DELETE FROM detalle_receta WHERE id_detalle_receta = p_id_detalle;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ingrediente_insert` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ingrediente_insert`(
    IN p_id_receta  INT,
    IN p_id_materia INT,
    IN p_cantidad   FLOAT
)
BEGIN
    INSERT INTO detalle_receta(id_receta, id_materia, cantidad)
    VALUES (p_id_receta, p_id_materia, p_cantidad);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ingrediente_update` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ingrediente_update`(
    IN p_id_detalle INT,
    IN p_cantidad   FLOAT
)
BEGIN
    UPDATE detalle_receta SET cantidad = p_cantidad WHERE id_detalle_receta = p_id_detalle;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_materia_delete` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_materia_delete`(IN p_id INT)
BEGIN
    UPDATE materia_prima SET activo = 0 WHERE id_materia = p_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_materia_getAll` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_materia_getAll`()
BEGIN
    SELECT * FROM vw_inventario_materia_prima;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_materia_insert` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_materia_insert`(
    IN p_nombre    VARCHAR(100),
    IN p_unidad    VARCHAR(20),
    IN p_merma     DECIMAL(5,2),
    IN p_stock_min DECIMAL(10,2),
    IN p_costo     DECIMAL(10,2)
)
BEGIN
    INSERT INTO materia_prima(nombre, unidad_base, porcentaje_merma, stock_minimo, costo_unitario)
    VALUES(p_nombre, p_unidad, p_merma, p_stock_min, p_costo);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_materia_update` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_materia_update`(
    IN p_id        INT,
    IN p_merma     DECIMAL(5,2),
    IN p_stock_min DECIMAL(10,2),
    IN p_costo     DECIMAL(10,2),
    IN p_activo    TINYINT
)
BEGIN
    UPDATE materia_prima
    SET porcentaje_merma = p_merma,
        stock_minimo     = p_stock_min,
        costo_unitario   = p_costo,
        activo           = p_activo
    WHERE id_materia = p_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_menu_online_actualizar_precio` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_menu_online_actualizar_precio`(
    IN p_id_item    INT,
    IN p_precio     DECIMAL(10,2),
    IN p_id_usuario INT
)
BEGIN
    DECLARE v_precio_anterior DECIMAL(10,2);
    DECLARE v_costo           DECIMAL(10,2);
    DECLARE v_id_producto     INT;

    SELECT precio_online, id_producto
    INTO v_precio_anterior, v_id_producto
    FROM menu_online WHERE id_item = p_id_item;

    -- Obtener costo de producción si está vinculado a un producto
    SELECT COALESCE(costo_produccion, 0) INTO v_costo
    FROM vw_costo_producto
    WHERE id_producto = v_id_producto;

    -- Validar que el precio no sea menor al costo — Regla de negocio Módulo 15
    IF p_precio < v_costo THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El precio no puede ser menor al costo de producción.';
    END IF;

    -- Registrar historial de precio
    INSERT INTO menu_online_historial_precio(id_item, precio_anterior, precio_nuevo, id_usuario)
    VALUES(p_id_item, v_precio_anterior, p_precio, p_id_usuario);

    -- Actualizar precio
    UPDATE menu_online SET precio_online = p_precio WHERE id_item = p_id_item;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_menu_online_insertar` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_menu_online_insertar`(
    IN p_nombre      VARCHAR(100),
    IN p_descripcion TEXT,
    IN p_categoria   VARCHAR(50),
    IN p_precio      DECIMAL(10,2),
    IN p_imagen_url  VARCHAR(255),
    IN p_visible     TINYINT
)
BEGIN
    DECLARE v_id_producto INT DEFAULT NULL;

    SELECT id_producto INTO v_id_producto
    FROM producto
    WHERE LOWER(nombre) = LOWER(p_nombre)
    LIMIT 1;

    IF v_id_producto IS NULL THEN
        INSERT INTO producto(
            nombre,
            descripcion,
            precio,
            stock_actual,
            activo,
            visible_online,
            control_stock
        )
        VALUES(
            p_nombre,
            p_descripcion,
            p_precio,
            0,
            1,
            p_visible,
            'MATERIA_PRIMA'
        );

        SET v_id_producto = LAST_INSERT_ID();
    END IF;

    INSERT INTO menu_online(
        nombre,
        descripcion,
        categoria,
        precio_online,
        imagen_url,
        visible_online,
        activo,
        id_producto
    )
    VALUES(
        p_nombre,
        p_descripcion,
        p_categoria,
        p_precio,
        p_imagen_url,
        p_visible,
        1,
        v_id_producto
    );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_menu_online_toggle_visibilidad` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_menu_online_toggle_visibilidad`(
    IN p_id_item INT
)
BEGIN
    UPDATE menu_online
    SET visible_online = CASE WHEN visible_online = 1 THEN 0 ELSE 1 END
    WHERE id_item = p_id_item;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_orden_produccion_cancelar` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_orden_produccion_cancelar`(IN p_id_orden INT)
BEGIN
    DECLARE v_estado    VARCHAR(20);
    DECLARE v_id_receta INT;
    DECLARE v_cantidad  INT;

    SELECT estado, id_receta, cantidad
    INTO v_estado, v_id_receta, v_cantidad
    FROM orden_produccion WHERE id_orden = p_id_orden;

    IF v_estado = 'EN_PROCESO' THEN
        UPDATE materia_prima mp
        JOIN detalle_receta dr ON mp.id_materia = dr.id_materia
        SET mp.stock_actual = mp.stock_actual +
            ((dr.cantidad * v_cantidad) * (1 + (mp.porcentaje_merma / 100)))
        WHERE dr.id_receta = v_id_receta;
    END IF;

    UPDATE orden_produccion SET estado = 'CANCELADA' WHERE id_orden = p_id_orden;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_orden_produccion_completar` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_orden_produccion_completar`(IN p_id_orden INT)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    -- Solo cambia estado a COMPLETADA.
    -- tr_alta_producto_terminado suma el stock de producto.
    -- NO tocar materia prima aqui (ya se desconto en EN_PROCESO).
    UPDATE orden_produccion
    SET estado = 'COMPLETADA'
    WHERE id_orden = p_id_orden;

    UPDATE solicitud_produccion
    SET estado = 'ATENDIDA', id_orden = p_id_orden
    WHERE id_producto = (
        SELECT id_producto FROM orden_produccion WHERE id_orden = p_id_orden
    )
    AND (estado = 'PENDIENTE' OR id_orden IS NULL)
    LIMIT 1;

    COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_orden_produccion_crear` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_orden_produccion_crear`(
    IN p_folio      VARCHAR(20),
    IN p_id_receta  INT,
    IN p_cantidad   INT,
    IN p_id_usuario INT
)
BEGIN
    INSERT INTO orden_produccion(folio, id_receta, id_producto, cantidad, estado, activo, id_usuario)
    SELECT p_folio, p_id_receta, r.id_producto, p_cantidad, 'PENDIENTE', 1, p_id_usuario
    FROM receta r WHERE r.id_receta = p_id_receta;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_orden_produccion_iniciar` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_orden_produccion_iniciar`(IN p_id_orden INT)
BEGIN
    -- El trigger tr_descuento_materia_produccion descuenta materia prima
    UPDATE orden_produccion SET estado = 'EN_PROCESO' WHERE id_orden = p_id_orden;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_pedido_cambiar_estado` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_pedido_cambiar_estado`(
    IN p_id_pedido    INT,
    IN p_nuevo_estado VARCHAR(20)
)
BEGIN
    DECLARE v_estado_actual VARCHAR(20);

    SELECT estado INTO v_estado_actual
    FROM pedido
    WHERE id_pedido = p_id_pedido AND activo = 1;

    IF v_estado_actual IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Pedido no encontrado.';
    END IF;

    IF v_estado_actual IN ('ENTREGADO', 'CANCELADO') THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El pedido ya está finalizado.';
    END IF;

    IF p_nuevo_estado NOT IN ('CARRITO','CONFIRMADO','EN_PREPARACION','ENTREGADO','CANCELADO') THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Estado no válido.';
    END IF;

    -- ── NUEVO: Completar órdenes de producción al entregar ──
    IF p_nuevo_estado = 'ENTREGADO' THEN
        UPDATE orden_produccion op
        JOIN receta r ON op.id_receta = r.id_receta
        JOIN detalle_pedido dp ON dp.id_producto = r.id_producto
        SET op.estado = 'COMPLETADA'
        WHERE dp.id_pedido = p_id_pedido
          AND op.estado IN ('PENDIENTE', 'EN_PROCESO')
          AND op.folio LIKE 'OP-AUTO-%';
    END IF;

    -- El trigger tr_descuento_producto_venta descuenta stock al llegar a ENTREGADO
    UPDATE pedido SET estado = p_nuevo_estado WHERE id_pedido = p_id_pedido;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_pedido_cancelar` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_pedido_cancelar`(IN p_id_pedido INT)
BEGIN
    DECLARE v_estado VARCHAR(20);
    SELECT estado INTO v_estado
    FROM pedido
    WHERE id_pedido = p_id_pedido AND activo = 1;

    IF v_estado IS NULL THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Pedido no encontrado o inactivo.';
    END IF;
    IF v_estado IN ('ENTREGADO', 'CANCELADO') THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'El pedido ya está finalizado y no puede cancelarse.';
    END IF;
    UPDATE pedido SET estado = 'CANCELADO' WHERE id_pedido = p_id_pedido;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_pedido_confirmar` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_pedido_confirmar`(IN p_id INT)
BEGIN
    DECLARE v_subtotal  DECIMAL(10,2);
    DECLARE v_impuestos DECIMAL(10,2);
    DECLARE v_total     DECIMAL(10,2);

    START TRANSACTION;

    SELECT SUM(precio_unitario * cantidad)
    INTO v_subtotal
    FROM detalle_pedido
    WHERE id_pedido = p_id;

    SET v_impuestos = ROUND(v_subtotal * 0.16, 2);
    SET v_total     = ROUND(v_subtotal + v_impuestos, 2);

    UPDATE pedido
    SET subtotal  = v_subtotal,
        impuestos = v_impuestos,
        total     = v_total,
        estado    = 'CONFIRMADO'
    WHERE id_pedido = p_id;

    COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_pedido_crear` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_pedido_crear`(
    IN p_id_cliente INT,
    IN p_id_usuario INT,
    IN p_canal      VARCHAR(10),
    IN p_folio      VARCHAR(20)
)
BEGIN
    INSERT INTO pedido(id_cliente, id_usuario, canal, folio, estado)
    VALUES(p_id_cliente, p_id_usuario, IFNULL(p_canal, 'sucursal'), p_folio, 'CARRITO');
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_pedido_online_cambiar_estatus` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_pedido_online_cambiar_estatus`(
    IN p_id_pedido   INT,
    IN p_estatus     VARCHAR(20),
    IN p_id_usuario  INT
)
BEGIN
    DECLARE v_estatus_anterior VARCHAR(20);
    DECLARE v_id_repartidor    INT;
    DECLARE v_tipo_entrega     VARCHAR(20);

    SELECT estatus, id_repartidor, tipo_entrega
    INTO v_estatus_anterior, v_id_repartidor, v_tipo_entrega
    FROM pedido_online WHERE id_pedido_online = p_id_pedido;

    -- Bloquear finalización de domicilios desde este SP
    IF v_tipo_entrega = 'DOMICILIO' AND p_estatus = 'ENTREGADO' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Los pedidos a domicilio deben completarse desde el panel de Entregas.';
    END IF;

    -- Generar órdenes de producción al aceptar
    IF p_estatus = 'PREPARANDO' AND v_estatus_anterior = 'NUEVO' THEN
        INSERT INTO orden_produccion (id_producto, cantidad, estado, id_receta, id_usuario, folio)
        SELECT
            mo.id_producto,
            SUM(dpo.cantidad),
            'PENDIENTE',
            r.id_receta,
            p_id_usuario,
            CONCAT('ONL-', p_id_pedido, '-', mo.id_producto)
        FROM detalle_pedido_online dpo
        JOIN menu_online mo ON mo.id_item    = dpo.id_item_menu
        JOIN receta r       ON r.id_producto = mo.id_producto
        WHERE dpo.id_pedido_online = p_id_pedido
        GROUP BY mo.id_producto, r.id_receta;
    END IF;

    -- ── NUEVO: Completar órdenes al entregar (solo recoger en tienda) ──
    IF p_estatus = 'ENTREGADO' AND v_tipo_entrega = 'RECOGER' THEN
        UPDATE orden_produccion
        SET estado = 'COMPLETADA'
        WHERE folio LIKE CONCAT('ONL-', p_id_pedido, '-%')
          AND estado = 'PENDIENTE';
    END IF;

    -- Historial
    INSERT INTO pedido_online_historial(id_pedido_online, estatus_anterior, estatus_nuevo, id_usuario)
    VALUES(p_id_pedido, v_estatus_anterior, p_estatus, p_id_usuario);

    -- Actualizar estatus
    UPDATE pedido_online
    SET estatus           = p_estatus,
        id_usuario_cambio = p_id_usuario,
        fecha_entrega     = CASE WHEN p_estatus = 'ENTREGADO' THEN NOW() ELSE fecha_entrega END
    WHERE id_pedido_online = p_id_pedido;

    -- Liberar repartidor si se cancela
    IF p_estatus = 'CANCELADO' AND v_id_repartidor IS NOT NULL THEN
        UPDATE repartidor SET disponible = 1 WHERE id_repartidor = v_id_repartidor;
    END IF;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_pedido_online_cancelar` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_pedido_online_cancelar`(
    IN p_id_pedido  INT,
    IN p_id_usuario INT
)
BEGIN
    DECLARE v_estatus VARCHAR(20);

    SELECT estatus INTO v_estatus
    FROM pedido_online WHERE id_pedido_online = p_id_pedido;

    -- Solo se puede cancelar si no está ya entregado
    IF v_estatus = 'ENTREGADO' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'No se puede cancelar un pedido ya entregado.';
    END IF;

    INSERT INTO pedido_online_historial(id_pedido_online, estatus_anterior, estatus_nuevo, id_usuario)
    VALUES(p_id_pedido, v_estatus, 'CANCELADO', p_id_usuario);

    UPDATE pedido_online
    SET estatus           = 'CANCELADO',
        id_usuario_cambio = p_id_usuario
    WHERE id_pedido_online = p_id_pedido;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_producto_delete` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_producto_delete`(IN p_id INT)
BEGIN
    UPDATE producto SET activo = 0 WHERE id_producto = p_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_producto_getAll` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_producto_getAll`()
BEGIN
    SELECT * FROM vw_inventario_producto_terminado;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_producto_insert` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_producto_insert`(
    IN p_nombre VARCHAR(100),
    IN p_desc   VARCHAR(255),
    IN p_precio DECIMAL(10,2)
)
BEGIN
    INSERT INTO producto(nombre, descripcion, precio)
    VALUES(p_nombre, p_desc, p_precio);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_producto_update` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_producto_update`(
    IN p_id     INT,
    IN p_precio DECIMAL(10,2),
    IN p_activo TINYINT
)
BEGIN
    UPDATE producto
    SET precio = p_precio, activo = p_activo
    WHERE id_producto = p_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_proveedor_delete` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_proveedor_delete`(IN p_id INT)
BEGIN
    UPDATE proveedor SET activo = 0 WHERE id_proveedor = p_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_proveedor_getAll` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_proveedor_getAll`()
BEGIN
    SELECT * FROM vw_listado_proveedores;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_proveedor_insert` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_proveedor_insert`(
    IN p_nombre   VARCHAR(100),
    IN p_telefono VARCHAR(20),
    IN p_email    VARCHAR(100),
    IN p_insumos  TEXT
)
BEGIN
    INSERT INTO proveedor(nombre, telefono, email, insumos_suministra)
    VALUES(p_nombre, p_telefono, p_email, p_insumos);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_proveedor_update` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_proveedor_update`(
    IN p_id       INT,
    IN p_nombre   VARCHAR(100),
    IN p_telefono VARCHAR(20),
    IN p_email    VARCHAR(100),
    IN p_insumos  TEXT,
    IN p_activo   TINYINT
)
BEGIN
    UPDATE proveedor
    SET nombre = p_nombre, telefono = p_telefono,
        email  = p_email,  insumos_suministra = p_insumos,
        activo = p_activo
    WHERE id_proveedor = p_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_receta_delete` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_receta_delete`(IN p_id_receta INT)
BEGIN
    DECLARE v_id_producto INT;
    SELECT id_producto INTO v_id_producto FROM receta WHERE id_receta = p_id_receta;
    UPDATE receta   SET activo = 0 WHERE id_receta   = p_id_receta;
    UPDATE producto SET activo = 0 WHERE id_producto = v_id_producto;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_receta_insert` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_receta_insert`(
    IN p_nombre      VARCHAR(100),
    IN p_descripcion VARCHAR(255),
    IN p_precio      DECIMAL(10,2),
    IN p_rendimiento INT
)
BEGIN
    DECLARE v_id_producto INT;
    INSERT INTO producto(nombre, descripcion, precio, stock_actual, activo)
    VALUES (p_nombre, p_descripcion, p_precio, 0, 1);
    SET v_id_producto = LAST_INSERT_ID();
    INSERT INTO receta(id_producto, rendimiento, activo)
    VALUES (v_id_producto, p_rendimiento, 1);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_receta_update` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_receta_update`(
    IN p_id_receta   INT,
    IN p_rendimiento INT
)
BEGIN
    UPDATE receta SET rendimiento = p_rendimiento WHERE id_receta = p_id_receta;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_salida_efectivo_insertar` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_salida_efectivo_insertar`(
    IN p_concepto     VARCHAR(255),
    IN p_monto        DECIMAL(10,2),
    IN p_id_proveedor INT,
    IN p_id_usuario   INT
)
BEGIN
    INSERT INTO salida_efectivo (concepto, monto, id_proveedor, id_usuario, fecha)
    VALUES (p_concepto, p_monto, IF(p_id_proveedor = 0, NULL, p_id_proveedor), p_id_usuario, NOW());
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_solicitud_atender` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_solicitud_atender`(IN p_id_solicitud INT)
BEGIN
    UPDATE solicitud_produccion SET estado = 'ATENDIDA' WHERE id_solicitud = p_id_solicitud;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_solicitud_cancelar` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_solicitud_cancelar`(IN p_id_solicitud INT)
BEGIN
    UPDATE solicitud_produccion SET estado = 'CANCELADA' WHERE id_solicitud = p_id_solicitud;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_solicitud_insert` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_solicitud_insert`(
    IN p_id_producto INT,
    IN p_cantidad    INT,
    IN p_id_usuario  INT
)
BEGIN
    INSERT INTO solicitud_produccion(id_producto, cantidad, estado, id_usuario)
    VALUES (p_id_producto, p_cantidad, 'PENDIENTE', p_id_usuario);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_solicitud_vincular_orden` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_solicitud_vincular_orden`(
    IN p_id_solicitud INT,
    IN p_id_orden     INT
)
BEGIN
    UPDATE solicitud_produccion SET id_orden = p_id_orden WHERE id_solicitud = p_id_solicitud;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_top_5_productos` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_top_5_productos`()
BEGIN
    SELECT nombre, total_vendido, total_ingresos
    FROM vw_top_productos_rango
    ORDER BY total_vendido DESC
    LIMIT 5;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_top_5_productos_por_rango` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_top_5_productos_por_rango`(
    IN p_desde DATE,
    IN p_hasta DATE
)
BEGIN
    SELECT
        pr.nombre,
        SUM(dp.cantidad)                      AS total_vendido,
        SUM(dp.cantidad * dp.precio_unitario) AS total_ingresos
    FROM detalle_pedido dp
    JOIN producto pr ON dp.id_producto = pr.id_producto
    JOIN pedido   p  ON dp.id_pedido   = p.id_pedido
    WHERE p.estado = 'ENTREGADO'
      AND CAST(p.fecha AS DATE) BETWEEN p_desde AND p_hasta
      AND pr.control_stock = 'PRODUCTO'
    GROUP BY pr.id_producto, pr.nombre
    ORDER BY total_vendido DESC
    LIMIT 5;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_usuario_delete` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_usuario_delete`(IN p_id INT)
BEGIN
    UPDATE usuario SET activo = 0 WHERE id_usuario = p_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_usuario_desbloquear` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_usuario_desbloquear`(IN p_id INT)
BEGIN
    UPDATE usuario
    SET bloqueado = 0, intentos_fallidos = 0
    WHERE id_usuario = p_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_usuario_getAll` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_usuario_getAll`()
BEGIN
    SELECT * FROM vw_usuarios;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_usuario_insert` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_usuario_insert`(
    IN p_nombre        VARCHAR(100),
    IN p_username      VARCHAR(50),
    IN p_password_hash VARCHAR(255),
    IN p_id_rol        INT
)
BEGIN
    INSERT INTO usuario(nombre, username, password_hash, id_rol)
    VALUES(p_nombre, p_username, p_password_hash, p_id_rol);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_usuario_update` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_usuario_update`(
    IN p_id       INT,
    IN p_nombre   VARCHAR(100),
    IN p_username VARCHAR(50),
    IN p_id_rol   INT,
    IN p_activo   TINYINT
)
BEGIN
    UPDATE usuario
    SET nombre   = p_nombre,
        username = p_username,
        id_rol   = p_id_rol,
        activo   = p_activo
    WHERE id_usuario = p_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_utilidad_diaria` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_utilidad_diaria`(IN p_fecha DATE)
BEGIN
    IF p_fecha IS NULL THEN
        SET p_fecha = CURDATE();
    END IF;

    SELECT
        IFNULL((
            SELECT SUM(total) FROM pedido
            WHERE DATE(fecha) = p_fecha AND estado = 'ENTREGADO'
        ), 0)
        +
        IFNULL((
            SELECT SUM(total) FROM pedido_online
            WHERE DATE(fecha_pedido) = p_fecha AND estatus = 'ENTREGADO'
        ), 0)                               AS total_ventas,

        IFNULL((
            SELECT SUM(monto) FROM salida_efectivo
            WHERE DATE(fecha) = p_fecha
        ), 0)                               AS total_salidas,

        -- Sucursal: con receta usa receta, sin receta usa costo de materia prima
        IFNULL((
            SELECT SUM(
                IFNULL((
                    SELECT SUM(dr.cantidad * mp2.costo_unitario)
                    FROM detalle_receta dr
                    JOIN materia_prima mp2 ON dr.id_materia = mp2.id_materia
                    WHERE dr.id_receta = r.id_receta
                ), IFNULL((
                    SELECT mp3.costo_unitario
                    FROM materia_prima mp3
                    WHERE LOWER(mp3.nombre) = LOWER(pr2.nombre)
                    LIMIT 1
                ), 0))
                * dp.cantidad
            )
            FROM detalle_pedido dp
            JOIN pedido p   ON p.id_pedido   = dp.id_pedido
            JOIN producto pr2 ON pr2.id_producto = dp.id_producto
            LEFT JOIN receta r ON r.id_producto = dp.id_producto
            WHERE p.estado = 'ENTREGADO'
              AND DATE(p.fecha) = p_fecha
        ), 0)
        +
        -- Online: igual
        IFNULL((
            SELECT SUM(
                IFNULL((
                    SELECT SUM(dr.cantidad * mp2.costo_unitario)
                    FROM detalle_receta dr
                    JOIN materia_prima mp2 ON dr.id_materia = mp2.id_materia
                    WHERE dr.id_receta = r.id_receta
                ), IFNULL((
                    SELECT mp3.costo_unitario
                    FROM materia_prima mp3
                    WHERE LOWER(mp3.nombre) = LOWER(pr2.nombre)
                    LIMIT 1
                ), 0))
                * dpo.cantidad
            )
            FROM detalle_pedido_online dpo
            JOIN pedido_online po ON po.id_pedido_online = dpo.id_pedido_online
            JOIN menu_online mo   ON mo.id_item          = dpo.id_item_menu
            JOIN producto pr2     ON pr2.id_producto     = mo.id_producto
            LEFT JOIN receta r    ON r.id_producto       = mo.id_producto
            WHERE po.estatus = 'ENTREGADO'
              AND DATE(po.fecha_pedido) = p_fecha
        ), 0)                               AS costos_produccion;

    SELECT * FROM vw_utilidad_producto ORDER BY margen_porcentaje DESC;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_utilidad_por_rango` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_utilidad_por_rango`(IN p_desde DATE, IN p_hasta DATE)
BEGIN
    SELECT
        pr.nombre,
        SUM(combinado.cantidad)                                         AS total_vendido,
        SUM(combinado.cantidad * combinado.precio_unitario)             AS total_ingresos,

        IFNULL(
            cp.costo_produccion,
            IFNULL(costo_compra.costo_unitario, 0)
        )                                                               AS costo_unitario,

        SUM(combinado.cantidad * combinado.precio_unitario)
            - SUM(combinado.cantidad) * IFNULL(
                cp.costo_produccion,
                IFNULL(costo_compra.costo_unitario, 0)
            )                                                           AS utilidad_total,

        ROUND(
            (1 - IFNULL(
                    cp.costo_produccion,
                    IFNULL(costo_compra.costo_unitario, 0)
                ) / NULLIF(AVG(combinado.precio_unitario), 0)
            ) * 100
        , 2)                                                            AS margen_porcentaje

    FROM (
        SELECT dp.id_producto, dp.cantidad, dp.precio_unitario
        FROM detalle_pedido dp
        JOIN pedido p ON p.id_pedido = dp.id_pedido
        WHERE p.estado = 'ENTREGADO'
          AND CAST(p.fecha AS DATE) BETWEEN p_desde AND p_hasta

        UNION ALL

        SELECT mo.id_producto, dpo.cantidad, dpo.precio_unitario
        FROM detalle_pedido_online dpo
        JOIN pedido_online po ON po.id_pedido_online = dpo.id_pedido_online
        JOIN menu_online mo   ON mo.id_item = dpo.id_item_menu
        WHERE po.estatus = 'ENTREGADO'
          AND CAST(po.fecha_pedido AS DATE) BETWEEN p_desde AND p_hasta
    ) combinado

    JOIN producto pr ON pr.id_producto = combinado.id_producto

    LEFT JOIN vw_costo_producto cp ON cp.id_producto = pr.id_producto

    LEFT JOIN (
        SELECT nombre, costo_unitario
        FROM (
            SELECT
                mp.nombre,
                dc.costo_unitario,
                ROW_NUMBER() OVER (
                    PARTITION BY mp.nombre
                    ORDER BY c.fecha DESC
                ) AS rn
            FROM detalle_compra dc
            JOIN compra c         ON c.id_compra  = dc.id_compra
            JOIN materia_prima mp ON mp.id_materia = dc.id_materia
            WHERE c.estado = 'CONFIRMADA'
        ) ranked
        WHERE rn = 1
    ) costo_compra ON LOWER(costo_compra.nombre) = LOWER(pr.nombre)

    GROUP BY pr.id_producto, pr.nombre, cp.costo_produccion, costo_compra.costo_unitario
    ORDER BY total_ingresos DESC;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_utilidad_productos` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_utilidad_productos`()
BEGIN
    SELECT nombre, precio_venta, costo_produccion, utilidad_unitaria, margen_porcentaje
    FROM vw_utilidad_producto
    ORDER BY margen_porcentaje DESC;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ventas_mensuales_anio_actual` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ventas_mensuales_anio_actual`()
BEGIN
    SELECT mes, total_ventas AS total
    FROM vw_ventas_mensuales_rango
    WHERE anio = YEAR(CURDATE())
    ORDER BY anio, mes_numero;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ventas_mensuales_por_rango` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ventas_mensuales_por_rango`(
    IN p_desde DATE,
    IN p_hasta DATE
)
BEGIN
    SELECT mes, total_ventas AS total
    FROM vw_ventas_mensuales_rango
    WHERE STR_TO_DATE(CONCAT(mes, ' 01'), '%b %Y %d') BETWEEN p_desde AND p_hasta
    ORDER BY anio, mes_numero;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ventas_por_rango` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ventas_por_rango`(
    IN p_desde DATE,
    IN p_hasta DATE
)
BEGIN
    SELECT
        DATE_FORMAT(fecha, '%d/%m') AS dia,
        COALESCE(total_ventas, 0)   AS total,
        COALESCE(cantidad_pedidos, 0) AS pedidos
    FROM vw_ventas_diarias
    WHERE fecha BETWEEN p_desde AND p_hasta
    ORDER BY fecha ASC;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ventas_ultimos_7dias` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ventas_ultimos_7dias`()
BEGIN
    SELECT
        DATE_FORMAT(fecha, '%d/%m') AS dia,
        COALESCE(total_ventas, 0)   AS total,
        COALESCE(cantidad_pedidos, 0) AS pedidos
    FROM vw_ventas_diarias
    WHERE fecha >= DATE_SUB(CURDATE(), INTERVAL 6 DAY)
    ORDER BY fecha ASC;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Final view structure for view `vw_alertas_insumos`
--

/*!50001 DROP VIEW IF EXISTS `vw_alertas_insumos`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_alertas_insumos` AS select `materia_prima`.`nombre` AS `nombre`,`materia_prima`.`stock_actual` AS `stock_actual`,`materia_prima`.`stock_minimo` AS `stock_minimo`,`materia_prima`.`unidad_base` AS `unidad_base` from `materia_prima` where ((`materia_prima`.`activo` = 1) and (`materia_prima`.`stock_actual` <= `materia_prima`.`stock_minimo`)) order by (`materia_prima`.`stock_actual` / `materia_prima`.`stock_minimo`) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_costo_producto`
--

/*!50001 DROP VIEW IF EXISTS `vw_costo_producto`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_costo_producto` AS select `pr`.`id_producto` AS `id_producto`,`pr`.`nombre` AS `nombre`,sum((`dr`.`cantidad` * `mp`.`costo_unitario`)) AS `costo_produccion` from (((`detalle_receta` `dr` join `receta` `r` on((`dr`.`id_receta` = `r`.`id_receta`))) join `producto` `pr` on((`r`.`id_producto` = `pr`.`id_producto`))) join `materia_prima` `mp` on((`dr`.`id_materia` = `mp`.`id_materia`))) group by `pr`.`id_producto`,`pr`.`nombre` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_costo_utilidad_completa`
--

/*!50001 DROP VIEW IF EXISTS `vw_costo_utilidad_completa`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_costo_utilidad_completa` AS select `vup`.`id_producto` AS `id_producto`,`vup`.`nombre` AS `nombre`,`vup`.`precio_venta` AS `precio_venta`,`vup`.`costo_produccion` AS `costo_produccion`,`vup`.`utilidad_unitaria` AS `utilidad_unitaria`,`vup`.`margen_porcentaje` AS `margen_porcentaje`,ifnull(sum(`dp`.`cantidad`),0) AS `unidades_vendidas_total`,ifnull(sum((`dp`.`cantidad` * `vup`.`utilidad_unitaria`)),0) AS `utilidad_total_acumulada` from ((`vw_utilidad_producto` `vup` left join `detalle_pedido` `dp` on((`dp`.`id_producto` = `vup`.`id_producto`))) left join `pedido` `p` on(((`p`.`id_pedido` = `dp`.`id_pedido`) and (`p`.`estado` = 'ENTREGADO')))) group by `vup`.`id_producto`,`vup`.`nombre`,`vup`.`precio_venta`,`vup`.`costo_produccion`,`vup`.`utilidad_unitaria`,`vup`.`margen_porcentaje` order by `vup`.`margen_porcentaje` desc */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_dashboard_general`
--

/*!50001 DROP VIEW IF EXISTS `vw_dashboard_general`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_dashboard_general` AS select ifnull((select sum(`pedido`.`total`) from `pedido` where (`pedido`.`estado` = 'ENTREGADO')),0) AS `total_ingresos`,ifnull((select count(0) from `pedido` where (`pedido`.`estado` = 'ENTREGADO')),0) AS `total_pedidos`,ifnull((select count(0) from `cliente` where (`cliente`.`activo` = 1)),0) AS `total_clientes`,ifnull((select count(0) from `producto` where (`producto`.`activo` = 1)),0) AS `total_productos` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_dashboard_hoy`
--

/*!50001 DROP VIEW IF EXISTS `vw_dashboard_hoy`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_dashboard_hoy` AS select ifnull((select sum(`pedido`.`total`) from `pedido` where ((`pedido`.`estado` = 'ENTREGADO') and (cast(`pedido`.`fecha` as date) = curdate()))),0) AS `ventas_hoy`,ifnull((select count(0) from `pedido` where ((cast(`pedido`.`fecha` as date) = curdate()) and (`pedido`.`estado` <> 'CANCELADO'))),0) AS `pedidos_hoy`,(select count(0) from `materia_prima` where ((`materia_prima`.`activo` = 1) and (`materia_prima`.`stock_actual` <= `materia_prima`.`stock_minimo`))) AS `insumos_en_minimo`,(ifnull((select sum(`pedido`.`total`) from `pedido` where ((`pedido`.`estado` = 'ENTREGADO') and (cast(`pedido`.`fecha` as date) = curdate()))),0) - ifnull((select sum(`salida_efectivo`.`monto`) from `salida_efectivo` where (cast(`salida_efectivo`.`fecha` as date) = curdate())),0)) AS `utilidad_hoy` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_dashboard_stats`
--

/*!50001 DROP VIEW IF EXISTS `vw_dashboard_stats`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_dashboard_stats` AS select (coalesce((select sum(`pedido`.`total`) from `pedido` where ((cast(`pedido`.`fecha` as date) = curdate()) and (`pedido`.`estado` = 'ENTREGADO'))),0) + coalesce((select sum(`pedido_online`.`total`) from `pedido_online` where ((cast(`pedido_online`.`fecha_pedido` as date) = curdate()) and (`pedido_online`.`estatus` = 'ENTREGADO'))),0)) AS `ventas_hoy`,(coalesce((select count(0) from `pedido` where ((cast(`pedido`.`fecha` as date) = curdate()) and (`pedido`.`estado` <> 'CANCELADO'))),0) + coalesce((select count(0) from `pedido_online` where ((cast(`pedido_online`.`fecha_pedido` as date) = curdate()) and (`pedido_online`.`estatus` <> 'CANCELADO'))),0)) AS `pedidos_hoy`,coalesce((select count(0) from `materia_prima` where ((`materia_prima`.`activo` = 1) and (`materia_prima`.`stock_actual` <= `materia_prima`.`stock_minimo`))),0) AS `insumos_en_minimo`,((((coalesce((select sum(`pedido`.`total`) from `pedido` where ((cast(`pedido`.`fecha` as date) = curdate()) and (`pedido`.`estado` = 'ENTREGADO'))),0) + coalesce((select sum(`pedido_online`.`total`) from `pedido_online` where ((cast(`pedido_online`.`fecha_pedido` as date) = curdate()) and (`pedido_online`.`estatus` = 'ENTREGADO'))),0)) - coalesce((select sum(`salida_efectivo`.`monto`) from `salida_efectivo` where (cast(`salida_efectivo`.`fecha` as date) = curdate())),0)) - coalesce((select sum((ifnull((select sum((`dr`.`cantidad` * `mp2`.`costo_unitario`)) from (`detalle_receta` `dr` join `materia_prima` `mp2` on((`dr`.`id_materia` = `mp2`.`id_materia`))) where (`dr`.`id_receta` = `r`.`id_receta`)),ifnull((select `mp3`.`costo_unitario` from `materia_prima` `mp3` where (lower(`mp3`.`nombre`) = lower(`pr2`.`nombre`)) limit 1),0)) * `dp`.`cantidad`)) from (((`detalle_pedido` `dp` join `pedido` `p` on((`p`.`id_pedido` = `dp`.`id_pedido`))) join `producto` `pr2` on((`pr2`.`id_producto` = `dp`.`id_producto`))) left join `receta` `r` on((`r`.`id_producto` = `dp`.`id_producto`))) where ((`p`.`estado` = 'ENTREGADO') and (cast(`p`.`fecha` as date) = curdate()))),0)) - coalesce((select sum((ifnull((select sum((`dr`.`cantidad` * `mp2`.`costo_unitario`)) from (`detalle_receta` `dr` join `materia_prima` `mp2` on((`dr`.`id_materia` = `mp2`.`id_materia`))) where (`dr`.`id_receta` = `r`.`id_receta`)),ifnull((select `mp3`.`costo_unitario` from `materia_prima` `mp3` where (lower(`mp3`.`nombre`) = lower(`pr2`.`nombre`)) limit 1),0)) * `dpo`.`cantidad`)) from ((((`detalle_pedido_online` `dpo` join `pedido_online` `po` on((`po`.`id_pedido_online` = `dpo`.`id_pedido_online`))) join `menu_online` `mo` on((`mo`.`id_item` = `dpo`.`id_item_menu`))) join `producto` `pr2` on((`pr2`.`id_producto` = `mo`.`id_producto`))) left join `receta` `r` on((`r`.`id_producto` = `mo`.`id_producto`))) where ((`po`.`estatus` = 'ENTREGADO') and (cast(`po`.`fecha_pedido` as date) = curdate()))),0)) AS `utilidad_hoy` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_detalle_compra`
--

/*!50001 DROP VIEW IF EXISTS `vw_detalle_compra`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_detalle_compra` AS select `dc`.`id_detalle_compra` AS `id_detalle_compra`,`dc`.`id_compra` AS `id_compra`,`mp`.`nombre` AS `materia`,`mp`.`unidad_base` AS `unidad_base`,`dc`.`cantidad` AS `cantidad_comprada`,`dc`.`unidad_compra` AS `unidad_compra`,`dc`.`equivalencia_unidad_base` AS `equivalencia_unidad_base`,(`dc`.`cantidad` * `dc`.`equivalencia_unidad_base`) AS `cantidad_base`,`dc`.`costo_unitario` AS `costo_unitario`,(`dc`.`cantidad` * `dc`.`costo_unitario`) AS `subtotal` from (`detalle_compra` `dc` join `materia_prima` `mp` on((`dc`.`id_materia` = `mp`.`id_materia`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_detalle_pedido_items`
--

/*!50001 DROP VIEW IF EXISTS `vw_detalle_pedido_items`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_detalle_pedido_items` AS select `dp`.`id_detalle` AS `id_detalle`,`dp`.`id_pedido` AS `id_pedido`,`dp`.`cantidad` AS `cantidad`,`dp`.`precio_unitario` AS `precio_unitario`,(`dp`.`cantidad` * `dp`.`precio_unitario`) AS `subtotal_linea`,`pr`.`nombre` AS `producto`,`pr`.`id_producto` AS `id_producto` from (`detalle_pedido` `dp` join `producto` `pr` on((`dp`.`id_producto` = `pr`.`id_producto`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_detalle_pedido_online`
--

/*!50001 DROP VIEW IF EXISTS `vw_detalle_pedido_online`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_detalle_pedido_online` AS select `dpo`.`id_pedido_online` AS `id_pedido_online`,`dpo`.`cantidad` AS `cantidad`,`dpo`.`precio_unitario` AS `precio_unitario`,`m`.`nombre` AS `nombre`,`m`.`imagen_url` AS `imagen_url`,(`dpo`.`cantidad` * `dpo`.`precio_unitario`) AS `subtotal_linea` from (`detalle_pedido_online` `dpo` join `menu_online` `m` on((`dpo`.`id_item_menu` = `m`.`id_item`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_entregas_activas`
--

/*!50001 DROP VIEW IF EXISTS `vw_entregas_activas`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_entregas_activas` AS select `po`.`id_pedido_online` AS `id_pedido_online`,`po`.`id_pedido_online` AS `id`,`po`.`folio` AS `folio`,`po`.`cliente_nombre` AS `cliente_nombre`,`po`.`cliente_telefono` AS `cliente_telefono`,`po`.`direccion_envio` AS `direccion_envio`,`po`.`estatus` AS `estatus`,`po`.`fecha_pedido` AS `fecha_pedido`,`po`.`fecha_asignacion` AS `fecha_asignacion`,`r`.`id_repartidor` AS `id_repartidor`,`r`.`nombre` AS `repartidor`,`r`.`vehiculo` AS `vehiculo`,timestampdiff(MINUTE,`po`.`fecha_pedido`,now()) AS `minutos_espera`,(case when ((`po`.`id_repartidor` is null) and (timestampdiff(MINUTE,`po`.`fecha_pedido`,now()) > 45)) then 1 else 0 end) AS `alerta_sin_asignar` from (`pedido_online` `po` left join `repartidor` `r` on((`po`.`id_repartidor` = `r`.`id_repartidor`))) where ((`po`.`tipo_entrega` = 'DOMICILIO') and (`po`.`estatus` in ('NUEVO','PREPARANDO','EN_CAMINO'))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_finanzas_salidas_hoy`
--

/*!50001 DROP VIEW IF EXISTS `vw_finanzas_salidas_hoy`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_finanzas_salidas_hoy` AS select `se`.`id_salida` AS `id_salida`,`se`.`concepto` AS `concepto`,`se`.`monto` AS `monto`,`se`.`fecha` AS `fecha`,coalesce(`p`.`nombre`,'Sin proveedor') AS `proveedor`,`u`.`nombre` AS `registrado_por` from ((`salida_efectivo` `se` left join `proveedor` `p` on((`se`.`id_proveedor` = `p`.`id_proveedor`))) left join `usuario` `u` on((`se`.`id_usuario` = `u`.`id_usuario`))) where (cast(`se`.`fecha` as date) = curdate()) order by `se`.`fecha` desc */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_historial_detalle`
--

/*!50001 DROP VIEW IF EXISTS `vw_historial_detalle`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_historial_detalle` AS select `dp`.`id_pedido` AS `id_pedido`,`p`.`id_cliente` AS `id_cliente`,`pr`.`nombre` AS `producto`,`dp`.`cantidad` AS `cantidad`,`dp`.`precio_unitario` AS `precio_unitario`,(`dp`.`cantidad` * `dp`.`precio_unitario`) AS `subtotal_linea`,'SUCURSAL' AS `canal` from ((`detalle_pedido` `dp` join `producto` `pr` on((`dp`.`id_producto` = `pr`.`id_producto`))) join `pedido` `p` on((`dp`.`id_pedido` = `p`.`id_pedido`))) where (`p`.`activo` = 1) union all select `dpo`.`id_pedido_online` AS `id_pedido`,`po`.`cliente_id` AS `id_cliente`,`mo`.`nombre` AS `producto`,`dpo`.`cantidad` AS `cantidad`,`dpo`.`precio_unitario` AS `precio_unitario`,(`dpo`.`cantidad` * `dpo`.`precio_unitario`) AS `subtotal_linea`,'ONLINE' AS `canal` from ((`detalle_pedido_online` `dpo` join `menu_online` `mo` on((`dpo`.`id_item_menu` = `mo`.`id_item`))) join `pedido_online` `po` on((`dpo`.`id_pedido_online` = `po`.`id_pedido_online`))) where (`po`.`cliente_id` is not null) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_historial_pedidos`
--

/*!50001 DROP VIEW IF EXISTS `vw_historial_pedidos`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_historial_pedidos` AS select `p`.`id_pedido` AS `id_pedido`,`p`.`id_cliente` AS `id_cliente`,`p`.`folio` AS `folio`,`p`.`estado` AS `estado`,`p`.`subtotal` AS `subtotal`,`p`.`impuestos` AS `iva`,`p`.`total` AS `total`,`p`.`fecha` AS `fecha`,'SUCURSAL' AS `canal` from `pedido` `p` where (`p`.`activo` = 1) union all select `po`.`id_pedido_online` AS `id_pedido`,`po`.`cliente_id` AS `id_cliente`,`po`.`folio` AS `folio`,`po`.`estatus` AS `estado`,round((`po`.`total` / 1.16),2) AS `subtotal`,round((`po`.`total` - (`po`.`total` / 1.16)),2) AS `iva`,`po`.`total` AS `total`,`po`.`fecha_pedido` AS `fecha`,'ONLINE' AS `canal` from `pedido_online` `po` where (`po`.`cliente_id` is not null) order by `fecha` desc */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_ingrediente_existe`
--

/*!50001 DROP VIEW IF EXISTS `vw_ingrediente_existe`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_ingrediente_existe` AS select `detalle_receta`.`id_receta` AS `id_receta`,`detalle_receta`.`id_materia` AS `id_materia`,`detalle_receta`.`id_detalle_receta` AS `id_detalle_receta` from `detalle_receta` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_inventario_materia_prima`
--

/*!50001 DROP VIEW IF EXISTS `vw_inventario_materia_prima`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_inventario_materia_prima` AS select `materia_prima`.`id_materia` AS `id_materia`,`materia_prima`.`nombre` AS `nombre`,`materia_prima`.`unidad_base` AS `unidad_base`,`materia_prima`.`stock_actual` AS `stock_actual`,`materia_prima`.`stock_minimo` AS `stock_minimo`,`materia_prima`.`costo_unitario` AS `costo_unitario`,`materia_prima`.`porcentaje_merma` AS `porcentaje_merma`,(case when (`materia_prima`.`stock_actual` <= `materia_prima`.`stock_minimo`) then 'ALERTA' else 'OK' end) AS `estado_stock` from `materia_prima` where (`materia_prima`.`activo` = 1) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_inventario_producto`
--

/*!50001 DROP VIEW IF EXISTS `vw_inventario_producto`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_inventario_producto` AS select `producto`.`id_producto` AS `id_producto`,`producto`.`nombre` AS `nombre`,`producto`.`descripcion` AS `descripcion`,`producto`.`precio` AS `precio`,`producto`.`stock_actual` AS `stock_actual` from `producto` where (`producto`.`activo` = 1) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_inventario_producto_terminado`
--

/*!50001 DROP VIEW IF EXISTS `vw_inventario_producto_terminado`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_inventario_producto_terminado` AS select `p`.`id_producto` AS `id_producto`,`p`.`nombre` AS `nombre`,`p`.`descripcion` AS `descripcion`,`p`.`precio` AS `precio`,(case when (`p`.`control_stock` = 'PRODUCTO') then `p`.`stock_actual` when (`p`.`control_stock` = 'MATERIA_PRIMA') then coalesce(`mp`.`stock_actual`,0) end) AS `stock_actual`,`p`.`activo` AS `activo`,(select `m`.`fecha` from `movimiento_inventario` `m` where ((`m`.`id_producto` = `p`.`id_producto`) and (`m`.`tipo` = 'ENTRADA')) order by `m`.`fecha` desc limit 1) AS `ultima_entrada`,(select `m`.`fecha` from `movimiento_inventario` `m` where ((`m`.`id_producto` = `p`.`id_producto`) and (`m`.`tipo` = 'SALIDA')) order by `m`.`fecha` desc limit 1) AS `ultimo_descuento` from (`producto` `p` left join `materia_prima` `mp` on((lower(replace(trim(`mp`.`nombre`),' ','')) = lower(replace(trim(`p`.`nombre`),' ',''))))) where (`p`.`activo` = 1) order by `p`.`nombre` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_listado_clientes`
--

/*!50001 DROP VIEW IF EXISTS `vw_listado_clientes`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_listado_clientes` AS select `c`.`id_cliente` AS `id_cliente`,`c`.`nombre` AS `nombre`,`c`.`telefono` AS `telefono`,`c`.`email` AS `correo`,`c`.`activo` AS `activo`,`c`.`fecha_registro` AS `fecha_registro`,(count(distinct `p`.`id_pedido`) + (select count(0) from `pedido_online` `po` where ((`po`.`cliente_id` = `c`.`id_cliente`) and (`po`.`estatus` <> 'CANCELADO')))) AS `total_pedidos` from (`cliente` `c` left join `pedido` `p` on(((`c`.`id_cliente` = `p`.`id_cliente`) and (`p`.`activo` = 1) and (`p`.`estado` <> 'CANCELADO')))) group by `c`.`id_cliente` order by `c`.`activo` desc,`c`.`nombre` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_listado_compras`
--

/*!50001 DROP VIEW IF EXISTS `vw_listado_compras`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_listado_compras` AS select `c`.`id_compra` AS `id_compra`,`c`.`folio` AS `folio`,`c`.`fecha` AS `fecha`,`c`.`estado` AS `estado`,`c`.`costo_total` AS `costo_total`,`p`.`nombre` AS `proveedor` from (`compra` `c` join `proveedor` `p` on((`c`.`id_proveedor` = `p`.`id_proveedor`))) where (`c`.`activo` = 1) order by `c`.`fecha` desc */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_listado_materias_primas`
--

/*!50001 DROP VIEW IF EXISTS `vw_listado_materias_primas`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_listado_materias_primas` AS select `materia_prima`.`id_materia` AS `id_materia`,`materia_prima`.`nombre` AS `nombre`,`materia_prima`.`unidad_base` AS `unidad_base`,`materia_prima`.`stock_actual` AS `stock_actual`,`materia_prima`.`stock_minimo` AS `stock_minimo`,`materia_prima`.`costo_unitario` AS `costo_unitario`,`materia_prima`.`porcentaje_merma` AS `porcentaje_merma`,`materia_prima`.`activo` AS `activo`,(case when (`materia_prima`.`activo` = 0) then 'INACTIVA' when (`materia_prima`.`stock_actual` <= `materia_prima`.`stock_minimo`) then 'ALERTA' else 'OK' end) AS `estado_stock` from `materia_prima` order by `materia_prima`.`activo` desc,`materia_prima`.`nombre` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_listado_proveedores`
--

/*!50001 DROP VIEW IF EXISTS `vw_listado_proveedores`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_listado_proveedores` AS select `p`.`id_proveedor` AS `id_proveedor`,`p`.`nombre` AS `nombre`,`p`.`telefono` AS `telefono`,`p`.`email` AS `correo`,`p`.`insumos_suministra` AS `insumos_suministra`,`p`.`activo` AS `activo`,`p`.`fecha_registro` AS `fecha_registro`,count(`c`.`id_compra`) AS `compras_activas` from (`proveedor` `p` left join `compra` `c` on(((`p`.`id_proveedor` = `c`.`id_proveedor`) and (`c`.`activo` = 1) and (`c`.`estado` = 'PENDIENTE')))) group by `p`.`id_proveedor` order by `p`.`activo` desc,`p`.`nombre` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_menu_online`
--

/*!50001 DROP VIEW IF EXISTS `vw_menu_online`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_menu_online` AS select `m`.`id_item` AS `id_item`,`m`.`nombre` AS `nombre`,`m`.`descripcion` AS `descripcion`,`m`.`categoria` AS `categoria`,`m`.`precio_online` AS `precio_online`,`m`.`imagen_url` AS `imagen_url`,`m`.`visible_online` AS `visible_online`,`m`.`activo` AS `activo`,`m`.`id_producto` AS `id_producto`,coalesce(`inv`.`stock_actual`,0) AS `stock_actual`,ifnull(`cp`.`costo_produccion`,ifnull(`costo_compra`.`costo_unitario`,0)) AS `costo_produccion`,(case when (`m`.`precio_online` < ifnull(`cp`.`costo_produccion`,ifnull(`costo_compra`.`costo_unitario`,0))) then 1 else 0 end) AS `precio_bajo_costo` from (((`menu_online` `m` left join `vw_inventario_producto_terminado` `inv` on((`m`.`id_producto` = `inv`.`id_producto`))) left join `vw_costo_producto` `cp` on((`m`.`id_producto` = `cp`.`id_producto`))) left join (select `mp`.`nombre` AS `nombre`,`dc`.`costo_unitario` AS `costo_unitario`,row_number() OVER (PARTITION BY `mp`.`nombre` ORDER BY `c`.`fecha` desc )  AS `rn` from ((`detalle_compra` `dc` join `compra` `c` on((`c`.`id_compra` = `dc`.`id_compra`))) join `materia_prima` `mp` on((`mp`.`id_materia` = `dc`.`id_materia`))) where (`c`.`estado` = 'CONFIRMADA')) `costo_compra` on(((lower(`costo_compra`.`nombre`) = lower(`m`.`nombre`)) and (`costo_compra`.`rn` = 1)))) where (`m`.`activo` = 1) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_movimientos_inventario`
--

/*!50001 DROP VIEW IF EXISTS `vw_movimientos_inventario`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_movimientos_inventario` AS select `m`.`id` AS `id`,`m`.`fecha` AS `fecha`,`m`.`tipo` AS `tipo`,`m`.`cantidad` AS `cantidad`,`m`.`motivo` AS `motivo`,`p`.`nombre` AS `producto`,`p`.`id_producto` AS `id_producto`,`u`.`nombre` AS `usuario` from ((`movimiento_inventario` `m` join `producto` `p` on((`m`.`id_producto` = `p`.`id_producto`))) left join `usuario` `u` on((`m`.`id_usuario` = `u`.`id_usuario`))) order by `m`.`fecha` desc */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_orden_detalle`
--

/*!50001 DROP VIEW IF EXISTS `vw_orden_detalle`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_orden_detalle` AS select `o`.`id_orden` AS `id_orden`,`o`.`folio` AS `folio`,`o`.`id_receta` AS `id_receta`,`o`.`id_producto` AS `id_producto`,`o`.`cantidad` AS `cantidad`,`o`.`estado` AS `estado`,`o`.`fecha_creacion` AS `fecha_creacion`,`o`.`activo` AS `activo`,`o`.`id_usuario` AS `id_usuario`,`u`.`nombre` AS `usuario_nombre`,`p`.`nombre` AS `producto_nombre` from (((`orden_produccion` `o` left join `usuario` `u` on((`o`.`id_usuario` = `u`.`id_usuario`))) left join `receta` `r` on((`o`.`id_receta` = `r`.`id_receta`))) left join `producto` `p` on((`r`.`id_producto` = `p`.`id_producto`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_orden_ingredientes`
--

/*!50001 DROP VIEW IF EXISTS `vw_orden_ingredientes`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_orden_ingredientes` AS select `o`.`id_orden` AS `id_orden`,`o`.`cantidad` AS `orden_cantidad`,`o`.`id_receta` AS `id_receta`,`mp`.`nombre` AS `nombre_materia`,`mp`.`unidad_base` AS `unidad_base`,`dr`.`cantidad` AS `cantidad_unitaria`,(`dr`.`cantidad` * `o`.`cantidad`) AS `cantidad_total`,`mp`.`porcentaje_merma` AS `porcentaje_merma`,((`dr`.`cantidad` * `o`.`cantidad`) * (1 + (`mp`.`porcentaje_merma` / 100))) AS `cantidad_con_merma` from ((`orden_produccion` `o` join `detalle_receta` `dr` on((`o`.`id_receta` = `dr`.`id_receta`))) join `materia_prima` `mp` on((`dr`.`id_materia` = `mp`.`id_materia`))) where (`o`.`activo` = 1) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_orden_ultimo_folio`
--

/*!50001 DROP VIEW IF EXISTS `vw_orden_ultimo_folio`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_orden_ultimo_folio` AS select `orden_produccion`.`folio` AS `folio` from `orden_produccion` order by `orden_produccion`.`id_orden` desc limit 1 */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_orden_verificar_stock`
--

/*!50001 DROP VIEW IF EXISTS `vw_orden_verificar_stock`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_orden_verificar_stock` AS select `dr`.`id_receta` AS `id_receta`,`mp`.`nombre` AS `nombre`,`mp`.`unidad_base` AS `unidad_base`,`mp`.`stock_actual` AS `stock_actual`,`dr`.`cantidad` AS `cantidad_por_unidad`,`mp`.`porcentaje_merma` AS `porcentaje_merma` from (`detalle_receta` `dr` join `materia_prima` `mp` on((`dr`.`id_materia` = `mp`.`id_materia`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_ordenes_contadores`
--

/*!50001 DROP VIEW IF EXISTS `vw_ordenes_contadores`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_ordenes_contadores` AS select coalesce(sum((case when (`orden_produccion`.`estado` = 'PENDIENTE') then 1 else 0 end)),0) AS `PENDIENTE`,coalesce(sum((case when (`orden_produccion`.`estado` = 'EN_PROCESO') then 1 else 0 end)),0) AS `EN_PROCESO`,coalesce(sum((case when (`orden_produccion`.`estado` = 'COMPLETADA') then 1 else 0 end)),0) AS `COMPLETADA`,coalesce(sum((case when (`orden_produccion`.`estado` = 'CANCELADA') then 1 else 0 end)),0) AS `CANCELADA` from `orden_produccion` where (`orden_produccion`.`activo` = 1) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_ordenes_disponibles`
--

/*!50001 DROP VIEW IF EXISTS `vw_ordenes_disponibles`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_ordenes_disponibles` AS select `o`.`id_orden` AS `id_orden`,`o`.`folio` AS `folio`,`p`.`nombre` AS `producto`,`o`.`estado` AS `estado`,`o`.`cantidad` AS `cantidad` from ((`orden_produccion` `o` join `receta` `r` on((`o`.`id_receta` = `r`.`id_receta`))) join `producto` `p` on((`r`.`id_producto` = `p`.`id_producto`))) where ((`o`.`estado` in ('PENDIENTE','EN_PROCESO')) and (`o`.`activo` = 1)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_ordenes_listar`
--

/*!50001 DROP VIEW IF EXISTS `vw_ordenes_listar`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_ordenes_listar` AS select `op`.`id_orden` AS `id_orden`,`op`.`folio` AS `folio`,`op`.`estado` AS `estado`,`op`.`cantidad` AS `cantidad`,`op`.`fecha_creacion` AS `fecha_creacion`,`p`.`nombre` AS `producto`,(`op`.`folio` like 'OP-AUTO-%') AS `es_automatica` from ((`orden_produccion` `op` join `receta` `r` on((`op`.`id_receta` = `r`.`id_receta`))) join `producto` `p` on((`r`.`id_producto` = `p`.`id_producto`))) where (`op`.`activo` = 1) order by `op`.`fecha_creacion` desc */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_ordenes_produccion_pendientes_auto`
--

/*!50001 DROP VIEW IF EXISTS `vw_ordenes_produccion_pendientes_auto`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_ordenes_produccion_pendientes_auto` AS select `op`.`id_orden` AS `id_orden`,`op`.`folio` AS `folio`,`op`.`estado` AS `estado`,`op`.`cantidad` AS `cantidad`,`op`.`fecha_creacion` AS `fecha_creacion`,`p`.`nombre` AS `producto`,(`op`.`folio` like 'OP-AUTO-%') AS `es_automatica`,`p`.`stock_actual` AS `stock_actual` from ((`orden_produccion` `op` join `receta` `r` on((`op`.`id_receta` = `r`.`id_receta`))) join `producto` `p` on((`r`.`id_producto` = `p`.`id_producto`))) where ((`op`.`estado` in ('PENDIENTE','EN_PROCESO')) and (`op`.`activo` = 1)) order by (`op`.`folio` like 'OP-AUTO-%') desc,`op`.`fecha_creacion` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_pedidos_detalle`
--

/*!50001 DROP VIEW IF EXISTS `vw_pedidos_detalle`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_pedidos_detalle` AS select `p`.`id_pedido` AS `id_pedido`,`p`.`estado` AS `estado`,`p`.`subtotal` AS `subtotal`,`p`.`impuestos` AS `impuestos`,`p`.`total` AS `total`,`p`.`fecha` AS `fecha`,`c`.`nombre` AS `cliente`,`u`.`nombre` AS `vendedor` from ((`pedido` `p` join `cliente` `c` on((`p`.`id_cliente` = `c`.`id_cliente`))) join `usuario` `u` on((`p`.`id_usuario` = `u`.`id_usuario`))) where (`p`.`activo` = 1) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_pedidos_online`
--

/*!50001 DROP VIEW IF EXISTS `vw_pedidos_online`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_pedidos_online` AS select `po`.`id_pedido_online` AS `id`,`po`.`folio` AS `folio`,`po`.`cliente_nombre` AS `cliente_nombre`,`po`.`cliente_telefono` AS `cliente_telefono`,`po`.`direccion_envio` AS `direccion_envio`,`po`.`tipo_entrega` AS `tipo_entrega`,`po`.`estatus` AS `estatus`,`po`.`total` AS `total`,`po`.`fecha_pedido` AS `fecha_pedido`,`po`.`fecha_asignacion` AS `fecha_asignacion`,`po`.`fecha_entrega` AS `fecha_entrega`,`r`.`nombre` AS `repartidor`,`u`.`nombre` AS `responsable`,timestampdiff(MINUTE,`po`.`fecha_pedido`,now()) AS `minutos_espera`,group_concat(`m`.`nombre` order by `m`.`nombre` ASC separator ', ') AS `productos` from ((((`pedido_online` `po` left join `repartidor` `r` on((`po`.`id_repartidor` = `r`.`id_repartidor`))) left join `usuario` `u` on((`po`.`id_usuario_cambio` = `u`.`id_usuario`))) left join `detalle_pedido_online` `d` on((`po`.`id_pedido_online` = `d`.`id_pedido_online`))) left join `menu_online` `m` on((`d`.`id_item_menu` = `m`.`id_item`))) group by `po`.`id_pedido_online`,`po`.`folio`,`po`.`cliente_nombre`,`po`.`cliente_telefono`,`po`.`direccion_envio`,`po`.`tipo_entrega`,`po`.`estatus`,`po`.`total`,`po`.`fecha_pedido`,`po`.`fecha_asignacion`,`po`.`fecha_entrega`,`r`.`nombre`,`u`.`nombre` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_pedidos_online_contadores`
--

/*!50001 DROP VIEW IF EXISTS `vw_pedidos_online_contadores`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_pedidos_online_contadores` AS select coalesce(sum((case when (`pedido_online`.`estatus` = 'NUEVO') then 1 else 0 end)),0) AS `NUEVO`,coalesce(sum((case when (`pedido_online`.`estatus` = 'PREPARANDO') then 1 else 0 end)),0) AS `PREPARANDO`,coalesce(sum((case when (`pedido_online`.`estatus` = 'EN_CAMINO') then 1 else 0 end)),0) AS `EN_CAMINO`,coalesce(sum((case when (`pedido_online`.`estatus` = 'ENTREGADO') then 1 else 0 end)),0) AS `ENTREGADO`,coalesce(sum((case when (`pedido_online`.`estatus` = 'CANCELADO') then 1 else 0 end)),0) AS `CANCELADO` from `pedido_online` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_pedidos_sucursal`
--

/*!50001 DROP VIEW IF EXISTS `vw_pedidos_sucursal`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_pedidos_sucursal` AS select `p`.`id_pedido` AS `id_pedido`,`p`.`folio` AS `folio`,`p`.`mesa` AS `mesa`,`p`.`canal` AS `canal`,`p`.`estado` AS `estado`,`p`.`subtotal` AS `subtotal`,`p`.`impuestos` AS `impuestos`,`p`.`total` AS `total`,`p`.`fecha` AS `fecha`,`p`.`tipo_entrega` AS `tipo_entrega`,coalesce(`c`.`nombre`,'Sin cliente') AS `cliente`,coalesce(`c`.`email`,'') AS `cliente_email`,coalesce(`c`.`telefono`,'') AS `cliente_telefono`,`u`.`nombre` AS `vendedor`,`u`.`id_usuario` AS `id_vendedor` from ((`pedido` `p` left join `cliente` `c` on((`p`.`id_cliente` = `c`.`id_cliente`))) left join `usuario` `u` on((`p`.`id_usuario` = `u`.`id_usuario`))) where ((`p`.`activo` = 1) and (`p`.`canal` = 'sucursal')) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_productos_mas_vendidos`
--

/*!50001 DROP VIEW IF EXISTS `vw_productos_mas_vendidos`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_productos_mas_vendidos` AS select `pr`.`id_producto` AS `id_producto`,`pr`.`nombre` AS `nombre`,sum(`dp`.`cantidad`) AS `total_vendido`,sum((`dp`.`cantidad` * `dp`.`precio_unitario`)) AS `total_ingresos` from ((`detalle_pedido` `dp` join `producto` `pr` on((`dp`.`id_producto` = `pr`.`id_producto`))) join `pedido` `p` on((`dp`.`id_pedido` = `p`.`id_pedido`))) where (`p`.`estado` = 'ENTREGADO') group by `pr`.`id_producto`,`pr`.`nombre` order by `total_vendido` desc */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_receta_ingredientes`
--

/*!50001 DROP VIEW IF EXISTS `vw_receta_ingredientes`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_receta_ingredientes` AS select `dr`.`id_receta` AS `id_receta`,`dr`.`id_detalle_receta` AS `id_detalle_receta`,`mp`.`nombre` AS `nombre_materia`,`mp`.`unidad_base` AS `unidad_base`,`dr`.`cantidad` AS `cantidad`,`mp`.`costo_unitario` AS `costo_unitario`,(`dr`.`cantidad` * `mp`.`costo_unitario`) AS `subtotal` from (`detalle_receta` `dr` join `materia_prima` `mp` on((`dr`.`id_materia` = `mp`.`id_materia`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_receta_ordenes_activas`
--

/*!50001 DROP VIEW IF EXISTS `vw_receta_ordenes_activas`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_receta_ordenes_activas` AS select `orden_produccion`.`id_receta` AS `id_receta`,count(0) AS `total_ordenes_activas` from `orden_produccion` where ((`orden_produccion`.`estado` in ('PENDIENTE','EN_PROCESO')) and (`orden_produccion`.`activo` = 1)) group by `orden_produccion`.`id_receta` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_receta_por_producto`
--

/*!50001 DROP VIEW IF EXISTS `vw_receta_por_producto`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_receta_por_producto` AS select `r`.`id_receta` AS `id_receta`,`p`.`id_producto` AS `id_producto`,`p`.`nombre` AS `producto_nombre` from (`receta` `r` join `producto` `p` on((`r`.`id_producto` = `p`.`id_producto`))) where (`r`.`activo` = 1) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_receta_total_ingredientes`
--

/*!50001 DROP VIEW IF EXISTS `vw_receta_total_ingredientes`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_receta_total_ingredientes` AS select `detalle_receta`.`id_receta` AS `id_receta`,count(0) AS `total_ingredientes` from `detalle_receta` group by `detalle_receta`.`id_receta` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_recetas_activas`
--

/*!50001 DROP VIEW IF EXISTS `vw_recetas_activas`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_recetas_activas` AS select `r`.`id_receta` AS `id_receta`,`r`.`id_producto` AS `id_producto`,`r`.`rendimiento` AS `rendimiento`,`p`.`nombre` AS `producto_nombre`,`p`.`descripcion` AS `descripcion`,`p`.`precio` AS `precio` from (`receta` `r` join `producto` `p` on((`r`.`id_producto` = `p`.`id_producto`))) where ((`r`.`activo` = 1) and (`p`.`activo` = 1)) order by `p`.`nombre` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_recetas_listar`
--

/*!50001 DROP VIEW IF EXISTS `vw_recetas_listar`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_recetas_listar` AS select `r`.`id_receta` AS `id_receta`,`p`.`id_producto` AS `id_producto`,`p`.`nombre` AS `nombre`,`p`.`descripcion` AS `descripcion`,`p`.`precio` AS `precio`,`r`.`rendimiento` AS `rendimiento`,`r`.`activo` AS `activo`,count(`dr`.`id_detalle_receta`) AS `total_ingredientes`,coalesce(sum((`dr`.`cantidad` * `mp`.`costo_unitario`)),0) AS `costo_produccion` from (((`receta` `r` join `producto` `p` on((`r`.`id_producto` = `p`.`id_producto`))) left join `detalle_receta` `dr` on((`dr`.`id_receta` = `r`.`id_receta`))) left join `materia_prima` `mp` on((`mp`.`id_materia` = `dr`.`id_materia`))) where (`r`.`activo` = 1) group by `r`.`id_receta`,`p`.`id_producto`,`p`.`nombre`,`p`.`descripcion`,`p`.`precio`,`r`.`rendimiento`,`r`.`activo` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_repartidores_disponibles`
--

/*!50001 DROP VIEW IF EXISTS `vw_repartidores_disponibles`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_repartidores_disponibles` AS select `repartidor`.`id_repartidor` AS `id_repartidor`,`repartidor`.`nombre` AS `nombre`,`repartidor`.`vehiculo` AS `vehiculo`,`repartidor`.`telefono` AS `telefono` from `repartidor` where ((`repartidor`.`disponible` = 1) and (`repartidor`.`activo` = 1)) order by `repartidor`.`nombre` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_resumen_corte_hoy`
--

/*!50001 DROP VIEW IF EXISTS `vw_resumen_corte_hoy`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_resumen_corte_hoy` AS select (ifnull((select sum(`pedido`.`total`) from `pedido` where ((cast(`pedido`.`fecha` as date) = curdate()) and (`pedido`.`estado` = 'ENTREGADO'))),0) + ifnull((select sum(`pedido_online`.`total`) from `pedido_online` where ((cast(`pedido_online`.`fecha_pedido` as date) = curdate()) and (`pedido_online`.`estatus` = 'ENTREGADO'))),0)) AS `total_ventas`,ifnull((select sum(`salida_efectivo`.`monto`) from `salida_efectivo` where (cast(`salida_efectivo`.`fecha` as date) = curdate())),0) AS `total_salidas`,(ifnull((select count(0) from `pedido` where ((cast(`pedido`.`fecha` as date) = curdate()) and (`pedido`.`estado` = 'ENTREGADO'))),0) + ifnull((select count(0) from `pedido_online` where ((cast(`pedido_online`.`fecha_pedido` as date) = curdate()) and (`pedido_online`.`estatus` = 'ENTREGADO'))),0)) AS `num_pedidos`,(ifnull((select sum(`pedido`.`total`) from `pedido` where ((cast(`pedido`.`fecha` as date) = curdate()) and (`pedido`.`estado` = 'ENTREGADO'))),0) + (ifnull((select sum(`pedido_online`.`total`) from `pedido_online` where ((cast(`pedido_online`.`fecha_pedido` as date) = curdate()) and (`pedido_online`.`estatus` = 'ENTREGADO'))),0) / nullif((ifnull((select count(0) from `pedido` where ((cast(`pedido`.`fecha` as date) = curdate()) and (`pedido`.`estado` = 'ENTREGADO'))),0) + ifnull((select count(0) from `pedido_online` where ((cast(`pedido_online`.`fecha_pedido` as date) = curdate()) and (`pedido_online`.`estatus` = 'ENTREGADO'))),0)),0))) AS `ticket_promedio` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_solicitud_por_id`
--

/*!50001 DROP VIEW IF EXISTS `vw_solicitud_por_id`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_solicitud_por_id` AS select `s`.`id_solicitud` AS `id_solicitud`,`s`.`id_producto` AS `id_producto`,`s`.`cantidad` AS `cantidad`,`s`.`estado` AS `estado`,`s`.`fecha` AS `fecha`,`s`.`id_orden` AS `id_orden`,`s`.`id_usuario` AS `id_usuario`,`p`.`nombre` AS `producto_nombre` from (`solicitud_produccion` `s` join `producto` `p` on((`s`.`id_producto` = `p`.`id_producto`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_solicitudes_listar`
--

/*!50001 DROP VIEW IF EXISTS `vw_solicitudes_listar`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_solicitudes_listar` AS select `s`.`id_solicitud` AS `id_solicitud`,`p`.`nombre` AS `producto`,`s`.`cantidad` AS `cantidad_solicitada`,`s`.`estado` AS `estado`,`s`.`fecha` AS `fecha`,`u`.`nombre` AS `solicitante`,`o`.`folio` AS `orden_folio`,`o`.`estado` AS `orden_estado`,`o`.`cantidad` AS `cantidad_producida`,`s`.`id_orden` AS `id_orden` from (((`solicitud_produccion` `s` join `producto` `p` on((`s`.`id_producto` = `p`.`id_producto`))) left join `usuario` `u` on((`s`.`id_usuario` = `u`.`id_usuario`))) left join `orden_produccion` `o` on((`s`.`id_orden` = `o`.`id_orden`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_top_productos_rango`
--

/*!50001 DROP VIEW IF EXISTS `vw_top_productos_rango`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_top_productos_rango` AS select `combinado`.`nombre` AS `nombre`,sum(`combinado`.`total_vendido`) AS `total_vendido`,sum(`combinado`.`total_ingresos`) AS `total_ingresos` from (select `pr`.`nombre` AS `nombre`,sum(`dp`.`cantidad`) AS `total_vendido`,sum((`dp`.`cantidad` * `dp`.`precio_unitario`)) AS `total_ingresos` from ((`detalle_pedido` `dp` join `producto` `pr` on((`dp`.`id_producto` = `pr`.`id_producto`))) join `pedido` `p` on((`dp`.`id_pedido` = `p`.`id_pedido`))) where ((`p`.`estado` = 'ENTREGADO') and (`pr`.`control_stock` = 'PRODUCTO')) group by `pr`.`id_producto`,`pr`.`nombre` union all select `pr`.`nombre` AS `nombre`,sum(`dpo`.`cantidad`) AS `total_vendido`,sum((`dpo`.`cantidad` * `dpo`.`precio_unitario`)) AS `total_ingresos` from (((`detalle_pedido_online` `dpo` join `menu_online` `mo` on((`mo`.`id_item` = `dpo`.`id_item_menu`))) join `producto` `pr` on((`pr`.`id_producto` = `mo`.`id_producto`))) join `pedido_online` `po` on((`po`.`id_pedido_online` = `dpo`.`id_pedido_online`))) where ((`po`.`estatus` = 'ENTREGADO') and (`pr`.`control_stock` = 'PRODUCTO')) group by `pr`.`id_producto`,`pr`.`nombre`) `combinado` group by `combinado`.`nombre` order by `total_vendido` desc */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_usuarios`
--

/*!50001 DROP VIEW IF EXISTS `vw_usuarios`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_usuarios` AS select `u`.`id_usuario` AS `id_usuario`,`u`.`nombre` AS `nombre_completo`,`u`.`username` AS `nombre_usuario`,`u`.`activo` AS `activo`,`u`.`bloqueado` AS `bloqueado`,`u`.`intentos_fallidos` AS `intentos_fallidos`,`u`.`ultimo_acceso` AS `ultimo_acceso`,`u`.`fecha_creacion` AS `fecha_creacion`,`r`.`id_rol` AS `id_rol`,`r`.`nombre` AS `rol_nombre` from (`usuario` `u` join `rol` `r` on((`u`.`id_rol` = `r`.`id_rol`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_utilidad_producto`
--

/*!50001 DROP VIEW IF EXISTS `vw_utilidad_producto`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_utilidad_producto` AS select `pr`.`id_producto` AS `id_producto`,`pr`.`nombre` AS `nombre`,`pr`.`precio` AS `precio_venta`,ifnull(`cp`.`costo_produccion`,ifnull(`costo_compra`.`costo_unitario`,0)) AS `costo_produccion`,(`pr`.`precio` - ifnull(`cp`.`costo_produccion`,ifnull(`costo_compra`.`costo_unitario`,0))) AS `utilidad_unitaria`,round(((1 - (ifnull(`cp`.`costo_produccion`,ifnull(`costo_compra`.`costo_unitario`,0)) / nullif(`pr`.`precio`,0))) * 100),2) AS `margen_porcentaje` from ((`producto` `pr` left join `vw_costo_producto` `cp` on((`cp`.`id_producto` = `pr`.`id_producto`))) left join (select `mp`.`nombre` AS `nombre`,`dc`.`costo_unitario` AS `costo_unitario`,row_number() OVER (PARTITION BY `mp`.`nombre` ORDER BY `c`.`fecha` desc )  AS `rn` from ((`detalle_compra` `dc` join `compra` `c` on((`c`.`id_compra` = `dc`.`id_compra`))) join `materia_prima` `mp` on((`mp`.`id_materia` = `dc`.`id_materia`))) where (`c`.`estado` = 'CONFIRMADA')) `costo_compra` on(((lower(`costo_compra`.`nombre`) = lower(`pr`.`nombre`)) and (`costo_compra`.`rn` = 1)))) where (`pr`.`activo` = 1) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_ventas_diarias`
--

/*!50001 DROP VIEW IF EXISTS `vw_ventas_diarias`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_ventas_diarias` AS select cast(`pedido`.`fecha` as date) AS `fecha`,sum(`pedido`.`total`) AS `total_ventas`,count(0) AS `cantidad_pedidos` from `pedido` where (`pedido`.`estado` = 'ENTREGADO') group by cast(`pedido`.`fecha` as date) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_ventas_mensuales`
--

/*!50001 DROP VIEW IF EXISTS `vw_ventas_mensuales`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_ventas_mensuales` AS select year(`pedido`.`fecha`) AS `anio`,month(`pedido`.`fecha`) AS `mes`,sum(`pedido`.`total`) AS `total_ventas`,count(0) AS `cantidad_pedidos` from `pedido` where (`pedido`.`estado` = 'ENTREGADO') group by year(`pedido`.`fecha`),month(`pedido`.`fecha`) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_ventas_mensuales_rango`
--

/*!50001 DROP VIEW IF EXISTS `vw_ventas_mensuales_rango`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_ventas_mensuales_rango` AS select year(`pedido`.`fecha`) AS `anio`,month(`pedido`.`fecha`) AS `mes_numero`,date_format(`pedido`.`fecha`,'%b %Y') AS `mes`,sum(`pedido`.`total`) AS `total_ventas`,count(0) AS `cantidad_pedidos` from `pedido` where (`pedido`.`estado` = 'ENTREGADO') group by year(`pedido`.`fecha`),month(`pedido`.`fecha`),date_format(`pedido`.`fecha`,'%b %Y') */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-04-17 15:40:17
