/*
 Navicat Premium Data Transfer

 Source Server         : localhost_3306
 Source Server Type    : MySQL
 Source Server Version : 80300 (8.3.0)
 Source Host           : localhost:3306
 Source Schema         : ai

 Target Server Type    : MySQL
 Target Server Version : 80300 (8.3.0)
 File Encoding         : 65001

 Date: 19/04/2026 16:46:55
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for address
-- ----------------------------
DROP TABLE IF EXISTS `address`;
CREATE TABLE `address` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'id',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '收货人名',
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '地址',
  `info` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '具体地址',
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '联系电话',
  `user_id` int DEFAULT NULL COMMENT '用户id',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='收货地址管理';

-- ----------------------------
-- Records of address
-- ----------------------------
BEGIN;
INSERT INTO `address` (`id`, `name`, `address`, `info`, `phone`, `user_id`) VALUES (1, '小李 ', '兰州市', '123号', '17988887777', 1);
COMMIT;

-- ----------------------------
-- Table structure for banner
-- ----------------------------
DROP TABLE IF EXISTS `banner`;
CREATE TABLE `banner` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'id',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '说明',
  `img` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '封面',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='轮播图管理';

-- ----------------------------
-- Records of banner
-- ----------------------------
BEGIN;
INSERT INTO `banner` (`id`, `name`, `img`) VALUES (1, '我们为您的每一笔交易保驾护航！', 'http://127.0.0.1:9090/web/download/b9231ee2cfcc4e7493c158f5c1888e07.jpeg');
INSERT INTO `banner` (`id`, `name`, `img`) VALUES (2, '每一件二手物品，都是独一无二的故事！', 'http://127.0.0.1:9090/web/download/1dee653928c145dbae91804d6ae46aeb.jpg');
INSERT INTO `banner` (`id`, `name`, `img`) VALUES (3, '让闲置物品重获新生，环保又省钱！', 'http://127.0.0.1:9090/web/download/5ababfe516e9466c98bbde630b6ad3b9.jpg');
COMMIT;

-- ----------------------------
-- Table structure for chat
-- ----------------------------
DROP TABLE IF EXISTS `chat`;
CREATE TABLE `chat` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'id',
  `text` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '文本内容',
  `type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '文本类型',
  `time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '创建时间',
  `from_user_id` int DEFAULT NULL COMMENT '来自用户id',
  `to_user_id` int DEFAULT NULL COMMENT '发往用户id',
  `is_read` tinyint DEFAULT NULL COMMENT '是否已读',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='聊天管理';

-- ----------------------------
-- Records of chat
-- ----------------------------
BEGIN;
INSERT INTO `chat` (`id`, `text`, `type`, `time`, `from_user_id`, `to_user_id`, `is_read`) VALUES (15, '123', '文字', '2026/11/11 11:11:11', 1, 3, 1);
COMMIT;

-- ----------------------------
-- Table structure for collect
-- ----------------------------
DROP TABLE IF EXISTS `collect`;
CREATE TABLE `collect` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'id',
  `user_id` int DEFAULT NULL COMMENT '用户id',
  `item_id` int DEFAULT NULL COMMENT '收藏id',
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_id` (`user_id`,`item_id`)
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='收藏管理';

-- ----------------------------
-- Records of collect
-- ----------------------------
BEGIN;
INSERT INTO `collect` (`id`, `user_id`, `item_id`) VALUES (23, 1, 4);
INSERT INTO `collect` (`id`, `user_id`, `item_id`) VALUES (20, 1, 5);
INSERT INTO `collect` (`id`, `user_id`, `item_id`) VALUES (21, 1, 6);
INSERT INTO `collect` (`id`, `user_id`, `item_id`) VALUES (22, 1, 11);
COMMIT;

-- ----------------------------
-- Table structure for goods
-- ----------------------------
DROP TABLE IF EXISTS `goods`;
CREATE TABLE `goods` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'id',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '名称',
  `img` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '商品主图',
  `img_list` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '更多图片',
  `type_id` int DEFAULT NULL COMMENT '分类id',
  `price` decimal(10,2) DEFAULT NULL COMMENT '售价',
  `re_price` decimal(10,2) DEFAULT NULL COMMENT '原价',
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '商品详情描述',
  `place` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '商品所在地',
  `shipment` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '发货设置',
  `user_id` int DEFAULT NULL COMMENT '所属用户id',
  `num` int DEFAULT NULL COMMENT '浏览量',
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '状态',
  `quality` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '商品成色',
  `date` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '发布日期',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='闲置商品管理';

-- ----------------------------
-- Records of goods
-- ----------------------------
BEGIN;
INSERT INTO `goods` (`id`, `name`, `img`, `img_list`, `type_id`, `price`, `re_price`, `content`, `place`, `shipment`, `user_id`, `num`, `status`, `quality`, `date`) VALUES (1, 'Nike 纯色抽绳束口大容量旅行 织物 书包背包双肩包 常规 男女同款速来', 'http://127.0.0.1:9090/web/download/3e846c9c123d4eb88046decabc4eb101.png', 'http://127.0.0.1:9090/web/download/c81e9e90aa5440b08b6614e9952a8bea.png,http://127.0.0.1:9090/web/download/fb4d9784ca1c4b99acf25ac2f4bc09bc.png', 2, 188.88, 499.00, '<p><span style=\"color: rgb(31, 31, 31); background-color: rgb(255, 255, 255);\">全新未拆封使用 三标齐全<br>高43cm宽16cm长30cm<br>面料采用BF进口优质聚酯纤维<br>这款双肩包我可以称之为nk颜值最高的一款之一双肩包店主亲测拍照特别出片无论是男女都非常百搭高颜值包包不分性别<br>亲自拍摄 所见即所得<br>书包整体超有设计感 内里采用iPad笔记本专属夹层 主空间内里无论是旅游 装书 使用容量都可以轻松满足 特别百搭 日常穿着搭配上这款双肩包 特别显干净 白搭 这款双肩包无论是性颜值 容量 都是无敌的存在 非常有性价比 喜欢的宝宝赶快冲 送人也非常有面子哦</span></p>', '兰州市', '包邮', 1, 20, '已上架', '全新', '2026-1-1');
INSERT INTO `goods` (`id`, `name`, `img`, `img_list`, `type_id`, `price`, `re_price`, `content`, `place`, `shipment`, `user_id`, `num`, `status`, `quality`, `date`) VALUES (2, '全新瑞典gastonluga户外防水双肩背包男女通用大容量电脑书包16寸', 'http://127.0.0.1:9090/web/download/7982f385d707421d91ebcaa72196f7d0.png', 'http://127.0.0.1:9090/web/download/9be1fa578db445bea5757e78cfd4ac34.png', 2, 158.00, 399.00, '<p><span style=\"color: rgb(31, 31, 31); background-color: rgb(255, 255, 255);\">全新未拆封带全套官方精美靓丽包装，质量肯定是有保障，哪个城市都包邮包括新疆，不喜欢也支持退换货，可放心入手<br><br>颜色：典雅黑1.0版本（2.0升级款也有）<br>材质：100%防水高档皮质<br>包装：送防尘袋、盒装、吊牌</span></p>', '兰州市', '包邮', 1, 5, '已上架', '全新', '2026-1-1');
INSERT INTO `goods` (`id`, `name`, `img`, `img_list`, `type_id`, `price`, `re_price`, `content`, `place`, `shipment`, `user_id`, `num`, `status`, `quality`, `date`) VALUES (3, '家用学习打印机', 'http://127.0.0.1:9090/web/download/7616f5348f2e4a42b2850c55e9dae103.png', 'http://127.0.0.1:9090/web/download/bf6aa54d70b946fdbe848955cf06a6fd.png', 5, 220.00, 399.00, '<p><span style=\"color: rgb(31, 31, 31); background-color: rgb(255, 255, 255);\">完好，用不上了，220元出</span></p>', '兰州市', '包邮', 1, 9, '已上架', '7成新', '2025-10-26');
INSERT INTO `goods` (`id`, `name`, `img`, `img_list`, `type_id`, `price`, `re_price`, `content`, `place`, `shipment`, `user_id`, `num`, `status`, `quality`, `date`) VALUES (4, 'Fujifilm/富士拍立得mini12，粉色款', 'http://127.0.0.1:9090/web/download/a4654f44fcf4428c8763d2ca64110988.png', 'http://127.0.0.1:9090/web/download/ba2496b2435842c59944abf7cf2d3e09.png', 1, 129.00, 596.00, '<p><span style=\"color: rgb(31, 31, 31); background-color: rgb(255, 255, 255);\">几乎全新，颜值超高！配有透明壳和链子，方便携带。功能完好无损，适合喜欢拍照的小伙伴。</span></p>', '兰州市', '包邮', 1, 44, '已上架', '9成新', '2026-1-1');
INSERT INTO `goods` (`id`, `name`, `img`, `img_list`, `type_id`, `price`, `re_price`, `content`, `place`, `shipment`, `user_id`, `num`, `status`, `quality`, `date`) VALUES (5, 'DALTON德海顿牡蛎面膜小样', 'http://127.0.0.1:9090/web/download/33f171e87fd147ae848db7277dfe9d81.png', 'http://127.0.0.1:9090/web/download/33ac7fc4176a43cf8085e1cfa771e7cf.png', 4, 88.00, 398.00, '<p><span style=\"color: rgb(31, 31, 31); background-color: rgb(255, 255, 255);\">5m l一片，一共10 片，相当于一瓶正装的量，全新未拆封！日期新鲜到27年，专门改善毛孔粗大的肌肤均密面膜，一片就是一次用量，携带方便。正品保证测试</span></p>', '兰州市', '包邮', 1, 28, '已上架', '全新', '2026-1-1');
INSERT INTO `goods` (`id`, `name`, `img`, `img_list`, `type_id`, `price`, `re_price`, `content`, `place`, `shipment`, `user_id`, `num`, `status`, `quality`, `date`) VALUES (6, 'iPad2022款10代256G', 'http://127.0.0.1:9090/web/download/eae5faa4eff54613ae74dcbfce1ce173.png', 'http://127.0.0.1:9090/web/download/71cc37b7a3af4975a35b5bd71d2382bf.png', 1, 1099.00, 2699.00, '<p><span style=\"color: rgb(31, 31, 31); background-color: rgb(255, 255, 255);\">预算低的来！！！送笔出一台女生自用<br>iPad2022款10代256G功能正常系统流畅电池健康高:<br>ipad全部功能正常屏幕没有划痕，电池健康95左右的寿命，很难得！打游戏追剧画图都可以用很久！<br>机器基本上没怎么用过，外观成色99新，配置非常好，尺寸10.9英寸屏幕，内存256g内存，id已经退了<br>配件有充电器，贴膜，保护套，爽快下单不砍价还额外送一支触控笔！</span></p>', '兰州市', '包邮', 1, 23, '已售出', '全新', '2026-1-1');
INSERT INTO `goods` (`id`, `name`, `img`, `img_list`, `type_id`, `price`, `re_price`, `content`, `place`, `shipment`, `user_id`, `num`, `status`, `quality`, `date`) VALUES (7, '自用 iPhone 12 Pro 6GB 128GB，几乎全新，白色', 'http://127.0.0.1:9090/web/download/6bac878fb2f14dd4969ea67115023d06.png', 'http://127.0.0.1:9090/web/download/768cd79c980a49bcba060c97602d7a1a.png', 1, 1000.00, 8000.00, '<p><span style=\"color: rgb(31, 31, 31); background-color: rgb(255, 255, 255);\">自用 iPhone 12 Pro 6GB 128GB，几乎全新，白色</span></p>', '兰州市', '包邮', 1, 6, '已上架', '7成新', '2026-1-1');
INSERT INTO `goods` (`id`, `name`, `img`, `img_list`, `type_id`, `price`, `re_price`, `content`, `place`, `shipment`, `user_id`, `num`, `status`, `quality`, `date`) VALUES (8, '【九件套含眼影】全新未拆花知晓彩妆礼盒', 'http://127.0.0.1:9090/web/download/0903683534f642b6b96314d27423d72c.png', 'http://127.0.0.1:9090/web/download/959c4b3cd6554684aa8d1e0770a6614a.png', 4, 185.00, 360.00, '<p><span style=\"color: rgb(31, 31, 31); background-color: rgb(255, 255, 255);\">自组礼盒送生日礼/伴手礼物/送闺蜜/送女朋友/送自己都可以，保真 保真 只卖正品！！全新未拆封，新日期！！发货快递箱子是花知晓原装的盒子，会包泡沫袋打包好！<br>注：实物拆封仅展示，发货发全新未拆封的~</span></p><p><span style=\"color: rgb(31, 31, 31); background-color: rgb(255, 255, 255);\">花知晓眼影<br>贝壳珍珠眼影：01珍珠、02贝壳、03深海<br>贝壳珍珠腮红：01樱花珍珠<br>仲夏夜提亮遮瑕：WH01白玉晶石、pk02小雪珍珠、VA03香草白巧<br>羊毛点彩刷（<br>花知晓拇指粉扑*1<br>花知晓发夹*1<br>拉菲草附赠<br>贺卡附赠<br>花知晓中礼盒*1（不包运损）</span></p>', '兰州市', '包邮', 3, 2, '已上架', '全新', '2026-1-1');
INSERT INTO `goods` (`id`, `name`, `img`, `img_list`, `type_id`, `price`, `re_price`, `content`, `place`, `shipment`, `user_id`, `num`, `status`, `quality`, `date`) VALUES (9, '拼单【李佳琦直播间】NEXXUS 耐致角蛋白修护护理发膜', 'http://127.0.0.1:9090/web/download/2fb2bcc5afea41d99bf150067dc3f587.png', 'http://127.0.0.1:9090/web/download/892ad691233e4d69aa8e0aaf2410ae00.png', 4, 148.00, 378.00, '<p><span style=\"color: rgb(31, 31, 31); background-color: rgb(255, 255, 255);\">出nexxus发膜200ml 到手4个50ml中样<br><br>不讲价<br>爽快直接拍<br>收到立马发货<br>不退不换<br>非偏远都包邮</span></p>', '兰州市', '包邮', 2, 1, '已上架', '全新', '2026-1-1');
INSERT INTO `goods` (`id`, `name`, `img`, `img_list`, `type_id`, `price`, `re_price`, `content`, `place`, `shipment`, `user_id`, `num`, `status`, `quality`, `date`) VALUES (10, '正版麦乐微美银魂盲盒第一弹系列', 'http://127.0.0.1:9090/web/download/8ade4ce476a841a1a0489a70bf3af3d7.png', 'http://127.0.0.1:9090/web/download/8a603f367ffe415f89dc3cd25da06524.png', 3, 319.00, 699.00, '<p><span style=\"color: rgb(31, 31, 31); background-color: rgb(255, 255, 255);\">端盒12款不重复319元【包邮】</span></p><p><span style=\"color: rgb(31, 31, 31); background-color: rgb(255, 255, 255);\">官方正版外盒带防伪码，疑假勿扰。</span></p><p><span style=\"color: rgb(31, 31, 31); background-color: rgb(255, 255, 255);\">图文描述写过的重复问不再回复。</span></p>', '兰州市', '包邮', 3, 5, '已上架', '全新', '2026-1-1');
INSERT INTO `goods` (`id`, `name`, `img`, `img_list`, `type_id`, `price`, `re_price`, `content`, `place`, `shipment`, `user_id`, `num`, `status`, `quality`, `date`) VALUES (11, '正品POP MART/泡泡玛特泡泡玛特鬼灭之刃诞生花系列盲盒手办潮玩摆件', 'http://127.0.0.1:9090/web/download/600689de16974e3fb3fd44b43f3e32a8.png', 'http://127.0.0.1:9090/web/download/2583f62c71d64bbdbfd0de15ab2969b5.png', 3, 980.00, 1299.00, '<p><span style=\"color: rgb(31, 31, 31); background-color: rgb(255, 255, 255);\">官方正版外盒带防伪码，疑假勿扰。</span></p><p><span style=\"color: rgb(31, 31, 31); background-color: rgb(255, 255, 255);\">端盒款盲盒款【全新未拆封概率出隐藏款】</span></p><p><span style=\"color: rgb(31, 31, 31); background-color: rgb(255, 255, 255);\">端盒款12个不重复980元（包邮）</span></p>', '兰州市', '包邮', 2, 9, '已上架', '全新', '2026-1-1');
COMMIT;

-- ----------------------------
-- Table structure for notice
-- ----------------------------
DROP TABLE IF EXISTS `notice`;
CREATE TABLE `notice` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'id',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '标题',
  `info` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '内容',
  `time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='公告管理';

-- ----------------------------
-- Records of notice
-- ----------------------------
BEGIN;
INSERT INTO `notice` (`id`, `name`, `info`, `time`) VALUES (1, '二手交易安全提醒', '近期我们发现一些用户在交易过程中遭遇诈骗，请大家务必注意以下几点：\n不要随意泄露个人信息。选择可信赖的交易方式，尽量面交。\n', '2025-11-10 16:58:43');
INSERT INTO `notice` (`id`, `name`, `info`, `time`) VALUES (2, '平台系统升级公告', '为了提升用户体验，我们将于2025年11月11日进行系统升级。升级期间，平台将暂时无法访问，预计持续时间为4小时。感谢您的理解与支持！', '2025-11-10 16:59:01');
COMMIT;

-- ----------------------------
-- Table structure for orders
-- ----------------------------
DROP TABLE IF EXISTS `orders`;
CREATE TABLE `orders` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'id',
  `no` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '订单号',
  `item_id` int DEFAULT NULL COMMENT '商品id',
  `item_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '商品名称',
  `item_img` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '商品图片',
  `from_id` int DEFAULT NULL COMMENT '卖家id',
  `to_id` int DEFAULT NULL COMMENT '买家id',
  `price` decimal(10,2) DEFAULT NULL COMMENT '价格',
  `time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '下单时间',
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '状态',
  `to_rate` int DEFAULT NULL COMMENT '买家评分',
  `to_review` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '买家评价',
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '省市区',
  `info` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '详细地址',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '收货人姓名',
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '收货人联系方式',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='商品订单管理';

-- ----------------------------
-- Records of orders
-- ----------------------------
BEGIN;
INSERT INTO `orders` (`id`, `no`, `item_id`, `item_name`, `item_img`, `from_id`, `to_id`, `price`, `time`, `status`, `to_rate`, `to_review`, `address`, `info`, `name`, `phone`) VALUES (1, '20260407223027316429', 7, 'iPad2022款10代256G', 'http://127.0.0.1:9090/web/download/eae5faa4eff54613ae74dcbfce1ce173.png', 4, 1, 1099.00, '2026-04-07 22:30:27', '待支付', NULL, NULL, '兰州市', '123号', '小李', '198777776666');
COMMIT;

-- ----------------------------
-- Table structure for sys_admin
-- ----------------------------
DROP TABLE IF EXISTS `sys_admin`;
CREATE TABLE `sys_admin` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'id',
  `username` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户名',
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '密码',
  `nickname` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '昵称',
  `avatar_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '头像',
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '邮箱',
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '电话',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='管理员管理';

-- ----------------------------
-- Records of sys_admin
-- ----------------------------
BEGIN;
INSERT INTO `sys_admin` (`id`, `username`, `password`, `nickname`, `avatar_url`, `email`, `phone`) VALUES (1, 'lijie', 'lijie', '管理员', 'http://127.0.0.1:9090/web/download/fb1ee38bac7b4d489017eca589fea52b.jpg', 'admin@email.com', '18888888888');
COMMIT;

-- ----------------------------
-- Table structure for sys_user
-- ----------------------------
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'id',
  `username` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户名',
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '密码',
  `nickname` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '昵称',
  `avatar_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '头像',
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '邮箱',
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '电话',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='用户管理';

-- ----------------------------
-- Records of sys_user
-- ----------------------------
BEGIN;
INSERT INTO `sys_user` (`id`, `username`, `password`, `nickname`, `avatar_url`, `email`, `phone`) VALUES (1, '111', '111', '小李', 'http://127.0.0.1:9090/web/download/3fad540e3a354b8f8027866af32287b4.jpg', 'user@email.com', '18888888888');
INSERT INTO `sys_user` (`id`, `username`, `password`, `nickname`, `avatar_url`, `email`, `phone`) VALUES (2, '222', '222', '小张', 'http://127.0.0.1:9090/web/download/cfe562bb53aa44c595af8222ee2f4fd3.webp', 'xiaodu@qq.com', '17899998888');
INSERT INTO `sys_user` (`id`, `username`, `password`, `nickname`, `avatar_url`, `email`, `phone`) VALUES (3, '333', '333', '小何', 'http://127.0.0.1:9090/web/download/a67a052d33d24c92b0a9704e2bfb98f2.webp', 'wanglanhua@163.com', '18988887777');
COMMIT;

-- ----------------------------
-- Table structure for type
-- ----------------------------
DROP TABLE IF EXISTS `type`;
CREATE TABLE `type` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'id',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '分类名称',
  `info` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '描述',
  `icon` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '图标',
  `img` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '推荐图',
  `status` tinyint DEFAULT NULL COMMENT '是否推荐',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='商品分类管理';

-- ----------------------------
-- Records of type
-- ----------------------------
BEGIN;
INSERT INTO `type` (`id`, `name`, `info`, `icon`, `img`, `status`) VALUES (1, '手机 /数码', '热门装备放心入', 'http://127.0.0.1:9090/web/download/ccb38eaac152473a9f8b2ecb55792301.png', 'http://127.0.0.1:9090/web/download/2ceac0d926b6489d8da255855c40d92f.png', 1);
INSERT INTO `type` (`id`, `name`, `info`, `icon`, `img`, `status`) VALUES (2, '服饰 /箱包', '时尚产品低价淘', 'http://127.0.0.1:9090/web/download/00ebbc91d8b243289022bb232beb954f.webp', 'http://127.0.0.1:9090/web/download/95a40b34788b47668e4f2876cabf854e.png', 1);
INSERT INTO `type` (`id`, `name`, `info`, `icon`, `img`, `status`) VALUES (3, '卡券 /潮玩', '吃喝玩乐放心购', 'http://127.0.0.1:9090/web/download/d7fd25e31a644436b2d7adb341ae25e3.webp', 'http://127.0.0.1:9090/web/download/31043562790647bcbc0326b994af9200.png', 1);
INSERT INTO `type` (`id`, `name`, `info`, `icon`, `img`, `status`) VALUES (4, '美妆 /个护', '呵护健康美丽随', 'http://127.0.0.1:9090/web/download/3ccdd2dbe0f84c75aa5d14c4ea8be9f1.webp', 'http://127.0.0.1:9090/web/download/5e50e09b865a4260a1b53f901ebfc4cb.png', 1);
INSERT INTO `type` (`id`, `name`, `info`, `icon`, `img`, `status`) VALUES (5, '图书 /游戏', '阅读娱乐一站购', 'http://127.0.0.1:9090/web/download/5386c23960e842f790be28e6410fa57d.webp', 'http://127.0.0.1:9090/web/download/b361e373bfca4e609cdaa4e4ebc869dd.png', 0);
COMMIT;

SET FOREIGN_KEY_CHECKS = 1;
