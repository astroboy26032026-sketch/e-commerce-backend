-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: hivio
-- ------------------------------------------------------
-- Server version	10.4.32-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `brand`
--

DROP TABLE IF EXISTS `brand`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `brand` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `logo` varchar(100) DEFAULT NULL,
  `slug` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `slug` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `brand`
--

LOCK TABLES `brand` WRITE;
/*!40000 ALTER TABLE `brand` DISABLE KEYS */;
INSERT INTO `brand` VALUES (1,'Sony',NULL,'sony'),(2,'Sennheiser',NULL,'sennheiser'),(3,'Bose',NULL,'bose'),(4,'Audio-Technica',NULL,'audio-technica'),(5,'Marshall',NULL,'marshall'),(6,'FiiO',NULL,'fiio'),(7,'Topping',NULL,'topping'),(8,'Shure',NULL,'shure'),(9,'Beyerdynamic',NULL,'beyerdynamic'),(10,'JBL',NULL,'jbl');
/*!40000 ALTER TABLE `brand` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `category`
--

DROP TABLE IF EXISTS `category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `category` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `parentId` int(11) DEFAULT NULL,
  `title` varchar(100) NOT NULL,
  `image` varchar(100) DEFAULT NULL,
  `slug` varchar(100) NOT NULL,
  `status` enum('active','inactive') DEFAULT 'active',
  PRIMARY KEY (`id`),
  UNIQUE KEY `slug` (`slug`),
  KEY `parentId` (`parentId`),
  CONSTRAINT `category_ibfk_1` FOREIGN KEY (`parentId`) REFERENCES `category` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `category`
--

LOCK TABLES `category` WRITE;
/*!40000 ALTER TABLE `category` DISABLE KEYS */;
INSERT INTO `category` VALUES (1,NULL,'Tai Nghe','http://localhost:5000/images/cat-headphones.jpg','tai-nghe','active'),(2,NULL,'Loa','http://localhost:5000/images/cat-speakers.jpg','loa','active'),(3,NULL,'Ampli & DAC','http://localhost:5000/images/cat-ampli.jpg','ampli-dac','active'),(4,NULL,'Đầu Phát','http://localhost:5000/images/cat-player.jpg','dau-phat','active'),(5,NULL,'Phụ Kiện','http://localhost:5000/images/cat-accessories.jpg','phu-kien','active'),(6,1,'Tai Nghe Over-Ear','http://localhost:5000/images/cat-overear.jpg','tai-nghe-over-ear','active'),(7,1,'Tai Nghe In-Ear','http://localhost:5000/images/cat-inear.jpg','tai-nghe-in-ear','active'),(8,2,'Loa Bookshelf','http://localhost:5000/images/cat-bookshelf.jpg','loa-bookshelf','active'),(9,2,'Loa Bluetooth','http://localhost:5000/images/cat-bluetooth.jpg','loa-bluetooth','active');
/*!40000 ALTER TABLE `category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `coupons`
--

DROP TABLE IF EXISTS `coupons`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `coupons` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL,
  `logo` varchar(255) DEFAULT NULL,
  `coupon_code` varchar(255) NOT NULL,
  `end_time` datetime DEFAULT NULL,
  `discount_percentage` int(11) DEFAULT NULL,
  `minimum_amount` decimal(10,2) DEFAULT NULL,
  `product_type` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `coupons`
--

LOCK TABLES `coupons` WRITE;
/*!40000 ALTER TABLE `coupons` DISABLE KEYS */;
INSERT INTO `coupons` VALUES (1,'Ưu đãi Tai Nghe','http://localhost:5000/images/coupon-headphone.jpg','HIFI2026','2026-12-31 23:59:59',10,3000000.00,'electronics'),(2,'Mùa Hè Sôi Động','http://localhost:5000/images/coupon-speaker.jpg','SUMMER26','2026-09-30 23:59:59',8,2000000.00,'electronics'),(3,'Loa Marshall Giảm Giá','http://localhost:5000/images/coupon-marshall.jpg','MARSHALL15','2026-06-30 23:59:59',15,5000000.00,'electronics'),(4,'Audiophile Choice','http://localhost:5000/images/coupon-audiophile.jpg','AUDIO50','2026-12-01 23:59:59',12,8000000.00,'electronics');
/*!40000 ALTER TABLE `coupons` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `orders` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `amount` decimal(10,2) NOT NULL,
  `payment_intent_id` varchar(255) NOT NULL,
  `products` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`products`)),
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `username` varchar(100) DEFAULT NULL,
  `company` varchar(100) DEFAULT NULL,
  `state` varchar(100) DEFAULT NULL,
  `country` varchar(100) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `zip_code` varchar(20) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `order_note` text DEFAULT NULL,
  `shipCost` decimal(10,2) NOT NULL DEFAULT 20.00,
  `user_id` varchar(255) NOT NULL,
  `status` enum('pending','processing','shipped','delivered','canceled') NOT NULL DEFAULT 'pending',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (12,50.00,'pi_3Pusf5JWEJo3HTKk15QglodM','[{\"id\": 3, \"img\": \"1720581564013-3646-product-3.jpg\", \"price\": 30, \"title\": \"Marshmallow Candy White\", \"orderQuantity\": 1, \"quantityAvailable\": 30}]','2024-09-03 09:08:30','2024-09-04 12:04:58','Jon Doe','theme_pure','sunamganj','bd','Dhaka','Sunamganj','1234','01627815507','naim.themepure@gmail.com',NULL,20.00,'1','pending'),(13,50.00,'pi_3PusjOJWEJo3HTKk0XdHSo7n','[{\"id\": 3, \"img\": \"1720581564013-3646-product-3.jpg\", \"price\": 30, \"title\": \"Marshmallow Candy White\", \"orderQuantity\": 1, \"quantityAvailable\": 30}]','2024-09-03 09:09:35','2024-09-04 12:05:02','Jon Doe','theme_pure','sunamganj','bd','Dhaka','Sunamganj','1234','01627815507','naim.themepure@gmail.com','test',20.00,'1','pending'),(14,50.00,'pi_3PusvUJWEJo3HTKk1b2rhdIB','[{\"id\": 3, \"img\": \"1720581564013-3646-product-3.jpg\", \"price\": 30, \"title\": \"Marshmallow Candy White\", \"orderQuantity\": 1, \"quantityAvailable\": 30}]','2024-09-03 09:22:10','2024-09-08 04:58:13','Jon Doe','theme_pure','sunamganj','bd','Dhaka','Sunamganj','1234','01627815507','naim.themepure@gmail.com',NULL,20.00,'7','pending'),(15,100.00,'pi_3PuA4YJWEJo3HTKk1508yCgC_secret_CL2goO5oL4e1BgOvmxcGdgTnp','{\"name\": \"ahmed\"}','2024-09-03 10:39:40','2024-09-04 12:05:11','naim','test','bd','bd','bd','bd',NULL,'12345','naim.themepure@gmail.com',NULL,20.00,'1','pending'),(16,810.00,'pi_3PvI1lJWEJo3HTKk01G5iw9g','[{\"id\": 3, \"img\": \"1720581564013-3646-product-3.jpg\", \"price\": 30, \"title\": \"Marshmallow Candy White\", \"orderQuantity\": 1, \"quantityAvailable\": 30}, {\"id\": 4, \"img\": \"1720583234404-4018-product-4.jpg\", \"price\": 190, \"title\": \"Raw Meat on White\", \"orderQuantity\": 4, \"quantityAvailable\": 35}]','2024-09-04 12:10:17','2024-09-04 12:10:17','Jon Doe','theme_pure','sunamganj','bd','Dhaka','Sunamganj','1234','01627815507','naim.themepure@gmail.com',NULL,20.00,'5','pending'),(17,80.00,'pi_3PvIU6JWEJo3HTKk0ibAyjDe','[{\"id\": 2, \"img\": \"1720502516622-3449-product-2.jpg\", \"price\": 60, \"title\": \"Grapefruit fun facts\", \"orderQuantity\": 1, \"quantityAvailable\": 40}]','2024-09-04 12:39:20','2024-09-04 12:39:20','Jon Doe','theme_pure','sunamganj','bd','Dhaka','Sunamganj','1234','01627815507','naim.themepure@gmail.com',NULL,20.00,'5','pending'),(18,210.00,'pi_3PxPYsJWEJo3HTKk1w2ZPSGv','[{\"id\": 4, \"img\": \"1720583234404-4018-product-4.jpg\", \"price\": 190, \"title\": \"Raw Meat on White\", \"orderQuantity\": 1, \"quantityAvailable\": 35}]','2024-09-10 08:37:29','2024-09-10 08:37:29','Naim Ahmed Ahmed','theme_pure','Sunamganj','bd','Dhaka','Sunamganj','1234','01627815507','na2359034@gmail.com','Test',20.00,'5','pending'),(19,210.00,'pi_3PxQ7NJWEJo3HTKk0ZHcqmXg','[{\"id\": 4, \"img\": \"1720583234404-4018-product-4.jpg\", \"price\": 190, \"title\": \"Raw Meat on White\", \"orderQuantity\": 1, \"quantityAvailable\": 35}]','2024-09-10 09:12:42','2024-09-10 09:12:42','Admin Ahmed','theme_pure','Sunamganj','bd','Dhaka','Sunamganj','1234','01627815507','admin@gmail.com',NULL,20.00,'8','pending');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product`
--

DROP TABLE IF EXISTS `product`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `product` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `stock` int(11) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `discount` decimal(5,2) DEFAULT 0.00,
  `final_price` decimal(10,2) NOT NULL,
  `category_id` int(11) NOT NULL,
  `brand_id` int(11) NOT NULL,
  `sku` varchar(50) NOT NULL,
  `slug` varchar(150) NOT NULL,
  `parent_category_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `category_id` (`category_id`),
  KEY `brand_id` (`brand_id`),
  KEY `fk_parent_category` (`parent_category_id`),
  CONSTRAINT `fk_parent_category` FOREIGN KEY (`parent_category_id`) REFERENCES `category` (`id`),
  CONSTRAINT `product_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `category` (`id`),
  CONSTRAINT `product_ibfk_2` FOREIGN KEY (`brand_id`) REFERENCES `brand` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product`
--

LOCK TABLES `product` WRITE;
/*!40000 ALTER TABLE `product` DISABLE KEYS */;
INSERT INTO `product` VALUES (1,'Sony WH-1000XM5','Tai nghe chống ồn hàng đầu thế giới với driver 30mm, chip V1 tích hợp, chống ồn chủ động tự động tối ưu. Pin 30 giờ, sạc nhanh 3 phút cho 3 giờ nghe. Thiết kế nhẹ chỉ 250g với đệm da mềm siêu thoải mái. Hỗ trợ LDAC Hi-Res Audio, multipoint kết nối 2 thiết bị cùng lúc.',8490000.00,30,'http://localhost:5000/images/product-001.jpg',5.00,8065500.00,6,1,'SNY-WH1000XM5','sony-wh-1000xm5',1),(2,'Sennheiser HD 660S2','Tai nghe audiophile open-back với driver 42mm mới, trở kháng 300 Ohm. Âm thanh tự nhiên, chi tiết và rộng rãi. Đệm tai nhung cao cấp, headband bọc da. Cáp đi kèm jack 6.35mm và 4.4mm balanced. Lý tưởng cho nghe nhạc tại nhà với DAC/Amp chất lượng.',12900000.00,15,'http://localhost:5000/images/product-002.jpg',0.00,12900000.00,6,2,'SEN-HD660S2','sennheiser-hd-660s2',1),(3,'Audio-Technica ATH-M50x','Tai nghe studio chuyên nghiệp với driver 45mm, dải tần 15-28000Hz. Thiết kế gập xoay 90 độ, đệm tai bọc da dày dặn. Đi kèm 3 dây cáp có thể tháo rời (thẳng 1.2m, thẳng 3m, xoắn). Chuẩn âm thanh phòng thu được DJ và kỹ sư âm thanh tin dùng.',3290000.00,45,'http://localhost:5000/images/product-003.jpg',0.00,3290000.00,6,4,'AT-ATHM50X','audio-technica-ath-m50x',1),(4,'Marshall Stanmore III','Loa Bluetooth cao cấp với 3 ampli class D (15W x2 treble + 50W bass). Bluetooth 5.2, hỗ trợ aptX HD. Thiết kế iconic retro với núm vặn analog. Kết nối đa dạng: Bluetooth, RCA, 3.5mm. Công suất mạnh mẽ cho không gian lên đến 40m2.',9990000.00,20,'http://localhost:5000/images/product-004.jpg',8.00,9190800.00,9,5,'MAR-STAN3','marshall-stanmore-iii',2),(5,'Bose SoundLink Flex','Loa Bluetooth di động chống nước IP67. Công nghệ PositionIQ tự điều chỉnh âm thanh theo hướng đặt. Pin 12 giờ, sạc USB-C. Thiết kế nhỏ gọn, chắc chắn với móc treo tiện lợi. Bass sâu ấn tượng trong thân hình nhỏ gọn.',3490000.00,50,'http://localhost:5000/images/product-005.jpg',0.00,3490000.00,9,3,'BOSE-SLFLEX','bose-soundlink-flex',2),(6,'Sony WF-1000XM5','True wireless chống ồn nhỏ gọn nhất thế giới. Driver 8.4mm, chip V2, LDAC Hi-Res Audio. Chống ồn chủ động tự động tối ưu theo môi trường. Pin 8 giờ (24 giờ với hộp sạc). Chống nước IPX4, speak-to-chat tự động tạm dừng nhạc khi nói chuyện.',6490000.00,35,'http://localhost:5000/images/product-006.jpg',0.00,6490000.00,7,1,'SNY-WF1000XM5','sony-wf-1000xm5',1),(7,'Sennheiser IE 600','In-ear monitor audiophile cao cấp, vỏ hợp kim ZR01 amorphous. Driver 7mm TrueResponse độc quyền. Âm thanh chi tiết, tự nhiên với dải tần rộng. Đi kèm nhiều size ear tip foam và silicone. Cáp MMCX có thể thay thế, tương thích balanced 4.4mm.',15900000.00,10,'http://localhost:5000/images/product-007.jpg',0.00,15900000.00,7,2,'SEN-IE600','sennheiser-ie-600',1),(8,'FiiO K7 DAC/Amp','Desktop DAC/Amp với chip AK4493SEQ x2, giải mã DSD512 và PCM 768kHz/32bit. Công suất 2000mW tại 32 Ohm. Hỗ trợ USB, optical, coaxial, RCA line-in. Ngõ ra 6.35mm single-ended và 4.4mm balanced. Thiết kế desktop chắc chắn với núm volume analog.',4990000.00,20,'http://localhost:5000/images/product-008.jpg',0.00,4990000.00,3,1,'FIIO-K7','fiio-k7-dac-amp',3),(9,'Topping DX5','DAC/Amp hi-res với chip ESS ES9068AS. Hỗ trợ MQA 8x, DSD512, PCM 768kHz. Công suất 1400mW tại 32 Ohm. Màn hình OLED hiển thị thông số. Ngõ ra 6.35mm và 4.4mm balanced. Điều khiển từ xa đi kèm. Thiết kế compact thanh lịch.',7490000.00,12,'http://localhost:5000/images/product-009.jpg',10.00,6741000.00,3,1,'TOP-DX5','topping-dx5',3),(10,'Sony NW-A306 Walkman','Máy nghe nhạc Hi-Res với Android 12, chip S-Master HX. Hỗ trợ DSD native, LDAC, aptX HD. Màn hình cảm ứng 3.6 inch. Pin 36 giờ. Bộ nhớ 32GB, mở rộng microSD. Tương thích Spotify, Apple Music và các app streaming.',5990000.00,18,'http://localhost:5000/images/product-010.jpg',0.00,5990000.00,4,1,'SNY-NWA306','sony-nw-a306-walkman',4),(11,'Dây cáp Balanced 4.4mm','Cáp nâng cấp OCC mạ bạc 8 lõi, jack 4.4mm balanced. Tương thích MMCX/2-pin 0.78mm. Dài 1.2m, mềm mại không xoắn. Cải thiện rõ rệt soundstage và độ phân giải. Jack mạ vàng 24K chống oxy hóa.',1290000.00,40,'http://localhost:5000/images/product-011.jpg',0.00,1290000.00,5,1,'ACC-CAB44','day-cap-balanced-4-4mm',5),(13,'Marshall Acton III','Loa Bluetooth nhỏ gọn với 3 ampli class D tổng 60W. Bluetooth 5.2. Thiết kế iconic Marshall với núm vặn treble, bass. Kích thước nhỏ phù hợp bàn làm việc. Âm thanh mạnh mẽ, rõ ràng cho không gian nhỏ đến trung bình.',6490000.00,25,'http://localhost:5000/images/product-013.jpg',0.00,6490000.00,9,5,'MAR-ACT3','marshall-acton-iii',2),(14,'Bose QuietComfort Ultra','Tai nghe chống ồn flagship với Immersive Audio (Dolby Atmos). CustomTune cá nhân hóa âm thanh theo hình dạng tai. Pin 24 giờ, chống ồn tốt nhất phân khúc. Thiết kế thoải mái đeo cả ngày, đệm tai protein leather cao cấp. Hỗ trợ aptX Adaptive.',9990000.00,22,'http://localhost:5000/images/product-014.jpg',5.00,9490500.00,6,3,'BOSE-QCULT','bose-quietcomfort-ultra',1),(15,'Shure SE846','Tai nghe in-ear cao cấp 4 driver với âm thanh chi tiết vượt trội, cách âm tuyệt hảo và khả năng tùy chỉnh âm thanh linh hoạt.',22900000.00,15,'http://localhost:5000/images/product-015.jpg',0.00,22900000.00,7,8,'SHURE-SE846','shure-se846',1),(16,'Beyerdynamic DT 1990 Pro','Tai nghe open-back chuyên nghiệp dành cho mixing và mastering, âm thanh trung thực với driver Tesla 250 Ohm.',13500000.00,20,'http://localhost:5000/images/product-016.jpg',5.00,12825000.00,6,9,'BEYER-DT1990','beyerdynamic-dt-1990-pro',1),(17,'JBL Charge 5','Loa bluetooth chống nước IP67 với thời lượng pin 20 giờ, âm bass mạnh mẽ và tính năng Powerbank.',3690000.00,50,'http://localhost:5000/images/product-017.jpg',0.00,3690000.00,9,10,'JBL-CHARGE5','jbl-charge-5',2),(18,'FiiO M11S','Máy nghe nhạc Hi-Res Audio với chip Snapdragon 660, màn hình 5.0 inch, hỗ trợ streaming và Bluetooth 5.0.',8990000.00,12,'http://localhost:5000/images/product-018.jpg',0.00,8990000.00,4,6,'FIIO-M11S','fiio-m11s',4),(19,'Topping A90 Discrete','Headphone amplifier fully balanced class A/AB với thiết kế discrete, công suất 7600mW, THD cực thấp.',11900000.00,10,'http://localhost:5000/images/product-019.jpg',10.00,10710000.00,3,7,'TOP-A90D','topping-a90-discrete',3),(20,'Sony MDR-Z1R','Tai nghe over-ear flagship với driver 70mm Magnesium Dome, âm thanh Hi-Res và thiết kế premium.',35900000.00,8,'http://localhost:5000/images/product-020.jpg',0.00,35900000.00,6,1,'SONY-Z1R','sony-mdr-z1r',1),(21,'Marshall Emberton II','Loa bluetooth nhỏ gọn với True Stereophonic, chống nước IP67, pin 30 giờ và thiết kế iconic.',3290000.00,40,'http://localhost:5000/images/product-021.jpg',0.00,3290000.00,9,5,'MARSH-EMB2','marshall-emberton-ii',2),(22,'Sennheiser Momentum 4','Tai nghe over-ear wireless với ANC thích ứng, pin 60 giờ, âm thanh audiophile và thiết kế sang trọng.',8490000.00,25,'http://localhost:5000/images/product-022.jpg',8.00,7810800.00,6,2,'SENN-MOM4','sennheiser-momentum-4',1),(23,'Bose SoundLink Max','Loa bluetooth di động với âm thanh Spatial Audio, bass sâu, chống nước IP67 và pin 20 giờ.',5990000.00,30,'http://localhost:5000/images/product-023.jpg',0.00,5990000.00,9,3,'BOSE-SLMAX','bose-soundlink-max',2),(24,'Audio-Technica ATH-R70x','Tai nghe open-back reference chuyên nghiệp với driver True Motion 45mm, trọng lượng siêu nhẹ 210g.',7990000.00,18,'http://localhost:5000/images/product-024.jpg',0.00,7990000.00,6,4,'AT-R70X','audio-technica-ath-r70x',1);
/*!40000 ALTER TABLE `product` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `before_product_insert` BEFORE INSERT ON `product` FOR EACH ROW BEGIN
    SET NEW.final_price = NEW.price - (NEW.price * NEW.discount / 100);
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `ratings`
--

DROP TABLE IF EXISTS `ratings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ratings` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `product_id` int(11) NOT NULL,
  `rating` int(11) NOT NULL,
  `review` text DEFAULT NULL,
  `rating_date` date NOT NULL,
  `user_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `product_id` (`product_id`),
  KEY `fk_user_id` (`user_id`),
  CONSTRAINT `fk_user_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  CONSTRAINT `ratings_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `product` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ratings`
--

LOCK TABLES `ratings` WRITE;
/*!40000 ALTER TABLE `ratings` DISABLE KEYS */;
INSERT INTO `ratings` VALUES (1,1,4,'Good product','2024-07-01',1),(2,1,5,'Excellent product','2024-07-02',1),(3,2,3,'Average product','2024-07-01',1),(4,3,5,'Great product','2024-07-03',1),(5,4,2,'Not satisfied','2024-07-04',1),(6,1,4,'Very good product','2024-07-05',1),(7,2,4,'Good value for money','2024-07-05',1),(10,2,5,'Nice','2024-09-04',5);
/*!40000 ALTER TABLE `ratings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sales`
--

DROP TABLE IF EXISTS `sales`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sales` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `sale_date` date NOT NULL,
  PRIMARY KEY (`id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `sales_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `product` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sales`
--

LOCK TABLES `sales` WRITE;
/*!40000 ALTER TABLE `sales` DISABLE KEYS */;
INSERT INTO `sales` VALUES (1,1,10,'2024-07-01'),(2,1,5,'2024-07-02'),(3,2,8,'2024-07-01'),(4,3,15,'2024-07-03'),(5,4,3,'2024-07-04'),(6,1,2,'2024-07-05'),(7,2,6,'2024-07-05');
/*!40000 ALTER TABLE `sales` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_sales_insert` AFTER INSERT ON `sales` FOR EACH ROW BEGIN
    UPDATE product
    SET stock = stock - NEW.quantity
    WHERE id = NEW.product_id;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','user') DEFAULT 'user',
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `phone` varchar(20) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `bio` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Naim','naim.themepure@gmail.com','$2b$10$8pVu7JCPl7X0TwfkTEvrlOwQrixO2HySHbdtQCyXM0zX0CnyX1LtW','user','2024-08-26 05:40:59',NULL,NULL,NULL),(5,'Naim Ahmed','na2359034@gmail.com','$2b$10$hkHqNK6RqwaMO6tg/25Xw.4lp4gZKNLE4BbGlxPM6W/lvYfDlq98u','user','2024-08-26 09:31:31','01627815507','3304 Randall Drive','Hi there, this is my bio...'),(6,'naim','naim.themepure2@gmail.com','$2b$10$988u/GdU9nnIC65eLmJqDuuf52gI0N1J8j40AxjPiqzo9/pPiXHTa','user','2024-08-26 10:24:06',NULL,NULL,NULL),(7,'Naim','naim.themepure3@gmail.com','$2b$10$NcSCsAfLiE7I0Tum5TLQx.lyCQo0hQHb2SWCfkAUZvuOWVfN7aBGu','user','2024-08-27 09:21:21',NULL,NULL,NULL),(8,'Admin','admin@gmail.com','$2b$10$p357wmZWRxiXXAYD.3qtjeJuLivBlQIHf0tjwS/6RrpMz/fEOQERC','user','2024-09-10 08:57:19',NULL,NULL,NULL),(10,'Quan','allthing3591@gmail.com','$2b$10$ZfSIah0Q9GzXwcGylrLheOfXRUe2Op521jVSJQjFASmnhakGgnYJK','user','2026-03-28 14:35:50',NULL,NULL,NULL),(11,'Dang Minh Quan','admin12345@gmail.com','$2b$10$sn3/Cok0QKcjpZIi4lWvC.dVY9a2X5yRrZivQEgZWJigMVWdod/Wu','user','2026-03-28 14:37:10',NULL,NULL,NULL);
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'hivio'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-03-30  1:53:35
