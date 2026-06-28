-- ==========================================
-- 喵星救援 · 流浪猫综合治理平台 - 新增表
-- 基于原 stray_animal 数据库扩展
-- ==========================================

-- 1. 爱心商户表
DROP TABLE IF EXISTS `sys_store`;
CREATE TABLE `sys_store` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '商户ID',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '商户名称',
  `type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '类型：宠物医院/宠物店/商超/临时安置点',
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '联系电话',
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '地址',
  `latitude` varchar(20) DEFAULT NULL COMMENT '纬度',
  `longitude` varchar(20) DEFAULT NULL COMMENT '经度',
  `logo` varchar(255) DEFAULT NULL COMMENT '店铺LOGO',
  `cover` varchar(255) DEFAULT NULL COMMENT '封面图',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '简介',
  `services` varchar(500) DEFAULT NULL COMMENT '服务内容',
  `business_hours` varchar(100) DEFAULT '9:00-18:00' COMMENT '营业时间',
  `status` varchar(20) DEFAULT 'pending' COMMENT '状态：pending/approved/rejected',
  `badge_level` varchar(20) DEFAULT 'bronze' COMMENT '公益标识：gold/silver/bronze',
  `user_id` int DEFAULT NULL COMMENT '关联用户ID',
  `view_count` int DEFAULT 0 COMMENT '浏览量',
  `create_time` varchar(50) DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 商户示例数据
INSERT INTO `sys_store` VALUES
(1, '乐乐宠物医院', '宠物医院', '138-0000-1234', '幸福路88号', '30.5728', '104.0668', NULL, NULL,
 '专注宠物医疗15年，为流浪猫提供免费绝育手术名额（每月5只），常规检查治疗7折优惠。',
 '流浪猫绝育、常规诊疗、疫苗接种、住院护理、临时安置', '9:00-20:00', 'approved', 'gold', NULL, 328, '2024-06-01'),
(2, '喵星球宠物生活馆', '宠物店', '139-0000-5678', '中山路120号', '30.5828', '104.0768', NULL, NULL,
 '本店长期捐赠猫粮猫砂，提供免费临时寄养（最多3天），协助流浪猫找领养。',
 '猫粮捐赠、临时寄养、领养中介、猫咪美容', '10:00-21:00', 'approved', 'silver', NULL, 215, '2024-06-05'),
(3, '万家超市（南湖店）', '商超', '137-0000-9012', '南湖路56号', '30.5628', '104.0568', NULL, NULL,
 '在店门口设置流浪猫固定投喂点，提供免费猫粮，配合TNR计划。',
 '投喂点维护、猫粮供应', '7:00-22:00', 'approved', 'bronze', NULL, 156, '2024-06-08'),
(4, '安心宠物诊所', '宠物医院', '136-0000-3456', '建设路201号', '30.5928', '104.0868', NULL, NULL,
 '流浪猫救治绿色通道，基础检查免费，疫苗5折，手术8折。',
 '急诊救治、疫苗接种、外科手术、健康检查', '8:00-21:00', 'approved', 'gold', NULL, 187, '2024-06-10');

-- 2. 投喂点表
DROP TABLE IF EXISTS `feeding_point`;
CREATE TABLE `feeding_point` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '投喂点名称',
  `location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '详细位置',
  `latitude` varchar(20) DEFAULT NULL COMMENT '纬度',
  `longitude` varchar(20) DEFAULT NULL COMMENT '经度',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '描述',
  `manager` varchar(50) DEFAULT NULL COMMENT '负责人',
  `feeding_time` varchar(100) DEFAULT NULL COMMENT '建议投喂时间',
  `status` varchar(20) DEFAULT 'active' COMMENT 'active/inactive',
  `cat_count` int DEFAULT 0 COMMENT '常驻猫咪数量',
  `create_time` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `feeding_point` VALUES
(1, '南湖公园东门投喂点', '南湖公园东门左侧花坛旁', '30.5728', '104.0728', '有遮蔽棚，每日有志愿者巡查', '李阿姨', '每日 7:00 / 17:00', 'active', 8, '2024-05-01'),
(2, '幸福小区中心花园', '幸福小区3号楼后花园凉亭', '30.5628', '104.0628', '社区居委会认证点位', '王女士', '每日 6:30 / 18:30', 'active', 5, '2024-05-10'),
(3, '中山路万家超市门口', '中山路120号万家超市左侧', '30.5828', '104.0768', '爱心商户设置，有固定猫粮供应', '超市员工', '每日 8:00 / 19:00', 'active', 3, '2024-06-01'),
(4, '建设路街角公园', '建设路与和平路交叉口', '30.5928', '104.0668', '简易投喂点，需志愿者续粮', '张先生', '每日 7:30 / 17:30', 'active', 4, '2024-06-12');

-- 3. AI识别历史表
DROP TABLE IF EXISTS `ai_recognition_history`;
CREATE TABLE `ai_recognition_history` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL COMMENT '用户ID',
  `image_url` varchar(255) DEFAULT NULL COMMENT '上传图片',
  `breed` varchar(100) DEFAULT NULL COMMENT '识别品种',
  `confidence` int DEFAULT NULL COMMENT '置信度',
  `result_json` text COMMENT '完整识别结果JSON',
  `location` varchar(255) DEFAULT NULL COMMENT '发现地点',
  `create_time` varchar(50) DEFAULT NULL,
  `is_deleted` tinyint DEFAULT 0 COMMENT '逻辑删除',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 4. 资金收支公示表
DROP TABLE IF EXISTS `fund_ledger`;
CREATE TABLE `fund_ledger` (
  `id` int NOT NULL AUTO_INCREMENT,
  `date` varchar(50) DEFAULT NULL COMMENT '日期',
  `item` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '项目名称',
  `type` varchar(20) DEFAULT NULL COMMENT '类型：income/expense',
  `amount` decimal(10,2) DEFAULT NULL COMMENT '金额',
  `donor` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '来源/去向',
  `note` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '备注',
  `create_time` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `fund_ledger` VALUES
(1, '2024-06-15', '爱心人士捐款', 'income', 500.00, '匿名用户', '用于流浪猫绝育', '2024-06-15 10:00:00'),
(2, '2024-06-14', '猫咪绝育手术费', 'expense', 800.00, '乐乐宠物医院', '3只猫咪绝育手术', '2024-06-14 15:30:00'),
(3, '2024-06-12', '猫粮采购', 'expense', 320.00, '喵星球宠物店', '皇家猫粮10kg', '2024-06-12 09:00:00'),
(4, '2024-06-10', '商户月捐', 'income', 200.00, '万家超市', '6月份月捐', '2024-06-10 14:00:00'),
(5, '2024-06-08', '疫苗费用', 'expense', 450.00, '安心宠物诊所', '5只猫咪三联疫苗', '2024-06-08 11:00:00');

-- 5. 物资捐赠公示表
DROP TABLE IF EXISTS `goods_donation`;
CREATE TABLE `goods_donation` (
  `id` int NOT NULL AUTO_INCREMENT,
  `date` varchar(50) DEFAULT NULL,
  `donor` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '捐赠人',
  `item` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '物品名称',
  `quantity` varchar(100) DEFAULT NULL COMMENT '数量',
  `recipient` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '接收方',
  `status` varchar(50) DEFAULT '待发放' COMMENT '状态',
  `create_time` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `goods_donation` VALUES
(1, '2024-06-15', '李女士', '皇家猫粮（2kg装）', '5袋', '南湖投喂点', '已发放', '2024-06-15'),
(2, '2024-06-13', '喵星球宠物生活馆', '猫砂（10L装）', '10袋', '救助站', '已发放', '2024-06-13'),
(3, '2024-06-10', '张先生', '猫罐头', '24罐', '幸福小区投喂点', '已发放', '2024-06-10'),
(4, '2024-06-08', '万家超市', '猫粮（500g试用装）', '30袋', '各投喂点', '发放中', '2024-06-08');
