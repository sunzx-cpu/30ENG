/*
 Navicat Premium Data Transfer

 Source Server         : localhost
 Source Server Type    : MySQL
 Source Server Version : 80100 (8.1.0)
 Source Host           : localhost:3306
 Source Schema         : engineering_db

 Target Server Type    : MySQL
 Target Server Version : 80100 (8.1.0)
 File Encoding         : 65001

 Date: 27/01/2024 14:23:38
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for en_company_config
-- ----------------------------
DROP TABLE IF EXISTS `en_company_config`;
CREATE TABLE `en_company_config`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键id',
  `name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '名称',
  `logo` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'logo',
  `cover` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '封面',
  `carousel` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '轮播图',
  `intro` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '介绍',
  `phone` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '电话',
  `email` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '电邮',
  `business_hours` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '营业时间',
  `address` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '地址',
  `lng` double(10, 6) NULL DEFAULT NULL COMMENT '经度',
  `lat` double(10, 6) NULL DEFAULT NULL COMMENT '纬度',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '公司配置表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of en_company_config
-- ----------------------------
INSERT INTO `en_company_config` VALUES (1, '叁拾工程有限公司', '/profile/upload/2024/01/12/logo_20240112182207A001.png', '/profile/upload/2024/01/12/cover_20240112182214A002.png', '/profile/upload/2024/01/12/carousel1_20240112182218A003.jpg,/profile/upload/2024/01/12/carousel2_20240112182222A004.png', '<h3><strong class=\"ql-size-large\">關於叁拾工程</strong></h3><p><br></p><h5><span class=\"ql-size-large\" style=\"color: rgb(68, 68, 68);\">我們是專科專業工程團隊, 主要業務為:</span></h5><p><br></p><h6><span class=\"ql-size-large\" style=\"color: rgb(136, 136, 136);\">1. NeatRoot 品牌無土植物綠化系統</span></h6><h6><span class=\"ql-size-large\" style=\"color: rgb(136, 136, 136);\">2. 實木/複合木地板</span></h6><h6><span class=\"ql-size-large\" style=\"color: rgb(136, 136, 136);\">3. 戶外防水木地板</span></h6><h6><span class=\"ql-size-large\" style=\"color: rgb(136, 136, 136);\">4. 木地板清潔翻新及打磨工程</span></h6>', '9519-3556', 'info@30eng.com.hk', '9-6pm', '尖沙咀柯士甸路25號 永利大樓 2/F A室', 114.180000, 22.300000, '', '2024-01-12 18:27:43', '', '2024-01-27 12:56:42', NULL);

-- ----------------------------
-- Table structure for en_message
-- ----------------------------
DROP TABLE IF EXISTS `en_message`;
CREATE TABLE `en_message`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键id',
  `user_id` bigint NOT NULL COMMENT '用户id',
  `first_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '名字',
  `last_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '姓',
  `email` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '邮箱',
  `content` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '消息内容',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '留言表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of en_message
-- ----------------------------
INSERT INTO `en_message` VALUES (1, 1, '小姐', '陳', '123123@123.com', '很仔細和用心!', '', '2024-01-21 12:52:05', '', NULL, '0', NULL);
INSERT INTO `en_message` VALUES (2, 1, '三', '张', '123456@123.com', '6666666', '', '2024-01-25 22:02:34', '', NULL, '0', NULL);

-- ----------------------------
-- Table structure for en_product
-- ----------------------------
DROP TABLE IF EXISTS `en_product`;
CREATE TABLE `en_product`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键id',
  `category_id` bigint NOT NULL COMMENT '分类id',
  `title` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '标题',
  `subtitle` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '副标题',
  `intro` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '简介',
  `detail` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '详情',
  `cover` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '封面',
  `size` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '尺寸',
  `show_index` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '是否首页展示（0否 1是）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `show_recommend` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否推荐（0否 1是）',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 13 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '产品表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of en_product
-- ----------------------------
INSERT INTO `en_product` VALUES (1, 1, '室內木地板', '超耐磨木地板', '獨特表面處理技術，防滑性能優異，美觀自然，ASA外層包裹，質感接近實木，18款顏色', '<p><img src=\"/dev-api/profile/upload/2024/01/13/product1_20240113120857A001.jpg\"></p><p class=\"ql-align-center\"><strong>室內地板</strong></p><p class=\"ql-align-center\">地板是室內裝修的其中一個最重要元素，選擇一個最適合家居的地板，不僅能提高室內的美觀度，還會影響到您和家人在日常生活中的舒適度。而在選擇地板時，必須考慮價錢、材料、安裝方法等特點，衡量各種地板的優、缺點，方能選擇一種最合適您家居環境的地板。本文將整理各種地板的價錢、優點、缺點等資料，助您比較不同地板的分別，輕鬆選擇最合乎您家居需要的地板。</p>', '/profile/upload/2024/01/13/image (5)_20240113120948A003.png', '453呎', '0', '', '2024-01-13 12:10:09', '', '2024-01-13 12:26:20', '0', '0', NULL);
INSERT INTO `en_product` VALUES (2, 2, '戶外木地板', '超耐磨木地板', '獨特表面處理技術，防滑性能優異，美觀自然，ASA外層包裹，質感接近實木，18款顏色', '<p><img src=\"/dev-api/profile/upload/2024/01/13/carousel2_20240113120911A002.png\"></p><p class=\"ql-align-center\"><strong>戶外木地板產品</strong></p><p class=\"ql-align-center\">我們提供的木塑地板、重竹地板和柚木地板和菠蘿格木地板，是耐用穩定的(有檢測報告)，而戶外木支架選用堅固、不易生鏽(有證書)的鉛水通、6063-T5鋁通，可使用超過5年</p>', '/profile/upload/2024/01/13/image (4)_20240113121524A001.png', '700呎', '0', '', '2024-01-13 12:10:09', '', '2024-01-13 12:26:24', '0', '0', NULL);
INSERT INTO `en_product` VALUES (3, 1, '木塑地板', '木塑地板', '獨特表面處理技術，防滑性能優異，美觀自然，ASA外層包裹，質感接近實木，18款顏色', '<p><img src=\"/dev-api/profile/upload/2024/01/13/product1_20240113120857A001.jpg\"></p><p class=\"ql-align-center\"><strong>室內地板</strong></p><p class=\"ql-align-center\">地板是室內裝修的其中一個最重要元素，選擇一個最適合家居的地板，不僅能提高室內的美觀度，還會影響到您和家人在日常生活中的舒適度。而在選擇地板時，必須考慮價錢、材料、安裝方法等特點，衡量各種地板的優、缺點，方能選擇一種最合適您家居環境的地板。本文將整理各種地板的價錢、優點、缺點等資料，助您比較不同地板的分別，輕鬆選擇最合乎您家居需要的地板。</p><p><img src=\"/dev-api/profile/upload/2024/01/13/carousel2_20240113120911A002.png\"></p><p class=\"ql-align-center\"><strong>戶外木地板產品</strong></p><p class=\"ql-align-center\">我們提供的木塑地板、重竹地板和柚木地板和菠蘿格木地板，是耐用穩定的(有檢測報告)，而戶外木支架選用堅固、不易生鏽(有證書)的鉛水通、6063-T5鋁通，可使用超過5年</p>', '/profile/upload/2024/01/13/Image 4 - copy 1_20240113121748A002.jpg', '200呎', '0', '', '2024-01-13 12:10:09', '', '2024-01-13 12:26:28', '0', '1', NULL);
INSERT INTO `en_product` VALUES (4, 1, '木塑地板1', '木塑地板1', '獨特表面處理技術，防滑性能優異，美觀自然，ASA外層包裹，質感接近實木，18款顏色', '<p><img src=\"/dev-api/profile/upload/2024/01/13/product1_20240113120857A001.jpg\"></p><p class=\"ql-align-center\"><strong>室內地板</strong></p><p class=\"ql-align-center\">地板是室內裝修的其中一個最重要元素，選擇一個最適合家居的地板，不僅能提高室內的美觀度，還會影響到您和家人在日常生活中的舒適度。而在選擇地板時，必須考慮價錢、材料、安裝方法等特點，衡量各種地板的優、缺點，方能選擇一種最合適您家居環境的地板。本文將整理各種地板的價錢、優點、缺點等資料，助您比較不同地板的分別，輕鬆選擇最合乎您家居需要的地板。</p><p><img src=\"/dev-api/profile/upload/2024/01/13/carousel2_20240113120911A002.png\"></p><p class=\"ql-align-center\"><strong>戶外木地板產品</strong></p><p class=\"ql-align-center\">我們提供的木塑地板、重竹地板和柚木地板和菠蘿格木地板，是耐用穩定的(有檢測報告)，而戶外木支架選用堅固、不易生鏽(有證書)的鉛水通、6063-T5鋁通，可使用超過5年</p>', '/profile/upload/2024/01/13/Image 4 - copy 3_20240113123039A002.jpg', '200呎', '0', '', '2024-01-13 12:10:09', '', '2024-01-13 12:30:41', '0', '1', NULL);
INSERT INTO `en_product` VALUES (5, 1, '木塑地板2', '木塑地板2', '獨特表面處理技術，防滑性能優異，美觀自然，ASA外層包裹，質感接近實木，18款顏色', '<p><img src=\"/dev-api/profile/upload/2024/01/13/product1_20240113120857A001.jpg\"></p><p class=\"ql-align-center\"><strong>室內地板</strong></p><p class=\"ql-align-center\">地板是室內裝修的其中一個最重要元素，選擇一個最適合家居的地板，不僅能提高室內的美觀度，還會影響到您和家人在日常生活中的舒適度。而在選擇地板時，必須考慮價錢、材料、安裝方法等特點，衡量各種地板的優、缺點，方能選擇一種最合適您家居環境的地板。本文將整理各種地板的價錢、優點、缺點等資料，助您比較不同地板的分別，輕鬆選擇最合乎您家居需要的地板。</p><p><img src=\"/dev-api/profile/upload/2024/01/13/carousel2_20240113120911A002.png\"></p><p class=\"ql-align-center\"><strong>戶外木地板產品</strong></p><p class=\"ql-align-center\">我們提供的木塑地板、重竹地板和柚木地板和菠蘿格木地板，是耐用穩定的(有檢測報告)，而戶外木支架選用堅固、不易生鏽(有證書)的鉛水通、6063-T5鋁通，可使用超過5年</p>', '/profile/upload/2024/01/13/Image 4 - copy 1_20240113121748A002.jpg', '200呎', '0', '', '2024-01-13 12:10:09', '', '2024-01-13 12:27:50', '0', '1', NULL);
INSERT INTO `en_product` VALUES (6, 2, '戶外木地板1', '超耐磨木地板', '獨特表面處理技術，防滑性能優異，美觀自然，ASA外層包裹，質感接近實木，18款顏色', '<p><img src=\"/dev-api/profile/upload/2024/01/13/carousel2_20240113120911A002.png\"></p><p class=\"ql-align-center\"><strong>戶外木地板產品</strong></p><p class=\"ql-align-center\">我們提供的木塑地板、重竹地板和柚木地板和菠蘿格木地板，是耐用穩定的(有檢測報告)，而戶外木支架選用堅固、不易生鏽(有證書)的鉛水通、6063-T5鋁通，可使用超過5年</p>', '/profile/upload/2024/01/13/Image 6 - copy 2_20240113123022A001.jpeg', '700呎', '1', '', '2024-01-13 12:10:09', '', '2024-01-13 12:30:28', '0', '0', NULL);
INSERT INTO `en_product` VALUES (7, 2, '戶外木地板2', '超耐磨木地板', '獨特表面處理技術，防滑性能優異，美觀自然，ASA外層包裹，質感接近實木，18款顏色', '<p><img src=\"/dev-api/profile/upload/2024/01/13/carousel2_20240113120911A002.png\"></p><p class=\"ql-align-center\"><strong>戶外木地板產品</strong></p><p class=\"ql-align-center\">我們提供的木塑地板、重竹地板和柚木地板和菠蘿格木地板，是耐用穩定的(有檢測報告)，而戶外木支架選用堅固、不易生鏽(有證書)的鉛水通、6063-T5鋁通，可使用超過5年</p>', '/profile/upload/2024/01/13/Image 6 - copy 3_20240113123052A003.jpeg', '700呎', '1', '', '2024-01-13 12:10:09', '', '2024-01-13 12:30:54', '0', '0', NULL);
INSERT INTO `en_product` VALUES (8, 2, '戶外木地板3', '超耐磨木地板', '獨特表面處理技術，防滑性能優異，美觀自然，ASA外層包裹，質感接近實木，18款顏色', '<p><img src=\"/dev-api/profile/upload/2024/01/13/carousel2_20240113120911A002.png\"></p><p class=\"ql-align-center\"><strong>戶外木地板產品</strong></p><p class=\"ql-align-center\">我們提供的木塑地板、重竹地板和柚木地板和菠蘿格木地板，是耐用穩定的(有檢測報告)，而戶外木支架選用堅固、不易生鏽(有證書)的鉛水通、6063-T5鋁通，可使用超過5年</p>', '/profile/upload/2024/01/13/Image 6 - copy 4_20240113123102A004.jpeg', '700呎', '1', '', '2024-01-13 12:10:09', '', '2024-01-13 12:31:04', '0', '0', NULL);
INSERT INTO `en_product` VALUES (9, 2, '戶外木地板4', '超耐磨木地板', '獨特表面處理技術，防滑性能優異，美觀自然，ASA外層包裹，質感接近實木，18款顏色', '<p><img src=\"/dev-api/profile/upload/2024/01/13/carousel2_20240113120911A002.png\"></p><p class=\"ql-align-center\"><strong>戶外木地板產品</strong></p><p class=\"ql-align-center\">我們提供的木塑地板、重竹地板和柚木地板和菠蘿格木地板，是耐用穩定的(有檢測報告)，而戶外木支架選用堅固、不易生鏽(有證書)的鉛水通、6063-T5鋁通，可使用超過5年</p>', '/profile/upload/2024/01/13/Image 6 - copy 5_20240113123115A005.jpeg', '700呎', '1', '', '2024-01-13 12:10:09', '', '2024-01-13 12:31:17', '0', '0', NULL);
INSERT INTO `en_product` VALUES (10, 2, '戶外木地板5', '超耐磨木地板', '獨特表面處理技術，防滑性能優異，美觀自然，ASA外層包裹，質感接近實木，18款顏色', '<p><img src=\"/dev-api/profile/upload/2024/01/13/carousel2_20240113120911A002.png\"></p><p class=\"ql-align-center\"><strong>戶外木地板產品</strong></p><p class=\"ql-align-center\">我們提供的木塑地板、重竹地板和柚木地板和菠蘿格木地板，是耐用穩定的(有檢測報告)，而戶外木支架選用堅固、不易生鏽(有證書)的鉛水通、6063-T5鋁通，可使用超過5年</p>', '/profile/upload/2024/01/13/Image 6 - copy 6_20240113123128A006.jpeg', '700呎', '1', '', '2024-01-13 12:10:09', '', '2024-01-13 12:31:30', '0', '0', NULL);
INSERT INTO `en_product` VALUES (11, 2, '戶外木地板6', '超耐磨木地板', '獨特表面處理技術，防滑性能優異，美觀自然，ASA外層包裹，質感接近實木，18款顏色', '<p><img src=\"/dev-api/profile/upload/2024/01/13/carousel2_20240113120911A002.png\"></p><p class=\"ql-align-center\"><strong>戶外木地板產品</strong></p><p class=\"ql-align-center\">我們提供的木塑地板、重竹地板和柚木地板和菠蘿格木地板，是耐用穩定的(有檢測報告)，而戶外木支架選用堅固、不易生鏽(有證書)的鉛水通、6063-T5鋁通，可使用超過5年</p>', '/profile/upload/2024/01/13/Image 6 - copy 7_20240113123139A007.jpeg', '700呎', '1', '', '2024-01-13 12:10:09', '', '2024-01-13 12:31:42', '0', '0', NULL);
INSERT INTO `en_product` VALUES (12, 3, '無土植物綠化系統', '無土植物綠化系統', '植物也更易生長，可建構大型環保綠化牆，也有助推廣綠化辦公室及家居', '<p class=\"ql-align-center\"><img src=\"/dev-api/profile/upload/2024/01/13/cover_20240113123305A008.png\"></p><p class=\"ql-align-center\"><strong>無土植物綠化系統</strong></p><p class=\"ql-align-center\"><br></p><p class=\"ql-align-center\">植物也更易生長，可建構大型環保綠化牆，也有助推廣綠化辦公室及家居。</p><p class=\"ql-align-center\">致力於建設無土綠牆系統， 在香港創造了大量的綠化牆，定立無土綠化牆的設計、安裝及保養標準；將香港的綠化建設變得更有持續性。</p><p class=\"ql-align-center\">立即報價</p><p><img src=\"https://img02.mockplus.com/rp/image/2024-01-04/2f6553b0-aae0-11ee-8331-a932dbd6e4cc.png\" height=\"359\" width=\"359\"></p><p class=\"ql-align-center\"><span style=\"color: rgb(51, 51, 51);\">綠牆的理念—優化城市中的綠</span></p><p class=\"ql-align-center\"><br></p><p class=\"ql-align-center\"><span style=\"color: rgb(119, 119, 119);\">讓都市和綠色植物一同共存，和植物一起成長、和植物一起生活。</span></p><p class=\"ql-align-center\">創造在任何環境下都有茂盛植生牆在生活中共存的“綠意生活”，這是我們的目標。</p><p class=\"ql-align-center\">與自然環境的和諧共存是人類與環境的根基。</p>', '/profile/upload/2024/01/13/category3_20240113123311A009.png', '500呎', '0', '', '2024-01-13 12:33:33', '', NULL, '0', '0', NULL);

-- ----------------------------
-- Table structure for en_product_category
-- ----------------------------
DROP TABLE IF EXISTS `en_product_category`;
CREATE TABLE `en_product_category`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键id',
  `name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '名称',
  `cover` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '封面',
  `show_index` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '是否首页展示（0否 1是）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `icon` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '图标',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '产品分类表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of en_product_category
-- ----------------------------
INSERT INTO `en_product_category` VALUES (1, '室内地板', '/profile/upload/2024/01/12/category1_20240112192410A005.png', '1', '', '2024-01-12 19:24:14', '', NULL, 'icon-databaseset-fill', NULL);
INSERT INTO `en_product_category` VALUES (2, '戶外地板', '/profile/upload/2024/01/12/category2_20240112192444A006.png', '1', '', '2024-01-12 19:24:47', '', NULL, 'icon-layergroup-fill', NULL);
INSERT INTO `en_product_category` VALUES (3, '無土綠化', '/profile/upload/2024/01/12/category3_20240112192458A007.png', '1', '', '2024-01-12 19:25:01', '', NULL, 'icon-aligncenter-fill', NULL);

-- ----------------------------
-- Table structure for en_product_collect
-- ----------------------------
DROP TABLE IF EXISTS `en_product_collect`;
CREATE TABLE `en_product_collect`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键id',
  `user_id` bigint NOT NULL COMMENT '用户id',
  `product_id` bigint NOT NULL COMMENT '产品id',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1748916436091015171 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '收藏表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of en_product_collect
-- ----------------------------
INSERT INTO `en_product_collect` VALUES (1748719900983836673, 1, 1, '', '2024-01-20 22:51:29', '', '2024-01-21 12:58:17', '0', NULL);
INSERT INTO `en_product_collect` VALUES (1748720369626005506, 1, 2, '', '2024-01-20 22:53:20', '', '2024-01-21 12:40:16', '1', NULL);
INSERT INTO `en_product_collect` VALUES (1748916436091015170, 1, 3, '', '2024-01-21 11:52:26', '', '2024-01-21 11:52:26', '0', NULL);

-- ----------------------------
-- Table structure for en_quote_order
-- ----------------------------
DROP TABLE IF EXISTS `en_quote_order`;
CREATE TABLE `en_quote_order`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键id',
  `user_id` bigint NOT NULL COMMENT '用户id',
  `category_id` bigint NOT NULL COMMENT '分类id',
  `product_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '产品id(多个逗号分隔)',
  `decoration_date` datetime NULL DEFAULT NULL COMMENT '装修日期',
  `decoration_price` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '装修预算',
  `unit_size` int NOT NULL COMMENT '单位尺数',
  `home_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '屋苑名称',
  `special_requirements` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '特别要求',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1749427463379595267 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '报价表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of en_quote_order
-- ----------------------------
INSERT INTO `en_quote_order` VALUES (1749401529754705921, 1, 1, '1,3', '2024-01-23 00:00:00', '10-20萬', 700, '测试房屋', '无特别要求', '', NULL, '', NULL, '0', NULL);
INSERT INTO `en_quote_order` VALUES (1749408940028710914, 1, 1, '1,3', '2024-01-25 00:00:00', '50萬以上', 800, '测试房屋', '无要求', '', NULL, '', NULL, '0', NULL);
INSERT INTO `en_quote_order` VALUES (1749411529239572481, 1, 1, '1,3', '2024-01-26 00:00:00', '30-35萬', 700, '小屋', '大气、美观', '', NULL, '', NULL, '0', NULL);
INSERT INTO `en_quote_order` VALUES (1749412337951813634, 1, 1, '1,3', '2024-01-26 00:00:00', '30-35萬', 700, '小屋', '大气、美观', '', NULL, '', NULL, '0', NULL);
INSERT INTO `en_quote_order` VALUES (1749422068980367361, 1, 1, '4,5', '2024-01-26 00:00:00', '30-35萬', 700, '小屋', '大气、美观', '', NULL, '', NULL, '0', NULL);
INSERT INTO `en_quote_order` VALUES (1749425517633589250, 1, 1, '4,5', '2024-01-26 00:00:00', '30-35萬', 700, '小屋', '大气、美观', '', NULL, '', NULL, '0', NULL);
INSERT INTO `en_quote_order` VALUES (1749426795835064321, 1, 1, '1,3', '2024-01-26 00:00:00', '50萬以上', 1000, '挪威森林', '大气、美观', '', NULL, '', NULL, '0', NULL);
INSERT INTO `en_quote_order` VALUES (1749427463379595266, 1, 1, '1,3', '2024-01-26 00:00:00', '50萬以上', 1000, '挪威森林', '大气、美观', '', NULL, '', NULL, '0', NULL);

-- ----------------------------
-- Table structure for en_score
-- ----------------------------
DROP TABLE IF EXISTS `en_score`;
CREATE TABLE `en_score`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键id',
  `user_id` bigint NOT NULL COMMENT '用户id',
  `name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '名字',
  `avatar` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '头像地址',
  `content` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '评分内容',
  `score` int NULL DEFAULT 0 COMMENT '评分',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1751093211395072002 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '评分表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of en_score
-- ----------------------------
INSERT INTO `en_score` VALUES (1751087634526765057, 1, '30ENG', '/profile/upload/2024/01/12/avatar.png', '很仔細和用心!', 4, '', NULL, '', NULL, '0', NULL);
INSERT INTO `en_score` VALUES (1751092496962420738, 1, '30ENG', '', '很仔細和用心很仔細和用心', 5, '', NULL, '', NULL, '0', NULL);
INSERT INTO `en_score` VALUES (1751092556206964738, 1, '30ENG', '', '一般一般', 1, '', NULL, '', NULL, '0', NULL);
INSERT INTO `en_score` VALUES (1751092573651075073, 1, '30ENG', '', '很仔細和用心', 2, '', NULL, '', NULL, '0', NULL);
INSERT INTO `en_score` VALUES (1751092596694581250, 1, '30ENG', '', '424242423', 3, '', NULL, '', NULL, '0', NULL);
INSERT INTO `en_score` VALUES (1751093211395072001, 1, '30ENG', '', '特别好', 5, '', NULL, '', NULL, '0', NULL);

-- ----------------------------
-- Table structure for gen_table
-- ----------------------------
DROP TABLE IF EXISTS `gen_table`;
CREATE TABLE `gen_table`  (
  `table_id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `table_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '表名称',
  `table_comment` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '表描述',
  `sub_table_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '关联子表的表名',
  `sub_table_fk_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '子表关联的外键名',
  `class_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '实体类名称',
  `tpl_category` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'crud' COMMENT '使用的模板（crud单表操作 tree树表操作）',
  `tpl_web_type` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '前端模板类型（element-ui模版 element-plus模版）',
  `package_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '生成包路径',
  `module_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '生成模块名',
  `business_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '生成业务名',
  `function_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '生成功能名',
  `function_author` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '生成功能作者',
  `gen_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '生成代码方式（0zip压缩包 1自定义路径）',
  `gen_path` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '/' COMMENT '生成路径（不填默认项目路径）',
  `options` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '其它生成选项',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`table_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '代码生成业务表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of gen_table
-- ----------------------------
INSERT INTO `gen_table` VALUES (1, 'en_company_config', '公司配置表', NULL, NULL, 'CompanyConfig', 'crud', 'element-ui', 'com.ruoyi.eng', 'eng', 'companyConfig', '公司配置', '30ENG', '0', '/', '{\"parentMenuId\":2000}', 'admin', '2024-01-10 20:39:21', '', '2024-01-10 20:52:20', NULL);
INSERT INTO `gen_table` VALUES (2, 'en_message', '留言表', NULL, NULL, 'Message', 'crud', 'element-ui', 'com.ruoyi.eng', 'eng', 'message', '留言', '30ENG', '0', '/', '{\"parentMenuId\":2003}', 'admin', '2024-01-10 20:39:21', '', '2024-01-10 22:06:34', NULL);
INSERT INTO `gen_table` VALUES (3, 'en_product', '产品表', NULL, NULL, 'Product', 'crud', 'element-ui', 'com.ruoyi.eng', 'eng', 'product', '产品', '30ENG', '0', '/', '{\"parentMenuId\":\"2001\"}', 'admin', '2024-01-10 20:39:21', '', '2024-01-10 22:21:52', NULL);
INSERT INTO `gen_table` VALUES (4, 'en_product_category', '产品分类表', NULL, NULL, 'ProductCategory', 'crud', 'element-ui', 'com.ruoyi.eng', 'eng', 'category', '产品分类', '30ENG', '0', '/', '{\"parentMenuId\":2001}', 'admin', '2024-01-10 20:39:21', '', '2024-01-10 22:21:35', NULL);
INSERT INTO `gen_table` VALUES (5, 'en_product_collect', '收藏表', NULL, NULL, 'ProductCollect', 'crud', 'element-ui', 'com.ruoyi.eng', 'eng', 'productCollect', '收藏', '30ENG', '0', '/', '{\"parentMenuId\":2001}', 'admin', '2024-01-10 20:39:21', '', '2024-01-10 22:30:23', NULL);
INSERT INTO `gen_table` VALUES (6, 'en_quote_order', '报价表', NULL, NULL, 'QuoteOrder', 'crud', 'element-ui', 'com.ruoyi.eng', 'eng', 'quoteOrder', '报价', '30ENG', '0', '/', '{\"parentMenuId\":\"2002\"}', 'admin', '2024-01-10 20:39:21', '', '2024-01-10 23:33:00', NULL);
INSERT INTO `gen_table` VALUES (7, 'en_score', '评分表', NULL, NULL, 'Score', 'crud', 'element-ui', 'com.ruoyi.eng', 'eng', 'score', '评分', '30ENG', '0', '/', '{\"parentMenuId\":2003}', 'admin', '2024-01-10 20:39:21', '', '2024-01-10 23:39:53', NULL);

-- ----------------------------
-- Table structure for gen_table_column
-- ----------------------------
DROP TABLE IF EXISTS `gen_table_column`;
CREATE TABLE `gen_table_column`  (
  `column_id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `table_id` bigint NULL DEFAULT NULL COMMENT '归属表编号',
  `column_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '列名称',
  `column_comment` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '列描述',
  `column_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '列类型',
  `java_type` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'JAVA类型',
  `java_field` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'JAVA字段名',
  `is_pk` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否主键（1是）',
  `is_increment` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否自增（1是）',
  `is_required` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否必填（1是）',
  `is_insert` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否为插入字段（1是）',
  `is_edit` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否编辑字段（1是）',
  `is_list` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否列表字段（1是）',
  `is_query` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否查询字段（1是）',
  `query_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'EQ' COMMENT '查询方式（等于、不等于、大于、小于、范围）',
  `html_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '显示类型（文本框、文本域、下拉框、复选框、单选框、日期控件）',
  `dict_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '字典类型',
  `sort` int NULL DEFAULT NULL COMMENT '排序',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`column_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 83 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '代码生成业务表字段' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of gen_table_column
-- ----------------------------
INSERT INTO `gen_table_column` VALUES (1, 1, 'id', '主键id', 'bigint', 'Long', 'id', '1', '1', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 20:52:20');
INSERT INTO `gen_table_column` VALUES (2, 1, 'name', '名称', 'varchar(64)', 'String', 'name', '0', '0', '1', '1', '1', '0', '0', 'LIKE', 'input', '', 2, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 20:52:20');
INSERT INTO `gen_table_column` VALUES (3, 1, 'logo', 'logo', 'varchar(64)', 'String', 'logo', '0', '0', '1', '1', '1', '0', '0', 'EQ', 'imageUpload', '', 3, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 20:52:20');
INSERT INTO `gen_table_column` VALUES (4, 1, 'cover', '封面', 'varchar(64)', 'String', 'cover', '0', '0', '1', '1', '1', '0', '0', 'EQ', 'imageUpload', '', 4, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 20:52:20');
INSERT INTO `gen_table_column` VALUES (5, 1, 'carousel', '轮播图', 'varchar(500)', 'String', 'carousel', '0', '0', '1', '1', '1', '0', '0', 'EQ', 'imageUpload', '', 5, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 20:52:20');
INSERT INTO `gen_table_column` VALUES (6, 1, 'intro', '介绍', 'text', 'String', 'intro', '0', '0', '1', '1', '1', '0', '0', 'EQ', 'editor', '', 6, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 20:52:20');
INSERT INTO `gen_table_column` VALUES (7, 1, 'phone', '电话', 'varchar(64)', 'String', 'phone', '0', '0', '1', '1', '1', '0', '0', 'EQ', 'input', '', 7, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 20:52:20');
INSERT INTO `gen_table_column` VALUES (8, 1, 'email', '电邮', 'varchar(64)', 'String', 'email', '0', '0', '1', '1', '1', '0', '0', 'EQ', 'input', '', 8, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 20:52:20');
INSERT INTO `gen_table_column` VALUES (9, 1, 'business_hours', '营业时间', 'varchar(64)', 'String', 'businessHours', '0', '0', '1', '1', '1', '0', '0', 'EQ', 'datetime', '', 9, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 20:52:20');
INSERT INTO `gen_table_column` VALUES (10, 1, 'address', '地址', 'varchar(64)', 'String', 'address', '0', '0', '1', '1', '1', '0', '0', 'EQ', 'input', '', 10, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 20:52:20');
INSERT INTO `gen_table_column` VALUES (11, 1, 'lng', '经度', 'double(10,6)', 'BigDecimal', 'lng', '0', '0', '1', '1', '1', '0', '0', 'EQ', 'input', '', 11, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 20:52:20');
INSERT INTO `gen_table_column` VALUES (12, 1, 'lat', '纬度', 'double(10,6)', 'BigDecimal', 'lat', '0', '0', '1', '1', '1', '0', '0', 'EQ', 'input', '', 12, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 20:52:20');
INSERT INTO `gen_table_column` VALUES (13, 1, 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', '0', '0', NULL, NULL, NULL, 'EQ', 'input', '', 13, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 20:52:20');
INSERT INTO `gen_table_column` VALUES (14, 1, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '0', NULL, NULL, NULL, 'EQ', 'datetime', '', 14, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 20:52:20');
INSERT INTO `gen_table_column` VALUES (15, 1, 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', '0', '0', '0', NULL, NULL, 'EQ', 'input', '', 15, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 20:52:20');
INSERT INTO `gen_table_column` VALUES (16, 1, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '0', '0', NULL, NULL, 'EQ', 'datetime', '', 16, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 20:52:20');
INSERT INTO `gen_table_column` VALUES (17, 2, 'id', '主键id', 'bigint', 'Long', 'id', '1', '1', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 22:06:34');
INSERT INTO `gen_table_column` VALUES (18, 2, 'user_id', '用户id', 'bigint', 'Long', 'userId', '0', '0', '0', '1', '1', '1', '0', 'EQ', 'input', '', 2, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 22:06:34');
INSERT INTO `gen_table_column` VALUES (19, 2, 'first_name', '名字', 'varchar(64)', 'String', 'firstName', '0', '0', '1', '1', '1', '1', '1', 'LIKE', 'input', '', 3, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 22:06:34');
INSERT INTO `gen_table_column` VALUES (20, 2, 'last_name', '姓', 'varchar(64)', 'String', 'lastName', '0', '0', '1', '1', '1', '1', '1', 'LIKE', 'input', '', 4, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 22:06:34');
INSERT INTO `gen_table_column` VALUES (21, 2, 'email', '邮箱', 'varchar(64)', 'String', 'email', '0', '0', '1', '1', '1', '1', '0', 'EQ', 'input', '', 5, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 22:06:34');
INSERT INTO `gen_table_column` VALUES (22, 2, 'content', '消息内容', 'varchar(500)', 'String', 'content', '0', '0', '1', '1', '1', '1', '0', 'EQ', 'textarea', '', 6, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 22:06:34');
INSERT INTO `gen_table_column` VALUES (23, 2, 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', '0', '0', NULL, NULL, NULL, 'EQ', 'input', '', 7, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 22:06:34');
INSERT INTO `gen_table_column` VALUES (24, 2, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '0', NULL, NULL, NULL, 'EQ', 'datetime', '', 8, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 22:06:34');
INSERT INTO `gen_table_column` VALUES (25, 2, 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', '0', '0', '0', NULL, NULL, 'EQ', 'input', '', 9, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 22:06:34');
INSERT INTO `gen_table_column` VALUES (26, 2, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '0', '0', NULL, NULL, 'EQ', 'datetime', '', 10, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 22:06:34');
INSERT INTO `gen_table_column` VALUES (27, 2, 'del_flag', '删除标志（0代表存在 2代表删除）', 'char(1)', 'String', 'delFlag', '0', '0', '0', '0', NULL, NULL, NULL, 'EQ', 'input', '', 11, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 22:06:34');
INSERT INTO `gen_table_column` VALUES (28, 3, 'id', '主键id', 'bigint', 'Long', 'id', '1', '1', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 22:21:52');
INSERT INTO `gen_table_column` VALUES (29, 3, 'category_id', '分类id', 'bigint', 'Long', 'categoryId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 22:21:52');
INSERT INTO `gen_table_column` VALUES (30, 3, 'title', '标题', 'varchar(64)', 'String', 'title', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 3, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 22:21:52');
INSERT INTO `gen_table_column` VALUES (31, 3, 'subtitle', '副标题', 'varchar(64)', 'String', 'subtitle', '0', '0', '1', '1', '1', '1', '0', 'EQ', 'input', '', 4, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 22:21:52');
INSERT INTO `gen_table_column` VALUES (32, 3, 'intro', '简介', 'varchar(64)', 'String', 'intro', '0', '0', '1', '1', '1', '1', '0', 'EQ', 'textarea', '', 5, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 22:21:52');
INSERT INTO `gen_table_column` VALUES (33, 3, 'detail', '详情', 'text', 'String', 'detail', '0', '0', '1', '1', '1', '1', '0', 'EQ', 'editor', '', 6, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 22:21:52');
INSERT INTO `gen_table_column` VALUES (34, 3, 'cover', '封面', 'varchar(64)', 'String', 'cover', '0', '0', '1', '1', '1', '1', '0', 'EQ', 'imageUpload', '', 7, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 22:21:52');
INSERT INTO `gen_table_column` VALUES (35, 3, 'size', '尺寸', 'varchar(64)', 'String', 'size', '0', '0', '1', '1', '1', '1', '0', 'EQ', 'input', '', 8, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 22:21:52');
INSERT INTO `gen_table_column` VALUES (36, 3, 'show_index', '是否首页展示（0否 1是）', 'char(1)', 'String', 'showIndex', '0', '0', '1', '1', '1', '1', '0', 'EQ', 'radio', 'show_index', 9, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 22:21:52');
INSERT INTO `gen_table_column` VALUES (37, 3, 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', '0', '0', NULL, NULL, NULL, 'EQ', 'input', '', 10, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 22:21:52');
INSERT INTO `gen_table_column` VALUES (38, 3, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '0', NULL, NULL, NULL, 'EQ', 'datetime', '', 11, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 22:21:52');
INSERT INTO `gen_table_column` VALUES (39, 3, 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', '0', '0', '0', NULL, NULL, 'EQ', 'input', '', 12, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 22:21:52');
INSERT INTO `gen_table_column` VALUES (40, 3, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '0', '0', NULL, NULL, 'EQ', 'datetime', '', 13, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 22:21:52');
INSERT INTO `gen_table_column` VALUES (41, 3, 'del_flag', '删除标志（0代表存在 2代表删除）', 'char(1)', 'String', 'delFlag', '0', '0', '0', '0', NULL, NULL, NULL, 'EQ', 'input', '', 14, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 22:21:52');
INSERT INTO `gen_table_column` VALUES (42, 4, 'id', '主键id', 'bigint', 'Long', 'id', '1', '1', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 22:21:35');
INSERT INTO `gen_table_column` VALUES (43, 4, 'name', '名称', 'varchar(64)', 'String', 'name', '0', '0', '1', '1', '1', '1', '1', 'LIKE', 'input', '', 2, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 22:21:35');
INSERT INTO `gen_table_column` VALUES (44, 4, 'cover', '封面', 'varchar(64)', 'String', 'cover', '0', '0', '1', '1', '1', '1', '0', 'EQ', 'imageUpload', '', 3, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 22:21:35');
INSERT INTO `gen_table_column` VALUES (45, 4, 'show_index', '是否首页展示（0否 1是）', 'char(1)', 'String', 'showIndex', '0', '0', '1', '1', '1', '1', '0', 'EQ', 'radio', 'show_index', 4, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 22:21:35');
INSERT INTO `gen_table_column` VALUES (46, 4, 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', '0', '0', NULL, NULL, NULL, 'EQ', 'input', '', 5, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 22:21:35');
INSERT INTO `gen_table_column` VALUES (47, 4, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '0', NULL, NULL, NULL, 'EQ', 'datetime', '', 6, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 22:21:35');
INSERT INTO `gen_table_column` VALUES (48, 4, 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', '0', '0', '0', NULL, NULL, 'EQ', 'input', '', 7, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 22:21:35');
INSERT INTO `gen_table_column` VALUES (49, 4, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '0', '0', NULL, NULL, 'EQ', 'datetime', '', 8, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 22:21:35');
INSERT INTO `gen_table_column` VALUES (50, 5, 'id', '主键id', 'bigint', 'Long', 'id', '1', '1', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 22:30:23');
INSERT INTO `gen_table_column` VALUES (51, 5, 'user_id', '用户id', 'bigint', 'Long', 'userId', '0', '0', '1', '1', '1', '1', '0', 'EQ', 'input', '', 2, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 22:30:23');
INSERT INTO `gen_table_column` VALUES (52, 5, 'product_id', '产品id', 'bigint', 'Long', 'productId', '0', '0', '1', '1', '1', '1', '0', 'EQ', 'input', '', 3, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 22:30:23');
INSERT INTO `gen_table_column` VALUES (53, 5, 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', '0', '0', NULL, NULL, NULL, 'EQ', 'input', '', 4, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 22:30:23');
INSERT INTO `gen_table_column` VALUES (54, 5, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '0', NULL, NULL, NULL, 'EQ', 'datetime', '', 5, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 22:30:23');
INSERT INTO `gen_table_column` VALUES (55, 5, 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', '0', '0', '0', NULL, NULL, 'EQ', 'input', '', 6, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 22:30:23');
INSERT INTO `gen_table_column` VALUES (56, 5, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '0', '0', NULL, NULL, 'EQ', 'datetime', '', 7, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 22:30:23');
INSERT INTO `gen_table_column` VALUES (57, 5, 'del_flag', '删除标志（0代表存在 2代表删除）', 'char(1)', 'String', 'delFlag', '0', '0', '0', '0', NULL, NULL, NULL, 'EQ', 'input', '', 8, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 22:30:23');
INSERT INTO `gen_table_column` VALUES (58, 6, 'id', '主键id', 'bigint', 'Long', 'id', '1', '1', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 23:33:00');
INSERT INTO `gen_table_column` VALUES (59, 6, 'user_id', '用户id', 'bigint', 'Long', 'userId', '0', '0', '1', '1', '1', '1', '0', 'EQ', 'input', '', 2, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 23:33:00');
INSERT INTO `gen_table_column` VALUES (60, 6, 'category_id', '分类id', 'bigint', 'Long', 'categoryId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'select', '', 3, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 23:33:00');
INSERT INTO `gen_table_column` VALUES (61, 6, 'product_id', '产品id(多个逗号分隔)', 'varchar(64)', 'String', 'productId', '0', '0', '1', '1', '1', '1', '0', 'EQ', 'input', '', 4, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 23:33:00');
INSERT INTO `gen_table_column` VALUES (62, 6, 'decoration_date', '装修日期', 'datetime', 'Date', 'decorationDate', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'datetime', '', 5, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 23:33:00');
INSERT INTO `gen_table_column` VALUES (63, 6, 'decoration_price', '装修预算', 'varchar(64)', 'String', 'decorationPrice', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'select', 'decoration_price', 6, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 23:33:00');
INSERT INTO `gen_table_column` VALUES (64, 6, 'unit_size', '单位尺数', 'int', 'Long', 'unitSize', '0', '0', '1', '1', '1', '1', '0', 'EQ', 'input', '', 7, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 23:33:00');
INSERT INTO `gen_table_column` VALUES (65, 6, 'home_name', '屋苑名称', 'varchar(64)', 'String', 'homeName', '0', '0', '1', '1', '1', '1', '1', 'LIKE', 'input', '', 8, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 23:33:00');
INSERT INTO `gen_table_column` VALUES (66, 6, 'special_requirements', '特别要求', 'varchar(500)', 'String', 'specialRequirements', '0', '0', '1', '1', '1', '1', '0', 'EQ', 'textarea', '', 9, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 23:33:00');
INSERT INTO `gen_table_column` VALUES (67, 6, 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', '0', '0', NULL, NULL, NULL, 'EQ', 'input', '', 10, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 23:33:00');
INSERT INTO `gen_table_column` VALUES (68, 6, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '0', NULL, NULL, NULL, 'EQ', 'datetime', '', 11, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 23:33:00');
INSERT INTO `gen_table_column` VALUES (69, 6, 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', '0', '0', '0', NULL, NULL, 'EQ', 'input', '', 12, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 23:33:00');
INSERT INTO `gen_table_column` VALUES (70, 6, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '0', '0', NULL, NULL, 'EQ', 'datetime', '', 13, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 23:33:00');
INSERT INTO `gen_table_column` VALUES (71, 6, 'del_flag', '删除标志（0代表存在 2代表删除）', 'char(1)', 'String', 'delFlag', '0', '0', '0', '0', NULL, NULL, NULL, 'EQ', 'input', '', 14, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 23:33:00');
INSERT INTO `gen_table_column` VALUES (72, 7, 'id', '主键id', 'bigint', 'Long', 'id', '1', '1', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 23:39:53');
INSERT INTO `gen_table_column` VALUES (73, 7, 'user_id', '用户id', 'bigint', 'Long', 'userId', '0', '0', '1', '1', '1', '1', '0', 'EQ', 'input', '', 2, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 23:39:53');
INSERT INTO `gen_table_column` VALUES (74, 7, 'name', '名字', 'varchar(64)', 'String', 'name', '0', '0', '1', '1', '1', '1', '1', 'LIKE', 'input', '', 3, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 23:39:53');
INSERT INTO `gen_table_column` VALUES (75, 7, 'avatar', '头像地址', 'varchar(100)', 'String', 'avatar', '0', '0', '1', '1', '1', '1', '0', 'EQ', 'imageUpload', '', 4, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 23:39:53');
INSERT INTO `gen_table_column` VALUES (76, 7, 'content', '评分内容', 'varchar(50)', 'String', 'content', '0', '0', '1', '1', '1', '1', '0', 'EQ', 'textarea', '', 5, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 23:39:53');
INSERT INTO `gen_table_column` VALUES (77, 7, 'score', '评分', 'int', 'Long', 'score', '0', '0', '1', '1', '1', '1', '0', 'EQ', 'input', '', 6, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 23:39:53');
INSERT INTO `gen_table_column` VALUES (78, 7, 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', '0', '0', NULL, NULL, NULL, 'EQ', 'input', '', 7, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 23:39:53');
INSERT INTO `gen_table_column` VALUES (79, 7, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '0', NULL, NULL, NULL, 'EQ', 'datetime', '', 8, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 23:39:53');
INSERT INTO `gen_table_column` VALUES (80, 7, 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', '0', '0', '0', NULL, NULL, 'EQ', 'input', '', 9, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 23:39:53');
INSERT INTO `gen_table_column` VALUES (81, 7, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '0', '0', NULL, NULL, 'EQ', 'datetime', '', 10, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 23:39:53');
INSERT INTO `gen_table_column` VALUES (82, 7, 'del_flag', '删除标志（0代表存在 2代表删除）', 'char(1)', 'String', 'delFlag', '0', '0', '0', '0', NULL, NULL, NULL, 'EQ', 'input', '', 11, 'admin', '2024-01-10 20:39:21', '', '2024-01-10 23:39:53');

-- ----------------------------
-- Table structure for qrtz_blob_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_blob_triggers`;
CREATE TABLE `qrtz_blob_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `blob_data` blob NULL COMMENT '存放持久化Trigger对象',
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  CONSTRAINT `qrtz_blob_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = 'Blob类型的触发器表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_blob_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_calendars
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_calendars`;
CREATE TABLE `qrtz_calendars`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `calendar_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '日历名称',
  `calendar` blob NOT NULL COMMENT '存放持久化calendar对象',
  PRIMARY KEY (`sched_name`, `calendar_name`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '日历信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_calendars
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_cron_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_cron_triggers`;
CREATE TABLE `qrtz_cron_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `cron_expression` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'cron表达式',
  `time_zone_id` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '时区',
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  CONSTRAINT `qrtz_cron_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = 'Cron类型的触发器表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_cron_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_fired_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_fired_triggers`;
CREATE TABLE `qrtz_fired_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `entry_id` varchar(95) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度器实例id',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `instance_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度器实例名',
  `fired_time` bigint NOT NULL COMMENT '触发的时间',
  `sched_time` bigint NOT NULL COMMENT '定时器制定的时间',
  `priority` int NOT NULL COMMENT '优先级',
  `state` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '状态',
  `job_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '任务名称',
  `job_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '任务组名',
  `is_nonconcurrent` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否并发',
  `requests_recovery` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否接受恢复执行',
  PRIMARY KEY (`sched_name`, `entry_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '已触发的触发器表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_fired_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_job_details
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_job_details`;
CREATE TABLE `qrtz_job_details`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `job_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '任务名称',
  `job_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '任务组名',
  `description` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '相关介绍',
  `job_class_name` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '执行任务类名称',
  `is_durable` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '是否持久化',
  `is_nonconcurrent` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '是否并发',
  `is_update_data` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '是否更新数据',
  `requests_recovery` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '是否接受恢复执行',
  `job_data` blob NULL COMMENT '存放持久化job对象',
  PRIMARY KEY (`sched_name`, `job_name`, `job_group`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '任务详细信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_job_details
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_locks
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_locks`;
CREATE TABLE `qrtz_locks`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `lock_name` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '悲观锁名称',
  PRIMARY KEY (`sched_name`, `lock_name`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '存储的悲观锁信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_locks
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_paused_trigger_grps
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_paused_trigger_grps`;
CREATE TABLE `qrtz_paused_trigger_grps`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  PRIMARY KEY (`sched_name`, `trigger_group`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '暂停的触发器表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_paused_trigger_grps
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_scheduler_state
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_scheduler_state`;
CREATE TABLE `qrtz_scheduler_state`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `instance_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '实例名称',
  `last_checkin_time` bigint NOT NULL COMMENT '上次检查时间',
  `checkin_interval` bigint NOT NULL COMMENT '检查间隔时间',
  PRIMARY KEY (`sched_name`, `instance_name`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '调度器状态表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_scheduler_state
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_simple_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_simple_triggers`;
CREATE TABLE `qrtz_simple_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `repeat_count` bigint NOT NULL COMMENT '重复的次数统计',
  `repeat_interval` bigint NOT NULL COMMENT '重复的间隔时间',
  `times_triggered` bigint NOT NULL COMMENT '已经触发的次数',
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  CONSTRAINT `qrtz_simple_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '简单触发器的信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_simple_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_simprop_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_simprop_triggers`;
CREATE TABLE `qrtz_simprop_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `str_prop_1` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'String类型的trigger的第一个参数',
  `str_prop_2` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'String类型的trigger的第二个参数',
  `str_prop_3` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'String类型的trigger的第三个参数',
  `int_prop_1` int NULL DEFAULT NULL COMMENT 'int类型的trigger的第一个参数',
  `int_prop_2` int NULL DEFAULT NULL COMMENT 'int类型的trigger的第二个参数',
  `long_prop_1` bigint NULL DEFAULT NULL COMMENT 'long类型的trigger的第一个参数',
  `long_prop_2` bigint NULL DEFAULT NULL COMMENT 'long类型的trigger的第二个参数',
  `dec_prop_1` decimal(13, 4) NULL DEFAULT NULL COMMENT 'decimal类型的trigger的第一个参数',
  `dec_prop_2` decimal(13, 4) NULL DEFAULT NULL COMMENT 'decimal类型的trigger的第二个参数',
  `bool_prop_1` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'Boolean类型的trigger的第一个参数',
  `bool_prop_2` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'Boolean类型的trigger的第二个参数',
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  CONSTRAINT `qrtz_simprop_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '同步机制的行锁表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_simprop_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for qrtz_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_triggers`;
CREATE TABLE `qrtz_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '触发器的名字',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '触发器所属组的名字',
  `job_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_job_details表job_name的外键',
  `job_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_job_details表job_group的外键',
  `description` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '相关介绍',
  `next_fire_time` bigint NULL DEFAULT NULL COMMENT '上一次触发时间（毫秒）',
  `prev_fire_time` bigint NULL DEFAULT NULL COMMENT '下一次触发时间（默认为-1表示不触发）',
  `priority` int NULL DEFAULT NULL COMMENT '优先级',
  `trigger_state` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '触发器状态',
  `trigger_type` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '触发器的类型',
  `start_time` bigint NOT NULL COMMENT '开始时间',
  `end_time` bigint NULL DEFAULT NULL COMMENT '结束时间',
  `calendar_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '日程表名称',
  `misfire_instr` smallint NULL DEFAULT NULL COMMENT '补偿执行的策略',
  `job_data` blob NULL COMMENT '存放持久化job对象',
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  INDEX `sched_name`(`sched_name` ASC, `job_name` ASC, `job_group` ASC) USING BTREE,
  CONSTRAINT `qrtz_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `job_name`, `job_group`) REFERENCES `qrtz_job_details` (`sched_name`, `job_name`, `job_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '触发器详细信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of qrtz_triggers
-- ----------------------------

-- ----------------------------
-- Table structure for sys_config
-- ----------------------------
DROP TABLE IF EXISTS `sys_config`;
CREATE TABLE `sys_config`  (
  `config_id` int NOT NULL AUTO_INCREMENT COMMENT '参数主键',
  `config_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '参数名称',
  `config_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '参数键名',
  `config_value` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '参数键值',
  `config_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'N' COMMENT '系统内置（Y是 N否）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`config_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '参数配置表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_config
-- ----------------------------
INSERT INTO `sys_config` VALUES (1, '主框架页-默认皮肤样式名称', 'sys.index.skinName', 'skin-blue', 'Y', 'admin', '2024-01-08 23:45:26', '', NULL, '蓝色 skin-blue、绿色 skin-green、紫色 skin-purple、红色 skin-red、黄色 skin-yellow');
INSERT INTO `sys_config` VALUES (2, '用户管理-账号初始密码', 'sys.user.initPassword', '123456', 'Y', 'admin', '2024-01-08 23:45:26', '', NULL, '初始化密码 123456');
INSERT INTO `sys_config` VALUES (3, '主框架页-侧边栏主题', 'sys.index.sideTheme', 'theme-dark', 'Y', 'admin', '2024-01-08 23:45:26', '', NULL, '深色主题theme-dark，浅色主题theme-light');
INSERT INTO `sys_config` VALUES (4, '账号自助-验证码开关', 'sys.account.captchaEnabled', 'false', 'Y', 'admin', '2024-01-08 23:45:26', 'admin', '2024-01-13 17:36:46', '是否开启验证码功能（true开启，false关闭）');
INSERT INTO `sys_config` VALUES (5, '账号自助-是否开启用户注册功能', 'sys.account.registerUser', 'true', 'Y', 'admin', '2024-01-08 23:45:26', 'admin', '2024-01-13 17:36:54', '是否开启注册用户功能（true开启，false关闭）');
INSERT INTO `sys_config` VALUES (6, '用户登录-黑名单列表', 'sys.login.blackIPList', '', 'Y', 'admin', '2024-01-08 23:45:26', '', NULL, '设置登录IP黑名单限制，多个匹配项以;分隔，支持匹配（*通配、网段）');

-- ----------------------------
-- Table structure for sys_dept
-- ----------------------------
DROP TABLE IF EXISTS `sys_dept`;
CREATE TABLE `sys_dept`  (
  `dept_id` bigint NOT NULL AUTO_INCREMENT COMMENT '部门id',
  `parent_id` bigint NULL DEFAULT 0 COMMENT '父部门id',
  `ancestors` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '祖级列表',
  `dept_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '部门名称',
  `order_num` int NULL DEFAULT 0 COMMENT '显示顺序',
  `leader` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '负责人',
  `phone` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '联系电话',
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '邮箱',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '部门状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`dept_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 200 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '部门表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_dept
-- ----------------------------
INSERT INTO `sys_dept` VALUES (100, 0, '0', '若依科技', 0, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2024-01-08 23:45:26', '', NULL);
INSERT INTO `sys_dept` VALUES (101, 100, '0,100', '深圳总公司', 1, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2024-01-08 23:45:26', '', NULL);
INSERT INTO `sys_dept` VALUES (102, 100, '0,100', '长沙分公司', 2, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2024-01-08 23:45:26', '', NULL);
INSERT INTO `sys_dept` VALUES (103, 101, '0,100,101', '研发部门', 1, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2024-01-08 23:45:26', '', NULL);
INSERT INTO `sys_dept` VALUES (104, 101, '0,100,101', '市场部门', 2, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2024-01-08 23:45:26', '', NULL);
INSERT INTO `sys_dept` VALUES (105, 101, '0,100,101', '测试部门', 3, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2024-01-08 23:45:26', '', NULL);
INSERT INTO `sys_dept` VALUES (106, 101, '0,100,101', '财务部门', 4, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2024-01-08 23:45:26', '', NULL);
INSERT INTO `sys_dept` VALUES (107, 101, '0,100,101', '运维部门', 5, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2024-01-08 23:45:26', '', NULL);
INSERT INTO `sys_dept` VALUES (108, 102, '0,100,102', '市场部门', 1, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2024-01-08 23:45:26', '', NULL);
INSERT INTO `sys_dept` VALUES (109, 102, '0,100,102', '财务部门', 2, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2024-01-08 23:45:26', '', NULL);

-- ----------------------------
-- Table structure for sys_dict_data
-- ----------------------------
DROP TABLE IF EXISTS `sys_dict_data`;
CREATE TABLE `sys_dict_data`  (
  `dict_code` bigint NOT NULL AUTO_INCREMENT COMMENT '字典编码',
  `dict_sort` int NULL DEFAULT 0 COMMENT '字典排序',
  `dict_label` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '字典标签',
  `dict_value` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '字典键值',
  `dict_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '字典类型',
  `css_class` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '样式属性（其他样式扩展）',
  `list_class` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '表格回显样式',
  `is_default` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'N' COMMENT '是否默认（Y是 N否）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`dict_code`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 109 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '字典数据表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_dict_data
-- ----------------------------
INSERT INTO `sys_dict_data` VALUES (1, 1, '男', '0', 'sys_user_sex', '', '', 'Y', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '性别男');
INSERT INTO `sys_dict_data` VALUES (2, 2, '女', '1', 'sys_user_sex', '', '', 'N', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '性别女');
INSERT INTO `sys_dict_data` VALUES (3, 3, '未知', '2', 'sys_user_sex', '', '', 'N', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '性别未知');
INSERT INTO `sys_dict_data` VALUES (4, 1, '显示', '0', 'sys_show_hide', '', 'primary', 'Y', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '显示菜单');
INSERT INTO `sys_dict_data` VALUES (5, 2, '隐藏', '1', 'sys_show_hide', '', 'danger', 'N', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '隐藏菜单');
INSERT INTO `sys_dict_data` VALUES (6, 1, '正常', '0', 'sys_normal_disable', '', 'primary', 'Y', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (7, 2, '停用', '1', 'sys_normal_disable', '', 'danger', 'N', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '停用状态');
INSERT INTO `sys_dict_data` VALUES (8, 1, '正常', '0', 'sys_job_status', '', 'primary', 'Y', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (9, 2, '暂停', '1', 'sys_job_status', '', 'danger', 'N', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '停用状态');
INSERT INTO `sys_dict_data` VALUES (10, 1, '默认', 'DEFAULT', 'sys_job_group', '', '', 'Y', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '默认分组');
INSERT INTO `sys_dict_data` VALUES (11, 2, '系统', 'SYSTEM', 'sys_job_group', '', '', 'N', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '系统分组');
INSERT INTO `sys_dict_data` VALUES (12, 1, '是', 'Y', 'sys_yes_no', '', 'primary', 'Y', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '系统默认是');
INSERT INTO `sys_dict_data` VALUES (13, 2, '否', 'N', 'sys_yes_no', '', 'danger', 'N', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '系统默认否');
INSERT INTO `sys_dict_data` VALUES (14, 1, '通知', '1', 'sys_notice_type', '', 'warning', 'Y', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '通知');
INSERT INTO `sys_dict_data` VALUES (15, 2, '公告', '2', 'sys_notice_type', '', 'success', 'N', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '公告');
INSERT INTO `sys_dict_data` VALUES (16, 1, '正常', '0', 'sys_notice_status', '', 'primary', 'Y', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (17, 2, '关闭', '1', 'sys_notice_status', '', 'danger', 'N', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '关闭状态');
INSERT INTO `sys_dict_data` VALUES (18, 99, '其他', '0', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '其他操作');
INSERT INTO `sys_dict_data` VALUES (19, 1, '新增', '1', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '新增操作');
INSERT INTO `sys_dict_data` VALUES (20, 2, '修改', '2', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '修改操作');
INSERT INTO `sys_dict_data` VALUES (21, 3, '删除', '3', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '删除操作');
INSERT INTO `sys_dict_data` VALUES (22, 4, '授权', '4', 'sys_oper_type', '', 'primary', 'N', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '授权操作');
INSERT INTO `sys_dict_data` VALUES (23, 5, '导出', '5', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '导出操作');
INSERT INTO `sys_dict_data` VALUES (24, 6, '导入', '6', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '导入操作');
INSERT INTO `sys_dict_data` VALUES (25, 7, '强退', '7', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '强退操作');
INSERT INTO `sys_dict_data` VALUES (26, 8, '生成代码', '8', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '生成操作');
INSERT INTO `sys_dict_data` VALUES (27, 9, '清空数据', '9', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '清空操作');
INSERT INTO `sys_dict_data` VALUES (28, 1, '成功', '0', 'sys_common_status', '', 'primary', 'N', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (29, 2, '失败', '1', 'sys_common_status', '', 'danger', 'N', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '停用状态');
INSERT INTO `sys_dict_data` VALUES (100, 0, '否 ', '0', 'show_index', NULL, 'danger', 'N', '0', 'admin', '2024-01-10 22:16:14', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (101, 1, '是', '1', 'show_index', NULL, 'success', 'N', '0', 'admin', '2024-01-10 22:16:53', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (102, 0, '0-5萬', '0', 'decoration_price', NULL, 'default', 'N', '0', 'admin', '2024-01-10 22:38:38', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (103, 1, '10-20萬', '1', 'decoration_price', NULL, 'default', 'N', '0', 'admin', '2024-01-10 23:31:37', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (104, 2, '20-25萬', '2', 'decoration_price', NULL, 'default', 'N', '0', 'admin', '2024-01-10 23:31:49', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (105, 3, '30-35萬', '3', 'decoration_price', NULL, 'default', 'N', '0', 'admin', '2024-01-10 23:32:03', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (106, 4, '50萬以上', '4', 'decoration_price', NULL, 'default', 'N', '0', 'admin', '2024-01-10 23:32:20', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (107, 0, '否', '0', 'show_recommend', NULL, 'danger', 'N', '0', 'admin', '2024-01-13 12:24:26', '', NULL, NULL);
INSERT INTO `sys_dict_data` VALUES (108, 1, '是', '1', 'show_recommend', NULL, 'success', 'N', '0', 'admin', '2024-01-13 12:24:37', '', NULL, NULL);

-- ----------------------------
-- Table structure for sys_dict_type
-- ----------------------------
DROP TABLE IF EXISTS `sys_dict_type`;
CREATE TABLE `sys_dict_type`  (
  `dict_id` bigint NOT NULL AUTO_INCREMENT COMMENT '字典主键',
  `dict_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '字典名称',
  `dict_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '字典类型',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`dict_id`) USING BTREE,
  UNIQUE INDEX `dict_type`(`dict_type` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 103 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '字典类型表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_dict_type
-- ----------------------------
INSERT INTO `sys_dict_type` VALUES (1, '用户性别', 'sys_user_sex', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '用户性别列表');
INSERT INTO `sys_dict_type` VALUES (2, '菜单状态', 'sys_show_hide', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '菜单状态列表');
INSERT INTO `sys_dict_type` VALUES (3, '系统开关', 'sys_normal_disable', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '系统开关列表');
INSERT INTO `sys_dict_type` VALUES (4, '任务状态', 'sys_job_status', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '任务状态列表');
INSERT INTO `sys_dict_type` VALUES (5, '任务分组', 'sys_job_group', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '任务分组列表');
INSERT INTO `sys_dict_type` VALUES (6, '系统是否', 'sys_yes_no', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '系统是否列表');
INSERT INTO `sys_dict_type` VALUES (7, '通知类型', 'sys_notice_type', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '通知类型列表');
INSERT INTO `sys_dict_type` VALUES (8, '通知状态', 'sys_notice_status', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '通知状态列表');
INSERT INTO `sys_dict_type` VALUES (9, '操作类型', 'sys_oper_type', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '操作类型列表');
INSERT INTO `sys_dict_type` VALUES (10, '系统状态', 'sys_common_status', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '登录状态列表');
INSERT INTO `sys_dict_type` VALUES (100, '是否首页展示', 'show_index', '0', 'admin', '2024-01-10 22:15:44', '', NULL, NULL);
INSERT INTO `sys_dict_type` VALUES (101, '装修预算', 'decoration_price', '0', 'admin', '2024-01-10 22:36:50', '', NULL, NULL);
INSERT INTO `sys_dict_type` VALUES (102, '是否推荐', 'show_recommend', '0', 'admin', '2024-01-13 12:24:12', '', NULL, NULL);

-- ----------------------------
-- Table structure for sys_job
-- ----------------------------
DROP TABLE IF EXISTS `sys_job`;
CREATE TABLE `sys_job`  (
  `job_id` bigint NOT NULL AUTO_INCREMENT COMMENT '任务ID',
  `job_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '任务名称',
  `job_group` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'DEFAULT' COMMENT '任务组名',
  `invoke_target` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调用目标字符串',
  `cron_expression` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT 'cron执行表达式',
  `misfire_policy` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '3' COMMENT '计划执行错误策略（1立即执行 2执行一次 3放弃执行）',
  `concurrent` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '1' COMMENT '是否并发执行（0允许 1禁止）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '状态（0正常 1暂停）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '备注信息',
  PRIMARY KEY (`job_id`, `job_name`, `job_group`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '定时任务调度表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_job
-- ----------------------------
INSERT INTO `sys_job` VALUES (1, '系统默认（无参）', 'DEFAULT', 'ryTask.ryNoParams', '0/10 * * * * ?', '3', '1', '1', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_job` VALUES (2, '系统默认（有参）', 'DEFAULT', 'ryTask.ryParams(\'ry\')', '0/15 * * * * ?', '3', '1', '1', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_job` VALUES (3, '系统默认（多参）', 'DEFAULT', 'ryTask.ryMultipleParams(\'ry\', true, 2000L, 316.50D, 100)', '0/20 * * * * ?', '3', '1', '1', 'admin', '2024-01-08 23:45:26', '', NULL, '');

-- ----------------------------
-- Table structure for sys_job_log
-- ----------------------------
DROP TABLE IF EXISTS `sys_job_log`;
CREATE TABLE `sys_job_log`  (
  `job_log_id` bigint NOT NULL AUTO_INCREMENT COMMENT '任务日志ID',
  `job_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '任务名称',
  `job_group` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '任务组名',
  `invoke_target` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调用目标字符串',
  `job_message` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '日志信息',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '执行状态（0正常 1失败）',
  `exception_info` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '异常信息',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`job_log_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '定时任务调度日志表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_job_log
-- ----------------------------

-- ----------------------------
-- Table structure for sys_logininfor
-- ----------------------------
DROP TABLE IF EXISTS `sys_logininfor`;
CREATE TABLE `sys_logininfor`  (
  `info_id` bigint NOT NULL AUTO_INCREMENT COMMENT '访问ID',
  `user_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '用户账号',
  `ipaddr` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '登录IP地址',
  `login_location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '登录地点',
  `browser` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '浏览器类型',
  `os` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '操作系统',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '登录状态（0成功 1失败）',
  `msg` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '提示消息',
  `login_time` datetime NULL DEFAULT NULL COMMENT '访问时间',
  PRIMARY KEY (`info_id`) USING BTREE,
  INDEX `idx_sys_logininfor_s`(`status` ASC) USING BTREE,
  INDEX `idx_sys_logininfor_lt`(`login_time` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 185 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '系统访问记录' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_logininfor
-- ----------------------------
INSERT INTO `sys_logininfor` VALUES (100, 'admin', '127.0.0.1', '内网IP', 'Chrome 11', 'Windows 10', '0', '退出成功', '2024-01-08 23:47:59');
INSERT INTO `sys_logininfor` VALUES (101, 'admin', '127.0.0.1', '内网IP', 'Chrome 11', 'Windows 10', '0', '登录成功', '2024-01-08 23:48:07');
INSERT INTO `sys_logininfor` VALUES (102, 'admin', '127.0.0.1', '内网IP', 'Chrome 11', 'Windows 10', '0', '登录成功', '2024-01-10 20:34:26');
INSERT INTO `sys_logininfor` VALUES (103, 'admin', '127.0.0.1', '内网IP', 'Chrome 11', 'Windows 10', '0', '登录成功', '2024-01-10 21:53:31');
INSERT INTO `sys_logininfor` VALUES (104, 'admin', '127.0.0.1', '内网IP', 'Chrome 11', 'Windows 10', '1', '验证码错误', '2024-01-10 23:31:00');
INSERT INTO `sys_logininfor` VALUES (105, 'admin', '127.0.0.1', '内网IP', 'Chrome 11', 'Windows 10', '0', '登录成功', '2024-01-10 23:31:07');
INSERT INTO `sys_logininfor` VALUES (106, 'admin', '127.0.0.1', '内网IP', 'Chrome 11', 'Windows 10', '1', '验证码错误', '2024-01-11 13:01:04');
INSERT INTO `sys_logininfor` VALUES (107, 'admin', '127.0.0.1', '内网IP', 'Chrome 11', 'Windows 10', '0', '登录成功', '2024-01-11 13:01:10');
INSERT INTO `sys_logininfor` VALUES (108, 'admin', '127.0.0.1', '内网IP', 'Chrome 11', 'Windows 10', '0', '登录成功', '2024-01-12 17:47:10');
INSERT INTO `sys_logininfor` VALUES (109, 'admin', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-13 13:29:16');
INSERT INTO `sys_logininfor` VALUES (110, 'admin', '127.0.0.1', '内网IP', 'Chrome Mobile', 'Android 6.x', '0', '登录成功', '2024-01-13 13:31:23');
INSERT INTO `sys_logininfor` VALUES (111, 'admin', '127.0.0.1', '内网IP', 'Chrome Mobile', 'Android 6.x', '1', '验证码错误', '2024-01-13 13:44:52');
INSERT INTO `sys_logininfor` VALUES (112, 'admin', '127.0.0.1', '内网IP', 'Chrome Mobile', 'Android 6.x', '0', '登录成功', '2024-01-13 13:44:59');
INSERT INTO `sys_logininfor` VALUES (113, 'admin', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-13 16:21:50');
INSERT INTO `sys_logininfor` VALUES (114, 'admin', '127.0.0.1', '内网IP', 'Chrome Mobile', 'Android 6.x', '1', '验证码错误', '2024-01-13 16:33:27');
INSERT INTO `sys_logininfor` VALUES (115, 'admin', '127.0.0.1', '内网IP', 'Chrome Mobile', 'Android 6.x', '0', '登录成功', '2024-01-13 16:33:36');
INSERT INTO `sys_logininfor` VALUES (116, 'admin', '127.0.0.1', '内网IP', 'Chrome Mobile', 'Android 6.x', '0', '登录成功', '2024-01-13 16:34:51');
INSERT INTO `sys_logininfor` VALUES (117, 'admin', '127.0.0.1', '内网IP', 'Chrome Mobile', 'Android 6.x', '0', '退出成功', '2024-01-13 16:36:31');
INSERT INTO `sys_logininfor` VALUES (118, 'admin', '127.0.0.1', '内网IP', 'Chrome 11', 'Windows 10', '0', '退出成功', '2024-01-13 17:37:07');
INSERT INTO `sys_logininfor` VALUES (119, 'admin', '127.0.0.1', '内网IP', 'Chrome 11', 'Windows 10', '0', '登录成功', '2024-01-13 17:38:14');
INSERT INTO `sys_logininfor` VALUES (120, 'admin', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-13 17:48:57');
INSERT INTO `sys_logininfor` VALUES (121, 'admin', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-13 17:49:38');
INSERT INTO `sys_logininfor` VALUES (122, 'admin', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-13 20:54:23');
INSERT INTO `sys_logininfor` VALUES (123, '13529312478', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '注册成功', '2024-01-13 21:59:08');
INSERT INTO `sys_logininfor` VALUES (124, '13529312478', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-13 22:01:25');
INSERT INTO `sys_logininfor` VALUES (125, 'admin', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-14 12:13:09');
INSERT INTO `sys_logininfor` VALUES (126, 'admin', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-14 12:32:05');
INSERT INTO `sys_logininfor` VALUES (127, 'admin', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-14 13:09:57');
INSERT INTO `sys_logininfor` VALUES (128, 'admin', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '退出成功', '2024-01-14 13:26:32');
INSERT INTO `sys_logininfor` VALUES (129, 'admin', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-14 13:28:10');
INSERT INTO `sys_logininfor` VALUES (130, 'admin', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-15 00:23:24');
INSERT INTO `sys_logininfor` VALUES (131, 'admin', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-15 10:37:00');
INSERT INTO `sys_logininfor` VALUES (132, 'admin', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '退出成功', '2024-01-15 12:13:04');
INSERT INTO `sys_logininfor` VALUES (133, 'admin', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-15 12:13:10');
INSERT INTO `sys_logininfor` VALUES (134, 'admin', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-15 12:13:34');
INSERT INTO `sys_logininfor` VALUES (135, 'admin', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-15 12:14:14');
INSERT INTO `sys_logininfor` VALUES (136, 'admin', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '退出成功', '2024-01-15 14:36:17');
INSERT INTO `sys_logininfor` VALUES (137, 'admin', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-15 14:36:20');
INSERT INTO `sys_logininfor` VALUES (138, 'admin', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '退出成功', '2024-01-15 14:40:23');
INSERT INTO `sys_logininfor` VALUES (139, 'admin', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-15 14:40:26');
INSERT INTO `sys_logininfor` VALUES (140, 'admin', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-15 14:58:46');
INSERT INTO `sys_logininfor` VALUES (141, 'admin', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-15 20:46:09');
INSERT INTO `sys_logininfor` VALUES (142, 'admin', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-15 21:38:45');
INSERT INTO `sys_logininfor` VALUES (143, 'admin', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '退出成功', '2024-01-15 21:39:16');
INSERT INTO `sys_logininfor` VALUES (144, 'admin', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-15 21:39:19');
INSERT INTO `sys_logininfor` VALUES (145, 'admin', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-16 00:40:23');
INSERT INTO `sys_logininfor` VALUES (146, 'admin', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-16 20:07:45');
INSERT INTO `sys_logininfor` VALUES (147, 'admin', '192.168.0.107', '内网IP', 'Chrome Mobile', 'Android Mobile', '0', '登录成功', '2024-01-16 20:36:21');
INSERT INTO `sys_logininfor` VALUES (148, 'admin', '192.168.0.107', '内网IP', 'Chrome Mobile', 'Android Mobile', '0', '登录成功', '2024-01-16 20:36:39');
INSERT INTO `sys_logininfor` VALUES (149, 'admin', '192.168.0.107', '内网IP', 'Chrome Mobile', 'Android Mobile', '0', '登录成功', '2024-01-16 20:40:06');
INSERT INTO `sys_logininfor` VALUES (150, 'admin', '192.168.0.107', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-16 20:48:27');
INSERT INTO `sys_logininfor` VALUES (151, 'admin', '192.168.0.107', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-16 20:49:24');
INSERT INTO `sys_logininfor` VALUES (152, 'admin', '127.0.0.1', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-16 21:20:12');
INSERT INTO `sys_logininfor` VALUES (153, 'admin', '192.168.0.106', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '登录成功', '2024-01-16 21:44:20');
INSERT INTO `sys_logininfor` VALUES (154, 'admin', '192.168.0.107', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-16 21:55:05');
INSERT INTO `sys_logininfor` VALUES (155, 'admin', '192.168.0.107', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-16 21:56:24');
INSERT INTO `sys_logininfor` VALUES (156, 'admin', '192.168.0.106', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '登录成功', '2024-01-16 21:59:29');
INSERT INTO `sys_logininfor` VALUES (157, 'admin', '192.168.0.106', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '登录成功', '2024-01-16 22:07:47');
INSERT INTO `sys_logininfor` VALUES (158, 'admin', '192.168.0.107', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-17 18:07:12');
INSERT INTO `sys_logininfor` VALUES (159, 'admin', '192.168.0.107', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-18 19:57:30');
INSERT INTO `sys_logininfor` VALUES (160, 'admin', '192.168.0.107', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-20 14:36:28');
INSERT INTO `sys_logininfor` VALUES (161, 'admin', '192.168.0.107', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-20 14:44:13');
INSERT INTO `sys_logininfor` VALUES (162, 'admin', '192.168.0.107', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-20 16:16:49');
INSERT INTO `sys_logininfor` VALUES (163, 'admin', '127.0.0.1', '内网IP', 'Chrome 11', 'Windows 10', '0', '登录成功', '2024-01-20 16:26:09');
INSERT INTO `sys_logininfor` VALUES (164, 'admin', '192.168.0.107', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-21 11:51:47');
INSERT INTO `sys_logininfor` VALUES (165, 'admin', '192.168.0.106', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '登录成功', '2024-01-21 12:56:27');
INSERT INTO `sys_logininfor` VALUES (166, 'admin', '192.168.0.106', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '登录成功', '2024-01-21 13:05:48');
INSERT INTO `sys_logininfor` VALUES (167, 'admin', '192.168.0.106', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '退出成功', '2024-01-21 13:42:39');
INSERT INTO `sys_logininfor` VALUES (168, 'admin', '192.168.0.106', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '登录成功', '2024-01-21 13:42:45');
INSERT INTO `sys_logininfor` VALUES (169, 'admin', '192.168.0.107', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-22 19:18:21');
INSERT INTO `sys_logininfor` VALUES (170, 'admin', '192.168.0.104', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '登录成功', '2024-01-25 15:13:17');
INSERT INTO `sys_logininfor` VALUES (171, 'admin', '192.168.0.104', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '登录成功', '2024-01-25 20:47:06');
INSERT INTO `sys_logininfor` VALUES (172, 'admin', '192.168.0.104', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '登录成功', '2024-01-25 20:47:12');
INSERT INTO `sys_logininfor` VALUES (173, 'admin', '192.168.0.104', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '登录成功', '2024-01-25 21:46:36');
INSERT INTO `sys_logininfor` VALUES (174, 'admin', '192.168.0.105', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-25 21:47:53');
INSERT INTO `sys_logininfor` VALUES (175, 'admin', '192.168.0.105', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-26 17:34:01');
INSERT INTO `sys_logininfor` VALUES (176, 'admin', '192.168.0.105', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-27 11:01:11');
INSERT INTO `sys_logininfor` VALUES (177, 'admin', '127.0.0.1', '内网IP', 'Chrome 12', 'Windows 10', '0', '登录成功', '2024-01-27 11:55:13');
INSERT INTO `sys_logininfor` VALUES (178, 'admin', '192.168.0.105', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '退出成功', '2024-01-27 12:01:50');
INSERT INTO `sys_logininfor` VALUES (179, 'admin', '192.168.0.105', '内网IP', 'Mobile Safari', 'iOS 11 (iPhone)', '0', '登录成功', '2024-01-27 12:01:54');
INSERT INTO `sys_logininfor` VALUES (180, 'admin', '192.168.0.101', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '登录成功', '2024-01-27 12:38:55');
INSERT INTO `sys_logininfor` VALUES (181, 'admin', '192.168.0.101', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '退出成功', '2024-01-27 12:39:01');
INSERT INTO `sys_logininfor` VALUES (182, 'admin', '192.168.0.101', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '登录成功', '2024-01-27 12:39:06');
INSERT INTO `sys_logininfor` VALUES (183, 'admin', '192.168.0.101', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '登录成功', '2024-01-27 12:52:23');
INSERT INTO `sys_logininfor` VALUES (184, 'admin', '192.168.0.101', '内网IP', 'Apple WebKit', 'Mac OS X (iPhone)', '0', '登录成功', '2024-01-27 12:55:46');

-- ----------------------------
-- Table structure for sys_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_menu`;
CREATE TABLE `sys_menu`  (
  `menu_id` bigint NOT NULL AUTO_INCREMENT COMMENT '菜单ID',
  `menu_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '菜单名称',
  `parent_id` bigint NULL DEFAULT 0 COMMENT '父菜单ID',
  `order_num` int NULL DEFAULT 0 COMMENT '显示顺序',
  `path` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '路由地址',
  `component` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '组件路径',
  `query` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '路由参数',
  `is_frame` int NULL DEFAULT 1 COMMENT '是否为外链（0是 1否）',
  `is_cache` int NULL DEFAULT 0 COMMENT '是否缓存（0缓存 1不缓存）',
  `menu_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '菜单类型（M目录 C菜单 F按钮）',
  `visible` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '菜单状态（0显示 1隐藏）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '菜单状态（0正常 1停用）',
  `perms` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '权限标识',
  `icon` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '#' COMMENT '菜单图标',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '备注',
  PRIMARY KEY (`menu_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2046 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '菜单权限表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_menu
-- ----------------------------
INSERT INTO `sys_menu` VALUES (1, '系统管理', 0, 97, 'system', NULL, '', 1, 0, 'M', '0', '0', '', 'system', 'admin', '2024-01-08 23:45:26', 'admin', '2024-01-10 20:45:29', '系统管理目录');
INSERT INTO `sys_menu` VALUES (2, '系统监控', 0, 98, 'monitor', NULL, '', 1, 0, 'M', '0', '0', '', 'monitor', 'admin', '2024-01-08 23:45:26', 'admin', '2024-01-10 20:45:24', '系统监控目录');
INSERT INTO `sys_menu` VALUES (3, '系统工具', 0, 99, 'tool', NULL, '', 1, 0, 'M', '0', '0', '', 'tool', 'admin', '2024-01-08 23:45:26', 'admin', '2024-01-10 20:45:19', '系统工具目录');
INSERT INTO `sys_menu` VALUES (100, '用户管理', 1, 1, 'user', 'system/user/index', '', 1, 0, 'C', '0', '0', 'system:user:list', 'user', 'admin', '2024-01-08 23:45:26', '', NULL, '用户管理菜单');
INSERT INTO `sys_menu` VALUES (101, '角色管理', 1, 2, 'role', 'system/role/index', '', 1, 0, 'C', '0', '0', 'system:role:list', 'peoples', 'admin', '2024-01-08 23:45:26', '', NULL, '角色管理菜单');
INSERT INTO `sys_menu` VALUES (102, '菜单管理', 1, 3, 'menu', 'system/menu/index', '', 1, 0, 'C', '0', '0', 'system:menu:list', 'tree-table', 'admin', '2024-01-08 23:45:26', '', NULL, '菜单管理菜单');
INSERT INTO `sys_menu` VALUES (103, '部门管理', 1, 4, 'dept', 'system/dept/index', '', 1, 0, 'C', '0', '0', 'system:dept:list', 'tree', 'admin', '2024-01-08 23:45:26', '', NULL, '部门管理菜单');
INSERT INTO `sys_menu` VALUES (104, '岗位管理', 1, 5, 'post', 'system/post/index', '', 1, 0, 'C', '0', '0', 'system:post:list', 'post', 'admin', '2024-01-08 23:45:26', '', NULL, '岗位管理菜单');
INSERT INTO `sys_menu` VALUES (105, '字典管理', 1, 6, 'dict', 'system/dict/index', '', 1, 0, 'C', '0', '0', 'system:dict:list', 'dict', 'admin', '2024-01-08 23:45:26', '', NULL, '字典管理菜单');
INSERT INTO `sys_menu` VALUES (106, '参数设置', 1, 7, 'config', 'system/config/index', '', 1, 0, 'C', '0', '0', 'system:config:list', 'edit', 'admin', '2024-01-08 23:45:26', '', NULL, '参数设置菜单');
INSERT INTO `sys_menu` VALUES (107, '通知公告', 1, 8, 'notice', 'system/notice/index', '', 1, 0, 'C', '0', '0', 'system:notice:list', 'message', 'admin', '2024-01-08 23:45:26', '', NULL, '通知公告菜单');
INSERT INTO `sys_menu` VALUES (108, '日志管理', 1, 9, 'log', '', '', 1, 0, 'M', '0', '0', '', 'log', 'admin', '2024-01-08 23:45:26', '', NULL, '日志管理菜单');
INSERT INTO `sys_menu` VALUES (109, '在线用户', 2, 1, 'online', 'monitor/online/index', '', 1, 0, 'C', '0', '0', 'monitor:online:list', 'online', 'admin', '2024-01-08 23:45:26', '', NULL, '在线用户菜单');
INSERT INTO `sys_menu` VALUES (110, '定时任务', 2, 2, 'job', 'monitor/job/index', '', 1, 0, 'C', '0', '0', 'monitor:job:list', 'job', 'admin', '2024-01-08 23:45:26', '', NULL, '定时任务菜单');
INSERT INTO `sys_menu` VALUES (111, '数据监控', 2, 3, 'druid', 'monitor/druid/index', '', 1, 0, 'C', '0', '0', 'monitor:druid:list', 'druid', 'admin', '2024-01-08 23:45:26', '', NULL, '数据监控菜单');
INSERT INTO `sys_menu` VALUES (112, '服务监控', 2, 4, 'server', 'monitor/server/index', '', 1, 0, 'C', '0', '0', 'monitor:server:list', 'server', 'admin', '2024-01-08 23:45:26', '', NULL, '服务监控菜单');
INSERT INTO `sys_menu` VALUES (113, '缓存监控', 2, 5, 'cache', 'monitor/cache/index', '', 1, 0, 'C', '0', '0', 'monitor:cache:list', 'redis', 'admin', '2024-01-08 23:45:26', '', NULL, '缓存监控菜单');
INSERT INTO `sys_menu` VALUES (114, '缓存列表', 2, 6, 'cacheList', 'monitor/cache/list', '', 1, 0, 'C', '0', '0', 'monitor:cache:list', 'redis-list', 'admin', '2024-01-08 23:45:26', '', NULL, '缓存列表菜单');
INSERT INTO `sys_menu` VALUES (115, '表单构建', 3, 1, 'build', 'tool/build/index', '', 1, 0, 'C', '0', '0', 'tool:build:list', 'build', 'admin', '2024-01-08 23:45:26', '', NULL, '表单构建菜单');
INSERT INTO `sys_menu` VALUES (116, '代码生成', 3, 2, 'gen', 'tool/gen/index', '', 1, 0, 'C', '0', '0', 'tool:gen:list', 'code', 'admin', '2024-01-08 23:45:26', '', NULL, '代码生成菜单');
INSERT INTO `sys_menu` VALUES (117, '系统接口', 3, 3, 'swagger', 'tool/swagger/index', '', 1, 0, 'C', '0', '0', 'tool:swagger:list', 'swagger', 'admin', '2024-01-08 23:45:26', '', NULL, '系统接口菜单');
INSERT INTO `sys_menu` VALUES (500, '操作日志', 108, 1, 'operlog', 'monitor/operlog/index', '', 1, 0, 'C', '0', '0', 'monitor:operlog:list', 'form', 'admin', '2024-01-08 23:45:26', '', NULL, '操作日志菜单');
INSERT INTO `sys_menu` VALUES (501, '登录日志', 108, 2, 'logininfor', 'monitor/logininfor/index', '', 1, 0, 'C', '0', '0', 'monitor:logininfor:list', 'logininfor', 'admin', '2024-01-08 23:45:26', '', NULL, '登录日志菜单');
INSERT INTO `sys_menu` VALUES (1000, '用户查询', 100, 1, '', '', '', 1, 0, 'F', '0', '0', 'system:user:query', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1001, '用户新增', 100, 2, '', '', '', 1, 0, 'F', '0', '0', 'system:user:add', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1002, '用户修改', 100, 3, '', '', '', 1, 0, 'F', '0', '0', 'system:user:edit', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1003, '用户删除', 100, 4, '', '', '', 1, 0, 'F', '0', '0', 'system:user:remove', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1004, '用户导出', 100, 5, '', '', '', 1, 0, 'F', '0', '0', 'system:user:export', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1005, '用户导入', 100, 6, '', '', '', 1, 0, 'F', '0', '0', 'system:user:import', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1006, '重置密码', 100, 7, '', '', '', 1, 0, 'F', '0', '0', 'system:user:resetPwd', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1007, '角色查询', 101, 1, '', '', '', 1, 0, 'F', '0', '0', 'system:role:query', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1008, '角色新增', 101, 2, '', '', '', 1, 0, 'F', '0', '0', 'system:role:add', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1009, '角色修改', 101, 3, '', '', '', 1, 0, 'F', '0', '0', 'system:role:edit', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1010, '角色删除', 101, 4, '', '', '', 1, 0, 'F', '0', '0', 'system:role:remove', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1011, '角色导出', 101, 5, '', '', '', 1, 0, 'F', '0', '0', 'system:role:export', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1012, '菜单查询', 102, 1, '', '', '', 1, 0, 'F', '0', '0', 'system:menu:query', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1013, '菜单新增', 102, 2, '', '', '', 1, 0, 'F', '0', '0', 'system:menu:add', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1014, '菜单修改', 102, 3, '', '', '', 1, 0, 'F', '0', '0', 'system:menu:edit', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1015, '菜单删除', 102, 4, '', '', '', 1, 0, 'F', '0', '0', 'system:menu:remove', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1016, '部门查询', 103, 1, '', '', '', 1, 0, 'F', '0', '0', 'system:dept:query', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1017, '部门新增', 103, 2, '', '', '', 1, 0, 'F', '0', '0', 'system:dept:add', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1018, '部门修改', 103, 3, '', '', '', 1, 0, 'F', '0', '0', 'system:dept:edit', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1019, '部门删除', 103, 4, '', '', '', 1, 0, 'F', '0', '0', 'system:dept:remove', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1020, '岗位查询', 104, 1, '', '', '', 1, 0, 'F', '0', '0', 'system:post:query', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1021, '岗位新增', 104, 2, '', '', '', 1, 0, 'F', '0', '0', 'system:post:add', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1022, '岗位修改', 104, 3, '', '', '', 1, 0, 'F', '0', '0', 'system:post:edit', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1023, '岗位删除', 104, 4, '', '', '', 1, 0, 'F', '0', '0', 'system:post:remove', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1024, '岗位导出', 104, 5, '', '', '', 1, 0, 'F', '0', '0', 'system:post:export', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1025, '字典查询', 105, 1, '#', '', '', 1, 0, 'F', '0', '0', 'system:dict:query', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1026, '字典新增', 105, 2, '#', '', '', 1, 0, 'F', '0', '0', 'system:dict:add', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1027, '字典修改', 105, 3, '#', '', '', 1, 0, 'F', '0', '0', 'system:dict:edit', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1028, '字典删除', 105, 4, '#', '', '', 1, 0, 'F', '0', '0', 'system:dict:remove', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1029, '字典导出', 105, 5, '#', '', '', 1, 0, 'F', '0', '0', 'system:dict:export', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1030, '参数查询', 106, 1, '#', '', '', 1, 0, 'F', '0', '0', 'system:config:query', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1031, '参数新增', 106, 2, '#', '', '', 1, 0, 'F', '0', '0', 'system:config:add', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1032, '参数修改', 106, 3, '#', '', '', 1, 0, 'F', '0', '0', 'system:config:edit', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1033, '参数删除', 106, 4, '#', '', '', 1, 0, 'F', '0', '0', 'system:config:remove', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1034, '参数导出', 106, 5, '#', '', '', 1, 0, 'F', '0', '0', 'system:config:export', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1035, '公告查询', 107, 1, '#', '', '', 1, 0, 'F', '0', '0', 'system:notice:query', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1036, '公告新增', 107, 2, '#', '', '', 1, 0, 'F', '0', '0', 'system:notice:add', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1037, '公告修改', 107, 3, '#', '', '', 1, 0, 'F', '0', '0', 'system:notice:edit', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1038, '公告删除', 107, 4, '#', '', '', 1, 0, 'F', '0', '0', 'system:notice:remove', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1039, '操作查询', 500, 1, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:query', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1040, '操作删除', 500, 2, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:remove', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1041, '日志导出', 500, 3, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:export', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1042, '登录查询', 501, 1, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:query', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1043, '登录删除', 501, 2, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:remove', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1044, '日志导出', 501, 3, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:export', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1045, '账户解锁', 501, 4, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:unlock', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1046, '在线查询', 109, 1, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:online:query', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1047, '批量强退', 109, 2, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:online:batchLogout', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1048, '单条强退', 109, 3, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:online:forceLogout', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1049, '任务查询', 110, 1, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:job:query', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1050, '任务新增', 110, 2, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:job:add', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1051, '任务修改', 110, 3, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:job:edit', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1052, '任务删除', 110, 4, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:job:remove', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1053, '状态修改', 110, 5, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:job:changeStatus', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1054, '任务导出', 110, 6, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:job:export', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1055, '生成查询', 116, 1, '#', '', '', 1, 0, 'F', '0', '0', 'tool:gen:query', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1056, '生成修改', 116, 2, '#', '', '', 1, 0, 'F', '0', '0', 'tool:gen:edit', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1057, '生成删除', 116, 3, '#', '', '', 1, 0, 'F', '0', '0', 'tool:gen:remove', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1058, '导入代码', 116, 4, '#', '', '', 1, 0, 'F', '0', '0', 'tool:gen:import', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1059, '预览代码', 116, 5, '#', '', '', 1, 0, 'F', '0', '0', 'tool:gen:preview', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1060, '生成代码', 116, 6, '#', '', '', 1, 0, 'F', '0', '0', 'tool:gen:code', '#', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2000, '公司设置', 0, 1, 'company', NULL, NULL, 1, 0, 'M', '0', '0', NULL, 'form', 'admin', '2024-01-10 20:45:12', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2001, '产品管理', 0, 2, 'product', NULL, NULL, 1, 0, 'M', '0', '0', NULL, 'shopping', 'admin', '2024-01-10 20:46:13', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2002, '报价管理', 0, 3, 'quote', NULL, NULL, 1, 0, 'M', '0', '0', NULL, 'list', 'admin', '2024-01-10 20:47:03', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2003, '客户管理', 0, 4, 'customer', NULL, NULL, 1, 0, 'M', '0', '0', NULL, 'peoples', 'admin', '2024-01-10 20:48:38', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2004, '公司配置', 2000, 1, 'companyConfig', 'eng/companyConfig/index', NULL, 1, 0, 'C', '0', '0', 'eng:companyConfig:list', '#', 'admin', '2024-01-10 20:58:58', '', NULL, '公司配置菜单');
INSERT INTO `sys_menu` VALUES (2005, '公司配置查询', 2004, 1, '#', '', NULL, 1, 0, 'F', '0', '0', 'eng:companyConfig:query', '#', 'admin', '2024-01-10 20:58:58', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2006, '公司配置新增', 2004, 2, '#', '', NULL, 1, 0, 'F', '0', '0', 'eng:companyConfig:add', '#', 'admin', '2024-01-10 20:58:58', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2007, '公司配置修改', 2004, 3, '#', '', NULL, 1, 0, 'F', '0', '0', 'eng:companyConfig:edit', '#', 'admin', '2024-01-10 20:58:58', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2008, '公司配置删除', 2004, 4, '#', '', NULL, 1, 0, 'F', '0', '0', 'eng:companyConfig:remove', '#', 'admin', '2024-01-10 20:58:58', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2009, '公司配置导出', 2004, 5, '#', '', NULL, 1, 0, 'F', '0', '0', 'eng:companyConfig:export', '#', 'admin', '2024-01-10 20:58:58', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2010, '留言', 2003, 1, 'message', 'eng/message/index', NULL, 1, 0, 'C', '0', '0', 'eng:message:list', '#', 'admin', '2024-01-10 22:08:45', '', NULL, '留言菜单');
INSERT INTO `sys_menu` VALUES (2011, '留言查询', 2010, 1, '#', '', NULL, 1, 0, 'F', '0', '0', 'eng:message:query', '#', 'admin', '2024-01-10 22:08:45', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2012, '留言新增', 2010, 2, '#', '', NULL, 1, 0, 'F', '0', '0', 'eng:message:add', '#', 'admin', '2024-01-10 22:08:45', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2013, '留言修改', 2010, 3, '#', '', NULL, 1, 0, 'F', '0', '0', 'eng:message:edit', '#', 'admin', '2024-01-10 22:08:45', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2014, '留言删除', 2010, 4, '#', '', NULL, 1, 0, 'F', '0', '0', 'eng:message:remove', '#', 'admin', '2024-01-10 22:08:45', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2015, '留言导出', 2010, 5, '#', '', NULL, 1, 0, 'F', '0', '0', 'eng:message:export', '#', 'admin', '2024-01-10 22:08:45', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2016, '产品', 2001, 1, 'product', 'eng/product/index', NULL, 1, 0, 'C', '0', '0', 'eng:product:list', '#', 'admin', '2024-01-10 22:19:17', '', NULL, '产品菜单');
INSERT INTO `sys_menu` VALUES (2017, '产品查询', 2016, 1, '#', '', NULL, 1, 0, 'F', '0', '0', 'eng:product:query', '#', 'admin', '2024-01-10 22:19:17', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2018, '产品新增', 2016, 2, '#', '', NULL, 1, 0, 'F', '0', '0', 'eng:product:add', '#', 'admin', '2024-01-10 22:19:17', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2019, '产品修改', 2016, 3, '#', '', NULL, 1, 0, 'F', '0', '0', 'eng:product:edit', '#', 'admin', '2024-01-10 22:19:17', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2020, '产品删除', 2016, 4, '#', '', NULL, 1, 0, 'F', '0', '0', 'eng:product:remove', '#', 'admin', '2024-01-10 22:19:17', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2021, '产品导出', 2016, 5, '#', '', NULL, 1, 0, 'F', '0', '0', 'eng:product:export', '#', 'admin', '2024-01-10 22:19:17', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2022, '产品分类', 2001, 0, 'category', 'eng/category/index', NULL, 1, 0, 'C', '0', '0', 'eng:category:list', '#', 'admin', '2024-01-10 22:22:25', 'admin', '2024-01-13 12:34:37', '产品分类菜单');
INSERT INTO `sys_menu` VALUES (2023, '产品分类查询', 2022, 1, '#', '', NULL, 1, 0, 'F', '0', '0', 'eng:category:query', '#', 'admin', '2024-01-10 22:22:25', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2024, '产品分类新增', 2022, 2, '#', '', NULL, 1, 0, 'F', '0', '0', 'eng:category:add', '#', 'admin', '2024-01-10 22:22:25', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2025, '产品分类修改', 2022, 3, '#', '', NULL, 1, 0, 'F', '0', '0', 'eng:category:edit', '#', 'admin', '2024-01-10 22:22:25', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2026, '产品分类删除', 2022, 4, '#', '', NULL, 1, 0, 'F', '0', '0', 'eng:category:remove', '#', 'admin', '2024-01-10 22:22:25', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2027, '产品分类导出', 2022, 5, '#', '', NULL, 1, 0, 'F', '0', '0', 'eng:category:export', '#', 'admin', '2024-01-10 22:22:25', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2028, '收藏', 2001, 1, 'productCollect', 'eng/productCollect/index', NULL, 1, 0, 'C', '0', '1', 'eng:productCollect:list', '#', 'admin', '2024-01-10 22:32:28', 'admin', '2024-01-13 12:34:31', '收藏菜单');
INSERT INTO `sys_menu` VALUES (2029, '收藏查询', 2028, 1, '#', '', NULL, 1, 0, 'F', '0', '0', 'eng:productCollect:query', '#', 'admin', '2024-01-10 22:32:28', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2030, '收藏新增', 2028, 2, '#', '', NULL, 1, 0, 'F', '0', '0', 'eng:productCollect:add', '#', 'admin', '2024-01-10 22:32:28', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2031, '收藏修改', 2028, 3, '#', '', NULL, 1, 0, 'F', '0', '0', 'eng:productCollect:edit', '#', 'admin', '2024-01-10 22:32:28', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2032, '收藏删除', 2028, 4, '#', '', NULL, 1, 0, 'F', '0', '0', 'eng:productCollect:remove', '#', 'admin', '2024-01-10 22:32:28', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2033, '收藏导出', 2028, 5, '#', '', NULL, 1, 0, 'F', '0', '0', 'eng:productCollect:export', '#', 'admin', '2024-01-10 22:32:28', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2034, '报价', 2002, 1, 'quoteOrder', 'eng/quoteOrder/index', NULL, 1, 0, 'C', '0', '0', 'eng:quoteOrder:list', '#', 'admin', '2024-01-10 23:34:02', '', NULL, '报价菜单');
INSERT INTO `sys_menu` VALUES (2035, '报价查询', 2034, 1, '#', '', NULL, 1, 0, 'F', '0', '0', 'eng:quoteOrder:query', '#', 'admin', '2024-01-10 23:34:02', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2036, '报价新增', 2034, 2, '#', '', NULL, 1, 0, 'F', '0', '0', 'eng:quoteOrder:add', '#', 'admin', '2024-01-10 23:34:02', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2037, '报价修改', 2034, 3, '#', '', NULL, 1, 0, 'F', '0', '0', 'eng:quoteOrder:edit', '#', 'admin', '2024-01-10 23:34:02', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2038, '报价删除', 2034, 4, '#', '', NULL, 1, 0, 'F', '0', '0', 'eng:quoteOrder:remove', '#', 'admin', '2024-01-10 23:34:02', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2039, '报价导出', 2034, 5, '#', '', NULL, 1, 0, 'F', '0', '0', 'eng:quoteOrder:export', '#', 'admin', '2024-01-10 23:34:02', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2040, '评分', 2003, 1, 'score', 'eng/score/index', NULL, 1, 0, 'C', '0', '0', 'eng:score:list', '#', 'admin', '2024-01-10 23:40:30', '', NULL, '评分菜单');
INSERT INTO `sys_menu` VALUES (2041, '评分查询', 2040, 1, '#', '', NULL, 1, 0, 'F', '0', '0', 'eng:score:query', '#', 'admin', '2024-01-10 23:40:30', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2042, '评分新增', 2040, 2, '#', '', NULL, 1, 0, 'F', '0', '0', 'eng:score:add', '#', 'admin', '2024-01-10 23:40:30', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2043, '评分修改', 2040, 3, '#', '', NULL, 1, 0, 'F', '0', '0', 'eng:score:edit', '#', 'admin', '2024-01-10 23:40:30', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2044, '评分删除', 2040, 4, '#', '', NULL, 1, 0, 'F', '0', '0', 'eng:score:remove', '#', 'admin', '2024-01-10 23:40:30', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2045, '评分导出', 2040, 5, '#', '', NULL, 1, 0, 'F', '0', '0', 'eng:score:export', '#', 'admin', '2024-01-10 23:40:30', '', NULL, '');

-- ----------------------------
-- Table structure for sys_notice
-- ----------------------------
DROP TABLE IF EXISTS `sys_notice`;
CREATE TABLE `sys_notice`  (
  `notice_id` int NOT NULL AUTO_INCREMENT COMMENT '公告ID',
  `notice_title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '公告标题',
  `notice_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '公告类型（1通知 2公告）',
  `notice_content` longblob NULL COMMENT '公告内容',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '公告状态（0正常 1关闭）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`notice_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '通知公告表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_notice
-- ----------------------------
INSERT INTO `sys_notice` VALUES (1, '温馨提醒：2018-07-01 若依新版本发布啦', '2', 0xE696B0E78988E69CACE58685E5AEB9, '0', 'admin', '2024-01-08 23:45:26', '', NULL, '管理员');
INSERT INTO `sys_notice` VALUES (2, '维护通知：2018-07-01 若依系统凌晨维护', '1', 0xE7BBB4E68AA4E58685E5AEB9, '0', 'admin', '2024-01-08 23:45:26', '', NULL, '管理员');

-- ----------------------------
-- Table structure for sys_oper_log
-- ----------------------------
DROP TABLE IF EXISTS `sys_oper_log`;
CREATE TABLE `sys_oper_log`  (
  `oper_id` bigint NOT NULL AUTO_INCREMENT COMMENT '日志主键',
  `title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '模块标题',
  `business_type` int NULL DEFAULT 0 COMMENT '业务类型（0其它 1新增 2修改 3删除）',
  `method` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '方法名称',
  `request_method` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '请求方式',
  `operator_type` int NULL DEFAULT 0 COMMENT '操作类别（0其它 1后台用户 2手机端用户）',
  `oper_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '操作人员',
  `dept_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '部门名称',
  `oper_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '请求URL',
  `oper_ip` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '主机地址',
  `oper_location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '操作地点',
  `oper_param` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '请求参数',
  `json_result` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '返回参数',
  `status` int NULL DEFAULT 0 COMMENT '操作状态（0正常 1异常）',
  `error_msg` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '错误消息',
  `oper_time` datetime NULL DEFAULT NULL COMMENT '操作时间',
  `cost_time` bigint NULL DEFAULT 0 COMMENT '消耗时间',
  PRIMARY KEY (`oper_id`) USING BTREE,
  INDEX `idx_sys_oper_log_bt`(`business_type` ASC) USING BTREE,
  INDEX `idx_sys_oper_log_s`(`status` ASC) USING BTREE,
  INDEX `idx_sys_oper_log_ot`(`oper_time` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 197 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '操作日志记录' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_oper_log
-- ----------------------------
INSERT INTO `sys_oper_log` VALUES (100, '角色管理', 2, 'com.ruoyi.web.controller.system.SysRoleController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/role', '127.0.0.1', '内网IP', '{\"admin\":false,\"createTime\":\"2024-01-08 23:45:26\",\"dataScope\":\"2\",\"delFlag\":\"0\",\"deptCheckStrictly\":true,\"flag\":false,\"menuCheckStrictly\":true,\"menuIds\":[1,100,1000,1001,1002,1003,1004,1005,1006,101,1007,1008,1009,1010,1011,102,1012,1013,1014,1015,103,1016,1017,1018,1019,104,1020,1021,1022,1023,1024,105,1025,1026,1027,1028,1029,106,1030,1031,1032,1033,1034,107,1035,1036,1037,1038,108,500,1039,1040,1041,501,1042,1043,1044,1045,2,109,1046,1047,1048,110,1049,1050,1051,1052,1053,1054,111,112,113,114,3,115,116,1055,1056,1057,1058,1059,1060,117],\"params\":{},\"remark\":\"普通角色\",\"roleId\":2,\"roleKey\":\"common\",\"roleName\":\"普通角色\",\"roleSort\":2,\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-09 00:10:11', 93);
INSERT INTO `sys_oper_log` VALUES (101, '菜单管理', 3, 'com.ruoyi.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/4', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-09 00:10:21', 12);
INSERT INTO `sys_oper_log` VALUES (102, '代码生成', 6, 'com.ruoyi.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"en_score,en_message,en_quote_order,en_product_collect,en_product,en_product_category,en_company_config\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-10 20:35:49', 355);
INSERT INTO `sys_oper_log` VALUES (103, '代码生成', 6, 'com.ruoyi.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"en_score,en_message,en_quote_order,en_product_collect,en_product,en_product_category,en_company_config\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-10 20:39:21', 337);
INSERT INTO `sys_oper_log` VALUES (104, '菜单管理', 1, 'com.ruoyi.web.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"createBy\":\"admin\",\"icon\":\"form\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuName\":\"公司设置\",\"menuType\":\"M\",\"orderNum\":1,\"params\":{},\"parentId\":0,\"path\":\"company\",\"status\":\"0\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-10 20:45:12', 16);
INSERT INTO `sys_oper_log` VALUES (105, '菜单管理', 2, 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"createTime\":\"2024-01-08 23:45:26\",\"icon\":\"tool\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":3,\"menuName\":\"系统工具\",\"menuType\":\"M\",\"orderNum\":99,\"params\":{},\"parentId\":0,\"path\":\"tool\",\"perms\":\"\",\"query\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-10 20:45:19', 29);
INSERT INTO `sys_oper_log` VALUES (106, '菜单管理', 2, 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"createTime\":\"2024-01-08 23:45:26\",\"icon\":\"monitor\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2,\"menuName\":\"系统监控\",\"menuType\":\"M\",\"orderNum\":98,\"params\":{},\"parentId\":0,\"path\":\"monitor\",\"perms\":\"\",\"query\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-10 20:45:24', 18);
INSERT INTO `sys_oper_log` VALUES (107, '菜单管理', 2, 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"createTime\":\"2024-01-08 23:45:26\",\"icon\":\"system\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":1,\"menuName\":\"系统管理\",\"menuType\":\"M\",\"orderNum\":97,\"params\":{},\"parentId\":0,\"path\":\"system\",\"perms\":\"\",\"query\":\"\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-10 20:45:29', 9);
INSERT INTO `sys_oper_log` VALUES (108, '菜单管理', 1, 'com.ruoyi.web.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"createBy\":\"admin\",\"icon\":\"shopping\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuName\":\"产品管理\",\"menuType\":\"M\",\"orderNum\":2,\"params\":{},\"parentId\":0,\"path\":\"product\",\"status\":\"0\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-10 20:46:13', 9);
INSERT INTO `sys_oper_log` VALUES (109, '菜单管理', 1, 'com.ruoyi.web.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"createBy\":\"admin\",\"icon\":\"list\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuName\":\"报价管理\",\"menuType\":\"M\",\"orderNum\":3,\"params\":{},\"parentId\":0,\"path\":\"quote\",\"status\":\"0\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-10 20:47:03', 8);
INSERT INTO `sys_oper_log` VALUES (110, '菜单管理', 1, 'com.ruoyi.web.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"createBy\":\"admin\",\"icon\":\"peoples\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuName\":\"客户管理\",\"menuType\":\"M\",\"orderNum\":4,\"params\":{},\"parentId\":0,\"path\":\"customer\",\"status\":\"0\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-10 20:48:38', 9);
INSERT INTO `sys_oper_log` VALUES (111, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"companyConfig\",\"className\":\"CompanyConfig\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"主键id\",\"columnId\":1,\"columnName\":\"id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2024-01-10 20:39:21\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Name\",\"columnComment\":\"名称\",\"columnId\":2,\"columnName\":\"name\",\"columnType\":\"varchar(64)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-10 20:39:21\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"0\",\"isPk\":\"0\",\"isQuery\":\"0\",\"isRequired\":\"1\",\"javaField\":\"name\",\"javaType\":\"String\",\"list\":false,\"params\":{},\"pk\":false,\"query\":false,\"queryType\":\"LIKE\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Logo\",\"columnComment\":\"logo\",\"columnId\":3,\"columnName\":\"logo\",\"columnType\":\"varchar(64)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-10 20:39:21\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"imageUpload\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"0\",\"isPk\":\"0\",\"isQuery\":\"0\",\"isRequired\":\"1\",\"javaField\":\"logo\",\"javaType\":\"String\",\"list\":false,\"params\":{},\"pk\":false,\"query\":false,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Cover\",\"columnComment\":\"封面\",\"columnId\":4,\"columnName\":\"cover\",\"columnType\":\"varchar(64)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-10 20:39:21\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"imageUpload\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"0\",\"isPk\":\"0\",\"isQuery\":\"0\",\"isRequired\":\"1\",\"javaField\":\"cover\",\"', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-10 20:52:20', 91);
INSERT INTO `sys_oper_log` VALUES (112, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"en_company_config\"}', NULL, 0, NULL, '2024-01-10 20:57:39', 122);
INSERT INTO `sys_oper_log` VALUES (113, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"message\",\"className\":\"Message\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"主键id\",\"columnId\":17,\"columnName\":\"id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2024-01-10 20:39:21\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":2,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"UserId\",\"columnComment\":\"用户id\",\"columnId\":18,\"columnName\":\"user_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2024-01-10 20:39:21\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"0\",\"isRequired\":\"0\",\"javaField\":\"userId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":2,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"FirstName\",\"columnComment\":\"名字\",\"columnId\":19,\"columnName\":\"first_name\",\"columnType\":\"varchar(64)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-10 20:39:21\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"firstName\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":2,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"LastName\",\"columnComment\":\"姓\",\"columnId\":20,\"columnName\":\"last_name\",\"columnType\":\"varchar(64)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-10 20:39:21\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"lastName', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-10 22:06:34', 104);
INSERT INTO `sys_oper_log` VALUES (114, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"en_message\"}', NULL, 0, NULL, '2024-01-10 22:06:43', 254);
INSERT INTO `sys_oper_log` VALUES (115, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"product\",\"className\":\"Product\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"主键id\",\"columnId\":28,\"columnName\":\"id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2024-01-10 20:39:21\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":3,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"CategoryId\",\"columnComment\":\"分类id\",\"columnId\":29,\"columnName\":\"category_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2024-01-10 20:39:21\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"categoryId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":3,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Title\",\"columnComment\":\"标题\",\"columnId\":30,\"columnName\":\"title\",\"columnType\":\"varchar(64)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-10 20:39:21\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"title\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":3,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Subtitle\",\"columnComment\":\"副标题\",\"columnId\":31,\"columnName\":\"subtitle\",\"columnType\":\"varchar(64)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-10 20:39:21\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"0\",\"isRequired\":\"1\",\"javaField\":\"subtitle\",\"j', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-10 22:15:26', 85);
INSERT INTO `sys_oper_log` VALUES (116, '字典类型', 1, 'com.ruoyi.web.controller.system.SysDictTypeController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/type', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"dictName\":\"是否首页展示\",\"dictType\":\"show_index\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-10 22:15:44', 13);
INSERT INTO `sys_oper_log` VALUES (117, '字典数据', 1, 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"否 \",\"dictSort\":0,\"dictType\":\"show_index\",\"dictValue\":\"0\",\"listClass\":\"danger\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-10 22:16:14', 10);
INSERT INTO `sys_oper_log` VALUES (118, '字典数据', 1, 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"是\",\"dictSort\":1,\"dictType\":\"show_index\",\"dictValue\":\"1\",\"listClass\":\"success\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-10 22:16:53', 11);
INSERT INTO `sys_oper_log` VALUES (119, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"product\",\"className\":\"Product\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"主键id\",\"columnId\":28,\"columnName\":\"id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2024-01-10 20:39:21\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":3,\"updateBy\":\"\",\"updateTime\":\"2024-01-10 22:15:26\",\"usableColumn\":false},{\"capJavaField\":\"CategoryId\",\"columnComment\":\"分类id\",\"columnId\":29,\"columnName\":\"category_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2024-01-10 20:39:21\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"categoryId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":3,\"updateBy\":\"\",\"updateTime\":\"2024-01-10 22:15:26\",\"usableColumn\":false},{\"capJavaField\":\"Title\",\"columnComment\":\"标题\",\"columnId\":30,\"columnName\":\"title\",\"columnType\":\"varchar(64)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-10 20:39:21\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"title\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":3,\"updateBy\":\"\",\"updateTime\":\"2024-01-10 22:15:26\",\"usableColumn\":false},{\"capJavaField\":\"Subtitle\",\"columnComment\":\"副标题\",\"columnId\":31,\"columnName\":\"subtitle\",\"columnType\":\"varchar(64)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-10 20:39:21\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncre', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-10 22:17:57', 66);
INSERT INTO `sys_oper_log` VALUES (120, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"en_product\"}', NULL, 0, NULL, '2024-01-10 22:18:03', 105);
INSERT INTO `sys_oper_log` VALUES (121, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"category\",\"className\":\"ProductCategory\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"主键id\",\"columnId\":42,\"columnName\":\"id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2024-01-10 20:39:21\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":4,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Name\",\"columnComment\":\"名称\",\"columnId\":43,\"columnName\":\"name\",\"columnType\":\"varchar(64)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-10 20:39:21\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"name\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":4,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Cover\",\"columnComment\":\"封面\",\"columnId\":44,\"columnName\":\"cover\",\"columnType\":\"varchar(64)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-10 20:39:21\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"imageUpload\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"0\",\"isRequired\":\"1\",\"javaField\":\"cover\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":false,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":4,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"ShowIndex\",\"columnComment\":\"是否首页展示（0否 1是）\",\"columnId\":45,\"columnName\":\"show_index\",\"columnType\":\"char(1)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-10 20:39:21\",\"dictType\":\"show_index\",\"edit\":true,\"htmlType\":\"radio\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"0\",\"isRequired\":\"1\",\"j', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-10 22:21:35', 60);
INSERT INTO `sys_oper_log` VALUES (122, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"en_product_category\"}', NULL, 0, NULL, '2024-01-10 22:21:38', 83);
INSERT INTO `sys_oper_log` VALUES (123, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"product\",\"className\":\"Product\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"主键id\",\"columnId\":28,\"columnName\":\"id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2024-01-10 20:39:21\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":3,\"updateBy\":\"\",\"updateTime\":\"2024-01-10 22:17:57\",\"usableColumn\":false},{\"capJavaField\":\"CategoryId\",\"columnComment\":\"分类id\",\"columnId\":29,\"columnName\":\"category_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2024-01-10 20:39:21\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"categoryId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":3,\"updateBy\":\"\",\"updateTime\":\"2024-01-10 22:17:57\",\"usableColumn\":false},{\"capJavaField\":\"Title\",\"columnComment\":\"标题\",\"columnId\":30,\"columnName\":\"title\",\"columnType\":\"varchar(64)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-10 20:39:21\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"title\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":3,\"updateBy\":\"\",\"updateTime\":\"2024-01-10 22:17:57\",\"usableColumn\":false},{\"capJavaField\":\"Subtitle\",\"columnComment\":\"副标题\",\"columnId\":31,\"columnName\":\"subtitle\",\"columnType\":\"varchar(64)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-10 20:39:21\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncre', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-10 22:21:52', 62);
INSERT INTO `sys_oper_log` VALUES (124, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"en_product\"}', NULL, 0, NULL, '2024-01-10 22:21:57', 110);
INSERT INTO `sys_oper_log` VALUES (125, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"productCollect\",\"className\":\"ProductCollect\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"主键id\",\"columnId\":50,\"columnName\":\"id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2024-01-10 20:39:21\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":5,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"UserId\",\"columnComment\":\"用户id\",\"columnId\":51,\"columnName\":\"user_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2024-01-10 20:39:21\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"0\",\"isRequired\":\"1\",\"javaField\":\"userId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":false,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":5,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"ProductId\",\"columnComment\":\"产品id\",\"columnId\":52,\"columnName\":\"product_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2024-01-10 20:39:21\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"0\",\"isRequired\":\"1\",\"javaField\":\"productId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":false,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":5,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"CreateBy\",\"columnComment\":\"创建者\",\"columnId\":53,\"columnName\":\"create_by\",\"columnType\":\"varchar(64)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-10 20:39:21\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":false,\"insert\":false,\"isIncrement\":\"0\",\"isInsert\":\"0\",\"isPk\":\"0\",\"isRequired\":\"0\",\"javaField\":\"createBy\",\"javaType\":\"String\",\"list\":', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-10 22:30:23', 209);
INSERT INTO `sys_oper_log` VALUES (126, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"en_product_collect\"}', NULL, 0, NULL, '2024-01-10 22:32:04', 257);
INSERT INTO `sys_oper_log` VALUES (127, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"quoteOrder\",\"className\":\"QuoteOrder\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"主键id\",\"columnId\":58,\"columnName\":\"id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2024-01-10 20:39:21\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":6,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"UserId\",\"columnComment\":\"用户id\",\"columnId\":59,\"columnName\":\"user_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2024-01-10 20:39:21\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"0\",\"isRequired\":\"1\",\"javaField\":\"userId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":false,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":6,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"CategoryId\",\"columnComment\":\"分类id\",\"columnId\":60,\"columnName\":\"category_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2024-01-10 20:39:21\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"categoryId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":6,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"ProductId\",\"columnComment\":\"产品id(多个逗号分隔)\",\"columnId\":61,\"columnName\":\"product_id\",\"columnType\":\"varchar(64)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-10 20:39:21\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"0\",\"isRequired\":\"1\",\"javaF', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-10 22:36:21', 83);
INSERT INTO `sys_oper_log` VALUES (128, '字典类型', 1, 'com.ruoyi.web.controller.system.SysDictTypeController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/type', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"dictName\":\"装修预算\",\"dictType\":\"decoration_price\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-10 22:36:50', 12);
INSERT INTO `sys_oper_log` VALUES (129, '字典数据', 1, 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"0-5萬\",\"dictSort\":0,\"dictType\":\"decoration_price\",\"dictValue\":\"0\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-10 22:38:38', 15);
INSERT INTO `sys_oper_log` VALUES (130, '字典数据', 1, 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"10-20萬\",\"dictSort\":1,\"dictType\":\"decoration_price\",\"dictValue\":\"1\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-10 23:31:37', 9);
INSERT INTO `sys_oper_log` VALUES (131, '字典数据', 1, 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"20-25萬\",\"dictSort\":2,\"dictType\":\"decoration_price\",\"dictValue\":\"2\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-10 23:31:49', 27);
INSERT INTO `sys_oper_log` VALUES (132, '字典数据', 1, 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"30-35萬\",\"dictSort\":3,\"dictType\":\"decoration_price\",\"dictValue\":\"3\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-10 23:32:03', 10);
INSERT INTO `sys_oper_log` VALUES (133, '字典数据', 1, 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"50萬以上\",\"dictSort\":4,\"dictType\":\"decoration_price\",\"dictValue\":\"4\",\"listClass\":\"default\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-10 23:32:20', 10);
INSERT INTO `sys_oper_log` VALUES (134, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"quoteOrder\",\"className\":\"QuoteOrder\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"主键id\",\"columnId\":58,\"columnName\":\"id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2024-01-10 20:39:21\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":6,\"updateBy\":\"\",\"updateTime\":\"2024-01-10 22:36:21\",\"usableColumn\":false},{\"capJavaField\":\"UserId\",\"columnComment\":\"用户id\",\"columnId\":59,\"columnName\":\"user_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2024-01-10 20:39:21\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"0\",\"isRequired\":\"1\",\"javaField\":\"userId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":false,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":6,\"updateBy\":\"\",\"updateTime\":\"2024-01-10 22:36:21\",\"usableColumn\":false},{\"capJavaField\":\"CategoryId\",\"columnComment\":\"分类id\",\"columnId\":60,\"columnName\":\"category_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2024-01-10 20:39:21\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"categoryId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":6,\"updateBy\":\"\",\"updateTime\":\"2024-01-10 22:36:21\",\"usableColumn\":false},{\"capJavaField\":\"ProductId\",\"columnComment\":\"产品id(多个逗号分隔)\",\"columnId\":61,\"columnName\":\"product_id\",\"columnType\":\"varchar(64)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-10 20:39:21\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"i', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-10 23:33:00', 59);
INSERT INTO `sys_oper_log` VALUES (135, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"en_quote_order\"}', NULL, 0, NULL, '2024-01-10 23:33:03', 115);
INSERT INTO `sys_oper_log` VALUES (136, '代码生成', 2, 'com.ruoyi.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"score\",\"className\":\"Score\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"主键id\",\"columnId\":72,\"columnName\":\"id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2024-01-10 20:39:21\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":7,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"UserId\",\"columnComment\":\"用户id\",\"columnId\":73,\"columnName\":\"user_id\",\"columnType\":\"bigint\",\"createBy\":\"admin\",\"createTime\":\"2024-01-10 20:39:21\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"0\",\"isRequired\":\"1\",\"javaField\":\"userId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":false,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":7,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Name\",\"columnComment\":\"名字\",\"columnId\":74,\"columnName\":\"name\",\"columnType\":\"varchar(64)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-10 20:39:21\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"name\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":7,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Avatar\",\"columnComment\":\"头像地址\",\"columnId\":75,\"columnName\":\"avatar\",\"columnType\":\"varchar(100)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-10 20:39:21\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"imageUpload\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"0\",\"isRequired\":\"1\",\"javaField\":\"avatar\",\"javaType\":\"Stri', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-10 23:39:53', 52);
INSERT INTO `sys_oper_log` VALUES (137, '代码生成', 8, 'com.ruoyi.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"en_score\"}', NULL, 0, NULL, '2024-01-10 23:39:55', 91);
INSERT INTO `sys_oper_log` VALUES (138, '公司配置', 1, 'com.ruoyi.eng.controller.CompanyConfigController.add()', 'POST', 1, 'admin', '研发部门', '/eng/companyConfig', '127.0.0.1', '内网IP', '{\"address\":\"尖沙咀柯士甸路25號 永利大樓 2/F A室\",\"businessHours\":\"2024-01-12\",\"carousel\":\"/profile/upload/2024/01/12/carousel1_20240112182218A003.jpg,/profile/upload/2024/01/12/carousel2_20240112182222A004.png\",\"cover\":\"/profile/upload/2024/01/12/cover_20240112182214A002.png\",\"createTime\":\"2024-01-12 18:27:42\",\"email\":\"info@30eng.com.hk\",\"id\":1,\"intro\":\"<p><strong>關於叁拾工程</strong></p><p>我們是專科專業工程團隊, 主要業務為:</p><p><br></p><p>1. NeatRoot 品牌無土植物綠化系統</p><p>2. 實木/複合木地板</p><p>3. 戶外防水木地板</p><p>4. 木地板清潔翻新及打磨工程</p>\",\"lat\":22.30,\"lng\":114.18,\"logo\":\"/profile/upload/2024/01/12/logo_20240112182207A001.png\",\"name\":\"叁拾工程有限公司\",\"params\":{},\"phone\":\"9519-3556\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-12 18:27:43', 30);
INSERT INTO `sys_oper_log` VALUES (139, '公司配置', 2, 'com.ruoyi.eng.controller.CompanyConfigController.edit()', 'PUT', 1, 'admin', '研发部门', '/eng/companyConfig', '127.0.0.1', '内网IP', '{\"address\":\"尖沙咀柯士甸路25號 永利大樓 2/F A室\",\"businessHours\":\"9-6pm\",\"carousel\":\"/profile/upload/2024/01/12/carousel1_20240112182218A003.jpg,/profile/upload/2024/01/12/carousel2_20240112182222A004.png\",\"cover\":\"/profile/upload/2024/01/12/cover_20240112182214A002.png\",\"createBy\":\"\",\"createTime\":\"2024-01-12 18:27:43\",\"email\":\"info@30eng.com.hk\",\"id\":1,\"intro\":\"<p><strong>關於叁拾工程</strong></p><p>我們是專科專業工程團隊, 主要業務為:</p><p><br></p><p>1. NeatRoot 品牌無土植物綠化系統</p><p>2. 實木/複合木地板</p><p>3. 戶外防水木地板</p><p>4. 木地板清潔翻新及打磨工程</p>\",\"lat\":22.33,\"lng\":114.18,\"logo\":\"/profile/upload/2024/01/12/logo_20240112182207A001.png\",\"name\":\"叁拾工程有限公司\",\"params\":{},\"phone\":\"9519-3556\",\"updateBy\":\"\",\"updateTime\":\"2024-01-12 18:33:31\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-12 18:33:31', 12);
INSERT INTO `sys_oper_log` VALUES (140, '公司配置', 2, 'com.ruoyi.eng.controller.CompanyConfigController.edit()', 'PUT', 1, 'admin', '研发部门', '/eng/companyConfig', '127.0.0.1', '内网IP', '{\"address\":\"尖沙咀柯士甸路25號 永利大樓 2/F A室\",\"businessHours\":\"9-6pm\",\"carousel\":\"/profile/upload/2024/01/12/carousel1_20240112182218A003.jpg,/profile/upload/2024/01/12/carousel2_20240112182222A004.png\",\"cover\":\"/profile/upload/2024/01/12/cover_20240112182214A002.png\",\"createBy\":\"\",\"createTime\":\"2024-01-12 18:27:43\",\"email\":\"info@30eng.com.hk\",\"id\":1,\"intro\":\"<p><strong>關於叁拾工程</strong></p><p>我們是專科專業工程團隊, 主要業務為:</p><p><br></p><p>1. NeatRoot 品牌無土植物綠化系統</p><p>2. 實木/複合木地板</p><p>3. 戶外防水木地板</p><p>4. 木地板清潔翻新及打磨工程</p>\",\"lat\":22.3,\"lng\":114.18,\"logo\":\"/profile/upload/2024/01/12/logo_20240112182207A001.png\",\"name\":\"叁拾工程有限公司\",\"params\":{},\"phone\":\"9519-3556\",\"updateBy\":\"\",\"updateTime\":\"2024-01-12 18:33:39\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-12 18:33:39', 19);
INSERT INTO `sys_oper_log` VALUES (141, '产品分类', 1, 'com.ruoyi.eng.controller.ProductCategoryController.add()', 'POST', 1, 'admin', '研发部门', '/eng/category', '127.0.0.1', '内网IP', '{\"cover\":\"/profile/upload/2024/01/12/category1_20240112192410A005.png\",\"createTime\":\"2024-01-12 19:24:13\",\"id\":1,\"name\":\"室内地板\",\"params\":{},\"showIndex\":\"1\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-12 19:24:13', 13);
INSERT INTO `sys_oper_log` VALUES (142, '产品分类', 1, 'com.ruoyi.eng.controller.ProductCategoryController.add()', 'POST', 1, 'admin', '研发部门', '/eng/category', '127.0.0.1', '内网IP', '{\"cover\":\"/profile/upload/2024/01/12/category2_20240112192444A006.png\",\"createTime\":\"2024-01-12 19:24:46\",\"id\":2,\"name\":\"戶外木地板\",\"params\":{},\"showIndex\":\"1\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-12 19:24:46', 6);
INSERT INTO `sys_oper_log` VALUES (143, '产品分类', 1, 'com.ruoyi.eng.controller.ProductCategoryController.add()', 'POST', 1, 'admin', '研发部门', '/eng/category', '127.0.0.1', '内网IP', '{\"cover\":\"/profile/upload/2024/01/12/category3_20240112192458A007.png\",\"createTime\":\"2024-01-12 19:25:00\",\"id\":3,\"name\":\"無土綠化\",\"params\":{},\"showIndex\":\"1\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-12 19:25:00', 6);
INSERT INTO `sys_oper_log` VALUES (144, '产品', 1, 'com.ruoyi.eng.controller.ProductController.add()', 'POST', 1, 'admin', '研发部门', '/eng/product', '127.0.0.1', '内网IP', '{\"categoryId\":1,\"cover\":\"/profile/upload/2024/01/13/image (5)_20240113120948A003.png\",\"createTime\":\"2024-01-13 12:10:08\",\"detail\":\"<p><img src=\\\"/dev-api/profile/upload/2024/01/13/product1_20240113120857A001.jpg\\\"></p><p class=\\\"ql-align-center\\\"><strong>室內地板</strong></p><p class=\\\"ql-align-center\\\">地板是室內裝修的其中一個最重要元素，選擇一個最適合家居的地板，不僅能提高室內的美觀度，還會影響到您和家人在日常生活中的舒適度。而在選擇地板時，必須考慮價錢、材料、安裝方法等特點，衡量各種地板的優、缺點，方能選擇一種最合適您家居環境的地板。本文將整理各種地板的價錢、優點、缺點等資料，助您比較不同地板的分別，輕鬆選擇最合乎您家居需要的地板。</p><p><img src=\\\"/dev-api/profile/upload/2024/01/13/carousel2_20240113120911A002.png\\\"></p><p class=\\\"ql-align-center\\\"><strong>戶外木地板產品</strong></p><p class=\\\"ql-align-center\\\">我們提供的木塑地板、重竹地板和柚木地板和菠蘿格木地板，是耐用穩定的(有檢測報告)，而戶外木支架選用堅固、不易生鏽(有證書)的鉛水通、6063-T5鋁通，可使用超過5年</p><p><br></p>\",\"id\":1,\"intro\":\"獨特表面處理技術，防滑性能優異，美觀自然，ASA外層包裹，質感接近實木，18款顏色\",\"params\":{},\"showIndex\":\"1\",\"size\":\"453呎\",\"subtitle\":\"超耐磨木地板\",\"title\":\"室內木地板\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-13 12:10:08', 48);
INSERT INTO `sys_oper_log` VALUES (145, '产品', 2, 'com.ruoyi.eng.controller.ProductController.edit()', 'PUT', 1, 'admin', '研发部门', '/eng/product', '127.0.0.1', '内网IP', '{\"categoryId\":1,\"cover\":\"/profile/upload/2024/01/13/image (5)_20240113120948A003.png\",\"createBy\":\"\",\"createTime\":\"2024-01-13 12:10:09\",\"delFlag\":\"0\",\"detail\":\"<p><img src=\\\"/dev-api/profile/upload/2024/01/13/product1_20240113120857A001.jpg\\\"></p><p class=\\\"ql-align-center\\\"><strong>室內地板</strong></p><p class=\\\"ql-align-center\\\">地板是室內裝修的其中一個最重要元素，選擇一個最適合家居的地板，不僅能提高室內的美觀度，還會影響到您和家人在日常生活中的舒適度。而在選擇地板時，必須考慮價錢、材料、安裝方法等特點，衡量各種地板的優、缺點，方能選擇一種最合適您家居環境的地板。本文將整理各種地板的價錢、優點、缺點等資料，助您比較不同地板的分別，輕鬆選擇最合乎您家居需要的地板。</p>\",\"id\":1,\"intro\":\"獨特表面處理技術，防滑性能優異，美觀自然，ASA外層包裹，質感接近實木，18款顏色\",\"params\":{},\"showIndex\":\"1\",\"size\":\"453呎\",\"subtitle\":\"超耐磨木地板\",\"title\":\"室內木地板\",\"updateBy\":\"\",\"updateTime\":\"2024-01-13 12:14:40\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-13 12:14:41', 46);
INSERT INTO `sys_oper_log` VALUES (146, '产品', 2, 'com.ruoyi.eng.controller.ProductController.edit()', 'PUT', 1, 'admin', '研发部门', '/eng/product', '127.0.0.1', '内网IP', '{\"categoryId\":2,\"cover\":\"/profile/upload/2024/01/13/image (4)_20240113121524A001.png\",\"createBy\":\"\",\"createTime\":\"2024-01-13 12:10:09\",\"delFlag\":\"0\",\"detail\":\"<p><img src=\\\"/dev-api/profile/upload/2024/01/13/carousel2_20240113120911A002.png\\\"></p><p class=\\\"ql-align-center\\\"><strong>戶外木地板產品</strong></p><p class=\\\"ql-align-center\\\">我們提供的木塑地板、重竹地板和柚木地板和菠蘿格木地板，是耐用穩定的(有檢測報告)，而戶外木支架選用堅固、不易生鏽(有證書)的鉛水通、6063-T5鋁通，可使用超過5年</p>\",\"id\":2,\"intro\":\"獨特表面處理技術，防滑性能優異，美觀自然，ASA外層包裹，質感接近實木，18款顏色\",\"params\":{},\"showIndex\":\"1\",\"size\":\"700呎\",\"subtitle\":\"超耐磨木地板\",\"title\":\"戶外木地板\",\"updateBy\":\"\",\"updateTime\":\"2024-01-13 12:15:26\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-13 12:15:26', 17);
INSERT INTO `sys_oper_log` VALUES (147, '产品', 2, 'com.ruoyi.eng.controller.ProductController.edit()', 'PUT', 1, 'admin', '研发部门', '/eng/product', '127.0.0.1', '内网IP', '{\"categoryId\":1,\"cover\":\"/profile/upload/2024/01/13/Image 4 - copy 1_20240113121748A002.jpg\",\"createBy\":\"\",\"createTime\":\"2024-01-13 12:10:09\",\"delFlag\":\"0\",\"detail\":\"<p><img src=\\\"/dev-api/profile/upload/2024/01/13/product1_20240113120857A001.jpg\\\"></p><p class=\\\"ql-align-center\\\"><strong>室內地板</strong></p><p class=\\\"ql-align-center\\\">地板是室內裝修的其中一個最重要元素，選擇一個最適合家居的地板，不僅能提高室內的美觀度，還會影響到您和家人在日常生活中的舒適度。而在選擇地板時，必須考慮價錢、材料、安裝方法等特點，衡量各種地板的優、缺點，方能選擇一種最合適您家居環境的地板。本文將整理各種地板的價錢、優點、缺點等資料，助您比較不同地板的分別，輕鬆選擇最合乎您家居需要的地板。</p><p><img src=\\\"/dev-api/profile/upload/2024/01/13/carousel2_20240113120911A002.png\\\"></p><p class=\\\"ql-align-center\\\"><strong>戶外木地板產品</strong></p><p class=\\\"ql-align-center\\\">我們提供的木塑地板、重竹地板和柚木地板和菠蘿格木地板，是耐用穩定的(有檢測報告)，而戶外木支架選用堅固、不易生鏽(有證書)的鉛水通、6063-T5鋁通，可使用超過5年</p><p><br></p>\",\"id\":3,\"intro\":\"獨特表面處理技術，防滑性能優異，美觀自然，ASA外層包裹，質感接近實木，18款顏色\",\"params\":{},\"showIndex\":\"1\",\"size\":\"200呎\",\"subtitle\":\"木塑地板\",\"title\":\"木塑地板\",\"updateBy\":\"\",\"updateTime\":\"2024-01-13 12:17:51\"}', NULL, 1, '\r\n### Error updating database.  Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'cover\' at row 1\r\n### The error may exist in file [D:\\project\\叁拾工程\\30ENG-BOOT\\ruoyi-eng\\target\\classes\\mapper\\eng\\ProductMapper.xml]\r\n### The error may involve com.ruoyi.eng.mapper.ProductMapper.updateProduct-Inline\r\n### The error occurred while setting parameters\r\n### SQL: update en_product          SET category_id = ?,             title = ?,             subtitle = ?,             intro = ?,             detail = ?,             cover = ?,             size = ?,             show_index = ?,             create_by = ?,             create_time = ?,             update_by = ?,             update_time = ?,             del_flag = ?          where id = ?\r\n### Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'cover\' at row 1\n; Data truncation: Data too long for column \'cover\' at row 1; nested exception is com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'cover\' at row 1', '2024-01-13 12:17:52', 65);
INSERT INTO `sys_oper_log` VALUES (148, '产品', 2, 'com.ruoyi.eng.controller.ProductController.edit()', 'PUT', 1, 'admin', '研发部门', '/eng/product', '127.0.0.1', '内网IP', '{\"categoryId\":1,\"cover\":\"/profile/upload/2024/01/13/Image 4 - copy 1_20240113121748A002.jpg\",\"createBy\":\"\",\"createTime\":\"2024-01-13 12:10:09\",\"delFlag\":\"0\",\"detail\":\"<p><img src=\\\"/dev-api/profile/upload/2024/01/13/product1_20240113120857A001.jpg\\\"></p><p class=\\\"ql-align-center\\\"><strong>室內地板</strong></p><p class=\\\"ql-align-center\\\">地板是室內裝修的其中一個最重要元素，選擇一個最適合家居的地板，不僅能提高室內的美觀度，還會影響到您和家人在日常生活中的舒適度。而在選擇地板時，必須考慮價錢、材料、安裝方法等特點，衡量各種地板的優、缺點，方能選擇一種最合適您家居環境的地板。本文將整理各種地板的價錢、優點、缺點等資料，助您比較不同地板的分別，輕鬆選擇最合乎您家居需要的地板。</p><p><img src=\\\"/dev-api/profile/upload/2024/01/13/carousel2_20240113120911A002.png\\\"></p><p class=\\\"ql-align-center\\\"><strong>戶外木地板產品</strong></p><p class=\\\"ql-align-center\\\">我們提供的木塑地板、重竹地板和柚木地板和菠蘿格木地板，是耐用穩定的(有檢測報告)，而戶外木支架選用堅固、不易生鏽(有證書)的鉛水通、6063-T5鋁通，可使用超過5年</p><p><br></p>\",\"id\":3,\"intro\":\"獨特表面處理技術，防滑性能優異，美觀自然，ASA外層包裹，質感接近實木，18款顏色\",\"params\":{},\"showIndex\":\"1\",\"size\":\"200呎\",\"subtitle\":\"木塑地板\",\"title\":\"木塑地板\",\"updateBy\":\"\",\"updateTime\":\"2024-01-13 12:17:59\"}', NULL, 1, '\r\n### Error updating database.  Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'cover\' at row 1\r\n### The error may exist in file [D:\\project\\叁拾工程\\30ENG-BOOT\\ruoyi-eng\\target\\classes\\mapper\\eng\\ProductMapper.xml]\r\n### The error may involve com.ruoyi.eng.mapper.ProductMapper.updateProduct-Inline\r\n### The error occurred while setting parameters\r\n### SQL: update en_product          SET category_id = ?,             title = ?,             subtitle = ?,             intro = ?,             detail = ?,             cover = ?,             size = ?,             show_index = ?,             create_by = ?,             create_time = ?,             update_by = ?,             update_time = ?,             del_flag = ?          where id = ?\r\n### Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'cover\' at row 1\n; Data truncation: Data too long for column \'cover\' at row 1; nested exception is com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'cover\' at row 1', '2024-01-13 12:17:59', 10);
INSERT INTO `sys_oper_log` VALUES (149, '产品', 2, 'com.ruoyi.eng.controller.ProductController.edit()', 'PUT', 1, 'admin', '研发部门', '/eng/product', '127.0.0.1', '内网IP', '{\"categoryId\":1,\"cover\":\"/profile/upload/2024/01/13/Image 4 - copy 1_20240113121748A002.jpg\",\"createBy\":\"\",\"createTime\":\"2024-01-13 12:10:09\",\"delFlag\":\"0\",\"detail\":\"<p><img src=\\\"/dev-api/profile/upload/2024/01/13/product1_20240113120857A001.jpg\\\"></p><p class=\\\"ql-align-center\\\"><strong>室內地板</strong></p><p class=\\\"ql-align-center\\\">地板是室內裝修的其中一個最重要元素，選擇一個最適合家居的地板，不僅能提高室內的美觀度，還會影響到您和家人在日常生活中的舒適度。而在選擇地板時，必須考慮價錢、材料、安裝方法等特點，衡量各種地板的優、缺點，方能選擇一種最合適您家居環境的地板。本文將整理各種地板的價錢、優點、缺點等資料，助您比較不同地板的分別，輕鬆選擇最合乎您家居需要的地板。</p><p><img src=\\\"/dev-api/profile/upload/2024/01/13/carousel2_20240113120911A002.png\\\"></p><p class=\\\"ql-align-center\\\"><strong>戶外木地板產品</strong></p><p class=\\\"ql-align-center\\\">我們提供的木塑地板、重竹地板和柚木地板和菠蘿格木地板，是耐用穩定的(有檢測報告)，而戶外木支架選用堅固、不易生鏽(有證書)的鉛水通、6063-T5鋁通，可使用超過5年</p><p><br></p>\",\"id\":3,\"intro\":\"獨特表面處理技術，防滑性能優異，美觀自然，ASA外層包裹，質感接近實木，18款顏色\",\"params\":{},\"showIndex\":\"1\",\"size\":\"200呎\",\"subtitle\":\"木塑地板\",\"title\":\"木塑地板\",\"updateBy\":\"\",\"updateTime\":\"2024-01-13 12:18:15\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-13 12:18:15', 9);
INSERT INTO `sys_oper_log` VALUES (150, '产品', 2, 'com.ruoyi.eng.controller.ProductController.edit()', 'PUT', 1, 'admin', '研发部门', '/eng/product', '127.0.0.1', '内网IP', '{\"categoryId\":1,\"cover\":\"/profile/upload/2024/01/13/image (5)_20240113120948A003.png\",\"createBy\":\"\",\"createTime\":\"2024-01-13 12:10:09\",\"delFlag\":\"0\",\"detail\":\"<p><img src=\\\"/dev-api/profile/upload/2024/01/13/product1_20240113120857A001.jpg\\\"></p><p class=\\\"ql-align-center\\\"><strong>室內地板</strong></p><p class=\\\"ql-align-center\\\">地板是室內裝修的其中一個最重要元素，選擇一個最適合家居的地板，不僅能提高室內的美觀度，還會影響到您和家人在日常生活中的舒適度。而在選擇地板時，必須考慮價錢、材料、安裝方法等特點，衡量各種地板的優、缺點，方能選擇一種最合適您家居環境的地板。本文將整理各種地板的價錢、優點、缺點等資料，助您比較不同地板的分別，輕鬆選擇最合乎您家居需要的地板。</p>\",\"id\":1,\"intro\":\"獨特表面處理技術，防滑性能優異，美觀自然，ASA外層包裹，質感接近實木，18款顏色\",\"params\":{},\"showIndex\":\"0\",\"size\":\"453呎\",\"subtitle\":\"超耐磨木地板\",\"title\":\"室內木地板\",\"updateBy\":\"\",\"updateTime\":\"2024-01-13 12:18:45\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-13 12:18:45', 8);
INSERT INTO `sys_oper_log` VALUES (151, '产品', 2, 'com.ruoyi.eng.controller.ProductController.edit()', 'PUT', 1, 'admin', '研发部门', '/eng/product', '127.0.0.1', '内网IP', '{\"categoryId\":2,\"cover\":\"/profile/upload/2024/01/13/image (4)_20240113121524A001.png\",\"createBy\":\"\",\"createTime\":\"2024-01-13 12:10:09\",\"delFlag\":\"0\",\"detail\":\"<p><img src=\\\"/dev-api/profile/upload/2024/01/13/carousel2_20240113120911A002.png\\\"></p><p class=\\\"ql-align-center\\\"><strong>戶外木地板產品</strong></p><p class=\\\"ql-align-center\\\">我們提供的木塑地板、重竹地板和柚木地板和菠蘿格木地板，是耐用穩定的(有檢測報告)，而戶外木支架選用堅固、不易生鏽(有證書)的鉛水通、6063-T5鋁通，可使用超過5年</p>\",\"id\":2,\"intro\":\"獨特表面處理技術，防滑性能優異，美觀自然，ASA外層包裹，質感接近實木，18款顏色\",\"params\":{},\"showIndex\":\"0\",\"size\":\"700呎\",\"subtitle\":\"超耐磨木地板\",\"title\":\"戶外木地板\",\"updateBy\":\"\",\"updateTime\":\"2024-01-13 12:18:48\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-13 12:18:48', 6);
INSERT INTO `sys_oper_log` VALUES (152, '产品', 2, 'com.ruoyi.eng.controller.ProductController.edit()', 'PUT', 1, 'admin', '研发部门', '/eng/product', '127.0.0.1', '内网IP', '{\"categoryId\":1,\"cover\":\"/profile/upload/2024/01/13/Image 4 - copy 1_20240113121748A002.jpg\",\"createBy\":\"\",\"createTime\":\"2024-01-13 12:10:09\",\"delFlag\":\"0\",\"detail\":\"<p><img src=\\\"/dev-api/profile/upload/2024/01/13/product1_20240113120857A001.jpg\\\"></p><p class=\\\"ql-align-center\\\"><strong>室內地板</strong></p><p class=\\\"ql-align-center\\\">地板是室內裝修的其中一個最重要元素，選擇一個最適合家居的地板，不僅能提高室內的美觀度，還會影響到您和家人在日常生活中的舒適度。而在選擇地板時，必須考慮價錢、材料、安裝方法等特點，衡量各種地板的優、缺點，方能選擇一種最合適您家居環境的地板。本文將整理各種地板的價錢、優點、缺點等資料，助您比較不同地板的分別，輕鬆選擇最合乎您家居需要的地板。</p><p><img src=\\\"/dev-api/profile/upload/2024/01/13/carousel2_20240113120911A002.png\\\"></p><p class=\\\"ql-align-center\\\"><strong>戶外木地板產品</strong></p><p class=\\\"ql-align-center\\\">我們提供的木塑地板、重竹地板和柚木地板和菠蘿格木地板，是耐用穩定的(有檢測報告)，而戶外木支架選用堅固、不易生鏽(有證書)的鉛水通、6063-T5鋁通，可使用超過5年</p>\",\"id\":3,\"intro\":\"獨特表面處理技術，防滑性能優異，美觀自然，ASA外層包裹，質感接近實木，18款顏色\",\"params\":{},\"showIndex\":\"0\",\"size\":\"200呎\",\"subtitle\":\"木塑地板\",\"title\":\"木塑地板\",\"updateBy\":\"\",\"updateTime\":\"2024-01-13 12:18:53\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-13 12:18:53', 9);
INSERT INTO `sys_oper_log` VALUES (153, '字典类型', 1, 'com.ruoyi.web.controller.system.SysDictTypeController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/type', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"dictName\":\"是否推荐\",\"dictType\":\"show_recommend\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-13 12:24:12', 34);
INSERT INTO `sys_oper_log` VALUES (154, '字典数据', 1, 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"否\",\"dictSort\":0,\"dictType\":\"show_recommend\",\"dictValue\":\"0\",\"listClass\":\"danger\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-13 12:24:26', 12);
INSERT INTO `sys_oper_log` VALUES (155, '字典数据', 1, 'com.ruoyi.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"是\",\"dictSort\":1,\"dictType\":\"show_recommend\",\"dictValue\":\"1\",\"listClass\":\"success\",\"params\":{},\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-13 12:24:37', 11);
INSERT INTO `sys_oper_log` VALUES (156, '产品', 2, 'com.ruoyi.eng.controller.ProductController.edit()', 'PUT', 1, 'admin', '研发部门', '/eng/product', '127.0.0.1', '内网IP', '{\"categoryId\":1,\"cover\":\"/profile/upload/2024/01/13/image (5)_20240113120948A003.png\",\"createBy\":\"\",\"createTime\":\"2024-01-13 12:10:09\",\"delFlag\":\"0\",\"detail\":\"<p><img src=\\\"/dev-api/profile/upload/2024/01/13/product1_20240113120857A001.jpg\\\"></p><p class=\\\"ql-align-center\\\"><strong>室內地板</strong></p><p class=\\\"ql-align-center\\\">地板是室內裝修的其中一個最重要元素，選擇一個最適合家居的地板，不僅能提高室內的美觀度，還會影響到您和家人在日常生活中的舒適度。而在選擇地板時，必須考慮價錢、材料、安裝方法等特點，衡量各種地板的優、缺點，方能選擇一種最合適您家居環境的地板。本文將整理各種地板的價錢、優點、缺點等資料，助您比較不同地板的分別，輕鬆選擇最合乎您家居需要的地板。</p>\",\"id\":1,\"intro\":\"獨特表面處理技術，防滑性能優異，美觀自然，ASA外層包裹，質感接近實木，18款顏色\",\"params\":{},\"showIndex\":\"0\",\"showRecommend\":\"0\",\"size\":\"453呎\",\"subtitle\":\"超耐磨木地板\",\"title\":\"室內木地板\",\"updateBy\":\"\",\"updateTime\":\"2024-01-13 12:26:19\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-13 12:26:19', 46);
INSERT INTO `sys_oper_log` VALUES (157, '产品', 2, 'com.ruoyi.eng.controller.ProductController.edit()', 'PUT', 1, 'admin', '研发部门', '/eng/product', '127.0.0.1', '内网IP', '{\"categoryId\":2,\"cover\":\"/profile/upload/2024/01/13/image (4)_20240113121524A001.png\",\"createBy\":\"\",\"createTime\":\"2024-01-13 12:10:09\",\"delFlag\":\"0\",\"detail\":\"<p><img src=\\\"/dev-api/profile/upload/2024/01/13/carousel2_20240113120911A002.png\\\"></p><p class=\\\"ql-align-center\\\"><strong>戶外木地板產品</strong></p><p class=\\\"ql-align-center\\\">我們提供的木塑地板、重竹地板和柚木地板和菠蘿格木地板，是耐用穩定的(有檢測報告)，而戶外木支架選用堅固、不易生鏽(有證書)的鉛水通、6063-T5鋁通，可使用超過5年</p>\",\"id\":2,\"intro\":\"獨特表面處理技術，防滑性能優異，美觀自然，ASA外層包裹，質感接近實木，18款顏色\",\"params\":{},\"showIndex\":\"0\",\"showRecommend\":\"0\",\"size\":\"700呎\",\"subtitle\":\"超耐磨木地板\",\"title\":\"戶外木地板\",\"updateBy\":\"\",\"updateTime\":\"2024-01-13 12:26:23\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-13 12:26:23', 11);
INSERT INTO `sys_oper_log` VALUES (158, '产品', 2, 'com.ruoyi.eng.controller.ProductController.edit()', 'PUT', 1, 'admin', '研发部门', '/eng/product', '127.0.0.1', '内网IP', '{\"categoryId\":1,\"cover\":\"/profile/upload/2024/01/13/Image 4 - copy 1_20240113121748A002.jpg\",\"createBy\":\"\",\"createTime\":\"2024-01-13 12:10:09\",\"delFlag\":\"0\",\"detail\":\"<p><img src=\\\"/dev-api/profile/upload/2024/01/13/product1_20240113120857A001.jpg\\\"></p><p class=\\\"ql-align-center\\\"><strong>室內地板</strong></p><p class=\\\"ql-align-center\\\">地板是室內裝修的其中一個最重要元素，選擇一個最適合家居的地板，不僅能提高室內的美觀度，還會影響到您和家人在日常生活中的舒適度。而在選擇地板時，必須考慮價錢、材料、安裝方法等特點，衡量各種地板的優、缺點，方能選擇一種最合適您家居環境的地板。本文將整理各種地板的價錢、優點、缺點等資料，助您比較不同地板的分別，輕鬆選擇最合乎您家居需要的地板。</p><p><img src=\\\"/dev-api/profile/upload/2024/01/13/carousel2_20240113120911A002.png\\\"></p><p class=\\\"ql-align-center\\\"><strong>戶外木地板產品</strong></p><p class=\\\"ql-align-center\\\">我們提供的木塑地板、重竹地板和柚木地板和菠蘿格木地板，是耐用穩定的(有檢測報告)，而戶外木支架選用堅固、不易生鏽(有證書)的鉛水通、6063-T5鋁通，可使用超過5年</p>\",\"id\":3,\"intro\":\"獨特表面處理技術，防滑性能優異，美觀自然，ASA外層包裹，質感接近實木，18款顏色\",\"params\":{},\"showIndex\":\"0\",\"showRecommend\":\"1\",\"size\":\"200呎\",\"subtitle\":\"木塑地板\",\"title\":\"木塑地板\",\"updateBy\":\"\",\"updateTime\":\"2024-01-13 12:26:27\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-13 12:26:27', 8);
INSERT INTO `sys_oper_log` VALUES (159, '产品', 2, 'com.ruoyi.eng.controller.ProductController.edit()', 'PUT', 1, 'admin', '研发部门', '/eng/product', '127.0.0.1', '内网IP', '{\"categoryId\":1,\"cover\":\"/profile/upload/2024/01/13/Image 4 - copy 1_20240113121748A002.jpg\",\"createBy\":\"\",\"createTime\":\"2024-01-13 12:10:09\",\"delFlag\":\"0\",\"detail\":\"<p><img src=\\\"/dev-api/profile/upload/2024/01/13/product1_20240113120857A001.jpg\\\"></p><p class=\\\"ql-align-center\\\"><strong>室內地板</strong></p><p class=\\\"ql-align-center\\\">地板是室內裝修的其中一個最重要元素，選擇一個最適合家居的地板，不僅能提高室內的美觀度，還會影響到您和家人在日常生活中的舒適度。而在選擇地板時，必須考慮價錢、材料、安裝方法等特點，衡量各種地板的優、缺點，方能選擇一種最合適您家居環境的地板。本文將整理各種地板的價錢、優點、缺點等資料，助您比較不同地板的分別，輕鬆選擇最合乎您家居需要的地板。</p><p><img src=\\\"/dev-api/profile/upload/2024/01/13/carousel2_20240113120911A002.png\\\"></p><p class=\\\"ql-align-center\\\"><strong>戶外木地板產品</strong></p><p class=\\\"ql-align-center\\\">我們提供的木塑地板、重竹地板和柚木地板和菠蘿格木地板，是耐用穩定的(有檢測報告)，而戶外木支架選用堅固、不易生鏽(有證書)的鉛水通、6063-T5鋁通，可使用超過5年</p><p><br></p>\",\"id\":4,\"intro\":\"獨特表面處理技術，防滑性能優異，美觀自然，ASA外層包裹，質感接近實木，18款顏色\",\"params\":{},\"showIndex\":\"0\",\"showRecommend\":\"1\",\"size\":\"200呎\",\"subtitle\":\"木塑地板1\",\"title\":\"木塑地板1\",\"updateBy\":\"\",\"updateTime\":\"2024-01-13 12:27:44\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-13 12:27:44', 8);
INSERT INTO `sys_oper_log` VALUES (160, '产品', 2, 'com.ruoyi.eng.controller.ProductController.edit()', 'PUT', 1, 'admin', '研发部门', '/eng/product', '127.0.0.1', '内网IP', '{\"categoryId\":1,\"cover\":\"/profile/upload/2024/01/13/Image 4 - copy 1_20240113121748A002.jpg\",\"createBy\":\"\",\"createTime\":\"2024-01-13 12:10:09\",\"delFlag\":\"0\",\"detail\":\"<p><img src=\\\"/dev-api/profile/upload/2024/01/13/product1_20240113120857A001.jpg\\\"></p><p class=\\\"ql-align-center\\\"><strong>室內地板</strong></p><p class=\\\"ql-align-center\\\">地板是室內裝修的其中一個最重要元素，選擇一個最適合家居的地板，不僅能提高室內的美觀度，還會影響到您和家人在日常生活中的舒適度。而在選擇地板時，必須考慮價錢、材料、安裝方法等特點，衡量各種地板的優、缺點，方能選擇一種最合適您家居環境的地板。本文將整理各種地板的價錢、優點、缺點等資料，助您比較不同地板的分別，輕鬆選擇最合乎您家居需要的地板。</p><p><img src=\\\"/dev-api/profile/upload/2024/01/13/carousel2_20240113120911A002.png\\\"></p><p class=\\\"ql-align-center\\\"><strong>戶外木地板產品</strong></p><p class=\\\"ql-align-center\\\">我們提供的木塑地板、重竹地板和柚木地板和菠蘿格木地板，是耐用穩定的(有檢測報告)，而戶外木支架選用堅固、不易生鏽(有證書)的鉛水通、6063-T5鋁通，可使用超過5年</p>\",\"id\":5,\"intro\":\"獨特表面處理技術，防滑性能優異，美觀自然，ASA外層包裹，質感接近實木，18款顏色\",\"params\":{},\"showIndex\":\"0\",\"showRecommend\":\"1\",\"size\":\"200呎\",\"subtitle\":\"木塑地板2\",\"title\":\"木塑地板2\",\"updateBy\":\"\",\"updateTime\":\"2024-01-13 12:27:49\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-13 12:27:50', 9);
INSERT INTO `sys_oper_log` VALUES (161, '产品', 2, 'com.ruoyi.eng.controller.ProductController.edit()', 'PUT', 1, 'admin', '研发部门', '/eng/product', '127.0.0.1', '内网IP', '{\"categoryId\":2,\"cover\":\"/profile/upload/2024/01/13/Image 6 - copy 2_20240113123022A001.jpeg\",\"createBy\":\"\",\"createTime\":\"2024-01-13 12:10:09\",\"delFlag\":\"0\",\"detail\":\"<p><img src=\\\"/dev-api/profile/upload/2024/01/13/carousel2_20240113120911A002.png\\\"></p><p class=\\\"ql-align-center\\\"><strong>戶外木地板產品</strong></p><p class=\\\"ql-align-center\\\">我們提供的木塑地板、重竹地板和柚木地板和菠蘿格木地板，是耐用穩定的(有檢測報告)，而戶外木支架選用堅固、不易生鏽(有證書)的鉛水通、6063-T5鋁通，可使用超過5年</p>\",\"id\":6,\"intro\":\"獨特表面處理技術，防滑性能優異，美觀自然，ASA外層包裹，質感接近實木，18款顏色\",\"params\":{},\"showIndex\":\"1\",\"showRecommend\":\"0\",\"size\":\"700呎\",\"subtitle\":\"超耐磨木地板\",\"title\":\"戶外木地板1\",\"updateBy\":\"\",\"updateTime\":\"2024-01-13 12:30:27\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-13 12:30:27', 7);
INSERT INTO `sys_oper_log` VALUES (162, '产品', 2, 'com.ruoyi.eng.controller.ProductController.edit()', 'PUT', 1, 'admin', '研发部门', '/eng/product', '127.0.0.1', '内网IP', '{\"categoryId\":1,\"cover\":\"/profile/upload/2024/01/13/Image 4 - copy 3_20240113123039A002.jpg\",\"createBy\":\"\",\"createTime\":\"2024-01-13 12:10:09\",\"delFlag\":\"0\",\"detail\":\"<p><img src=\\\"/dev-api/profile/upload/2024/01/13/product1_20240113120857A001.jpg\\\"></p><p class=\\\"ql-align-center\\\"><strong>室內地板</strong></p><p class=\\\"ql-align-center\\\">地板是室內裝修的其中一個最重要元素，選擇一個最適合家居的地板，不僅能提高室內的美觀度，還會影響到您和家人在日常生活中的舒適度。而在選擇地板時，必須考慮價錢、材料、安裝方法等特點，衡量各種地板的優、缺點，方能選擇一種最合適您家居環境的地板。本文將整理各種地板的價錢、優點、缺點等資料，助您比較不同地板的分別，輕鬆選擇最合乎您家居需要的地板。</p><p><img src=\\\"/dev-api/profile/upload/2024/01/13/carousel2_20240113120911A002.png\\\"></p><p class=\\\"ql-align-center\\\"><strong>戶外木地板產品</strong></p><p class=\\\"ql-align-center\\\">我們提供的木塑地板、重竹地板和柚木地板和菠蘿格木地板，是耐用穩定的(有檢測報告)，而戶外木支架選用堅固、不易生鏽(有證書)的鉛水通、6063-T5鋁通，可使用超過5年</p>\",\"id\":4,\"intro\":\"獨特表面處理技術，防滑性能優異，美觀自然，ASA外層包裹，質感接近實木，18款顏色\",\"params\":{},\"showIndex\":\"0\",\"showRecommend\":\"1\",\"size\":\"200呎\",\"subtitle\":\"木塑地板1\",\"title\":\"木塑地板1\",\"updateBy\":\"\",\"updateTime\":\"2024-01-13 12:30:40\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-13 12:30:40', 7);
INSERT INTO `sys_oper_log` VALUES (163, '产品', 2, 'com.ruoyi.eng.controller.ProductController.edit()', 'PUT', 1, 'admin', '研发部门', '/eng/product', '127.0.0.1', '内网IP', '{\"categoryId\":2,\"cover\":\"/profile/upload/2024/01/13/Image 6 - copy 3_20240113123052A003.jpeg\",\"createBy\":\"\",\"createTime\":\"2024-01-13 12:10:09\",\"delFlag\":\"0\",\"detail\":\"<p><img src=\\\"/dev-api/profile/upload/2024/01/13/carousel2_20240113120911A002.png\\\"></p><p class=\\\"ql-align-center\\\"><strong>戶外木地板產品</strong></p><p class=\\\"ql-align-center\\\">我們提供的木塑地板、重竹地板和柚木地板和菠蘿格木地板，是耐用穩定的(有檢測報告)，而戶外木支架選用堅固、不易生鏽(有證書)的鉛水通、6063-T5鋁通，可使用超過5年</p>\",\"id\":7,\"intro\":\"獨特表面處理技術，防滑性能優異，美觀自然，ASA外層包裹，質感接近實木，18款顏色\",\"params\":{},\"showIndex\":\"1\",\"showRecommend\":\"0\",\"size\":\"700呎\",\"subtitle\":\"超耐磨木地板\",\"title\":\"戶外木地板2\",\"updateBy\":\"\",\"updateTime\":\"2024-01-13 12:30:53\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-13 12:30:53', 8);
INSERT INTO `sys_oper_log` VALUES (164, '产品', 2, 'com.ruoyi.eng.controller.ProductController.edit()', 'PUT', 1, 'admin', '研发部门', '/eng/product', '127.0.0.1', '内网IP', '{\"categoryId\":2,\"cover\":\"/profile/upload/2024/01/13/Image 6 - copy 4_20240113123102A004.jpeg\",\"createBy\":\"\",\"createTime\":\"2024-01-13 12:10:09\",\"delFlag\":\"0\",\"detail\":\"<p><img src=\\\"/dev-api/profile/upload/2024/01/13/carousel2_20240113120911A002.png\\\"></p><p class=\\\"ql-align-center\\\"><strong>戶外木地板產品</strong></p><p class=\\\"ql-align-center\\\">我們提供的木塑地板、重竹地板和柚木地板和菠蘿格木地板，是耐用穩定的(有檢測報告)，而戶外木支架選用堅固、不易生鏽(有證書)的鉛水通、6063-T5鋁通，可使用超過5年</p>\",\"id\":8,\"intro\":\"獨特表面處理技術，防滑性能優異，美觀自然，ASA外層包裹，質感接近實木，18款顏色\",\"params\":{},\"showIndex\":\"1\",\"showRecommend\":\"0\",\"size\":\"700呎\",\"subtitle\":\"超耐磨木地板\",\"title\":\"戶外木地板3\",\"updateBy\":\"\",\"updateTime\":\"2024-01-13 12:31:03\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-13 12:31:03', 8);
INSERT INTO `sys_oper_log` VALUES (165, '产品', 2, 'com.ruoyi.eng.controller.ProductController.edit()', 'PUT', 1, 'admin', '研发部门', '/eng/product', '127.0.0.1', '内网IP', '{\"categoryId\":2,\"cover\":\"/profile/upload/2024/01/13/Image 6 - copy 5_20240113123115A005.jpeg\",\"createBy\":\"\",\"createTime\":\"2024-01-13 12:10:09\",\"delFlag\":\"0\",\"detail\":\"<p><img src=\\\"/dev-api/profile/upload/2024/01/13/carousel2_20240113120911A002.png\\\"></p><p class=\\\"ql-align-center\\\"><strong>戶外木地板產品</strong></p><p class=\\\"ql-align-center\\\">我們提供的木塑地板、重竹地板和柚木地板和菠蘿格木地板，是耐用穩定的(有檢測報告)，而戶外木支架選用堅固、不易生鏽(有證書)的鉛水通、6063-T5鋁通，可使用超過5年</p>\",\"id\":9,\"intro\":\"獨特表面處理技術，防滑性能優異，美觀自然，ASA外層包裹，質感接近實木，18款顏色\",\"params\":{},\"showIndex\":\"1\",\"showRecommend\":\"0\",\"size\":\"700呎\",\"subtitle\":\"超耐磨木地板\",\"title\":\"戶外木地板4\",\"updateBy\":\"\",\"updateTime\":\"2024-01-13 12:31:16\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-13 12:31:16', 7);
INSERT INTO `sys_oper_log` VALUES (166, '产品', 2, 'com.ruoyi.eng.controller.ProductController.edit()', 'PUT', 1, 'admin', '研发部门', '/eng/product', '127.0.0.1', '内网IP', '{\"categoryId\":2,\"cover\":\"/profile/upload/2024/01/13/Image 6 - copy 6_20240113123128A006.jpeg\",\"createBy\":\"\",\"createTime\":\"2024-01-13 12:10:09\",\"delFlag\":\"0\",\"detail\":\"<p><img src=\\\"/dev-api/profile/upload/2024/01/13/carousel2_20240113120911A002.png\\\"></p><p class=\\\"ql-align-center\\\"><strong>戶外木地板產品</strong></p><p class=\\\"ql-align-center\\\">我們提供的木塑地板、重竹地板和柚木地板和菠蘿格木地板，是耐用穩定的(有檢測報告)，而戶外木支架選用堅固、不易生鏽(有證書)的鉛水通、6063-T5鋁通，可使用超過5年</p>\",\"id\":10,\"intro\":\"獨特表面處理技術，防滑性能優異，美觀自然，ASA外層包裹，質感接近實木，18款顏色\",\"params\":{},\"showIndex\":\"1\",\"showRecommend\":\"0\",\"size\":\"700呎\",\"subtitle\":\"超耐磨木地板\",\"title\":\"戶外木地板5\",\"updateBy\":\"\",\"updateTime\":\"2024-01-13 12:31:29\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-13 12:31:29', 7);
INSERT INTO `sys_oper_log` VALUES (167, '产品', 2, 'com.ruoyi.eng.controller.ProductController.edit()', 'PUT', 1, 'admin', '研发部门', '/eng/product', '127.0.0.1', '内网IP', '{\"categoryId\":2,\"cover\":\"/profile/upload/2024/01/13/Image 6 - copy 7_20240113123139A007.jpeg\",\"createBy\":\"\",\"createTime\":\"2024-01-13 12:10:09\",\"delFlag\":\"0\",\"detail\":\"<p><img src=\\\"/dev-api/profile/upload/2024/01/13/carousel2_20240113120911A002.png\\\"></p><p class=\\\"ql-align-center\\\"><strong>戶外木地板產品</strong></p><p class=\\\"ql-align-center\\\">我們提供的木塑地板、重竹地板和柚木地板和菠蘿格木地板，是耐用穩定的(有檢測報告)，而戶外木支架選用堅固、不易生鏽(有證書)的鉛水通、6063-T5鋁通，可使用超過5年</p>\",\"id\":11,\"intro\":\"獨特表面處理技術，防滑性能優異，美觀自然，ASA外層包裹，質感接近實木，18款顏色\",\"params\":{},\"showIndex\":\"1\",\"showRecommend\":\"0\",\"size\":\"700呎\",\"subtitle\":\"超耐磨木地板\",\"title\":\"戶外木地板6\",\"updateBy\":\"\",\"updateTime\":\"2024-01-13 12:31:41\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-13 12:31:41', 7);
INSERT INTO `sys_oper_log` VALUES (168, '产品', 1, 'com.ruoyi.eng.controller.ProductController.add()', 'POST', 1, 'admin', '研发部门', '/eng/product', '127.0.0.1', '内网IP', '{\"categoryId\":3,\"cover\":\"/profile/upload/2024/01/13/category3_20240113123311A009.png\",\"createTime\":\"2024-01-13 12:33:33\",\"detail\":\"<p class=\\\"ql-align-center\\\"><img src=\\\"/dev-api/profile/upload/2024/01/13/cover_20240113123305A008.png\\\"></p><p class=\\\"ql-align-center\\\"><strong>無土植物綠化系統</strong></p><p class=\\\"ql-align-center\\\"><br></p><p class=\\\"ql-align-center\\\">植物也更易生長，可建構大型環保綠化牆，也有助推廣綠化辦公室及家居。</p><p class=\\\"ql-align-center\\\">致力於建設無土綠牆系統， 在香港創造了大量的綠化牆，定立無土綠化牆的設計、安裝及保養標準；將香港的綠化建設變得更有持續性。</p><p class=\\\"ql-align-center\\\">立即報價</p><p><img src=\\\"https://img02.mockplus.com/rp/image/2024-01-04/2f6553b0-aae0-11ee-8331-a932dbd6e4cc.png\\\" height=\\\"359\\\" width=\\\"359\\\"></p><p class=\\\"ql-align-center\\\"><span style=\\\"color: rgb(51, 51, 51);\\\">綠牆的理念—優化城市中的綠</span></p><p class=\\\"ql-align-center\\\"><br></p><p class=\\\"ql-align-center\\\"><span style=\\\"color: rgb(119, 119, 119);\\\">讓都市和綠色植物一同共存，和植物一起成長、和植物一起生活。</span></p><p class=\\\"ql-align-center\\\">創造在任何環境下都有茂盛植生牆在生活中共存的“綠意生活”，這是我們的目標。</p><p class=\\\"ql-align-center\\\">與自然環境的和諧共存是人類與環境的根基。</p>\",\"id\":12,\"intro\":\"植物也更易生長，可建構大型環保綠化牆，也有助推廣綠化辦公室及家居\",\"params\":{},\"showIndex\":\"0\",\"showRecommend\":\"0\",\"size\":\"500呎\",\"subtitle\":\"無土植物綠化系統\",\"title\":\"無土植物綠化系統\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-13 12:33:33', 14);
INSERT INTO `sys_oper_log` VALUES (169, '菜单管理', 2, 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"eng/productCollect/index\",\"createTime\":\"2024-01-10 22:32:28\",\"icon\":\"#\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2028,\"menuName\":\"收藏\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2001,\"path\":\"productCollect\",\"perms\":\"eng:productCollect:list\",\"status\":\"1\",\"updateBy\":\"admin\",\"visible\":\"1\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-13 12:34:25', 22);
INSERT INTO `sys_oper_log` VALUES (170, '菜单管理', 2, 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"eng/productCollect/index\",\"createTime\":\"2024-01-10 22:32:28\",\"icon\":\"#\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2028,\"menuName\":\"收藏\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":2001,\"path\":\"productCollect\",\"perms\":\"eng:productCollect:list\",\"status\":\"1\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-13 12:34:31', 9);
INSERT INTO `sys_oper_log` VALUES (171, '菜单管理', 2, 'com.ruoyi.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"eng/category/index\",\"createTime\":\"2024-01-10 22:22:25\",\"icon\":\"#\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":2022,\"menuName\":\"产品分类\",\"menuType\":\"C\",\"orderNum\":0,\"params\":{},\"parentId\":2001,\"path\":\"category\",\"perms\":\"eng:category:list\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-13 12:34:37', 8);
INSERT INTO `sys_oper_log` VALUES (172, '参数管理', 2, 'com.ruoyi.web.controller.system.SysConfigController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/config', '127.0.0.1', '内网IP', '{\"configId\":4,\"configKey\":\"sys.account.captchaEnabled\",\"configName\":\"账号自助-验证码开关\",\"configType\":\"Y\",\"configValue\":\"false\",\"createBy\":\"admin\",\"createTime\":\"2024-01-08 23:45:26\",\"params\":{},\"remark\":\"是否开启验证码功能（true开启，false关闭）\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-13 17:36:46', 23);
INSERT INTO `sys_oper_log` VALUES (173, '参数管理', 2, 'com.ruoyi.web.controller.system.SysConfigController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/config', '127.0.0.1', '内网IP', '{\"configId\":5,\"configKey\":\"sys.account.registerUser\",\"configName\":\"账号自助-是否开启用户注册功能\",\"configType\":\"Y\",\"configValue\":\"true\",\"createBy\":\"admin\",\"createTime\":\"2024-01-08 23:45:26\",\"params\":{},\"remark\":\"是否开启注册用户功能（true开启，false关闭）\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-13 17:36:54', 29);
INSERT INTO `sys_oper_log` VALUES (174, '参数管理', 9, 'com.ruoyi.web.controller.system.SysConfigController.refreshCache()', 'DELETE', 1, 'admin', '研发部门', '/system/config/refreshCache', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-13 17:36:58', 18);
INSERT INTO `sys_oper_log` VALUES (175, '参数管理', 9, 'com.ruoyi.web.controller.system.SysConfigController.refreshCache()', 'DELETE', 1, 'admin', '研发部门', '/system/config/refreshCache', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-13 17:38:32', 12);
INSERT INTO `sys_oper_log` VALUES (176, '公司配置', 2, 'com.ruoyi.eng.controller.CompanyConfigController.edit()', 'PUT', 1, 'admin', '研发部门', '/eng/companyConfig', '127.0.0.1', '内网IP', '{\"address\":\"尖沙咀柯士甸路25號 永利大樓 2/F A室\",\"businessHours\":\"9-6pm\",\"carousel\":\"/profile/upload/2024/01/12/carousel1_20240112182218A003.jpg,/profile/upload/2024/01/12/carousel2_20240112182222A004.png\",\"cover\":\"/profile/upload/2024/01/12/cover_20240112182214A002.png\",\"createBy\":\"\",\"createTime\":\"2024-01-12 18:27:43\",\"email\":\"info@30eng.com.hk\",\"id\":1,\"intro\":\"<h3><strong class=\\\"ql-size-large\\\">關於叁拾工程</strong></h3><p><br></p><h5><span style=\\\"color: rgb(68, 68, 68);\\\" class=\\\"ql-size-large\\\">我們是專科專業工程團隊, 主要業務為:</span></h5><p><br></p><h5><span style=\\\"color: rgb(136, 136, 136);\\\" class=\\\"ql-size-large\\\">1. NeatRoot 品牌無土植物綠化系統</span></h5><h5><span style=\\\"color: rgb(136, 136, 136);\\\" class=\\\"ql-size-large\\\">2. 實木/複合木地板</span></h5><h5><span style=\\\"color: rgb(136, 136, 136);\\\" class=\\\"ql-size-large\\\">3. 戶外防水木地板</span></h5><h5><span style=\\\"color: rgb(136, 136, 136);\\\" class=\\\"ql-size-large\\\">4. 木地板清潔翻新及打磨工程</span></h5>\",\"lat\":22.3,\"lng\":114.18,\"logo\":\"/profile/upload/2024/01/12/logo_20240112182207A001.png\",\"name\":\"叁拾工程有限公司\",\"params\":{},\"phone\":\"9519-3556\",\"updateBy\":\"\",\"updateTime\":\"2024-01-20 20:53:01\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-20 20:53:01', 23);
INSERT INTO `sys_oper_log` VALUES (177, '公司配置', 2, 'com.ruoyi.eng.controller.CompanyConfigController.edit()', 'PUT', 1, 'admin', '研发部门', '/eng/companyConfig', '127.0.0.1', '内网IP', '{\"address\":\"尖沙咀柯士甸路25號 永利大樓 2/F A室\",\"businessHours\":\"9-6pm\",\"carousel\":\"/profile/upload/2024/01/12/carousel1_20240112182218A003.jpg,/profile/upload/2024/01/12/carousel2_20240112182222A004.png\",\"cover\":\"/profile/upload/2024/01/12/cover_20240112182214A002.png\",\"createBy\":\"\",\"createTime\":\"2024-01-12 18:27:43\",\"email\":\"info@30eng.com.hk\",\"id\":1,\"intro\":\"<h2><strong class=\\\"ql-size-large\\\">關於叁拾工程</strong></h2><p><br></p><h4><span style=\\\"color: rgb(68, 68, 68);\\\" class=\\\"ql-size-large\\\">我們是專科專業工程團隊, 主要業務為:</span></h4><p><br></p><h4><span style=\\\"color: rgb(136, 136, 136);\\\" class=\\\"ql-size-large\\\">1. NeatRoot 品牌無土植物綠化系統</span></h4><h4><span style=\\\"color: rgb(136, 136, 136);\\\" class=\\\"ql-size-large\\\">2. 實木/複合木地板</span></h4><h4><span style=\\\"color: rgb(136, 136, 136);\\\" class=\\\"ql-size-large\\\">3. 戶外防水木地板</span></h4><h4><span style=\\\"color: rgb(136, 136, 136);\\\" class=\\\"ql-size-large\\\">4. 木地板清潔翻新及打磨工程</span></h4>\",\"lat\":22.3,\"lng\":114.18,\"logo\":\"/profile/upload/2024/01/12/logo_20240112182207A001.png\",\"name\":\"叁拾工程有限公司\",\"params\":{},\"phone\":\"9519-3556\",\"updateBy\":\"\",\"updateTime\":\"2024-01-20 20:53:22\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-20 20:53:22', 7);
INSERT INTO `sys_oper_log` VALUES (178, '收藏', 1, 'com.ruoyi.eng.controller.ProductCollectController.add()', 'POST', 1, 'admin', '研发部门', '/eng/productCollect/addCollect', '192.168.0.107', '内网IP', '{\"params\":{},\"productId\":1,\"userId\":1}', NULL, 1, '\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'user_id\' doesn\'t have a default value\r\n### The error may exist in com/ruoyi/eng/mapper/ProductCollectMapper.java (best guess)\r\n### The error may involve com.ruoyi.eng.mapper.ProductCollectMapper.insert-Inline\r\n### The error occurred while setting parameters\r\n### SQL: INSERT INTO en_product_collect  ( id,   del_flag,  create_time,  update_time )  VALUES (  ?,   ?,  ?,  ?  )\r\n### Cause: java.sql.SQLException: Field \'user_id\' doesn\'t have a default value\n; Field \'user_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'user_id\' doesn\'t have a default value', '2024-01-20 22:44:02', 100);
INSERT INTO `sys_oper_log` VALUES (179, '收藏', 1, 'com.ruoyi.eng.controller.ProductCollectController.add()', 'POST', 1, 'admin', '研发部门', '/eng/productCollect/addCollect', '192.168.0.107', '内网IP', '{\"params\":{},\"productId\":1,\"userId\":1}', NULL, 1, '\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'user_id\' doesn\'t have a default value\r\n### The error may exist in com/ruoyi/eng/mapper/ProductCollectMapper.java (best guess)\r\n### The error may involve com.ruoyi.eng.mapper.ProductCollectMapper.insert-Inline\r\n### The error occurred while setting parameters\r\n### SQL: INSERT INTO en_product_collect  ( id,   del_flag,  create_time,  update_time )  VALUES (  ?,   ?,  ?,  ?  )\r\n### Cause: java.sql.SQLException: Field \'user_id\' doesn\'t have a default value\n; Field \'user_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'user_id\' doesn\'t have a default value', '2024-01-20 22:44:44', 8);
INSERT INTO `sys_oper_log` VALUES (180, '收藏', 1, 'com.ruoyi.eng.controller.ProductCollectController.add()', 'POST', 1, 'admin', '研发部门', '/eng/productCollect/addCollect', '192.168.0.107', '内网IP', '{\"params\":{},\"productId\":1,\"userId\":1}', NULL, 1, '\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'user_id\' doesn\'t have a default value\r\n### The error may exist in com/ruoyi/eng/mapper/ProductCollectMapper.java (best guess)\r\n### The error may involve com.ruoyi.eng.mapper.ProductCollectMapper.insert-Inline\r\n### The error occurred while setting parameters\r\n### SQL: INSERT INTO en_product_collect  ( id,   del_flag,  create_time,  update_time )  VALUES (  ?,   ?,  ?,  ?  )\r\n### Cause: java.sql.SQLException: Field \'user_id\' doesn\'t have a default value\n; Field \'user_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'user_id\' doesn\'t have a default value', '2024-01-20 22:44:46', 7);
INSERT INTO `sys_oper_log` VALUES (181, '收藏', 1, 'com.ruoyi.eng.controller.ProductCollectController.add()', 'POST', 1, 'admin', '研发部门', '/eng/productCollect/addCollect', '192.168.0.107', '内网IP', '{\"params\":{},\"productId\":1,\"userId\":1}', NULL, 1, '\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'user_id\' doesn\'t have a default value\r\n### The error may exist in com/ruoyi/eng/mapper/ProductCollectMapper.java (best guess)\r\n### The error may involve com.ruoyi.eng.mapper.ProductCollectMapper.insert-Inline\r\n### The error occurred while setting parameters\r\n### SQL: INSERT INTO en_product_collect  ( id,   del_flag,  create_time,  update_time )  VALUES (  ?,   ?,  ?,  ?  )\r\n### Cause: java.sql.SQLException: Field \'user_id\' doesn\'t have a default value\n; Field \'user_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'user_id\' doesn\'t have a default value', '2024-01-20 22:45:07', 12589);
INSERT INTO `sys_oper_log` VALUES (182, '收藏', 1, 'com.ruoyi.eng.controller.ProductCollectController.add()', 'POST', 1, 'admin', '研发部门', '/eng/productCollect/addCollect', '192.168.0.107', '内网IP', '{\"params\":{},\"productId\":1,\"userId\":1}', NULL, 1, '\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'user_id\' doesn\'t have a default value\r\n### The error may exist in com/ruoyi/eng/mapper/ProductCollectMapper.java (best guess)\r\n### The error may involve com.ruoyi.eng.mapper.ProductCollectMapper.insert-Inline\r\n### The error occurred while setting parameters\r\n### SQL: INSERT INTO en_product_collect  ( id,   del_flag,  create_time,  update_time )  VALUES (  ?,   ?,  ?,  ?  )\r\n### Cause: java.sql.SQLException: Field \'user_id\' doesn\'t have a default value\n; Field \'user_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'user_id\' doesn\'t have a default value', '2024-01-20 22:45:49', 7);
INSERT INTO `sys_oper_log` VALUES (183, '收藏', 1, 'com.ruoyi.eng.controller.ProductCollectController.add()', 'POST', 1, 'admin', '研发部门', '/eng/productCollect/addCollect', '192.168.0.107', '内网IP', '{\"params\":{},\"productId\":1,\"userId\":1}', NULL, 1, '\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'user_id\' doesn\'t have a default value\r\n### The error may exist in com/ruoyi/eng/mapper/ProductCollectMapper.java (best guess)\r\n### The error may involve com.ruoyi.eng.mapper.ProductCollectMapper.insert-Inline\r\n### The error occurred while setting parameters\r\n### SQL: INSERT INTO en_product_collect  ( id,   del_flag,  create_time,  update_time )  VALUES (  ?,   ?,  ?,  ?  )\r\n### Cause: java.sql.SQLException: Field \'user_id\' doesn\'t have a default value\n; Field \'user_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'user_id\' doesn\'t have a default value', '2024-01-20 22:48:17', 8646);
INSERT INTO `sys_oper_log` VALUES (184, '收藏', 1, 'com.ruoyi.eng.controller.ProductCollectController.add()', 'POST', 1, 'admin', '研发部门', '/eng/productCollect/addCollect', '192.168.0.107', '内网IP', '{\"params\":{},\"productId\":1,\"userId\":1}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-20 22:51:28', 47);
INSERT INTO `sys_oper_log` VALUES (185, '收藏', 1, 'com.ruoyi.eng.controller.ProductCollectController.add()', 'POST', 1, 'admin', '研发部门', '/eng/productCollect/addCollect', '192.168.0.107', '内网IP', '{\"params\":{},\"productId\":2,\"userId\":1}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-20 22:53:20', 9);
INSERT INTO `sys_oper_log` VALUES (186, '收藏', 2, 'com.ruoyi.eng.controller.ProductCollectController.edit()', 'POST', 1, 'admin', '研发部门', '/eng/productCollect/cancelCollect', '192.168.0.107', '内网IP', '{\"params\":{},\"productId\":2,\"userId\":1}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-20 22:53:33', 42);
INSERT INTO `sys_oper_log` VALUES (187, '收藏', 1, 'com.ruoyi.eng.controller.ProductCollectController.add()', 'POST', 1, 'admin', '研发部门', '/eng/productCollect/addCollect', '192.168.0.107', '内网IP', '{\"params\":{},\"productId\":2,\"userId\":1}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-20 22:53:42', 10);
INSERT INTO `sys_oper_log` VALUES (188, '收藏', 2, 'com.ruoyi.eng.controller.ProductCollectController.edit()', 'POST', 1, 'admin', '研发部门', '/eng/productCollect/cancelCollect', '192.168.0.107', '内网IP', '{\"params\":{},\"productId\":2,\"userId\":1}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-20 22:53:47', 10);
INSERT INTO `sys_oper_log` VALUES (189, '收藏', 1, 'com.ruoyi.eng.controller.ProductCollectController.add()', 'POST', 1, 'admin', '研发部门', '/eng/productCollect/addCollect', '192.168.0.107', '内网IP', '{\"params\":{},\"productId\":2,\"userId\":1}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-20 22:54:54', 10);
INSERT INTO `sys_oper_log` VALUES (190, '收藏', 2, 'com.ruoyi.eng.controller.ProductCollectController.edit()', 'POST', 1, 'admin', '研发部门', '/eng/productCollect/cancelCollect', '192.168.0.107', '内网IP', '{\"params\":{},\"productId\":2,\"userId\":1}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-20 22:54:54', 9);
INSERT INTO `sys_oper_log` VALUES (191, '收藏', 1, 'com.ruoyi.eng.controller.ProductCollectController.add()', 'POST', 1, 'admin', '研发部门', '/eng/productCollect/addCollect', '192.168.0.107', '内网IP', '{\"params\":{},\"productId\":2,\"userId\":1}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-20 22:54:55', 9);
INSERT INTO `sys_oper_log` VALUES (192, '收藏', 2, 'com.ruoyi.eng.controller.ProductCollectController.edit()', 'POST', 1, 'admin', '研发部门', '/eng/productCollect/cancelCollect', '192.168.0.107', '内网IP', '{\"params\":{},\"productId\":2,\"userId\":1}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-20 22:54:55', 7);
INSERT INTO `sys_oper_log` VALUES (193, '收藏', 1, 'com.ruoyi.eng.controller.ProductCollectController.add()', 'POST', 1, 'admin', '研发部门', '/eng/productCollect/addCollect', '192.168.0.107', '内网IP', '{\"params\":{},\"productId\":2,\"userId\":1}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-20 22:54:56', 8);
INSERT INTO `sys_oper_log` VALUES (194, '收藏', 2, 'com.ruoyi.eng.controller.ProductCollectController.edit()', 'POST', 1, 'admin', '研发部门', '/eng/productCollect/cancelCollect', '192.168.0.107', '内网IP', '{\"params\":{},\"productId\":2,\"userId\":1}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-21 11:52:23', 30);
INSERT INTO `sys_oper_log` VALUES (195, '收藏', 1, 'com.ruoyi.eng.controller.ProductCollectController.add()', 'POST', 1, 'admin', '研发部门', '/eng/productCollect/addCollect', '192.168.0.107', '内网IP', '{\"params\":{},\"productId\":3,\"userId\":1}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-21 11:52:26', 15);
INSERT INTO `sys_oper_log` VALUES (196, '公司配置', 2, 'com.ruoyi.eng.controller.CompanyConfigController.edit()', 'PUT', 1, 'admin', '研发部门', '/eng/companyConfig', '127.0.0.1', '内网IP', '{\"address\":\"尖沙咀柯士甸路25號 永利大樓 2/F A室\",\"businessHours\":\"9-6pm\",\"carousel\":\"/profile/upload/2024/01/12/carousel1_20240112182218A003.jpg,/profile/upload/2024/01/12/carousel2_20240112182222A004.png\",\"cover\":\"/profile/upload/2024/01/12/cover_20240112182214A002.png\",\"createBy\":\"\",\"createTime\":\"2024-01-12 18:27:43\",\"email\":\"info@30eng.com.hk\",\"id\":1,\"intro\":\"<h3><strong class=\\\"ql-size-large\\\">關於叁拾工程</strong></h3><p><br></p><h5><span class=\\\"ql-size-large\\\" style=\\\"color: rgb(68, 68, 68);\\\">我們是專科專業工程團隊, 主要業務為:</span></h5><p><br></p><h6><span class=\\\"ql-size-large\\\" style=\\\"color: rgb(136, 136, 136);\\\">1. NeatRoot 品牌無土植物綠化系統</span></h6><h6><span class=\\\"ql-size-large\\\" style=\\\"color: rgb(136, 136, 136);\\\">2. 實木/複合木地板</span></h6><h6><span class=\\\"ql-size-large\\\" style=\\\"color: rgb(136, 136, 136);\\\">3. 戶外防水木地板</span></h6><h6><span class=\\\"ql-size-large\\\" style=\\\"color: rgb(136, 136, 136);\\\">4. 木地板清潔翻新及打磨工程</span></h6>\",\"lat\":22.3,\"lng\":114.18,\"logo\":\"/profile/upload/2024/01/12/logo_20240112182207A001.png\",\"name\":\"叁拾工程有限公司\",\"params\":{},\"phone\":\"9519-3556\",\"updateBy\":\"\",\"updateTime\":\"2024-01-27 12:56:42\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-27 12:56:42', 19);

-- ----------------------------
-- Table structure for sys_post
-- ----------------------------
DROP TABLE IF EXISTS `sys_post`;
CREATE TABLE `sys_post`  (
  `post_id` bigint NOT NULL AUTO_INCREMENT COMMENT '岗位ID',
  `post_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '岗位编码',
  `post_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '岗位名称',
  `post_sort` int NOT NULL COMMENT '显示顺序',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`post_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '岗位信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_post
-- ----------------------------
INSERT INTO `sys_post` VALUES (1, 'ceo', '董事长', 1, '0', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_post` VALUES (2, 'se', '项目经理', 2, '0', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_post` VALUES (3, 'hr', '人力资源', 3, '0', 'admin', '2024-01-08 23:45:26', '', NULL, '');
INSERT INTO `sys_post` VALUES (4, 'user', '普通员工', 4, '0', 'admin', '2024-01-08 23:45:26', '', NULL, '');

-- ----------------------------
-- Table structure for sys_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_role`;
CREATE TABLE `sys_role`  (
  `role_id` bigint NOT NULL AUTO_INCREMENT COMMENT '角色ID',
  `role_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '角色名称',
  `role_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '角色权限字符串',
  `role_sort` int NOT NULL COMMENT '显示顺序',
  `data_scope` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '1' COMMENT '数据范围（1：全部数据权限 2：自定数据权限 3：本部门数据权限 4：本部门及以下数据权限）',
  `menu_check_strictly` tinyint(1) NULL DEFAULT 1 COMMENT '菜单树选择项是否关联显示',
  `dept_check_strictly` tinyint(1) NULL DEFAULT 1 COMMENT '部门树选择项是否关联显示',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '角色状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`role_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '角色信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_role
-- ----------------------------
INSERT INTO `sys_role` VALUES (1, '超级管理员', 'admin', 1, '1', 1, 1, '0', '0', 'admin', '2024-01-08 23:45:26', '', NULL, '超级管理员');
INSERT INTO `sys_role` VALUES (2, '普通角色', 'common', 2, '2', 1, 1, '0', '0', 'admin', '2024-01-08 23:45:26', 'admin', '2024-01-09 00:10:11', '普通角色');

-- ----------------------------
-- Table structure for sys_role_dept
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_dept`;
CREATE TABLE `sys_role_dept`  (
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `dept_id` bigint NOT NULL COMMENT '部门ID',
  PRIMARY KEY (`role_id`, `dept_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '角色和部门关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_role_dept
-- ----------------------------
INSERT INTO `sys_role_dept` VALUES (2, 100);
INSERT INTO `sys_role_dept` VALUES (2, 101);
INSERT INTO `sys_role_dept` VALUES (2, 105);

-- ----------------------------
-- Table structure for sys_role_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_menu`;
CREATE TABLE `sys_role_menu`  (
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `menu_id` bigint NOT NULL COMMENT '菜单ID',
  PRIMARY KEY (`role_id`, `menu_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '角色和菜单关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_role_menu
-- ----------------------------
INSERT INTO `sys_role_menu` VALUES (2, 1);
INSERT INTO `sys_role_menu` VALUES (2, 2);
INSERT INTO `sys_role_menu` VALUES (2, 3);
INSERT INTO `sys_role_menu` VALUES (2, 100);
INSERT INTO `sys_role_menu` VALUES (2, 101);
INSERT INTO `sys_role_menu` VALUES (2, 102);
INSERT INTO `sys_role_menu` VALUES (2, 103);
INSERT INTO `sys_role_menu` VALUES (2, 104);
INSERT INTO `sys_role_menu` VALUES (2, 105);
INSERT INTO `sys_role_menu` VALUES (2, 106);
INSERT INTO `sys_role_menu` VALUES (2, 107);
INSERT INTO `sys_role_menu` VALUES (2, 108);
INSERT INTO `sys_role_menu` VALUES (2, 109);
INSERT INTO `sys_role_menu` VALUES (2, 110);
INSERT INTO `sys_role_menu` VALUES (2, 111);
INSERT INTO `sys_role_menu` VALUES (2, 112);
INSERT INTO `sys_role_menu` VALUES (2, 113);
INSERT INTO `sys_role_menu` VALUES (2, 114);
INSERT INTO `sys_role_menu` VALUES (2, 115);
INSERT INTO `sys_role_menu` VALUES (2, 116);
INSERT INTO `sys_role_menu` VALUES (2, 117);
INSERT INTO `sys_role_menu` VALUES (2, 500);
INSERT INTO `sys_role_menu` VALUES (2, 501);
INSERT INTO `sys_role_menu` VALUES (2, 1000);
INSERT INTO `sys_role_menu` VALUES (2, 1001);
INSERT INTO `sys_role_menu` VALUES (2, 1002);
INSERT INTO `sys_role_menu` VALUES (2, 1003);
INSERT INTO `sys_role_menu` VALUES (2, 1004);
INSERT INTO `sys_role_menu` VALUES (2, 1005);
INSERT INTO `sys_role_menu` VALUES (2, 1006);
INSERT INTO `sys_role_menu` VALUES (2, 1007);
INSERT INTO `sys_role_menu` VALUES (2, 1008);
INSERT INTO `sys_role_menu` VALUES (2, 1009);
INSERT INTO `sys_role_menu` VALUES (2, 1010);
INSERT INTO `sys_role_menu` VALUES (2, 1011);
INSERT INTO `sys_role_menu` VALUES (2, 1012);
INSERT INTO `sys_role_menu` VALUES (2, 1013);
INSERT INTO `sys_role_menu` VALUES (2, 1014);
INSERT INTO `sys_role_menu` VALUES (2, 1015);
INSERT INTO `sys_role_menu` VALUES (2, 1016);
INSERT INTO `sys_role_menu` VALUES (2, 1017);
INSERT INTO `sys_role_menu` VALUES (2, 1018);
INSERT INTO `sys_role_menu` VALUES (2, 1019);
INSERT INTO `sys_role_menu` VALUES (2, 1020);
INSERT INTO `sys_role_menu` VALUES (2, 1021);
INSERT INTO `sys_role_menu` VALUES (2, 1022);
INSERT INTO `sys_role_menu` VALUES (2, 1023);
INSERT INTO `sys_role_menu` VALUES (2, 1024);
INSERT INTO `sys_role_menu` VALUES (2, 1025);
INSERT INTO `sys_role_menu` VALUES (2, 1026);
INSERT INTO `sys_role_menu` VALUES (2, 1027);
INSERT INTO `sys_role_menu` VALUES (2, 1028);
INSERT INTO `sys_role_menu` VALUES (2, 1029);
INSERT INTO `sys_role_menu` VALUES (2, 1030);
INSERT INTO `sys_role_menu` VALUES (2, 1031);
INSERT INTO `sys_role_menu` VALUES (2, 1032);
INSERT INTO `sys_role_menu` VALUES (2, 1033);
INSERT INTO `sys_role_menu` VALUES (2, 1034);
INSERT INTO `sys_role_menu` VALUES (2, 1035);
INSERT INTO `sys_role_menu` VALUES (2, 1036);
INSERT INTO `sys_role_menu` VALUES (2, 1037);
INSERT INTO `sys_role_menu` VALUES (2, 1038);
INSERT INTO `sys_role_menu` VALUES (2, 1039);
INSERT INTO `sys_role_menu` VALUES (2, 1040);
INSERT INTO `sys_role_menu` VALUES (2, 1041);
INSERT INTO `sys_role_menu` VALUES (2, 1042);
INSERT INTO `sys_role_menu` VALUES (2, 1043);
INSERT INTO `sys_role_menu` VALUES (2, 1044);
INSERT INTO `sys_role_menu` VALUES (2, 1045);
INSERT INTO `sys_role_menu` VALUES (2, 1046);
INSERT INTO `sys_role_menu` VALUES (2, 1047);
INSERT INTO `sys_role_menu` VALUES (2, 1048);
INSERT INTO `sys_role_menu` VALUES (2, 1049);
INSERT INTO `sys_role_menu` VALUES (2, 1050);
INSERT INTO `sys_role_menu` VALUES (2, 1051);
INSERT INTO `sys_role_menu` VALUES (2, 1052);
INSERT INTO `sys_role_menu` VALUES (2, 1053);
INSERT INTO `sys_role_menu` VALUES (2, 1054);
INSERT INTO `sys_role_menu` VALUES (2, 1055);
INSERT INTO `sys_role_menu` VALUES (2, 1056);
INSERT INTO `sys_role_menu` VALUES (2, 1057);
INSERT INTO `sys_role_menu` VALUES (2, 1058);
INSERT INTO `sys_role_menu` VALUES (2, 1059);
INSERT INTO `sys_role_menu` VALUES (2, 1060);

-- ----------------------------
-- Table structure for sys_user
-- ----------------------------
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user`  (
  `user_id` bigint NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `dept_id` bigint NULL DEFAULT NULL COMMENT '部门ID',
  `user_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '用户账号',
  `nick_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '用户昵称',
  `user_type` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '00' COMMENT '用户类型（00系统用户）',
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '用户邮箱',
  `phonenumber` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '手机号码',
  `sex` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '用户性别（0男 1女 2未知）',
  `avatar` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '头像地址',
  `password` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '密码',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '帐号状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `login_ip` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '最后登录IP',
  `login_date` datetime NULL DEFAULT NULL COMMENT '最后登录时间',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`user_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_user
-- ----------------------------
INSERT INTO `sys_user` VALUES (1, 103, 'admin', '30ENG', '00', '30ENG@163.com', '15888888888', '1', '/profile/upload/2024/01/12/avatar.png', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '192.168.0.101', '2024-01-27 12:55:46', 'admin', '2024-01-08 23:45:26', '', '2024-01-27 12:55:46', '管理员');
INSERT INTO `sys_user` VALUES (2, NULL, '13529312478', '孙先生', '00', '1074237988@qq.com', '13529312478', '0', '', '$2a$10$TletiAanvPAkeyWOkcI0A.coR4WmymLaZAgmJF8eIfxsSJvOwo2vm', '0', '0', '127.0.0.1', '2024-01-13 22:01:25', '', '2024-01-13 21:59:07', '', '2024-01-13 22:01:25', NULL);

-- ----------------------------
-- Table structure for sys_user_post
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_post`;
CREATE TABLE `sys_user_post`  (
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `post_id` bigint NOT NULL COMMENT '岗位ID',
  PRIMARY KEY (`user_id`, `post_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户与岗位关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_user_post
-- ----------------------------
INSERT INTO `sys_user_post` VALUES (1, 1);
INSERT INTO `sys_user_post` VALUES (2, 2);

-- ----------------------------
-- Table structure for sys_user_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_role`;
CREATE TABLE `sys_user_role`  (
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `role_id` bigint NOT NULL COMMENT '角色ID',
  PRIMARY KEY (`user_id`, `role_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户和角色关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_user_role
-- ----------------------------
INSERT INTO `sys_user_role` VALUES (1, 1);
INSERT INTO `sys_user_role` VALUES (2, 2);

SET FOREIGN_KEY_CHECKS = 1;
