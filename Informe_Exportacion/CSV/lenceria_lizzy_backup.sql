-- MySQL dump 10.13  Distrib 8.0.46, for Linux (x86_64)
--
-- Host: localhost    Database: ropainterior_db
-- ------------------------------------------------------
-- Server version	8.0.46-0ubuntu0.24.04.3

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
-- Table structure for table `auth_group`
--

DROP TABLE IF EXISTS `auth_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group`
--

LOCK TABLES `auth_group` WRITE;
/*!40000 ALTER TABLE `auth_group` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_group` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_group_permissions`
--

DROP TABLE IF EXISTS `auth_group_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `group_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group_permissions`
--

LOCK TABLES `auth_group_permissions` WRITE;
/*!40000 ALTER TABLE `auth_group_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_group_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_permission`
--

DROP TABLE IF EXISTS `auth_permission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_permission` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `content_type_id` int NOT NULL,
  `codename` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=85 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_permission`
--

LOCK TABLES `auth_permission` WRITE;
/*!40000 ALTER TABLE `auth_permission` DISABLE KEYS */;
INSERT INTO `auth_permission` VALUES (1,'Can add log entry',1,'add_logentry'),(2,'Can change log entry',1,'change_logentry'),(3,'Can delete log entry',1,'delete_logentry'),(4,'Can view log entry',1,'view_logentry'),(5,'Can add permission',3,'add_permission'),(6,'Can change permission',3,'change_permission'),(7,'Can delete permission',3,'delete_permission'),(8,'Can view permission',3,'view_permission'),(9,'Can add group',2,'add_group'),(10,'Can change group',2,'change_group'),(11,'Can delete group',2,'delete_group'),(12,'Can view group',2,'view_group'),(13,'Can add user',4,'add_user'),(14,'Can change user',4,'change_user'),(15,'Can delete user',4,'delete_user'),(16,'Can view user',4,'view_user'),(17,'Can add content type',5,'add_contenttype'),(18,'Can change content type',5,'change_contenttype'),(19,'Can delete content type',5,'delete_contenttype'),(20,'Can view content type',5,'view_contenttype'),(21,'Can add session',6,'add_session'),(22,'Can change session',6,'change_session'),(23,'Can delete session',6,'delete_session'),(24,'Can view session',6,'view_session'),(25,'Can add Categoría',7,'add_categoria'),(26,'Can change Categoría',7,'change_categoria'),(27,'Can delete Categoría',7,'delete_categoria'),(28,'Can view Categoría',7,'view_categoria'),(29,'Can add Configuración del negocio',8,'add_configuracionnegocio'),(30,'Can change Configuración del negocio',8,'change_configuracionnegocio'),(31,'Can delete Configuración del negocio',8,'delete_configuracionnegocio'),(32,'Can view Configuración del negocio',8,'view_configuracionnegocio'),(33,'Can add Producto',10,'add_producto'),(34,'Can change Producto',10,'change_producto'),(35,'Can delete Producto',10,'delete_producto'),(36,'Can view Producto',10,'view_producto'),(37,'Can add Imagen de producto',9,'add_imagenproducto'),(38,'Can change Imagen de producto',9,'change_imagenproducto'),(39,'Can delete Imagen de producto',9,'delete_imagenproducto'),(40,'Can view Imagen de producto',9,'view_imagenproducto'),(41,'Can add Subcategoría',11,'add_subcategoria'),(42,'Can change Subcategoría',11,'change_subcategoria'),(43,'Can delete Subcategoría',11,'delete_subcategoria'),(44,'Can view Subcategoría',11,'view_subcategoria'),(45,'Can add Favorito',12,'add_favorito'),(46,'Can change Favorito',12,'change_favorito'),(47,'Can delete Favorito',12,'delete_favorito'),(48,'Can view Favorito',12,'view_favorito'),(49,'Can add Perfil de clienta',13,'add_perfilcliente'),(50,'Can change Perfil de clienta',13,'change_perfilcliente'),(51,'Can delete Perfil de clienta',13,'delete_perfilcliente'),(52,'Can view Perfil de clienta',13,'view_perfilcliente'),(53,'Can add Dirección de entrega',14,'add_direccionentrega'),(54,'Can change Dirección de entrega',14,'change_direccionentrega'),(55,'Can delete Dirección de entrega',14,'delete_direccionentrega'),(56,'Can view Dirección de entrega',14,'view_direccionentrega'),(57,'Can add Pedido',17,'add_pedido'),(58,'Can change Pedido',17,'change_pedido'),(59,'Can delete Pedido',17,'delete_pedido'),(60,'Can view Pedido',17,'view_pedido'),(61,'Can add Ítem de pedido',15,'add_itempedido'),(62,'Can change Ítem de pedido',15,'change_itempedido'),(63,'Can delete Ítem de pedido',15,'delete_itempedido'),(64,'Can view Ítem de pedido',15,'view_itempedido'),(65,'Can add Pago',16,'add_pago'),(66,'Can change Pago',16,'change_pago'),(67,'Can delete Pago',16,'delete_pago'),(68,'Can view Pago',16,'view_pago'),(69,'Can add Mensaje',18,'add_mensaje'),(70,'Can change Mensaje',18,'change_mensaje'),(71,'Can delete Mensaje',18,'delete_mensaje'),(72,'Can view Mensaje',18,'view_mensaje'),(73,'Can add imagen mensaje',19,'add_imagenmensaje'),(74,'Can change imagen mensaje',19,'change_imagenmensaje'),(75,'Can delete imagen mensaje',19,'delete_imagenmensaje'),(76,'Can view imagen mensaje',19,'view_imagenmensaje'),(77,'Can add Variante de producto',20,'add_varianteproducto'),(78,'Can change Variante de producto',20,'change_varianteproducto'),(79,'Can delete Variante de producto',20,'delete_varianteproducto'),(80,'Can view Variante de producto',20,'view_varianteproducto'),(81,'Can add Carrito guardado',21,'add_carritoguardado'),(82,'Can change Carrito guardado',21,'change_carritoguardado'),(83,'Can delete Carrito guardado',21,'delete_carritoguardado'),(84,'Can view Carrito guardado',21,'view_carritoguardado');
/*!40000 ALTER TABLE `auth_permission` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user`
--

DROP TABLE IF EXISTS `auth_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user` (
  `id` int NOT NULL AUTO_INCREMENT,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=73 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user`
--

LOCK TABLES `auth_user` WRITE;
/*!40000 ALTER TABLE `auth_user` DISABLE KEYS */;
INSERT INTO `auth_user` VALUES (6,'pbkdf2_sha256$1200000$5P0CRsapTlizlbxuBI4Aeu$OYNHYrKsyQ3/Sd2RwTyy/YqxOw/nYfF0SBOp8vGupK0=','2026-08-24 03:09:26.589558',1,'touken','Lizzy Leyla','Baron Barrero','',1,1,'2026-08-02 01:30:51.000000'),(7,'pbkdf2_sha256$1200000$F0Fq7FWayCCXU67ecImUPe$4upfKEt5aMCMEFj5Et3BgRVAqfELZYAkMk4eGK6mT/A=','2026-08-03 02:59:00.262933',0,'touken_1','','','touken_1@gmail.com',0,1,'2026-08-02 14:06:21.968541'),(10,'pbkdf2_sha256$1200000$4hG1U0uJImpiHqY9Bhw7j7$7UcrrXiy4wTxXnax80+WaUm0VVrTHI4pUXs8qeLv+6I=','2026-08-03 00:41:34.937858',0,'touken_2','','','touken_2@gmail.com',0,1,'2026-08-03 00:41:33.292810'),(11,'pbkdf2_sha256$1200000$CXtLbRNwa9nHr6QLAfuqqP$qNpBa1YZ+96AaAHR781+buHq0k1jlmfieRQSDg2RY8w=','2026-08-03 01:09:07.130364',0,'touken_3','','','touken_3@gmail.com',0,1,'2026-08-03 00:50:56.508047'),(12,'pbkdf2_sha256$1200000$0PLiH8DUFfIn1hSrECXur0$il8dgBE6e+bpDDweoVc6J0Opsa2O9wsXdKEn44jPDgc=','2026-08-03 00:59:01.613485',0,'touken_4','','','touken_4@gmail.com',0,1,'2026-08-03 00:52:35.988464'),(13,'pbkdf2_sha256$1200000$ax5ydo51SmzAn5QxM62Msl$oH1KPotZv3cOw1RAiDsM+TJ7/h0013zwFzmL+ES2lOw=','2026-08-24 00:22:32.173787',0,'usuario_prueba_mujer','','','usuario_prueba_mujer@gmail.com',0,1,'2026-08-03 04:39:04.422050'),(14,'pbkdf2_sha256$1200000$FAIWufKlQawvj6AliviSCL$ZQw7i2QQ6qHLaDwPlySDV3mLScYDl17QRT0M7E1CAwA=','2026-08-03 04:42:02.491971',0,'usuario_prueba_hombre','','','usuario_prueba_hombre@gmail.com',0,1,'2026-08-03 04:41:59.988090'),(15,'pbkdf2_sha256$1200000$fhlCPUKuOnaCnp4nylbRsB$F02Ut9EFse/vgp6Tvd6QSSxnBPhtomLXXo2l2iQ2Eec=','2026-08-03 04:45:34.228337',0,'usuario_prueba','','','usuario_prueba@gmail.com',0,1,'2026-08-03 04:45:32.084204'),(16,'pbkdf2_sha256$1200000$cVSjvuFHRr6gUpC2ZfGi70$9Qtimt15bKCAAM6efGP6Yt6LdRlI2uGpwV2TmE64k1o=','2026-08-24 02:31:22.463897',0,'Mateo','','','mateo@gmail.com',0,1,'2026-08-21 21:50:06.362834'),(17,'pbkdf2_sha256$1200000$gkzC7dR2B732Z1ajV555rd$H6EkqsSQ1oyoqzkwOkmtL/qm+D2acAUHd0mD3Wue7nM=','2026-08-24 01:52:07.014887',0,'Diego','','','diego@gmail.com',0,1,'2026-08-21 21:51:33.145233'),(18,'pbkdf2_sha256$1200000$xqmLsi8OvXy0w3y7R6I4Fu$T8sBv/Rb/ObcOU/y4NtBlT037AyO69JOctsHti485pM=','2026-08-24 03:06:40.029275',0,'Sebastián','','','sebastian@gmail.com',0,1,'2026-08-21 21:52:49.349455'),(19,'pbkdf2_sha256$1200000$7jj4wpnIAO8I2GrveZfhg3$DkPHbbfIENHih+EuNvJtjscfdjR1V1DBpS3u8jUqMtE=','2026-08-21 21:54:27.806025',0,'Joaquín','','','joaquin@gmail.com',0,1,'2026-08-21 21:54:23.726518'),(20,'pbkdf2_sha256$1200000$RMoIJrcMHqHglbOO4s9vGZ$r1IU1FJGjpyaENRLKjHfMaklyIM7E6ycjedxq+WUjfI=','2026-08-24 02:32:54.369415',0,'Nicolás','','','nicolas@gmail.com',0,1,'2026-08-21 21:55:43.320982'),(21,'pbkdf2_sha256$1200000$piTPOYx1tlyQcqtwWfsbnE$M28SUV/Uq7bRgRZNHyxX8QAm5h0N6kJSnTxeGG4MRiU=','2026-08-24 01:53:55.314590',0,'Emiliano','','','emiliano@gmail.com',0,1,'2026-08-21 21:56:58.145866'),(22,'pbkdf2_sha256$1200000$SssNnK59kSohmYT3XlyqiV$RBM3/21KepLLFqOmR8LdabwLsgePUaUAr1adDlgDYKg=','2026-08-24 02:34:14.551569',0,'Santiago','','','santiago@gmail.com',0,1,'2026-08-21 21:57:59.102039'),(23,'pbkdf2_sha256$1200000$HfsvyInWT98UrUQo7UQGjW$gVFW7zJQ1p2fVjYLgjZLEaCM02YztGqyELuLtsTuUEI=','2026-08-23 17:45:47.402095',0,'Valentina','','','valentina@gmail.com',0,1,'2026-08-23 17:45:41.945408'),(24,'pbkdf2_sha256$1200000$DYjlLn81RF98CQy2BgRn2o$CUp8Fdyw/UcH9t3MxVwnZM6zdDUZOe1AEoUyY1nRfCQ=','2026-08-24 00:52:18.499980',0,'Camila','','','camila@gmail.com',0,1,'2026-08-23 17:47:56.243764'),(25,'pbkdf2_sha256$1200000$MwmRTnuNwiba7LCev9BJD2$rtWJiX6mpC09eYtz510NEWn9gTfGYmEE+n6RqUSy/0k=','2026-08-24 01:23:16.204006',0,'Sofía','','','sofia@gmail.com',0,1,'2026-08-23 17:54:12.872081'),(26,'pbkdf2_sha256$1200000$15UYDq0EStZ6qAsZ7kA3Ay$MXxjdhoNL8TSoGUyV72p1z0zlKrjlctzxLpG72oghkk=','2026-08-24 00:59:45.189670',0,'Isabella','','','isabella@gmail.com',0,1,'2026-08-23 17:55:18.314406'),(27,'pbkdf2_sha256$1200000$XRDfQWpBmUNa2gzTAD4XR8$6suktPKxeTJ5xtOS9Sch/yXxLGHbA+haU4RaIGraQKw=','2026-08-24 01:20:39.998792',0,'Renata','','','renata@gmail.com',0,1,'2026-08-23 17:56:58.782486'),(28,'pbkdf2_sha256$1200000$6gkPAzEMtduEQEAHEvxngd$MBJIhlIeGRYVF+4ARJ2RFw5U8hLQBoK+yxDgkIrCL6k=','2026-08-24 00:53:43.078255',0,'Antonella','','','antonella@gmail.com',0,1,'2026-08-23 17:58:43.172740'),(29,'pbkdf2_sha256$1200000$eH8j7HX8W1xBxZz27VCyks$MXwEBU6iiWSF54uJxFuvSb9nA7YAwVcSiol8hG1+CpY=','2026-08-24 00:57:20.051811',0,'Fernanda','','','fernanda@gmail.com',0,1,'2026-08-23 17:59:55.256525'),(30,'pbkdf2_sha256$1200000$Z1sfvvVw3bghTei3ughR5V$0/cvViaz72mx6FjMSsBmZ1j9UWj6b0ioLHbZNXbdKBw=','2026-08-24 00:55:25.678420',0,'Daniela','','','daniela@gmail.com',0,1,'2026-08-23 18:01:25.524311'),(31,'pbkdf2_sha256$1200000$u9myn276xmAiu42bErrpQH$hN7yTmcSo9i/WItuYhy0uucDj9r7cH0gbkKyIf1O/3M=','2026-08-24 01:13:59.241843',0,'Paula','','','paula@gmail.com',0,1,'2026-08-23 18:02:32.420942'),(32,'pbkdf2_sha256$1200000$BAvXGfVwD9IfxeBfjeNz7n$fBafhcyYpDdkvncvmwazEeYVEGMdnVz2pBktXqCrXrE=','2026-08-24 00:58:18.804265',0,'Gabriela','','','gabriela@gmail.com',0,1,'2026-08-23 18:05:17.108028'),(33,'pbkdf2_sha256$1200000$pf4Z5gAShbVO87XC7yuCbi$tAA1H3GPox1ZmKX3E+wwp4CITSvDmZrKdKhi8bzdDEQ=','2026-08-24 01:01:14.652094',0,'Lucía','','','lucia@gmail.com',0,1,'2026-08-23 18:06:32.822369'),(34,'pbkdf2_sha256$1200000$3PyZDQ11nKqzC0iC9Mr7uQ$IJlFVypxv/yPja+hZL/t0UH8wshVVbQ1VuPBNROSx0Y=','2026-08-24 01:04:07.719698',0,'Martina','','','martina@gmail.com',0,1,'2026-08-23 18:07:39.612719'),(35,'pbkdf2_sha256$1200000$NtYkQU6akC2vxOmcFXyV5m$W9na8QtBQlUeXDGz73nq+l7d9xbjvPchr3MtF4ZNNgg=','2026-08-24 00:51:04.570538',0,'Carolina','','','carolina@gmail.com',0,1,'2026-08-23 18:09:24.633131'),(36,'pbkdf2_sha256$1200000$6CAMUtEU8tvmQQ2Us9zSSH$Xad4EZInMmDMoD8IY09JyDKSu1tjA4amtOb8eZY4ROY=','2026-08-24 00:54:25.431922',0,'Alejandra','','','alejandra@gmail.com',0,1,'2026-08-23 18:10:44.565186'),(37,'pbkdf2_sha256$1200000$T2ynh3nu9rawW3Pu6hK2Mm$blAXh3xHD79bLFNCrFBVWch9XNOZVRmPROriToWJprs=','2026-08-23 18:11:59.128236',0,'Victoria','','','victoria@gmail.com',0,1,'2026-08-23 18:11:55.465673'),(38,'pbkdf2_sha256$1200000$AXx4rrGjK1L51MNONTdvzY$EAchSQw2ZvMiA5TT3eNG2B1HZPnrANDc+5RIj3jD5IE=','2026-08-24 01:02:21.608386',0,'Mariana','','','mariana@gmail.com',0,1,'2026-08-23 18:13:01.205401'),(39,'pbkdf2_sha256$1200000$7c5OGOgWEJKMffcr8eTPpV$w/Ytc5/EZPULhxBSzp4jDCevFUodaNO3Zyqv8eeNIOU=',NULL,0,'PruebaTilde_ó','','','',0,1,'2026-08-23 22:39:07.400500'),(40,'pbkdf2_sha256$1200000$NwEkTv1eRHMAagf6mTCRNl$qs+4cmLPD6pEf4RtmTWDr0yvMHT9mFm1mD6+hxj5F+U=',NULL,0,'Ana','','','ana@gmail.com',0,1,'2026-08-24 01:25:24.327148'),(41,'pbkdf2_sha256$1200000$Ze1ZoqQ0zBymp1tcEtVW1N$t4SjVT7rnD4VQ5ULzpd7gUUBPu4ojgju9ASAISgMHf0=','2026-08-24 01:34:03.768102',0,'Julia','','','julia@gmail.com',0,1,'2026-08-24 01:33:59.884826'),(42,'pbkdf2_sha256$1200000$3B9qRNQvFSaI9jZFYNKKrI$HeLoPPeL7HvVA8wilzHrvBJzDadWzX23CR074aub7MU=','2026-08-24 01:35:51.612308',0,'Verónica','','','veronica@gmail.com',0,1,'2026-08-24 01:35:48.055473'),(43,'pbkdf2_sha256$1200000$brB2qyIgbtoLLK7bRUMzDW$roWdY6pFu5PshgwmnxAzNah6+inNT7KLrWOWr/q1j5w=','2026-08-24 01:38:32.672903',0,'Damaris','','','damaris@gmail.com',0,1,'2026-08-24 01:38:28.580231'),(44,'pbkdf2_sha256$1200000$UcuRVsgtFRxH6R9OiNM1bi$O1uT7Ks1k5yzoXPoQXditHLn4Yw8JrYMbK+fdG59218=','2026-08-24 01:42:04.802543',0,'Selena','','','selena@gmail.com',0,1,'2026-08-24 01:42:01.126256'),(45,'pbkdf2_sha256$1200000$x76zVcuoup0Xa7TdewgPSS$jeI9FVgI0qOSBfGr2Q5qyiKDeahnzgC3JvpUQTEvggE=','2026-08-24 01:44:09.450101',0,'Esmeralda','','','esmeralda@gmail.com',0,1,'2026-08-24 01:44:05.847585'),(46,'pbkdf2_sha256$1200000$oBk7fumJ0C5M7DbPDCKhwv$ctbvTzGbZXzXbXhsO8fLTtbTqEnNaZLGnNgJfsp3mCY=','2026-08-24 01:46:00.606410',0,'Eudora','','','eudora@gmail.com',0,1,'2026-08-24 01:45:57.233240'),(47,'pbkdf2_sha256$1200000$0k5FulNcqNQ6imvOgTs8gw$sRWJ41kWxDzPO6jizV/rTff8b5i6pwA/Nnu5jsJCub4=','2026-08-24 01:47:53.966251',0,'Natalia','','','natalia@gmail.com',0,1,'2026-08-24 01:47:50.418601'),(48,'pbkdf2_sha256$1200000$gfmGnNJq53EReYfbpIfF5B$UBEZLdj4SeuwWjBhPf+ubx3stsFn75okbOssrcxJ/TI=','2026-08-24 01:50:16.722706',0,'Juana','','','juana@gmail.com',0,1,'2026-08-24 01:50:12.918847'),(49,'pbkdf2_sha256$1200000$wpSlc9DNis8qj2ei1E8S9l$sDk48xustPrVx64lZAwKaBBgH56eAoc/jMIIXy6GSDY=','2026-08-24 01:57:12.611293',0,'Alexa','','','alexa@gmail.com',0,1,'2026-08-24 01:57:08.649626'),(50,'pbkdf2_sha256$1200000$FLNss11ALy45vOkPohkl1x$4zM+43ACEPQPgqDh43KPfQobBFQ4q4Fe+wOPbYet1mM=','2026-08-24 01:58:56.606301',0,'Aurora','','','aurora@gmail.com',0,1,'2026-08-24 01:58:52.765094'),(51,'pbkdf2_sha256$1200000$nA3X3SuasM5Oin8Bg35H5c$SQn9W3W0Fa30FrkZNVkMXI53UcvgMsqPOnQbsB5IV5M=','2026-08-24 02:01:05.053685',0,'Kadita','','','kadita@gmail.com',0,1,'2026-08-24 02:01:00.376468'),(52,'pbkdf2_sha256$1200000$lGFoaXGUp4ddpnQ9XkokGg$hG1NQmusiWXq51BhS0RIGMwDUa4D696UBP5wJfGJLUc=','2026-08-24 02:03:29.156412',0,'Leona','','','leona@gmail.com',0,1,'2026-08-24 02:03:25.411739'),(53,'pbkdf2_sha256$1200000$OOKrj9ouZfkxfInB9POU07$AtV8wZbwo7yX2BVMNLIIV/bYaJhRf7oiFLUmBbA3SSI=','2026-08-24 02:07:22.841224',0,'Hilda','','','hilda@gmail.com',0,1,'2026-08-24 02:07:19.058863'),(54,'pbkdf2_sha256$1200000$BvDQyB8dehxHoV9GFZqqbq$7NjMRp53b3FEkP2QY98PGP/8sf0Bwct+AepI+LNpHgY=','2026-08-24 02:10:22.793551',0,'Wanwan','','','wanwan@gmail.com',0,1,'2026-08-24 02:10:19.070916'),(55,'pbkdf2_sha256$1200000$VYS9Gf3IyK3z0SPtr7lqJD$6eF2QaFm+tmFOemkoXfpVApBMCV4FI4HdxMIPr/AQ1w=','2026-08-24 02:12:40.778866',0,'Estrella','','','estrella@gmail.com',0,1,'2026-08-24 02:12:37.253093'),(56,'pbkdf2_sha256$1200000$Hix1gz5gNvpgyJHI8XcFR1$7/S8wX8xqLQ9OaT6GrwdCCFoBZs6ww4fmXPC2RxFBKE=','2026-08-24 02:15:28.894760',0,'Celeste','','','celeste@gmail.com',0,1,'2026-08-24 02:15:25.209820'),(57,'pbkdf2_sha256$1200000$KLwcxLl5yqDX9zKa94hch0$dWBN1yhgNBwPDdZDZT0JIm5rjytM8EvU+TH4TSUgmxw=','2026-08-24 02:17:41.901237',0,'Carmen','','','carmen@gmail.com',0,1,'2026-08-24 02:17:38.111068'),(58,'pbkdf2_sha256$1200000$bFQ5wnGU6uOdG74aZQDAL8$sFG22771FnCiwKXoPWTAksFmrijnyAJIbRuzE9+PduE=','2026-08-24 02:20:02.565622',0,'Ariana','','','ariana@gmail.com',0,1,'2026-08-24 02:19:59.011094'),(59,'pbkdf2_sha256$1200000$Zro9B5Ew8JGwqmPDCnDWjn$TGpKR/ofCWNoQggL0V88dfD662/7j74jZlkkHk3UrO4=','2026-08-24 02:22:32.020903',0,'Marta','','','marta@gmail.com',0,1,'2026-08-24 02:22:28.018463'),(60,'pbkdf2_sha256$1200000$y10gIj4McFOmQj96tSc2Ng$YqZ4h4RCu7TLUc66rDAuqRJ5k1bk3z5a4n+RCgx/pQ0=','2026-08-24 02:24:33.896382',0,'Sarai','','','sarai@gmail.com',0,1,'2026-08-24 02:24:30.318226'),(61,'pbkdf2_sha256$1200000$kacOhb1IQojvKD7LU1knb7$GtkSz6cKz5Yrrw8RQ6byDNnpqApV9Bk/DZTzQPdA0dg=','2026-08-24 02:26:15.715611',0,'Samanta','','','samanta@gmail.com',0,1,'2026-08-24 02:26:12.112786'),(62,'pbkdf2_sha256$1200000$v4M2WvaOApVK19xuQGx07g$4UquHo8xIvlNxs3oa34fITDEsMuywEZl1zkolIpS1+I=','2026-08-24 02:28:14.929470',0,'Abigail','','','abigail@gmail.com',0,1,'2026-08-24 02:28:11.273517'),(63,'pbkdf2_sha256$1200000$0qOkZsXKMvzoo16MvIlpHa$8ZCTUO/7ZxJqYFcZ17aBCPaHUXDsN1qNXG61kuUFJGs=','2026-08-24 02:36:41.967802',0,'Sabrina','','','sabrina@gmail.com',0,1,'2026-08-24 02:36:37.976552'),(64,'pbkdf2_sha256$1200000$KOHXAHZ2Z6byUmcb2nWT4q$1YrcUDXXCRrOg+M5tdp6TyJpz5HivvMmsPYUubQ/jPo=','2026-08-24 02:39:08.970907',0,'Calderón','','','verocalderon@gmail.com',0,1,'2026-08-24 02:39:04.864314'),(65,'pbkdf2_sha256$1200000$Nq5ddt9ViKWDrzBTiHpplA$4Gnu+8BzGQsf98nRKciHGBnO41M9A6MlZ28Mn5Fw+Hk=','2026-08-24 02:42:48.131152',0,'Roxana','','','roxana@gmail.com',0,1,'2026-08-24 02:42:44.317967'),(66,'pbkdf2_sha256$1200000$U45e9zCxrMv7MYbiJdQAwV$rRkMxmPW1by4juJmMxVzWeo9qkNU+6wG3dZ2IIZEIjo=','2026-08-24 02:44:22.104807',0,'Anika','','','anika@gmail.com',0,1,'2026-08-24 02:44:18.643892'),(67,'pbkdf2_sha256$1200000$IvmzfvyPVJUKJsJARXJumz$LpPwL+wj8+WXSfUnztOfUtwEBOK2/U8kAfujdrKU5NI=','2026-08-24 02:46:22.195905',0,'Kitana','','','kitana@gmail.com',0,1,'2026-08-24 02:46:17.994937'),(68,'pbkdf2_sha256$1200000$ZSqcj4txnDyt7V7bJLORPN$JyjjVQYOPTf5Vg1VuFTo7QxB3akEYyQCqvCi+pv/HRA=','2026-08-24 02:59:01.162666',0,'Sarah','','','sarah@gmail.com',0,1,'2026-08-24 02:58:56.922847'),(69,'pbkdf2_sha256$1200000$4SdCdfO9fI5MXe6b6CCvvf$QEGOuo3MPRwZODgOcjW3Du6hKZp5xfzZUtiqMqRBHDM=','2026-08-24 03:00:44.171877',0,'Cloe','','','cloe@gmail.com',0,1,'2026-08-24 03:00:40.842419'),(70,'pbkdf2_sha256$1200000$jm3n2Qi1uur6iNtnkFq7so$KaX+5EiENHxaic/YL3C2INA168t4oaUG3MHgr+xgjPQ=','2026-08-24 03:02:05.358087',0,'Alya','','','alya@gmail.com',0,1,'2026-08-24 03:02:02.102864'),(71,'pbkdf2_sha256$1200000$KSfXirI9ha6X8rsLlq3nRs$FAybzPJkVvgh1SL0GBtKPkrpPsu3++zME6Kuk0cP2+k=','2026-08-24 03:04:14.526682',0,'Sasha','','','sasha@gmail.com',0,1,'2026-08-24 03:04:10.376541'),(72,'pbkdf2_sha256$1200000$9ee7DhsreF0gWQevJQet6K$a1n8zeYqcLWpOKjaHlRAIPce0rdOsWBfVdMidEnqFlQ=','2026-08-24 03:08:04.374085',0,'Brayan','','','brayan@gmail.com',0,1,'2026-08-24 03:08:00.673015');
/*!40000 ALTER TABLE `auth_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user_groups`
--

DROP TABLE IF EXISTS `auth_user_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user_groups` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `group_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`),
  CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user_groups`
--

LOCK TABLES `auth_user_groups` WRITE;
/*!40000 ALTER TABLE `auth_user_groups` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_user_groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user_user_permissions`
--

DROP TABLE IF EXISTS `auth_user_user_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user_user_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user_user_permissions`
--

LOCK TABLES `auth_user_user_permissions` WRITE;
/*!40000 ALTER TABLE `auth_user_user_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_user_user_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `catalogo_categoria`
--

DROP TABLE IF EXISTS `catalogo_categoria`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `catalogo_categoria` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  `orden` smallint unsigned NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `nombre` (`nombre`),
  CONSTRAINT `catalogo_categoria_chk_1` CHECK ((`orden` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `catalogo_categoria`
--

LOCK TABLES `catalogo_categoria` WRITE;
/*!40000 ALTER TABLE `catalogo_categoria` DISABLE KEYS */;
INSERT INTO `catalogo_categoria` VALUES (1,'Mujer',2),(2,'Hombre',1),(9,'Otros',3);
/*!40000 ALTER TABLE `catalogo_categoria` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `catalogo_configuracionnegocio`
--

DROP TABLE IF EXISTS `catalogo_configuracionnegocio`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `catalogo_configuracionnegocio` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `nombre_negocio` varchar(100) NOT NULL,
  `whatsapp_numero` varchar(20) NOT NULL,
  `banco_nombre` varchar(100) NOT NULL,
  `banco_titular` varchar(100) NOT NULL,
  `banco_numero_cuenta` varchar(50) NOT NULL,
  `qr_pago` varchar(100) DEFAULT NULL,
  `actualizado` datetime(6) NOT NULL,
  `direccion_local` varchar(255) NOT NULL,
  `foto_local` varchar(100) DEFAULT NULL,
  `mapa_url` varchar(200) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `catalogo_configuracionnegocio`
--

LOCK TABLES `catalogo_configuracionnegocio` WRITE;
/*!40000 ALTER TABLE `catalogo_configuracionnegocio` DISABLE KEYS */;
INSERT INTO `catalogo_configuracionnegocio` VALUES (1,'Mi Tienda','64340524','Lizzy Leyla Baron Barrero','Banco Unión','123123132','configuracion/QR_0mIVb9C.jpeg','2026-08-01 20:42:09.244866','Mercado Lourdes Casilla 8','','');
/*!40000 ALTER TABLE `catalogo_configuracionnegocio` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `catalogo_imagenproducto`
--

DROP TABLE IF EXISTS `catalogo_imagenproducto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `catalogo_imagenproducto` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `imagen` varchar(100) NOT NULL,
  `orden` smallint unsigned NOT NULL,
  `producto_id` bigint NOT NULL,
  `es_portada` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `catalogo_imagenprodu_producto_id_20b00886_fk_catalogo_` (`producto_id`),
  CONSTRAINT `catalogo_imagenprodu_producto_id_20b00886_fk_catalogo_` FOREIGN KEY (`producto_id`) REFERENCES `catalogo_producto` (`id`),
  CONSTRAINT `catalogo_imagenproducto_chk_1` CHECK ((`orden` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=55 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `catalogo_imagenproducto`
--

LOCK TABLES `catalogo_imagenproducto` WRITE;
/*!40000 ALTER TABLE `catalogo_imagenproducto` DISABLE KEYS */;
INSERT INTO `catalogo_imagenproducto` VALUES (12,'productos/2026/08/bikini.jpg',0,11,1),(13,'productos/2026/08/bikini2.jpg',0,12,1),(14,'productos/2026/08/tanga1.jpg',0,13,1),(16,'productos/2026/08/tanga2.jpg',0,14,1),(17,'productos/2026/08/hilodental1.jpg',0,15,1),(18,'productos/2026/08/hilodental2.jpg',0,16,1),(19,'productos/2026/08/culotte1.jpg',0,17,1),(20,'productos/2026/08/culotte2.jpg',0,18,1),(21,'productos/2026/08/boyshort1.jpg',0,19,1),(22,'productos/2026/08/boyshort2.jpg',0,19,0),(23,'productos/2026/08/boxerajustado1.jpg',0,20,1),(24,'productos/2026/08/boxerajustado2.jpg',0,21,1),(25,'productos/2026/08/boxersuelto2.jpg',0,22,1),(26,'productos/2026/08/boxersuelto2_IesMfl0.jpg',0,23,1),(27,'productos/2026/08/Slip1.jpg',0,24,1),(28,'productos/2026/08/Slip2_uXQdF90.jpg',0,25,1),(29,'productos/2026/08/Brief1.jpg',0,26,1),(30,'productos/2026/08/Brief2.jpg',0,26,0),(31,'productos/2026/08/bikini_woAxP35.jpg',0,27,1),(32,'productos/2026/08/corpiño1.jpg',0,29,1),(33,'productos/2026/08/corpiño2.jpg',0,29,0),(34,'productos/2026/08/trajedebaño1.jpg',0,32,1),(35,'productos/2026/08/corpiñosinarmado2.jpg.jpg',0,32,0),(36,'productos/2026/08/faja1.jpg',10,33,0),(37,'productos/2026/08/faja2.jpg',10,33,1),(38,'productos/2026/08/colalé1.jpg',0,34,1),(39,'productos/2026/08/colalé2.jpg',0,34,0),(40,'productos/2026/08/boxerniño1.jpg',10,35,1),(41,'productos/2026/08/boxerniño2.jpg',10,35,0),(42,'productos/2026/08/media1.jpg',0,36,1),(43,'productos/2026/08/media2.jpg',0,36,0),(44,'productos/2026/08/top1.jpg',0,37,1),(45,'productos/2026/08/top2.jpg',0,37,0),(46,'productos/2026/08/bandeau_top_sin_tiros1.jpg',0,38,1),(47,'productos/2026/08/calzoncillosniños1.jpg',0,39,1),(48,'productos/2026/08/tiros1.png',0,42,1),(49,'productos/2026/08/Calzónfaja1.jpg',0,43,1),(50,'productos/2026/08/cubrepezón1.jpg',0,44,1),(51,'productos/2026/08/mediasantideslizantes1.jpg',0,45,1),(52,'productos/2026/08/mediasninños1.jpg',0,46,1),(53,'productos/2026/08/pañuelos1.jpg',0,47,1),(54,'productos/2026/08/calzonclasico1.jpg',0,48,1);
/*!40000 ALTER TABLE `catalogo_imagenproducto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `catalogo_producto`
--

DROP TABLE IF EXISTS `catalogo_producto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `catalogo_producto` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `nombre` varchar(150) NOT NULL,
  `descripcion` longtext NOT NULL,
  `precio` decimal(8,2) NOT NULL,
  `activo` tinyint(1) NOT NULL,
  `en_oferta` tinyint(1) NOT NULL,
  `porcentaje_descuento` smallint unsigned NOT NULL,
  `creado` datetime(6) NOT NULL,
  `actualizado` datetime(6) NOT NULL,
  `categoria_id` bigint NOT NULL,
  `subcategoria_id` bigint NOT NULL,
  `temporada` varchar(15) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `catalogo_producto_subcategoria_id_bab7475d_fk_catalogo_` (`subcategoria_id`),
  KEY `catalogo_producto_categoria_id_19eecf17_fk_catalogo_categoria_id` (`categoria_id`),
  CONSTRAINT `catalogo_producto_categoria_id_19eecf17_fk_catalogo_categoria_id` FOREIGN KEY (`categoria_id`) REFERENCES `catalogo_categoria` (`id`),
  CONSTRAINT `catalogo_producto_subcategoria_id_bab7475d_fk_catalogo_` FOREIGN KEY (`subcategoria_id`) REFERENCES `catalogo_subcategoria` (`id`),
  CONSTRAINT `catalogo_producto_chk_2` CHECK ((`porcentaje_descuento` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=49 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `catalogo_producto`
--

LOCK TABLES `catalogo_producto` WRITE;
/*!40000 ALTER TABLE `catalogo_producto` DISABLE KEYS */;
INSERT INTO `catalogo_producto` VALUES (11,'Bikini','Bikini de marca europea, muy clásico para cualquier día soleado.',40.00,1,1,10,'2026-08-02 12:56:07.647880','2026-08-02 15:21:17.795553',1,3,'verano'),(12,'Bikini','El bikini perfecto para acompañarte con comodidad y estilo todos los días.',45.00,1,0,0,'2026-08-02 13:01:27.022088','2026-08-02 15:28:08.138866',1,3,'verano'),(13,'Tanga','Diseñada para ofrecer un ajuste discreto y una sensación de libertad incomparable.',20.00,1,1,5,'2026-08-02 13:11:09.208001','2026-08-03 03:34:02.837158',1,2,'todo_el_anio'),(14,'Tanga','Siéntete segura con un diseño moderno y delicado.',24.00,1,0,0,'2026-08-02 13:13:29.996015','2026-08-02 15:31:57.305676',1,2,'todo_el_anio'),(15,'Hilo Dental','Ideal para lucir tus prendas favoritas sin marcas visibles.',15.00,1,1,2,'2026-08-02 13:18:36.115539','2026-08-02 15:33:20.027230',1,2,'todo_el_anio'),(16,'Hilo Dental','Comodidad y estilo en una prenda casi imperceptible.',10.00,1,0,0,'2026-08-02 13:19:56.149626','2026-08-02 15:34:13.899123',1,2,'todo_el_anio'),(17,'Culotte','Cobertura completa sin renunciar al estilo.',20.00,1,1,10,'2026-08-02 13:21:09.767876','2026-08-02 15:35:26.618360',1,2,'todo_el_anio'),(18,'Culotte','Ideal para disfrutar de una sensación de comodidad durante todo el día.',20.00,1,0,0,'2026-08-02 13:22:37.436990','2026-08-03 05:01:15.239079',1,2,'todo_el_anio'),(19,'Boyshort','Inspirado en el confort deportivo con un toque femenino.',35.00,1,0,0,'2026-08-02 13:25:14.661133','2026-08-24 02:50:11.950104',1,2,'todo_el_anio'),(20,'Bóxer ajustado (Boxer Brief)','Diseñado para ofrecer soporte y comodidad en todo momento.',35.00,1,0,0,'2026-08-02 13:27:26.042646','2026-08-24 02:49:14.085862',2,5,'todo_el_anio'),(21,'Bóxer ajustado (Boxer Brief)','Ajuste firme que acompaña cada uno de tus movimientos.',20.00,1,0,0,'2026-08-02 13:29:55.911317','2026-08-02 15:40:25.407287',2,5,'todo_el_anio'),(22,'Bóxer suelto','Frescura y comodidad para quienes prefieren un ajuste relajado.',20.00,1,1,2,'2026-08-02 13:32:34.051265','2026-08-23 22:21:19.140774',2,5,'todo_el_anio'),(23,'Bóxer suelto','El compañero perfecto para descansar o usar a diario.',20.00,1,0,0,'2026-08-02 13:35:03.024891','2026-08-02 15:41:49.084961',2,5,'todo_el_anio'),(24,'Slip','Un clásico que nunca pasa de moda por su excelente ajuste.',25.00,1,1,5,'2026-08-02 13:53:41.160930','2026-08-02 15:42:29.972338',2,5,'todo_el_anio'),(25,'Slip','Soporte y confort en un diseño práctico y funcional.',25.00,1,0,0,'2026-08-02 13:55:13.640831','2026-08-02 15:43:36.236915',2,5,'todo_el_anio'),(26,'Brief','La elección ideal para quienes buscan soporte y libertad de movimiento.',26.00,1,0,0,'2026-08-02 13:59:11.539814','2026-08-02 15:45:35.834787',2,5,'todo_el_anio'),(27,'Bikini','Bikini Prueba',20.00,1,0,0,'2026-08-03 04:50:29.682136','2026-08-03 04:50:29.682165',1,3,'verano'),(29,'Corpiño','Corpiño básico con tiras regulables, cómodo y de buen soporte.',35.00,1,0,0,'2026-08-23 19:02:56.575345','2026-08-23 19:05:35.112472',1,2,'todo_el_anio'),(32,'Corpiño sin armado','Corpiño cómodo, sin relleno ni aro.',25.00,1,0,0,'2026-08-23 20:20:03.716189','2026-08-23 20:20:03.716286',1,1,'todo_el_anio'),(33,'Fajas','Hermosas fajas para amoldar tu cuerpo',25.00,1,0,0,'2026-08-23 20:26:16.403362','2026-08-23 20:26:16.403530',1,2,'todo_el_anio'),(34,'Colalé','De buena calidad y durabilidad',10.00,1,0,0,'2026-08-23 20:31:45.706186','2026-08-24 01:41:00.361540',1,2,'todo_el_anio'),(35,'Bóxer  infantill','Cómo y suave',15.00,1,0,0,'2026-08-23 20:36:47.981288','2026-08-23 20:36:47.981461',2,5,'todo_el_anio'),(36,'Medias','3 x 10',10.00,1,0,0,'2026-08-23 20:41:39.043908','2026-08-23 20:41:39.044087',9,19,'todo_el_anio'),(37,'Top clásico','Clásico para cualquier día relajado',25.00,1,0,0,'2026-08-23 20:47:01.638924','2026-08-23 20:47:01.639253',1,1,'todo_el_anio'),(38,'Bandeau top sin tiros','top tipo bandeau, sin tiras, sencillo y cómodo.',20.00,1,0,0,'2026-08-23 20:50:32.155931','2026-08-23 20:50:32.156031',1,1,'todo_el_anio'),(39,'Calzocillo de niño','Suaves y ligeros',10.00,1,0,0,'2026-08-23 20:56:12.547759','2026-08-23 20:56:12.547845',2,5,'todo_el_anio'),(42,'Tirantes','¿Necesitas extenciones para el sostén?, no lo pienses más',10.00,1,0,0,'2026-08-23 21:34:00.985425','2026-08-23 21:34:39.110693',1,1,'todo_el_anio'),(43,'Calzón faja','Mejor calidad',25.00,1,0,0,'2026-08-23 21:38:55.972323','2026-08-23 21:38:55.972485',1,2,'todo_el_anio'),(44,'Cubre pezón','Cómodos y resistentes',35.00,1,0,0,'2026-08-23 21:41:47.665996','2026-08-23 21:41:47.666061',1,1,'todo_el_anio'),(45,'Medias Antideslizantes','medias con puntos antideslizantes en la planta.',20.00,1,0,0,'2026-08-23 21:44:02.441227','2026-08-23 21:44:02.441304',9,19,'todo_el_anio'),(46,'Medias infantiles','Medias suaves y cómodas para niños.',15.00,1,0,0,'2026-08-23 21:47:01.299944','2026-08-23 21:47:01.300035',9,19,'todo_el_anio'),(47,'Pañuelos','Prácticos y bellos',10.00,1,0,0,'2026-08-23 22:20:26.697501','2026-08-23 22:20:26.697571',9,20,'todo_el_anio'),(48,'Calzón clasico','Comodidas en todo momento',15.00,1,0,0,'2026-08-24 02:54:46.221694','2026-08-24 02:55:12.836017',1,2,'todo_el_anio');
/*!40000 ALTER TABLE `catalogo_producto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `catalogo_subcategoria`
--

DROP TABLE IF EXISTS `catalogo_subcategoria`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `catalogo_subcategoria` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  `categoria_id` bigint NOT NULL,
  `tipo_talla` varchar(10) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `catalogo_subcategoria_categoria_id_nombre_a646f850_uniq` (`categoria_id`,`nombre`),
  CONSTRAINT `catalogo_subcategori_categoria_id_edb159f0_fk_catalogo_` FOREIGN KEY (`categoria_id`) REFERENCES `catalogo_categoria` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `catalogo_subcategoria`
--

LOCK TABLES `catalogo_subcategoria` WRITE;
/*!40000 ALTER TABLE `catalogo_subcategoria` DISABLE KEYS */;
INSERT INTO `catalogo_subcategoria` VALUES (1,'Arriba',1,'brassiere'),(2,'Abajo',1,'letra'),(3,'Conjuntos',1,'letra'),(5,'Boxer',2,'letra'),(17,'Guantes',9,'letra'),(18,'Calza térmica',9,'letra'),(19,'Medias',9,'letra'),(20,'Pañuelos',9,'sin_talla');
/*!40000 ALTER TABLE `catalogo_subcategoria` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `catalogo_varianteproducto`
--

DROP TABLE IF EXISTS `catalogo_varianteproducto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `catalogo_varianteproducto` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `talla` varchar(10) NOT NULL,
  `color` varchar(50) NOT NULL,
  `stock` int unsigned NOT NULL,
  `producto_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `catalogo_varianteproducto_producto_id_25eda972` (`producto_id`),
  CONSTRAINT `catalogo_variantepro_producto_id_25eda972_fk_catalogo_` FOREIGN KEY (`producto_id`) REFERENCES `catalogo_producto` (`id`),
  CONSTRAINT `catalogo_varianteproducto_chk_1` CHECK ((`stock` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=172 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `catalogo_varianteproducto`
--

LOCK TABLES `catalogo_varianteproducto` WRITE;
/*!40000 ALTER TABLE `catalogo_varianteproducto` DISABLE KEYS */;
INSERT INTO `catalogo_varianteproducto` VALUES (1,'M','rosado',10,11),(2,'M','gris',10,11),(3,'S','rosado',10,11),(4,'S','verde',9,11),(5,'XS','rosa',10,12),(6,'XS','rojo',10,12),(7,'XS','negro',10,13),(8,'XS','blanco',10,13),(9,'M','negro',10,13),(10,'XS','negro',10,14),(11,'XS','rosa',10,14),(12,'S','blanco',9,14),(13,'S','blanco',10,15),(14,'S','amarillo',10,15),(15,'XL','rosa',10,16),(16,'XL','blanco',10,16),(17,'XS','negro',10,17),(18,'XS','amarillo',10,17),(19,'M','verde',10,17),(20,'XL','rosa',0,18),(21,'XL','amarillo',0,18),(22,'UNICA','rosa',1,18),(23,'XS','negro',10,19),(24,'XS','azul',10,19),(25,'S','rosa',9,19),(26,'M','amarillo',10,19),(27,'M','celeste',10,19),(28,'XS','negro',10,20),(29,'XS','verde',10,20),(30,'XS','blanco',10,20),(31,'M','negro',10,21),(32,'M','blanco',10,21),(33,'L','gris',10,21),(34,'XL','negro',10,21),(35,'XL','verde',35,22),(36,'XXL','negro',35,22),(37,'XXL','azul',35,22),(38,'XS','negro',9,23),(39,'XS','rojo',10,23),(40,'S','negro',10,23),(41,'M','negro',10,23),(42,'XS','blanco',10,24),(43,'S','rojo',10,24),(44,'M','negro',10,24),(45,'L','negro',5,24),(46,'M','blanco',10,25),(47,'M','gris',10,25),(48,'XL','blanco',10,25),(49,'XL','gris',10,25),(50,'XS','blanco',10,26),(51,'XS','negro',10,26),(52,'S','rojo',10,26),(53,'S','negro',10,26),(54,'XS','verde',10,26),(55,'M','blanco',10,26),(56,'L','verde',10,11),(57,'L','amarillo',10,11),(58,'S','rosa',10,12),(59,'S','verde',10,12),(60,'M','azul',10,12),(61,'M','rosa',10,12),(62,'M','verde',10,12),(63,'M','rosa',10,13),(64,'S','rojo',10,14),(65,'M','negro',10,14),(66,'M','blanco',10,14),(67,'L','rojo',10,14),(68,'L','azul',10,14),(69,'XL','blanco',10,14),(70,'L','rojo',10,15),(71,'L','verde',10,15),(72,'XL','blanco',10,15),(73,'XL','negro',10,15),(74,'XXL','negro',10,15),(75,'XXL','rojo',10,15),(76,'XXL','negro',8,16),(77,'XXL','verde',10,16),(78,'M','rojo',10,17),(79,'L','amarillo',10,17),(80,'L','blanco',10,17),(81,'XXL','blanco',7,17),(82,'XXL','rojo',10,17),(83,'L','negro',10,19),(84,'XL','blanco',10,19),(85,'XL','rosa',10,19),(86,'XXL','verde',10,19),(87,'S','rojo',10,20),(88,'S','blanco',10,20),(89,'M','gris',10,20),(90,'M','azul',10,20),(91,'XL','rojo',10,21),(92,'XXL','blanco',9,21),(93,'XXL','amarillo',35,22),(94,'XXL','negro',10,25),(95,'M','celeste',10,26),(96,'L','rojo',10,26),(97,'L','gris',10,26),(98,'XL','amarillo',10,26),(99,'XXL','celeste',10,26),(100,'XXL','azul',10,26),(101,'XS','negro',2,27),(102,'XS','blanco',9,29),(103,'XS','rojo',9,29),(104,'S','negro',9,29),(105,'S','rosado',9,29),(106,'S','blanco',10,29),(107,'70A','negro',10,32),(108,'70A','rosa',9,32),(109,'70B','blanco',10,32),(110,'70B','piel',9,32),(111,'70C','negro',9,32),(112,'75C','blanco',9,32),(113,'S','negro',9,33),(114,'S','blanco',9,33),(115,'M','negro',10,33),(116,'M','blanco',10,33),(117,'XL','negro',8,34),(118,'XL','azul',8,34),(119,'XXL','rojo',9,34),(120,'XXL','blanco',10,34),(121,'XS','verde',10,35),(122,'XS','blanco',10,35),(123,'S','celeste',10,35),(124,'S','rojo',10,35),(125,'XS','blanco',9,36),(126,'XS','negro',10,36),(127,'XXL','plomo',10,36),(128,'XXL','verde',10,36),(129,'70A','blanco',9,37),(130,'70A','negro',10,37),(131,'85C','piel',9,37),(132,'85C','rosa',9,37),(133,'70A','blanco',9,38),(134,'70A','piel',9,38),(135,'70B','rojo',10,38),(136,'70B','negro',9,38),(137,'UNICA','blanco',9,39),(138,'UNICA','rojo',10,39),(139,'UNICA','negro',10,39),(140,'UNICA','verde',9,39),(141,'UNICA','rojo',9,42),(142,'UNICA','blanco',9,42),(143,'UNICA','negro',10,42),(144,'UNICA','transparenia',9,42),(145,'M','blanco',9,43),(146,'M','rojo',10,43),(147,'L','negro',10,43),(148,'L','rosa',9,43),(149,'UNICA','piel',9,44),(150,'S','negro',10,45),(151,'M','blanco',8,45),(152,'XXL','plomo',9,45),(153,'XS','blanco',9,46),(154,'XS','azul',10,46),(155,'UNICA','blanco',8,46),(156,'UNICA','verde',10,46),(157,'UNICA','blanco',10,47),(158,'UNICA','negro',9,47),(159,'UNICA','rojo',9,47),(160,'UNICA','rosa',9,47),(161,'UNICA','blanco',35,22),(162,'L','blanco',8,34),(163,'L','rojo',9,34),(164,'M','piel',8,34),(165,'UNICA','blano',9,20),(166,'UNICA','negro',9,20),(167,'XS','blanco',10,48),(168,'XS','rojo',9,48),(169,'S','rosa',9,48),(170,'S','blanco',10,48),(171,'M','verde',9,48);
/*!40000 ALTER TABLE `catalogo_varianteproducto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chat_imagenmensaje`
--

DROP TABLE IF EXISTS `chat_imagenmensaje`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chat_imagenmensaje` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `imagen` varchar(100) NOT NULL,
  `mensaje_id` bigint NOT NULL,
  `video` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `chat_imagenmensaje_mensaje_id_de63b45b_fk_chat_mensaje_id` (`mensaje_id`),
  CONSTRAINT `chat_imagenmensaje_mensaje_id_de63b45b_fk_chat_mensaje_id` FOREIGN KEY (`mensaje_id`) REFERENCES `chat_mensaje` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chat_imagenmensaje`
--

LOCK TABLES `chat_imagenmensaje` WRITE;
/*!40000 ALTER TABLE `chat_imagenmensaje` DISABLE KEYS */;
INSERT INTO `chat_imagenmensaje` VALUES (4,'chat/2026/08/QR_2Y9jcBf.jpeg',21,''),(5,'chat/2026/08/boxersuelto.jpg',28,''),(6,'chat/2026/08/tanga2.jpg',51,''),(7,'chat/2026/08/Slip2.jpg',52,''),(8,'chat/2026/08/video_prueba.mp4',53,'');
/*!40000 ALTER TABLE `chat_imagenmensaje` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chat_mensaje`
--

DROP TABLE IF EXISTS `chat_mensaje`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chat_mensaje` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `emisor` varchar(10) NOT NULL,
  `texto` varchar(1000) NOT NULL,
  `imagen` varchar(100) DEFAULT NULL,
  `automatico` tinyint(1) NOT NULL,
  `leido` tinyint(1) NOT NULL,
  `creado` datetime(6) NOT NULL,
  `usuario_id` int NOT NULL,
  `video` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `chat_mensaje_usuario_id_38003d3f_fk_auth_user_id` (`usuario_id`),
  CONSTRAINT `chat_mensaje_usuario_id_38003d3f_fk_auth_user_id` FOREIGN KEY (`usuario_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=155 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chat_mensaje`
--

LOCK TABLES `chat_mensaje` WRITE;
/*!40000 ALTER TABLE `chat_mensaje` DISABLE KEYS */;
INSERT INTO `chat_mensaje` VALUES (17,'vendedora','Tu pedido #8 (Bikini) cambió de estado: Confirmado.','',1,1,'2026-08-02 16:13:30.096550',7,NULL),(18,'clienta','Hola, ¿cuándo entregan?','',0,1,'2026-08-02 16:25:46.196648',7,''),(19,'vendedora','Hola, ya te agendaremos por favor','',0,1,'2026-08-02 17:18:08.154994',7,''),(20,'vendedora','','',0,1,'2026-08-02 17:22:06.152574',7,'chat/videos/2026/08/video_prueba.mp4'),(21,'vendedora','','',0,1,'2026-08-02 17:22:54.168598',7,''),(22,'vendedora','No te olvides depositar','',0,1,'2026-08-02 17:23:10.465883',7,''),(23,'vendedora','Tu pedido #8 (Bikini) cambió de estado: En verificación de pago.','',1,1,'2026-08-02 17:40:50.786376',7,''),(24,'vendedora','Tu pedido #8 (Bikini) cambió de estado: Confirmado.','',1,1,'2026-08-02 17:41:24.235128',7,''),(25,'vendedora','Tu pedido #8 (Bikini) cambió de estado: Entregado.','',1,1,'2026-08-02 17:43:54.991207',7,''),(26,'clienta','Hola, tengo una consulta sobre mi pedido #8:','',0,1,'2026-08-02 18:11:06.686238',7,''),(27,'clienta','Holaaa, ¿para cuándo las entregas?','',0,1,'2026-08-03 00:58:16.991256',12,''),(28,'clienta','','',0,1,'2026-08-03 00:58:37.666683',12,''),(29,'vendedora','Tu pedido #11 (Slip) cambió de estado: Confirmado.','',1,0,'2026-08-03 01:17:01.350648',11,''),(30,'vendedora','Tu pedido #11 (Slip) cambió de estado: Entregado.','',1,0,'2026-08-03 02:03:01.236129',11,''),(31,'vendedora','Tu pedido #11 (Slip) cambió de estado: Confirmado.','',1,0,'2026-08-03 02:03:17.980552',11,''),(32,'vendedora','Tu pedido #11 (Slip) cambió de estado: Entregado.','',1,0,'2026-08-03 02:07:02.920757',11,''),(33,'vendedora','Tu pedido #11 (Slip) cambió de estado: Confirmado.','',1,0,'2026-08-03 02:07:13.917044',11,''),(34,'vendedora','Tu pedido #11 (Slip) cambió de estado: Entregado.','',1,0,'2026-08-03 02:09:49.889761',11,''),(35,'vendedora','Tu pedido #11 (Slip) cambió de estado: En preparación.','',1,0,'2026-08-03 03:54:15.006524',11,''),(36,'vendedora','Tu pedido #11 (Slip) cambió de estado: Entregado.','',1,0,'2026-08-03 03:56:31.657906',11,''),(37,'vendedora','Tu pedido #11 (Slip) cambió de estado: En preparación.','',1,0,'2026-08-03 03:56:38.137920',11,''),(38,'vendedora','Descuento Lunes solo por hoy','',1,0,'2026-08-03 04:29:46.362053',7,''),(39,'vendedora','Descuento Lunes solo por hoy','',1,0,'2026-08-03 04:29:46.362081',10,''),(40,'vendedora','Descuento Lunes solo por hoy','',1,0,'2026-08-03 04:29:46.362094',11,''),(41,'vendedora','Descuento Lunes solo por hoy','',1,0,'2026-08-03 04:29:46.362104',12,''),(42,'vendedora','Descuento en mujeres y varones','',1,0,'2026-08-03 04:30:54.894421',7,''),(43,'vendedora','Descuento en mujeres y varones','',1,0,'2026-08-03 04:30:54.894469',10,''),(44,'vendedora','Descuento en mujeres y varones','',1,0,'2026-08-03 04:30:54.894483',11,''),(45,'vendedora','Descuento en mujeres y varones','',1,0,'2026-08-03 04:30:54.894493',12,''),(46,'vendedora','Tu pedido #12 (Tanga) cambió de estado: Confirmado.','',1,1,'2026-08-03 05:19:49.406256',13,''),(47,'vendedora','Tu pedido #12 (Tanga) cambió de estado: En preparación.','',1,1,'2026-08-03 05:20:58.927334',13,''),(48,'vendedora','Tu pedido #12 (Tanga) cambió de estado: Confirmado.','',1,1,'2026-08-03 05:24:14.681850',13,''),(49,'vendedora','Tu pedido #12 (Tanga) cambió de estado: Entregado.','',1,1,'2026-08-03 05:30:39.955555',13,''),(50,'clienta','Holaa','',0,0,'2026-08-03 05:40:10.886561',13,''),(51,'clienta','','',0,0,'2026-08-03 05:40:42.384247',13,''),(52,'clienta','','',0,0,'2026-08-03 05:40:48.804831',13,''),(53,'clienta','','',0,0,'2026-08-03 05:41:00.794236',13,''),(54,'vendedora','Tu pedido #63 (Bóxer ajustado (Boxer Brief)) cambió de estado: Confirmado.','',1,0,'2026-08-24 03:12:17.194252',72,''),(55,'vendedora','Tu pedido #62 (Bóxer ajustado (Boxer Brief)) cambió de estado: Confirmado.','',1,0,'2026-08-24 03:12:29.159873',18,''),(56,'vendedora','Tu pedido #61 (Boyshort) cambió de estado: Confirmado.','',1,0,'2026-08-24 03:12:46.096891',71,''),(57,'vendedora','Tu pedido #60 (Calzón clasico) cambió de estado: Confirmado.','',1,0,'2026-08-24 03:13:44.256623',70,''),(58,'vendedora','Tu pedido #59 (Calzón clasico) cambió de estado: Confirmado.','',1,0,'2026-08-24 03:13:54.872213',69,''),(59,'vendedora','Tu pedido #58 (Calzón clasico) cambió de estado: Confirmado.','',1,0,'2026-08-24 03:14:05.001010',68,''),(60,'vendedora','Tu pedido #57 (Pañuelos) cambió de estado: Confirmado.','',1,0,'2026-08-24 03:14:16.770727',67,''),(61,'vendedora','Tu pedido #56 (Pañuelos) cambió de estado: Confirmado.','',1,0,'2026-08-24 03:14:28.014058',66,''),(62,'vendedora','Tu pedido #55 (Pañuelos) cambió de estado: Entregado.','',1,0,'2026-08-24 03:14:49.361838',65,''),(63,'vendedora','Tu pedido #54 (Medias infantiles) cambió de estado: Confirmado.','',1,0,'2026-08-24 03:18:26.868203',64,''),(64,'vendedora','Tu pedido #53 (Medias infantiles) cambió de estado: Confirmado.','',1,0,'2026-08-24 03:18:27.343577',63,''),(65,'vendedora','Tu pedido #52 (Medias Antideslizantes) cambió de estado: Confirmado.','',1,0,'2026-08-24 03:18:27.706271',22,''),(66,'vendedora','Tu pedido #51 (Medias Antideslizantes) cambió de estado: Confirmado.','',1,0,'2026-08-24 03:18:28.087784',20,''),(67,'vendedora','Tu pedido #50 (Medias Antideslizantes) cambió de estado: Confirmado.','',1,0,'2026-08-24 03:18:28.513265',16,''),(68,'vendedora','Tu pedido #49 (Cubre pezón) cambió de estado: Confirmado.','',1,0,'2026-08-24 03:18:28.905738',62,''),(69,'vendedora','Tu pedido #48 (Calzón faja) cambió de estado: Confirmado.','',1,0,'2026-08-24 03:18:29.307770',61,''),(70,'vendedora','Tu pedido #47 (Calzón faja) cambió de estado: Confirmado.','',1,0,'2026-08-24 03:18:29.875127',60,''),(71,'vendedora','Tu pedido #46 (Calzocillo de niño) cambió de estado: Confirmado.','',1,0,'2026-08-24 03:18:30.278764',59,''),(72,'vendedora','Tu pedido #45 (Calzocillo de niño) cambió de estado: Confirmado.','',1,0,'2026-08-24 03:18:30.659799',58,''),(73,'vendedora','Tu pedido #44 (Tirantes) cambió de estado: Confirmado.','',1,0,'2026-08-24 03:18:31.022778',57,''),(74,'vendedora','Tu pedido #43 (Tirantes) cambió de estado: Confirmado.','',1,0,'2026-08-24 03:18:31.441407',56,''),(75,'vendedora','Tu pedido #42 (Tirantes) cambió de estado: Confirmado.','',1,0,'2026-08-24 03:18:31.900959',55,''),(76,'vendedora','Tu pedido #41 (Bandeau top sin tiros) cambió de estado: Confirmado.','',1,0,'2026-08-24 03:18:32.293895',54,''),(77,'vendedora','Tu pedido #40 (Bandeau top sin tiros) cambió de estado: Confirmado.','',1,0,'2026-08-24 03:18:32.665843',53,''),(78,'vendedora','Tu pedido #39 (Bandeau top sin tiros) cambió de estado: Confirmado.','',1,0,'2026-08-24 03:18:33.046921',52,''),(79,'vendedora','Tu pedido #38 (Top clásico) cambió de estado: Confirmado.','',1,0,'2026-08-24 03:18:33.419603',51,''),(80,'vendedora','Tu pedido #37 (Top clásico) cambió de estado: Confirmado.','',1,0,'2026-08-24 03:18:33.811208',50,''),(81,'vendedora','Tu pedido #36 (Top clásico) cambió de estado: Confirmado.','',1,0,'2026-08-24 03:18:34.211087',49,''),(82,'vendedora','Tu pedido #35 (Medias) cambió de estado: Confirmado.','',1,0,'2026-08-24 03:18:34.786515',21,''),(83,'vendedora','Tu pedido #34 (Bóxer suelto) cambió de estado: Confirmado.','',1,0,'2026-08-24 03:18:35.207512',17,''),(84,'vendedora','Tu pedido #33 (Medias infantiles) cambió de estado: Confirmado.','',1,0,'2026-08-24 03:18:35.628596',48,''),(85,'vendedora','Tu pedido #32 (Colalé) cambió de estado: Confirmado.','',1,0,'2026-08-24 03:18:35.997406',47,''),(86,'vendedora','Tu pedido #31 (Colalé) cambió de estado: Confirmado.','',1,0,'2026-08-24 03:18:36.335131',46,''),(87,'vendedora','Tu pedido #30 (Colalé) cambió de estado: Confirmado.','',1,0,'2026-08-24 03:18:36.818062',45,''),(88,'vendedora','Tu pedido #29 (Colalé) cambió de estado: Confirmado.','',1,0,'2026-08-24 03:18:37.227401',44,''),(89,'vendedora','Tu pedido #28 (Colalé) cambió de estado: Confirmado.','',1,0,'2026-08-24 03:18:37.798657',43,''),(90,'vendedora','Tu pedido #27 (Colalé) cambió de estado: Confirmado.','',1,0,'2026-08-24 03:18:38.227626',41,''),(91,'vendedora','Tu pedido #26 (Colalé) cambió de estado: Confirmado.','',1,0,'2026-08-24 03:18:38.559658',25,''),(92,'vendedora','Tu pedido #25 (Colalé) cambió de estado: Confirmado.','',1,0,'2026-08-24 03:18:39.031265',27,''),(93,'vendedora','Tu pedido #24 (Colalé) cambió de estado: Confirmado.','',1,0,'2026-08-24 03:18:39.346237',31,''),(94,'vendedora','Tu pedido #23 (Colalé) cambió de estado: Confirmado.','',1,0,'2026-08-24 03:18:39.669463',34,''),(95,'vendedora','Tu pedido #22 (Fajas) cambió de estado: Confirmado.','',1,0,'2026-08-24 03:18:40.195861',38,''),(96,'vendedora','Tu pedido #21 (Fajas) cambió de estado: Confirmado.','',1,0,'2026-08-24 03:18:40.556249',33,''),(97,'vendedora','Tu pedido #20 (Corpiño sin armado) cambió de estado: Confirmado.','',1,0,'2026-08-24 03:18:41.033932',26,''),(98,'vendedora','Tu pedido #19 (Corpiño sin armado) cambió de estado: Confirmado.','',1,0,'2026-08-24 03:18:41.462134',32,''),(99,'vendedora','Tu pedido #18 (Corpiño sin armado) cambió de estado: Confirmado.','',1,0,'2026-08-24 03:18:41.976033',29,''),(100,'vendedora','Tu pedido #17 (Corpiño sin armado) cambió de estado: Confirmado.','',1,0,'2026-08-24 03:18:42.371965',30,''),(101,'vendedora','Tu pedido #16 (Corpiño) cambió de estado: Confirmado.','',1,0,'2026-08-24 03:18:42.759729',28,''),(102,'vendedora','Tu pedido #15 (Corpiño) cambió de estado: Confirmado.','',1,0,'2026-08-24 03:18:43.402861',24,''),(103,'vendedora','Tu pedido #14 (Corpiño) cambió de estado: Confirmado.','',1,0,'2026-08-24 03:18:43.932345',35,''),(104,'vendedora','Tu pedido #13 (Corpiño) cambió de estado: Confirmado.','',1,0,'2026-08-24 03:18:44.514449',36,''),(105,'vendedora','Tu pedido #63 (Bóxer ajustado (Boxer Brief)) cambió de estado: Entregado.','',1,0,'2026-08-24 03:34:34.038988',72,''),(106,'vendedora','Tu pedido #62 (Bóxer ajustado (Boxer Brief)) cambió de estado: Entregado.','',1,0,'2026-08-24 03:34:34.550478',18,''),(107,'vendedora','Tu pedido #61 (Boyshort) cambió de estado: Entregado.','',1,0,'2026-08-24 03:34:35.135589',71,''),(108,'vendedora','Tu pedido #60 (Calzón clasico) cambió de estado: Entregado.','',1,0,'2026-08-24 03:34:35.562054',70,''),(109,'vendedora','Tu pedido #59 (Calzón clasico) cambió de estado: Entregado.','',1,0,'2026-08-24 03:34:36.050234',69,''),(110,'vendedora','Tu pedido #58 (Calzón clasico) cambió de estado: Entregado.','',1,0,'2026-08-24 03:34:36.271671',68,''),(111,'vendedora','Tu pedido #57 (Pañuelos) cambió de estado: Entregado.','',1,0,'2026-08-24 03:34:36.548046',67,''),(112,'vendedora','Tu pedido #56 (Pañuelos) cambió de estado: Entregado.','',1,0,'2026-08-24 03:34:36.891748',66,''),(113,'vendedora','Tu pedido #54 (Medias infantiles) cambió de estado: Entregado.','',1,0,'2026-08-24 03:34:37.237282',64,''),(114,'vendedora','Tu pedido #53 (Medias infantiles) cambió de estado: Entregado.','',1,0,'2026-08-24 03:34:37.632071',63,''),(115,'vendedora','Tu pedido #52 (Medias Antideslizantes) cambió de estado: Entregado.','',1,0,'2026-08-24 03:34:38.140914',22,''),(116,'vendedora','Tu pedido #51 (Medias Antideslizantes) cambió de estado: Entregado.','',1,0,'2026-08-24 03:34:38.360812',20,''),(117,'vendedora','Tu pedido #50 (Medias Antideslizantes) cambió de estado: Entregado.','',1,0,'2026-08-24 03:34:38.566963',16,''),(118,'vendedora','Tu pedido #49 (Cubre pezón) cambió de estado: Entregado.','',1,0,'2026-08-24 03:34:38.840493',62,''),(119,'vendedora','Tu pedido #48 (Calzón faja) cambió de estado: Entregado.','',1,0,'2026-08-24 03:34:39.106240',61,''),(120,'vendedora','Tu pedido #47 (Calzón faja) cambió de estado: Entregado.','',1,0,'2026-08-24 03:34:39.331648',60,''),(121,'vendedora','Tu pedido #46 (Calzocillo de niño) cambió de estado: Entregado.','',1,0,'2026-08-24 03:34:39.597154',59,''),(122,'vendedora','Tu pedido #45 (Calzocillo de niño) cambió de estado: Entregado.','',1,0,'2026-08-24 03:34:39.866771',58,''),(123,'vendedora','Tu pedido #44 (Tirantes) cambió de estado: Entregado.','',1,0,'2026-08-24 03:34:40.155533',57,''),(124,'vendedora','Tu pedido #43 (Tirantes) cambió de estado: Entregado.','',1,0,'2026-08-24 03:34:40.436427',56,''),(125,'vendedora','Tu pedido #42 (Tirantes) cambió de estado: Entregado.','',1,0,'2026-08-24 03:34:40.832564',55,''),(126,'vendedora','Tu pedido #41 (Bandeau top sin tiros) cambió de estado: Entregado.','',1,0,'2026-08-24 03:34:41.154886',54,''),(127,'vendedora','Tu pedido #40 (Bandeau top sin tiros) cambió de estado: Entregado.','',1,0,'2026-08-24 03:34:41.371552',53,''),(128,'vendedora','Tu pedido #39 (Bandeau top sin tiros) cambió de estado: Entregado.','',1,0,'2026-08-24 03:34:41.628345',52,''),(129,'vendedora','Tu pedido #38 (Top clásico) cambió de estado: Entregado.','',1,0,'2026-08-24 03:34:41.873885',51,''),(130,'vendedora','Tu pedido #37 (Top clásico) cambió de estado: Entregado.','',1,0,'2026-08-24 03:34:42.189171',50,''),(131,'vendedora','Tu pedido #36 (Top clásico) cambió de estado: Entregado.','',1,0,'2026-08-24 03:34:42.447069',49,''),(132,'vendedora','Tu pedido #35 (Medias) cambió de estado: Entregado.','',1,0,'2026-08-24 03:34:42.774005',21,''),(133,'vendedora','Tu pedido #34 (Bóxer suelto) cambió de estado: Entregado.','',1,0,'2026-08-24 03:34:42.981088',17,''),(134,'vendedora','Tu pedido #33 (Medias infantiles) cambió de estado: Entregado.','',1,0,'2026-08-24 03:34:43.281086',48,''),(135,'vendedora','Tu pedido #32 (Colalé) cambió de estado: Entregado.','',1,0,'2026-08-24 03:34:43.490887',47,''),(136,'vendedora','Tu pedido #31 (Colalé) cambió de estado: Entregado.','',1,0,'2026-08-24 03:34:43.867437',46,''),(137,'vendedora','Tu pedido #30 (Colalé) cambió de estado: Entregado.','',1,0,'2026-08-24 03:34:44.065590',45,''),(138,'vendedora','Tu pedido #29 (Colalé) cambió de estado: Entregado.','',1,0,'2026-08-24 03:34:44.264859',44,''),(139,'vendedora','Tu pedido #28 (Colalé) cambió de estado: Entregado.','',1,0,'2026-08-24 03:34:44.536954',43,''),(140,'vendedora','Tu pedido #27 (Colalé) cambió de estado: Entregado.','',1,0,'2026-08-24 03:34:44.884556',41,''),(141,'vendedora','Tu pedido #26 (Colalé) cambió de estado: Entregado.','',1,0,'2026-08-24 03:34:45.165959',25,''),(142,'vendedora','Tu pedido #25 (Colalé) cambió de estado: Entregado.','',1,0,'2026-08-24 03:34:45.378841',27,''),(143,'vendedora','Tu pedido #24 (Colalé) cambió de estado: Entregado.','',1,0,'2026-08-24 03:34:45.587187',31,''),(144,'vendedora','Tu pedido #23 (Colalé) cambió de estado: Entregado.','',1,0,'2026-08-24 03:34:46.029943',34,''),(145,'vendedora','Tu pedido #22 (Fajas) cambió de estado: Entregado.','',1,0,'2026-08-24 03:34:46.345630',38,''),(146,'vendedora','Tu pedido #21 (Fajas) cambió de estado: Entregado.','',1,0,'2026-08-24 03:34:46.585852',33,''),(147,'vendedora','Tu pedido #20 (Corpiño sin armado) cambió de estado: Entregado.','',1,0,'2026-08-24 03:34:46.985600',26,''),(148,'vendedora','Tu pedido #19 (Corpiño sin armado) cambió de estado: Entregado.','',1,0,'2026-08-24 03:34:47.293104',32,''),(149,'vendedora','Tu pedido #18 (Corpiño sin armado) cambió de estado: Entregado.','',1,0,'2026-08-24 03:34:47.496070',29,''),(150,'vendedora','Tu pedido #17 (Corpiño sin armado) cambió de estado: Entregado.','',1,0,'2026-08-24 03:34:47.702317',30,''),(151,'vendedora','Tu pedido #16 (Corpiño) cambió de estado: Entregado.','',1,0,'2026-08-24 03:34:48.049175',28,''),(152,'vendedora','Tu pedido #15 (Corpiño) cambió de estado: Entregado.','',1,0,'2026-08-24 03:34:48.370613',24,''),(153,'vendedora','Tu pedido #14 (Corpiño) cambió de estado: Entregado.','',1,0,'2026-08-24 03:34:48.577604',35,''),(154,'vendedora','Tu pedido #13 (Corpiño) cambió de estado: Entregado.','',1,0,'2026-08-24 03:34:48.867704',36,'');
/*!40000 ALTER TABLE `chat_mensaje` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `clientas_carritoguardado`
--

DROP TABLE IF EXISTS `clientas_carritoguardado`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `clientas_carritoguardado` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `datos` json NOT NULL,
  `actualizado` datetime(6) NOT NULL,
  `usuario_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `usuario_id` (`usuario_id`),
  CONSTRAINT `clientas_carritoguardado_usuario_id_b68df0a7_fk_auth_user_id` FOREIGN KEY (`usuario_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=55 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clientas_carritoguardado`
--

LOCK TABLES `clientas_carritoguardado` WRITE;
/*!40000 ALTER TABLE `clientas_carritoguardado` DISABLE KEYS */;
INSERT INTO `clientas_carritoguardado` VALUES (1,'{\"21_XL_rojo\": {\"color\": \"rojo\", \"talla\": \"XL\", \"cantidad\": 1, \"producto_id\": 21}}','2026-08-03 01:08:51.621513',11),(3,'{\"16_XL_blanco\": {\"color\": \"blanco\", \"talla\": \"XL\", \"cantidad\": 1, \"producto_id\": 16}}','2026-08-03 05:37:51.111685',13);
/*!40000 ALTER TABLE `clientas_carritoguardado` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `clientas_direccionentrega`
--

DROP TABLE IF EXISTS `clientas_direccionentrega`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `clientas_direccionentrega` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `nombre_referencia` varchar(50) NOT NULL,
  `calle` varchar(200) NOT NULL,
  `barrio` varchar(100) NOT NULL,
  `referencias` longtext NOT NULL,
  `es_predeterminada` tinyint(1) NOT NULL,
  `creado` datetime(6) NOT NULL,
  `usuario_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `clientas_direccionentrega_usuario_id_31ec43bc_fk_auth_user_id` (`usuario_id`),
  CONSTRAINT `clientas_direccionentrega_usuario_id_31ec43bc_fk_auth_user_id` FOREIGN KEY (`usuario_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clientas_direccionentrega`
--

LOCK TABLES `clientas_direccionentrega` WRITE;
/*!40000 ALTER TABLE `clientas_direccionentrega` DISABLE KEYS */;
/*!40000 ALTER TABLE `clientas_direccionentrega` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `clientas_favorito`
--

DROP TABLE IF EXISTS `clientas_favorito`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `clientas_favorito` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `creado` datetime(6) NOT NULL,
  `producto_id` bigint NOT NULL,
  `usuario_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `clientas_favorito_usuario_id_producto_id_2790b351_uniq` (`usuario_id`,`producto_id`),
  KEY `clientas_favorito_producto_id_13cbe479_fk_catalogo_producto_id` (`producto_id`),
  CONSTRAINT `clientas_favorito_producto_id_13cbe479_fk_catalogo_producto_id` FOREIGN KEY (`producto_id`) REFERENCES `catalogo_producto` (`id`),
  CONSTRAINT `clientas_favorito_usuario_id_bf1395f9_fk_auth_user_id` FOREIGN KEY (`usuario_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clientas_favorito`
--

LOCK TABLES `clientas_favorito` WRITE;
/*!40000 ALTER TABLE `clientas_favorito` DISABLE KEYS */;
INSERT INTO `clientas_favorito` VALUES (6,'2026-08-02 14:18:53.447588',11,7),(18,'2026-08-03 00:46:58.407691',14,10),(19,'2026-08-03 00:56:21.274492',22,12),(20,'2026-08-03 05:07:54.595390',26,13),(21,'2026-08-03 05:29:03.381022',12,13);
/*!40000 ALTER TABLE `clientas_favorito` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `clientas_perfilcliente`
--

DROP TABLE IF EXISTS `clientas_perfilcliente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `clientas_perfilcliente` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `telefono` varchar(20) NOT NULL,
  `talla_brassiere` varchar(5) NOT NULL,
  `talla_calzon` varchar(5) NOT NULL,
  `creado` datetime(6) NOT NULL,
  `actualizado` datetime(6) NOT NULL,
  `usuario_id` int NOT NULL,
  `genero` varchar(10) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `usuario_id` (`usuario_id`),
  CONSTRAINT `clientas_perfilcliente_usuario_id_a1449602_fk_auth_user_id` FOREIGN KEY (`usuario_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=72 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clientas_perfilcliente`
--

LOCK TABLES `clientas_perfilcliente` WRITE;
/*!40000 ALTER TABLE `clientas_perfilcliente` DISABLE KEYS */;
INSERT INTO `clientas_perfilcliente` VALUES (6,'','','','2026-08-02 14:02:15.314100','2026-08-02 14:02:15.314138',6,''),(7,'64340524','70A','S','2026-08-02 14:06:23.439982','2026-08-02 14:06:23.440014',7,'mujer'),(10,'64340524','85C','XXL','2026-08-03 00:41:34.681963','2026-08-03 00:41:34.681994',10,'mujer'),(11,'64340524','','M','2026-08-03 00:50:57.904149','2026-08-03 00:50:57.904178',11,'hombre'),(12,'64340524','','XXL','2026-08-03 00:52:37.342161','2026-08-03 00:52:37.342192',12,'hombre'),(13,'64340524','80C','L','2026-08-03 04:39:06.375886','2026-08-03 04:39:06.375918',13,'mujer'),(14,'64340524','','XL','2026-08-03 04:42:01.831479','2026-08-03 04:42:01.831539',14,'hombre'),(15,'64340524','','M','2026-08-03 04:45:33.782303','2026-08-03 04:45:33.782332',15,'otro'),(16,'64340524','','M','2026-08-21 21:50:10.218192','2026-08-21 21:50:10.218268',16,'hombre'),(17,'64340524','','L','2026-08-21 21:51:37.439424','2026-08-21 21:51:37.439493',17,'hombre'),(18,'64340524','','S','2026-08-21 21:52:52.979312','2026-08-21 21:52:52.979385',18,'hombre'),(19,'64340524','','XL','2026-08-21 21:54:27.566682','2026-08-21 21:54:27.566748',19,'hombre'),(20,'64340524','','M','2026-08-21 21:55:49.137511','2026-08-21 21:55:49.137626',20,'hombre'),(21,'64340524','','L','2026-08-21 21:57:01.750259','2026-08-21 21:57:01.750335',21,'hombre'),(22,'64340524','','M','2026-08-21 21:58:02.784381','2026-08-21 21:58:02.784496',22,'hombre'),(23,'64340524','70A','M','2026-08-23 17:45:46.593937','2026-08-23 17:45:46.594058',23,'mujer'),(24,'64340524','70B','S','2026-08-23 17:47:59.662428','2026-08-23 17:47:59.662505',24,'mujer'),(25,'64340524','70C','L','2026-08-23 17:54:16.532241','2026-08-23 17:54:16.532348',25,'mujer'),(26,'64340524','75A','M','2026-08-23 17:55:21.981124','2026-08-23 17:55:21.981237',26,'mujer'),(27,'64340524','75B','XL','2026-08-23 17:57:02.244059','2026-08-23 17:57:02.244225',27,'mujer'),(28,'64340524','75C','S','2026-08-23 17:58:46.621969','2026-08-23 17:58:46.622106',28,'mujer'),(29,'64340524','80A','M','2026-08-23 17:59:58.978534','2026-08-23 17:59:58.978621',29,'mujer'),(30,'64340524','80B','M','2026-08-23 18:01:28.564561','2026-08-23 18:01:28.564686',30,'mujer'),(31,'64340524','80C','S','2026-08-23 18:02:35.627075','2026-08-23 18:02:35.627288',31,'mujer'),(32,'64340524','85A','L','2026-08-23 18:05:20.320455','2026-08-23 18:05:20.320505',32,'mujer'),(33,'64340524','85B','M','2026-08-23 18:06:36.314944','2026-08-23 18:06:36.315047',33,'mujer'),(34,'64340524','85C','L','2026-08-23 18:07:42.698696','2026-08-23 18:07:42.698769',34,'mujer'),(35,'64340524','70A','S','2026-08-23 18:09:28.271245','2026-08-23 18:09:28.271415',35,'mujer'),(36,'64340524','70B','M','2026-08-23 18:10:47.788493','2026-08-23 18:10:47.788567',36,'mujer'),(37,'64340524','70C','L','2026-08-23 18:11:58.848003','2026-08-23 18:11:58.848075',37,'mujer'),(38,'64340524','70C','S','2026-08-23 18:13:04.861860','2026-08-23 18:13:04.861964',38,'mujer'),(39,'64340524','80B','S','2026-08-24 01:25:28.015136','2026-08-24 01:25:28.015254',40,'mujer'),(40,'64340524','80B','S','2026-08-24 01:34:03.410622','2026-08-24 01:34:03.410691',41,'mujer'),(41,'64340524','85A','XL','2026-08-24 01:35:51.362785','2026-08-24 01:35:51.362888',42,'mujer'),(42,'64340524','85B','XXL','2026-08-24 01:38:31.996148','2026-08-24 01:38:31.996276',43,'mujer'),(43,'64340524','85B','M','2026-08-24 01:42:04.406233','2026-08-24 01:42:04.406343',44,'mujer'),(44,'64340524','85A','XS','2026-08-24 01:44:09.145334','2026-08-24 01:44:09.145496',45,'mujer'),(45,'64340524','80C','XS','2026-08-24 01:46:00.318211','2026-08-24 01:46:00.318341',46,'mujer'),(46,'64340524','80B','XL','2026-08-24 01:47:53.668979','2026-08-24 01:47:53.669037',47,'mujer'),(47,'64340524','80A','XL','2026-08-24 01:50:16.375903','2026-08-24 01:50:16.375965',48,'mujer'),(48,'64340524','75C','L','2026-08-24 01:57:12.307203','2026-08-24 01:57:12.307320',49,'mujer'),(49,'64340524','75B','XL','2026-08-24 01:58:56.271840','2026-08-24 01:58:56.271928',50,'mujer'),(50,'64340524','75A','XXL','2026-08-24 02:01:04.731029','2026-08-24 02:01:04.731126',51,'mujer'),(51,'64340524','70C','XS','2026-08-24 02:03:28.892208','2026-08-24 02:03:28.892327',52,'mujer'),(52,'64340524','70B','M','2026-08-24 02:07:22.623975','2026-08-24 02:07:22.624033',53,'mujer'),(53,'64340524','70A','L','2026-08-24 02:10:22.595247','2026-08-24 02:10:22.595345',54,'mujer'),(54,'64340524','70A','XL','2026-08-24 02:12:40.490436','2026-08-24 02:12:40.490562',55,'mujer'),(55,'64340524','70B','M','2026-08-24 02:15:28.588911','2026-08-24 02:15:28.588971',56,'mujer'),(56,'64340524','70C','L','2026-08-24 02:17:41.579211','2026-08-24 02:17:41.579271',57,'mujer'),(57,'64340524','75C','XL','2026-08-24 02:20:02.242799','2026-08-24 02:20:02.242862',58,'mujer'),(58,'64340524','70C','XXL','2026-08-24 02:22:31.658012','2026-08-24 02:22:31.658133',59,'mujer'),(59,'64340524','80A','XS','2026-08-24 02:24:33.612773','2026-08-24 02:24:33.612834',60,'mujer'),(60,'64340524','80B','S','2026-08-24 02:26:15.359569','2026-08-24 02:26:15.359639',61,'mujer'),(61,'64340524','80C','M','2026-08-24 02:28:14.655906','2026-08-24 02:28:14.656020',62,'mujer'),(62,'64340524','75A','L','2026-08-24 02:36:41.635460','2026-08-24 02:36:41.635571',63,'mujer'),(63,'64340524','80A','L','2026-08-24 02:39:08.779151','2026-08-24 02:39:08.779207',64,'mujer'),(64,'64340524','85A','XL','2026-08-24 02:42:47.528884','2026-08-24 02:42:47.529012',65,'mujer'),(65,'64340524','85B','XL','2026-08-24 02:44:21.882314','2026-08-24 02:44:21.882423',66,'mujer'),(66,'64340524','85B','XL','2026-08-24 02:46:21.997144','2026-08-24 02:46:21.997261',67,'mujer'),(67,'64340524','80C','S','2026-08-24 02:59:00.773162','2026-08-24 02:59:00.773244',68,'mujer'),(68,'64340524','80C','S','2026-08-24 03:00:43.907177','2026-08-24 03:00:43.907230',69,'mujer'),(69,'64340524','70B','L','2026-08-24 03:02:05.134901','2026-08-24 03:02:05.134952',70,'mujer'),(70,'64340524','75C','XXL','2026-08-24 03:04:14.269073','2026-08-24 03:04:14.269130',71,'mujer'),(71,'64340524','85C','XXL','2026-08-24 03:08:04.150494','2026-08-24 03:08:04.150592',72,'mujer');
/*!40000 ALTER TABLE `clientas_perfilcliente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_admin_log`
--

DROP TABLE IF EXISTS `django_admin_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_admin_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint unsigned NOT NULL,
  `change_message` longtext NOT NULL,
  `content_type_id` int DEFAULT NULL,
  `user_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`),
  CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`),
  CONSTRAINT `django_admin_log_chk_1` CHECK ((`action_flag` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=203 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_admin_log`
--

LOCK TABLES `django_admin_log` WRITE;
/*!40000 ALTER TABLE `django_admin_log` DISABLE KEYS */;
INSERT INTO `django_admin_log` VALUES (88,'2026-08-02 12:56:07.954436','11','Bikini',1,'[{\"added\": {}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XS - rosado, rojo, negro (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"S - gris, amarillo, rosa (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"M - rosado (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"L - verde (10 unid.)\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de Bikini\"}}]',10,6),(89,'2026-08-02 13:01:27.207326','12','Bikini',1,'[{\"added\": {}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XS - arena, rosa, verde (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"M - negro, azul, rosa (10 unid.)\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de Bikini\"}}]',10,6),(90,'2026-08-02 13:11:09.216373','13','Tanga',1,'[{\"added\": {}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XS - rosado, rojo, negro (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"S - gris, amarillo, rosa (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"M - rosado (10 unid.)\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de Tanga\"}}]',10,6),(91,'2026-08-02 13:13:30.002904','14','Tanga',1,'[{\"added\": {}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XS - negro, lila, celeste, rosa (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"S - rosa, naranja, amarillo (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"M - verde, rosa (10 unid.)\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de Tanga\"}}]',10,6),(92,'2026-08-02 13:14:45.571598','14','Tanga',2,'[{\"deleted\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de Tanga\"}}]',10,6),(93,'2026-08-02 13:15:05.015563','14','Tanga',2,'[{\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de Tanga\"}}]',10,6),(94,'2026-08-02 13:15:28.149995','14','Tanga',2,'[{\"changed\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de Tanga\", \"fields\": [\"Imagen\"]}}]',10,6),(95,'2026-08-02 13:15:38.911540','14','Tanga',2,'[]',10,6),(96,'2026-08-02 13:18:36.121183','15','Hilo Dental',1,'[{\"added\": {}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"S - blanco, negro, rosa (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"M - amarillo, piel, rosa (10 unid.)\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de Hilo Dental\"}}]',10,6),(97,'2026-08-02 13:19:56.155384','16','Hilo Dental',1,'[{\"added\": {}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XL - rosado, rojo, negro (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XXL - gris, amarillo, rosa (10 unid.)\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de Hilo Dental\"}}]',10,6),(98,'2026-08-02 13:21:09.780532','17','Culotte',1,'[{\"added\": {}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XS - negro, lila, celeste, rosa (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"S - amarillo, piel, rosa (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"M - verde, azul, morado (10 unid.)\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de Culotte\"}}]',10,6),(99,'2026-08-02 13:22:37.443365','18','Culotte',1,'[{\"added\": {}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XL - rosado, rojo, negro (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XXL - amarillo, piel, rosa (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"UNICA - rosado (1 unid.)\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de Culotte\"}}]',10,6),(100,'2026-08-02 13:25:14.670646','19','Boyshort',1,'[{\"added\": {}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XS - negro, lila, celeste, rosa (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"S - negro, azul, rosa (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"M - blanco, negro, rosa (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"L - amarillo, verde, rosa (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XL - azul, negro, amarillo, celeste (10 unid.)\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de Boyshort\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de Boyshort\"}}]',10,6),(101,'2026-08-02 13:27:26.051480','20','Bóxer ajustado (Boxer Brief)',1,'[{\"added\": {}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XS - negro, blanco, azul (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"S - rojo, gris, azul (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"M - negro, blanco, rojo (10 unid.)\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de B\\u00f3xer ajustado (Boxer Brief)\"}}]',10,6),(102,'2026-08-02 13:29:55.920308','21','Bóxer ajustado (Boxer Brief)',1,'[{\"added\": {}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"M - negro, blanco, azul (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"L - blanco (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XL - negro, blanco, gris (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XXL - negro, rojo, blanco (10 unid.)\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de B\\u00f3xer ajustado (Boxer Brief)\"}}]',10,6),(103,'2026-08-02 13:32:34.057326','22','Bóxer suelto',1,'[{\"added\": {}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XL - blanco, rojo, negro (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XXL - verde, blanco, negro (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"UNICA - blanco, gris (10 unid.)\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de B\\u00f3xer suelto\"}}]',10,6),(104,'2026-08-02 13:33:36.970474','22','Bóxer suelto',2,'[{\"changed\": {\"fields\": [\"En oferta\", \"Porcentaje descuento\"]}}]',10,6),(105,'2026-08-02 13:35:03.032031','23','Bóxer suelto',1,'[{\"added\": {}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XS - negro, blanco, azul (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"S - rojo, gris, azul (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"M - negro, blanco, rojo (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"L - negro, rojo, blanco (10 unid.)\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de B\\u00f3xer suelto\"}}]',10,6),(106,'2026-08-02 13:53:41.169767','24','Slip',1,'[{\"added\": {}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XS - blanco, rojo, negro (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"S - rojo, gris, azul (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"M - negro, blanco, gris (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"L - negro, rojo, blanco (10 unid.)\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de Slip\"}}]',10,6),(107,'2026-08-02 13:55:13.674595','25','Slip',1,'[{\"added\": {}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"M - blanco, gris, negro (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"L - gris, verde, negro (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XL - blanco, gris, negro (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XXL - gris, negro (10 unid.)\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de Slip\"}}]',10,6),(108,'2026-08-02 13:59:11.548354','26','Brief',1,'[{\"added\": {}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XS - blanco, rojo, negro (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"S - negro, azul, verde (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"M - negro, blanco, rojo (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"L - negro, rojo, blanco (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XL - negro, blanco (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XXL - negro, rojo (10 unid.)\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de Brief\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de Brief\"}}]',10,6),(109,'2026-08-02 14:00:49.626124','6','touken',2,'[{\"changed\": {\"fields\": [\"First name\", \"Last name\"]}}]',4,6),(110,'2026-08-02 14:51:12.640975','6','Invierno',3,'',7,6),(111,'2026-08-02 14:51:12.641073','7','Verano',3,'',7,6),(112,'2026-08-02 14:52:09.283847','9','Otros',1,'[{\"added\": {}}, {\"added\": {\"name\": \"Subcategor\\u00eda\", \"object\": \"Otros - Guantes\"}}, {\"added\": {\"name\": \"Subcategor\\u00eda\", \"object\": \"Otros - Calza t\\u00e9rmica\"}}]',7,6),(113,'2026-08-02 14:52:21.035044','9','Otros',2,'[{\"changed\": {\"fields\": [\"Orden\"]}}]',7,6),(114,'2026-08-02 14:52:46.453033','15','Mujer - Botas',3,'',11,6),(115,'2026-08-02 15:20:38.387869','11','Bikini',2,'[{\"changed\": {\"fields\": [\"Temporada\"]}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"L - verde (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"L - amarillo (10 unid.)\"}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"S - verde (10 unid.)\", \"fields\": [\"Talla\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"S - rosado (10 unid.)\", \"fields\": [\"Talla\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"M - gris (10 unid.)\", \"fields\": [\"Talla\", \"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"M - rosado (10 unid.)\", \"fields\": [\"Talla\", \"Color\"]}}]',10,6),(116,'2026-08-02 15:21:17.805132','11','Bikini',2,'[]',10,6),(117,'2026-08-02 15:28:08.209485','12','Bikini',2,'[{\"changed\": {\"fields\": [\"Temporada\"]}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"S - rosa (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"S - verde (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"M - azul (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"M - rosa (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"M - verde (10 unid.)\"}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XS - rosa (10 unid.)\", \"fields\": [\"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XS - rojo (10 unid.)\", \"fields\": [\"Talla\", \"Color\"]}}]',10,6),(118,'2026-08-02 15:29:01.306995','13','Tanga',2,'[{\"added\": {\"name\": \"Variante de producto\", \"object\": \"M - rosa (10 unid.)\"}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XS - negro (10 unid.)\", \"fields\": [\"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XS - blanco (10 unid.)\", \"fields\": [\"Talla\", \"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"M - negro (10 unid.)\", \"fields\": [\"Color\"]}}]',10,6),(119,'2026-08-02 15:31:57.458630','14','Tanga',2,'[{\"added\": {\"name\": \"Variante de producto\", \"object\": \"S - rojo (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"M - negro (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"M - blanco (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"L - rojo (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"L - azul (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XL - blanco (10 unid.)\"}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XS - negro (10 unid.)\", \"fields\": [\"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XS - rosa (10 unid.)\", \"fields\": [\"Talla\", \"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"S - blanco (10 unid.)\", \"fields\": [\"Talla\", \"Color\"]}}]',10,6),(120,'2026-08-02 15:33:20.247187','15','Hilo Dental',2,'[{\"added\": {\"name\": \"Variante de producto\", \"object\": \"L - rojo (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"L - verde (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XL - blanco (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XL - negro (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XXL - negro (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XXL - rojo (10 unid.)\"}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"S - blanco (10 unid.)\", \"fields\": [\"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"S - amarillo (10 unid.)\", \"fields\": [\"Talla\", \"Color\"]}}]',10,6),(121,'2026-08-02 15:34:14.004256','16','Hilo Dental',2,'[{\"added\": {\"name\": \"Variante de producto\", \"object\": \"XXL - negro (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XXL - verde (10 unid.)\"}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XL - rosa (10 unid.)\", \"fields\": [\"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XL - blanco (10 unid.)\", \"fields\": [\"Talla\", \"Color\"]}}]',10,6),(122,'2026-08-02 15:35:26.664224','17','Culotte',2,'[{\"added\": {\"name\": \"Variante de producto\", \"object\": \"M - rojo (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"L - amarillo (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"L - blanco (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XXL - blanco (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XXL - rojo (10 unid.)\"}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XS - negro (10 unid.)\", \"fields\": [\"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XS - amarillo (10 unid.)\", \"fields\": [\"Talla\", \"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"M - verde (10 unid.)\", \"fields\": [\"Color\"]}}]',10,6),(123,'2026-08-02 15:36:26.690328','18','Culotte',2,'[{\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XL - rosa (10 unid.)\", \"fields\": [\"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XL - amarillo (10 unid.)\", \"fields\": [\"Talla\", \"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"UNICA - rosa (1 unid.)\", \"fields\": [\"Color\"]}}]',10,6),(124,'2026-08-02 15:37:46.692744','19','Boyshort',2,'[{\"added\": {\"name\": \"Variante de producto\", \"object\": \"L - negro (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XL - blanco (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XL - rosa (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XXL - verde (10 unid.)\"}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XS - negro (10 unid.)\", \"fields\": [\"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XS - azul (10 unid.)\", \"fields\": [\"Talla\", \"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"S - rosa (10 unid.)\", \"fields\": [\"Talla\", \"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"M - amarillo (10 unid.)\", \"fields\": [\"Talla\", \"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"M - celeste (10 unid.)\", \"fields\": [\"Talla\", \"Color\"]}}]',10,6),(125,'2026-08-02 15:39:11.145564','20','Bóxer ajustado (Boxer Brief)',2,'[{\"added\": {\"name\": \"Variante de producto\", \"object\": \"S - rojo (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"S - blanco (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"M - gris (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"M - azul (10 unid.)\"}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XS - negro (10 unid.)\", \"fields\": [\"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XS - verde (10 unid.)\", \"fields\": [\"Talla\", \"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XS - blanco (10 unid.)\", \"fields\": [\"Talla\", \"Color\"]}}]',10,6),(126,'2026-08-02 15:40:25.444513','21','Bóxer ajustado (Boxer Brief)',2,'[{\"added\": {\"name\": \"Variante de producto\", \"object\": \"XL - rojo (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XXL - blanco (10 unid.)\"}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"M - negro (10 unid.)\", \"fields\": [\"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"M - blanco (10 unid.)\", \"fields\": [\"Talla\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"L - gris (10 unid.)\", \"fields\": [\"Talla\", \"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XL - negro (10 unid.)\", \"fields\": [\"Talla\", \"Color\"]}}]',10,6),(127,'2026-08-02 15:41:06.019250','22','Bóxer suelto',2,'[{\"added\": {\"name\": \"Variante de producto\", \"object\": \"XXL - amarillo (10 unid.)\"}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XL - verde (10 unid.)\", \"fields\": [\"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XXL - negro (10 unid.)\", \"fields\": [\"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XXL - azul (10 unid.)\", \"fields\": [\"Talla\", \"Color\"]}}]',10,6),(128,'2026-08-02 15:41:49.110105','23','Bóxer suelto',2,'[{\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XS - negro (10 unid.)\", \"fields\": [\"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XS - rojo (10 unid.)\", \"fields\": [\"Talla\", \"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"S - negro (10 unid.)\", \"fields\": [\"Talla\", \"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"M - negro (10 unid.)\", \"fields\": [\"Talla\", \"Color\"]}}]',10,6),(129,'2026-08-02 15:42:29.997042','24','Slip',2,'[{\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XS - blanco (10 unid.)\", \"fields\": [\"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"S - rojo (10 unid.)\", \"fields\": [\"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"M - negro (10 unid.)\", \"fields\": [\"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"L - negro (10 unid.)\", \"fields\": [\"Color\"]}}]',10,6),(130,'2026-08-02 15:43:36.303611','25','Slip',2,'[{\"added\": {\"name\": \"Variante de producto\", \"object\": \"XXL - negro (10 unid.)\"}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"M - blanco (10 unid.)\", \"fields\": [\"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"M - gris (10 unid.)\", \"fields\": [\"Talla\", \"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XL - blanco (10 unid.)\", \"fields\": [\"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XL - gris (10 unid.)\", \"fields\": [\"Talla\", \"Color\"]}}]',10,6),(131,'2026-08-02 15:45:35.895485','26','Brief',2,'[{\"added\": {\"name\": \"Variante de producto\", \"object\": \"M - celeste (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"L - rojo (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"L - gris (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XL - amarillo (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XXL - celeste (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XXL - azul (10 unid.)\"}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XS - blanco (10 unid.)\", \"fields\": [\"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XS - negro (10 unid.)\", \"fields\": [\"Talla\", \"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"S - rojo (10 unid.)\", \"fields\": [\"Talla\", \"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"S - negro (10 unid.)\", \"fields\": [\"Talla\", \"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XS - verde (10 unid.)\", \"fields\": [\"Talla\", \"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"M - blanco (10 unid.)\", \"fields\": [\"Talla\", \"Color\"]}}]',10,6),(132,'2026-08-02 16:10:42.431174','8','Pedido #8 - touken_1',2,'[{\"changed\": {\"fields\": [\"Fecha estimada entrega\"]}}]',17,6),(133,'2026-08-02 16:10:57.746643','8','Pedido #8 - touken_1',2,'[{\"changed\": {\"fields\": [\"Fecha estimada entrega\"]}}]',17,6),(134,'2026-08-02 16:13:30.320996','8','Pedido #8 - touken_1',2,'[{\"changed\": {\"fields\": [\"Estado\"]}}]',17,6),(135,'2026-08-02 17:40:50.864577','8','Pedido #8 - touken_1',2,'[{\"changed\": {\"fields\": [\"Estado\"]}}]',17,6),(136,'2026-08-02 17:41:24.236058','8','Pedido #8 - touken_1',2,'[{\"changed\": {\"fields\": [\"Estado\", \"Fecha estimada entrega\"]}}]',17,6),(137,'2026-08-02 17:43:55.023843','8','Pedido #8 - touken_1',2,'[{\"changed\": {\"fields\": [\"Estado\"]}}]',17,6),(138,'2026-08-03 00:39:18.368374','9','usuario_prueba_hombre',3,'',4,6),(139,'2026-08-03 00:39:18.368494','8','usuario_prueba_mujer',3,'',4,6),(140,'2026-08-03 01:17:01.352624','11','Pedido #11 - touken_3',2,'[{\"changed\": {\"fields\": [\"Estado\"]}}]',17,6),(141,'2026-08-03 01:25:14.020708','11','Pedido #11 - touken_3',2,'[{\"changed\": {\"name\": \"Pago\", \"object\": \"Pago #11 - Coordinar por WhatsApp - Pedido #11 - touken_3\", \"fields\": [\"Estado\"]}}]',17,6),(142,'2026-08-03 01:25:34.285411','11','Pedido #11 - touken_3',2,'[{\"changed\": {\"fields\": [\"Fecha estimada entrega\"]}}]',17,6),(143,'2026-08-03 01:26:04.578129','11','Pedido #11 - touken_3',2,'[{\"changed\": {\"fields\": [\"Fecha estimada entrega\"]}}]',17,6),(144,'2026-08-03 01:26:19.911941','10','Pedido #10 - touken_4',2,'[{\"changed\": {\"name\": \"Pago\", \"object\": \"Pago #10 - Efectivo (presencial) - Pedido #10 - touken_4\", \"fields\": [\"Estado\"]}}]',17,6),(145,'2026-08-03 02:03:01.253633','11','Pedido #11 - touken_3',2,'[{\"changed\": {\"fields\": [\"Estado\"]}}]',17,6),(146,'2026-08-03 02:03:18.026260','11','Pedido #11 - touken_3',2,'[{\"changed\": {\"fields\": [\"Estado\"]}}]',17,6),(147,'2026-08-03 02:07:02.963749','11','Pedido #11 - touken_3',2,'[{\"changed\": {\"fields\": [\"Estado\"]}}]',17,6),(148,'2026-08-03 02:07:13.918087','11','Pedido #11 - touken_3',2,'[{\"changed\": {\"fields\": [\"Estado\"]}}]',17,6),(149,'2026-08-03 02:09:49.892868','11','Pedido #11 - touken_3',2,'[{\"changed\": {\"fields\": [\"Estado\"]}}]',17,6),(150,'2026-08-03 03:33:09.362426','13','Tanga',2,'[{\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XS - blanco (0 unid.)\", \"fields\": [\"Stock\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XS - negro (0 unid.)\", \"fields\": [\"Stock\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"M - negro (0 unid.)\", \"fields\": [\"Stock\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"M - rosa (0 unid.)\", \"fields\": [\"Stock\"]}}]',10,6),(151,'2026-08-03 03:34:02.871113','13','Tanga',2,'[{\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XS - blanco (10 unid.)\", \"fields\": [\"Stock\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XS - negro (10 unid.)\", \"fields\": [\"Stock\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"M - negro (10 unid.)\", \"fields\": [\"Stock\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"M - rosa (10 unid.)\", \"fields\": [\"Stock\"]}}]',10,6),(152,'2026-08-03 03:41:00.508394','11','Pedido #11 - touken_3',2,'[{\"changed\": {\"fields\": [\"Fecha estimada entrega\"]}}]',17,6),(153,'2026-08-03 03:53:59.623749','11','Pedido #11 - touken_3',2,'[{\"changed\": {\"fields\": [\"Fecha estimada entrega\"]}}]',17,6),(154,'2026-08-03 03:54:15.039206','11','Pedido #11 - touken_3',2,'[{\"changed\": {\"fields\": [\"Estado\"]}}]',17,6),(155,'2026-08-03 03:56:31.907366','11','Pedido #11 - touken_3',2,'[{\"changed\": {\"fields\": [\"Estado\"]}}]',17,6),(156,'2026-08-03 03:56:38.241957','11','Pedido #11 - touken_3',2,'[{\"changed\": {\"fields\": [\"Estado\"]}}]',17,6),(157,'2026-08-03 04:20:49.956212','11','Pedido #11 - touken_3',2,'[{\"changed\": {\"fields\": [\"Fecha estimada entrega\"]}}]',17,6),(158,'2026-08-03 04:50:30.376758','27','Bikini',1,'[{\"added\": {}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XS - negro (2 unid.)\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de Bikini\"}}]',10,6),(159,'2026-08-03 05:01:15.259175','18','Culotte',2,'[{\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XL - amarillo (0 unid.)\", \"fields\": [\"Stock\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XL - rosa (0 unid.)\", \"fields\": [\"Stock\"]}}]',10,6),(160,'2026-08-03 05:19:49.422825','12','Pedido #12 - usuario_prueba_mujer',2,'[{\"changed\": {\"fields\": [\"Estado\"]}}]',17,6),(161,'2026-08-03 05:20:58.928224','12','Pedido #12 - usuario_prueba_mujer',2,'[{\"changed\": {\"fields\": [\"Estado\"]}}]',17,6),(162,'2026-08-03 05:24:14.957985','12','Pedido #12 - usuario_prueba_mujer',2,'[{\"changed\": {\"fields\": [\"Estado\"]}}, {\"changed\": {\"name\": \"Pago\", \"object\": \"Pago #12 - Pago con QR - Pedido #12 - usuario_prueba_mujer\", \"fields\": [\"Estado\"]}}]',17,6),(163,'2026-08-03 05:26:52.483923','12','Pedido #12 - usuario_prueba_mujer',2,'[{\"changed\": {\"fields\": [\"Fecha estimada entrega\"]}}]',17,6),(164,'2026-08-03 05:30:39.956295','12','Pedido #12 - usuario_prueba_mujer',2,'[{\"changed\": {\"fields\": [\"Estado\"]}}]',17,6),(165,'2026-08-23 19:02:56.749750','29','Corpiño',1,'[{\"added\": {}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XS - blanco (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XS - rojo (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"S - negro (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"S - rosado (10 unid.)\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de Corpi\\u00f1o\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de Corpi\\u00f1o\"}}]',10,6),(166,'2026-08-23 19:05:35.245057','29','Corpiño',2,'[{\"added\": {\"name\": \"Variante de producto\", \"object\": \"S - blanco (10 unid.)\"}}]',10,6),(167,'2026-08-23 20:20:04.395900','32','Corpiño sin armado',1,'[{\"added\": {}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"70A - negro (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"70A - rosa (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"70B - blanco (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"70B - piel (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"70C - negro (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"75C - blanco (10 unid.)\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de Corpi\\u00f1o sin armado\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de Corpi\\u00f1o sin armado\"}}]',10,6),(168,'2026-08-23 20:26:16.771439','33','Fajas',1,'[{\"added\": {}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"S - negro (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"S - blanco (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"M - negro (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"M - blanco (10 unid.)\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de Fajas\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de Fajas\"}}]',10,6),(169,'2026-08-23 20:31:45.860998','34','Colalé',1,'[{\"added\": {}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XL - negro (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XL - azul (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XXL - rojo (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XXL - blanco (10 unid.)\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de Colal\\u00e9\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de Colal\\u00e9\"}}]',10,6),(170,'2026-08-23 20:36:48.200468','35','Bóxer  infantill',1,'[{\"added\": {}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XS - verde (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XS - blanco (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"S - celeste (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"S - rojo (10 unid.)\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de B\\u00f3xer  infantill\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de B\\u00f3xer  infantill\"}}]',10,6),(171,'2026-08-23 20:39:39.090094','19','Otros - Medias',1,'[{\"added\": {}}]',11,6),(172,'2026-08-23 20:41:39.145203','36','Medias',1,'[{\"added\": {}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XS - blanco (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XS - negro (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XXL - plomo (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XXL - verde (10 unid.)\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de Medias\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de Medias\"}}]',10,6),(173,'2026-08-23 20:47:01.907362','37','Top clásico',1,'[{\"added\": {}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"70A - blanco (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"70A - negro (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"85C - piel (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"85C - rosa (10 unid.)\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de Top cl\\u00e1sico\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de Top cl\\u00e1sico\"}}]',10,6),(174,'2026-08-23 20:50:32.329570','38','Bandeau top sin tiros',1,'[{\"added\": {}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"70A - blanco (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"70A - piel (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"70B - rojo (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"70B - negro (10 unid.)\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de Bandeau top sin tiros\"}}]',10,6),(175,'2026-08-23 20:56:12.704937','39','Calzocillo de niño',1,'[{\"added\": {}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"UNICA - blanco (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"UNICA - rojo (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"UNICA - negro (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"UNICA - verde (10 unid.)\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de Calzocillo de ni\\u00f1o\"}}]',10,6),(176,'2026-08-23 21:34:01.173485','42','Tirantes',1,'[{\"added\": {}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"UNICA - rojo (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"UNICA - blanco (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"UNICA - negro (10 unid.)\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de Tirantes\"}}]',10,6),(177,'2026-08-23 21:34:39.132538','42','Tirantes',2,'[{\"added\": {\"name\": \"Variante de producto\", \"object\": \"UNICA - transparenia (10 unid.)\"}}]',10,6),(178,'2026-08-23 21:38:56.192453','43','Calzón faja',1,'[{\"added\": {}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"M - blanco (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"M - rojo (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"L - negro (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"L - rosa (10 unid.)\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de Calz\\u00f3n faja\"}}]',10,6),(179,'2026-08-23 21:41:47.730134','44','Cubre pezón',1,'[{\"added\": {}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"UNICA - piel (10 unid.)\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de Cubre pez\\u00f3n\"}}]',10,6),(180,'2026-08-23 21:44:02.539121','45','Medias Antideslizantes',1,'[{\"added\": {}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"S - negro (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"M - blanco (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XXL - plomo (10 unid.)\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de Medias Antideslizantes\"}}]',10,6),(181,'2026-08-23 21:47:01.555592','46','Medias infantiles',1,'[{\"added\": {}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XS - blanco (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XS - azul (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"UNICA - blanco (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"UNICA - verde (10 unid.)\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de Medias infantiles\"}}]',10,6),(182,'2026-08-23 22:03:19.461501','20','Otros - Pañuelos',1,'[{\"added\": {}}]',11,6),(183,'2026-08-23 22:20:27.204979','47','Pañuelos',1,'[{\"added\": {}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"UNICA - blanco (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"UNICA - negro (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"UNICA - rojo (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"UNICA - rosa (10 unid.)\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de Pa\\u00f1uelos\"}}]',10,6),(184,'2026-08-23 22:21:19.233310','22','Bóxer suelto',2,'[{\"added\": {\"name\": \"Variante de producto\", \"object\": \"UNICA - blanco (35 unid.)\"}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XL - verde (35 unid.)\", \"fields\": [\"Stock\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XXL - amarillo (35 unid.)\", \"fields\": [\"Stock\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XXL - azul (35 unid.)\", \"fields\": [\"Stock\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XXL - negro (35 unid.)\", \"fields\": [\"Stock\"]}}]',10,6),(185,'2026-08-24 01:06:32.838211','34','Colalé',2,'[{\"added\": {\"name\": \"Variante de producto\", \"object\": \"L - blanco (0 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"L - rojo (0 unid.)\"}}]',10,6),(186,'2026-08-24 01:10:00.793717','34','Colalé',2,'[]',10,6),(187,'2026-08-24 01:13:25.320879','34','Colalé',2,'[{\"changed\": {\"name\": \"Variante de producto\", \"object\": \"L - blanco (10 unid.)\", \"fields\": [\"Stock\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"L - rojo (10 unid.)\", \"fields\": [\"Stock\"]}}]',10,6),(188,'2026-08-24 01:41:00.388604','34','Colalé',2,'[{\"added\": {\"name\": \"Variante de producto\", \"object\": \"M - piel (10 unid.)\"}}]',10,6),(189,'2026-08-24 02:49:14.117977','20','Bóxer ajustado (Boxer Brief)',2,'[{\"changed\": {\"fields\": [\"Precio\", \"En oferta\", \"Porcentaje descuento\"]}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"UNICA - blano (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"UNICA - negro (10 unid.)\"}}]',10,6),(190,'2026-08-24 02:50:11.964112','19','Boyshort',2,'[{\"changed\": {\"fields\": [\"Precio\", \"En oferta\", \"Porcentaje descuento\"]}}]',10,6),(191,'2026-08-24 02:54:46.511653','48','Calzón clasico',1,'[{\"added\": {}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XS - blanco (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XS - rojo (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"S - rosa (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"S - blanco (10 unid.)\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de Calz\\u00f3n clasico\"}}]',10,6),(192,'2026-08-24 02:55:12.922207','48','Calzón clasico',2,'[{\"added\": {\"name\": \"Variante de producto\", \"object\": \"M - verde (10 unid.)\"}}]',10,6),(193,'2026-08-24 03:12:17.417945','63','Pedido #63 - Brayan',2,'[{\"changed\": {\"fields\": [\"Estado\"]}}]',17,6),(194,'2026-08-24 03:12:29.170335','62','Pedido #62 - Sebastián',2,'[{\"changed\": {\"fields\": [\"Estado\"]}}]',17,6),(195,'2026-08-24 03:12:46.103831','61','Pedido #61 - Sasha',2,'[{\"changed\": {\"fields\": [\"Estado\"]}}]',17,6),(196,'2026-08-24 03:13:44.261523','60','Pedido #60 - Alya',2,'[{\"changed\": {\"fields\": [\"Estado\"]}}]',17,6),(197,'2026-08-24 03:13:54.896905','59','Pedido #59 - Cloe',2,'[{\"changed\": {\"fields\": [\"Estado\"]}}]',17,6),(198,'2026-08-24 03:14:05.006075','58','Pedido #58 - Sarah',2,'[{\"changed\": {\"fields\": [\"Estado\"]}}]',17,6),(199,'2026-08-24 03:14:16.803931','57','Pedido #57 - Kitana',2,'[{\"changed\": {\"fields\": [\"Estado\"]}}]',17,6),(200,'2026-08-24 03:14:28.018650','56','Pedido #56 - Anika',2,'[{\"changed\": {\"fields\": [\"Estado\"]}}]',17,6),(201,'2026-08-24 03:14:49.403236','55','Pedido #55 - Roxana',2,'[{\"changed\": {\"fields\": [\"Estado\"]}}]',17,6),(202,'2026-08-24 03:35:18.127672','55','Pedido #55 - Roxana',2,'[{\"changed\": {\"name\": \"Pago\", \"object\": \"Pago #55 - Coordinar por WhatsApp - Pedido #55 - Roxana\", \"fields\": [\"Estado\"]}}]',17,6);
/*!40000 ALTER TABLE `django_admin_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_content_type`
--

DROP TABLE IF EXISTS `django_content_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_content_type` (
  `id` int NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_content_type`
--

LOCK TABLES `django_content_type` WRITE;
/*!40000 ALTER TABLE `django_content_type` DISABLE KEYS */;
INSERT INTO `django_content_type` VALUES (1,'admin','logentry'),(2,'auth','group'),(3,'auth','permission'),(4,'auth','user'),(7,'catalogo','categoria'),(8,'catalogo','configuracionnegocio'),(9,'catalogo','imagenproducto'),(10,'catalogo','producto'),(11,'catalogo','subcategoria'),(20,'catalogo','varianteproducto'),(19,'chat','imagenmensaje'),(18,'chat','mensaje'),(21,'clientas','carritoguardado'),(14,'clientas','direccionentrega'),(12,'clientas','favorito'),(13,'clientas','perfilcliente'),(5,'contenttypes','contenttype'),(15,'pedidos','itempedido'),(16,'pedidos','pago'),(17,'pedidos','pedido'),(6,'sessions','session');
/*!40000 ALTER TABLE `django_content_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_migrations`
--

DROP TABLE IF EXISTS `django_migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_migrations` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=43 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_migrations`
--

LOCK TABLES `django_migrations` WRITE;
/*!40000 ALTER TABLE `django_migrations` DISABLE KEYS */;
INSERT INTO `django_migrations` VALUES (1,'contenttypes','0001_initial','2026-06-22 00:45:22.699740'),(2,'auth','0001_initial','2026-06-22 00:45:49.281272'),(3,'admin','0001_initial','2026-06-22 00:45:55.407003'),(4,'admin','0002_logentry_remove_auto_add','2026-06-22 00:45:55.616755'),(5,'admin','0003_logentry_add_action_flag_choices','2026-06-22 00:45:55.811484'),(6,'contenttypes','0002_remove_content_type_name','2026-06-22 00:46:00.019628'),(7,'auth','0002_alter_permission_name_max_length','2026-06-22 00:46:09.828701'),(8,'auth','0003_alter_user_email_max_length','2026-06-22 00:46:10.464743'),(9,'auth','0004_alter_user_username_opts','2026-06-22 00:46:10.622144'),(10,'auth','0005_alter_user_last_login_null','2026-06-22 00:46:12.374110'),(11,'auth','0006_require_contenttypes_0002','2026-06-22 00:46:12.528350'),(12,'auth','0007_alter_validators_add_error_messages','2026-06-22 00:46:12.647111'),(13,'auth','0008_alter_user_username_max_length','2026-06-22 00:46:16.346896'),(14,'auth','0009_alter_user_last_name_max_length','2026-06-22 00:46:24.863340'),(15,'auth','0010_alter_group_name_max_length','2026-06-22 00:46:25.884710'),(16,'auth','0011_update_proxy_permissions','2026-06-22 00:46:26.206931'),(17,'auth','0012_alter_user_first_name_max_length','2026-06-22 00:46:35.925464'),(18,'catalogo','0001_initial','2026-06-22 00:47:12.129829'),(19,'sessions','0001_initial','2026-06-22 00:47:13.386382'),(20,'clientas','0001_initial','2026-06-22 22:36:57.049885'),(21,'catalogo','0002_alter_imagenproducto_options_and_more','2026-07-14 15:07:25.091720'),(22,'clientas','0002_direccionentrega','2026-07-18 02:55:07.148909'),(23,'pedidos','0001_initial','2026-07-18 02:55:23.949020'),(24,'catalogo','0003_configuracionnegocio_direccion_local_and_more','2026-07-19 17:24:53.675351'),(25,'clientas','0003_perfilcliente_genero','2026-07-19 17:24:55.592946'),(26,'pedidos','0002_alter_pago_metodo','2026-07-19 17:24:55.719378'),(27,'catalogo','0004_subcategoria_tipo_talla_alter_producto_talla','2026-07-23 05:44:32.729296'),(28,'chat','0001_initial','2026-07-25 21:34:20.485217'),(29,'chat','0002_imagenmensaje','2026-07-26 01:59:29.968158'),(30,'pedidos','0003_alter_pedido_fecha_estimada_entrega','2026-07-26 01:59:30.106792'),(31,'chat','0003_imagenmensaje_video','2026-08-02 00:56:48.765651'),(32,'pedidos','0004_remove_pago_monto_apartado_and_more','2026-08-02 00:56:51.367593'),(33,'catalogo','0005_remove_configuracionnegocio_monto_minimo_apartado_and_more','2026-08-02 02:13:41.719608'),(34,'pedidos','0005_itempedido_color','2026-08-02 02:13:58.619905'),(35,'pedidos','0006_alter_pedido_estado','2026-08-02 02:32:46.638766'),(36,'catalogo','0006_producto_temporada','2026-08-02 14:48:47.533786'),(37,'catalogo','0007_alter_varianteproducto_unique_together','2026-08-02 15:19:47.770703'),(38,'chat','0004_mensaje_video','2026-08-02 16:24:48.230279'),(39,'pedidos','0007_alter_pedido_estado','2026-08-02 17:12:15.858311'),(40,'pedidos','0008_alter_pedido_tipo_entrega','2026-08-02 17:17:25.545704'),(41,'pedidos','0009_pedido_notificacion_entrega_pendiente','2026-08-02 17:58:05.724853'),(42,'clientas','0004_carritoguardado','2026-08-03 01:05:02.405355');
/*!40000 ALTER TABLE `django_migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_session`
--

DROP TABLE IF EXISTS `django_session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_session`
--

LOCK TABLES `django_session` WRITE;
/*!40000 ALTER TABLE `django_session` DISABLE KEYS */;
INSERT INTO `django_session` VALUES ('fnp08f6ezo8hwry1jesh5f6s1jncmlk2','.eJxVjzEPgyAUhP8LszFSFNGxs93dyIMH1ZZAgzgZ_3vFOLTjvfvuXm4jEtY0yXUxUc5IekIZKX6PCvTb-OzgC_wzlDr4FGdVZqS83KV8BDTufrF_BRMs05G20NGWtVBzoKZCBqrprOVoBTUW2a0R0NRd1RouqrpRQtvKCNDcUKaxq-1RqiHGOQXSb4RyOQ5SOfD61J8YcNUpnBsoL0gC5-B4Ow45GFyIh7j43OTTjJDZfd-_2a9VmQ:1wqlN1:VxfCZqdhRU9MUuDUSjIYxxQ0w04kQGR_31aqKH5cAxQ','2026-08-17 05:37:51.317254'),('jdh86zgw8vwdiyt1kqf1s2e61dphxi0q','e30:1wyJRI:PibrO9AkUOTD1mGYhYYz3ktx2wPDz4AFe6TGAdOGG3U','2026-09-07 01:25:28.420828'),('jtwdv7886xtw5oyp07kyy78d72y1frb2','.eJxVi70OwiAURt-F2TRcy-XH0cTZyZlc4BIaLSalnYzvLiYddPtyvnNewtO2Fr81XvyUxElocfhlgeKd6_fIy7OufQ47asNlpulxvXWt0szn3fzLC7XSW3DoAnOUI3JEkzRZGnMGFTVKhWyVAwkZIYLMKkJiK-3RoDYhENgg3h96bTcW:1wyL3u:4Tue6dUA2t_ePggPddgLXpTRNyXdNP28a0yLWsFQpE4','2026-09-07 03:09:26.714056'),('zg8au7t0pco02zlgnnxkbjivaf5dgsuo','.eJxVjMsOwiAQRf-FtSHADAgu3fsNZIaHrZqSlHZl_HdD0oVu7znnvkWkfZvi3ssa5ywuQovT78aUnmUZID9ouTeZ2rKtM8uhyIN2eWu5vK6H-3cwUZ9GbT0hsw_ZVFIAtfIZ2BAYHZxW5AALkIYQUFdATAltzqgseIOOk_h8AeBtN10:1wbSy7:girizMb_oHoogBnPkj4GG0C4sAMuYmHxhS_VbQN6Vb4','2026-07-06 00:56:55.692954');
/*!40000 ALTER TABLE `django_session` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pedidos_itempedido`
--

DROP TABLE IF EXISTS `pedidos_itempedido`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedidos_itempedido` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `talla` varchar(10) NOT NULL,
  `cantidad` int unsigned NOT NULL,
  `precio_unitario` decimal(8,2) NOT NULL,
  `producto_id` bigint NOT NULL,
  `pedido_id` bigint NOT NULL,
  `color` varchar(50) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `pedidos_itempedido_producto_id_fdc4ae3b_fk_catalogo_producto_id` (`producto_id`),
  KEY `pedidos_itempedido_pedido_id_27933cba_fk_pedidos_pedido_id` (`pedido_id`),
  CONSTRAINT `pedidos_itempedido_pedido_id_27933cba_fk_pedidos_pedido_id` FOREIGN KEY (`pedido_id`) REFERENCES `pedidos_pedido` (`id`),
  CONSTRAINT `pedidos_itempedido_producto_id_fdc4ae3b_fk_catalogo_producto_id` FOREIGN KEY (`producto_id`) REFERENCES `catalogo_producto` (`id`),
  CONSTRAINT `pedidos_itempedido_chk_1` CHECK ((`cantidad` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=65 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedidos_itempedido`
--

LOCK TABLES `pedidos_itempedido` WRITE;
/*!40000 ALTER TABLE `pedidos_itempedido` DISABLE KEYS */;
INSERT INTO `pedidos_itempedido` VALUES (8,'S',1,36.00,11,8,'verde'),(9,'XXL',2,10.00,16,9,'negro'),(10,'XXL',3,18.00,17,9,'blanco'),(11,'XXL',1,20.00,21,10,'blanco'),(12,'L',5,23.75,24,11,'negro'),(13,'S',1,24.00,14,12,'blanco'),(14,'XS',1,35.00,29,13,'blanco'),(15,'S',1,35.00,29,14,'rosado'),(16,'S',1,35.00,29,15,'negro'),(17,'XS',1,35.00,29,16,'rojo'),(18,'70A',1,25.00,32,17,'rosa'),(19,'70C',1,25.00,32,18,'negro'),(20,'75C',1,25.00,32,19,'blanco'),(21,'70B',1,25.00,32,20,'piel'),(22,'S',1,25.00,33,21,'blanco'),(23,'S',1,25.00,33,22,'negro'),(24,'XL',1,10.00,34,23,'azul'),(25,'L',1,10.00,34,24,'blanco'),(26,'XXL',1,10.00,34,25,'rojo'),(27,'XL',1,10.00,34,26,'negro'),(28,'XL',1,10.00,34,27,'azul'),(29,'L',1,10.00,34,28,'blanco'),(30,'M',1,10.00,34,29,'piel'),(31,'M',1,10.00,34,30,'piel'),(32,'L',1,10.00,34,31,'rojo'),(33,'XL',1,10.00,34,32,'negro'),(34,'XS',1,15.00,46,33,'blanco'),(35,'XS',1,20.00,23,34,'negro'),(36,'XS',1,10.00,36,35,'blanco'),(37,'70A',1,25.00,37,36,'blanco'),(38,'85C',1,25.00,37,37,'piel'),(39,'85C',1,25.00,37,38,'rosa'),(40,'70A',1,20.00,38,39,'piel'),(41,'70B',1,20.00,38,40,'negro'),(42,'70A',1,20.00,38,41,'blanco'),(43,'UNICA',1,10.00,42,42,'transparenia'),(44,'UNICA',1,10.00,42,43,'blanco'),(45,'UNICA',1,10.00,42,44,'rojo'),(46,'UNICA',1,10.00,39,45,'blanco'),(47,'UNICA',1,10.00,39,46,'verde'),(48,'M',1,25.00,43,47,'blanco'),(49,'L',1,25.00,43,48,'rosa'),(50,'UNICA',1,35.00,44,49,'piel'),(51,'M',1,20.00,45,50,'blanco'),(52,'XXL',1,20.00,45,51,'plomo'),(53,'M',1,20.00,45,52,'blanco'),(54,'UNICA',1,15.00,46,53,'blanco'),(55,'UNICA',1,15.00,46,54,'blanco'),(56,'UNICA',1,10.00,47,55,'negro'),(57,'UNICA',1,10.00,47,56,'rojo'),(58,'UNICA',1,10.00,47,57,'rosa'),(59,'XS',1,15.00,48,58,'rojo'),(60,'S',1,15.00,48,59,'rosa'),(61,'M',1,15.00,48,60,'verde'),(62,'S',1,35.00,19,61,'rosa'),(63,'UNICA',1,35.00,20,62,'blano'),(64,'UNICA',1,35.00,20,63,'negro');
/*!40000 ALTER TABLE `pedidos_itempedido` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pedidos_pago`
--

DROP TABLE IF EXISTS `pedidos_pago`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedidos_pago` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `metodo` varchar(15) NOT NULL,
  `estado` varchar(15) NOT NULL,
  `comprobante` varchar(100) DEFAULT NULL,
  `creado` datetime(6) NOT NULL,
  `actualizado` datetime(6) NOT NULL,
  `pedido_id` bigint NOT NULL,
  `nombre_referencia` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `pedido_id` (`pedido_id`),
  CONSTRAINT `pedidos_pago_pedido_id_1b27b179_fk_pedidos_pedido_id` FOREIGN KEY (`pedido_id`) REFERENCES `pedidos_pedido` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=64 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedidos_pago`
--

LOCK TABLES `pedidos_pago` WRITE;
/*!40000 ALTER TABLE `pedidos_pago` DISABLE KEYS */;
INSERT INTO `pedidos_pago` VALUES (8,'whatsapp','verificado','','2026-08-02 16:08:50.986590','2026-08-02 16:08:50.986619',8,''),(9,'qr','pendiente','','2026-08-03 00:49:43.004066','2026-08-03 00:49:43.004095',9,'Maria Lopez'),(10,'efectivo','rechazado','','2026-08-03 00:53:37.942862','2026-08-03 01:26:19.910209',10,'Álvaro Torrez'),(11,'whatsapp','verificado','','2026-08-03 00:55:39.982039','2026-08-03 01:25:14.015634',11,'Pablo Baron'),(12,'qr','verificado','','2026-08-03 05:15:17.670105','2026-08-03 05:24:14.852333',12,'Ana Laura'),(13,'efectivo','verificado','','2026-08-24 00:48:28.968429','2026-08-24 03:18:44.195249',13,'Alejandra'),(14,'qr','verificado','','2026-08-24 00:51:53.477472','2026-08-24 03:18:43.512883',14,'Camila'),(15,'efectivo','verificado','','2026-08-24 00:53:12.838480','2026-08-24 03:18:42.951452',15,'Camila'),(16,'qr','verificado','','2026-08-24 00:54:02.569749','2026-08-24 03:18:42.516678',16,'Antonella'),(17,'qr','verificado','','2026-08-24 00:56:36.041421','2026-08-24 03:18:42.108782',17,'Daniela'),(18,'efectivo','verificado','','2026-08-24 00:57:50.509080','2026-08-24 03:18:41.639077',18,'Fernanda'),(19,'whatsapp','verificado','','2026-08-24 00:59:05.015114','2026-08-24 03:18:41.158863',19,'Gabriela'),(20,'efectivo','verificado','','2026-08-24 01:00:35.467773','2026-08-24 03:18:40.721047',20,''),(21,'whatsapp','verificado','','2026-08-24 01:01:51.000661','2026-08-24 03:18:40.304105',21,'Lucia'),(22,'efectivo','verificado','','2026-08-24 01:02:53.540887','2026-08-24 03:18:39.902507',22,'Mariana'),(23,'whatsapp','verificado','','2026-08-24 01:04:55.187090','2026-08-24 03:18:39.431654',23,'Martina'),(24,'efectivo','verificado','','2026-08-24 01:19:51.871741','2026-08-24 03:18:39.140500',24,''),(25,'whatsapp','verificado','','2026-08-24 01:21:22.784727','2026-08-24 03:18:38.786793',25,'Renata'),(26,'qr','verificado','','2026-08-24 01:24:04.734733','2026-08-24 03:18:38.339472',26,'Sofía'),(27,'qr','verificado','','2026-08-24 01:35:03.046517','2026-08-24 03:18:37.935587',27,'Julia'),(28,'efectivo','verificado','','2026-08-24 01:39:22.524739','2026-08-24 03:18:37.354114',28,''),(29,'efectivo','verificado','','2026-08-24 01:43:06.900271','2026-08-24 03:18:36.920933',29,'Selena'),(30,'qr','verificado','','2026-08-24 01:45:11.395944','2026-08-24 03:18:36.582651',30,'Esmeralda'),(31,'whatsapp','verificado','','2026-08-24 01:47:00.066738','2026-08-24 03:18:36.109536',31,'Eudora'),(32,'efectivo','verificado','','2026-08-24 01:48:49.173623','2026-08-24 03:18:35.736779',32,'Natalia'),(33,'qr','verificado','','2026-08-24 01:51:12.761256','2026-08-24 03:18:35.409622',33,'Juana'),(34,'qr','verificado','','2026-08-24 01:53:04.635860','2026-08-24 03:18:34.951539',34,'Diego'),(35,'whatsapp','verificado','','2026-08-24 01:55:38.964000','2026-08-24 03:18:34.398284',35,'Emiliano'),(36,'efectivo','verificado','','2026-08-24 01:57:53.483952','2026-08-24 03:18:33.953809',36,''),(37,'qr','verificado','','2026-08-24 02:00:11.482550','2026-08-24 03:18:33.560426',37,''),(38,'qr','verificado','','2026-08-24 02:02:02.874608','2026-08-24 03:18:33.174967',38,'Kadita'),(39,'efectivo','verificado','','2026-08-24 02:04:15.521823','2026-08-24 03:18:32.776818',39,''),(40,'qr','verificado','','2026-08-24 02:08:44.283867','2026-08-24 03:18:32.430549',40,''),(41,'whatsapp','verificado','','2026-08-24 02:11:19.704299','2026-08-24 03:18:32.032303',41,'Wanwan'),(42,'qr','verificado','','2026-08-24 02:14:25.725911','2026-08-24 03:18:31.595768',42,''),(43,'efectivo','verificado','','2026-08-24 02:16:15.676826','2026-08-24 03:18:31.197548',43,''),(44,'efectivo','verificado','','2026-08-24 02:18:36.895700','2026-08-24 03:18:30.768858',44,'Carmen'),(45,'whatsapp','verificado','','2026-08-24 02:20:57.841287','2026-08-24 03:18:30.420434',45,'Ariana'),(46,'efectivo','verificado','','2026-08-24 02:23:07.467970','2026-08-24 03:18:30.000428',46,''),(47,'whatsapp','verificado','','2026-08-24 02:25:26.113690','2026-08-24 03:18:29.612201',47,''),(48,'qr','verificado','','2026-08-24 02:26:53.971287','2026-08-24 03:18:29.099275',48,''),(49,'whatsapp','verificado','','2026-08-24 02:29:08.004320','2026-08-24 03:18:28.695381',49,''),(50,'efectivo','verificado','','2026-08-24 02:32:02.346309','2026-08-24 03:18:28.215198',50,''),(51,'qr','verificado','','2026-08-24 02:33:29.866775','2026-08-24 03:18:27.855255',51,'Nicolás'),(52,'efectivo','verificado','','2026-08-24 02:34:57.206498','2026-08-24 03:18:27.452257',52,'Santiago'),(53,'efectivo','verificado','','2026-08-24 02:37:26.042637','2026-08-24 03:18:27.015122',53,''),(54,'efectivo','verificado','','2026-08-24 02:40:55.345269','2026-08-24 03:18:26.579726',54,''),(55,'whatsapp','verificado','','2026-08-24 02:43:23.412556','2026-08-24 03:35:18.110956',55,''),(56,'qr','verificado','','2026-08-24 02:45:26.070813','2026-08-24 03:18:26.386321',56,''),(57,'efectivo','verificado','','2026-08-24 02:46:53.616728','2026-08-24 03:18:26.005727',57,''),(58,'qr','verificado','','2026-08-24 02:59:57.130656','2026-08-24 03:18:25.751682',58,''),(59,'whatsapp','verificado','','2026-08-24 03:01:20.033089','2026-08-24 03:18:25.313653',59,''),(60,'efectivo','verificado','','2026-08-24 03:02:59.511953','2026-08-24 03:18:24.952088',60,'Alya'),(61,'efectivo','verificado','','2026-08-24 03:05:24.788310','2026-08-24 03:18:24.668077',61,''),(62,'qr','verificado','','2026-08-24 03:07:25.084740','2026-08-24 03:18:24.430419',62,'Paula'),(63,'whatsapp','verificado','','2026-08-24 03:08:55.206703','2026-08-24 03:18:24.140077',63,'');
/*!40000 ALTER TABLE `pedidos_pago` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pedidos_pedido`
--

DROP TABLE IF EXISTS `pedidos_pedido`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedidos_pedido` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `tipo_entrega` varchar(15) NOT NULL,
  `nota` varchar(300) NOT NULL,
  `estado` varchar(20) NOT NULL,
  `fecha_estimada_entrega` date DEFAULT NULL,
  `total` decimal(10,2) NOT NULL,
  `creado` datetime(6) NOT NULL,
  `actualizado` datetime(6) NOT NULL,
  `clienta_id` int NOT NULL,
  `direccion_id` bigint DEFAULT NULL,
  `notificacion_entrega_pendiente` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `pedidos_pedido_clienta_id_7f190585_fk_auth_user_id` (`clienta_id`),
  KEY `pedidos_pedido_direccion_id_4e76daf7_fk_clientas_` (`direccion_id`),
  CONSTRAINT `pedidos_pedido_clienta_id_7f190585_fk_auth_user_id` FOREIGN KEY (`clienta_id`) REFERENCES `auth_user` (`id`),
  CONSTRAINT `pedidos_pedido_direccion_id_4e76daf7_fk_clientas_` FOREIGN KEY (`direccion_id`) REFERENCES `clientas_direccionentrega` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=64 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedidos_pedido`
--

LOCK TABLES `pedidos_pedido` WRITE;
/*!40000 ALTER TABLE `pedidos_pedido` DISABLE KEYS */;
INSERT INTO `pedidos_pedido` VALUES (8,'recogida','Por favor lo más antes posibile','entregado','2026-08-04',36.00,'2026-08-02 16:08:50.591733','2026-08-02 17:43:54.939651',7,NULL,0),(9,'tienda','Por favor, me espera un máximo de 5 minutos.','en_verificacion',NULL,74.00,'2026-08-03 00:49:42.936210','2026-08-03 00:49:42.936238',10,NULL,0),(10,'tienda','Soy puntual','en_verificacion',NULL,20.00,'2026-08-03 00:53:37.859383','2026-08-03 01:26:19.908680',12,NULL,0),(11,'tienda','Gracias de antemano por las prendas','preparacion','2026-08-03',118.75,'2026-08-03 00:55:39.966759','2026-08-03 04:20:49.949993',11,NULL,1),(12,'tienda','','entregado','2026-08-03',24.00,'2026-08-03 05:15:17.525593','2026-08-03 05:30:39.950577',13,NULL,0),(13,'tienda','Estaré puntual','entregado','2026-08-29',35.00,'2026-08-24 00:48:28.250400','2026-08-24 00:48:28.250469',36,NULL,1),(14,'tienda','','entregado','2026-08-29',35.00,'2026-08-24 00:51:53.370703','2026-08-24 00:51:53.370771',35,NULL,1),(15,'recogida','Quiero que sea puntual por fa','entregado','2026-08-29',35.00,'2026-08-24 00:53:12.788748','2026-08-24 00:53:12.788815',24,NULL,1),(16,'tienda','','entregado','2026-08-29',35.00,'2026-08-24 00:54:02.490140','2026-08-24 00:54:02.490207',28,NULL,1),(17,'recogida','','entregado','2026-08-29',25.00,'2026-08-24 00:56:35.992713','2026-08-24 00:56:35.992774',30,NULL,1),(18,'recogida','','entregado','2026-08-29',25.00,'2026-08-24 00:57:50.442583','2026-08-24 00:57:50.442652',29,NULL,1),(19,'recogida','','entregado','2026-08-29',25.00,'2026-08-24 00:59:04.959332','2026-08-24 00:59:04.959485',32,NULL,1),(20,'recogida','Mande horario por favor','entregado','2026-08-29',25.00,'2026-08-24 01:00:35.352097','2026-08-24 01:00:35.352254',26,NULL,1),(21,'recogida','','entregado','2026-08-29',25.00,'2026-08-24 01:01:50.907972','2026-08-24 01:01:50.908040',33,NULL,1),(22,'tienda','','entregado','2026-08-29',25.00,'2026-08-24 01:02:53.500295','2026-08-24 01:02:53.500440',38,NULL,1),(23,'recogida','','entregado','2026-08-29',10.00,'2026-08-24 01:04:55.099332','2026-08-24 01:04:55.099445',34,NULL,1),(24,'recogida','','entregado','2026-08-29',10.00,'2026-08-24 01:19:51.785030','2026-08-24 01:19:51.785231',31,NULL,1),(25,'tienda','Por favor llegaré tarde','entregado','2026-08-29',10.00,'2026-08-24 01:21:22.689087','2026-08-24 01:21:22.689230',27,NULL,1),(26,'tienda','Llegaré en media hora','entregado','2026-08-29',10.00,'2026-08-24 01:24:04.666300','2026-08-24 01:24:04.666595',25,NULL,1),(27,'recogida','Me encanta','entregado','2026-08-29',10.00,'2026-08-24 01:35:02.884976','2026-08-24 01:35:02.885138',41,NULL,1),(28,'recogida','','entregado','2026-08-29',10.00,'2026-08-24 01:39:22.404738','2026-08-24 01:39:22.404927',43,NULL,1),(29,'recogida','','entregado','2026-08-29',10.00,'2026-08-24 01:43:06.846594','2026-08-24 01:43:06.846796',44,NULL,1),(30,'recogida','Ojalá no me estafes','entregado','2026-08-29',10.00,'2026-08-24 01:45:11.258332','2026-08-24 01:45:11.258927',45,NULL,1),(31,'tienda','Llegaré puntual','entregado','2026-08-29',10.00,'2026-08-24 01:46:59.993040','2026-08-24 01:46:59.993133',46,NULL,1),(32,'recogida','...','entregado','2026-08-29',10.00,'2026-08-24 01:48:49.107742','2026-08-24 01:48:49.107925',47,NULL,1),(33,'tienda','Estaré de rojo','entregado','2026-08-29',15.00,'2026-08-24 01:51:12.677693','2026-08-24 01:51:12.677855',48,NULL,1),(34,'tienda','Vestiré de blanco','entregado','2026-08-29',20.00,'2026-08-24 01:53:04.567630','2026-08-24 01:53:04.567876',17,NULL,1),(35,'recogida','Vestiré de verde','entregado','2026-08-29',10.00,'2026-08-24 01:55:38.880842','2026-08-24 01:55:38.881030',21,NULL,1),(36,'recogida','','entregado','2026-08-29',25.00,'2026-08-24 01:57:53.389683','2026-08-24 01:57:53.389807',49,NULL,1),(37,'recogida','','entregado','2026-08-29',25.00,'2026-08-24 02:00:11.418892','2026-08-24 02:00:11.419115',50,NULL,1),(38,'recogida','De amarillo iré','entregado','2026-08-29',25.00,'2026-08-24 02:02:02.819545','2026-08-24 02:02:02.819688',51,NULL,1),(39,'recogida','Iré de rosa','entregado','2026-08-29',20.00,'2026-08-24 02:04:15.418784','2026-08-24 02:04:15.418875',52,NULL,1),(40,'recogida','','entregado','2026-08-29',20.00,'2026-08-24 02:08:44.158579','2026-08-24 02:08:44.158730',53,NULL,1),(41,'recogida','Sin comentarios','entregado','2026-08-29',20.00,'2026-08-24 02:11:19.644789','2026-08-24 02:11:19.645026',54,NULL,1),(42,'recogida','','entregado','2026-08-29',10.00,'2026-08-24 02:14:25.665624','2026-08-24 02:14:25.665777',55,NULL,1),(43,'recogida','','entregado','2026-08-29',10.00,'2026-08-24 02:16:15.600593','2026-08-24 02:16:15.600788',56,NULL,1),(44,'recogida','Iré de verde','entregado','2026-08-29',10.00,'2026-08-24 02:18:36.819192','2026-08-24 02:18:36.819417',57,NULL,1),(45,'recogida','','entregado','2026-08-29',10.00,'2026-08-24 02:20:57.768863','2026-08-24 02:20:57.769001',58,NULL,1),(46,'recogida','','entregado','2026-08-29',10.00,'2026-08-24 02:23:07.423921','2026-08-24 02:23:07.424011',59,NULL,1),(47,'recogida','Soy Sarai','entregado','2026-08-29',25.00,'2026-08-24 02:25:26.046443','2026-08-24 02:25:26.046622',60,NULL,1),(48,'recogida','','entregado','2026-08-29',25.00,'2026-08-24 02:26:53.904242','2026-08-24 02:26:53.904431',61,NULL,1),(49,'recogida','','entregado','2026-08-29',35.00,'2026-08-24 02:29:07.938728','2026-08-24 02:29:07.938818',62,NULL,1),(50,'recogida','','entregado','2026-08-29',20.00,'2026-08-24 02:32:02.245115','2026-08-24 02:32:02.245341',16,NULL,1),(51,'recogida','','entregado','2026-08-29',20.00,'2026-08-24 02:33:29.813021','2026-08-24 02:33:29.813162',20,NULL,1),(52,'tienda','Iré tarde','entregado','2026-08-29',20.00,'2026-08-24 02:34:57.141904','2026-08-24 02:34:57.142837',22,NULL,1),(53,'tienda','','entregado','2026-08-29',15.00,'2026-08-24 02:37:25.988123','2026-08-24 02:37:25.988262',63,NULL,1),(54,'recogida','Calderón','entregado','2026-08-29',15.00,'2026-08-24 02:40:55.258647','2026-08-24 02:40:55.258832',64,NULL,1),(55,'recogida','','entregado','2026-08-29',10.00,'2026-08-24 02:43:23.225620','2026-08-24 03:35:18.106451',65,NULL,1),(56,'recogida','Llegaré tarde','entregado','2026-08-29',10.00,'2026-08-24 02:45:25.908451','2026-08-24 03:14:27.991553',66,NULL,1),(57,'tienda','','entregado','2026-08-29',10.00,'2026-08-24 02:46:53.551889','2026-08-24 03:14:16.743769',67,NULL,1),(58,'recogida','','entregado','2026-08-29',15.00,'2026-08-24 02:59:57.065034','2026-08-24 03:14:04.979777',68,NULL,1),(59,'tienda','','entregado','2026-08-29',15.00,'2026-08-24 03:01:19.969671','2026-08-24 03:13:54.838631',69,NULL,1),(60,'tienda','Voy de verde','entregado','2026-08-29',15.00,'2026-08-24 03:02:59.461600','2026-08-24 03:13:44.232136',70,NULL,1),(61,'tienda','','entregado','2026-08-29',35.00,'2026-08-24 03:05:24.713008','2026-08-24 03:12:46.074052',71,NULL,1),(62,'recogida','','entregado','2026-08-29',35.00,'2026-08-24 03:07:25.041180','2026-08-24 03:12:29.132890',18,NULL,1),(63,'tienda','','entregado','2026-08-29',35.00,'2026-08-24 03:08:55.142137','2026-08-24 03:12:17.168666',72,NULL,1);
/*!40000 ALTER TABLE `pedidos_pedido` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-08-23 23:37:40
