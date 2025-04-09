/*
 Navicat Premium Data Transfer

 Source Server         : localhost_3306
 Source Server Type    : MySQL
 Source Server Version : 80041
 Source Host           : localhost:3306
 Source Schema         : sky_take_out

 Target Server Type    : MySQL
 Target Server Version : 80041
 File Encoding         : 65001

 Date: 09/04/2025 09:45:33
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for address_book
-- ----------------------------
DROP TABLE IF EXISTS `address_book`;
CREATE TABLE `address_book`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id` bigint NOT NULL COMMENT '用户id',
  `consignee` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '收货人',
  `sex` varchar(2) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '性别',
  `phone` varchar(11) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '手机号',
  `province_code` varchar(12) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '省级区划编号',
  `province_name` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '省级名称',
  `city_code` varchar(12) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '市级区划编号',
  `city_name` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '市级名称',
  `district_code` varchar(12) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '区级区划编号',
  `district_name` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '区级名称',
  `detail` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '详细地址',
  `label` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '标签',
  `is_default` tinyint(1) NOT NULL DEFAULT 0 COMMENT '默认 0 否 1是',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '地址簿' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of address_book
-- ----------------------------
INSERT INTO `address_book` VALUES (2, 4, 'super', '0', '18840747015', '31', '上海市', '3101', '市辖区', '310117', '松江区', '外滩18号', '1', 0);
INSERT INTO `address_book` VALUES (3, 4, '1', '0', '18845557015', '31', '上海市', '3101', '市辖区', '310117', '松江区', '南京南路101号', '3', 1);

-- ----------------------------
-- Table structure for category
-- ----------------------------
DROP TABLE IF EXISTS `category`;
CREATE TABLE `category`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `type` int NULL DEFAULT NULL COMMENT '类型   1 菜品分类 2 套餐分类',
  `name` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '分类名称',
  `sort` int NOT NULL DEFAULT 0 COMMENT '顺序',
  `status` int NULL DEFAULT NULL COMMENT '分类状态 0:禁用，1:启用',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `create_user` bigint NULL DEFAULT NULL COMMENT '创建人',
  `update_user` bigint NULL DEFAULT NULL COMMENT '修改人',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `idx_category_name`(`name`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 23 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '菜品及套餐分类' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of category
-- ----------------------------
INSERT INTO `category` VALUES (11, 1, '酒水饮料', 10, 1, '2022-06-09 22:09:18', '2022-06-09 22:09:18', 1, 1);
INSERT INTO `category` VALUES (12, 1, '传统主食', 9, 1, '2022-06-09 22:09:32', '2022-06-09 22:18:53', 1, 1);
INSERT INTO `category` VALUES (13, 2, '人气套餐', 12, 1, '2022-06-09 22:11:38', '2022-06-10 11:04:40', 1, 1);
INSERT INTO `category` VALUES (15, 2, '商务套餐', 13, 1, '2022-06-09 22:14:10', '2022-06-10 11:04:48', 1, 1);
INSERT INTO `category` VALUES (16, 1, '蜀味烤鱼', 1, 1, '2022-06-09 22:15:37', '2025-04-08 23:35:17', 1, 1);
INSERT INTO `category` VALUES (17, 1, '蜀味牛蛙', 5, 1, '2022-06-09 22:16:14', '2022-08-31 14:39:44', 1, 1);
INSERT INTO `category` VALUES (18, 1, '特色蒸菜', 6, 1, '2022-06-09 22:17:42', '2022-06-09 22:17:42', 1, 1);
INSERT INTO `category` VALUES (19, 1, '新鲜时蔬', 7, 1, '2022-06-09 22:18:12', '2022-06-09 22:18:28', 1, 1);
INSERT INTO `category` VALUES (20, 1, '水煮鱼', 8, 1, '2022-06-09 22:22:29', '2022-06-09 22:23:45', 1, 1);
INSERT INTO `category` VALUES (21, 1, '汤类', 11, 1, '2022-06-10 10:51:47', '2022-06-10 10:51:47', 1, 1);

-- ----------------------------
-- Table structure for dish
-- ----------------------------
DROP TABLE IF EXISTS `dish`;
CREATE TABLE `dish`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '菜品名称',
  `category_id` bigint NOT NULL COMMENT '菜品分类id',
  `price` decimal(10, 2) NULL DEFAULT NULL COMMENT '菜品价格',
  `image` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '图片',
  `description` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '描述信息',
  `status` int NULL DEFAULT 1 COMMENT '0 停售 1 起售',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `create_user` bigint NULL DEFAULT NULL COMMENT '创建人',
  `update_user` bigint NULL DEFAULT NULL COMMENT '修改人',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `idx_dish_name`(`name`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 71 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '菜品' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of dish
-- ----------------------------
INSERT INTO `dish` VALUES (46, '王老吉', 11, 6.00, 'http://localhost:8080/images//7a83389c-bb8d-4e2a-8cf0-fb1025b2e14b.png', '', 1, '2022-06-09 22:40:47', '2025-04-08 16:21:30', 1, 1);
INSERT INTO `dish` VALUES (47, '北冰洋', 11, 4.00, 'http://localhost:8080/images//dbe7aa67-dffe-4e15-92c2-2270647ec48d.png', '还是小时候的味道', 1, '2022-06-10 09:18:49', '2025-04-08 16:21:21', 1, 1);
INSERT INTO `dish` VALUES (48, '雪花啤酒', 11, 4.00, 'http://localhost:8080/images//218a4c1d-0830-44ab-97bc-863a071964c1.png', '', 1, '2022-06-10 09:22:54', '2025-04-08 16:21:11', 1, 1);
INSERT INTO `dish` VALUES (50, '馒头', 12, 1.00, 'http://localhost:8080/images//d9d56f43-be0b-4dbe-91ac-50bd8c726ad5.png', '优质面粉', 1, '2022-06-10 09:34:28', '2025-04-08 16:25:41', 1, 1);
INSERT INTO `dish` VALUES (51, '老坛酸菜鱼', 20, 56.00, 'http://localhost:8080/images//4e94af09-39dd-423c-9dbe-8b99c94e8bf3.png', '原料：汤，草鱼，酸菜', 1, '2022-06-10 09:40:51', '2025-04-08 16:20:50', 1, 1);
INSERT INTO `dish` VALUES (53, '蜀味水煮草鱼', 20, 38.00, 'http://localhost:8080/images//70665562-c6b9-4353-b11a-f28c3eaf8aa3.png', '原料：草鱼，汤', 1, '2022-06-10 09:48:37', '2025-04-08 16:20:35', 1, 1);
INSERT INTO `dish` VALUES (55, '蒜蓉娃娃菜', 19, 18.00, 'http://localhost:8080/images//f1f7c94c-dc3e-4bfc-b038-37487ccba91e.png', '原料：蒜，娃娃菜', 1, '2022-06-10 09:53:37', '2025-04-08 16:20:26', 1, 1);
INSERT INTO `dish` VALUES (58, '清蒸鲈鱼', 18, 98.00, 'http://localhost:8080/images//17c1b03c-aec2-4525-ab8f-13395b0aed44.png', '原料：鲈鱼', 1, '2022-06-10 10:12:28', '2025-04-08 16:20:16', 1, 1);
INSERT INTO `dish` VALUES (59, '东坡肘子', 18, 138.00, 'http://localhost:8080/images//dac289fb-e299-45f7-a7db-25a207e8339e.png', '原料：猪肘棒', 1, '2022-06-10 10:24:03', '2025-04-08 16:20:05', 1, 1);
INSERT INTO `dish` VALUES (60, '梅菜扣肉', 18, 58.00, 'http://localhost:8080/images//a861c9f5-fc0a-4f8d-99c0-a7d5d76ed4e8.png', '原料：猪肉，梅菜', 1, '2022-06-10 10:26:03', '2025-04-08 16:19:57', 1, 1);
INSERT INTO `dish` VALUES (62, '金汤酸菜牛蛙', 17, 88.00, 'http://localhost:8080/images//cd0c5ac2-7a2c-43a1-880f-814e45ef18b2.png', '原料：鲜活牛蛙，酸菜', 1, '2022-06-10 10:33:05', '2025-04-08 16:19:47', 1, 1);
INSERT INTO `dish` VALUES (66, '江团鱼2斤', 16, 10.00, 'http://localhost:8080/images//f9e2e082-5172-4c31-a9ba-e5e4670a45e8.png', '配料：江团鱼，黄豆芽，莲藕', 1, '2022-06-10 10:42:42', '2025-04-09 09:14:50', 1, 1);
INSERT INTO `dish` VALUES (71, '快餐', 17, 20.00, 'http://localhost:8080/images//fd30c993-34b4-4fb1-a515-9e1d6e366aa6.png', '', 1, NULL, '2025-04-09 09:15:01', NULL, 1);

-- ----------------------------
-- Table structure for dish_flavor
-- ----------------------------
DROP TABLE IF EXISTS `dish_flavor`;
CREATE TABLE `dish_flavor`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `dish_id` bigint NOT NULL COMMENT '菜品',
  `name` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '口味名称',
  `value` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '口味数据list',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 107 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '菜品口味关系表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of dish_flavor
-- ----------------------------
INSERT INTO `dish_flavor` VALUES (40, 10, '甜味', '[\"无糖\",\"少糖\",\"半糖\",\"多糖\",\"全糖\"]');
INSERT INTO `dish_flavor` VALUES (41, 7, '忌口', '[\"不要葱\",\"不要蒜\",\"不要香菜\",\"不要辣\"]');
INSERT INTO `dish_flavor` VALUES (42, 7, '温度', '[\"热饮\",\"常温\",\"去冰\",\"少冰\",\"多冰\"]');
INSERT INTO `dish_flavor` VALUES (45, 6, '忌口', '[\"不要葱\",\"不要蒜\",\"不要香菜\",\"不要辣\"]');
INSERT INTO `dish_flavor` VALUES (46, 6, '辣度', '[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]');
INSERT INTO `dish_flavor` VALUES (47, 5, '辣度', '[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]');
INSERT INTO `dish_flavor` VALUES (48, 5, '甜味', '[\"无糖\",\"少糖\",\"半糖\",\"多糖\",\"全糖\"]');
INSERT INTO `dish_flavor` VALUES (49, 2, '甜味', '[\"无糖\",\"少糖\",\"半糖\",\"多糖\",\"全糖\"]');
INSERT INTO `dish_flavor` VALUES (50, 4, '甜味', '[\"无糖\",\"少糖\",\"半糖\",\"多糖\",\"全糖\"]');
INSERT INTO `dish_flavor` VALUES (51, 3, '甜味', '[\"无糖\",\"少糖\",\"半糖\",\"多糖\",\"全糖\"]');
INSERT INTO `dish_flavor` VALUES (52, 3, '忌口', '[\"不要葱\",\"不要蒜\",\"不要香菜\",\"不要辣\"]');
INSERT INTO `dish_flavor` VALUES (113, 66, '辣度', '[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]');
INSERT INTO `dish_flavor` VALUES (114, 60, '忌口', '[\"不要葱\",\"不要蒜\",\"不要香菜\",\"不要辣\"]');
INSERT INTO `dish_flavor` VALUES (115, 53, '忌口', '[\"不要葱\",\"不要蒜\",\"不要香菜\",\"不要辣\"]');
INSERT INTO `dish_flavor` VALUES (116, 53, '辣度', '[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]');
INSERT INTO `dish_flavor` VALUES (117, 51, '忌口', '[\"不要葱\",\"不要蒜\",\"不要香菜\",\"不要辣\"]');
INSERT INTO `dish_flavor` VALUES (118, 51, '辣度', '[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]');

-- ----------------------------
-- Table structure for employee
-- ----------------------------
DROP TABLE IF EXISTS `employee`;
CREATE TABLE `employee`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '姓名',
  `username` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '用户名',
  `password` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '密码',
  `phone` varchar(11) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '手机号',
  `sex` varchar(2) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '性别',
  `id_number` varchar(18) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '身份证号',
  `status` int NOT NULL DEFAULT 1 COMMENT '状态 0:禁用，1:启用',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `create_user` bigint NULL DEFAULT NULL COMMENT '创建人',
  `update_user` bigint NULL DEFAULT NULL COMMENT '修改人',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `idx_username`(`username`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 16 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '员工信息' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of employee
-- ----------------------------
INSERT INTO `employee` VALUES (1, 'super', 'admin', 'e10adc3949ba59abbe56e057f20f883e', '133333333', '男', '001', 1, '2022-02-15 15:51:20', '2022-02-17 09:16:20', 10, 1);
INSERT INTO `employee` VALUES (2, 'person', 'person', 'e10adc3949ba59abbe56e057f20f883e', '18225707013', '1', '002', 0, '2025-03-28 21:26:51', '2025-03-28 21:26:51', 10, 10);
INSERT INTO `employee` VALUES (5, 'badboy', 'badboy', 'e10adc3949ba59abbe56e057f20f883e', '13370647015', '1', '003', 1, '2025-03-28 21:31:24', '2025-03-28 21:31:24', 10, 10);
INSERT INTO `employee` VALUES (13, 'badgirl', 'badgirl', 'e10adc3949ba59abbe56e057f20f883e', '13823452345', '1', '004', 1, '2025-03-29 11:08:05', '2025-03-29 11:08:05', 10, 10);
INSERT INTO `employee` VALUES (14, 'people', 'people', 'e10adc3949ba59abbe56e057f20f883e', '13424562345', '1', '005', 1, '2025-03-29 11:08:46', '2025-03-29 11:08:46', 10, 10);
INSERT INTO `employee` VALUES (15, 'engineer', 'engineer', 'e10adc3949ba59abbe56e057f20f883e', '13423452345', '1', '006', 1, '2025-03-29 11:21:44', '2025-03-29 11:21:44', 1, 1);

-- ----------------------------
-- Table structure for file_storage
-- ----------------------------
DROP TABLE IF EXISTS `file_storage`;
CREATE TABLE `file_storage`  (
  `id` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '文件唯一标识（UUID）',
  `original_filename` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '原始文件名',
  `file_extension` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '文件后缀',
  `file_data` longblob NOT NULL COMMENT '文件二进制内容',
  `upload_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '上传时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of file_storage
-- ----------------------------

-- ----------------------------
-- Table structure for order_detail
-- ----------------------------
DROP TABLE IF EXISTS `order_detail`;
CREATE TABLE `order_detail`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '名字',
  `image` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '图片',
  `order_id` bigint NOT NULL COMMENT '订单id',
  `dish_id` bigint NULL DEFAULT NULL COMMENT '菜品id',
  `setmeal_id` bigint NULL DEFAULT NULL COMMENT '套餐id',
  `dish_flavor` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '口味',
  `number` int NOT NULL DEFAULT 1 COMMENT '数量',
  `amount` decimal(10, 2) NOT NULL COMMENT '金额',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 34 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '订单明细表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of order_detail
-- ----------------------------
INSERT INTO `order_detail` VALUES (5, '蒜蓉娃娃菜', 'https://sky-itcast.oss-cn-beijing.aliyuncs.com/4879ed66-3860-4b28-ba14-306ac025fdec.png', 4, 55, NULL, NULL, 1, 18.00);
INSERT INTO `order_detail` VALUES (6, '清蒸鲈鱼', 'https://sky-itcast.oss-cn-beijing.aliyuncs.com/c18b5c67-3b71-466c-a75a-e63c6449f21c.png', 4, 58, NULL, NULL, 1, 98.00);
INSERT INTO `order_detail` VALUES (7, '东坡肘子', 'https://sky-itcast.oss-cn-beijing.aliyuncs.com/a80a4b8c-c93e-4f43-ac8a-856b0d5cc451.png', 4, 59, NULL, NULL, 1, 138.00);
INSERT INTO `order_detail` VALUES (8, '东坡肘子', 'https://sky-itcast.oss-cn-beijing.aliyuncs.com/a80a4b8c-c93e-4f43-ac8a-856b0d5cc451.png', 5, 59, NULL, NULL, 1, 138.00);
INSERT INTO `order_detail` VALUES (9, '清蒸鲈鱼', 'https://sky-itcast.oss-cn-beijing.aliyuncs.com/c18b5c67-3b71-466c-a75a-e63c6449f21c.png', 5, 58, NULL, NULL, 1, 98.00);
INSERT INTO `order_detail` VALUES (10, '老坛酸菜鱼', 'https://sky-itcast.oss-cn-beijing.aliyuncs.com/4a9cefba-6a74-467e-9fde-6e687ea725d7.png', 6, 51, NULL, '不要葱,中辣', 1, 56.00);
INSERT INTO `order_detail` VALUES (11, '蒜蓉娃娃菜', 'https://sky-itcast.oss-cn-beijing.aliyuncs.com/4879ed66-3860-4b28-ba14-306ac025fdec.png', 7, 55, NULL, NULL, 1, 18.00);
INSERT INTO `order_detail` VALUES (12, '蜀味水煮草鱼', 'https://sky-itcast.oss-cn-beijing.aliyuncs.com/a6953d5a-4c18-4b30-9319-4926ee77261f.png', 7, 53, NULL, '不要葱,重辣', 1, 38.00);
INSERT INTO `order_detail` VALUES (13, '清蒸鲈鱼', 'https://sky-itcast.oss-cn-beijing.aliyuncs.com/c18b5c67-3b71-466c-a75a-e63c6449f21c.png', 8, 58, NULL, NULL, 1, 98.00);
INSERT INTO `order_detail` VALUES (14, '东坡肘子', 'https://sky-itcast.oss-cn-beijing.aliyuncs.com/a80a4b8c-c93e-4f43-ac8a-856b0d5cc451.png', 8, 59, NULL, NULL, 1, 138.00);
INSERT INTO `order_detail` VALUES (15, '东坡肘子', 'https://sky-itcast.oss-cn-beijing.aliyuncs.com/a80a4b8c-c93e-4f43-ac8a-856b0d5cc451.png', 9, 59, NULL, NULL, 1, 138.00);
INSERT INTO `order_detail` VALUES (16, '东坡肘子', 'https://sky-itcast.oss-cn-beijing.aliyuncs.com/a80a4b8c-c93e-4f43-ac8a-856b0d5cc451.png', 10, 59, NULL, NULL, 1, 138.00);
INSERT INTO `order_detail` VALUES (17, '清蒸鲈鱼', 'https://sky-itcast.oss-cn-beijing.aliyuncs.com/c18b5c67-3b71-466c-a75a-e63c6449f21c.png', 10, 58, NULL, NULL, 1, 98.00);
INSERT INTO `order_detail` VALUES (18, '东坡肘子', 'https://sky-itcast.oss-cn-beijing.aliyuncs.com/a80a4b8c-c93e-4f43-ac8a-856b0d5cc451.png', 11, 59, NULL, NULL, 1, 138.00);
INSERT INTO `order_detail` VALUES (19, '清蒸鲈鱼', 'https://sky-itcast.oss-cn-beijing.aliyuncs.com/c18b5c67-3b71-466c-a75a-e63c6449f21c.png', 11, 58, NULL, NULL, 1, 98.00);
INSERT INTO `order_detail` VALUES (20, '东坡肘子', 'https://sky-itcast.oss-cn-beijing.aliyuncs.com/a80a4b8c-c93e-4f43-ac8a-856b0d5cc451.png', 12, 59, NULL, NULL, 1, 138.00);
INSERT INTO `order_detail` VALUES (21, '蒜蓉娃娃菜', 'https://sky-itcast.oss-cn-beijing.aliyuncs.com/4879ed66-3860-4b28-ba14-306ac025fdec.png', 13, 55, NULL, NULL, 1, 18.00);
INSERT INTO `order_detail` VALUES (22, '蒜蓉娃娃菜', 'https://sky-itcast.oss-cn-beijing.aliyuncs.com/4879ed66-3860-4b28-ba14-306ac025fdec.png', 14, 55, NULL, NULL, 1, 18.00);
INSERT INTO `order_detail` VALUES (23, '蒜蓉娃娃菜', 'https://sky-itcast.oss-cn-beijing.aliyuncs.com/4879ed66-3860-4b28-ba14-306ac025fdec.png', 15, 55, NULL, NULL, 1, 18.00);
INSERT INTO `order_detail` VALUES (24, '蜀味水煮草鱼', 'https://sky-itcast.oss-cn-beijing.aliyuncs.com/a6953d5a-4c18-4b30-9319-4926ee77261f.png', 16, 53, NULL, '不要葱,重辣', 1, 38.00);
INSERT INTO `order_detail` VALUES (25, '蒜蓉娃娃菜', 'https://sky-itcast.oss-cn-beijing.aliyuncs.com/4879ed66-3860-4b28-ba14-306ac025fdec.png', 17, 55, NULL, NULL, 1, 18.00);
INSERT INTO `order_detail` VALUES (26, '蒜蓉娃娃菜', 'https://sky-itcast.oss-cn-beijing.aliyuncs.com/4879ed66-3860-4b28-ba14-306ac025fdec.png', 18, 55, NULL, NULL, 1, 18.00);
INSERT INTO `order_detail` VALUES (27, '蒜蓉娃娃菜', 'https://sky-itcast.oss-cn-beijing.aliyuncs.com/4879ed66-3860-4b28-ba14-306ac025fdec.png', 19, 55, NULL, NULL, 1, 18.00);
INSERT INTO `order_detail` VALUES (28, '馒头', 'https://sky-itcast.oss-cn-beijing.aliyuncs.com/475cc599-8661-4899-8f9e-121dd8ef7d02.png', 19, 50, NULL, NULL, 1, 1.00);
INSERT INTO `order_detail` VALUES (29, '蒜蓉娃娃菜', 'https://sky-itcast.oss-cn-beijing.aliyuncs.com/4879ed66-3860-4b28-ba14-306ac025fdec.png', 20, 55, NULL, NULL, 1, 18.00);
INSERT INTO `order_detail` VALUES (30, '清蒸鲈鱼', 'https://sky-itcast.oss-cn-beijing.aliyuncs.com/c18b5c67-3b71-466c-a75a-e63c6449f21c.png', 20, 58, NULL, NULL, 1, 98.00);
INSERT INTO `order_detail` VALUES (31, '东坡肘子', 'https://sky-itcast.oss-cn-beijing.aliyuncs.com/a80a4b8c-c93e-4f43-ac8a-856b0d5cc451.png', 21, 59, NULL, NULL, 1, 138.00);
INSERT INTO `order_detail` VALUES (32, '清蒸鲈鱼', 'https://sky-itcast.oss-cn-beijing.aliyuncs.com/c18b5c67-3b71-466c-a75a-e63c6449f21c.png', 22, 58, NULL, NULL, 1, 98.00);
INSERT INTO `order_detail` VALUES (33, '东坡肘子', 'https://sky-itcast.oss-cn-beijing.aliyuncs.com/a80a4b8c-c93e-4f43-ac8a-856b0d5cc451.png', 23, 59, NULL, NULL, 1, 138.00);
INSERT INTO `order_detail` VALUES (34, '清蒸鲈鱼', 'http://localhost:8080/images//17c1b03c-aec2-4525-ab8f-13395b0aed44.png', 24, 58, NULL, NULL, 1, 98.00);
INSERT INTO `order_detail` VALUES (35, '东坡肘子', 'http://localhost:8080/images//dac289fb-e299-45f7-a7db-25a207e8339e.png', 24, 59, NULL, NULL, 1, 138.00);
INSERT INTO `order_detail` VALUES (36, '清蒸鲈鱼', 'http://localhost:8080/images//17c1b03c-aec2-4525-ab8f-13395b0aed44.png', 25, 58, NULL, NULL, 1, 98.00);
INSERT INTO `order_detail` VALUES (37, '东坡肘子', 'http://localhost:8080/images//dac289fb-e299-45f7-a7db-25a207e8339e.png', 25, 59, NULL, NULL, 1, 138.00);
INSERT INTO `order_detail` VALUES (38, '清蒸鲈鱼', 'http://localhost:8080/images//17c1b03c-aec2-4525-ab8f-13395b0aed44.png', 26, 58, NULL, NULL, 1, 98.00);
INSERT INTO `order_detail` VALUES (39, '东坡肘子', 'http://localhost:8080/images//dac289fb-e299-45f7-a7db-25a207e8339e.png', 26, 59, NULL, NULL, 1, 138.00);
INSERT INTO `order_detail` VALUES (40, '王老吉', 'http://localhost:8080/images//7a83389c-bb8d-4e2a-8cf0-fb1025b2e14b.png', 26, 46, NULL, NULL, 1, 6.00);
INSERT INTO `order_detail` VALUES (41, '江团鱼2斤', 'http://localhost:8080/images//f9e2e082-5172-4c31-a9ba-e5e4670a45e8.png', 26, 66, NULL, '不辣', 1, 10.00);
INSERT INTO `order_detail` VALUES (42, '清蒸鲈鱼', 'http://localhost:8080/images//17c1b03c-aec2-4525-ab8f-13395b0aed44.png', 27, 58, NULL, NULL, 1, 98.00);
INSERT INTO `order_detail` VALUES (43, '东坡肘子', 'http://localhost:8080/images//dac289fb-e299-45f7-a7db-25a207e8339e.png', 27, 59, NULL, NULL, 1, 138.00);
INSERT INTO `order_detail` VALUES (44, '王老吉', 'http://localhost:8080/images//7a83389c-bb8d-4e2a-8cf0-fb1025b2e14b.png', 27, 46, NULL, NULL, 1, 6.00);
INSERT INTO `order_detail` VALUES (45, '江团鱼2斤', 'http://localhost:8080/images//f9e2e082-5172-4c31-a9ba-e5e4670a45e8.png', 27, 66, NULL, '不辣', 1, 10.00);
INSERT INTO `order_detail` VALUES (46, '蒜蓉娃娃菜', 'http://localhost:8080/images//f1f7c94c-dc3e-4bfc-b038-37487ccba91e.png', 28, 55, NULL, NULL, 1, 18.00);
INSERT INTO `order_detail` VALUES (47, '快餐', 'http://localhost:8080/images//fd30c993-34b4-4fb1-a515-9e1d6e366aa6.png', 28, 71, NULL, NULL, 1, 20.00);
INSERT INTO `order_detail` VALUES (48, '金汤酸菜牛蛙', 'http://localhost:8080/images//cd0c5ac2-7a2c-43a1-880f-814e45ef18b2.png', 28, 62, NULL, NULL, 1, 88.00);

-- ----------------------------
-- Table structure for orders
-- ----------------------------
DROP TABLE IF EXISTS `orders`;
CREATE TABLE `orders`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `number` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '订单号',
  `status` int NOT NULL DEFAULT 1 COMMENT '订单状态 1待付款 2待接单 3已接单 4派送中 5已完成 6已取消 7退款',
  `user_id` bigint NOT NULL COMMENT '下单用户',
  `address_book_id` bigint NOT NULL COMMENT '地址id',
  `order_time` datetime NOT NULL COMMENT '下单时间',
  `checkout_time` datetime NULL DEFAULT NULL COMMENT '结账时间',
  `pay_method` int NOT NULL DEFAULT 1 COMMENT '支付方式 1微信,2支付宝',
  `pay_status` tinyint NOT NULL DEFAULT 0 COMMENT '支付状态 0未支付 1已支付 2退款',
  `amount` decimal(10, 2) NOT NULL COMMENT '实收金额',
  `remark` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '备注',
  `phone` varchar(11) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '手机号',
  `address` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '地址',
  `user_name` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '用户名称',
  `consignee` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '收货人',
  `cancel_reason` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '订单取消原因',
  `rejection_reason` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '订单拒绝原因',
  `cancel_time` datetime NULL DEFAULT NULL COMMENT '订单取消时间',
  `estimated_delivery_time` datetime NULL DEFAULT NULL COMMENT '预计送达时间',
  `delivery_status` tinyint(1) NOT NULL DEFAULT 1 COMMENT '配送状态  1立即送出  0选择具体时间',
  `delivery_time` datetime NULL DEFAULT NULL COMMENT '送达时间',
  `pack_amount` int NULL DEFAULT NULL COMMENT '打包费',
  `tableware_number` int NULL DEFAULT NULL COMMENT '餐具数量',
  `tableware_status` tinyint(1) NOT NULL DEFAULT 1 COMMENT '餐具数量状态  1按餐量提供  0选择具体数量',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 24 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '订单表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of orders
-- ----------------------------
INSERT INTO `orders` VALUES (4, '1743755058179', 6, 4, 3, '2025-04-04 16:24:18', NULL, 1, 0, 282.00, '', '19340747014', '外滩1号', NULL, 'cc', '支付超时，自动取消', NULL, '2025-04-05 16:04:41', '2025-04-04 17:24:00', 0, NULL, 4, 0, 0);
INSERT INTO `orders` VALUES (5, '1743755083747', 6, 4, 3, '2025-04-04 16:24:44', NULL, 1, 2, 244.00, '', '19340747014', '外滩2号', NULL, 'cc', '骑手不足无法配送', NULL, '2025-04-05 13:19:56', '2025-04-04 17:24:00', 0, NULL, 2, 0, 0);
INSERT INTO `orders` VALUES (6, '1743755234631', 6, 4, 3, '2025-04-04 16:27:15', NULL, 1, 0, 63.00, '', '19340747014', '外滩3号', NULL, 'cc', '支付超时，自动取消', NULL, '2025-04-05 16:05:36', '2025-04-04 17:26:00', 0, NULL, 1, 0, 0);
INSERT INTO `orders` VALUES (7, '1743772197975', 6, 4, 3, '2025-04-04 21:09:58', NULL, 1, 0, 64.00, '', '19340747014', '外滩4号', NULL, 'cc', '支付超时，自动取消', NULL, '2025-04-05 16:04:41', '2025-04-04 22:09:00', 0, NULL, 2, 0, 0);
INSERT INTO `orders` VALUES (8, '1743772923982', 5, 4, 3, '2025-04-04 21:22:04', '2025-04-04 21:22:07', 1, 1, 244.00, '', '19340747014', '外滩5号', NULL, 'cc', NULL, NULL, NULL, '2025-04-04 22:22:00', 0, '2025-04-05 13:22:27', 2, 0, 0);
INSERT INTO `orders` VALUES (9, '1743773069689', 6, 4, 3, '2025-04-04 21:24:30', '2025-04-04 21:24:32', 1, 2, 145.00, '', '19340747014', '外滩6号', NULL, 'cc', NULL, '订单量较多，暂时无法接单', '2025-04-05 13:00:29', '2025-04-04 22:24:00', 0, NULL, 1, 0, 0);
INSERT INTO `orders` VALUES (10, '1743773851896', 6, 4, 3, '2025-04-04 21:37:32', '2025-04-04 21:37:34', 1, 2, 244.00, '', '19340747014', '外滩7号', NULL, 'cc', '用户取消', NULL, '2025-04-04 21:48:52', '2025-04-04 22:37:00', 0, NULL, 2, 0, 0);
INSERT INTO `orders` VALUES (11, '1743828090822', 6, 4, 3, '2025-04-05 12:41:31', '2025-04-05 12:41:34', 1, 2, 244.00, '', '19340747014', '外滩8号', NULL, 'cc', '用户取消', NULL, '2025-04-05 12:41:39', '2025-04-05 13:41:00', 0, NULL, 2, 0, 0);
INSERT INTO `orders` VALUES (12, '1743856252019', 5, 4, 3, '2025-04-05 20:30:52', '2025-04-05 20:30:54', 1, 1, 145.00, '', '19340747014', '外滩9号', NULL, 'cc', NULL, NULL, NULL, '2025-04-05 21:30:00', 0, '2025-04-06 16:49:02', 1, 0, 0);
INSERT INTO `orders` VALUES (13, '1743856633684', 6, 4, 3, '2025-04-05 20:37:14', NULL, 1, 0, 25.00, '', '19340747014', '外滩10号', NULL, 'cc', '支付超时，自动取消', NULL, '2025-04-05 20:53:00', '2025-04-05 21:37:00', 0, NULL, 1, 0, 0);
INSERT INTO `orders` VALUES (14, '1743856787133', 5, 4, 3, '2025-04-05 20:39:47', '2025-04-05 20:40:36', 1, 1, 25.00, '', '19340747014', '外滩11号', NULL, 'cc', NULL, NULL, NULL, '2025-04-05 21:39:00', 0, '2025-04-06 16:49:02', 1, 0, 0);
INSERT INTO `orders` VALUES (15, '1743857058465', 6, 4, 3, '2025-04-05 20:44:18', NULL, 1, 0, 25.00, '', '19340747014', '外滩12号', NULL, 'cc', '支付超时，自动取消', NULL, '2025-04-05 21:00:00', '2025-04-05 21:44:00', 0, NULL, 1, 0, 0);
INSERT INTO `orders` VALUES (16, '1743857298542', 6, 4, 3, '2025-04-05 20:48:19', NULL, 1, 0, 45.00, '', '19340747014', '外滩13号', NULL, 'cc', '支付超时，自动取消', NULL, '2025-04-05 21:04:00', '2025-04-05 21:48:00', 0, NULL, 1, 0, 0);
INSERT INTO `orders` VALUES (17, '1743857514018', 6, 4, 3, '2025-04-05 20:51:54', NULL, 1, 0, 25.00, '', '19340747014', '外滩14号', NULL, 'cc', '支付超时，自动取消', NULL, '2025-04-05 21:07:00', '2025-04-05 21:51:00', 0, NULL, 1, 0, 0);
INSERT INTO `orders` VALUES (18, '1743857531808', 5, 4, 3, '2025-04-05 20:52:12', '2025-04-05 20:57:06', 1, 1, 25.00, '', '19340747014', '外滩15号', NULL, 'cc', NULL, NULL, NULL, '2025-04-05 21:52:00', 0, '2025-04-06 16:49:01', 1, 0, 0);
INSERT INTO `orders` VALUES (19, '1743857864169', 5, 4, 3, '2025-04-05 20:57:44', '2025-04-05 20:57:46', 1, 1, 27.00, '', '19340747014', '外滩16号', NULL, 'cc', NULL, NULL, NULL, '2025-04-05 21:57:00', 0, '2025-04-06 16:16:54', 2, 0, 0);
INSERT INTO `orders` VALUES (20, '1743858908611', 5, 4, 3, '2025-04-05 21:15:09', '2025-04-05 21:15:11', 1, 1, 124.00, '', '19340747014', '外滩17号', NULL, 'cc', NULL, NULL, NULL, '2025-04-05 22:15:00', 0, '2025-04-06 16:49:01', 2, 0, 0);
INSERT INTO `orders` VALUES (21, '1743859140642', 5, 4, 3, '2025-04-05 21:19:01', '2025-04-05 21:19:03', 1, 1, 145.00, '', '19340747014', '外滩18号', NULL, 'cc', NULL, NULL, NULL, '2025-04-05 22:18:00', 0, '2025-04-06 16:16:53', 1, 0, 0);
INSERT INTO `orders` VALUES (22, '1743912677243', 5, 4, 3, '2025-04-06 12:11:17', '2025-04-06 12:11:19', 1, 1, 105.00, '', '19340747014', '外滩19号', NULL, 'cc', NULL, NULL, NULL, '2025-04-06 13:11:00', 0, '2025-04-06 12:11:46', 1, 0, 0);
INSERT INTO `orders` VALUES (23, '1743941044581', 5, 4, 3, '2025-04-06 20:04:05', '2025-04-06 20:04:06', 1, 1, 145.00, '', '19340747014', '外滩20号', NULL, 'cc', NULL, NULL, NULL, '2025-04-06 21:04:00', 0, '2025-04-07 19:56:46', 1, 0, 0);
INSERT INTO `orders` VALUES (24, '1744123132745', 3, 4, 3, '2025-04-08 22:38:53', '2025-04-08 22:38:55', 1, 1, 244.00, '', '18845557015', '南京南路101号', NULL, '1', NULL, NULL, NULL, '2025-04-08 23:38:00', 0, NULL, 2, 0, 0);
INSERT INTO `orders` VALUES (25, '1744126324755', 6, 4, 2, '2025-04-08 23:32:05', '2025-04-08 23:32:08', 1, 2, 482.00, '', '18840747015', '外滩18号', NULL, 'super', '菜品已销售完，暂时无法接单', NULL, '2025-04-08 23:33:00', '2025-04-08 00:32:00', 0, NULL, 4, 0, 0);
INSERT INTO `orders` VALUES (26, '1744161335776', 3, 4, 3, '2025-04-09 09:15:36', '2025-04-09 09:15:37', 1, 1, 401.00, '', '18845557015', '南京南路101号', NULL, '1', NULL, NULL, NULL, '2025-04-09 10:15:00', 0, NULL, 5, 0, 0);
INSERT INTO `orders` VALUES (27, '1744161355439', 2, 4, 3, '2025-04-09 09:15:55', '2025-04-09 09:15:58', 1, 1, 262.00, '', '18845557015', '南京南路101号', NULL, '1', NULL, NULL, NULL, '2025-04-09 10:15:00', 0, NULL, 4, 0, 0);
INSERT INTO `orders` VALUES (28, '1744161806241', 2, 4, 3, '2025-04-09 09:23:26', '2025-04-09 09:23:41', 1, 1, 135.00, '', '18845557015', '南京南路101号', NULL, '1', NULL, NULL, NULL, '2025-04-09 10:23:00', 0, NULL, 3, 0, 0);

-- ----------------------------
-- Table structure for setmeal
-- ----------------------------
DROP TABLE IF EXISTS `setmeal`;
CREATE TABLE `setmeal`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `category_id` bigint NOT NULL COMMENT '菜品分类id',
  `name` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '套餐名称',
  `price` decimal(10, 2) NOT NULL COMMENT '套餐价格',
  `status` int NULL DEFAULT 1 COMMENT '售卖状态 0:停售 1:起售',
  `description` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '描述信息',
  `image` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '图片',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `create_user` bigint NULL DEFAULT NULL COMMENT '创建人',
  `update_user` bigint NULL DEFAULT NULL COMMENT '修改人',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `idx_setmeal_name`(`name`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 34 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '套餐' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of setmeal
-- ----------------------------
INSERT INTO `setmeal` VALUES (32, 13, '畅爽五件套', 168.00, 1, '', 'http://localhost:8080/images//9181b90d-bfda-4fdf-a617-d13f1b1b179c.png', NULL, NULL, NULL, NULL);
INSERT INTO `setmeal` VALUES (34, 13, '双人嗨到爆', 145.00, 0, '', 'http://localhost:8080/images//8a32ecb7-ce07-4970-b408-eb7e439b6c12.png', NULL, NULL, NULL, NULL);

-- ----------------------------
-- Table structure for setmeal_dish
-- ----------------------------
DROP TABLE IF EXISTS `setmeal_dish`;
CREATE TABLE `setmeal_dish`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `setmeal_id` bigint NULL DEFAULT NULL COMMENT '套餐id',
  `dish_id` bigint NULL DEFAULT NULL COMMENT '菜品id',
  `name` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '菜品名称 （冗余字段）',
  `price` decimal(10, 2) NULL DEFAULT NULL COMMENT '菜品单价（冗余字段）',
  `copies` int NULL DEFAULT NULL COMMENT '菜品份数',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 55 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '套餐菜品关系' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of setmeal_dish
-- ----------------------------
INSERT INTO `setmeal_dish` VALUES (47, NULL, 60, '梅菜扣肉', 58.00, 1);
INSERT INTO `setmeal_dish` VALUES (48, NULL, 59, '东坡肘子', 138.00, 1);
INSERT INTO `setmeal_dish` VALUES (49, NULL, 58, '清蒸鲈鱼', 98.00, 1);
INSERT INTO `setmeal_dish` VALUES (50, NULL, 66, '江团鱼2斤', 115.00, 1);
INSERT INTO `setmeal_dish` VALUES (51, NULL, 46, '王老吉', 6.00, 1);
INSERT INTO `setmeal_dish` VALUES (52, NULL, 50, '馒头', 1.00, 1);
INSERT INTO `setmeal_dish` VALUES (60, 32, 55, '蒜蓉娃娃菜', 18.00, 1);
INSERT INTO `setmeal_dish` VALUES (61, 32, 62, '金汤酸菜牛蛙', 88.00, 1);
INSERT INTO `setmeal_dish` VALUES (62, 32, 59, '东坡肘子', 138.00, 1);
INSERT INTO `setmeal_dish` VALUES (63, 32, 50, '馒头', 1.00, 1);
INSERT INTO `setmeal_dish` VALUES (64, 32, 47, '北冰洋', 4.00, 1);
INSERT INTO `setmeal_dish` VALUES (65, NULL, 58, '清蒸鲈鱼', 98.00, 1);
INSERT INTO `setmeal_dish` VALUES (66, NULL, 53, '蜀味水煮草鱼', 38.00, 1);
INSERT INTO `setmeal_dish` VALUES (67, NULL, 50, '馒头', 1.00, 1);
INSERT INTO `setmeal_dish` VALUES (68, NULL, 47, '北冰洋', 4.00, 1);

-- ----------------------------
-- Table structure for shopping_cart
-- ----------------------------
DROP TABLE IF EXISTS `shopping_cart`;
CREATE TABLE `shopping_cart`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '商品名称',
  `image` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '图片',
  `user_id` bigint NOT NULL COMMENT '主键',
  `dish_id` bigint NOT NULL COMMENT '菜品id',
  `setmeal_id` bigint NULL DEFAULT NULL COMMENT '套餐id',
  `dish_flavor` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '口味',
  `number` int NOT NULL DEFAULT 1 COMMENT '数量',
  `amount` decimal(10, 2) NOT NULL COMMENT '金额',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 46 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '购物车' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of shopping_cart
-- ----------------------------

-- ----------------------------
-- Table structure for user
-- ----------------------------
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `openid` varchar(45) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '微信用户唯一标识',
  `name` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '姓名',
  `phone` varchar(11) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '手机号',
  `sex` varchar(2) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '性别',
  `id_number` varchar(18) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '身份证号',
  `avatar` varchar(500) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL COMMENT '头像',
  `create_time` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin COMMENT = '用户信息' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user
-- ----------------------------
INSERT INTO `user` VALUES (4, 'oWHAF7G6pAop6l-gWsd41q8V1m7w', NULL, NULL, NULL, NULL, NULL, '2025-04-02 15:27:54');

SET FOREIGN_KEY_CHECKS = 1;
