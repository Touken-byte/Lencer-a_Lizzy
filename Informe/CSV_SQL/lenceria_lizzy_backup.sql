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
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user`
--

LOCK TABLES `auth_user` WRITE;
/*!40000 ALTER TABLE `auth_user` DISABLE KEYS */;
INSERT INTO `auth_user` VALUES (6,'pbkdf2_sha256$1200000$5P0CRsapTlizlbxuBI4Aeu$OYNHYrKsyQ3/Sd2RwTyy/YqxOw/nYfF0SBOp8vGupK0=','2026-08-03 05:30:27.734314',1,'touken','Lizzy Leyla','Baron Barrero','',1,1,'2026-08-02 01:30:51.000000'),(7,'pbkdf2_sha256$1200000$F0Fq7FWayCCXU67ecImUPe$4upfKEt5aMCMEFj5Et3BgRVAqfELZYAkMk4eGK6mT/A=','2026-08-03 02:59:00.262933',0,'touken_1','','','touken_1@gmail.com',0,1,'2026-08-02 14:06:21.968541'),(10,'pbkdf2_sha256$1200000$4hG1U0uJImpiHqY9Bhw7j7$7UcrrXiy4wTxXnax80+WaUm0VVrTHI4pUXs8qeLv+6I=','2026-08-03 00:41:34.937858',0,'touken_2','','','touken_2@gmail.com',0,1,'2026-08-03 00:41:33.292810'),(11,'pbkdf2_sha256$1200000$CXtLbRNwa9nHr6QLAfuqqP$qNpBa1YZ+96AaAHR781+buHq0k1jlmfieRQSDg2RY8w=','2026-08-03 01:09:07.130364',0,'touken_3','','','touken_3@gmail.com',0,1,'2026-08-03 00:50:56.508047'),(12,'pbkdf2_sha256$1200000$0PLiH8DUFfIn1hSrECXur0$il8dgBE6e+bpDDweoVc6J0Opsa2O9wsXdKEn44jPDgc=','2026-08-03 00:59:01.613485',0,'touken_4','','','touken_4@gmail.com',0,1,'2026-08-03 00:52:35.988464'),(13,'pbkdf2_sha256$1200000$ax5ydo51SmzAn5QxM62Msl$oH1KPotZv3cOw1RAiDsM+TJ7/h0013zwFzmL+ES2lOw=','2026-08-03 05:31:00.824274',0,'usuario_prueba_mujer','','','usuario_prueba_mujer@gmail.com',0,1,'2026-08-03 04:39:04.422050'),(14,'pbkdf2_sha256$1200000$FAIWufKlQawvj6AliviSCL$ZQw7i2QQ6qHLaDwPlySDV3mLScYDl17QRT0M7E1CAwA=','2026-08-03 04:42:02.491971',0,'usuario_prueba_hombre','','','usuario_prueba_hombre@gmail.com',0,1,'2026-08-03 04:41:59.988090'),(15,'pbkdf2_sha256$1200000$fhlCPUKuOnaCnp4nylbRsB$F02Ut9EFse/vgp6Tvd6QSSxnBPhtomLXXo2l2iQ2Eec=','2026-08-03 04:45:34.228337',0,'usuario_prueba','','','usuario_prueba@gmail.com',0,1,'2026-08-03 04:45:32.084204');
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
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `catalogo_imagenproducto`
--

LOCK TABLES `catalogo_imagenproducto` WRITE;
/*!40000 ALTER TABLE `catalogo_imagenproducto` DISABLE KEYS */;
INSERT INTO `catalogo_imagenproducto` VALUES (12,'productos/2026/08/bikini.jpg',0,11,1),(13,'productos/2026/08/bikini2.jpg',0,12,1),(14,'productos/2026/08/tanga1.jpg',0,13,1),(16,'productos/2026/08/tanga2.jpg',0,14,1),(17,'productos/2026/08/hilodental1.jpg',0,15,1),(18,'productos/2026/08/hilodental2.jpg',0,16,1),(19,'productos/2026/08/culotte1.jpg',0,17,1),(20,'productos/2026/08/culotte2.jpg',0,18,1),(21,'productos/2026/08/boyshort1.jpg',0,19,1),(22,'productos/2026/08/boyshort2.jpg',0,19,0),(23,'productos/2026/08/boxerajustado1.jpg',0,20,1),(24,'productos/2026/08/boxerajustado2.jpg',0,21,1),(25,'productos/2026/08/boxersuelto2.jpg',0,22,1),(26,'productos/2026/08/boxersuelto2_IesMfl0.jpg',0,23,1),(27,'productos/2026/08/Slip1.jpg',0,24,1),(28,'productos/2026/08/Slip2_uXQdF90.jpg',0,25,1),(29,'productos/2026/08/Brief1.jpg',0,26,1),(30,'productos/2026/08/Brief2.jpg',0,26,0),(31,'productos/2026/08/bikini_woAxP35.jpg',0,27,1);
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
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `catalogo_producto`
--

LOCK TABLES `catalogo_producto` WRITE;
/*!40000 ALTER TABLE `catalogo_producto` DISABLE KEYS */;
INSERT INTO `catalogo_producto` VALUES (11,'Bikini','Bikini de marca europea, muy clásico para cualquier día soleado.',40.00,1,1,10,'2026-08-02 12:56:07.647880','2026-08-02 15:21:17.795553',1,3,'verano'),(12,'Bikini','El bikini perfecto para acompañarte con comodidad y estilo todos los días.',45.00,1,0,0,'2026-08-02 13:01:27.022088','2026-08-02 15:28:08.138866',1,3,'verano'),(13,'Tanga','Diseñada para ofrecer un ajuste discreto y una sensación de libertad incomparable.',20.00,1,1,5,'2026-08-02 13:11:09.208001','2026-08-03 03:34:02.837158',1,2,'todo_el_anio'),(14,'Tanga','Siéntete segura con un diseño moderno y delicado.',24.00,1,0,0,'2026-08-02 13:13:29.996015','2026-08-02 15:31:57.305676',1,2,'todo_el_anio'),(15,'Hilo Dental','Ideal para lucir tus prendas favoritas sin marcas visibles.',15.00,1,1,2,'2026-08-02 13:18:36.115539','2026-08-02 15:33:20.027230',1,2,'todo_el_anio'),(16,'Hilo Dental','Comodidad y estilo en una prenda casi imperceptible.',10.00,1,0,0,'2026-08-02 13:19:56.149626','2026-08-02 15:34:13.899123',1,2,'todo_el_anio'),(17,'Culotte','Cobertura completa sin renunciar al estilo.',20.00,1,1,10,'2026-08-02 13:21:09.767876','2026-08-02 15:35:26.618360',1,2,'todo_el_anio'),(18,'Culotte','Ideal para disfrutar de una sensación de comodidad durante todo el día.',20.00,1,0,0,'2026-08-02 13:22:37.436990','2026-08-03 05:01:15.239079',1,2,'todo_el_anio'),(19,'Boyshort','Inspirado en el confort deportivo con un toque femenino.',30.00,1,1,5,'2026-08-02 13:25:14.661133','2026-08-02 15:37:46.532551',1,2,'todo_el_anio'),(20,'Bóxer ajustado (Boxer Brief)','Diseñado para ofrecer soporte y comodidad en todo momento.',15.00,1,1,5,'2026-08-02 13:27:26.042646','2026-08-02 15:39:11.105390',2,5,'todo_el_anio'),(21,'Bóxer ajustado (Boxer Brief)','Ajuste firme que acompaña cada uno de tus movimientos.',20.00,1,0,0,'2026-08-02 13:29:55.911317','2026-08-02 15:40:25.407287',2,5,'todo_el_anio'),(22,'Bóxer suelto','Frescura y comodidad para quienes prefieren un ajuste relajado.',20.00,1,1,2,'2026-08-02 13:32:34.051265','2026-08-02 15:41:05.889356',2,5,'todo_el_anio'),(23,'Bóxer suelto','El compañero perfecto para descansar o usar a diario.',20.00,1,0,0,'2026-08-02 13:35:03.024891','2026-08-02 15:41:49.084961',2,5,'todo_el_anio'),(24,'Slip','Un clásico que nunca pasa de moda por su excelente ajuste.',25.00,1,1,5,'2026-08-02 13:53:41.160930','2026-08-02 15:42:29.972338',2,5,'todo_el_anio'),(25,'Slip','Soporte y confort en un diseño práctico y funcional.',25.00,1,0,0,'2026-08-02 13:55:13.640831','2026-08-02 15:43:36.236915',2,5,'todo_el_anio'),(26,'Brief','La elección ideal para quienes buscan soporte y libertad de movimiento.',26.00,1,0,0,'2026-08-02 13:59:11.539814','2026-08-02 15:45:35.834787',2,5,'todo_el_anio'),(27,'Bikini','Bikini Prueba',20.00,1,0,0,'2026-08-03 04:50:29.682136','2026-08-03 04:50:29.682165',1,3,'verano');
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
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `catalogo_subcategoria`
--

LOCK TABLES `catalogo_subcategoria` WRITE;
/*!40000 ALTER TABLE `catalogo_subcategoria` DISABLE KEYS */;
INSERT INTO `catalogo_subcategoria` VALUES (1,'Arriba',1,'brassiere'),(2,'Abajo',1,'letra'),(3,'Conjuntos',1,'letra'),(5,'Boxer',2,'letra'),(17,'Guantes',9,'letra'),(18,'Calza térmica',9,'letra');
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
) ENGINE=InnoDB AUTO_INCREMENT=102 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `catalogo_varianteproducto`
--

LOCK TABLES `catalogo_varianteproducto` WRITE;
/*!40000 ALTER TABLE `catalogo_varianteproducto` DISABLE KEYS */;
INSERT INTO `catalogo_varianteproducto` VALUES (1,'M','rosado',10,11),(2,'M','gris',10,11),(3,'S','rosado',10,11),(4,'S','verde',9,11),(5,'XS','rosa',10,12),(6,'XS','rojo',10,12),(7,'XS','negro',10,13),(8,'XS','blanco',10,13),(9,'M','negro',10,13),(10,'XS','negro',10,14),(11,'XS','rosa',10,14),(12,'S','blanco',9,14),(13,'S','blanco',10,15),(14,'S','amarillo',10,15),(15,'XL','rosa',10,16),(16,'XL','blanco',10,16),(17,'XS','negro',10,17),(18,'XS','amarillo',10,17),(19,'M','verde',10,17),(20,'XL','rosa',0,18),(21,'XL','amarillo',0,18),(22,'UNICA','rosa',1,18),(23,'XS','negro',10,19),(24,'XS','azul',10,19),(25,'S','rosa',10,19),(26,'M','amarillo',10,19),(27,'M','celeste',10,19),(28,'XS','negro',10,20),(29,'XS','verde',10,20),(30,'XS','blanco',10,20),(31,'M','negro',10,21),(32,'M','blanco',10,21),(33,'L','gris',10,21),(34,'XL','negro',10,21),(35,'XL','verde',10,22),(36,'XXL','negro',10,22),(37,'XXL','azul',10,22),(38,'XS','negro',10,23),(39,'XS','rojo',10,23),(40,'S','negro',10,23),(41,'M','negro',10,23),(42,'XS','blanco',10,24),(43,'S','rojo',10,24),(44,'M','negro',10,24),(45,'L','negro',5,24),(46,'M','blanco',10,25),(47,'M','gris',10,25),(48,'XL','blanco',10,25),(49,'XL','gris',10,25),(50,'XS','blanco',10,26),(51,'XS','negro',10,26),(52,'S','rojo',10,26),(53,'S','negro',10,26),(54,'XS','verde',10,26),(55,'M','blanco',10,26),(56,'L','verde',10,11),(57,'L','amarillo',10,11),(58,'S','rosa',10,12),(59,'S','verde',10,12),(60,'M','azul',10,12),(61,'M','rosa',10,12),(62,'M','verde',10,12),(63,'M','rosa',10,13),(64,'S','rojo',10,14),(65,'M','negro',10,14),(66,'M','blanco',10,14),(67,'L','rojo',10,14),(68,'L','azul',10,14),(69,'XL','blanco',10,14),(70,'L','rojo',10,15),(71,'L','verde',10,15),(72,'XL','blanco',10,15),(73,'XL','negro',10,15),(74,'XXL','negro',10,15),(75,'XXL','rojo',10,15),(76,'XXL','negro',8,16),(77,'XXL','verde',10,16),(78,'M','rojo',10,17),(79,'L','amarillo',10,17),(80,'L','blanco',10,17),(81,'XXL','blanco',7,17),(82,'XXL','rojo',10,17),(83,'L','negro',10,19),(84,'XL','blanco',10,19),(85,'XL','rosa',10,19),(86,'XXL','verde',10,19),(87,'S','rojo',10,20),(88,'S','blanco',10,20),(89,'M','gris',10,20),(90,'M','azul',10,20),(91,'XL','rojo',10,21),(92,'XXL','blanco',9,21),(93,'XXL','amarillo',10,22),(94,'XXL','negro',10,25),(95,'M','celeste',10,26),(96,'L','rojo',10,26),(97,'L','gris',10,26),(98,'XL','amarillo',10,26),(99,'XXL','celeste',10,26),(100,'XXL','azul',10,26),(101,'XS','negro',2,27);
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
) ENGINE=InnoDB AUTO_INCREMENT=54 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chat_mensaje`
--

LOCK TABLES `chat_mensaje` WRITE;
/*!40000 ALTER TABLE `chat_mensaje` DISABLE KEYS */;
INSERT INTO `chat_mensaje` VALUES (17,'vendedora','Tu pedido #8 (Bikini) cambió de estado: Confirmado.','',1,1,'2026-08-02 16:13:30.096550',7,NULL),(18,'clienta','Hola, ¿cuándo entregan?','',0,1,'2026-08-02 16:25:46.196648',7,''),(19,'vendedora','Hola, ya te agendaremos por favor','',0,1,'2026-08-02 17:18:08.154994',7,''),(20,'vendedora','','',0,1,'2026-08-02 17:22:06.152574',7,'chat/videos/2026/08/video_prueba.mp4'),(21,'vendedora','','',0,1,'2026-08-02 17:22:54.168598',7,''),(22,'vendedora','No te olvides depositar','',0,1,'2026-08-02 17:23:10.465883',7,''),(23,'vendedora','Tu pedido #8 (Bikini) cambió de estado: En verificación de pago.','',1,1,'2026-08-02 17:40:50.786376',7,''),(24,'vendedora','Tu pedido #8 (Bikini) cambió de estado: Confirmado.','',1,1,'2026-08-02 17:41:24.235128',7,''),(25,'vendedora','Tu pedido #8 (Bikini) cambió de estado: Entregado.','',1,1,'2026-08-02 17:43:54.991207',7,''),(26,'clienta','Hola, tengo una consulta sobre mi pedido #8:','',0,1,'2026-08-02 18:11:06.686238',7,''),(27,'clienta','Holaaa, ¿para cuándo las entregas?','',0,1,'2026-08-03 00:58:16.991256',12,''),(28,'clienta','','',0,1,'2026-08-03 00:58:37.666683',12,''),(29,'vendedora','Tu pedido #11 (Slip) cambió de estado: Confirmado.','',1,0,'2026-08-03 01:17:01.350648',11,''),(30,'vendedora','Tu pedido #11 (Slip) cambió de estado: Entregado.','',1,0,'2026-08-03 02:03:01.236129',11,''),(31,'vendedora','Tu pedido #11 (Slip) cambió de estado: Confirmado.','',1,0,'2026-08-03 02:03:17.980552',11,''),(32,'vendedora','Tu pedido #11 (Slip) cambió de estado: Entregado.','',1,0,'2026-08-03 02:07:02.920757',11,''),(33,'vendedora','Tu pedido #11 (Slip) cambió de estado: Confirmado.','',1,0,'2026-08-03 02:07:13.917044',11,''),(34,'vendedora','Tu pedido #11 (Slip) cambió de estado: Entregado.','',1,0,'2026-08-03 02:09:49.889761',11,''),(35,'vendedora','Tu pedido #11 (Slip) cambió de estado: En preparación.','',1,0,'2026-08-03 03:54:15.006524',11,''),(36,'vendedora','Tu pedido #11 (Slip) cambió de estado: Entregado.','',1,0,'2026-08-03 03:56:31.657906',11,''),(37,'vendedora','Tu pedido #11 (Slip) cambió de estado: En preparación.','',1,0,'2026-08-03 03:56:38.137920',11,''),(38,'vendedora','Descuento Lunes solo por hoy','',1,0,'2026-08-03 04:29:46.362053',7,''),(39,'vendedora','Descuento Lunes solo por hoy','',1,0,'2026-08-03 04:29:46.362081',10,''),(40,'vendedora','Descuento Lunes solo por hoy','',1,0,'2026-08-03 04:29:46.362094',11,''),(41,'vendedora','Descuento Lunes solo por hoy','',1,0,'2026-08-03 04:29:46.362104',12,''),(42,'vendedora','Descuento en mujeres y varones','',1,0,'2026-08-03 04:30:54.894421',7,''),(43,'vendedora','Descuento en mujeres y varones','',1,0,'2026-08-03 04:30:54.894469',10,''),(44,'vendedora','Descuento en mujeres y varones','',1,0,'2026-08-03 04:30:54.894483',11,''),(45,'vendedora','Descuento en mujeres y varones','',1,0,'2026-08-03 04:30:54.894493',12,''),(46,'vendedora','Tu pedido #12 (Tanga) cambió de estado: Confirmado.','',1,1,'2026-08-03 05:19:49.406256',13,''),(47,'vendedora','Tu pedido #12 (Tanga) cambió de estado: En preparación.','',1,1,'2026-08-03 05:20:58.927334',13,''),(48,'vendedora','Tu pedido #12 (Tanga) cambió de estado: Confirmado.','',1,1,'2026-08-03 05:24:14.681850',13,''),(49,'vendedora','Tu pedido #12 (Tanga) cambió de estado: Entregado.','',1,1,'2026-08-03 05:30:39.955555',13,''),(50,'clienta','Holaa','',0,0,'2026-08-03 05:40:10.886561',13,''),(51,'clienta','','',0,0,'2026-08-03 05:40:42.384247',13,''),(52,'clienta','','',0,0,'2026-08-03 05:40:48.804831',13,''),(53,'clienta','','',0,0,'2026-08-03 05:41:00.794236',13,'');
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
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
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
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clientas_perfilcliente`
--

LOCK TABLES `clientas_perfilcliente` WRITE;
/*!40000 ALTER TABLE `clientas_perfilcliente` DISABLE KEYS */;
INSERT INTO `clientas_perfilcliente` VALUES (6,'','','','2026-08-02 14:02:15.314100','2026-08-02 14:02:15.314138',6,''),(7,'64340524','70A','S','2026-08-02 14:06:23.439982','2026-08-02 14:06:23.440014',7,'mujer'),(10,'64340524','85C','XXL','2026-08-03 00:41:34.681963','2026-08-03 00:41:34.681994',10,'mujer'),(11,'64340524','','M','2026-08-03 00:50:57.904149','2026-08-03 00:50:57.904178',11,'hombre'),(12,'64340524','','XXL','2026-08-03 00:52:37.342161','2026-08-03 00:52:37.342192',12,'hombre'),(13,'64340524','80C','L','2026-08-03 04:39:06.375886','2026-08-03 04:39:06.375918',13,'mujer'),(14,'64340524','','XL','2026-08-03 04:42:01.831479','2026-08-03 04:42:01.831539',14,'hombre'),(15,'64340524','','M','2026-08-03 04:45:33.782303','2026-08-03 04:45:33.782332',15,'otro');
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
) ENGINE=InnoDB AUTO_INCREMENT=165 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_admin_log`
--

LOCK TABLES `django_admin_log` WRITE;
/*!40000 ALTER TABLE `django_admin_log` DISABLE KEYS */;
INSERT INTO `django_admin_log` VALUES (88,'2026-08-02 12:56:07.954436','11','Bikini',1,'[{\"added\": {}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XS - rosado, rojo, negro (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"S - gris, amarillo, rosa (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"M - rosado (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"L - verde (10 unid.)\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de Bikini\"}}]',10,6),(89,'2026-08-02 13:01:27.207326','12','Bikini',1,'[{\"added\": {}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XS - arena, rosa, verde (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"M - negro, azul, rosa (10 unid.)\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de Bikini\"}}]',10,6),(90,'2026-08-02 13:11:09.216373','13','Tanga',1,'[{\"added\": {}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XS - rosado, rojo, negro (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"S - gris, amarillo, rosa (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"M - rosado (10 unid.)\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de Tanga\"}}]',10,6),(91,'2026-08-02 13:13:30.002904','14','Tanga',1,'[{\"added\": {}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XS - negro, lila, celeste, rosa (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"S - rosa, naranja, amarillo (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"M - verde, rosa (10 unid.)\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de Tanga\"}}]',10,6),(92,'2026-08-02 13:14:45.571598','14','Tanga',2,'[{\"deleted\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de Tanga\"}}]',10,6),(93,'2026-08-02 13:15:05.015563','14','Tanga',2,'[{\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de Tanga\"}}]',10,6),(94,'2026-08-02 13:15:28.149995','14','Tanga',2,'[{\"changed\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de Tanga\", \"fields\": [\"Imagen\"]}}]',10,6),(95,'2026-08-02 13:15:38.911540','14','Tanga',2,'[]',10,6),(96,'2026-08-02 13:18:36.121183','15','Hilo Dental',1,'[{\"added\": {}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"S - blanco, negro, rosa (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"M - amarillo, piel, rosa (10 unid.)\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de Hilo Dental\"}}]',10,6),(97,'2026-08-02 13:19:56.155384','16','Hilo Dental',1,'[{\"added\": {}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XL - rosado, rojo, negro (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XXL - gris, amarillo, rosa (10 unid.)\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de Hilo Dental\"}}]',10,6),(98,'2026-08-02 13:21:09.780532','17','Culotte',1,'[{\"added\": {}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XS - negro, lila, celeste, rosa (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"S - amarillo, piel, rosa (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"M - verde, azul, morado (10 unid.)\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de Culotte\"}}]',10,6),(99,'2026-08-02 13:22:37.443365','18','Culotte',1,'[{\"added\": {}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XL - rosado, rojo, negro (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XXL - amarillo, piel, rosa (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"UNICA - rosado (1 unid.)\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de Culotte\"}}]',10,6),(100,'2026-08-02 13:25:14.670646','19','Boyshort',1,'[{\"added\": {}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XS - negro, lila, celeste, rosa (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"S - negro, azul, rosa (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"M - blanco, negro, rosa (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"L - amarillo, verde, rosa (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XL - azul, negro, amarillo, celeste (10 unid.)\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de Boyshort\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de Boyshort\"}}]',10,6),(101,'2026-08-02 13:27:26.051480','20','Bóxer ajustado (Boxer Brief)',1,'[{\"added\": {}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XS - negro, blanco, azul (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"S - rojo, gris, azul (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"M - negro, blanco, rojo (10 unid.)\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de B\\u00f3xer ajustado (Boxer Brief)\"}}]',10,6),(102,'2026-08-02 13:29:55.920308','21','Bóxer ajustado (Boxer Brief)',1,'[{\"added\": {}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"M - negro, blanco, azul (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"L - blanco (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XL - negro, blanco, gris (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XXL - negro, rojo, blanco (10 unid.)\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de B\\u00f3xer ajustado (Boxer Brief)\"}}]',10,6),(103,'2026-08-02 13:32:34.057326','22','Bóxer suelto',1,'[{\"added\": {}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XL - blanco, rojo, negro (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XXL - verde, blanco, negro (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"UNICA - blanco, gris (10 unid.)\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de B\\u00f3xer suelto\"}}]',10,6),(104,'2026-08-02 13:33:36.970474','22','Bóxer suelto',2,'[{\"changed\": {\"fields\": [\"En oferta\", \"Porcentaje descuento\"]}}]',10,6),(105,'2026-08-02 13:35:03.032031','23','Bóxer suelto',1,'[{\"added\": {}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XS - negro, blanco, azul (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"S - rojo, gris, azul (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"M - negro, blanco, rojo (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"L - negro, rojo, blanco (10 unid.)\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de B\\u00f3xer suelto\"}}]',10,6),(106,'2026-08-02 13:53:41.169767','24','Slip',1,'[{\"added\": {}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XS - blanco, rojo, negro (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"S - rojo, gris, azul (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"M - negro, blanco, gris (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"L - negro, rojo, blanco (10 unid.)\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de Slip\"}}]',10,6),(107,'2026-08-02 13:55:13.674595','25','Slip',1,'[{\"added\": {}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"M - blanco, gris, negro (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"L - gris, verde, negro (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XL - blanco, gris, negro (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XXL - gris, negro (10 unid.)\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de Slip\"}}]',10,6),(108,'2026-08-02 13:59:11.548354','26','Brief',1,'[{\"added\": {}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XS - blanco, rojo, negro (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"S - negro, azul, verde (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"M - negro, blanco, rojo (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"L - negro, rojo, blanco (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XL - negro, blanco (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XXL - negro, rojo (10 unid.)\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de Brief\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de Brief\"}}]',10,6),(109,'2026-08-02 14:00:49.626124','6','touken',2,'[{\"changed\": {\"fields\": [\"First name\", \"Last name\"]}}]',4,6),(110,'2026-08-02 14:51:12.640975','6','Invierno',3,'',7,6),(111,'2026-08-02 14:51:12.641073','7','Verano',3,'',7,6),(112,'2026-08-02 14:52:09.283847','9','Otros',1,'[{\"added\": {}}, {\"added\": {\"name\": \"Subcategor\\u00eda\", \"object\": \"Otros - Guantes\"}}, {\"added\": {\"name\": \"Subcategor\\u00eda\", \"object\": \"Otros - Calza t\\u00e9rmica\"}}]',7,6),(113,'2026-08-02 14:52:21.035044','9','Otros',2,'[{\"changed\": {\"fields\": [\"Orden\"]}}]',7,6),(114,'2026-08-02 14:52:46.453033','15','Mujer - Botas',3,'',11,6),(115,'2026-08-02 15:20:38.387869','11','Bikini',2,'[{\"changed\": {\"fields\": [\"Temporada\"]}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"L - verde (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"L - amarillo (10 unid.)\"}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"S - verde (10 unid.)\", \"fields\": [\"Talla\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"S - rosado (10 unid.)\", \"fields\": [\"Talla\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"M - gris (10 unid.)\", \"fields\": [\"Talla\", \"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"M - rosado (10 unid.)\", \"fields\": [\"Talla\", \"Color\"]}}]',10,6),(116,'2026-08-02 15:21:17.805132','11','Bikini',2,'[]',10,6),(117,'2026-08-02 15:28:08.209485','12','Bikini',2,'[{\"changed\": {\"fields\": [\"Temporada\"]}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"S - rosa (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"S - verde (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"M - azul (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"M - rosa (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"M - verde (10 unid.)\"}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XS - rosa (10 unid.)\", \"fields\": [\"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XS - rojo (10 unid.)\", \"fields\": [\"Talla\", \"Color\"]}}]',10,6),(118,'2026-08-02 15:29:01.306995','13','Tanga',2,'[{\"added\": {\"name\": \"Variante de producto\", \"object\": \"M - rosa (10 unid.)\"}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XS - negro (10 unid.)\", \"fields\": [\"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XS - blanco (10 unid.)\", \"fields\": [\"Talla\", \"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"M - negro (10 unid.)\", \"fields\": [\"Color\"]}}]',10,6),(119,'2026-08-02 15:31:57.458630','14','Tanga',2,'[{\"added\": {\"name\": \"Variante de producto\", \"object\": \"S - rojo (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"M - negro (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"M - blanco (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"L - rojo (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"L - azul (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XL - blanco (10 unid.)\"}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XS - negro (10 unid.)\", \"fields\": [\"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XS - rosa (10 unid.)\", \"fields\": [\"Talla\", \"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"S - blanco (10 unid.)\", \"fields\": [\"Talla\", \"Color\"]}}]',10,6),(120,'2026-08-02 15:33:20.247187','15','Hilo Dental',2,'[{\"added\": {\"name\": \"Variante de producto\", \"object\": \"L - rojo (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"L - verde (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XL - blanco (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XL - negro (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XXL - negro (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XXL - rojo (10 unid.)\"}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"S - blanco (10 unid.)\", \"fields\": [\"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"S - amarillo (10 unid.)\", \"fields\": [\"Talla\", \"Color\"]}}]',10,6),(121,'2026-08-02 15:34:14.004256','16','Hilo Dental',2,'[{\"added\": {\"name\": \"Variante de producto\", \"object\": \"XXL - negro (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XXL - verde (10 unid.)\"}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XL - rosa (10 unid.)\", \"fields\": [\"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XL - blanco (10 unid.)\", \"fields\": [\"Talla\", \"Color\"]}}]',10,6),(122,'2026-08-02 15:35:26.664224','17','Culotte',2,'[{\"added\": {\"name\": \"Variante de producto\", \"object\": \"M - rojo (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"L - amarillo (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"L - blanco (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XXL - blanco (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XXL - rojo (10 unid.)\"}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XS - negro (10 unid.)\", \"fields\": [\"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XS - amarillo (10 unid.)\", \"fields\": [\"Talla\", \"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"M - verde (10 unid.)\", \"fields\": [\"Color\"]}}]',10,6),(123,'2026-08-02 15:36:26.690328','18','Culotte',2,'[{\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XL - rosa (10 unid.)\", \"fields\": [\"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XL - amarillo (10 unid.)\", \"fields\": [\"Talla\", \"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"UNICA - rosa (1 unid.)\", \"fields\": [\"Color\"]}}]',10,6),(124,'2026-08-02 15:37:46.692744','19','Boyshort',2,'[{\"added\": {\"name\": \"Variante de producto\", \"object\": \"L - negro (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XL - blanco (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XL - rosa (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XXL - verde (10 unid.)\"}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XS - negro (10 unid.)\", \"fields\": [\"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XS - azul (10 unid.)\", \"fields\": [\"Talla\", \"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"S - rosa (10 unid.)\", \"fields\": [\"Talla\", \"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"M - amarillo (10 unid.)\", \"fields\": [\"Talla\", \"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"M - celeste (10 unid.)\", \"fields\": [\"Talla\", \"Color\"]}}]',10,6),(125,'2026-08-02 15:39:11.145564','20','Bóxer ajustado (Boxer Brief)',2,'[{\"added\": {\"name\": \"Variante de producto\", \"object\": \"S - rojo (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"S - blanco (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"M - gris (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"M - azul (10 unid.)\"}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XS - negro (10 unid.)\", \"fields\": [\"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XS - verde (10 unid.)\", \"fields\": [\"Talla\", \"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XS - blanco (10 unid.)\", \"fields\": [\"Talla\", \"Color\"]}}]',10,6),(126,'2026-08-02 15:40:25.444513','21','Bóxer ajustado (Boxer Brief)',2,'[{\"added\": {\"name\": \"Variante de producto\", \"object\": \"XL - rojo (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XXL - blanco (10 unid.)\"}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"M - negro (10 unid.)\", \"fields\": [\"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"M - blanco (10 unid.)\", \"fields\": [\"Talla\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"L - gris (10 unid.)\", \"fields\": [\"Talla\", \"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XL - negro (10 unid.)\", \"fields\": [\"Talla\", \"Color\"]}}]',10,6),(127,'2026-08-02 15:41:06.019250','22','Bóxer suelto',2,'[{\"added\": {\"name\": \"Variante de producto\", \"object\": \"XXL - amarillo (10 unid.)\"}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XL - verde (10 unid.)\", \"fields\": [\"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XXL - negro (10 unid.)\", \"fields\": [\"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XXL - azul (10 unid.)\", \"fields\": [\"Talla\", \"Color\"]}}]',10,6),(128,'2026-08-02 15:41:49.110105','23','Bóxer suelto',2,'[{\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XS - negro (10 unid.)\", \"fields\": [\"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XS - rojo (10 unid.)\", \"fields\": [\"Talla\", \"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"S - negro (10 unid.)\", \"fields\": [\"Talla\", \"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"M - negro (10 unid.)\", \"fields\": [\"Talla\", \"Color\"]}}]',10,6),(129,'2026-08-02 15:42:29.997042','24','Slip',2,'[{\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XS - blanco (10 unid.)\", \"fields\": [\"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"S - rojo (10 unid.)\", \"fields\": [\"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"M - negro (10 unid.)\", \"fields\": [\"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"L - negro (10 unid.)\", \"fields\": [\"Color\"]}}]',10,6),(130,'2026-08-02 15:43:36.303611','25','Slip',2,'[{\"added\": {\"name\": \"Variante de producto\", \"object\": \"XXL - negro (10 unid.)\"}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"M - blanco (10 unid.)\", \"fields\": [\"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"M - gris (10 unid.)\", \"fields\": [\"Talla\", \"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XL - blanco (10 unid.)\", \"fields\": [\"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XL - gris (10 unid.)\", \"fields\": [\"Talla\", \"Color\"]}}]',10,6),(131,'2026-08-02 15:45:35.895485','26','Brief',2,'[{\"added\": {\"name\": \"Variante de producto\", \"object\": \"M - celeste (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"L - rojo (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"L - gris (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XL - amarillo (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XXL - celeste (10 unid.)\"}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XXL - azul (10 unid.)\"}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XS - blanco (10 unid.)\", \"fields\": [\"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XS - negro (10 unid.)\", \"fields\": [\"Talla\", \"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"S - rojo (10 unid.)\", \"fields\": [\"Talla\", \"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"S - negro (10 unid.)\", \"fields\": [\"Talla\", \"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XS - verde (10 unid.)\", \"fields\": [\"Talla\", \"Color\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"M - blanco (10 unid.)\", \"fields\": [\"Talla\", \"Color\"]}}]',10,6),(132,'2026-08-02 16:10:42.431174','8','Pedido #8 - touken_1',2,'[{\"changed\": {\"fields\": [\"Fecha estimada entrega\"]}}]',17,6),(133,'2026-08-02 16:10:57.746643','8','Pedido #8 - touken_1',2,'[{\"changed\": {\"fields\": [\"Fecha estimada entrega\"]}}]',17,6),(134,'2026-08-02 16:13:30.320996','8','Pedido #8 - touken_1',2,'[{\"changed\": {\"fields\": [\"Estado\"]}}]',17,6),(135,'2026-08-02 17:40:50.864577','8','Pedido #8 - touken_1',2,'[{\"changed\": {\"fields\": [\"Estado\"]}}]',17,6),(136,'2026-08-02 17:41:24.236058','8','Pedido #8 - touken_1',2,'[{\"changed\": {\"fields\": [\"Estado\", \"Fecha estimada entrega\"]}}]',17,6),(137,'2026-08-02 17:43:55.023843','8','Pedido #8 - touken_1',2,'[{\"changed\": {\"fields\": [\"Estado\"]}}]',17,6),(138,'2026-08-03 00:39:18.368374','9','usuario_prueba_hombre',3,'',4,6),(139,'2026-08-03 00:39:18.368494','8','usuario_prueba_mujer',3,'',4,6),(140,'2026-08-03 01:17:01.352624','11','Pedido #11 - touken_3',2,'[{\"changed\": {\"fields\": [\"Estado\"]}}]',17,6),(141,'2026-08-03 01:25:14.020708','11','Pedido #11 - touken_3',2,'[{\"changed\": {\"name\": \"Pago\", \"object\": \"Pago #11 - Coordinar por WhatsApp - Pedido #11 - touken_3\", \"fields\": [\"Estado\"]}}]',17,6),(142,'2026-08-03 01:25:34.285411','11','Pedido #11 - touken_3',2,'[{\"changed\": {\"fields\": [\"Fecha estimada entrega\"]}}]',17,6),(143,'2026-08-03 01:26:04.578129','11','Pedido #11 - touken_3',2,'[{\"changed\": {\"fields\": [\"Fecha estimada entrega\"]}}]',17,6),(144,'2026-08-03 01:26:19.911941','10','Pedido #10 - touken_4',2,'[{\"changed\": {\"name\": \"Pago\", \"object\": \"Pago #10 - Efectivo (presencial) - Pedido #10 - touken_4\", \"fields\": [\"Estado\"]}}]',17,6),(145,'2026-08-03 02:03:01.253633','11','Pedido #11 - touken_3',2,'[{\"changed\": {\"fields\": [\"Estado\"]}}]',17,6),(146,'2026-08-03 02:03:18.026260','11','Pedido #11 - touken_3',2,'[{\"changed\": {\"fields\": [\"Estado\"]}}]',17,6),(147,'2026-08-03 02:07:02.963749','11','Pedido #11 - touken_3',2,'[{\"changed\": {\"fields\": [\"Estado\"]}}]',17,6),(148,'2026-08-03 02:07:13.918087','11','Pedido #11 - touken_3',2,'[{\"changed\": {\"fields\": [\"Estado\"]}}]',17,6),(149,'2026-08-03 02:09:49.892868','11','Pedido #11 - touken_3',2,'[{\"changed\": {\"fields\": [\"Estado\"]}}]',17,6),(150,'2026-08-03 03:33:09.362426','13','Tanga',2,'[{\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XS - blanco (0 unid.)\", \"fields\": [\"Stock\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XS - negro (0 unid.)\", \"fields\": [\"Stock\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"M - negro (0 unid.)\", \"fields\": [\"Stock\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"M - rosa (0 unid.)\", \"fields\": [\"Stock\"]}}]',10,6),(151,'2026-08-03 03:34:02.871113','13','Tanga',2,'[{\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XS - blanco (10 unid.)\", \"fields\": [\"Stock\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XS - negro (10 unid.)\", \"fields\": [\"Stock\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"M - negro (10 unid.)\", \"fields\": [\"Stock\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"M - rosa (10 unid.)\", \"fields\": [\"Stock\"]}}]',10,6),(152,'2026-08-03 03:41:00.508394','11','Pedido #11 - touken_3',2,'[{\"changed\": {\"fields\": [\"Fecha estimada entrega\"]}}]',17,6),(153,'2026-08-03 03:53:59.623749','11','Pedido #11 - touken_3',2,'[{\"changed\": {\"fields\": [\"Fecha estimada entrega\"]}}]',17,6),(154,'2026-08-03 03:54:15.039206','11','Pedido #11 - touken_3',2,'[{\"changed\": {\"fields\": [\"Estado\"]}}]',17,6),(155,'2026-08-03 03:56:31.907366','11','Pedido #11 - touken_3',2,'[{\"changed\": {\"fields\": [\"Estado\"]}}]',17,6),(156,'2026-08-03 03:56:38.241957','11','Pedido #11 - touken_3',2,'[{\"changed\": {\"fields\": [\"Estado\"]}}]',17,6),(157,'2026-08-03 04:20:49.956212','11','Pedido #11 - touken_3',2,'[{\"changed\": {\"fields\": [\"Fecha estimada entrega\"]}}]',17,6),(158,'2026-08-03 04:50:30.376758','27','Bikini',1,'[{\"added\": {}}, {\"added\": {\"name\": \"Variante de producto\", \"object\": \"XS - negro (2 unid.)\"}}, {\"added\": {\"name\": \"Imagen de producto\", \"object\": \"Imagen de Bikini\"}}]',10,6),(159,'2026-08-03 05:01:15.259175','18','Culotte',2,'[{\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XL - amarillo (0 unid.)\", \"fields\": [\"Stock\"]}}, {\"changed\": {\"name\": \"Variante de producto\", \"object\": \"XL - rosa (0 unid.)\", \"fields\": [\"Stock\"]}}]',10,6),(160,'2026-08-03 05:19:49.422825','12','Pedido #12 - usuario_prueba_mujer',2,'[{\"changed\": {\"fields\": [\"Estado\"]}}]',17,6),(161,'2026-08-03 05:20:58.928224','12','Pedido #12 - usuario_prueba_mujer',2,'[{\"changed\": {\"fields\": [\"Estado\"]}}]',17,6),(162,'2026-08-03 05:24:14.957985','12','Pedido #12 - usuario_prueba_mujer',2,'[{\"changed\": {\"fields\": [\"Estado\"]}}, {\"changed\": {\"name\": \"Pago\", \"object\": \"Pago #12 - Pago con QR - Pedido #12 - usuario_prueba_mujer\", \"fields\": [\"Estado\"]}}]',17,6),(163,'2026-08-03 05:26:52.483923','12','Pedido #12 - usuario_prueba_mujer',2,'[{\"changed\": {\"fields\": [\"Fecha estimada entrega\"]}}]',17,6),(164,'2026-08-03 05:30:39.956295','12','Pedido #12 - usuario_prueba_mujer',2,'[{\"changed\": {\"fields\": [\"Estado\"]}}]',17,6);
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
INSERT INTO `django_session` VALUES ('fnp08f6ezo8hwry1jesh5f6s1jncmlk2','.eJxVjzEPgyAUhP8LszFSFNGxs93dyIMH1ZZAgzgZ_3vFOLTjvfvuXm4jEtY0yXUxUc5IekIZKX6PCvTb-OzgC_wzlDr4FGdVZqS83KV8BDTufrF_BRMs05G20NGWtVBzoKZCBqrprOVoBTUW2a0R0NRd1RouqrpRQtvKCNDcUKaxq-1RqiHGOQXSb4RyOQ5SOfD61J8YcNUpnBsoL0gC5-B4Ow45GFyIh7j43OTTjJDZfd-_2a9VmQ:1wqlN1:VxfCZqdhRU9MUuDUSjIYxxQ0w04kQGR_31aqKH5cAxQ','2026-08-17 05:37:51.317254'),('zg8au7t0pco02zlgnnxkbjivaf5dgsuo','.eJxVjMsOwiAQRf-FtSHADAgu3fsNZIaHrZqSlHZl_HdD0oVu7znnvkWkfZvi3ssa5ywuQovT78aUnmUZID9ouTeZ2rKtM8uhyIN2eWu5vK6H-3cwUZ9GbT0hsw_ZVFIAtfIZ2BAYHZxW5AALkIYQUFdATAltzqgseIOOk_h8AeBtN10:1wbSy7:girizMb_oHoogBnPkj4GG0C4sAMuYmHxhS_VbQN6Vb4','2026-07-06 00:56:55.692954');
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
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedidos_itempedido`
--

LOCK TABLES `pedidos_itempedido` WRITE;
/*!40000 ALTER TABLE `pedidos_itempedido` DISABLE KEYS */;
INSERT INTO `pedidos_itempedido` VALUES (8,'S',1,36.00,11,8,'verde'),(9,'XXL',2,10.00,16,9,'negro'),(10,'XXL',3,18.00,17,9,'blanco'),(11,'XXL',1,20.00,21,10,'blanco'),(12,'L',5,23.75,24,11,'negro'),(13,'S',1,24.00,14,12,'blanco');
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
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedidos_pago`
--

LOCK TABLES `pedidos_pago` WRITE;
/*!40000 ALTER TABLE `pedidos_pago` DISABLE KEYS */;
INSERT INTO `pedidos_pago` VALUES (8,'whatsapp','verificado','','2026-08-02 16:08:50.986590','2026-08-02 16:08:50.986619',8,''),(9,'qr','pendiente','','2026-08-03 00:49:43.004066','2026-08-03 00:49:43.004095',9,'Maria Lopez'),(10,'efectivo','rechazado','','2026-08-03 00:53:37.942862','2026-08-03 01:26:19.910209',10,'Álvaro Torrez'),(11,'whatsapp','verificado','','2026-08-03 00:55:39.982039','2026-08-03 01:25:14.015634',11,'Pablo Baron'),(12,'qr','verificado','','2026-08-03 05:15:17.670105','2026-08-03 05:24:14.852333',12,'Ana Laura');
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
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedidos_pedido`
--

LOCK TABLES `pedidos_pedido` WRITE;
/*!40000 ALTER TABLE `pedidos_pedido` DISABLE KEYS */;
INSERT INTO `pedidos_pedido` VALUES (8,'recogida','Por favor lo más antes posibile','entregado','2026-08-04',36.00,'2026-08-02 16:08:50.591733','2026-08-02 17:43:54.939651',7,NULL,0),(9,'tienda','Por favor, me espera un máximo de 5 minutos.','en_verificacion',NULL,74.00,'2026-08-03 00:49:42.936210','2026-08-03 00:49:42.936238',10,NULL,0),(10,'tienda','Soy puntual','en_verificacion',NULL,20.00,'2026-08-03 00:53:37.859383','2026-08-03 01:26:19.908680',12,NULL,0),(11,'tienda','Gracias de antemano por las prendas','preparacion','2026-08-03',118.75,'2026-08-03 00:55:39.966759','2026-08-03 04:20:49.949993',11,NULL,1),(12,'tienda','','entregado','2026-08-03',24.00,'2026-08-03 05:15:17.525593','2026-08-03 05:30:39.950577',13,NULL,0);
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

-- Dump completed on 2026-08-13 19:04:42
