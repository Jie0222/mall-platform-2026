-- MySQL dump 10.13  Distrib 8.0.46, for Linux (x86_64)
--
-- Host: localhost    Database: crmeb_simple
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Table structure for table `eb_activity_style`
--

DROP TABLE IF EXISTS `eb_activity_style`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_activity_style` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `name` varchar(255) DEFAULT NULL COMMENT '样式名称',
  `status` tinyint(1) DEFAULT NULL COMMENT '状态',
  `pic_url` varchar(255) DEFAULT NULL COMMENT '图片地址',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `is_del` tinyint(1) DEFAULT NULL COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='活动样式表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_activity_style`
--

LOCK TABLES `eb_activity_style` WRITE;
/*!40000 ALTER TABLE `eb_activity_style` DISABLE KEYS */;
/*!40000 ALTER TABLE `eb_activity_style` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_article`
--

DROP TABLE IF EXISTS `eb_article`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_article` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `cid` int DEFAULT NULL COMMENT '分类ID',
  `title` varchar(255) DEFAULT NULL COMMENT '文章标题',
  `author` varchar(255) DEFAULT NULL COMMENT '作者',
  `image_url_input` varchar(255) DEFAULT NULL COMMENT '封面图',
  `content` text COMMENT '文章内容',
  `synopsis` varchar(255) DEFAULT NULL COMMENT '文章简介',
  `share_title` varchar(255) DEFAULT NULL COMMENT '分享标题',
  `share_synopsis` varchar(255) DEFAULT NULL COMMENT '分享简介',
  `visit` int DEFAULT NULL COMMENT '浏览次数',
  `sort` int DEFAULT NULL COMMENT '排序',
  `url` varchar(255) DEFAULT NULL COMMENT '原文链接',
  `status` tinyint(1) DEFAULT NULL COMMENT '状态',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `is_del` tinyint(1) DEFAULT NULL COMMENT '是否删除',
  `hide` tinyint(1) DEFAULT NULL COMMENT '是否隐藏',
  `admin_id` int DEFAULT NULL COMMENT '管理员ID',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='文章管理表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_article`
--

LOCK TABLES `eb_article` WRITE;
/*!40000 ALTER TABLE `eb_article` DISABLE KEYS */;
/*!40000 ALTER TABLE `eb_article` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_article_category`
--

DROP TABLE IF EXISTS `eb_article_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_article_category` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `pid` int DEFAULT NULL COMMENT '父级ID',
  `title` varchar(255) DEFAULT NULL COMMENT '分类标题',
  `status` tinyint(1) DEFAULT NULL COMMENT '状态',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `is_del` tinyint(1) DEFAULT NULL COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='文章分类表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_article_category`
--

LOCK TABLES `eb_article_category` WRITE;
/*!40000 ALTER TABLE `eb_article_category` DISABLE KEYS */;
/*!40000 ALTER TABLE `eb_article_category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_category`
--

DROP TABLE IF EXISTS `eb_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_category` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `pid` int DEFAULT NULL COMMENT '父级ID',
  `name` varchar(255) DEFAULT NULL COMMENT '分类名称',
  `path` varchar(255) DEFAULT NULL COMMENT '路径',
  `sort` int DEFAULT NULL COMMENT '排序',
  `level` int DEFAULT NULL COMMENT '等级',
  `type` int DEFAULT NULL COMMENT '类型',
  `url` varchar(255) DEFAULT NULL COMMENT '链接',
  `status` tinyint(1) DEFAULT NULL COMMENT '状态',
  `extras` varchar(255) DEFAULT NULL COMMENT '扩展信息',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `is_del` tinyint(1) DEFAULT NULL COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='分类表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_category`
--

LOCK TABLES `eb_category` WRITE;
/*!40000 ALTER TABLE `eb_category` DISABLE KEYS */;
INSERT INTO `eb_category` VALUES (1,0,'数码电器','/1',10,1,1,'',1,'','2020-01-01 00:00:00','2020-01-01 00:00:00',0),(2,0,'服饰鞋包','/2',20,1,1,'',1,'','2020-01-01 00:00:00','2020-01-01 00:00:00',0),(3,0,'美妆个护','/3',30,1,1,'',1,'','2020-01-01 00:00:00','2020-01-01 00:00:00',0),(4,0,'食品生鲜','/4',40,1,1,'',1,'','2020-01-01 00:00:00','2020-01-01 00:00:00',0),(5,0,'家居家装','/5',50,1,1,'',1,'','2020-01-01 00:00:00','2020-01-01 00:00:00',0);
/*!40000 ALTER TABLE `eb_category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_copyright`
--

DROP TABLE IF EXISTS `eb_copyright`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_copyright` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `name` varchar(255) DEFAULT NULL COMMENT '版权名称',
  `value` text COMMENT '版权内容',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `is_del` tinyint(1) DEFAULT NULL COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='版权信息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_copyright`
--

LOCK TABLES `eb_copyright` WRITE;
/*!40000 ALTER TABLE `eb_copyright` DISABLE KEYS */;
/*!40000 ALTER TABLE `eb_copyright` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_express`
--

DROP TABLE IF EXISTS `eb_express`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_express` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `code` varchar(255) DEFAULT NULL COMMENT '快递公司编码',
  `name` varchar(255) DEFAULT NULL COMMENT '快递公司名称',
  `partner_id` int DEFAULT NULL COMMENT '合作ID',
  `partner_key` varchar(255) DEFAULT NULL COMMENT '合作密钥',
  `type` int DEFAULT NULL COMMENT '类型',
  `status` tinyint(1) DEFAULT NULL COMMENT '状态',
  `is_show` tinyint(1) DEFAULT '1' COMMENT '是否显示',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `is_del` tinyint(1) DEFAULT NULL COMMENT '是否删除',
  `sort` int DEFAULT NULL COMMENT '排序',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='快递公司表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_express`
--

LOCK TABLES `eb_express` WRITE;
/*!40000 ALTER TABLE `eb_express` DISABLE KEYS */;
INSERT INTO `eb_express` VALUES (1,'SF','顺丰速运',0,'',1,1,1,'2020-01-01 00:00:00','2020-01-01 00:00:00',0,10),(2,'STO','申通快递',0,'',1,1,1,'2020-01-01 00:00:00','2020-01-01 00:00:00',0,20),(3,'YTO','圆通速递',0,'',1,1,1,'2020-01-01 00:00:00','2020-01-01 00:00:00',0,30),(4,'ZTO','中通快递',0,'',1,1,1,'2020-01-01 00:00:00','2020-01-01 00:00:00',0,40),(5,'YD','韵达快递',0,'',1,1,1,'2020-01-01 00:00:00','2020-01-01 00:00:00',0,50);
/*!40000 ALTER TABLE `eb_express` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_funds_monitor`
--

DROP TABLE IF EXISTS `eb_funds_monitor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_funds_monitor` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `type` int DEFAULT NULL COMMENT '类型',
  `price` decimal(10,2) DEFAULT NULL COMMENT '金额',
  `income` decimal(10,2) DEFAULT NULL COMMENT '收入',
  `pay` decimal(10,2) DEFAULT NULL COMMENT '支出',
  `status` int DEFAULT NULL COMMENT '状态',
  `mark` varchar(255) DEFAULT NULL COMMENT '备注',
  `is_del` tinyint(1) DEFAULT NULL COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='资金监控表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_funds_monitor`
--

LOCK TABLES `eb_funds_monitor` WRITE;
/*!40000 ALTER TABLE `eb_funds_monitor` DISABLE KEYS */;
/*!40000 ALTER TABLE `eb_funds_monitor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_page_diy`
--

DROP TABLE IF EXISTS `eb_page_diy`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_page_diy` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `name` varchar(255) DEFAULT NULL COMMENT '页面名称',
  `value` text COMMENT '页面内容',
  `type` int DEFAULT NULL COMMENT '类型',
  `status` tinyint(1) DEFAULT NULL COMMENT '状态',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `is_del` tinyint(1) DEFAULT NULL COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='页面DIY表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_page_diy`
--

LOCK TABLES `eb_page_diy` WRITE;
/*!40000 ALTER TABLE `eb_page_diy` DISABLE KEYS */;
/*!40000 ALTER TABLE `eb_page_diy` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_page_layout`
--

DROP TABLE IF EXISTS `eb_page_layout`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_page_layout` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `name` varchar(255) DEFAULT NULL COMMENT '布局名称',
  `value` text COMMENT '布局内容',
  `status` tinyint(1) DEFAULT NULL COMMENT '状态',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `is_del` tinyint(1) DEFAULT NULL COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='页面布局表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_page_layout`
--

LOCK TABLES `eb_page_layout` WRITE;
/*!40000 ALTER TABLE `eb_page_layout` DISABLE KEYS */;
/*!40000 ALTER TABLE `eb_page_layout` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_retail_shop`
--

DROP TABLE IF EXISTS `eb_retail_shop`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_retail_shop` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `uid` int DEFAULT NULL COMMENT '用户ID',
  `spread_uid` int DEFAULT NULL COMMENT '推广人ID',
  `spread_count` int DEFAULT NULL COMMENT '推广数量',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `is_del` tinyint(1) DEFAULT NULL COMMENT '是否删除',
  `status` tinyint(1) DEFAULT NULL COMMENT '状态',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='推广分销表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_retail_shop`
--

LOCK TABLES `eb_retail_shop` WRITE;
/*!40000 ALTER TABLE `eb_retail_shop` DISABLE KEYS */;
/*!40000 ALTER TABLE `eb_retail_shop` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_schedule_job`
--

DROP TABLE IF EXISTS `eb_schedule_job`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_schedule_job` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `bean_name` varchar(255) DEFAULT NULL COMMENT 'bean名称',
  `method_name` varchar(255) DEFAULT NULL COMMENT '方法名',
  `params` varchar(255) DEFAULT NULL COMMENT '参数',
  `cron_expression` varchar(255) DEFAULT NULL COMMENT 'cron表达式',
  `status` tinyint(1) DEFAULT NULL COMMENT '状态',
  `remark` varchar(255) DEFAULT NULL COMMENT '备注',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `is_del` tinyint(1) DEFAULT NULL COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='定时任务表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_schedule_job`
--

LOCK TABLES `eb_schedule_job` WRITE;
/*!40000 ALTER TABLE `eb_schedule_job` DISABLE KEYS */;
/*!40000 ALTER TABLE `eb_schedule_job` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_shipping_templates`
--

DROP TABLE IF EXISTS `eb_shipping_templates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_shipping_templates` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `name` varchar(255) DEFAULT NULL COMMENT '模板名称',
  `type` int DEFAULT NULL COMMENT '计费方式',
  `app_id` int DEFAULT NULL COMMENT '应用ID',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `is_del` tinyint(1) DEFAULT NULL COMMENT '是否删除',
  `sort` int DEFAULT NULL COMMENT '排序',
  `region_info` text COMMENT '区域信息',
  `free_info` text COMMENT '免费信息',
  `appoint` tinyint(1) DEFAULT NULL COMMENT '是否指定',
  `appoint_time` int DEFAULT NULL COMMENT '指定时间',
  `data_val` varchar(255) DEFAULT NULL COMMENT '数据值',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='运费模板表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_shipping_templates`
--

LOCK TABLES `eb_shipping_templates` WRITE;
/*!40000 ALTER TABLE `eb_shipping_templates` DISABLE KEYS */;
/*!40000 ALTER TABLE `eb_shipping_templates` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_shipping_templates_free`
--

DROP TABLE IF EXISTS `eb_shipping_templates_free`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_shipping_templates_free` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `province_id` int DEFAULT NULL COMMENT '省份ID',
  `temp_id` int DEFAULT NULL COMMENT '模板ID',
  `city_id` int DEFAULT NULL COMMENT '城市ID',
  `number` int DEFAULT NULL COMMENT '数量',
  `price` decimal(10,2) DEFAULT NULL COMMENT '价格',
  `type` int DEFAULT NULL COMMENT '类型',
  `uniqid` varchar(255) DEFAULT NULL COMMENT '唯一标识',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='运费模板免费区域表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_shipping_templates_free`
--

LOCK TABLES `eb_shipping_templates_free` WRITE;
/*!40000 ALTER TABLE `eb_shipping_templates_free` DISABLE KEYS */;
/*!40000 ALTER TABLE `eb_shipping_templates_free` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_shipping_templates_region`
--

DROP TABLE IF EXISTS `eb_shipping_templates_region`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_shipping_templates_region` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `province_id` int DEFAULT NULL COMMENT '省份ID',
  `temp_id` int DEFAULT NULL COMMENT '模板ID',
  `city_id` int DEFAULT NULL COMMENT '城市ID',
  `first` int DEFAULT NULL COMMENT '首件',
  `first_price` decimal(10,2) DEFAULT NULL COMMENT '首件价格',
  `continue_number` int DEFAULT NULL COMMENT '续件',
  `continue_price` decimal(10,2) DEFAULT NULL COMMENT '续件价格',
  `type` int DEFAULT NULL COMMENT '类型',
  `uniqid` varchar(255) DEFAULT NULL COMMENT '唯一标识',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='运费模板区域表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_shipping_templates_region`
--

LOCK TABLES `eb_shipping_templates_region` WRITE;
/*!40000 ALTER TABLE `eb_shipping_templates_region` DISABLE KEYS */;
/*!40000 ALTER TABLE `eb_shipping_templates_region` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_store_bargain`
--

DROP TABLE IF EXISTS `eb_store_bargain`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_store_bargain` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `product_id` int DEFAULT NULL COMMENT '商品ID',
  `title` varchar(255) DEFAULT NULL COMMENT '砍价活动名称',
  `image` varchar(255) DEFAULT NULL COMMENT '主图',
  `images` varchar(255) DEFAULT NULL COMMENT '轮播图',
  `info` text COMMENT '砍价商品简介',
  `price` decimal(10,2) DEFAULT NULL COMMENT '砍价金额',
  `min_price` decimal(10,2) DEFAULT NULL COMMENT '最低价',
  `bargain_num` int DEFAULT NULL COMMENT '砍价次数',
  `people_num` int DEFAULT NULL COMMENT '参与人数',
  `unit_name` varchar(255) DEFAULT NULL COMMENT '单位名',
  `stock` int DEFAULT NULL COMMENT '库存',
  `sales` int DEFAULT NULL COMMENT '销量',
  `sort` int DEFAULT NULL COMMENT '排序',
  `start_time` datetime DEFAULT NULL COMMENT '开始时间',
  `stop_time` datetime DEFAULT NULL COMMENT '结束时间',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `status` tinyint(1) DEFAULT NULL COMMENT '状态',
  `is_del` tinyint(1) DEFAULT NULL COMMENT '是否删除',
  `is_show` tinyint(1) DEFAULT NULL COMMENT '是否显示',
  `num` int DEFAULT NULL COMMENT '砍价人数',
  `once_num` int DEFAULT NULL COMMENT '单次砍价人数',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='砍价表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_store_bargain`
--

LOCK TABLES `eb_store_bargain` WRITE;
/*!40000 ALTER TABLE `eb_store_bargain` DISABLE KEYS */;
INSERT INTO `eb_store_bargain` VALUES (1,20,'法式迷迭香香水砍价','/products/perfume.jpg','[\"/products/perfume.jpg\"]','法式迷迭香氛围香水50ml',259.00,99.00,3,5,'瓶',20,0,0,'2026-06-30 00:00:00','2026-07-31 23:59:59',NULL,NULL,1,0,1,100,1);
/*!40000 ALTER TABLE `eb_store_bargain` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_store_bargain_user`
--

DROP TABLE IF EXISTS `eb_store_bargain_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_store_bargain_user` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `bargain_id` int DEFAULT NULL COMMENT '砍价ID',
  `uid` int DEFAULT NULL COMMENT '用户ID',
  `order_id` varchar(255) DEFAULT NULL COMMENT '订单ID',
  `price` decimal(10,2) DEFAULT NULL COMMENT '砍价金额',
  `min_price` decimal(10,2) DEFAULT NULL COMMENT '最低价',
  `bargained_price` decimal(10,2) DEFAULT NULL COMMENT '已砍金额',
  `status` int DEFAULT NULL COMMENT '状态',
  `is_del` tinyint(1) DEFAULT NULL COMMENT '是否删除',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='用户参与砍价表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_store_bargain_user`
--

LOCK TABLES `eb_store_bargain_user` WRITE;
/*!40000 ALTER TABLE `eb_store_bargain_user` DISABLE KEYS */;
INSERT INTO `eb_store_bargain_user` VALUES (1,1,1,NULL,259.00,99.00,5.39,1,0,'2026-06-30 10:43:55','2026-06-30 10:43:55');
/*!40000 ALTER TABLE `eb_store_bargain_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_store_bargain_user_help`
--

DROP TABLE IF EXISTS `eb_store_bargain_user_help`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_store_bargain_user_help` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
  `bargain_user_id` int NOT NULL COMMENT '关联的砍价用户记录ID',
  `uid` int NOT NULL COMMENT '帮砍用户ID',
  `cut_price` decimal(10,2) NOT NULL DEFAULT '0.00' COMMENT '本次砍掉金额',
  `is_initiator` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否为发起人自己砍的第一刀：0-否，1-是',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  KEY `idx_bargain_user_id` (`bargain_user_id`),
  KEY `idx_uid` (`uid`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='砍价帮砍记录表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_store_bargain_user_help`
--

LOCK TABLES `eb_store_bargain_user_help` WRITE;
/*!40000 ALTER TABLE `eb_store_bargain_user_help` DISABLE KEYS */;
INSERT INTO `eb_store_bargain_user_help` VALUES (1,1,1,5.39,1,'2026-06-30 10:43:55');
/*!40000 ALTER TABLE `eb_store_bargain_user_help` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_store_cart`
--

DROP TABLE IF EXISTS `eb_store_cart`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_store_cart` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `uid` int DEFAULT NULL COMMENT '用户ID',
  `type` varchar(255) DEFAULT NULL COMMENT '类型',
  `product_id` int DEFAULT NULL COMMENT '商品ID',
  `sku_id` int DEFAULT NULL COMMENT '属性ID',
  `cart_num` int DEFAULT NULL COMMENT '购物车数量',
  `cart_price` decimal(10,2) DEFAULT NULL COMMENT '购物车价格',
  `combination_id` int DEFAULT NULL COMMENT '拼团ID',
  `seckill_id` int DEFAULT NULL COMMENT '秒杀ID',
  `bargain_id` int DEFAULT NULL COMMENT '砍价ID',
  `user_info` text COMMENT '用户信息',
  `is_pay` tinyint(1) DEFAULT NULL COMMENT '是否支付',
  `is_del` tinyint(1) NOT NULL DEFAULT '0',
  `is_new` tinyint(1) DEFAULT NULL COMMENT '是否新购',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_uid_product` (`uid`,`product_id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='购物车表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_store_cart`
--

LOCK TABLES `eb_store_cart` WRITE;
/*!40000 ALTER TABLE `eb_store_cart` DISABLE KEYS */;
INSERT INTO `eb_store_cart` VALUES (1,4,NULL,2,2,1,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,NULL,NULL),(2,4,NULL,2,2,1,NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,NULL,NULL),(9,1,NULL,12,12,1,NULL,NULL,NULL,NULL,NULL,0,0,1,'2026-07-01 06:13:56',NULL);
/*!40000 ALTER TABLE `eb_store_cart` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_store_combination`
--

DROP TABLE IF EXISTS `eb_store_combination`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_store_combination` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `product_id` int DEFAULT NULL COMMENT '商品ID',
  `mer_id` int DEFAULT NULL COMMENT '商户ID',
  `image` varchar(255) DEFAULT NULL COMMENT '主图',
  `images` varchar(255) DEFAULT NULL COMMENT '轮播图',
  `title` varchar(255) DEFAULT NULL COMMENT '拼团名称',
  `attr` varchar(255) DEFAULT NULL COMMENT '属性',
  `people` int DEFAULT NULL COMMENT '拼团人数',
  `paying` int DEFAULT NULL COMMENT '支付人数',
  `info` text COMMENT '拼团商品简介',
  `price` decimal(10,2) DEFAULT NULL COMMENT '价格',
  `product_price` decimal(10,2) DEFAULT NULL COMMENT '商品价格',
  `postage` decimal(10,2) DEFAULT NULL COMMENT '邮费',
  `sales` int DEFAULT NULL COMMENT '销量',
  `stock` int DEFAULT NULL COMMENT '库存',
  `start_time` datetime DEFAULT NULL COMMENT '开始时间',
  `stop_time` datetime DEFAULT NULL COMMENT '结束时间',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `is_show` tinyint(1) DEFAULT NULL COMMENT '是否显示',
  `is_del` tinyint(1) DEFAULT NULL COMMENT '是否删除',
  `unit_name` varchar(255) DEFAULT NULL COMMENT '单位名',
  `sort` int DEFAULT NULL COMMENT '排序',
  `num` int DEFAULT NULL COMMENT '购买数量限制',
  `once_num` int DEFAULT NULL COMMENT '单次购买数量',
  `virtual_sales` int DEFAULT NULL COMMENT '虚拟销量',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='拼团商品表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_store_combination`
--

LOCK TABLES `eb_store_combination` WRITE;
/*!40000 ALTER TABLE `eb_store_combination` DISABLE KEYS */;
INSERT INTO `eb_store_combination` VALUES (1,32,0,'/products/lamp.jpg','[\"/products/lamp.jpg\"]','北欧落地灯客厅卧室','',3,0,'北欧简约落地灯客厅卧室床头氛围灯',199.00,299.00,0.00,0,15,'2026-06-30 00:00:00','2026-07-31 23:59:59',NULL,NULL,1,0,'件',0,100,1,0);
/*!40000 ALTER TABLE `eb_store_combination` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_store_coupon`
--

DROP TABLE IF EXISTS `eb_store_coupon`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_store_coupon` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `title` varchar(255) DEFAULT NULL COMMENT '优惠券名称',
  `coupon_price` decimal(10,2) DEFAULT NULL COMMENT '优惠券面值',
  `use_min_price` decimal(10,2) DEFAULT NULL COMMENT '最低消费',
  `coupon_type` int DEFAULT NULL COMMENT '优惠券类型',
  `type` int DEFAULT NULL COMMENT '类型',
  `product_id` varchar(255) DEFAULT NULL COMMENT '商品ID',
  `category` varchar(255) DEFAULT NULL COMMENT '分类',
  `start_time` datetime DEFAULT NULL COMMENT '开始时间',
  `end_time` datetime DEFAULT NULL COMMENT '结束时间',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `status` tinyint(1) DEFAULT NULL COMMENT '状态',
  `sort` int DEFAULT NULL COMMENT '排序',
  `is_del` tinyint(1) DEFAULT NULL COMMENT '是否删除',
  `receive_type` int DEFAULT NULL COMMENT '领取类型',
  `receive_num` int DEFAULT NULL COMMENT '领取数量',
  `is_permanent` tinyint(1) DEFAULT NULL COMMENT '是否永久',
  `is_full` int DEFAULT NULL COMMENT '是否满减',
  `discount` int DEFAULT NULL COMMENT '折扣',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='优惠券表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_store_coupon`
--

LOCK TABLES `eb_store_coupon` WRITE;
/*!40000 ALTER TABLE `eb_store_coupon` DISABLE KEYS */;
/*!40000 ALTER TABLE `eb_store_coupon` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_store_coupon_user`
--

DROP TABLE IF EXISTS `eb_store_coupon_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_store_coupon_user` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `coupon_id` int DEFAULT NULL COMMENT '优惠券ID',
  `uid` int DEFAULT NULL COMMENT '用户ID',
  `name` varchar(255) DEFAULT NULL COMMENT '优惠券名称',
  `money` decimal(10,2) DEFAULT NULL COMMENT '优惠券面值',
  `min_price` decimal(10,2) DEFAULT NULL COMMENT '最低消费',
  `start_time` datetime DEFAULT NULL COMMENT '开始时间',
  `end_time` datetime DEFAULT NULL COMMENT '结束时间',
  `status` int DEFAULT NULL COMMENT '状态',
  `use_time` datetime DEFAULT NULL COMMENT '使用时间',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `is_del` tinyint(1) DEFAULT NULL COMMENT '是否删除',
  `coupon_type` int DEFAULT NULL COMMENT '优惠券类型',
  `source` int DEFAULT NULL COMMENT '来源',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='优惠券记录表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_store_coupon_user`
--

LOCK TABLES `eb_store_coupon_user` WRITE;
/*!40000 ALTER TABLE `eb_store_coupon_user` DISABLE KEYS */;
/*!40000 ALTER TABLE `eb_store_coupon_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_store_order`
--

DROP TABLE IF EXISTS `eb_store_order`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_store_order` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `order_id` varchar(255) DEFAULT NULL COMMENT '订单号',
  `uid` int DEFAULT NULL COMMENT '用户ID',
  `real_name` varchar(255) DEFAULT NULL COMMENT '收货人姓名',
  `user_phone` varchar(255) DEFAULT NULL COMMENT '收货人电话',
  `cart_id` varchar(255) DEFAULT NULL COMMENT '购物车ID',
  `total_num` int DEFAULT NULL COMMENT '商品总数',
  `total_price` decimal(10,2) DEFAULT NULL COMMENT '商品总价',
  `total_postage` decimal(10,2) DEFAULT NULL COMMENT '邮费总价',
  `pay_price` decimal(10,2) DEFAULT NULL COMMENT '支付金额',
  `pay_postage` decimal(10,2) DEFAULT NULL COMMENT '支付邮费',
  `deduction_price` decimal(10,2) DEFAULT NULL COMMENT '抵扣金额',
  `coupon_id` int DEFAULT NULL COMMENT '优惠券ID',
  `coupon_price` decimal(10,2) DEFAULT NULL COMMENT '优惠券抵扣金额',
  `paid` tinyint(1) DEFAULT NULL COMMENT '是否支付',
  `pay_time` datetime DEFAULT NULL COMMENT '支付时间',
  `pay_type` varchar(255) DEFAULT NULL COMMENT '支付方式',
  `create_timestamp` datetime DEFAULT NULL COMMENT '创建时间戳',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `status` int DEFAULT NULL COMMENT '订单状态',
  `refund_status` int DEFAULT NULL COMMENT '退款状态',
  `refund_reason` varchar(255) DEFAULT NULL COMMENT '退款原因',
  `refund_reason_wap` varchar(255) DEFAULT NULL COMMENT '退款原因wap',
  `refund_reason_wap_explain` varchar(255) DEFAULT NULL COMMENT '退款原因说明',
  `is_del` tinyint(1) NOT NULL DEFAULT '0',
  `shipping_type` int DEFAULT NULL COMMENT '配送方式',
  `delivery_name` varchar(255) DEFAULT NULL COMMENT '快递公司',
  `delivery_code` varchar(255) DEFAULT NULL COMMENT '快递公司编码',
  `delivery_id` varchar(255) DEFAULT NULL COMMENT '快递单号',
  `fiss_time` datetime DEFAULT NULL COMMENT '发货时间',
  `finshtime` datetime DEFAULT NULL COMMENT '完成时间',
  `verify_code` varchar(255) DEFAULT NULL COMMENT '核销码',
  `store_id` int DEFAULT NULL COMMENT '门店ID',
  `remark` varchar(255) DEFAULT NULL COMMENT '订单备注',
  `mer_id` int DEFAULT NULL COMMENT '商户ID',
  `is_mer_check` int DEFAULT NULL COMMENT '商户审核',
  `combination_id` int DEFAULT NULL COMMENT '拼团ID',
  `pink_id` int DEFAULT NULL COMMENT '拼团团长ID',
  `cost` decimal(10,2) DEFAULT NULL COMMENT '成本价',
  `is_channel` int DEFAULT NULL COMMENT '渠道',
  `is_system_del` int DEFAULT NULL COMMENT '系统删除',
  `shipping_code` varchar(255) DEFAULT NULL COMMENT '快递编码',
  `delivery_type` varchar(255) DEFAULT NULL COMMENT '配送类型',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `clone` tinyint(1) DEFAULT NULL COMMENT '是否克隆',
  `pay_integral` int DEFAULT NULL COMMENT '支付积分',
  `refund_integral` int DEFAULT NULL COMMENT '退款积分',
  `refund_price` decimal(10,2) DEFAULT NULL COMMENT '退款金额',
  `refund_reason_time` datetime DEFAULT NULL COMMENT '退款时间',
  `refund_reason_wap_img` varchar(255) DEFAULT NULL COMMENT '退款图片',
  `is_alipay` tinyint(1) DEFAULT NULL COMMENT '是否支付宝支付',
  `verify_status` tinyint(1) DEFAULT NULL COMMENT '核销状态',
  `verify_service_time` datetime DEFAULT NULL COMMENT '核销服务时间',
  `verify_service` varchar(255) DEFAULT NULL COMMENT '核销服务',
  `back_integral` int DEFAULT NULL COMMENT '返还积分',
  `is_remind` tinyint(1) DEFAULT NULL COMMENT '是否提醒',
  `is_refund` tinyint(1) DEFAULT NULL COMMENT '是否退款',
  `paid_price` decimal(10,2) DEFAULT NULL COMMENT '已支付金额',
  PRIMARY KEY (`id`),
  KEY `idx_uid` (`uid`),
  KEY `idx_order_id` (`order_id`),
  KEY `idx_status` (`status`),
  KEY `idx_paid` (`paid`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='订单表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_store_order`
--

LOCK TABLES `eb_store_order` WRITE;
/*!40000 ALTER TABLE `eb_store_order` DISABLE KEYS */;
INSERT INTO `eb_store_order` VALUES (2,'SO178277972687903sx8g',1,'测试用户','13800000000','4',1,29.00,NULL,29.00,NULL,NULL,NULL,NULL,1,'2026-06-30 08:35:35','yue',NULL,'2026-06-30 08:35:27',1,NULL,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),(3,'SO1782819462403hdjh3y',1,'测试用户','13800000000','5,6',3,217.00,NULL,216.50,NULL,NULL,NULL,NULL,0,NULL,'',NULL,'2026-06-30 19:37:43',0,NULL,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'test',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),(4,'SO1782847548981p0xs20',1,'测试用户','13800000000','7,8',3,187.00,NULL,187.00,NULL,NULL,NULL,NULL,0,NULL,'',NULL,'2026-07-01 03:25:49',0,NULL,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `eb_store_order` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_store_order_info`
--

DROP TABLE IF EXISTS `eb_store_order_info`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_store_order_info` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `order_id` varchar(255) DEFAULT NULL COMMENT '订单ID',
  `oid` int DEFAULT NULL COMMENT '订单主键ID',
  `uid` int DEFAULT NULL COMMENT '用户ID',
  `product_id` int DEFAULT NULL COMMENT '商品ID',
  `sku_id` int DEFAULT NULL COMMENT '商品SKU ID',
  `sku` varchar(255) DEFAULT NULL COMMENT '商品属性',
  `cart_num` int DEFAULT NULL COMMENT '购物车数量',
  `true_price` decimal(10,2) DEFAULT NULL COMMENT '真实价格',
  `total_price` decimal(10,2) DEFAULT NULL COMMENT '总价',
  `image` varchar(255) DEFAULT NULL COMMENT '商品主图快照',
  `store_name` varchar(255) DEFAULT NULL COMMENT '商品名称快照',
  `price` decimal(10,2) DEFAULT NULL COMMENT '商品价格快照',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `is_del` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否删除',
  PRIMARY KEY (`id`),
  KEY `idx_order_id` (`order_id`),
  KEY `idx_uid` (`uid`),
  KEY `idx_product_id` (`product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='订单购物详情表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_store_order_info`
--

LOCK TABLES `eb_store_order_info` WRITE;
/*!40000 ALTER TABLE `eb_store_order_info` DISABLE KEYS */;
/*!40000 ALTER TABLE `eb_store_order_info` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_store_order_status`
--

DROP TABLE IF EXISTS `eb_store_order_status`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_store_order_status` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `order_id` varchar(255) DEFAULT NULL COMMENT '订单ID',
  `change_type` varchar(255) DEFAULT NULL COMMENT '操作类型',
  `change_message` varchar(255) DEFAULT NULL COMMENT '操作信息',
  `change_time` datetime DEFAULT NULL COMMENT '操作时间',
  `oid` int DEFAULT NULL COMMENT '订单主键',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='订单操作记录表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_store_order_status`
--

LOCK TABLES `eb_store_order_status` WRITE;
/*!40000 ALTER TABLE `eb_store_order_status` DISABLE KEYS */;
/*!40000 ALTER TABLE `eb_store_order_status` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_store_pay_log`
--

DROP TABLE IF EXISTS `eb_store_pay_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_store_pay_log` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `pay_no` varchar(64) NOT NULL COMMENT '支付流水号（唯一）',
  `order_id` varchar(255) NOT NULL COMMENT '订单号',
  `oid` int DEFAULT NULL COMMENT '订单主键ID',
  `uid` int DEFAULT NULL COMMENT '用户ID',
  `pay_price` decimal(10,2) DEFAULT NULL COMMENT '支付金额',
  `pay_type` varchar(32) DEFAULT NULL COMMENT '支付方式：wechat/alipay/yue/other',
  `trade_no` varchar(128) DEFAULT NULL COMMENT '第三方交易号',
  `status` tinyint(1) NOT NULL DEFAULT '0' COMMENT '支付状态：0待支付 1成功 2失败 3已退款',
  `paid_time` datetime DEFAULT NULL COMMENT '支付完成时间',
  `remark` varchar(255) DEFAULT NULL COMMENT '备注',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `is_del` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否删除',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_pay_no` (`pay_no`),
  KEY `idx_order_id` (`order_id`),
  KEY `idx_uid` (`uid`),
  KEY `idx_trade_no` (`trade_no`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='支付流水表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_store_pay_log`
--

LOCK TABLES `eb_store_pay_log` WRITE;
/*!40000 ALTER TABLE `eb_store_pay_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `eb_store_pay_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_store_pink`
--

DROP TABLE IF EXISTS `eb_store_pink`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_store_pink` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `uid` int DEFAULT NULL COMMENT '用户ID',
  `order_id` varchar(255) DEFAULT NULL COMMENT '订单ID',
  `order_id_key` varchar(255) DEFAULT NULL COMMENT '订单key',
  `product_id` int DEFAULT NULL COMMENT '商品ID',
  `combination_id` int DEFAULT NULL COMMENT '拼团ID',
  `total_people` int DEFAULT NULL COMMENT '总人数',
  `people` int DEFAULT NULL COMMENT '已拼人数',
  `status` int DEFAULT NULL COMMENT '状态',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `is_del` tinyint(1) DEFAULT NULL COMMENT '是否删除',
  `k_id` int DEFAULT NULL COMMENT '团长ID',
  `stop_time` datetime DEFAULT NULL COMMENT '结束时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='拼团团长表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_store_pink`
--

LOCK TABLES `eb_store_pink` WRITE;
/*!40000 ALTER TABLE `eb_store_pink` DISABLE KEYS */;
/*!40000 ALTER TABLE `eb_store_pink` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_store_product`
--

DROP TABLE IF EXISTS `eb_store_product`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_store_product` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `mer_id` int DEFAULT NULL COMMENT '商户ID',
  `image` varchar(255) DEFAULT NULL COMMENT '主图',
  `slider_image` varchar(255) DEFAULT NULL COMMENT '轮播图',
  `store_name` varchar(255) DEFAULT NULL COMMENT '商品名称',
  `store_info` text COMMENT '商品简介',
  `keyword` varchar(255) DEFAULT NULL COMMENT '关键词',
  `bar_code` varchar(255) DEFAULT NULL COMMENT '条码',
  `cate_id` varchar(255) DEFAULT NULL COMMENT '分类ID',
  `price` decimal(10,2) DEFAULT NULL COMMENT '价格',
  `vip_price` decimal(10,2) DEFAULT NULL COMMENT '会员价',
  `ot_price` decimal(10,2) DEFAULT NULL COMMENT '原价',
  `postage` decimal(10,2) DEFAULT NULL COMMENT '邮费',
  `unit_name` varchar(255) DEFAULT NULL COMMENT '单位名',
  `sort` int DEFAULT NULL COMMENT '排序',
  `sales` int DEFAULT NULL COMMENT '销量',
  `stock` int DEFAULT NULL COMMENT '库存',
  `is_show` tinyint(1) DEFAULT NULL COMMENT '是否显示',
  `is_hot` tinyint(1) DEFAULT NULL COMMENT '是否热卖',
  `is_benefit` tinyint(1) DEFAULT NULL COMMENT '是否优惠',
  `is_best` tinyint(1) DEFAULT NULL COMMENT '是否精品',
  `is_new` tinyint(1) DEFAULT NULL COMMENT '是否新品',
  `is_postage` tinyint(1) DEFAULT NULL COMMENT '是否包邮',
  `is_del` tinyint(1) DEFAULT NULL COMMENT '是否删除',
  `give_integral` decimal(10,2) DEFAULT NULL COMMENT '赠送积分',
  `cost` decimal(10,2) DEFAULT NULL COMMENT '成本价',
  `is_seckill` tinyint(1) DEFAULT NULL COMMENT '是否秒杀',
  `is_bargain` tinyint(1) DEFAULT NULL COMMENT '是否砍价',
  `is_good` tinyint(1) DEFAULT NULL COMMENT '是否优品',
  `is_sub` tinyint(1) DEFAULT NULL COMMENT '是否分销',
  `ficti` int DEFAULT NULL COMMENT '虚拟销量',
  `browse` int DEFAULT NULL COMMENT '浏览量',
  `code_path` varchar(255) DEFAULT NULL COMMENT '二维码路径',
  `video_link` varchar(255) DEFAULT NULL COMMENT '视频链接',
  `temp_id` int DEFAULT NULL COMMENT '运费模板ID',
  `spec_type` int DEFAULT NULL COMMENT '规格类型',
  `activity` varchar(255) DEFAULT NULL COMMENT '活动',
  `version` int DEFAULT NULL COMMENT '版本',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_cate_id` (`cate_id`),
  KEY `idx_is_show_del` (`is_show`,`is_del`)
) ENGINE=InnoDB AUTO_INCREMENT=39 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='商品表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_store_product`
--

LOCK TABLES `eb_store_product` WRITE;
/*!40000 ALTER TABLE `eb_store_product` DISABLE KEYS */;
INSERT INTO `eb_store_product` VALUES (1,0,'/products/air_fryer.jpg','[\"/products/air_fryer_1.jpg\"]','测试商品一','这是一个测试商品一','测试,商品','','1',99.00,89.00,129.00,0.00,'件',10,100,1000,0,1,1,1,1,1,0,9.90,50.00,0,0,1,0,50,200,'','',0,0,'',1,'2020-01-01 00:00:00','2020-01-01 00:00:00'),(2,0,'/products/milk_powder.jpg','[\"/products/milk_powder_1.jpg\"]','测试商品二','这是一个测试商品二','测试,商品','','2',199.00,189.00,259.00,0.00,'件',20,80,500,1,1,0,0,0,1,0,19.90,100.00,0,0,0,0,30,150,'','',0,0,'',1,'2020-01-01 00:00:00','2020-01-01 00:00:00'),(3,0,'/products/camping_tent.jpg','[\"/products/camping_tent_1.jpg\"]','测试商品三','这是一个测试商品三','测试,商品','','3',59.00,49.00,89.00,10.00,'件',30,50,300,1,0,1,1,1,0,0,5.90,30.00,0,0,1,0,20,100,'','',0,0,'',1,'2020-01-01 00:00:00','2020-01-01 00:00:00'),(4,0,'/products/phone.jpg','[\"/products/phone.jpg\"]','5G智能手机 Pro Max','6.7英寸全面屏，1亿像素三摄，5000mAh大电池，支持65W快充','手机,5G,智能手机,全面屏','','1',2999.00,2899.00,3299.00,0.00,'件',10,523,200,1,1,1,1,1,1,0,299.90,2400.00,0,0,1,0,500,2000,'','',0,0,'',1,'2026-06-30 06:46:42','2026-06-30 06:46:42'),(5,0,'/products/phone_case.jpg','[\"/products/phone_case.jpg\"]','液态硅胶防摔手机壳','柔软手感，全包防摔，精准开孔，多款颜色可选','手机壳,保护壳,硅胶,防摔','','1',39.00,35.00,59.00,0.00,'件',20,1280,1000,1,1,1,0,1,1,0,3.90,15.00,0,0,1,0,800,3500,'','',0,0,'',1,'2026-06-30 06:46:42','2026-06-30 06:46:42'),(6,0,'/products/bluetooth_speaker.jpg','[\"/products/bluetooth_speaker.jpg\"]','便携蓝牙音箱重低音','IPX7防水，360度环绕立体声，12小时续航，支持TWS双连','音箱,蓝牙,便携,重低音,防水','','1',199.00,189.00,259.00,0.00,'件',30,856,500,1,1,1,1,1,1,0,19.90,100.00,0,0,1,0,600,1800,'','',0,0,'',1,'2026-06-30 06:46:42','2026-06-30 06:46:42'),(7,0,'/products/smart_watch.jpg','[\"/products/smart_watch.jpg\"]','智能运动手表心率血氧监测','1.4英寸视网膜屏，24小时心率监测，100+运动模式，NFC支付','手表,智能手表,运动,心率','','1',499.00,469.00,599.00,0.00,'件',40,412,300,1,1,0,1,1,1,0,49.90,350.00,0,0,1,0,350,1500,'','',0,0,'',1,'2026-06-30 06:46:42','2026-06-30 06:46:42'),(8,0,'/products/laptop_stand.jpg','[\"/products/laptop_stand.jpg\"]','铝合金笔记本散热支架','可调节高度，镂空散热，兼容11-17寸笔记本，承重10kg','支架,笔记本,散热,铝合金','','1',89.00,79.00,129.00,0.00,'件',50,632,800,1,0,1,0,1,1,0,8.90,40.00,0,0,1,0,400,1200,'','',0,0,'',1,'2026-06-30 06:46:42','2026-06-30 06:46:42'),(9,0,'/products/power_bank.jpg','[\"/products/power_bank.jpg\"]','20000mAh双向快充移动电源','22.5W PD快充，三口同充，LED电量显示，可上飞机','移动电源,充电宝,20000mAh,快充','','1',159.00,149.00,199.00,0.00,'件',60,988,600,1,1,1,1,0,1,0,15.90,80.00,0,0,1,0,700,2200,'','',0,0,'',1,'2026-06-30 06:46:42','2026-06-30 06:46:42'),(10,0,'/products/keyboard.jpg','[\"/products/keyboard.jpg\"]','机械键盘87键热插拔','青轴段落感强，RGB背光，Type-C可拔线，PBT键帽','键盘,机械键盘,RGB,青轴','','1',249.00,229.00,329.00,0.00,'件',70,545,400,1,1,0,1,1,1,0,24.90,130.00,0,0,1,0,450,1600,'','',0,0,'',1,'2026-06-30 06:46:42','2026-06-30 06:46:42'),(11,0,'/products/mouse.jpg','[\"/products/mouse.jpg\"]','无线静音鼠标2.4G','静音按键，可调DPI 800-2400，2.4G即插即用，续航18个月','鼠标,无线,静音,2.4G','','1',49.00,45.00,79.00,0.00,'件',80,1102,1500,1,0,1,0,0,1,0,4.90,20.00,0,0,1,0,900,2800,'','',0,0,'',1,'2026-06-30 06:46:42','2026-06-30 06:46:42'),(12,0,'/products/usb_cable.jpg','[\"/products/usb_cable.jpg\"]','Type-C 100W快充数据线','5A大电流，编织防缠绕，1.5米长度，支持PD/QC协议','数据线,Type-C,快充,编织','','1',29.00,25.00,49.00,0.00,'件',90,2356,2000,1,0,1,0,0,1,0,2.90,10.00,0,0,1,0,1500,4500,'','',0,0,'',1,'2026-06-30 06:46:42','2026-06-30 06:46:42'),(13,0,'/products/tshirt.jpg','[\"/products/tshirt.jpg\"]','纯棉圆领短袖T恤男女同款','200g重磅纯棉，落肩宽松版型，多色可选，适合四季内搭','T恤,纯棉,短袖,男女同款','','2',59.00,49.00,99.00,0.00,'件',10,2341,3000,1,1,1,0,1,1,0,5.90,25.00,0,0,1,0,1800,4500,'','',0,0,'',1,'2026-06-30 06:46:42','2026-06-30 06:46:42'),(14,0,'/products/jeans.jpg','[\"/products/jeans.jpg\"]','直筒牛仔裤男弹力修身','优质牛仔面料，弹力舒适，复古水洗工艺，多尺码可选','牛仔裤,直筒,弹力,男士','','2',159.00,139.00,219.00,0.00,'件',20,876,1200,1,1,0,0,0,1,0,15.90,70.00,0,0,1,0,600,1800,'','',0,0,'',1,'2026-06-30 06:46:42','2026-06-30 06:46:42'),(15,0,'/products/sneakers.jpg','[\"/products/sneakers.jpg\"]','运动休闲跑鞋轻便透气','飞织鞋面，EVA减震鞋底，透气网面，适合跑步与日常','运动鞋,跑鞋,透气,休闲','','2',199.00,179.00,299.00,0.00,'双',30,1023,800,1,1,1,1,0,1,0,19.90,90.00,0,0,1,0,850,2200,'','',0,0,'',1,'2026-06-30 06:46:42','2026-06-30 06:46:42'),(16,0,'/products/backpack.jpg','[\"/products/backpack.jpg\"]','商务双肩包防泼水大容量','1680D牛津布，防泼水处理，15.6寸笔记本仓，多隔层设计','双肩包,商务,大容量,防泼水','','2',299.00,269.00,399.00,0.00,'个',40,567,500,1,0,1,1,0,1,0,29.90,150.00,0,0,1,0,400,1300,'','',0,0,'',1,'2026-06-30 06:46:42','2026-06-30 06:46:42'),(17,0,'/products/wallet.jpg','[\"/products/wallet.jpg\"]','真皮短款男士钱包','头层牛皮，RFID防盗刷卡，多卡位设计，礼盒包装','钱包,真皮,男士,礼盒','','2',99.00,89.00,159.00,0.00,'个',50,432,600,1,0,0,0,1,1,0,9.90,45.00,0,0,1,0,350,1100,'','',0,0,'',1,'2026-06-30 06:46:42','2026-06-30 06:46:42'),(18,0,'/products/sunglasses.jpg','[\"/products/sunglasses.jpg\"]','偏光太阳镜男女防紫外线','UV400防护，偏光镜片，TR90轻量框架，附眼镜盒','太阳镜,偏光,UV400,防晒','','2',129.00,109.00,199.00,0.00,'副',60,689,700,1,1,1,0,1,1,0,12.90,50.00,0,0,1,0,500,1500,'','',0,0,'',1,'2026-06-30 06:46:42','2026-06-30 06:46:42'),(19,0,'/products/handbag.jpg','[\"/products/handbag.jpg\"]','女士单肩斜挎手提包','PU皮材质，五金锁扣，可拆卸肩带，容量大易收纳','手提包,单肩,斜挎,女士','','2',189.00,169.00,269.00,0.00,'个',70,745,450,1,1,0,1,0,1,0,18.90,80.00,0,0,1,0,550,1700,'','',0,0,'',1,'2026-06-30 06:46:42','2026-06-30 06:46:42'),(20,0,'/products/perfume.jpg','[\"/products/perfume.jpg\"]','法式淡香氛香水50ml','前调柑橘中调茉莉后调麝香，留香8小时，男女通用','香水,淡香,法式,留香','','3',259.00,229.00,359.00,0.00,'瓶',10,1234,600,1,1,1,1,1,1,0,25.90,120.00,0,0,1,0,900,2800,'','',0,0,'',1,'2026-06-30 06:46:42','2026-06-30 06:46:42'),(21,0,'/products/lipstick.jpg','[\"/products/lipstick.jpg\"]','丝绒哑光口红不掉色','植物精华滋润，6色可选，4小时持久显色，不易沾杯','口红,丝绒,哑光,持久','','3',99.00,89.00,139.00,0.00,'支',20,1876,1500,1,1,1,0,1,1,0,9.90,40.00,0,0,1,0,1200,3200,'','',0,0,'',1,'2026-06-30 06:46:42','2026-06-30 06:46:42'),(22,0,'/products/skincare.jpg','[\"/products/skincare.jpg\"]','玻尿酸保湿精华套装','5重玻尿酸，深层补水，敏感肌可用，7天改善干燥','精华,玻尿酸,保湿,护肤','','3',189.00,169.00,269.00,0.00,'套',30,945,800,1,1,0,1,1,1,0,18.90,80.00,0,0,1,0,700,2100,'','',0,0,'',1,'2026-06-30 06:46:42','2026-06-30 06:46:42'),(23,0,'/products/shampoo.jpg','[\"/products/shampoo.jpg\"]','氨基酸无硅油洗发水500ml','温和不刺激，控油蓬松，去屑止痒，植物配方','洗发水,氨基酸,无硅油,控油','','3',79.00,69.00,109.00,0.00,'瓶',40,1456,1000,1,0,1,0,0,1,0,7.90,30.00,0,0,1,0,1000,2400,'','',0,0,'',1,'2026-06-30 06:46:42','2026-06-30 06:46:42'),(24,0,'/products/hair_dryer.jpg','[\"/products/hair_dryer.jpg\"]','负离子速干吹风机','1800W大功率，负离子护发，恒温护色，6档风温调节','吹风机,负离子,速干,恒温','','3',299.00,269.00,399.00,0.00,'台',50,567,400,1,1,1,1,0,1,0,29.90,150.00,0,0,1,0,400,1300,'','',0,0,'',1,'2026-06-30 06:46:42','2026-06-30 06:46:42'),(25,0,'/products/coffee.jpg','[\"/products/coffee.jpg\"]','云南小粒中度烘焙咖啡豆500g','阿拉比卡豆种，焦糖坚果风味，适合手冲与意式咖啡','咖啡,咖啡豆,云南,烘焙','','4',89.00,79.00,129.00,0.00,'袋',10,678,800,1,1,1,0,1,1,0,8.90,35.00,0,0,1,0,500,1500,'','',0,0,'',1,'2026-06-30 06:46:42','2026-06-30 06:46:42'),(26,0,'/products/snack.jpg','[\"/products/snack.jpg\"]','坚果零食大礼包8袋装','每日坚果混合装，巴旦木腰果核桃，独立小包装便携','坚果,零食,礼包,每日坚果','','4',59.00,49.00,89.00,0.00,'盒',20,1543,1200,1,1,1,0,0,1,0,5.90,25.00,0,0,1,0,1100,2900,'','',0,0,'',1,'2026-06-30 06:46:42','2026-06-30 06:46:42'),(27,0,'/products/tea.jpg','[\"/products/tea.jpg\"]','武夷山金骏眉红茶250g','正山小种工艺，蜜香甘甜，金毫显露，独立密封包装','红茶,金骏眉,武夷山,正山小种','','4',159.00,139.00,219.00,0.00,'罐',30,432,500,1,0,1,1,0,1,0,15.90,70.00,0,0,1,0,350,1100,'','',0,0,'',1,'2026-06-30 06:46:42','2026-06-30 06:46:42'),(28,0,'/products/chocolate.jpg','[\"/products/chocolate.jpg\"]','比利时进口黑巧克力礼盒','72%可可含量，无糖配方，30粒独立包装，附赠礼品袋','巧克力,黑巧,比利时,礼盒','','4',99.00,89.00,139.00,0.00,'盒',40,567,600,1,1,0,0,1,1,0,9.90,45.00,0,0,1,0,450,1400,'','',0,0,'',1,'2026-06-30 06:46:42','2026-06-30 06:46:42'),(29,0,'/products/fruit.jpg','[\"/products/fruit.jpg\"]','新疆阿克苏苹果5斤装','冰糖心苹果，脆甜多汁，产地直发，新鲜采摘','苹果,阿克苏,冰糖心,新疆','','4',49.00,39.00,69.00,15.00,'箱',50,2345,2000,1,1,1,0,0,1,0,4.90,20.00,0,0,1,0,1800,3500,'','',0,0,'',1,'2026-06-30 06:46:42','2026-06-30 06:46:42'),(30,0,'/products/wine.jpg','[\"/products/wine.jpg\"]','法国波尔多干红葡萄酒750ml','AOC级产区，13%vol酒精度，橡木桶陈酿6个月，配礼盒','葡萄酒,红酒,波尔多,法国','','4',199.00,179.00,299.00,0.00,'瓶',60,345,300,1,0,1,1,1,1,0,19.90,100.00,0,0,1,0,280,900,'','',0,0,'',1,'2026-06-30 06:46:42','2026-06-30 06:46:42'),(31,0,'/products/sofa.jpg','[\"/products/sofa.jpg\"]','北欧布艺三人沙发','高密度海绵填充，可拆洗布套，实木框架，多色可选','沙发,北欧,布艺,三人位','','5',1899.00,1799.00,2399.00,0.00,'套',10,234,100,1,1,0,1,0,1,0,189.90,1200.00,0,0,1,0,200,800,'','',0,0,'',1,'2026-06-30 06:46:42','2026-06-30 06:46:42'),(32,0,'/products/lamp.jpg','[\"/products/lamp.jpg\"]','北欧落地灯客厅卧室','三档调光，LED节能，金属烤漆灯身，附遥控器','落地灯,北欧,LED,调光','','5',299.00,269.00,399.00,0.00,'盏',20,456,300,1,1,1,0,1,1,0,29.90,150.00,0,0,1,0,380,1200,'','',0,0,'',1,'2026-06-30 06:46:42','2026-06-30 06:46:42'),(33,0,'/products/chair.jpg','[\"/products/chair.jpg\"]','人体工学办公椅透气网布','可调节头枕，3D扶手，腰部支撑，135度后仰，5年质保','椅子,办公椅,人体工学,网布','','5',599.00,549.00,799.00,0.00,'把',30,678,400,1,1,1,1,0,1,0,59.90,350.00,0,0,1,0,500,1500,'','',0,0,'',1,'2026-06-30 06:46:42','2026-06-30 06:46:42'),(34,0,'/products/table.jpg','[\"/products/table.jpg\"]','实木书桌1.2米折叠','橡木材质，承重80kg，折叠收纳，多场景适用，含抽屉','书桌,实木,折叠,1.2米','','5',499.00,449.00,699.00,0.00,'张',40,345,250,1,0,1,0,0,1,0,49.90,280.00,0,0,1,0,280,900,'','',0,0,'',1,'2026-06-30 06:46:42','2026-06-30 06:46:42'),(35,0,'/products/bed.jpg','[\"/products/bed.jpg\"]','北欧简约实木双人床1.8米','橡木框架，环保水性漆，排骨架床板，免工具安装','床,实木,1.8米,北欧','','5',1299.00,1199.00,1699.00,0.00,'张',50,167,80,1,1,0,1,0,1,0,129.90,800.00,0,0,1,0,150,600,'','',0,0,'',1,'2026-06-30 06:46:42','2026-06-30 06:46:42'),(36,0,'/products/curtain.jpg','[\"/products/curtain.jpg\"]','遮光窗帘全遮光卧室客厅','5层物理遮光，隔热防晒，可机洗，含绑带赠品','窗帘,遮光,全遮光,卧室','','5',159.00,139.00,219.00,0.00,'套',60,423,350,1,0,1,0,1,1,0,15.90,70.00,0,0,1,0,320,1000,'','',0,0,'',1,'2026-06-30 06:46:42','2026-06-30 06:46:42'),(37,0,'/products/rug.jpg','[\"/products/rug.jpg\"]','北欧客厅地毯80x120cm','水晶绒面料，防滑底部，可机洗，多款图案可选','地毯,北欧,客厅,80x120','','5',89.00,79.00,129.00,0.00,'块',70,567,600,1,1,1,0,0,1,0,8.90,35.00,0,0,1,0,420,1300,'','',0,0,'',1,'2026-06-30 06:46:42','2026-06-30 06:46:42'),(38,0,'/products/vase.jpg','[\"/products/vase.jpg\"]','北欧陶瓷花瓶摆件','高温烧制陶瓷，造型简约，适合插花与家居摆设','花瓶,陶瓷,北欧,摆件','','5',49.00,39.00,79.00,0.00,'个',80,823,700,1,0,1,0,1,1,0,4.90,18.00,0,0,1,0,600,1600,'','',0,0,'',1,'2026-06-30 06:46:42','2026-06-30 06:46:42');
/*!40000 ALTER TABLE `eb_store_product` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_store_product_attr`
--

DROP TABLE IF EXISTS `eb_store_product_attr`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_store_product_attr` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `product_id` int DEFAULT NULL COMMENT '商品ID',
  `attr_name` varchar(255) DEFAULT NULL COMMENT '属性名',
  `attr_values` varchar(255) DEFAULT NULL COMMENT '属性值',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='商品属性表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_store_product_attr`
--

LOCK TABLES `eb_store_product_attr` WRITE;
/*!40000 ALTER TABLE `eb_store_product_attr` DISABLE KEYS */;
/*!40000 ALTER TABLE `eb_store_product_attr` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_store_product_attr_value`
--

DROP TABLE IF EXISTS `eb_store_product_attr_value`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_store_product_attr_value` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `product_id` int DEFAULT NULL COMMENT '商品ID',
  `sku` varchar(255) DEFAULT NULL COMMENT '商品属性',
  `stock` int DEFAULT NULL COMMENT '库存',
  `sales` int DEFAULT NULL COMMENT '销量',
  `price` decimal(10,2) DEFAULT NULL COMMENT '价格',
  `image` varchar(255) DEFAULT NULL COMMENT '图片',
  `unique` varchar(255) DEFAULT NULL COMMENT '唯一标识',
  `cost` decimal(10,2) DEFAULT NULL COMMENT '成本价',
  `bar_code` varchar(255) DEFAULT NULL COMMENT '条码',
  `ot_price` decimal(10,2) DEFAULT NULL COMMENT '原价',
  `weight` decimal(10,2) DEFAULT NULL COMMENT '重量',
  `volume` decimal(10,2) DEFAULT NULL COMMENT '体积',
  `broker_price` decimal(10,2) DEFAULT NULL COMMENT '佣金价',
  `brokerage` decimal(10,2) DEFAULT NULL COMMENT '佣金',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='商品属性值表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_store_product_attr_value`
--

LOCK TABLES `eb_store_product_attr_value` WRITE;
/*!40000 ALTER TABLE `eb_store_product_attr_value` DISABLE KEYS */;
/*!40000 ALTER TABLE `eb_store_product_attr_value` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_store_product_relation`
--

DROP TABLE IF EXISTS `eb_store_product_relation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_store_product_relation` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `uid` int DEFAULT NULL COMMENT '用户ID',
  `product_id` int DEFAULT NULL COMMENT '商品ID',
  `type` varchar(255) DEFAULT NULL COMMENT '类型',
  `category` varchar(255) DEFAULT NULL COMMENT '分类',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='商品点赞和收藏表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_store_product_relation`
--

LOCK TABLES `eb_store_product_relation` WRITE;
/*!40000 ALTER TABLE `eb_store_product_relation` DISABLE KEYS */;
/*!40000 ALTER TABLE `eb_store_product_relation` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_store_product_reply`
--

DROP TABLE IF EXISTS `eb_store_product_reply`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_store_product_reply` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `product_id` int DEFAULT NULL COMMENT '商品ID',
  `uid` int DEFAULT NULL COMMENT '用户ID',
  `order_id` int DEFAULT NULL COMMENT '订单ID',
  `nickname` varchar(255) DEFAULT NULL COMMENT '昵称',
  `avatar` varchar(255) DEFAULT NULL COMMENT '头像',
  `comment` varchar(255) DEFAULT NULL COMMENT '评论内容',
  `pics` varchar(255) DEFAULT NULL COMMENT '评论图片',
  `product_score` int DEFAULT NULL COMMENT '商品分数',
  `service_score` int DEFAULT NULL COMMENT '服务分数',
  `status` tinyint(1) DEFAULT NULL COMMENT '状态',
  `is_del` tinyint(1) DEFAULT NULL COMMENT '是否删除',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='评论表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_store_product_reply`
--

LOCK TABLES `eb_store_product_reply` WRITE;
/*!40000 ALTER TABLE `eb_store_product_reply` DISABLE KEYS */;
/*!40000 ALTER TABLE `eb_store_product_reply` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_store_product_rule`
--

DROP TABLE IF EXISTS `eb_store_product_rule`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_store_product_rule` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `rule_name` varchar(255) DEFAULT NULL COMMENT '规则名',
  `rule_value` text COMMENT '规则值',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='商品规则值（规格）表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_store_product_rule`
--

LOCK TABLES `eb_store_product_rule` WRITE;
/*!40000 ALTER TABLE `eb_store_product_rule` DISABLE KEYS */;
/*!40000 ALTER TABLE `eb_store_product_rule` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_store_product_stock_log`
--

DROP TABLE IF EXISTS `eb_store_product_stock_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_store_product_stock_log` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `product_id` int DEFAULT NULL COMMENT '商品ID',
  `sku_id` int DEFAULT NULL COMMENT 'SKU ID',
  `change_type` varchar(32) DEFAULT NULL COMMENT '变更类型：order/refund/restock/adjust',
  `change_num` int DEFAULT NULL COMMENT '变更数量（正数增加，负数减少）',
  `before_stock` int DEFAULT NULL COMMENT '变更前库存',
  `after_stock` int DEFAULT NULL COMMENT '变更后库存',
  `order_id` varchar(255) DEFAULT NULL COMMENT '关联订单号',
  `admin_id` int DEFAULT NULL COMMENT '操作管理员ID',
  `remark` varchar(255) DEFAULT NULL COMMENT '备注',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`),
  KEY `idx_product_id` (`product_id`),
  KEY `idx_order_id` (`order_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='商品库存变更记录表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_store_product_stock_log`
--

LOCK TABLES `eb_store_product_stock_log` WRITE;
/*!40000 ALTER TABLE `eb_store_product_stock_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `eb_store_product_stock_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_store_refund`
--

DROP TABLE IF EXISTS `eb_store_refund`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_store_refund` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `refund_no` varchar(64) NOT NULL COMMENT '退款流水号',
  `order_id` varchar(255) NOT NULL COMMENT '订单号',
  `oid` int DEFAULT NULL COMMENT '订单主键ID',
  `uid` int DEFAULT NULL COMMENT '用户ID',
  `pay_log_id` int DEFAULT NULL COMMENT '关联的支付流水ID',
  `refund_price` decimal(10,2) DEFAULT NULL COMMENT '退款金额',
  `refund_type` tinyint(1) DEFAULT NULL COMMENT '退款类型：1仅退款 2退货退款',
  `reason` varchar(255) DEFAULT NULL COMMENT '退款原因',
  `reason_wap` varchar(255) DEFAULT NULL COMMENT '退款说明',
  `reason_img` varchar(255) DEFAULT NULL COMMENT '退款凭证图片',
  `status` tinyint(1) NOT NULL DEFAULT '0' COMMENT '状态：0待审核 1审核通过 2已退款 3已拒绝',
  `admin_id` int DEFAULT NULL COMMENT '审核管理员ID',
  `admin_remark` varchar(255) DEFAULT NULL COMMENT '管理员备注',
  `trade_no` varchar(128) DEFAULT NULL COMMENT '第三方退款交易号',
  `refund_time` datetime DEFAULT NULL COMMENT '退款完成时间',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `is_del` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否删除',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_refund_no` (`refund_no`),
  KEY `idx_order_id` (`order_id`),
  KEY `idx_uid` (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='退款记录表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_store_refund`
--

LOCK TABLES `eb_store_refund` WRITE;
/*!40000 ALTER TABLE `eb_store_refund` DISABLE KEYS */;
/*!40000 ALTER TABLE `eb_store_refund` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_store_seckill`
--

DROP TABLE IF EXISTS `eb_store_seckill`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_store_seckill` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `product_id` int DEFAULT NULL COMMENT '商品ID',
  `images` varchar(255) DEFAULT NULL COMMENT '轮播图',
  `title` varchar(255) DEFAULT NULL COMMENT '秒杀名称',
  `info` text COMMENT '秒杀商品简介',
  `price` decimal(10,2) DEFAULT NULL COMMENT '价格',
  `cost` decimal(10,2) DEFAULT NULL COMMENT '成本价',
  `stock` int DEFAULT NULL COMMENT '库存',
  `sales` int DEFAULT NULL COMMENT '销量',
  `unit_name` varchar(255) DEFAULT NULL COMMENT '单位名',
  `start_time` datetime DEFAULT NULL COMMENT '开始时间',
  `stop_time` datetime DEFAULT NULL COMMENT '结束时间',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `status` tinyint(1) DEFAULT NULL COMMENT '状态',
  `is_show` tinyint(1) DEFAULT NULL COMMENT '是否显示',
  `is_del` tinyint(1) DEFAULT NULL COMMENT '是否删除',
  `num` int DEFAULT NULL COMMENT '购买数量限制',
  `once_num` int DEFAULT NULL COMMENT '单次购买数量',
  `sort` int DEFAULT NULL COMMENT '排序',
  `time_id` int DEFAULT NULL COMMENT '场次ID',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='商品秒杀产品表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_store_seckill`
--

LOCK TABLES `eb_store_seckill` WRITE;
/*!40000 ALTER TABLE `eb_store_seckill` DISABLE KEYS */;
INSERT INTO `eb_store_seckill` VALUES (1,25,'/products/coffee.jpg','云南小粒咖啡限时秒杀','云南小粒中度烘焙咖啡豆500g',59.00,40.00,30,0,'袋','2026-06-30 10:00:00','2026-07-15 23:59:59',NULL,NULL,1,1,0,100,1,0,1);
/*!40000 ALTER TABLE `eb_store_seckill` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_store_seckill_manger`
--

DROP TABLE IF EXISTS `eb_store_seckill_manger`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_store_seckill_manger` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `name` varchar(255) DEFAULT NULL COMMENT '场次名称',
  `start_time` datetime DEFAULT NULL COMMENT '开始时间',
  `stop_time` datetime DEFAULT NULL COMMENT '结束时间',
  `status` tinyint(1) DEFAULT NULL COMMENT '状态',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `is_del` tinyint(1) DEFAULT NULL COMMENT '是否删除',
  `sort` int DEFAULT NULL COMMENT '排序',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='商品秒杀管理表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_store_seckill_manger`
--

LOCK TABLES `eb_store_seckill_manger` WRITE;
/*!40000 ALTER TABLE `eb_store_seckill_manger` DISABLE KEYS */;
/*!40000 ALTER TABLE `eb_store_seckill_manger` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_system_admin`
--

DROP TABLE IF EXISTS `eb_system_admin`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_system_admin` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `account` varchar(255) DEFAULT NULL COMMENT '账号',
  `pwd` varchar(255) DEFAULT NULL COMMENT '密码',
  `real_name` varchar(255) DEFAULT NULL COMMENT '真实姓名',
  `roles` varchar(255) DEFAULT NULL COMMENT '角色ID',
  `last_ip` varchar(255) DEFAULT NULL COMMENT '最后登录IP',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `level` int DEFAULT NULL COMMENT '等级',
  `status` tinyint(1) DEFAULT NULL COMMENT '状态',
  `is_del` tinyint(1) DEFAULT NULL COMMENT '是否删除',
  `login_count` int DEFAULT NULL COMMENT '登录次数',
  `phone` varchar(255) DEFAULT NULL COMMENT '手机号',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='后台管理员表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_system_admin`
--

LOCK TABLES `eb_system_admin` WRITE;
/*!40000 ALTER TABLE `eb_system_admin` DISABLE KEYS */;
INSERT INTO `eb_system_admin` VALUES (1,'admin','$2a$10$VjQDAd6Mn5ixVNnSoJJK5ueOlua88KqQONuno2sKh7KmcP7QQRlVm','李','1','127.0.0.1','2020-01-01 00:00:00','2020-01-01 00:00:00',0,1,0,0,'10086');
/*!40000 ALTER TABLE `eb_system_admin` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_system_attachment`
--

DROP TABLE IF EXISTS `eb_system_attachment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_system_attachment` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `name` varchar(255) DEFAULT NULL COMMENT '附件名称',
  `url` varchar(255) DEFAULT NULL COMMENT '附件路径',
  `pid` int DEFAULT NULL COMMENT '父级ID',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='附件管理表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_system_attachment`
--

LOCK TABLES `eb_system_attachment` WRITE;
/*!40000 ALTER TABLE `eb_system_attachment` DISABLE KEYS */;
/*!40000 ALTER TABLE `eb_system_attachment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_system_city`
--

DROP TABLE IF EXISTS `eb_system_city`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_system_city` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `city_id` int DEFAULT NULL COMMENT '城市ID',
  `level` int DEFAULT NULL COMMENT '等级',
  `parent_id` int DEFAULT NULL COMMENT '父级ID',
  `area_code` varchar(255) DEFAULT NULL COMMENT '区域编码',
  `name` varchar(255) DEFAULT NULL COMMENT '城市名称',
  `merger_name` varchar(255) DEFAULT NULL COMMENT '合并名称',
  `is_show` tinyint(1) DEFAULT '1' COMMENT '是否显示',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='城市表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_system_city`
--

LOCK TABLES `eb_system_city` WRITE;
/*!40000 ALTER TABLE `eb_system_city` DISABLE KEYS */;
/*!40000 ALTER TABLE `eb_system_city` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_system_config`
--

DROP TABLE IF EXISTS `eb_system_config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_system_config` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `menu_name` varchar(255) DEFAULT NULL COMMENT '配置名称',
  `label` varchar(255) DEFAULT NULL COMMENT '配置标签',
  `value` text COMMENT '配置值',
  `type` varchar(255) DEFAULT NULL COMMENT '类型',
  `input_type` varchar(255) DEFAULT NULL COMMENT '输入类型',
  `parameter` varchar(255) DEFAULT NULL COMMENT '参数',
  `sort` int DEFAULT NULL COMMENT '排序',
  `status` tinyint(1) DEFAULT NULL COMMENT '状态',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='配置表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_system_config`
--

LOCK TABLES `eb_system_config` WRITE;
/*!40000 ALTER TABLE `eb_system_config` DISABLE KEYS */;
INSERT INTO `eb_system_config` VALUES (1,'site_name','网站名称','CRMEB商城','text','input','',10,1,'2020-01-01 00:00:00','2020-01-01 00:00:00'),(2,'site_url','网站域名','http://localhost','text','input','',20,1,'2020-01-01 00:00:00','2020-01-01 00:00:00'),(3,'site_logo','网站Logo','','image','input','',30,1,'2020-01-01 00:00:00','2020-01-01 00:00:00'),(4,'site_phone','联系电话','13888888888','text','input','',40,1,'2020-01-01 00:00:00','2020-01-01 00:00:00'),(5,'site_copyright','版权信息','Copyright © CRMEB','text','input','',50,1,'2020-01-01 00:00:00','2020-01-01 00:00:00');
/*!40000 ALTER TABLE `eb_system_config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_system_form_temp`
--

DROP TABLE IF EXISTS `eb_system_form_temp`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_system_form_temp` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `name` varchar(255) DEFAULT NULL COMMENT '表单名称',
  `info` text COMMENT '表单简介',
  `content` text COMMENT '表单内容',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='表单模板';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_system_form_temp`
--

LOCK TABLES `eb_system_form_temp` WRITE;
/*!40000 ALTER TABLE `eb_system_form_temp` DISABLE KEYS */;
/*!40000 ALTER TABLE `eb_system_form_temp` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_system_group`
--

DROP TABLE IF EXISTS `eb_system_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_system_group` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `name` varchar(255) DEFAULT NULL COMMENT '数据组名称',
  `info` text COMMENT '数据组简介',
  `config_name` varchar(255) DEFAULT NULL COMMENT '配置名',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='组合数据表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_system_group`
--

LOCK TABLES `eb_system_group` WRITE;
/*!40000 ALTER TABLE `eb_system_group` DISABLE KEYS */;
/*!40000 ALTER TABLE `eb_system_group` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_system_group_data`
--

DROP TABLE IF EXISTS `eb_system_group_data`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_system_group_data` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `group_id` int DEFAULT NULL COMMENT '数据组ID',
  `name` varchar(255) DEFAULT NULL COMMENT '数据名称',
  `info` text COMMENT '数据内容',
  `status` tinyint(1) DEFAULT NULL COMMENT '状态',
  `sort` int DEFAULT NULL COMMENT '排序',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='组合数据详情表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_system_group_data`
--

LOCK TABLES `eb_system_group_data` WRITE;
/*!40000 ALTER TABLE `eb_system_group_data` DISABLE KEYS */;
/*!40000 ALTER TABLE `eb_system_group_data` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_system_menu`
--

DROP TABLE IF EXISTS `eb_system_menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_system_menu` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `pid` int DEFAULT NULL COMMENT '父级ID',
  `menu_name` varchar(255) DEFAULT NULL COMMENT '菜单名称',
  `controller` varchar(255) DEFAULT NULL COMMENT '控制器',
  `action` varchar(255) DEFAULT NULL COMMENT '方法',
  `path` varchar(255) DEFAULT NULL COMMENT '路径',
  `icon` varchar(255) DEFAULT NULL COMMENT '图标',
  `menu_type` varchar(255) DEFAULT NULL COMMENT '菜单类型',
  `sort` int DEFAULT NULL COMMENT '排序',
  `is_show` tinyint(1) DEFAULT NULL COMMENT '是否显示',
  `is_del` tinyint(1) DEFAULT NULL COMMENT '是否删除',
  `header` varchar(255) DEFAULT NULL COMMENT '头部',
  `is_frame` tinyint(1) DEFAULT NULL COMMENT '是否外链',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=81 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='系统菜单表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_system_menu`
--

LOCK TABLES `eb_system_menu` WRITE;
/*!40000 ALTER TABLE `eb_system_menu` DISABLE KEYS */;
INSERT INTO `eb_system_menu` VALUES (1,0,'运营','','','/operation','icon-yunying','M',10,1,1,'',0,'2020-01-01 00:00:00','2020-01-01 00:00:00'),(2,0,'商品','','','/store','icon-shangpin','M',20,1,1,'',0,'2020-01-01 00:00:00','2020-01-01 00:00:00'),(3,0,'订单','','','/order','icon-dingdan','M',30,1,1,'',0,'2020-01-01 00:00:00','2020-01-01 00:00:00'),(4,0,'用户','','','/user','icon-yonghu','M',40,1,1,'',0,'2020-01-01 00:00:00','2020-01-01 00:00:00'),(5,0,'设置','','','/operation','icon-shezhi','M',50,1,1,'',0,'2020-01-01 00:00:00','2020-01-01 00:00:00'),(6,0,'营销','','','/marketing','icon-yingxiao','M',60,1,1,'',0,'2020-01-01 00:00:00','2020-01-01 00:00:00'),(8,0,'统计','','','/statistic','icon-tongji','M',80,1,1,'',0,'2020-01-01 00:00:00','2020-01-01 00:00:00'),(9,0,'首页','','','/dashboard','icon-dashboard','M',0,1,0,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(10,0,'商品','','','/store','icon-shangpin','M',10,1,0,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(11,0,'订单管理','','','/order','icon-dingdan','M',20,1,0,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(12,0,'用户','','','/user','icon-yonghu','M',30,1,0,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(13,0,'分销','','','/distribution','icon-clipboard','M',40,1,1,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(14,0,'营销','','','/marketing','icon-yingxiao','M',50,1,1,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(15,0,'内容','','','/content','icon-neirong','M',60,1,1,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(16,0,'财务','','','/financial','icon-clipboard','M',70,1,1,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(17,0,'装修','','','/design','icon-clipboard','M',80,1,1,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(18,0,'统计管理','','','/statistic','icon-tongji','M',90,1,0,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(19,0,'设置','','','/operation','icon-shezhi','M',100,1,1,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(20,0,'维护','','','/maintain','icon-weihu','M',110,1,1,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(21,0,'移动端','','','/javaMobile','icon-clipboard','M',120,1,1,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(22,10,'商品管理','','','/store/index','','C',10,1,0,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(23,10,'商品导航','','','/store/sort','','C',20,1,0,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(24,10,'商品规格','','','/store/attr','','C',30,1,0,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(25,10,'商品评论','','','/store/comment','','C',40,1,0,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(26,11,'订单管理','','','/order/index','','C',10,1,0,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(27,11,'退款订单','','','/order/refund','','C',20,1,0,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(28,12,'用户管理','','','/user/index','','C',10,1,0,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(29,12,'用户等级','','','/user/grade','','C',20,1,1,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(30,12,'用户标签','','','/user/label','','C',30,1,0,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(31,12,'用户分组','','','/user/group','','C',40,1,0,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(32,13,'分销员管理','','','/distribution/index','','C',10,1,1,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(33,13,'分销配置','','','/distribution/distributionconfig','','C',20,1,1,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(34,14,'优惠券','','','/marketing/coupon','','C',10,1,1,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(35,14,'优惠券列表','','','/marketing/coupon/list','','C',11,1,1,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(36,14,'领取记录','','','/marketing/coupon/record','','C',12,1,1,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(37,14,'秒杀管理','','','/marketing/seckill','','C',20,1,1,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(38,14,'砍价管理','','','/marketing/bargain','','C',30,1,1,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(39,14,'拼团管理','','','/marketing/groupBuy','','C',40,1,1,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(40,14,'积分管理','','','/marketing/integral','','C',50,1,1,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(41,14,'活动氛围','','','/marketing/atmosphere','','C',60,1,1,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(42,14,'活动边框','','','/marketing/border','','C',70,1,1,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(43,15,'文章管理','','','/content/article','','C',10,1,1,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(44,15,'文章分类','','','/content/category','','C',20,1,1,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(45,16,'财务记录','','','/financial/record','','C',10,1,1,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(46,16,'充值记录','','','/financial/record/charge','','C',11,1,1,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(47,16,'资金监控','','','/financial/record/monitor','','C',12,1,1,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(48,16,'佣金记录','','','/financial/brokerage','','C',20,1,1,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(49,16,'佣金管理','','','/financial/commission','','C',30,1,1,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(50,16,'提现审核','','','/financial/commission/withdrawal','','C',31,1,1,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(51,16,'经营数据','','','/financial/operating','','C',40,1,1,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(52,17,'一键换色','','','/design/theme','','C',10,1,1,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(53,17,'页面设计','','','/design/viewDesign','','C',20,1,1,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(54,17,'首页装修','','','/design/devise','','C',30,1,1,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(55,18,'商品统计','','','/statistic/product','','C',10,1,0,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(56,18,'用户统计','','','/statistic/statuser','','C',20,1,0,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(57,18,'交易统计','','','/statistic/transaction','','C',30,1,0,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(58,19,'系统设置','','','/operation/setting','','C',10,1,1,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(59,19,'消息通知','','','/operation/notification','','C',20,1,1,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(60,19,'管理权限','','','/operation/roleManager','','C',30,1,1,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(61,19,'角色管理','','','/operation/roleManager/identityManager','','C',31,1,1,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(62,19,'管理员列表','','','/operation/roleManager/adminList','','C',32,1,1,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(63,19,'权限规则','','','/operation/roleManager/promiseRules','','C',33,1,1,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(64,19,'发货设置','','','/operation/deliverGoods','','C',40,1,1,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(65,19,'提货设置','','','/operation/deliverGoods/takeGoods','','C',41,1,1,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(66,19,'运费模板','','','/operation/deliverGoods/freightSet','','C',42,1,1,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(67,20,'开发配置','','','/maintain/devconfiguration','','C',10,1,1,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(68,20,'配置分类','','','/maintain/devconfiguration/configCategory','','C',11,1,1,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(69,20,'组合数据','','','/maintain/devconfiguration/combineddata','','C',12,1,1,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(70,20,'表单配置','','','/maintain/devconfiguration/formConfig','','C',13,1,1,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(71,20,'物流设置','','','/maintain/logistics','','C',20,1,1,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(72,20,'城市数据','','','/maintain/logistics/cityList','','C',21,1,1,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(73,20,'物流公司','','','/maintain/logistics/companyList','','C',22,1,1,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(74,20,'素材管理','','','/maintain/picture','','C',30,1,1,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(75,20,'缓存清除','','','/maintain/clearCache','','C',40,1,1,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(76,20,'定时任务管理','','','/maintain/schedule','','C',50,1,1,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(77,20,'定时任务','','','/maintain/schedule/list','','C',51,1,1,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(78,20,'定时任务日志','','','/maintain/schedule/logList','','C',52,1,1,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(79,21,'订单核销','','','/javaMobile/orderCancellation','','C',10,1,1,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47'),(80,21,'订单统计','','','/javaMobile/orderStatistics','','C',20,1,1,'',0,'2026-07-01 04:18:47','2026-07-01 04:18:47');
/*!40000 ALTER TABLE `eb_system_menu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_system_menu_backup`
--

DROP TABLE IF EXISTS `eb_system_menu_backup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_system_menu_backup` (
  `id` int NOT NULL DEFAULT '0' COMMENT '主键ID',
  `pid` int DEFAULT NULL COMMENT '父级ID',
  `menu_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '菜单名称',
  `controller` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '控制器',
  `action` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '方法',
  `path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '路径',
  `icon` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '图标',
  `menu_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '菜单类型',
  `sort` int DEFAULT NULL COMMENT '排序',
  `is_show` tinyint(1) DEFAULT NULL COMMENT '是否显示',
  `is_del` tinyint(1) DEFAULT NULL COMMENT '是否删除',
  `header` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '头部',
  `is_frame` tinyint(1) DEFAULT NULL COMMENT '是否外链',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_system_menu_backup`
--

LOCK TABLES `eb_system_menu_backup` WRITE;
/*!40000 ALTER TABLE `eb_system_menu_backup` DISABLE KEYS */;
INSERT INTO `eb_system_menu_backup` VALUES (1,0,'运营','','','/operation','icon-yunying','M',10,1,0,'',0,'2020-01-01 00:00:00','2020-01-01 00:00:00'),(2,0,'商品','','','/store','icon-shangpin','M',20,1,0,'',0,'2020-01-01 00:00:00','2020-01-01 00:00:00'),(3,0,'订单','','','/order','icon-dingdan','M',30,1,0,'',0,'2020-01-01 00:00:00','2020-01-01 00:00:00'),(4,0,'用户','','','/user','icon-yonghu','M',40,1,0,'',0,'2020-01-01 00:00:00','2020-01-01 00:00:00'),(5,0,'设置','','','/operation','icon-shezhi','M',50,1,0,'',0,'2020-01-01 00:00:00','2020-01-01 00:00:00'),(6,0,'营销','','','/marketing','icon-yingxiao','M',60,1,0,'',0,'2020-01-01 00:00:00','2020-01-01 00:00:00'),(8,0,'统计','','','/statistic','icon-tongji','M',80,1,0,'',0,'2020-01-01 00:00:00','2020-01-01 00:00:00');
/*!40000 ALTER TABLE `eb_system_menu_backup` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_system_menu_bak_20260701`
--

DROP TABLE IF EXISTS `eb_system_menu_bak_20260701`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_system_menu_bak_20260701` (
  `id` int NOT NULL DEFAULT '0' COMMENT '主键ID',
  `pid` int DEFAULT NULL COMMENT '父级ID',
  `menu_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '菜单名称',
  `controller` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '控制器',
  `action` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '方法',
  `path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '路径',
  `icon` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '图标',
  `menu_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '菜单类型',
  `sort` int DEFAULT NULL COMMENT '排序',
  `is_show` tinyint(1) DEFAULT NULL COMMENT '是否显示',
  `is_del` tinyint(1) DEFAULT NULL COMMENT '是否删除',
  `header` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '头部',
  `is_frame` tinyint(1) DEFAULT NULL COMMENT '是否外链',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_system_menu_bak_20260701`
--

LOCK TABLES `eb_system_menu_bak_20260701` WRITE;
/*!40000 ALTER TABLE `eb_system_menu_bak_20260701` DISABLE KEYS */;
INSERT INTO `eb_system_menu_bak_20260701` VALUES (1,0,'运营','','','/operation','icon-yunying','M',10,1,0,'',0,'2020-01-01 00:00:00','2020-01-01 00:00:00'),(2,0,'商品','','','/product','icon-shangpin','M',20,1,0,'',0,'2020-01-01 00:00:00','2020-01-01 00:00:00'),(3,0,'订单','','','/order','icon-dingdan','M',30,1,0,'',0,'2020-01-01 00:00:00','2020-01-01 00:00:00'),(4,0,'用户','','','/user','icon-yonghu','M',40,1,0,'',0,'2020-01-01 00:00:00','2020-01-01 00:00:00'),(5,0,'设置','','','/setting','icon-shezhi','M',50,1,0,'',0,'2020-01-01 00:00:00','2020-01-01 00:00:00'),(6,0,'营销','','','/marketing','icon-yingxiao','M',60,1,0,'',0,'2020-01-01 00:00:00','2020-01-01 00:00:00'),(8,0,'统计','','','/statistics','icon-tongji','M',80,1,0,'',0,'2020-01-01 00:00:00','2020-01-01 00:00:00');
/*!40000 ALTER TABLE `eb_system_menu_bak_20260701` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_system_notification`
--

DROP TABLE IF EXISTS `eb_system_notification`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_system_notification` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `mark` varchar(255) DEFAULT NULL COMMENT '标识',
  `name` varchar(255) DEFAULT NULL COMMENT '通知名称',
  `title` varchar(255) DEFAULT NULL COMMENT '通知标题',
  `template` varchar(255) DEFAULT NULL COMMENT '通知模板',
  `type` int DEFAULT NULL COMMENT '类型',
  `status` tinyint(1) DEFAULT NULL COMMENT '状态',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='通知设置表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_system_notification`
--

LOCK TABLES `eb_system_notification` WRITE;
/*!40000 ALTER TABLE `eb_system_notification` DISABLE KEYS */;
/*!40000 ALTER TABLE `eb_system_notification` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_system_op_log`
--

DROP TABLE IF EXISTS `eb_system_op_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_system_op_log` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `admin_id` int DEFAULT NULL COMMENT '管理员ID',
  `admin_account` varchar(255) DEFAULT NULL COMMENT '管理员账号',
  `module` varchar(64) DEFAULT NULL COMMENT '操作模块',
  `action` varchar(64) DEFAULT NULL COMMENT '操作动作',
  `method` varchar(255) DEFAULT NULL COMMENT '请求方法',
  `url` varchar(500) DEFAULT NULL COMMENT '请求URL',
  `params` text COMMENT '请求参数',
  `ip` varchar(64) DEFAULT NULL COMMENT 'IP地址',
  `user_agent` varchar(255) DEFAULT NULL COMMENT 'User-Agent',
  `cost_ms` int DEFAULT NULL COMMENT '耗时(毫秒)',
  `status` tinyint(1) DEFAULT NULL COMMENT '状态：0失败 1成功',
  `error_msg` text COMMENT '错误信息',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`),
  KEY `idx_admin_id` (`admin_id`),
  KEY `idx_module` (`module`),
  KEY `idx_create_time` (`create_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='系统操作日志表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_system_op_log`
--

LOCK TABLES `eb_system_op_log` WRITE;
/*!40000 ALTER TABLE `eb_system_op_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `eb_system_op_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_system_role`
--

DROP TABLE IF EXISTS `eb_system_role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_system_role` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `role_name` varchar(255) DEFAULT NULL COMMENT '角色名称',
  `rules` text COMMENT '权限规则',
  `level` int DEFAULT NULL COMMENT '等级',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `status` tinyint(1) DEFAULT NULL COMMENT '状态',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='身份管理表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_system_role`
--

LOCK TABLES `eb_system_role` WRITE;
/*!40000 ALTER TABLE `eb_system_role` DISABLE KEYS */;
INSERT INTO `eb_system_role` VALUES (1,'超级管理员','',0,'2020-01-01 00:00:00','2020-01-01 00:00:00',1);
/*!40000 ALTER TABLE `eb_system_role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_system_store`
--

DROP TABLE IF EXISTS `eb_system_store`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_system_store` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `name` varchar(255) DEFAULT NULL COMMENT '门店名称',
  `phone` varchar(255) DEFAULT NULL COMMENT '联系电话',
  `address` varchar(255) DEFAULT NULL COMMENT '省市区',
  `detailed_address` varchar(255) DEFAULT NULL COMMENT '详细地址',
  `image` varchar(255) DEFAULT NULL COMMENT '门店图片',
  `latitude` varchar(255) DEFAULT NULL COMMENT '纬度',
  `longitude` varchar(255) DEFAULT NULL COMMENT '经度',
  `valid_time` varchar(255) DEFAULT NULL COMMENT '有效时间',
  `business_time` varchar(255) DEFAULT NULL COMMENT '营业时间',
  `status` tinyint(1) DEFAULT NULL COMMENT '状态',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `is_del` tinyint(1) DEFAULT NULL COMMENT '是否删除',
  `is_show` tinyint(1) DEFAULT NULL COMMENT '是否显示',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='门店自提';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_system_store`
--

LOCK TABLES `eb_system_store` WRITE;
/*!40000 ALTER TABLE `eb_system_store` DISABLE KEYS */;
/*!40000 ALTER TABLE `eb_system_store` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_system_store_staff`
--

DROP TABLE IF EXISTS `eb_system_store_staff`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_system_store_staff` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `uid` int DEFAULT NULL COMMENT '用户ID',
  `store_id` int DEFAULT NULL COMMENT '门店ID',
  `staff_name` varchar(255) DEFAULT NULL COMMENT '店员名称',
  `phone` varchar(255) DEFAULT NULL COMMENT '手机号',
  `status` tinyint(1) DEFAULT NULL COMMENT '状态',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `is_del` tinyint(1) DEFAULT NULL COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='门店店员表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_system_store_staff`
--

LOCK TABLES `eb_system_store_staff` WRITE;
/*!40000 ALTER TABLE `eb_system_store_staff` DISABLE KEYS */;
/*!40000 ALTER TABLE `eb_system_store_staff` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_system_user_level`
--

DROP TABLE IF EXISTS `eb_system_user_level`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_system_user_level` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `name` varchar(255) DEFAULT NULL COMMENT '等级名称',
  `integral` int DEFAULT NULL COMMENT '积分',
  `image` varchar(255) DEFAULT NULL COMMENT '等级图片',
  `icon` varchar(255) DEFAULT NULL COMMENT '等级图标',
  `background` varchar(255) DEFAULT NULL COMMENT '背景图',
  `discount` int DEFAULT NULL COMMENT '折扣',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `is_del` tinyint(1) DEFAULT NULL COMMENT '是否删除',
  `is_show` tinyint(1) DEFAULT NULL COMMENT '是否显示',
  `grade` int DEFAULT NULL COMMENT '等级',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='用户等级表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_system_user_level`
--

LOCK TABLES `eb_system_user_level` WRITE;
/*!40000 ALTER TABLE `eb_system_user_level` DISABLE KEYS */;
/*!40000 ALTER TABLE `eb_system_user_level` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_user`
--

DROP TABLE IF EXISTS `eb_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_user` (
  `uid` int NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `account` varchar(255) DEFAULT NULL COMMENT '账号',
  `pwd` varchar(255) DEFAULT NULL COMMENT '密码',
  `real_name` varchar(255) DEFAULT NULL COMMENT '真实姓名',
  `birthday` varchar(255) DEFAULT NULL COMMENT '生日',
  `card_id` varchar(255) DEFAULT NULL COMMENT '身份证',
  `mark` varchar(255) DEFAULT NULL COMMENT '备注',
  `group_id` int DEFAULT NULL COMMENT '分组ID',
  `tag_id` varchar(255) DEFAULT NULL COMMENT '标签ID',
  `nickname` varchar(255) DEFAULT NULL COMMENT '昵称',
  `avatar` varchar(255) DEFAULT NULL COMMENT '头像',
  `phone` varchar(255) DEFAULT NULL COMMENT '手机号',
  `sex` int DEFAULT NULL COMMENT '性别',
  `add_ip` varchar(255) DEFAULT NULL COMMENT '添加IP',
  `last_ip` varchar(255) DEFAULT NULL COMMENT '最后登录IP',
  `now_money` decimal(10,2) DEFAULT NULL COMMENT '当前余额',
  `brokerage_price` decimal(10,2) DEFAULT NULL COMMENT '佣金金额',
  `integral` int DEFAULT NULL COMMENT '积分',
  `experience` int DEFAULT NULL COMMENT '经验',
  `sign_num` int DEFAULT NULL COMMENT '连续签到次数',
  `status` tinyint(1) DEFAULT NULL COMMENT '状态',
  `level` int DEFAULT NULL COMMENT '等级',
  `spread_uid` int DEFAULT NULL COMMENT '推广人ID',
  `spread_time` datetime DEFAULT NULL COMMENT '推广时间',
  `user_type` varchar(255) DEFAULT NULL COMMENT '用户类型',
  `is_promoter` tinyint(1) DEFAULT NULL COMMENT '是否推广员',
  `pay_count` int DEFAULT NULL COMMENT '购买次数',
  `spread_count` int DEFAULT NULL COMMENT '推广人数',
  `addres` varchar(255) DEFAULT NULL COMMENT '地址',
  `adminid` int DEFAULT NULL COMMENT '管理员ID',
  `login_type` varchar(255) DEFAULT NULL COMMENT '登录类型',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `last_login_time` datetime DEFAULT NULL COMMENT '最后登录时间',
  `is_del` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否删除',
  PRIMARY KEY (`uid`),
  KEY `idx_account` (`account`),
  KEY `idx_phone` (`phone`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='用户表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_user`
--

LOCK TABLES `eb_user` WRITE;
/*!40000 ALTER TABLE `eb_user` DISABLE KEYS */;
INSERT INTO `eb_user` VALUES (1,'user','e10adc3949ba59abbe56e057f20f883e','测试用户',NULL,NULL,NULL,NULL,NULL,'测试用户','','13800000000',0,NULL,NULL,0.00,0.00,0,0,0,1,NULL,NULL,NULL,'web',0,0,0,'',NULL,'web',NULL,'2026-06-30 06:55:41','2026-06-30 06:55:41',0);
/*!40000 ALTER TABLE `eb_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_user_address`
--

DROP TABLE IF EXISTS `eb_user_address`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_user_address` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `uid` int DEFAULT NULL COMMENT '用户ID',
  `real_name` varchar(255) DEFAULT NULL COMMENT '收货人姓名',
  `phone` varchar(255) DEFAULT NULL COMMENT '收货人电话',
  `province` varchar(255) DEFAULT NULL COMMENT '省',
  `city` varchar(255) DEFAULT NULL COMMENT '市',
  `district` varchar(255) DEFAULT NULL COMMENT '区',
  `detail` varchar(255) DEFAULT NULL COMMENT '详细地址',
  `post_code` varchar(255) DEFAULT NULL COMMENT '邮编',
  `longitude` varchar(255) DEFAULT NULL COMMENT '经度',
  `latitude` varchar(255) DEFAULT NULL COMMENT '纬度',
  `is_default` tinyint(1) DEFAULT NULL COMMENT '是否默认',
  `is_del` tinyint(1) DEFAULT NULL COMMENT '是否删除',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='用户地址表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_user_address`
--

LOCK TABLES `eb_user_address` WRITE;
/*!40000 ALTER TABLE `eb_user_address` DISABLE KEYS */;
INSERT INTO `eb_user_address` VALUES (1,1,'贺嘉','1231565456464','河南','郑州','惠济','郑州工程技术学院',NULL,NULL,NULL,1,NULL,NULL,NULL),(2,1,'贺嘉','12345678912','河南','郑州','惠济','阿斯蒂芬`2',NULL,NULL,NULL,1,NULL,NULL,NULL),(3,1,'贺嘉','12345678912','河南','郑州','惠济','郑州工程技术学院',NULL,NULL,NULL,1,0,NULL,NULL),(4,1,'李源晞','12345678912','河南','郑州','惠济','郑州工程技术学院',NULL,NULL,NULL,0,0,NULL,NULL);
/*!40000 ALTER TABLE `eb_user_address` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_user_bill`
--

DROP TABLE IF EXISTS `eb_user_bill`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_user_bill` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `uid` int DEFAULT NULL COMMENT '用户ID',
  `link_id` varchar(255) DEFAULT NULL COMMENT '关联ID',
  `pm` int DEFAULT NULL COMMENT '0支出1收入',
  `title` varchar(255) DEFAULT NULL COMMENT '账单标题',
  `category` varchar(255) DEFAULT NULL COMMENT '分类',
  `type` varchar(255) DEFAULT NULL COMMENT '类型',
  `number` decimal(10,2) DEFAULT NULL COMMENT '金额',
  `balance` decimal(10,2) DEFAULT NULL COMMENT '余额',
  `mark` varchar(255) DEFAULT NULL COMMENT '备注',
  `status` int DEFAULT NULL COMMENT '状态',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='用户账单表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_user_bill`
--

LOCK TABLES `eb_user_bill` WRITE;
/*!40000 ALTER TABLE `eb_user_bill` DISABLE KEYS */;
/*!40000 ALTER TABLE `eb_user_bill` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_user_collect`
--

DROP TABLE IF EXISTS `eb_user_collect`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_user_collect` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `uid` int DEFAULT NULL COMMENT '用户ID',
  `product_id` int DEFAULT NULL COMMENT '商品ID',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='用户收藏表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_user_collect`
--

LOCK TABLES `eb_user_collect` WRITE;
/*!40000 ALTER TABLE `eb_user_collect` DISABLE KEYS */;
INSERT INTO `eb_user_collect` VALUES (1,1,12,NULL),(2,1,20,NULL);
/*!40000 ALTER TABLE `eb_user_collect` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_user_conversation`
--

DROP TABLE IF EXISTS `eb_user_conversation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_user_conversation` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `conversation_id` varchar(64) NOT NULL COMMENT '会话唯一ID',
  `uid` int DEFAULT NULL COMMENT '用户ID',
  `title` varchar(255) DEFAULT NULL COMMENT '会话标题',
  `last_message` text COMMENT '最后一条消息',
  `message_count` int DEFAULT '0' COMMENT '消息数量',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '状态：0已删除 1正常 2已归档',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_conversation_id` (`conversation_id`),
  KEY `idx_uid` (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='会话管理表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_user_conversation`
--

LOCK TABLES `eb_user_conversation` WRITE;
/*!40000 ALTER TABLE `eb_user_conversation` DISABLE KEYS */;
/*!40000 ALTER TABLE `eb_user_conversation` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_user_extract`
--

DROP TABLE IF EXISTS `eb_user_extract`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_user_extract` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `uid` int DEFAULT NULL COMMENT '用户ID',
  `name` varchar(255) DEFAULT NULL COMMENT '姓名',
  `bank_name` varchar(255) DEFAULT NULL COMMENT '银行名称',
  `bank_code` varchar(255) DEFAULT NULL COMMENT '银行卡号',
  `extract_price` decimal(10,2) DEFAULT NULL COMMENT '提现金额',
  `mark` varchar(255) DEFAULT NULL COMMENT '备注',
  `balance` decimal(10,2) DEFAULT NULL COMMENT '余额',
  `fail_msg` varchar(255) DEFAULT NULL COMMENT '失败原因',
  `status` int DEFAULT NULL COMMENT '状态',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `is_del` tinyint(1) DEFAULT NULL COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='用户提现表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_user_extract`
--

LOCK TABLES `eb_user_extract` WRITE;
/*!40000 ALTER TABLE `eb_user_extract` DISABLE KEYS */;
/*!40000 ALTER TABLE `eb_user_extract` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_user_group`
--

DROP TABLE IF EXISTS `eb_user_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_user_group` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `group_name` varchar(255) DEFAULT NULL COMMENT '分组名称',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='用户分组表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_user_group`
--

LOCK TABLES `eb_user_group` WRITE;
/*!40000 ALTER TABLE `eb_user_group` DISABLE KEYS */;
/*!40000 ALTER TABLE `eb_user_group` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_user_level`
--

DROP TABLE IF EXISTS `eb_user_level`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_user_level` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `uid` int DEFAULT NULL COMMENT '用户ID',
  `level_id` int DEFAULT NULL COMMENT '等级ID',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `is_del` tinyint(1) DEFAULT NULL COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='用户等级记录表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_user_level`
--

LOCK TABLES `eb_user_level` WRITE;
/*!40000 ALTER TABLE `eb_user_level` DISABLE KEYS */;
/*!40000 ALTER TABLE `eb_user_level` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_user_recharge`
--

DROP TABLE IF EXISTS `eb_user_recharge`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_user_recharge` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `uid` int DEFAULT NULL COMMENT '用户ID',
  `order_id` varchar(255) DEFAULT NULL COMMENT '订单ID',
  `price` decimal(10,2) DEFAULT NULL COMMENT '充值金额',
  `paid_price` decimal(10,2) DEFAULT NULL COMMENT '支付金额',
  `refund_price` decimal(10,2) DEFAULT NULL COMMENT '退款金额',
  `paid` tinyint(1) DEFAULT NULL COMMENT '是否支付',
  `pay_type` varchar(255) DEFAULT NULL COMMENT '支付方式',
  `pay_time` datetime DEFAULT NULL COMMENT '支付时间',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `is_del` tinyint(1) DEFAULT NULL COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='用户充值表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_user_recharge`
--

LOCK TABLES `eb_user_recharge` WRITE;
/*!40000 ALTER TABLE `eb_user_recharge` DISABLE KEYS */;
/*!40000 ALTER TABLE `eb_user_recharge` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_user_sign`
--

DROP TABLE IF EXISTS `eb_user_sign`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_user_sign` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `uid` int DEFAULT NULL COMMENT '用户ID',
  `title` varchar(255) DEFAULT NULL COMMENT '签到标题',
  `number` int DEFAULT NULL COMMENT '获得积分',
  `balance` int DEFAULT NULL COMMENT '剩余积分',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='签到记录表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_user_sign`
--

LOCK TABLES `eb_user_sign` WRITE;
/*!40000 ALTER TABLE `eb_user_sign` DISABLE KEYS */;
/*!40000 ALTER TABLE `eb_user_sign` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eb_user_tag`
--

DROP TABLE IF EXISTS `eb_user_tag`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eb_user_tag` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `name` varchar(255) DEFAULT NULL COMMENT '标签名称',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='用户标签表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eb_user_tag`
--

LOCK TABLES `eb_user_tag` WRITE;
/*!40000 ALTER TABLE `eb_user_tag` DISABLE KEYS */;
/*!40000 ALTER TABLE `eb_user_tag` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'crmeb_simple'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-07-01  7:10:59
