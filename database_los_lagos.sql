-- MySQL dump 10.13  Distrib 8.0.25, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: los_lagos
-- ------------------------------------------------------
-- Server version	8.0.25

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
-- Table structure for table `auth_group`
--

DROP TABLE IF EXISTS `auth_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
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
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `content_type_id` int NOT NULL,
  `codename` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=57 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_permission`
--

LOCK TABLES `auth_permission` WRITE;
/*!40000 ALTER TABLE `auth_permission` DISABLE KEYS */;
INSERT INTO `auth_permission` VALUES (1,'Can add log entry',1,'add_logentry'),(2,'Can change log entry',1,'change_logentry'),(3,'Can delete log entry',1,'delete_logentry'),(4,'Can view log entry',1,'view_logentry'),(5,'Can add permission',2,'add_permission'),(6,'Can change permission',2,'change_permission'),(7,'Can delete permission',2,'delete_permission'),(8,'Can view permission',2,'view_permission'),(9,'Can add group',3,'add_group'),(10,'Can change group',3,'change_group'),(11,'Can delete group',3,'delete_group'),(12,'Can view group',3,'view_group'),(13,'Can add content type',4,'add_contenttype'),(14,'Can change content type',4,'change_contenttype'),(15,'Can delete content type',4,'delete_contenttype'),(16,'Can view content type',4,'view_contenttype'),(17,'Can add session',5,'add_session'),(18,'Can change session',5,'change_session'),(19,'Can delete session',5,'delete_session'),(20,'Can view session',5,'view_session'),(21,'Can add user',6,'add_user'),(22,'Can change user',6,'change_user'),(23,'Can delete user',6,'delete_user'),(24,'Can view user',6,'view_user'),(25,'Can add api token',7,'add_apitoken'),(26,'Can change api token',7,'change_apitoken'),(27,'Can delete api token',7,'delete_apitoken'),(28,'Can view api token',7,'view_apitoken'),(29,'Can add incident',8,'add_incident'),(30,'Can change incident',8,'change_incident'),(31,'Can delete incident',8,'delete_incident'),(32,'Can view incident',8,'view_incident'),(33,'Can add notification',9,'add_notification'),(34,'Can change notification',9,'change_notification'),(35,'Can delete notification',9,'delete_notification'),(36,'Can view notification',9,'view_notification'),(37,'Can add community',10,'add_community'),(38,'Can change community',10,'change_community'),(39,'Can delete community',10,'delete_community'),(40,'Can view community',10,'view_community'),(41,'Can add vote',11,'add_vote'),(42,'Can change vote',11,'change_vote'),(43,'Can delete vote',11,'delete_vote'),(44,'Can view vote',11,'view_vote'),(45,'Can add flag',12,'add_flag'),(46,'Can change flag',12,'change_flag'),(47,'Can delete flag',12,'delete_flag'),(48,'Can view flag',12,'view_flag'),(49,'Can add reputation event',13,'add_reputationevent'),(50,'Can change reputation event',13,'change_reputationevent'),(51,'Can delete reputation event',13,'delete_reputationevent'),(52,'Can view reputation event',13,'view_reputationevent'),(53,'Can add password reset token',14,'add_passwordresettoken'),(54,'Can change password reset token',14,'change_passwordresettoken'),(55,'Can delete password reset token',14,'delete_passwordresettoken'),(56,'Can view password reset token',14,'view_passwordresettoken');
/*!40000 ALTER TABLE `auth_permission` ENABLE KEYS */;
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
  `object_id` longtext COLLATE utf8mb4_unicode_ci,
  `object_repr` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `action_flag` smallint unsigned NOT NULL,
  `change_message` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `content_type_id` int DEFAULT NULL,
  `user_id` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6_fk_incidents_user_id` (`user_id`),
  CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  CONSTRAINT `django_admin_log_user_id_c564eba6_fk_incidents_user_id` FOREIGN KEY (`user_id`) REFERENCES `incidents_user` (`id`),
  CONSTRAINT `django_admin_log_chk_1` CHECK ((`action_flag` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_admin_log`
--

LOCK TABLES `django_admin_log` WRITE;
/*!40000 ALTER TABLE `django_admin_log` DISABLE KEYS */;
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
  `app_label` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_content_type`
--

LOCK TABLES `django_content_type` WRITE;
/*!40000 ALTER TABLE `django_content_type` DISABLE KEYS */;
INSERT INTO `django_content_type` VALUES (1,'admin','logentry'),(3,'auth','group'),(2,'auth','permission'),(4,'contenttypes','contenttype'),(7,'incidents','apitoken'),(10,'incidents','community'),(12,'incidents','flag'),(8,'incidents','incident'),(9,'incidents','notification'),(14,'incidents','passwordresettoken'),(13,'incidents','reputationevent'),(6,'incidents','user'),(11,'incidents','vote'),(5,'sessions','session');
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
  `app` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_migrations`
--

LOCK TABLES `django_migrations` WRITE;
/*!40000 ALTER TABLE `django_migrations` DISABLE KEYS */;
INSERT INTO `django_migrations` VALUES (1,'contenttypes','0001_initial','2026-11-11 18:59:38.343364'),(2,'contenttypes','0002_remove_content_type_name','2026-11-11 18:59:38.544498'),(3,'auth','0001_initial','2026-11-11 18:59:39.165948'),(4,'auth','0002_alter_permission_name_max_length','2026-11-11 18:59:39.472942'),(5,'auth','0003_alter_user_email_max_length','2026-11-11 18:59:39.490225'),(6,'auth','0004_alter_user_username_opts','2026-11-11 18:59:39.503492'),(7,'auth','0005_alter_user_last_login_null','2026-11-11 18:59:39.517171'),(8,'auth','0006_require_contenttypes_0002','2026-11-11 18:59:39.524023'),(9,'auth','0007_alter_validators_add_error_messages','2026-11-11 18:59:39.537265'),(10,'auth','0008_alter_user_username_max_length','2026-11-11 18:59:39.551099'),(11,'auth','0009_alter_user_last_name_max_length','2026-11-11 18:59:39.567360'),(12,'auth','0010_alter_group_name_max_length','2026-11-11 18:59:39.605303'),(13,'auth','0011_update_proxy_permissions','2026-11-11 18:59:39.619601'),(14,'auth','0012_alter_user_first_name_max_length','2026-11-11 18:59:39.632406'),(15,'incidents','0001_initial','2026-11-11 18:59:41.864153'),(16,'admin','0001_initial','2026-11-11 18:59:42.187575'),(17,'admin','0002_logentry_remove_auto_add','2026-11-11 18:59:42.205599'),(18,'admin','0003_logentry_add_action_flag_choices','2026-11-11 18:59:42.223492'),(19,'incidents','0002_alter_user_managers','2026-11-11 18:59:42.242488'),(20,'sessions','0001_initial','2026-11-11 18:59:42.490820'),(21,'incidents','0003_veracity_communities_reputation','2026-11-24 00:17:34.504015'),(22,'incidents','0004_seed_communities_and_backfill','2026-11-24 00:17:34.610850'),(23,'incidents','0005_alter_user_password','2026-11-24 02:09:41.298116');
/*!40000 ALTER TABLE `django_migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_session`
--

DROP TABLE IF EXISTS `django_session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_session` (
  `session_key` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `session_data` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_session`
--

LOCK TABLES `django_session` WRITE;
/*!40000 ALTER TABLE `django_session` DISABLE KEYS */;
/*!40000 ALTER TABLE `django_session` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `incidents_apitoken`
--

DROP TABLE IF EXISTS `incidents_apitoken`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `incidents_apitoken` (
  `digest` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expires_at` datetime(6) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `user_id` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`digest`),
  KEY `incidents_apitoken_user_id_9fa0a47d_fk_incidents_user_id` (`user_id`),
  KEY `incidents_apitoken_expires_at_bbb33779` (`expires_at`),
  CONSTRAINT `incidents_apitoken_user_id_9fa0a47d_fk_incidents_user_id` FOREIGN KEY (`user_id`) REFERENCES `incidents_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `incidents_apitoken`
--

LOCK TABLES `incidents_apitoken` WRITE;
/*!40000 ALTER TABLE `incidents_apitoken` DISABLE KEYS */;
INSERT INTO `incidents_apitoken` VALUES ('97c3f5b43a0804fa9034f7d1defba872a5f2cb6c1787b2795d770c0c02b73d4c','2026-12-08 06:58:25.220042','2026-12-07 18:58:25.220103','9dbd108d-c8ba-4741-bb4a-e79999e6ea41');
/*!40000 ALTER TABLE `incidents_apitoken` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `incidents_community`
--

DROP TABLE IF EXISTS `incidents_community`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `incidents_community` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `slug` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `lat` double NOT NULL,
  `lng` double NOT NULL,
  `order` smallint unsigned NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `slug` (`slug`),
  CONSTRAINT `incidents_community_chk_1` CHECK ((`order` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `incidents_community`
--

LOCK TABLES `incidents_community` WRITE;
/*!40000 ALTER TABLE `incidents_community` DISABLE KEYS */;
INSERT INTO `incidents_community` VALUES (1,'arica-y-parinacota','Arica y Parinacota',-18.4783,-70.3126,0,1),(2,'tarapaca','Tarapacá',-20.2133,-70.1503,1,1),(3,'antofagasta','Antofagasta',-23.6509,-70.3975,2,1),(4,'atacama','Atacama',-27.3668,-70.3314,3,1),(5,'coquimbo','Coquimbo',-29.9027,-71.2519,4,1),(6,'valparaiso','Valparaíso',-33.0472,-71.6127,5,1),(7,'metropolitana','Metropolitana de Santiago',-33.4489,-70.6693,6,1),(8,'ohiggins','O\'Higgins',-34.1708,-70.7444,7,1),(9,'maule','Maule',-35.4264,-71.6554,8,1),(10,'nuble','Ñuble',-36.6063,-72.1034,9,1),(11,'biobio','Biobío',-36.8201,-73.0444,10,1),(12,'araucania','La Araucanía',-38.7359,-72.5904,11,1),(13,'los-rios','Los Ríos',-39.8142,-73.2459,12,1),(14,'los-lagos','Los Lagos',-41.4689,-72.9411,13,1),(15,'aysen','Aysén',-45.5712,-72.0685,14,1),(16,'magallanes','Magallanes y la Antártica Chilena',-53.1638,-70.9171,15,1);
/*!40000 ALTER TABLE `incidents_community` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `incidents_flag`
--

DROP TABLE IF EXISTS `incidents_flag`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `incidents_flag` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `reason` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `weight` double NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `incident_id` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_flag_per_incident_user` (`incident_id`,`user_id`),
  KEY `incidents_flag_user_id_c5b45b36_fk_incidents_user_id` (`user_id`),
  CONSTRAINT `incidents_flag_incident_id_528cca6c_fk_incidents_incident_id` FOREIGN KEY (`incident_id`) REFERENCES `incidents_incident` (`id`),
  CONSTRAINT `incidents_flag_user_id_c5b45b36_fk_incidents_user_id` FOREIGN KEY (`user_id`) REFERENCES `incidents_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `incidents_flag`
--

LOCK TABLES `incidents_flag` WRITE;
/*!40000 ALTER TABLE `incidents_flag` DISABLE KEYS */;
/*!40000 ALTER TABLE `incidents_flag` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `incidents_incident`
--

DROP TABLE IF EXISTS `incidents_incident`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `incidents_incident` (
  `id` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(2000) COLLATE utf8mb4_unicode_ci NOT NULL,
  `lat` double NOT NULL,
  `lng` double NOT NULL,
  `time` datetime(6) NOT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `priority` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `reporter_name` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `resolved_at` datetime(6) DEFAULT NULL,
  `comments` json NOT NULL,
  `history` json NOT NULL,
  `assigned_to_id` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reporter_id` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `community_id` bigint DEFAULT NULL,
  `expires_at` datetime(6) DEFAULT NULL,
  `veracity` varchar(24) COLLATE utf8mb4_unicode_ci NOT NULL,
  `veracity_score` double NOT NULL,
  `confirm_count` int unsigned NOT NULL,
  `deny_count` int unsigned NOT NULL,
  `hidden` tinyint(1) NOT NULL,
  `hidden_at` datetime(6) DEFAULT NULL,
  `flag_count` int unsigned NOT NULL,
  `flag_score` double NOT NULL,
  PRIMARY KEY (`id`),
  KEY `incidents_incident_assigned_to_id_c1ff8fd4_fk_incidents_user_id` (`assigned_to_id`),
  KEY `incidents_incident_reporter_id_ffffd929_fk_incidents_user_id` (`reporter_id`),
  KEY `incidents_incident_time_d6c7b07b` (`time`),
  KEY `incidents_incident_community_id_c045ae53_fk_incidents` (`community_id`),
  KEY `incidents_incident_expires_at_c7cd97eb` (`expires_at`),
  KEY `incidents_incident_veracity_4a961dc2` (`veracity`),
  KEY `incidents_incident_hidden_bec18b7e` (`hidden`),
  CONSTRAINT `incidents_incident_assigned_to_id_c1ff8fd4_fk_incidents_user_id` FOREIGN KEY (`assigned_to_id`) REFERENCES `incidents_user` (`id`),
  CONSTRAINT `incidents_incident_community_id_c045ae53_fk_incidents` FOREIGN KEY (`community_id`) REFERENCES `incidents_community` (`id`),
  CONSTRAINT `incidents_incident_reporter_id_ffffd929_fk_incidents_user_id` FOREIGN KEY (`reporter_id`) REFERENCES `incidents_user` (`id`),
  CONSTRAINT `incidents_incident_chk_1` CHECK ((`confirm_count` >= 0)),
  CONSTRAINT `incidents_incident_chk_2` CHECK ((`deny_count` >= 0)),
  CONSTRAINT `incidents_incident_chk_3` CHECK ((`flag_count` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `incidents_incident`
--

LOCK TABLES `incidents_incident` WRITE;
/*!40000 ALTER TABLE `incidents_incident` DISABLE KEYS */;
INSERT INTO `incidents_incident` VALUES ('demo-incident-20261115-01','Derrumbe en ruta','DEMO FICTICIO: ejercicio de prueba sobre despeje de material en una ruta urbana. Ubicacion de referencia: Puerto Montt.',-41.4693,-72.9424,'2026-11-16 02:33:36.359620','abierto','alta','Datos de demostraci?n (ficticios)',NULL,'[]','[]',NULL,NULL,14,'2026-11-30 02:33:36.359620','sin_verificar',-1,0,1,0,NULL,0,0),('demo-incident-20261115-02','Problema de conectividad','DEMO FICTICIO: ejercicio de prueba para revisar una interrupcion de senal movil. Ubicacion de referencia: Quellon.',-43.1167,-73.6167,'2026-11-15 02:33:36.359620','en proceso','media','Datos de demostraci?n (ficticios)',NULL,'[]','[]',NULL,NULL,14,'2026-11-22 02:33:36.359620','sin_verificar',0,0,0,0,NULL,0,0),('demo-incident-20261115-03','Emergencia climática','DEMO FICTICIO: ejercicio de prueba por lluvia intensa; no corresponde a un evento real. Ubicacion de referencia: Hornopiren.',-41.9721,-72.4715,'2026-11-16 02:33:36.359620','abierto','cr?tica','Datos de demostraci?n (ficticios)',NULL,'[]','[]',NULL,NULL,14,'2026-11-21 02:33:36.359620','sin_verificar',0,0,0,0,NULL,0,0),('demo-incident-20261115-04','Accidente vial','DEMO FICTICIO: ejercicio de prueba de coordinacion ante un incidente vial menor. Ubicacion de referencia: Puerto Varas.',-41.3195,-72.9854,'2026-11-14 02:33:36.359620','en proceso','alta','Datos de demostraci?n (ficticios)',NULL,'[]','[]',NULL,NULL,14,'2026-11-16 02:33:36.359620','sin_verificar',0,0,0,0,NULL,0,0),('demo-incident-20261115-05','Otra','DEMO FICTICIO: ejercicio de prueba sobre senaletica danada, marcado como resuelto. Ubicacion de referencia: Frutillar.',-41.1264,-73.0422,'2026-11-11 02:33:36.359620','resuelto','baja','Datos de demostraci?n (ficticios)','2026-11-11 02:33:36.359620','[]','[]',NULL,NULL,14,'2026-11-18 02:33:36.359620','sin_verificar',0,0,0,0,NULL,0,0),('demo-incident-20261115-06','Emergencia climática','DEMO FICTICIO: ejercicio de prueba para revisar el registro de anegamiento localizado. Ubicacion de referencia: Ancud.',-41.8697,-73.8272,'2026-11-15 02:33:36.359620','en proceso','media','Datos de demostraci?n (ficticios)',NULL,'[]','[]',NULL,NULL,14,'2026-11-20 02:33:36.359620','sin_verificar',0,0,0,0,NULL,0,0),('demo-incident-20261115-07','Problema de conectividad','DEMO FICTICIO: ejercicio de prueba sobre conectividad intermitente. Ubicacion de referencia: Castro.',-42.4812,-73.7625,'2026-11-16 02:33:36.359620','abierto','baja','Datos de demostraci?n (ficticios)',NULL,'[]','[]',NULL,NULL,14,'2026-11-23 02:33:36.359620','sin_verificar',0,0,0,0,NULL,0,0),('demo-incident-20261115-08','Derrumbe en ruta','DEMO FICTICIO: ejercicio de prueba para seguimiento de material en la calzada. Ubicacion de referencia: Chaiten.',-42.9156,-72.7069,'2026-11-13 02:33:36.359620','abierto','alta','Datos de demostraci?n (ficticios)',NULL,'[]','[]',NULL,NULL,14,'2026-12-03 18:34:51.590120','sin_verificar',1,1,0,0,NULL,0,0),('demo-incident-20261115-09','Accidente vial','DEMO FICTICIO: ejercicio de prueba de incidente vial, marcado como resuelto. Ubicacion de referencia: Calbuco.',-41.7737,-73.1274,'2026-11-12 02:33:36.359620','resuelto','media','Datos de demostraci?n (ficticios)','2026-11-12 02:33:36.359620','[]','[]',NULL,NULL,14,'2026-11-14 02:33:36.359620','sin_verificar',0,0,0,0,NULL,0,0),('demo-incident-20261115-10','Otra','DEMO FICTICIO: ejercicio de prueba para verificar la ubicacion de un reporte ciudadano. Ubicacion de referencia: Osorno.',-40.5748,-73.1335,'2026-11-14 02:33:36.359620','abierto','media','Datos de demostraci?n (ficticios)',NULL,'[]','[]',NULL,NULL,13,'2026-11-21 02:33:36.359620','sin_verificar',0,0,0,0,NULL,0,0),('incident-762860d3-4b34-4dce-b2e9-281ba0144153','Accidente vial','iva un auto y choclo',-41.47089461271392,-72.93985353120394,'2026-11-25 03:48:04.462363','abierto','media','Administrador',NULL,'[]','[{\"at\": \"2026-11-25T03:48:04.462363+00:00\", \"actor\": \"Administrador\", \"action\": \"Incidencia registrada\"}, {\"at\": \"2026-11-25T03:49:54.587689+00:00\", \"actor\": \"Administrador\", \"action\": \"Veracidad cambiada a «Verificado por un operador»\"}]',NULL,'9dbd108d-c8ba-4741-bb4a-e79999e6ea41',14,'2026-11-27 03:48:04.462363','verificado',1,1,0,0,NULL,0,0),('incident-9802af4e-eceb-43c6-b37d-7f5a54d9c678','Derrumbe en ruta','niga',-41.77487407408209,-73.13119388570806,'2026-11-18 02:23:07.124168','abierto','media','nigga',NULL,'[]','[{\"at\": \"2026-11-18T02:23:07.124168+00:00\", \"actor\": \"nigga\", \"action\": \"Incidencia registrada\"}]',NULL,NULL,14,'2026-12-03 18:34:48.523163','sin_verificar',1,1,0,0,NULL,0,0),('incident-ef04ab62-ad01-4b30-9c92-5b5a869898f0','Accidente vial','nana',-41.46820361364808,-72.94901176045063,'2026-11-18 02:23:32.244765','abierto','media','nigga',NULL,'[]','[{\"at\": \"2026-11-18T02:23:32.244765+00:00\", \"actor\": \"nigga\", \"action\": \"Incidencia registrada\"}]',NULL,NULL,14,'2026-11-20 02:23:32.244765','sin_verificar',0,0,0,0,NULL,0,0),('prueba-001','Derrumbe en ruta','Derrumbe parcial con piedras sobre la calzada.',-41.4718,-72.9381,'2026-12-07 08:53:35.055545','abierto','alta','Usuario de pruebas',NULL,'[]','[{\"at\": \"2026-12-07T18:53:35.055545+00:00\", \"actor\": \"Usuario de pruebas\", \"action\": \"Incidencia de prueba creada\"}]',NULL,'e3a77077-33b5-4e13-9e17-763efdde947b',14,'2026-12-21 08:53:35.055545','sin_verificar',0,0,0,0,NULL,0,0),('prueba-002','Accidente vial','Colisión menor entre dos vehículos sin víctimas.',-41.4689,-72.9482,'2026-12-07 09:53:35.055545','en proceso','alta','Usuario de pruebas',NULL,'[]','[{\"at\": \"2026-12-07T18:53:35.055545+00:00\", \"actor\": \"Usuario de pruebas\", \"action\": \"Incidencia de prueba creada\"}]',NULL,'e3a77077-33b5-4e13-9e17-763efdde947b',14,'2026-12-09 09:53:35.055545','sin_verificar',0,0,0,0,NULL,0,0),('prueba-003','Corte de luz','Sin suministro eléctrico en sector residencial.',-41.4771,-72.9353,'2026-12-07 10:53:35.055545','abierto','media','Usuario de pruebas',NULL,'[]','[{\"at\": \"2026-12-07T18:53:35.055545+00:00\", \"actor\": \"Usuario de pruebas\", \"action\": \"Incidencia de prueba creada\"}]',NULL,'e3a77077-33b5-4e13-9e17-763efdde947b',14,'2026-12-10 10:53:35.055545','sin_verificar',0,0,0,0,NULL,0,0),('prueba-004','Corte de agua','Interrupción del suministro en varias calles.',-41.3201,-72.9824,'2026-12-07 11:53:35.055545','abierto','media','Usuario de pruebas',NULL,'[]','[{\"at\": \"2026-12-07T18:53:35.055545+00:00\", \"actor\": \"Usuario de pruebas\", \"action\": \"Incidencia de prueba creada\"}]',NULL,'e3a77077-33b5-4e13-9e17-763efdde947b',14,'2026-12-10 11:53:35.055545','sin_verificar',0,0,0,0,NULL,0,0),('prueba-005','Problema de conectividad','Pérdida de señal móvil desde las 8:00.',-42.475,-73.118,'2026-12-07 12:53:35.055545','en proceso','baja','Usuario de pruebas',NULL,'[]','[{\"at\": \"2026-12-07T18:53:35.055545+00:00\", \"actor\": \"Usuario de pruebas\", \"action\": \"Incidencia de prueba creada\"}]',NULL,'e3a77077-33b5-4e13-9e17-763efdde947b',14,'2026-12-14 12:53:35.055545','sin_verificar',0,0,0,0,NULL,0,0),('prueba-006','Emergencia climática','Lluvias intensas con acumulación de agua.',-41.4822,-73.0062,'2026-12-07 13:53:35.055545','abierto','alta','Usuario de pruebas',NULL,'[]','[{\"at\": \"2026-12-07T18:53:35.055545+00:00\", \"actor\": \"Usuario de pruebas\", \"action\": \"Incidencia de prueba creada\"}]',NULL,'e3a77077-33b5-4e13-9e17-763efdde947b',14,'2026-12-12 13:53:35.055545','sin_verificar',0,0,0,0,NULL,0,0),('prueba-007','Inundación','Agua ingresando a viviendas cercanas al sector bajo.',-41.4512,-72.932,'2026-12-07 14:53:35.055545','abierto','alta','Usuario de pruebas',NULL,'[]','[{\"at\": \"2026-12-07T18:53:35.055545+00:00\", \"actor\": \"Usuario de pruebas\", \"action\": \"Incidencia de prueba creada\"}]',NULL,'e3a77077-33b5-4e13-9e17-763efdde947b',14,'2026-12-17 14:53:35.055545','sin_verificar',0,0,0,0,NULL,0,0),('prueba-008','Incendio estructural','Humo visible en un inmueble deshabitado.',-41.3088,-72.9366,'2026-12-07 15:53:35.055545','resuelto','crítica','Usuario de pruebas',NULL,'[]','[{\"at\": \"2026-12-07T18:53:35.055545+00:00\", \"actor\": \"Usuario de pruebas\", \"action\": \"Incidencia de prueba creada\"}]',NULL,'e3a77077-33b5-4e13-9e17-763efdde947b',14,'2026-12-09 15:53:35.055545','sin_verificar',0,0,0,0,NULL,0,0),('prueba-009','Actividad volcánica','Incremento de emisiones observadas desde mirador.',-41.408,-72.656,'2026-12-07 16:53:35.055545','en proceso','media','Usuario de pruebas',NULL,'[]','[{\"at\": \"2026-12-07T18:53:35.055545+00:00\", \"actor\": \"Usuario de pruebas\", \"action\": \"Incidencia de prueba creada\"}]',NULL,'e3a77077-33b5-4e13-9e17-763efdde947b',14,'2027-01-06 16:53:35.055545','sin_verificar',0,0,0,0,NULL,0,0),('prueba-010','Otra','Obstrucción temporal de vereda por escombros.',-41.4604,-72.9351,'2026-12-07 17:53:35.055545','abierto','baja','Usuario de pruebas',NULL,'[]','[{\"at\": \"2026-12-07T18:53:35.055545+00:00\", \"actor\": \"Usuario de pruebas\", \"action\": \"Incidencia de prueba creada\"}]',NULL,'e3a77077-33b5-4e13-9e17-763efdde947b',14,'2026-12-14 17:53:35.055545','sin_verificar',0,0,0,0,NULL,0,0);
/*!40000 ALTER TABLE `incidents_incident` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `incidents_notification`
--

DROP TABLE IF EXISTS `incidents_notification`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `incidents_notification` (
  `id` char(32) COLLATE utf8mb4_unicode_ci NOT NULL,
  `message` varchar(300) COLLATE utf8mb4_unicode_ci NOT NULL,
  `at` datetime(6) NOT NULL,
  `read` tinyint(1) NOT NULL,
  `incident_id` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_id` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  KEY `incidents_notificati_incident_id_12dfc3f3_fk_incidents` (`incident_id`),
  KEY `incidents_notification_user_id_640b50dc_fk_incidents_user_id` (`user_id`),
  KEY `incidents_notification_at_31145d08` (`at`),
  CONSTRAINT `incidents_notificati_incident_id_12dfc3f3_fk_incidents` FOREIGN KEY (`incident_id`) REFERENCES `incidents_incident` (`id`),
  CONSTRAINT `incidents_notification_user_id_640b50dc_fk_incidents_user_id` FOREIGN KEY (`user_id`) REFERENCES `incidents_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `incidents_notification`
--

LOCK TABLES `incidents_notification` WRITE;
/*!40000 ALTER TABLE `incidents_notification` DISABLE KEYS */;
INSERT INTO `incidents_notification` VALUES ('343db1d8e58a42c69d791714855727d5','Tu incidencia \"Accidente vial\" ahora figura como: Verificado por un operador.','2026-11-25 03:49:54.592714',0,'incident-762860d3-4b34-4dce-b2e9-281ba0144153','9dbd108d-c8ba-4741-bb4a-e79999e6ea41');
/*!40000 ALTER TABLE `incidents_notification` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `incidents_passwordresettoken`
--

DROP TABLE IF EXISTS `incidents_passwordresettoken`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `incidents_passwordresettoken` (
  `digest` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expires_at` datetime(6) NOT NULL,
  `used_at` datetime(6) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL,
  `user_id` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`digest`),
  KEY `incidents_passwordre_user_id_1081f95b_fk_incidents` (`user_id`),
  KEY `incidents_passwordresettoken_expires_at_05674241` (`expires_at`),
  CONSTRAINT `incidents_passwordre_user_id_1081f95b_fk_incidents` FOREIGN KEY (`user_id`) REFERENCES `incidents_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `incidents_passwordresettoken`
--

LOCK TABLES `incidents_passwordresettoken` WRITE;
/*!40000 ALTER TABLE `incidents_passwordresettoken` DISABLE KEYS */;
/*!40000 ALTER TABLE `incidents_passwordresettoken` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `incidents_reputationevent`
--

DROP TABLE IF EXISTS `incidents_reputationevent`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `incidents_reputationevent` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `delta` int NOT NULL,
  `reason` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `incident_id` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_id` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  KEY `incidents_reputation_incident_id_d1b64e6e_fk_incidents` (`incident_id`),
  KEY `incidents_reputationevent_user_id_7541e35b_fk_incidents_user_id` (`user_id`),
  KEY `incidents_reputationevent_created_at_5f21bcbc` (`created_at`),
  CONSTRAINT `incidents_reputation_incident_id_d1b64e6e_fk_incidents` FOREIGN KEY (`incident_id`) REFERENCES `incidents_incident` (`id`),
  CONSTRAINT `incidents_reputationevent_user_id_7541e35b_fk_incidents_user_id` FOREIGN KEY (`user_id`) REFERENCES `incidents_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `incidents_reputationevent`
--

LOCK TABLES `incidents_reputationevent` WRITE;
/*!40000 ALTER TABLE `incidents_reputationevent` DISABLE KEYS */;
INSERT INTO `incidents_reputationevent` VALUES (1,8,'Veracidad: Verificado por un operador','2026-11-25 03:49:54.590443','incident-762860d3-4b34-4dce-b2e9-281ba0144153','9dbd108d-c8ba-4741-bb4a-e79999e6ea41');
/*!40000 ALTER TABLE `incidents_reputationevent` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `incidents_user`
--

DROP TABLE IF EXISTS `incidents_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `incidents_user` (
  `password` varchar(256) COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `first_name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  `id` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(254) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `community_id` bigint DEFAULT NULL,
  `reputation` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`),
  KEY `incidents_user_community_id_3c425629_fk_incidents_community_id` (`community_id`),
  CONSTRAINT `incidents_user_community_id_3c425629_fk_incidents_community_id` FOREIGN KEY (`community_id`) REFERENCES `incidents_community` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `incidents_user`
--

LOCK TABLES `incidents_user` WRITE;
/*!40000 ALTER TABLE `incidents_user` DISABLE KEYS */;
INSERT INTO `incidents_user` VALUES ('pbkdf2_sha256$1000000$KKUsL4IWY8cg33Yg5cRaTu$OSf/MjLGjkXiE7lJf/uJhePyPN4DlfJ755wYmOYjJls=',NULL,0,'','',0,1,'2026-11-24 00:40:29.879293','9dbd108d-c8ba-4741-bb4a-e79999e6ea41','admin@loslagos.cl','Administrador','administrador',NULL,8),('pbkdf2_sha256$1000000$QMcQZ3QdDMxu9fis8SJ5QX$omYBmTbGn3VFV9plC/p3F2q5fTj2G6EwimpNzMlBsVs=',NULL,0,'','',0,1,'2026-11-25 03:50:43.013496','a9a90231-5e5a-40e8-a691-ba52883693fb','leo@gmail.com','leo','ciudadano',NULL,0),('',NULL,0,'','',0,1,'2026-12-07 18:53:35.048265','e3a77077-33b5-4e13-9e17-763efdde947b','pruebas@ejemplo.cl','Usuario de pruebas','ciudadano',NULL,0);
/*!40000 ALTER TABLE `incidents_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `incidents_user_groups`
--

DROP TABLE IF EXISTS `incidents_user_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `incidents_user_groups` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `group_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `incidents_user_groups_user_id_group_id_aaad7f88_uniq` (`user_id`,`group_id`),
  KEY `incidents_user_groups_group_id_b704f0a7_fk_auth_group_id` (`group_id`),
  CONSTRAINT `incidents_user_groups_group_id_b704f0a7_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  CONSTRAINT `incidents_user_groups_user_id_ac0ecedd_fk_incidents_user_id` FOREIGN KEY (`user_id`) REFERENCES `incidents_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `incidents_user_groups`
--

LOCK TABLES `incidents_user_groups` WRITE;
/*!40000 ALTER TABLE `incidents_user_groups` DISABLE KEYS */;
/*!40000 ALTER TABLE `incidents_user_groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `incidents_user_user_permissions`
--

DROP TABLE IF EXISTS `incidents_user_user_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `incidents_user_user_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `incidents_user_user_perm_user_id_permission_id_7124de8a_uniq` (`user_id`,`permission_id`),
  KEY `incidents_user_user__permission_id_2338b815_fk_auth_perm` (`permission_id`),
  CONSTRAINT `incidents_user_user__permission_id_2338b815_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `incidents_user_user__user_id_0e700cfe_fk_incidents` FOREIGN KEY (`user_id`) REFERENCES `incidents_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `incidents_user_user_permissions`
--

LOCK TABLES `incidents_user_user_permissions` WRITE;
/*!40000 ALTER TABLE `incidents_user_user_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `incidents_user_user_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `incidents_vote`
--

DROP TABLE IF EXISTS `incidents_vote`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `incidents_vote` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `value` smallint NOT NULL,
  `weight` double NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `incident_id` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_vote_per_incident_user` (`incident_id`,`user_id`),
  KEY `incidents_vote_user_id_d36ce318_fk_incidents_user_id` (`user_id`),
  CONSTRAINT `incidents_vote_incident_id_9bb3ddf1_fk_incidents_incident_id` FOREIGN KEY (`incident_id`) REFERENCES `incidents_incident` (`id`),
  CONSTRAINT `incidents_vote_user_id_d36ce318_fk_incidents_user_id` FOREIGN KEY (`user_id`) REFERENCES `incidents_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `incidents_vote`
--

LOCK TABLES `incidents_vote` WRITE;
/*!40000 ALTER TABLE `incidents_vote` DISABLE KEYS */;
INSERT INTO `incidents_vote` VALUES (1,1,1,'2026-11-25 03:50:49.651371','2026-11-25 03:50:49.649358','incident-762860d3-4b34-4dce-b2e9-281ba0144153','a9a90231-5e5a-40e8-a691-ba52883693fb'),(2,1,1,'2026-11-26 18:34:48.521868','2026-11-26 18:34:48.519732','incident-9802af4e-eceb-43c6-b37d-7f5a54d9c678','a9a90231-5e5a-40e8-a691-ba52883693fb'),(3,-1,1,'2026-11-26 18:34:50.507990','2026-11-26 18:34:50.506816','demo-incident-20261115-01','a9a90231-5e5a-40e8-a691-ba52883693fb'),(4,1,1,'2026-11-26 18:34:51.588495','2026-11-26 18:34:51.587513','demo-incident-20261115-08','a9a90231-5e5a-40e8-a691-ba52883693fb');
/*!40000 ALTER TABLE `incidents_vote` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-07 16:02:57
