mysqldump: [Warning] Using a password on the command line interface can be insecure.
-- MySQL dump 10.13  Distrib 8.0.37, for Win64 (x86_64)
--
-- Host: localhost    Database: stray_animal
-- ------------------------------------------------------
-- Server version	8.0.37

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
-- Table structure for table `activity`
--

DROP TABLE IF EXISTS `activity`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `activity` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '标题',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '内容',
  `time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '时间',
  `img` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '封面',
  `num` int DEFAULT '0' COMMENT '报名人数',
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '地址',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `activity`
--

LOCK TABLES `activity` WRITE;
/*!40000 ALTER TABLE `activity` DISABLE KEYS */;
INSERT INTO `activity` VALUES (6,'征集 | 流浪动物救助故事','222222\n\n','2022-04-04 13:05:34','http://localhost:9090/file/e02ed05c3ea04483976652a72a766244.png',3,'南艳湖'),(7,'征集 | 流浪动物救助故事 | 第二季','##### ++**太可爱了**++','2022-04-04 13:17:51','http://localhost:9090/file/4dee79f00ec64dee89f55d8610653095.png',5,'市府广场');
/*!40000 ALTER TABLE `activity` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `adopt`
--

DROP TABLE IF EXISTS `adopt`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `adopt` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'id',
  `animal_id` int NOT NULL COMMENT '流浪动物id',
  `adopt_status` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL COMMENT '领养状态',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `adopt`
--

LOCK TABLES `adopt` WRITE;
/*!40000 ALTER TABLE `adopt` DISABLE KEYS */;
/*!40000 ALTER TABLE `adopt` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ai_recognition_history`
--

DROP TABLE IF EXISTS `ai_recognition_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ai_recognition_history` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL COMMENT '用户ID',
  `image_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '上传图片',
  `breed` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '识别品种',
  `confidence` int DEFAULT NULL COMMENT '置信度',
  `result_json` text COLLATE utf8mb4_unicode_ci COMMENT '完整识别结果JSON',
  `location` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '发现地点',
  `create_time` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_deleted` tinyint DEFAULT '0' COMMENT '逻辑删除',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ai_recognition_history`
--

LOCK TABLES `ai_recognition_history` WRITE;
/*!40000 ALTER TABLE `ai_recognition_history` DISABLE KEYS */;
/*!40000 ALTER TABLE `ai_recognition_history` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `animal`
--

DROP TABLE IF EXISTS `animal`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `animal` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'id',
  `nickname` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '动物名字',
  `sex` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '动物性别',
  `type` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '种类',
  `age` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '年龄',
  `img` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '动物照片',
  `address` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '活动范围',
  `status` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '身体状态',
  `sterilization` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '是否绝育',
  `vaccine` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '疫苗接种',
  `adopt` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '领养状态',
  `information` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '其他描述',
  `is_adopt` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '是否被领养',
  `praise` int DEFAULT '0',
  `store_id` int DEFAULT NULL COMMENT '所属商户ID',
  `listing_type` varchar(20) COLLATE utf8mb3_unicode_ci DEFAULT 'adopt' COMMENT '发布类型：adopt领养 / sale售卖',
  `price` decimal(10,2) DEFAULT NULL COMMENT '售价',
  `is_active` tinyint DEFAULT '1' COMMENT '上下架：1上架 0下架',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `animal`
--

LOCK TABLES `animal` WRITE;
/*!40000 ALTER TABLE `animal` DISABLE KEYS */;
INSERT INTO `animal` VALUES (1,'小猫咪','公','猫','2周岁','http://localhost:9090/file/3347e687a75a4ba5903cbbae528255e2.jpg','室内','良好','是','已接种','可领养','性格温顺','否',0,NULL,'adopt',NULL,1),(2,'小土狗','公','狗','12个月','http://localhost:9090/file/53db393999794c3489573ff29e288ec9.jpg','室外、室内','健康','否','未接种','不可领养','可爱的狗狗','是',2,NULL,'adopt',NULL,1),(3,'可爱的小狗','公','田园犬','2','http://localhost:9090/file/172e87eda6ab499da8b715053653f6c7.png','楼下公园','健康','是','已接种','不可领养','干净可爱','是',0,NULL,'adopt',NULL,1),(4,'咳咳','母','狸花猫','3','http://localhost:9090/file/63119c526e6e4654aa7b24ac89f4b09f.jpg','小公园','健康','否','未接种','可领养','很聪明','否',0,NULL,'adopt',NULL,1),(5,'小橘','公','橘猫','3个月','http://localhost:9091/file/cat01_cat.jpg','幸福路88号','健康，已驱虫','否','未接种','可领养',NULL,'否',0,1,'adopt',NULL,1),(6,'蓝宝','母','英短蓝猫','6个月','http://localhost:9091/file/cat02_cat.jpg','幸福路88号','健康，疫苗齐全','是','已接种','可领养',NULL,'否',0,1,'sale',800.00,1),(7,'糯米','母','暹罗猫','1岁','http://localhost:9091/file/cat03_cat.jpg','幸福路88号','已绝育，性格温顺','是','已接种','已领养',NULL,'是',2,1,'adopt',NULL,1),(8,'团子','公','三花猫','8个月','http://localhost:9091/file/cat04_cat.jpg','幸福路88号','健康活泼','否','已接种','可领养',NULL,'否',1,1,'adopt',NULL,1),(10,'阿福','公','奶牛猫','2岁','http://localhost:9091/file/cat06_cat.jpg','中山路120号','性格豪爽，独立','是','已接种','可领养',NULL,'否',1,2,'adopt',NULL,1),(11,'雪球','母','波斯猫','4个月','http://localhost:9091/file/cat07_cat.jpg','中山路120号','纯种波斯，扁脸可爱','否','已接种','可领养',NULL,'否',0,2,'sale',1200.00,0),(12,'小咪','公','sb','5个月','http://localhost:9091/file/2be89cc0fc9442ff9000000760236fdb.png',NULL,'健康',NULL,NULL,NULL,'调皮',NULL,0,7,'adopt',NULL,1),(13,'等等','公','等等','15','http://localhost:9091/file/582c164e5d67441d8b428c8aac182bd0.png',NULL,'健康',NULL,NULL,NULL,'无\n',NULL,0,6,'adopt',NULL,1);
/*!40000 ALTER TABLE `animal` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `applcation`
--

DROP TABLE IF EXISTS `applcation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `applcation` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'id',
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '姓名',
  `sex` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '性别',
  `age` int DEFAULT NULL COMMENT '年龄',
  `experience` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '养宠经验',
  `pet` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '宠物',
  `phone` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '联系方式',
  `married` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '婚姻',
  `income` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '收入',
  `profession` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '职业',
  `address` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '住址',
  `reason` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '领养理由',
  `state` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT '待审核' COMMENT '状态',
  `animal_id` int DEFAULT NULL COMMENT '动物id',
  `user_id` int DEFAULT NULL COMMENT '用户id',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `applcation`
--

LOCK TABLES `applcation` WRITE;
/*!40000 ALTER TABLE `applcation` DISABLE KEYS */;
INSERT INTO `applcation` VALUES (1,'张胜','男',29,'无经验',NULL,'13899887799','未婚','5000+','程序员','广州','喜欢','审核不通过',2,2),(2,'王二','男',29,'有经验',NULL,'13988990099','已婚','9000+','私企员工','广州','喜欢','审核通过',2,3),(3,'程序员山山','男',28,'有经验',NULL,'15855664477','未婚','3000','程序员','合肥','喜欢小动物','审核通过',3,1),(5,'刘','男',18,'有经验',NULL,'18880975555','已婚','888888888888888888','无','北京故宫','抓老鼠','待审核',4,1),(6,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'待审核',9,8),(7,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'待审核',11,8),(8,NULL,NULL,NULL,NULL,NULL,NULL,'已婚',NULL,NULL,NULL,NULL,'待审核',5,8),(9,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'待审核',11,8);
/*!40000 ALTER TABLE `applcation` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `article`
--

DROP TABLE IF EXISTS `article`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `article` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `user_id` int DEFAULT NULL,
  `time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `article`
--

LOCK TABLES `article` WRITE;
/*!40000 ALTER TABLE `article` DISABLE KEYS */;
INSERT INTO `article` VALUES (6,'我家小猫','我家小猫太可爱了',1,'2022-04-04 13:47:37','管理员'),(7,'我家小狗','小狗太可爱了',1,'2022-04-04 14:17:53','管理员'),(8,'爱护动物人人有责','![7777.jpg](http://localhost:9090/file/60076d28ab4d45e3afc56bc95524e1bd.jpg)\n\n小动物是人类的朋友，大家一起爱护动物',1,'2023-12-13 00:21:20','管理员');
/*!40000 ALTER TABLE `article` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `article_kp`
--

DROP TABLE IF EXISTS `article_kp`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `article_kp` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '标题',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '内容',
  `time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '时间',
  `img` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '封面',
  `read1` int DEFAULT '0' COMMENT '阅读数',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `article_kp`
--

LOCK TABLES `article_kp` WRITE;
/*!40000 ALTER TABLE `article_kp` DISABLE KEYS */;
INSERT INTO `article_kp` VALUES (6,'测网速文章','222222','2022-04-04 13:05:34','http://localhost:9090/file/778dcce1cd5946109af4a527e48c9a18.jpg',6),(7,'少时诵诗书','222','2022-04-04 13:17:51','http://localhost:9090/file/67f86caf6da04db1a4fc43a2ce05b82d.jpg',9),(8,'流浪猫TNR救助指南','## 什么是TNR？\n\nTNR（Trap-Neuter-Return）即抓捕-绝育-放归，是目前国际公认最科学、最人道的流浪猫治理方式。\n\n### TNR三步走\n\n1. **抓捕（Trap）**：使用专业诱捕笼，安全捕获流浪猫，避免造成猫咪应激。\n2. **绝育（Neuter）**：由专业兽医进行绝育手术，同时剪耳标记（左耳剪去一角），方便日后识别已绝育个体。\n3. **放归（Return）**：术后恢复良好后，放回原栖息地，由社区志愿者持续投喂和监测。\n\n### 为什么要做TNR？\n\n- 控制流浪猫数量：一对未绝育的流浪猫及其后代，7年内可繁衍超过42万只\n- 减少发情期扰民：绝育后猫咪不再嚎叫、打斗\n- 改善猫咪健康：绝育可降低生殖系统疾病风险\n\n### 你可以做什么？\n\n如果你发现小区有未绝育的流浪猫，可以联系本平台的爱心商户或救助站，申请TNR援助。','2024-06-20','http://localhost:9091/file/cat01_cat.jpg',326),(9,'新猫到家必做5件事','## 接猫前的准备\n\n恭喜你即将迎来一只小猫咪！无论你是领养还是购买，以下几件事一定要提前准备好：\n\n### 1. 安全空间\n准备一个安静的小房间作为猫咪的\"安全屋\"，放好猫砂盆、食盆、水盆和猫窝。刚到家的猫咪需要一段时间适应，不要急着让它探索全屋。\n\n### 2. 基础物资清单\n- **猫粮**：询问原主人/救助站猫咪之前吃的品牌，先不要换粮\n- **猫砂+猫砂盆**：建议开放式，方便猫咪找到\n- **猫抓板**：防止猫咪抓坏家具\n- **猫包/航空箱**：外出就医必备\n\n### 3. 健康检查\n到家一周内带猫咪去宠物医院做基础体检、驱虫和疫苗接种。\n\n### 4. 封窗！封窗！封窗！\n这是最重要的安全措施！每年都有大量猫咪从窗户坠楼，一定要安装结实纱窗。\n\n### 5. 耐心适应\n猫咪可能需要几天到几周适应新环境。不要强迫抱它，让它自己慢慢探索和靠近你。','2024-06-18','http://localhost:9091/file/cat05_cat.jpg',258),(10,'猫咪行为解读：它想告诉你什么','## 读懂猫咪的身体语言\n\n猫咪不会说话，但它们的身体语言非常丰富。\n\n### 尾巴\n- **高高竖起**：开心、自信、愿意互动\n- **快速甩动**：烦躁、不耐烦，可能随时攻击\n- **夹在两腿间**：害怕、紧张\n- **轻轻摆动**：专注、好奇\n\n### 耳朵\n- **朝前**：放松、友好\n- **向两侧平贴（飞机耳）**：害怕或生气了\n- **不停转动**：警惕、在收集声音信息\n\n### 声音\n- **咕噜声**：通常表示满足，但生病时也会发出\n- **喵喵叫**：与人类交流的方式，猫与猫之间几乎不喵叫\n- **哈气声**：警告、恐惧，\"离我远点！\"\n\n### 行为\n- **踩奶**：回到幼猫时期的舒适记忆，表示极度放松和信任\n- **用脸颊蹭你**：在你身上留下气味标记，\"你是我的\"\n- **送\"礼物\"（死老鼠等）**：把你当家人，想分享猎物或教你捕猎','2024-06-15','http://localhost:9091/file/cat07_cat.jpg',412),(11,'猫咪常见疾病预防指南','## 猫咪健康防护知识\n\n### 1. 猫瘟（泛白细胞减少症）\n高度传染性病毒疾病，死亡率极高。**必须接种疫苗！** 幼猫8周龄开始接种，每年加强一次。\n\n### 2. 猫鼻支（猫疱疹病毒）\n症状：打喷嚏、流鼻涕、眼睛发炎。流浪猫高发。接种猫三联疫苗可有效预防。\n\n### 3. 寄生虫\n- **体内**：蛔虫、绦虫等，建议每3个月驱虫一次\n- **体外**：跳蚤、耳螨等，每月驱虫一次\n\n### 4. 泌尿系统疾病\n特别是公猫易发。多喝水、吃湿粮、保持猫砂盆清洁可预防。\n\n### 5. 口腔疾病\n牙结石、牙龈炎常见，建议定期刷牙或使用洁牙零食。\n\n> 重要提示：以上内容仅供参考。如果猫咪出现异常症状，请及时就医！','2024-06-12','http://localhost:9091/file/cat09_cat.jpg',187),(12,'为什么要领养代替购买','## 领养一只流浪猫，改变两个生命\n\n### 流浪猫的现状\n目前中国城市中流浪猫数量超过4000万只。它们面临饥饿、疾病、交通事故、恶劣天气等威胁，平均寿命只有2-3年，而家猫可达15-20年。\n\n### 为什么不建议购买\n- 后院猫舍繁殖环境恶劣，母猫被当作\"生产机器\"\n- 为追求纯种外貌，近亲繁殖导致遗传疾病\n- 每年大量猫咪被遗弃，加剧流浪问题\n\n### 领养的好处\n- **拯救生命**：给一只流浪猫第二次生命\n- **健康保障**：领养前已完成体检、驱虫和疫苗接种\n- **性格可知**：救助站会告知猫咪性格，帮你找到最合适的伙伴\n- **费用更低**：多数领养免费或仅收取基础医疗费\n\n### 如何在本平台领养？\n1. 浏览\"猫咪领养\"页面，找到心仪的猫咪\n2. 提交领养申请\n3. 通过审核后，与救助站/商户对接\n4. 签署领养协议，带猫咪回家！','2024-06-10','http://localhost:9091/file/cat11_kitten.jpg',523),(13,'如何正确喂养流浪猫','## 科学投喂，爱心不盲目\n\n### 投喂原则\n- **定点**：在固定的投喂点投喂，避免影响社区环境\n- **定时**：建议早晚各一次，让猫咪形成规律\n- **定量**：每次放够猫咪1-2小时能吃完的量，不要堆积\n\n### 推荐食物\n- **猫粮**（首选）：营养均衡，方便储存\n- **猫罐头**：补充水分，提高食欲\n- **干净饮水**：每天更换清水\n\n### 不要喂的食物\n- ❌ 牛奶：大多数猫乳糖不耐受，会腹泻\n- ❌ 人类饭菜：含盐量高，损害肾脏\n- ❌ 骨头：可能刺伤口腔或消化道\n- ❌ 巧克力、洋葱、大蒜：对猫有毒性\n\n### 投喂后\n- 及时清理残余食物和包装袋\n- 观察猫咪健康状况，发现异常及时上报平台\n- 配合社区TNR计划，为投喂的猫咪安排绝育','2024-06-08','http://localhost:9091/file/cat02_cat.jpg',298);
/*!40000 ALTER TABLE `article_kp` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `comment`
--

DROP TABLE IF EXISTS `comment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `comment` (
  `id` int NOT NULL AUTO_INCREMENT,
  `content` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '回复内容',
  `user` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '回复人',
  `time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '回复时间',
  `pid` int DEFAULT NULL COMMENT '父id',
  `article_id` int DEFAULT NULL COMMENT '文章id',
  `type` int DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `comment`
--

LOCK TABLES `comment` WRITE;
/*!40000 ALTER TABLE `comment` DISABLE KEYS */;
INSERT INTO `comment` VALUES (5,'2222','管理员','2022-04-04 14:11:28',NULL,6,2),(6,'2223333','管理员','2022-04-04 14:13:09',NULL,6,2),(7,'我是王五','我是王五','2022-04-04 14:18:47',NULL,7,2),(8,'2222','我是王五','2022-04-04 14:19:04',NULL,7,2),(9,'哈哈','myjjj','2023-12-13 00:04:53',NULL,2,1),(10,'你好啥','管理员','2023-12-13 00:21:33',NULL,8,2),(11,'11111','管理员','2024-04-29 18:54:56',NULL,2,1),(12,'好好','管理员','2024-04-29 18:56:08',NULL,1,1),(14,'我要','5555','2026-06-26 10:19:17',NULL,4,1),(15,'你是给0的小猫咪','管理员','2026-06-26 15:42:59',NULL,9,2),(16,'我要了','管理员','2026-06-26 15:44:52',NULL,3,1),(17,'nihao \n','管理员','2026-06-26 21:29:46',NULL,8,2),(18,'我要了','管理员','2026-06-27 08:42:14',NULL,11,1),(19,'你好\n','管理员','2026-06-28 11:48:48',NULL,5,1);
/*!40000 ALTER TABLE `comment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `donate`
--

DROP TABLE IF EXISTS `donate`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `donate` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'id',
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '捐款人',
  `goods` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '捐赠物资',
  `time` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '捐款事件',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `donate`
--

LOCK TABLES `donate` WRITE;
/*!40000 ALTER TABLE `donate` DISABLE KEYS */;
INSERT INTO `donate` VALUES (1,'张三','牛奶','2022-04-04 11:58:21');
/*!40000 ALTER TABLE `donate` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `feed`
--

DROP TABLE IF EXISTS `feed`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `feed` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'id',
  `img` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '环境照片1',
  `img2` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '环境照片2',
  `img3` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '环境照片3',
  `address` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '地址',
  `information` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '相关描述',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `feed`
--

LOCK TABLES `feed` WRITE;
/*!40000 ALTER TABLE `feed` DISABLE KEYS */;
INSERT INTO `feed` VALUES (1,'http://localhost:9090/file/bc8a89465259447daf7f99bdd47c6922.jpg','http://localhost:9090/file/066fc3a6865b4b8292fdf6d6c32a1387.jpg','http://localhost:9090/file/3bc95b64100d46bfacb1e287f3355e96.jpg','小区','救助');
/*!40000 ALTER TABLE `feed` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `feeding_point`
--

DROP TABLE IF EXISTS `feeding_point`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `feeding_point` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '投喂点名称',
  `location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '详细位置',
  `latitude` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '纬度',
  `longitude` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '经度',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '描述',
  `manager` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '负责人',
  `feeding_time` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '建议投喂时间',
  `status` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT 'active' COMMENT 'active/inactive',
  `cat_count` int DEFAULT '0' COMMENT '常驻猫咪数量',
  `create_time` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `feeding_point`
--

LOCK TABLES `feeding_point` WRITE;
/*!40000 ALTER TABLE `feeding_point` DISABLE KEYS */;
INSERT INTO `feeding_point` VALUES (1,'南湖公园东门投喂点','南湖公园东门左侧花坛旁','30.5728','104.0728','有遮蔽棚，每日有志愿者巡查','李阿姨','每日 7:00 / 17:00','active',8,'2024-05-01'),(2,'幸福小区中心花园','幸福小区3号楼后花园凉亭','30.5628','104.0628','社区居委会认证点位','王女士','每日 6:30 / 18:30','active',5,'2024-05-10'),(3,'中山路万家超市门口','中山路120号万家超市左侧','30.5828','104.0768','爱心商户设置，有固定猫粮供应','超市员工','每日 8:00 / 19:00','active',3,'2024-06-01'),(4,'建设路街角公园','建设路与和平路交叉口','30.5928','104.0668','简易投喂点，需志愿者续粮','张先生','每日 7:30 / 17:30','active',4,'2024-06-12');
/*!40000 ALTER TABLE `feeding_point` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fund_ledger`
--

DROP TABLE IF EXISTS `fund_ledger`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fund_ledger` (
  `id` int NOT NULL AUTO_INCREMENT,
  `date` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '日期',
  `item` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '项目名称',
  `type` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '类型：income/expense',
  `amount` decimal(10,2) DEFAULT NULL COMMENT '金额',
  `donor` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '来源/去向',
  `note` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '备注',
  `create_time` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fund_ledger`
--

LOCK TABLES `fund_ledger` WRITE;
/*!40000 ALTER TABLE `fund_ledger` DISABLE KEYS */;
INSERT INTO `fund_ledger` VALUES (1,'2024-06-15','爱心人士捐款','income',500.00,'匿名用户','用于流浪猫绝育','2024-06-15 10:00:00'),(2,'2024-06-14','猫咪绝育手术费','expense',800.00,'乐乐宠物医院','3只猫咪绝育手术','2024-06-14 15:30:00'),(3,'2024-06-12','猫粮采购','expense',320.00,'喵星球宠物店','皇家猫粮10kg','2024-06-12 09:00:00'),(4,'2024-06-10','商户月捐','income',200.00,'万家超市','6月份月捐','2024-06-10 14:00:00'),(5,'2024-06-08','疫苗费用','expense',450.00,'安心宠物诊所','5只猫咪三联疫苗','2024-06-08 11:00:00');
/*!40000 ALTER TABLE `fund_ledger` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `goods_donation`
--

DROP TABLE IF EXISTS `goods_donation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `goods_donation` (
  `id` int NOT NULL AUTO_INCREMENT,
  `date` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `donor` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '捐赠人',
  `item` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '物品名称',
  `quantity` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '数量',
  `recipient` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '接收方',
  `status` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT '待发放' COMMENT '状态',
  `create_time` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `goods_donation`
--

LOCK TABLES `goods_donation` WRITE;
/*!40000 ALTER TABLE `goods_donation` DISABLE KEYS */;
INSERT INTO `goods_donation` VALUES (1,'2024-06-15','李女士','皇家猫粮（2kg装）','5袋','南湖投喂点','已发放','2024-06-15'),(2,'2024-06-13','喵星球宠物生活馆','猫砂（10L装）','10袋','救助站','已发放','2024-06-13'),(3,'2024-06-10','张先生','猫罐头','24罐','幸福小区投喂点','已发放','2024-06-10'),(4,'2024-06-08','万家超市','猫粮（500g试用装）','30袋','各投喂点','发放中','2024-06-08');
/*!40000 ALTER TABLE `goods_donation` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lost`
--

DROP TABLE IF EXISTS `lost`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lost` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'id',
  `nickname` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '走失宠物名字',
  `type` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '种类',
  `sex` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '性别',
  `person` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '联系人',
  `phone` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '联系方式',
  `status1` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '已丢失/带领回',
  `status2` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '找回状态',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lost`
--

LOCK TABLES `lost` WRITE;
/*!40000 ALTER TABLE `lost` DISABLE KEYS */;
INSERT INTO `lost` VALUES (1,'三毛','狗','公','斩少女','13900887766','已丢失','未找到'),(2,'小米','猫','母','小法','13988997766','已丢失','未找到');
/*!40000 ALTER TABLE `lost` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notice`
--

DROP TABLE IF EXISTS `notice`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notice` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '名称',
  `content` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '内容',
  `time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notice`
--

LOCK TABLES `notice` WRITE;
/*!40000 ALTER TABLE `notice` DISABLE KEYS */;
INSERT INTO `notice` VALUES (1,'爱护动物','请大家爱护小动物，小动物是人类的朋友','2024-04-11 12:08:03'),(2,'系统开发完成','系统已经完成，欢迎大家使用','2022-04-04 12:23:18'),(3,'内测','供用户免费使用：）','2026-06-26 21:37:25');
/*!40000 ALTER TABLE `notice` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rescue`
--

DROP TABLE IF EXISTS `rescue`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rescue` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'id',
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '名称',
  `addres` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '地址',
  `img` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '照片',
  `person` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '联系人',
  `phone` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '联系方式',
  `information` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '相关描述',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rescue`
--

LOCK TABLES `rescue` WRITE;
/*!40000 ALTER TABLE `rescue` DISABLE KEYS */;
INSERT INTO `rescue` VALUES (1,'救助1号','市府广场','http://localhost:9090/file/de24575440064035a5df68219fd3813d.jpg','李约瑟','13977886699','救助');
/*!40000 ALTER TABLE `rescue` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `salvation`
--

DROP TABLE IF EXISTS `salvation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `salvation` (
  `id` int NOT NULL AUTO_INCREMENT,
  `information` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '情况描述',
  `img` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '现场照片',
  `address` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '地点',
  `time` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '发现时间',
  `person` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '联系人',
  `phone` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '联系方式',
  `state` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT '未解决' COMMENT '解决状态',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `salvation`
--

LOCK TABLES `salvation` WRITE;
/*!40000 ALTER TABLE `salvation` DISABLE KEYS */;
INSERT INTO `salvation` VALUES (1,'小野猫','http://localhost:9090/file/953a7da6404d4d438a88f19657fdfa03.jpg','市中心','2022-04-04 07:00:00','张三','13988990077','已解决'),(2,'小野猫','http://localhost:9090/file/6ab2e20eae204c78b5dc50d113cb897f.jpg','科技馆','2022-04-04 10:17:47','张飞','13088997766','未解决'),(6,'小幼猫','http://localhost:9091/file/9428d331a1cb452db7393448f3ab5d6c.png','北京','2026-06-10 00:00:00','666','15888888888','未解决'),(7,'流浪中','http://localhost:9091/file/d9976f25d5b84380b36fec775a3aed0a.png','北京故宫','2026-06-27 08:39:28','张三','18888888888','未解决');
/*!40000 ALTER TABLE `salvation` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sterilization`
--

DROP TABLE IF EXISTS `sterilization`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sterilization` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'id',
  `animal_id` int DEFAULT NULL COMMENT '流浪动物id',
  `catch1` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '捕捉状态',
  `sterilization` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '绝育状态',
  `release1` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '放生状态',
  `vaccine` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '疫苗状态',
  `animal_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sterilization`
--

LOCK TABLES `sterilization` WRITE;
/*!40000 ALTER TABLE `sterilization` DISABLE KEYS */;
INSERT INTO `sterilization` VALUES (2,1,'已捕捉','是','未放生','已接种','小猫咪');
/*!40000 ALTER TABLE `sterilization` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_dict`
--

DROP TABLE IF EXISTS `sys_dict`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_dict` (
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '名称',
  `value` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '内容',
  `type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '类型'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_dict`
--

LOCK TABLES `sys_dict` WRITE;
/*!40000 ALTER TABLE `sys_dict` DISABLE KEYS */;
INSERT INTO `sys_dict` VALUES ('user','el-icon-user','icon'),('house','el-icon-house','icon'),('menu','el-icon-menu','icon'),('s-custom','el-icon-s-custom','icon'),('s-grid','el-icon-s-grid','icon'),('document','el-icon-document','icon'),('coffee','el-icon-coffee\r\n','icon'),('s-marketing','el-icon-s-marketing','icon');
/*!40000 ALTER TABLE `sys_dict` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_file`
--

DROP TABLE IF EXISTS `sys_file`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_file` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'id',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '文件名称',
  `type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '文件类型',
  `size` bigint DEFAULT NULL COMMENT '文件大小(kb)',
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '下载链接',
  `md5` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '文件md5',
  `is_delete` tinyint(1) DEFAULT '0' COMMENT '是否删除',
  `enable` tinyint(1) DEFAULT '1' COMMENT '是否禁用链接',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=149 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_file`
--

LOCK TABLES `sys_file` WRITE;
/*!40000 ALTER TABLE `sys_file` DISABLE KEYS */;
INSERT INTO `sys_file` VALUES (37,'keyboard.jpg','jpg',169,'http://localhost:9090/file/b8f9f9da831e458080a7907745dd08bf.jpg','25f8eadc1cf2150cb557cc494354c499',0,1),(38,'qq音乐.png','png',445,'http://localhost:9090/file/607a2175097b4164905bfb316f4b135d.png','793fd534fa705475eb3358f68c87ec68',0,1),(39,'courgette.log','log',0,'http://localhost:9090/file/7716acb75ec042baa0060e07e16c75ea.log','d41d8cd98f00b204e9800998ecf8427e',0,1),(40,'mp.jpg','jpg',32,'http://localhost:9090/file/70882b6b03914e38b4b6a7e025bedd89.jpg','cb887a9d64563352edce80cf50296cc5',0,1),(41,'spring.png','png',4,'http://localhost:9090/file/94112e8435cb4406bcbb8027c68075b1.png','3e0089a8778351ae5c7bde6df7eb61fe',0,1),(42,'manage.jpg','jpg',74,'http://localhost:9090/file/81dc2c4e43dd4470b7aa68e834a6710b.jpg','16a137ade22505a118af8a386c8b4a51',0,1),(43,'wx.jpg','jpg',61,'http://localhost:9090/file/24c8262ba9a3400da653cd46ce991b3d.jpg','9b6af0e36fde3ae55f06e225a110d103',0,1),(44,'coffee2.jpg','jpg',119,'http://localhost:9090/file/c774308c39a94ae78e77fa1f18f9ebe8.jpg','748e2639d25445651172798cebf169ab',0,1),(45,'java.png','png',544,'http://localhost:9090/file/95de6cb968744e4cbbe19d424d99af59.png','06f01286858e8e4ed47746fbd194c0ae',0,1),(46,'1.jpg','jpg',13,'http://localhost:9090/file/17cfd74665364bdaa8632fe3a7afd8a2.jpg','d4c3baabf8b467c225b39207fea618b6',0,1),(47,'boot.png','png',423,'http://localhost:9090/file/abae37ca1a6a4bc2acecdddaed9af142.png','c4f07569176f8d71b5c852587035dbaa',0,1),(48,'0e020e1337474a93ba3b43a75b2890ee.doc','doc',47,'http://localhost:9090/file/ecdd73c8d44b4b948e81cd4df8f2c59a.doc','9ace4fac24420f85c753aa663009edb4',1,1),(49,'3.jpg','jpg',22,'http://localhost:9090/file/a2d2da19bde9429c96d2e627b0f03a64.jpg','fb96c7d2e7f999f5e604cdfaa62ba9b6',0,1),(50,'0e020e1337474a93ba3b43a75b2890ee.doc','doc',47,'http://localhost:9090/file/ecdd73c8d44b4b948e81cd4df8f2c59a.doc','9ace4fac24420f85c753aa663009edb4',1,1),(51,'SpringBoot集成支付宝沙箱支付.docx','docx',1762,'http://localhost:9090/file/cd0c67fcbb1a419aab7f1deaaa566f40.docx','56f866f2e95e515deef34e62b03d8193',0,1),(52,'p538187208.jpg','jpg',221,'http://localhost:9090/file/bbe13e7e29c94e8d8eff233d289741d3.jpg','737061eeafa267e3af608f983fff892a',0,1),(53,'p538306328.jpg','jpg',209,'http://localhost:9090/file/83fd32c1d5ff47f1b4fdabae6fcb753c.jpg','1941d0cbdb3a9e683921caf2b10396a8',0,1),(54,'p538359297.jpg','jpg',104,'http://localhost:9090/file/12ee2a9b1e3e474d985e527e8ef7b127.jpg','a02fe4f5faad4d907113fbbf8736c195',0,1),(55,'109951166671773481.jpg','jpg',44,'http://localhost:9090/file/7fb997978b95479aa3e53f459238fc8b.jpg','56a572901fe4a518173143c79d0a2f96',0,1),(56,'p538515362.jpg','jpg',89,'http://localhost:9090/file/840647717fb4487cb4a2d9e1c54228ea.jpg','89d9271ce23e02ddaf5701504237e76c',0,1),(57,'p538779436.jpg','jpg',109,'http://localhost:9090/file/0f93c3ce2daa4c28b6b6e98ebd4cd802.jpg','57a78ba0bd40da1fa62b22be2d6ed787',0,1),(58,'109951166509784238.jpg','jpg',48,'http://localhost:9090/file/f0c6c9006876481885afb796e252ef48.jpg','2dd7e11dc6befe47abd09f28f6451821',0,1),(59,'109951166509784238.jpg','jpg',48,'http://localhost:9090/file/f0c6c9006876481885afb796e252ef48.jpg','2dd7e11dc6befe47abd09f28f6451821',0,1),(60,'109951166509784238.jpg','jpg',48,'http://localhost:9090/file/f0c6c9006876481885afb796e252ef48.jpg','2dd7e11dc6befe47abd09f28f6451821',0,1),(61,'p538359297.jpg','jpg',104,'http://localhost:9090/file/12ee2a9b1e3e474d985e527e8ef7b127.jpg','a02fe4f5faad4d907113fbbf8736c195',0,1),(62,'p538203308.jpg','jpg',126,'http://localhost:9090/file/886d7e8105f94b8b9984606acdc77384.jpg','8f1b6e5de88a499d1bdb1411b8e74ce4',0,1),(63,'p538306328.jpg','jpg',209,'http://localhost:9090/file/83fd32c1d5ff47f1b4fdabae6fcb753c.jpg','1941d0cbdb3a9e683921caf2b10396a8',0,1),(64,'p538779436.jpg','jpg',109,'http://localhost:9090/file/0f93c3ce2daa4c28b6b6e98ebd4cd802.jpg','57a78ba0bd40da1fa62b22be2d6ed787',0,1),(65,'p538779436.jpg','jpg',109,'http://localhost:9090/file/0f93c3ce2daa4c28b6b6e98ebd4cd802.jpg','57a78ba0bd40da1fa62b22be2d6ed787',0,1),(66,'p538306328.jpg','jpg',209,'http://localhost:9090/file/83fd32c1d5ff47f1b4fdabae6fcb753c.jpg','1941d0cbdb3a9e683921caf2b10396a8',0,1),(67,'p538359297.jpg','jpg',104,'http://localhost:9090/file/12ee2a9b1e3e474d985e527e8ef7b127.jpg','a02fe4f5faad4d907113fbbf8736c195',0,1),(68,'p538306328.jpg','jpg',209,'http://localhost:9090/file/83fd32c1d5ff47f1b4fdabae6fcb753c.jpg','1941d0cbdb3a9e683921caf2b10396a8',0,1),(69,'p538203308.jpg','jpg',126,'http://localhost:9090/file/886d7e8105f94b8b9984606acdc77384.jpg','8f1b6e5de88a499d1bdb1411b8e74ce4',0,1),(70,'p538306328.jpg','jpg',209,'http://localhost:9090/file/83fd32c1d5ff47f1b4fdabae6fcb753c.jpg','1941d0cbdb3a9e683921caf2b10396a8',0,1),(71,'p538187208.jpg','jpg',221,'http://localhost:9090/file/bbe13e7e29c94e8d8eff233d289741d3.jpg','737061eeafa267e3af608f983fff892a',0,1),(72,'p538779436.jpg','jpg',109,'http://localhost:9090/file/0f93c3ce2daa4c28b6b6e98ebd4cd802.jpg','57a78ba0bd40da1fa62b22be2d6ed787',0,1),(73,'p538203308.jpg','jpg',126,'http://localhost:9090/file/886d7e8105f94b8b9984606acdc77384.jpg','8f1b6e5de88a499d1bdb1411b8e74ce4',0,1),(74,'p538359297.jpg','jpg',104,'http://localhost:9090/file/12ee2a9b1e3e474d985e527e8ef7b127.jpg','a02fe4f5faad4d907113fbbf8736c195',0,1),(75,'p538306328.jpg','jpg',209,'http://localhost:9090/file/83fd32c1d5ff47f1b4fdabae6fcb753c.jpg','1941d0cbdb3a9e683921caf2b10396a8',0,1),(76,'p538515362.jpg','jpg',89,'http://localhost:9090/file/840647717fb4487cb4a2d9e1c54228ea.jpg','89d9271ce23e02ddaf5701504237e76c',0,1),(77,'77.png','png',6442,'http://localhost:9090/file/d25f29bfcfa945699ba43b86ba022664.png','2abeff668cc22d82af3a82f7a504c0bd',0,1),(78,'bridge-3825439_960_720.webp','webp',77,'http://localhost:9090/file/b7f128f8b77a408c965f2c0480a538a8.webp','0d3839f085078f34c159794e99b101c1',0,1),(79,'222.png','png',1175,'http://localhost:9090/file/78ba9a04853845dd819d442132cec41b.png','1cf035b8f674c68a9fb999df10c49210',0,1),(80,'2.jpg','jpg',61,'http://localhost:9090/file/fd5da45053e34f6eaca7d8dfe7893e1d.jpg','698f208b46b5b780a231593517b6b26e',0,1),(81,'109951166509784238.jpg','jpg',48,'http://localhost:9090/file/f0c6c9006876481885afb796e252ef48.jpg','2dd7e11dc6befe47abd09f28f6451821',0,1),(82,'109951166671773481.jpg','jpg',44,'http://localhost:9090/file/7fb997978b95479aa3e53f459238fc8b.jpg','56a572901fe4a518173143c79d0a2f96',0,1),(83,'2.jpg','jpg',61,'http://localhost:9090/file/fd5da45053e34f6eaca7d8dfe7893e1d.jpg','698f208b46b5b780a231593517b6b26e',0,1),(84,'2.jpg','jpg',61,'http://localhost:9090/file/fd5da45053e34f6eaca7d8dfe7893e1d.jpg','698f208b46b5b780a231593517b6b26e',0,1),(85,'2.jpg','jpg',61,'http://localhost:9090/file/fd5da45053e34f6eaca7d8dfe7893e1d.jpg','698f208b46b5b780a231593517b6b26e',0,1),(86,'2.jpg','jpg',61,'http://localhost:9090/file/fd5da45053e34f6eaca7d8dfe7893e1d.jpg','698f208b46b5b780a231593517b6b26e',0,1),(87,'3.jpg','jpg',53,'http://localhost:9090/file/0601b66bb2324a278664c0cda7c25668.jpg','aab7e79dc76783ab67dd5359b2b428d0',0,1),(88,'109951166950559389.jpg','jpg',18,'http://localhost:9090/file/6e8f37f7009e4d18a72e1970d2762faf.jpg','773d42f1cc4fc27f29388571bf3bc8b3',0,1),(89,'截屏2022-12-09 上午9.36.55.png','png',183,'http://localhost:9090/file/080f009b31cb4a3fa5a6a9ab56d2fe1d.png','5818f3264d53eca6b37c838b167f7b79',0,1),(90,'截屏2023-04-19 下午2.28.27.png','png',157,'http://localhost:9090/file/1a2020635b2449618c0dc6d7d5e65b5e.png','34217e488d26b5c209a498e7bd8e3655',0,1),(91,'截屏2022-12-11 下午11.53.58.png','png',49,'http://localhost:9090/file/93b54f084ab1485a8acff3200d6b9fe7.png','1d7c978a0ab76ab446091dd563233022',0,1),(92,'截屏2023-08-20 上午11.05.30.png','png',39,'http://localhost:9090/file/a561823791374c6e9b403bfc3f3611db.png','33815763be63bc95cb01f430dd0eeefc',0,1),(93,'截屏2022-12-09 上午9.36.55.png','png',183,'http://localhost:9090/file/080f009b31cb4a3fa5a6a9ab56d2fe1d.png','5818f3264d53eca6b37c838b167f7b79',0,1),(94,'R-C.jpg','jpg',154,'http://localhost:9090/file/67f86caf6da04db1a4fc43a2ce05b82d.jpg','57384e4c2dd256a755578f00845e60af',0,1),(95,'01b2945b0663dda801218cf4617993.jpg@3000w_1l_0o_100sh.jpg','jpg',1992,'http://localhost:9090/file/778dcce1cd5946109af4a527e48c9a18.jpg','4f23b0b3af6b2fbbd37c00d95d2cf642',0,1),(96,'R-C.jpg','jpg',154,'http://localhost:9090/file/67f86caf6da04db1a4fc43a2ce05b82d.jpg','57384e4c2dd256a755578f00845e60af',0,1),(97,'01b2945b0663dda801218cf4617993.jpg@3000w_1l_0o_100sh.jpg','jpg',1992,'http://localhost:9090/file/778dcce1cd5946109af4a527e48c9a18.jpg','4f23b0b3af6b2fbbd37c00d95d2cf642',0,1),(98,'R-C (1).jpg','jpg',1021,'http://localhost:9090/file/273c339b826b4c5fbc01dc996186cbba.jpg','66d7b796377883a92aad65b283ef1f84',0,1),(99,'OIP-C.jpg','jpg',18,'http://localhost:9090/file/9d073375ed8749c5ada64a93c4e2f6a0.jpg','70c558c73756eeb545c42ea13f57001b',0,1),(100,'01706d5b61798ba801206a35a9070c.jpg@1280w_1l_2o_100sh.jpg','jpg',201,'http://localhost:9090/file/944f1dc367404d2480c5706f102595f1.jpg','06f3bd2b96fe61f895424a3b0a74930b',0,1),(101,'780.jpg','jpg',63,'http://localhost:9090/file/9d40a2c55b1f4c3f845b702a125efdda.jpg','098718aa3f4e5a84433dce0bda49af1c',0,1),(102,'44OIP-C.jpg','jpg',31,'http://localhost:9090/file/63119c526e6e4654aa7b24ac89f4b09f.jpg','806fe5048148185a6a7621e862c4e6d3',0,1),(103,'0164da5a348aaca80121db809efeee.jpg@1280w_1l_2o_100sh.jpg','jpg',511,'http://localhost:9090/file/519b77d758664abd8898bef7a957efbb.jpg','b1d3e886d58d8946f5f93f10e7b6e66a',0,1),(104,'01b7b35a44e3c5a801219741fe8ca2.jpg@2o.jpg','jpg',464,'http://localhost:9090/file/3347e687a75a4ba5903cbbae528255e2.jpg','4b4faa2cb746e61916d26bb7a416299a',0,1),(105,'R-C.png','png',354,'http://localhost:9090/file/172e87eda6ab499da8b715053653f6c7.png','3597cada9d2749f5fed24abdd5fa2b3f',0,1),(106,'44OIP-C.jpg','jpg',31,'http://localhost:9090/file/63119c526e6e4654aa7b24ac89f4b09f.jpg','806fe5048148185a6a7621e862c4e6d3',0,1),(107,'77.jpg','jpg',65,'http://localhost:9090/file/340f103c76914a32933225f923f82af6.jpg','e9771cf8677839b04c697e45a9dae1c1',0,1),(108,'7777.jpg','jpg',342,'http://localhost:9090/file/60076d28ab4d45e3afc56bc95524e1bd.jpg','988232b1c381dd7dfd702589288f38ea',0,1),(109,'逗狗宠物.png','png',76,'http://localhost:9090/file/4dee79f00ec64dee89f55d8610653095.png','02e20353ea6982b9ec08c4cd759108d6',0,1),(110,'宠物笑脸.png','png',6,'http://localhost:9090/file/e02ed05c3ea04483976652a72a766244.png','3bfdcb107facfce927eb0a4f8b74e3e9',0,1),(111,'20230415081411_f2e46.thumb.400_0.jpg','jpg',39,'http://localhost:9090/file/2967faa7cbbc43c3a8299e99df309243.jpg','cbaadd4821a9c5b7de6fc45dd42a52bb',0,1),(112,'QQ20260626-105045.png','png',200,'http://localhost:9091/file/9428d331a1cb452db7393448f3ab5d6c.png','45520831bba27495f6badc9913cc814c',0,1),(113,'QQ20260626-105045.png','png',200,'http://localhost:9091/file/9428d331a1cb452db7393448f3ab5d6c.png','45520831bba27495f6badc9913cc814c',0,1),(114,'cat01_cat.jpg','jpg',8192,'http://localhost:9091/file/cat01_cat.jpg','demo1',0,1),(115,'cat02_cat.jpg','jpg',8192,'http://localhost:9091/file/cat02_cat.jpg','demo2',0,1),(116,'cat03_cat.jpg','jpg',8192,'http://localhost:9091/file/cat03_cat.jpg','demo3',0,1),(117,'cat04_cat.jpg','jpg',8192,'http://localhost:9091/file/cat04_cat.jpg','demo4',0,1),(118,'cat05_cat.jpg','jpg',8192,'http://localhost:9091/file/cat05_cat.jpg','demo5',0,1),(119,'cat06_cat.jpg','jpg',8192,'http://localhost:9091/file/cat06_cat.jpg','demo6',0,1),(120,'cat07_cat.jpg','jpg',8192,'http://localhost:9091/file/cat07_cat.jpg','demo7',0,1),(121,'cat08_cat.jpg','jpg',8192,'http://localhost:9091/file/cat08_cat.jpg','demo8',0,1),(122,'cat09_cat.jpg','jpg',8192,'http://localhost:9091/file/cat09_cat.jpg','demo9',0,1),(123,'cat10_cat.jpg','jpg',8192,'http://localhost:9091/file/cat10_cat.jpg','demo10',0,1),(124,'cat11_kitten.jpg','jpg',8192,'http://localhost:9091/file/cat11_kitten.jpg','demo11',0,1),(125,'cat12_siamese.jpg','jpg',8192,'http://localhost:9091/file/cat12_siamese.jpg','demo12',0,1),(126,'retouch_2026062622280989.png','png',1503,'http://localhost:9091/file/6e47f58f9262481b8ba230af3ee5bb44.png','b781c94bbed30cfc5675eb9ee17d35ae',0,1),(127,'retouch_2026062622280989.png','png',1503,'http://localhost:9091/file/6e47f58f9262481b8ba230af3ee5bb44.png','b781c94bbed30cfc5675eb9ee17d35ae',0,1),(128,'retouch_2026062622280989.png','png',1503,'http://localhost:9091/file/6e47f58f9262481b8ba230af3ee5bb44.png','b781c94bbed30cfc5675eb9ee17d35ae',0,1),(129,'retouch_2026062622280989.png','png',1503,'http://localhost:9091/file/6e47f58f9262481b8ba230af3ee5bb44.png','b781c94bbed30cfc5675eb9ee17d35ae',0,1),(130,'retouch_2026062622280989.png','png',1503,'http://localhost:9091/file/6e47f58f9262481b8ba230af3ee5bb44.png','b781c94bbed30cfc5675eb9ee17d35ae',0,1),(131,'retouch_2026062622280989.png','png',1503,'http://localhost:9091/file/6e47f58f9262481b8ba230af3ee5bb44.png','b781c94bbed30cfc5675eb9ee17d35ae',0,1),(132,'retouch_2026062620512087.png','png',2790,'http://localhost:9091/file/d0234c6f317d4f0cab046b6719dcf014.png','b1e05198c4faa004f147b50ab8c4c857',0,1),(133,'retouch_2026062620512087.png','png',2790,'http://localhost:9091/file/d0234c6f317d4f0cab046b6719dcf014.png','b1e05198c4faa004f147b50ab8c4c857',0,1),(134,'retouch_2026062620512087.png','png',2790,'http://localhost:9091/file/d0234c6f317d4f0cab046b6719dcf014.png','b1e05198c4faa004f147b50ab8c4c857',0,1),(135,'retouch_2026062622280989.png','png',1503,'http://localhost:9091/file/6e47f58f9262481b8ba230af3ee5bb44.png','b781c94bbed30cfc5675eb9ee17d35ae',0,1),(136,'retouch_2026062620512087.png','png',2790,'http://localhost:9091/file/d0234c6f317d4f0cab046b6719dcf014.png','b1e05198c4faa004f147b50ab8c4c857',0,1),(137,'retouch_2026062622280989.png','png',1503,'http://localhost:9091/file/6e47f58f9262481b8ba230af3ee5bb44.png','b781c94bbed30cfc5675eb9ee17d35ae',0,1),(138,'QQ20260626-105205.png','png',1592,'http://localhost:9091/file/d9976f25d5b84380b36fec775a3aed0a.png','ebae9e4a0d3202ca3ed0111e2ab0e0c6',0,1),(139,'QQ20260626-105045.png','png',200,'http://localhost:9091/file/9428d331a1cb452db7393448f3ab5d6c.png','45520831bba27495f6badc9913cc814c',0,1),(140,'QQ20260626-105205.png','png',1592,'http://localhost:9091/file/d9976f25d5b84380b36fec775a3aed0a.png','ebae9e4a0d3202ca3ed0111e2ab0e0c6',0,1),(141,'QQ20260628-143819.png','png',864,'http://localhost:9091/file/2be89cc0fc9442ff9000000760236fdb.png','2e901a52e53ba59e8a373a1975d6e7c5',0,1),(142,'QQ20260628-143819.png','png',864,'http://localhost:9091/file/2be89cc0fc9442ff9000000760236fdb.png','2e901a52e53ba59e8a373a1975d6e7c5',0,1),(143,'QQ20260628-143819.png','png',864,'http://localhost:9091/file/2be89cc0fc9442ff9000000760236fdb.png','2e901a52e53ba59e8a373a1975d6e7c5',0,1),(144,'QQ20260628-143819.png','png',864,'http://localhost:9091/file/2be89cc0fc9442ff9000000760236fdb.png','2e901a52e53ba59e8a373a1975d6e7c5',0,1),(145,'QQ20260628-143819.png','png',864,'http://localhost:9091/file/2be89cc0fc9442ff9000000760236fdb.png','2e901a52e53ba59e8a373a1975d6e7c5',0,1),(146,'QQ20260628-143819.png','png',864,'http://localhost:9091/file/2be89cc0fc9442ff9000000760236fdb.png','2e901a52e53ba59e8a373a1975d6e7c5',0,1),(147,'QQ20260628-143819.png','png',864,'http://localhost:9091/file/2be89cc0fc9442ff9000000760236fdb.png','2e901a52e53ba59e8a373a1975d6e7c5',0,1),(148,'cat.png','png',1583,'http://localhost:9091/file/582c164e5d67441d8b428c8aac182bd0.png','327fc6bce9ba711decec8a3e91809573',0,1);
/*!40000 ALTER TABLE `sys_file` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_menu`
--

DROP TABLE IF EXISTS `sys_menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_menu` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'id',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '名称',
  `path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '路径',
  `icon` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '图标',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '描述',
  `pid` int DEFAULT NULL COMMENT '父级id',
  `page_path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '页面路径',
  `sort_num` int DEFAULT NULL COMMENT '排序',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_menu`
--

LOCK TABLES `sys_menu` WRITE;
/*!40000 ALTER TABLE `sys_menu` DISABLE KEYS */;
INSERT INTO `sys_menu` VALUES (4,'系统管理',NULL,'el-icon-s-grid',NULL,NULL,NULL,300),(5,'用户管理','/user','el-icon-user',NULL,4,'User',301),(7,'菜单管理','/menu','el-icon-menu',NULL,4,'Menu',303),(8,'文件管理','/file','el-icon-document',NULL,4,'File',304),(10,'主页','/home','el-icon-house',NULL,NULL,'Home',0),(11,'流浪动物管理','/animal','el-icon-menu',NULL,NULL,'Animal',999),(12,'待绝育动物管理','/sterilization','el-icon-menu',NULL,NULL,'Sterilization',999),(13,'申请领养管理','/applcation','el-icon-menu',NULL,NULL,'Applcation',999),(14,'评论管理','/comment','el-icon-menu',NULL,NULL,'Comment',999),(15,'流浪动物救助','/salvation','el-icon-menu',NULL,NULL,'Salvation',999),(16,'喂养点管理','/feed','el-icon-menu',NULL,NULL,'Feed',999),(18,'动物走失管理','/lost','el-icon-menu',NULL,NULL,'Lost',999),(19,'救助站管理','/rescue','el-icon-menu',NULL,NULL,'Rescue',999),(20,'帖子管理','/article','el-icon-menu',NULL,NULL,'Article',999),(21,'捐赠管理','/donate','el-icon-menu',NULL,NULL,'Donate',999),(22,'公告管理','/notice','el-icon-menu',NULL,NULL,'Notice',999),(23,'科普文章管理','/articleKp','el-icon-menu',NULL,NULL,'ArticleKp',999),(24,'活动管理','/activity','el-icon-menu',NULL,NULL,'Activity',999);
/*!40000 ALTER TABLE `sys_menu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_role`
--

DROP TABLE IF EXISTS `sys_role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_role` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'id',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '名称',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '描述',
  `flag` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '唯一标识',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_role`
--

LOCK TABLES `sys_role` WRITE;
/*!40000 ALTER TABLE `sys_role` DISABLE KEYS */;
INSERT INTO `sys_role` VALUES (1,'管理员','管理员','ROLE_ADMIN'),(2,'普通用户','普通用户','ROLE_USER');
/*!40000 ALTER TABLE `sys_role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_role_menu`
--

DROP TABLE IF EXISTS `sys_role_menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_role_menu` (
  `role_id` int NOT NULL COMMENT '角色id',
  `menu_id` int NOT NULL COMMENT '菜单id',
  PRIMARY KEY (`role_id`,`menu_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='角色菜单关系表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_role_menu`
--

LOCK TABLES `sys_role_menu` WRITE;
/*!40000 ALTER TABLE `sys_role_menu` DISABLE KEYS */;
INSERT INTO `sys_role_menu` VALUES (1,4),(1,5),(1,6),(1,7),(1,8),(1,10),(1,11),(1,12),(1,13),(1,14),(1,15),(1,16),(1,18),(1,19),(1,20),(1,21),(1,22),(1,23),(1,24),(2,4),(2,8),(2,10);
/*!40000 ALTER TABLE `sys_role_menu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_store`
--

DROP TABLE IF EXISTS `sys_store`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_store` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '商户ID',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '商户名称',
  `type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '类型：宠物医院/宠物店/商超/临时安置点',
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '联系电话',
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '地址',
  `latitude` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '纬度',
  `longitude` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '经度',
  `logo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '店铺LOGO',
  `cover` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '封面图',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '简介',
  `services` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '服务内容',
  `business_hours` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT '9:00-18:00' COMMENT '营业时间',
  `status` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT 'pending' COMMENT '状态：pending/approved/rejected',
  `badge_level` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT 'bronze' COMMENT '公益标识：gold/silver/bronze',
  `user_id` int DEFAULT NULL COMMENT '关联用户ID',
  `view_count` int DEFAULT '0' COMMENT '浏览量',
  `create_time` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_store`
--

LOCK TABLES `sys_store` WRITE;
/*!40000 ALTER TABLE `sys_store` DISABLE KEYS */;
INSERT INTO `sys_store` VALUES (1,'乐乐宠物医院','宠物医院','138-0000-1234','幸福路88号','30.5728','104.0668',NULL,NULL,'专注宠物医疗15年，为流浪猫提供免费绝育手术名额（每月5只），常规检查治疗7折优惠。','流浪猫绝育、常规诊疗、疫苗接种、住院护理、临时安置','9:00-20:00','approved','gold',6,340,'2024-06-01'),(2,'喵星球宠物生活馆','宠物店','139-0000-5678','中山路120号','30.5828','104.0768',NULL,NULL,'本店长期捐赠猫粮猫砂，提供免费临时寄养（最多3天），协助流浪猫找领养。','猫粮捐赠、临时寄养、领养中介、猫咪美容','10:00-21:00','approved','silver',7,234,'2024-06-05'),(3,'万家超市（南湖店）','商超','137-0000-9012','南湖路56号','30.5628','104.0568',NULL,NULL,'在店门口设置流浪猫固定投喂点，提供免费猫粮，配合TNR计划。','投喂点维护、猫粮供应','7:00-22:00','approved','bronze',NULL,157,'2024-06-08'),(4,'安心宠物诊所','宠物医院','136-0000-3456','建设路201号','30.5928','104.0868',NULL,NULL,'流浪猫救治绿色通道，基础检查免费，疫苗5折，手术8折。','急诊救治、疫苗接种、外科手术、健康检查','8:00-21:00','approved','gold',NULL,191,'2024-06-10');
/*!40000 ALTER TABLE `sys_store` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_user`
--

DROP TABLE IF EXISTS `sys_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_user` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'id',
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户名',
  `password` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '密码',
  `nickname` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '昵称',
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '邮箱',
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '电话',
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '地址',
  `create_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `avatar_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '头像',
  `role` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '角色',
  `sex` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '性别',
  `birth` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '出生年月',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_user`
--

LOCK TABLES `sys_user` WRITE;
/*!40000 ALTER TABLE `sys_user` DISABLE KEYS */;
INSERT INTO `sys_user` VALUES (1,'admin','21232f297a57a5a743894a0e4a801fc3','管理员','admin@qq.com','13988997788','安徽合肥','2022-01-22 13:10:27','http://localhost:9091/file/d9976f25d5b84380b36fec775a3aed0a.png','ROLE_ADMIN','男','1995-06-06'),(2,'zhang','202cb962ac59075b964b07152d234b70','张张','zhang@qq.com','13677889900','南京','2022-02-26 14:10:14','http://localhost:9090/file/2967faa7cbbc43c3a8299e99df309243.jpg','ROLE_USER','女','1995-06-06'),(3,'wang','202cb962ac59075b964b07152d234b70','我是王五','wang@qq.com','13877668855','上海','2022-02-26 14:10:18','http://localhost:9090/file/6e8f37f7009e4d18a72e1970d2762faf.jpg','ROLE_USER','男','1995-06-06'),(4,'myjjj','698d51a19d8a121ce581499d7b701668','myjjj',NULL,NULL,NULL,'2023-12-12 15:52:01',NULL,'ROLE_ADMIN',NULL,NULL),(6,'merchant1','202cb962ac59075b964b07152d234b70','张医生','zhang@vet.com','13800001111','幸福路88号','2024-05-31 16:00:00','','ROLE_USER','男','1985-03-15'),(7,'merchant2','202cb962ac59075b964b07152d234b70','喵星球店长','meow@pet.com','13800002222','中山路120号','2024-06-04 16:00:00','','ROLE_USER','女','1990-07-20'),(8,'5555','5b1b68a9abf4d2cd155c81a9225fd158','5555','22222','11111111111111','111111111111','2026-06-26 14:45:50','http://localhost:9091/file/6e47f58f9262481b8ba230af3ee5bb44.png','ROLE_USER','男','2026-06-03');
/*!40000 ALTER TABLE `sys_user` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-06-30  0:01:32
