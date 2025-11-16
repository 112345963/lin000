/*
Navicat MySQL Data Transfer

Source Server         : localhost
Source Server Version : 50717
Source Host           : localhost:3306
Source Database       : zaixiantushujieyue

Target Server Type    : MYSQL
Target Server Version : 50717
File Encoding         : 65001

Date: 2025-10-18 11:08:53
*/

SET FOREIGN_KEY_CHECKS=0;

-- ----------------------------
-- Table structure for config
-- ----------------------------
DROP TABLE IF EXISTS `config`;
CREATE TABLE `config` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(100) NOT NULL COMMENT '配置参数名称',
  `value` varchar(100) DEFAULT NULL COMMENT '配置参数值',
  `url` varchar(500) DEFAULT NULL COMMENT 'url',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8 COMMENT='配置文件';

-- ----------------------------
-- Records of config
-- ----------------------------
INSERT INTO `config` VALUES ('1', 'picture1', 'upload/1760711134738.webp', null);
INSERT INTO `config` VALUES ('2', 'picture2', 'upload/1760711117807.jpeg', null);
INSERT INTO `config` VALUES ('3', 'picture3', 'upload/1760711162200.jpg', null);

-- ----------------------------
-- Table structure for discusstushuxinxi
-- ----------------------------
DROP TABLE IF EXISTS `discusstushuxinxi`;
CREATE TABLE `discusstushuxinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint(20) NOT NULL COMMENT '关联表id',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `avatarurl` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `nickname` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户名',
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '评论内容',
  `reply` longtext COLLATE utf8mb4_unicode_ci COMMENT '回复内容',
  `thumbsupnum` int(11) DEFAULT '0' COMMENT '赞',
  `crazilynum` int(11) DEFAULT '0' COMMENT '踩',
  `istop` int(11) DEFAULT '0' COMMENT '置顶(1:置顶,0:非置顶)',
  `tuserids` longtext COLLATE utf8mb4_unicode_ci COMMENT '赞用户ids',
  `cuserids` longtext COLLATE utf8mb4_unicode_ci COMMENT '踩用户ids',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='图书信息评论表';

-- ----------------------------
-- Records of discusstushuxinxi
-- ----------------------------
INSERT INTO `discusstushuxinxi` VALUES ('1', '2025-10-18 00:20:09', '19', '1760717243294', 'upload/1760717236390.jpg', 'wangwu', '<p>不错</p>', null, '0', '0', '0', null, null);

-- ----------------------------
-- Table structure for storeup
-- ----------------------------
DROP TABLE IF EXISTS `storeup`;
CREATE TABLE `storeup` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `refid` bigint(20) DEFAULT NULL COMMENT '商品id',
  `tablename` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '表名',
  `name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '名称',
  `picture` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片',
  `type` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '1' COMMENT '类型',
  `inteltype` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '推荐类型',
  `remark` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='收藏表';

-- ----------------------------
-- Records of storeup
-- ----------------------------
INSERT INTO `storeup` VALUES ('8', '2025-10-17 23:45:56', '1760702443784', '19', 'tushuxinxi', '大学英语四级考试真题', 'upload/1760710243244.jpg', '1', '考试/教材', null);
INSERT INTO `storeup` VALUES ('9', '2025-10-18 00:04:52', '1760717028951', '18', 'tushuxinxi', '明朝那些事儿', 'upload/1760710266012.jpg', '1', '历史传记', null);
INSERT INTO `storeup` VALUES ('10', '2025-10-18 00:09:25', '1760717243294', '18', 'tushuxinxi', '明朝那些事儿', 'upload/1760710266012.jpg', '1', '历史传记', null);

-- ----------------------------
-- Table structure for token
-- ----------------------------
DROP TABLE IF EXISTS `token`;
CREATE TABLE `token` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `username` varchar(100) NOT NULL COMMENT '用户名',
  `tablename` varchar(100) DEFAULT NULL COMMENT '表名',
  `role` varchar(100) DEFAULT NULL COMMENT '角色',
  `token` varchar(200) NOT NULL COMMENT '密码',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  `expiratedtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '过期时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8 COMMENT='token表';

-- ----------------------------
-- Records of token
-- ----------------------------
INSERT INTO `token` VALUES ('7', '1760702443782', 'u202510001', 'yonghu', '用户', '6d4bdj9yw3b54plftlniwla39iqs3l8h', '2025-10-17 22:12:38', '2025-10-17 23:12:39');
INSERT INTO `token` VALUES ('8', '1', 'admin', 'users', '管理员', 'exaqypoxdyq9djmc57m8vshli9wtkivp', '2025-10-17 22:14:09', '2025-10-18 01:32:44');
INSERT INTO `token` VALUES ('9', '1760702443784', 'u202510003', 'yonghu', '用户', 'p8e9fav13mbls4d07s5d64rh465ngv8g', '2025-10-17 22:31:09', '2025-10-18 00:58:18');
INSERT INTO `token` VALUES ('10', '1760717028951', 'lisi', 'yonghu', '用户', 'iou3j87vcfdhs8u83e1o1518pg4nkic4', '2025-10-18 00:04:01', '2025-10-18 01:04:01');
INSERT INTO `token` VALUES ('11', '1760717243294', 'wangwu', 'yonghu', '用户', 'vi07yl9kv0pjsrr5xmar9zt86ljgamz6', '2025-10-18 00:07:41', '2025-10-18 01:33:34');

-- ----------------------------
-- Table structure for tushufenlei
-- ----------------------------
DROP TABLE IF EXISTS `tushufenlei`;
CREATE TABLE `tushufenlei` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `tushufenlei` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '图书分类',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='图书分类';

-- ----------------------------
-- Records of tushufenlei
-- ----------------------------
INSERT INTO `tushufenlei` VALUES ('10', '2025-10-17 21:33:47', '文学小说');
INSERT INTO `tushufenlei` VALUES ('11', '2025-10-17 21:33:47', '计算机/互联网');
INSERT INTO `tushufenlei` VALUES ('12', '2025-10-17 21:33:47', '经济管理');
INSERT INTO `tushufenlei` VALUES ('13', '2025-10-17 21:33:47', '历史传记');
INSERT INTO `tushufenlei` VALUES ('14', '2025-10-17 21:33:47', '考试/教材');

-- ----------------------------
-- Table structure for tushuguihai
-- ----------------------------
DROP TABLE IF EXISTS `tushuguihai`;
CREATE TABLE `tushuguihai` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `jieyuebianhao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '借阅编号',
  `isbn` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'ISBN号',
  `tushumingcheng` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '图书名称',
  `zuozhe` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '作者',
  `tupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片',
  `chubanshe` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '出版社',
  `shuliang` int(11) DEFAULT NULL COMMENT '数量',
  `jieyueqixian` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '借阅期限',
  `jieyueshijian` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '借阅时间',
  `guihaishijian` datetime DEFAULT NULL COMMENT '归还时间',
  `yonghuzhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户账号',
  `shoujihaoma` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '手机号码',
  `yonghuxingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户姓名',
  `userid` bigint(20) DEFAULT NULL COMMENT '用户id',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='归还记录';

-- ----------------------------
-- Records of tushuguihai
-- ----------------------------
INSERT INTO `tushuguihai` VALUES ('11', '2025-10-17 21:48:44', 'BJ20250602003', '9787040455295', '高等数学（第七版）', '同济大学数学系', 'upload/1760710558571.jpg,upload/1760710568077.jpg', '高等教育出版社', '1', '7天', '2025-06-02 15:00:00', '2025-06-09 15:00:00', 'u202510003', '13800138003', '张三', '14');
INSERT INTO `tushuguihai` VALUES ('12', '2025-10-17 21:48:44', 'BJ20250606007', '9787532772812', '活着', '余华', 'upload/1760710499101.jpg,upload/1760710680866.jpg', '上海译文出版社', '1', '14天', '2025-06-06 20:10:00', '2025-06-20 20:10:00', 'u202510007', '13800138007', '孙佳', '18');
INSERT INTO `tushuguihai` VALUES ('13', '2025-10-18 00:11:10', '1760717372183', '9787101053678', '明朝那些事儿', '当年明月', 'upload/1760710266012.jpg', '中国友谊出版公司', '1', '21天', '2025-10-18 00:09:32', '2025-10-18 00:11:04', 'wangwu', '18870408820', '王五', '1760717243294');

-- ----------------------------
-- Table structure for tushujieyue
-- ----------------------------
DROP TABLE IF EXISTS `tushujieyue`;
CREATE TABLE `tushujieyue` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `jieyuebianhao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '借阅编号',
  `isbn` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'ISBN号',
  `tushumingcheng` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '图书名称',
  `tupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片',
  `zuozhe` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '作者',
  `chubanshe` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '出版社',
  `jieyueqixian` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '借阅期限',
  `shuliang` int(11) DEFAULT NULL COMMENT '数量',
  `jieyuejine` double DEFAULT NULL COMMENT '借阅金额',
  `jieyueshijian` datetime DEFAULT NULL COMMENT '借阅时间',
  `tushuzhuangtai` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '借阅状态',
  `yonghuzhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户账号',
  `yonghuxingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户姓名',
  `shoujihaoma` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '手机号码',
  `sfsh` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT '待审核' COMMENT '是否审核',
  `shhf` longtext COLLATE utf8mb4_unicode_ci COMMENT '审核回复',
  `userid` bigint(20) DEFAULT NULL COMMENT '用户id',
  PRIMARY KEY (`id`),
  UNIQUE KEY `jieyuebianhao` (`jieyuebianhao`)
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='借阅记录';

-- ----------------------------
-- Records of tushujieyue
-- ----------------------------
INSERT INTO `tushujieyue` VALUES ('15', '2025-10-17 21:44:42', 'BJ20250601001', '9787115428028', 'Python编程：从入门到实践', 'upload/1760710668785.jpg', 'Eric Matthes', '人民邮电出版社', '14天', '1', null, '2025-06-01 09:10:00', '借阅中', 'u202510001', '李晨', '13800138001', '是', null, '12');
INSERT INTO `tushujieyue` VALUES ('16', '2025-10-17 21:44:42', 'BJ20250601002', '9787020002207', '红楼梦', 'upload/1760710625855.jpg', '曹雪芹', '人民文学出版社', '21天', '1', null, '2025-06-01 10:15:00', '借阅中', 'u202510002', '王芳', '13800138002', '是', null, '13');
INSERT INTO `tushujieyue` VALUES ('17', '2025-10-17 21:44:42', 'BJ20250602003', '9787040455295', '高等数学（第七版）', 'upload/1760710558571.jpg', '同济大学数学系', '高等教育出版社', '7天', '1', null, '2025-06-02 15:00:00', '已归还', 'u202510003', '张三', '13800138003', '是', null, '14');
INSERT INTO `tushujieyue` VALUES ('18', '2025-10-17 21:44:42', 'BJ20250603004', '9787508689559', '原则', 'upload/1760710608288.jpg', '瑞·达利欧', '中信出版社', '14天', '1', null, '2025-06-03 11:20:00', '借阅中', 'u202510004', '李四', '13800138004', '是', null, '15');
INSERT INTO `tushujieyue` VALUES ('19', '2025-10-17 21:44:42', 'BJ20250604005', '9787101053678', '明朝那些事儿', 'upload/1760710266012.jpg', '当年明月', '中国友谊出版公司', '21天', '1', null, '2025-06-04 13:45:00', '借阅中', 'u202510005', '赵雷', '13800138005', '是', null, '16');
INSERT INTO `tushujieyue` VALUES ('20', '2025-10-17 21:44:42', 'BJ20250605006', '9787111377695', '算法导论', 'upload/1760710540315.jpg', 'Thomas H. Cormen', '机械工业出版社', '21天', '1', null, '2025-06-05 16:30:00', '借阅中', 'u202510006', '钱多多', '13800138006', '是', null, '17');
INSERT INTO `tushujieyue` VALUES ('21', '2025-10-17 21:44:42', 'BJ20250606007', '9787532772812', '活着', 'upload/1760710499101.jpg', '余华', '上海译文出版社', '14天', '1', null, '2025-06-06 20:10:00', '已归还', 'u202510007', '孙佳', '13800138007', '是', null, '18');
INSERT INTO `tushujieyue` VALUES ('22', '2025-10-17 21:44:42', 'BJ20250607008', '9787040503026', '大学英语四级考试真题', 'upload/1760710243244.jpg', '全国大学英语四、六级考试委员会', '高等教育出版社', '7天', '1', null, '2025-06-07 09:00:00', '借阅中', 'u202510008', '周梅', '13800138008', '是', null, '19');
INSERT INTO `tushujieyue` VALUES ('23', '2025-10-17 21:44:42', 'BJ20250608009', '9787508647351', '大数据时代', 'upload/1760710293762.jpg', '维克托·迈尔-舍恩伯格', '中信出版社', '14天', '1', null, '2025-06-08 14:25:00', '借阅中', 'u202510009', '吴昊', '13800138009', '是', null, '1760681589434');
INSERT INTO `tushujieyue` VALUES ('24', '2025-10-17 21:44:42', 'BJ20250609010', '9787101003048', '史记', 'upload/1760710585915.jpg', '司马迁', '中华书局', '21天', '1', null, '2025-06-09 10:35:00', '借阅中', 'u202510010', '郑倩', '13800138010', '是', null, '1760702443781');
INSERT INTO `tushujieyue` VALUES ('26', '2025-10-18 00:09:36', '1760717372183', '9787101053678', '明朝那些事儿', 'upload/1760710266012.jpg', '当年明月', '中国友谊出版公司', '21天', '1', null, '2025-10-18 00:09:32', '已归还', 'wangwu', '王五', '18870408820', '是', '通过借阅', '1760717243294');

-- ----------------------------
-- Table structure for tushuxinxi
-- ----------------------------
DROP TABLE IF EXISTS `tushuxinxi`;
CREATE TABLE `tushuxinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `isbn` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'ISBN号',
  `tushumingcheng` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '图书名称',
  `tushufenlei` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '图书分类',
  `tupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '图片',
  `zuozhe` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '作者',
  `chubanshe` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '出版社',
  `shuliang` int(11) DEFAULT NULL COMMENT '数量',
  `jieyueqixian` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '借阅期限',
  `tushuweizhi` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '摆放位置',
  `jieyueguize` longtext COLLATE utf8mb4_unicode_ci COMMENT '借阅规则',
  `tushujianjie` longtext COLLATE utf8mb4_unicode_ci COMMENT '图书详情',
  `thumbsupnum` int(11) DEFAULT '0' COMMENT '赞',
  `crazilynum` int(11) DEFAULT '0' COMMENT '踩',
  `clicktime` datetime DEFAULT NULL COMMENT '最近点击时间',
  `clicknum` int(11) DEFAULT '0' COMMENT '点击次数',
  `discussnum` int(11) DEFAULT '0' COMMENT '评论数',
  `storeupnum` int(11) DEFAULT '0' COMMENT '收藏数',
  PRIMARY KEY (`id`),
  UNIQUE KEY `isbn` (`isbn`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='图书信息';

-- ----------------------------
-- Records of tushuxinxi
-- ----------------------------
INSERT INTO `tushuxinxi` VALUES ('10', '2025-10-17 21:39:44', '9787115428028', 'Python编程：从入门到实践', '计算机/互联网', 'upload/1760710668785.jpg', 'Eric Matthes', '人民邮电出版社', '20', '14天', '3F-A区-05架-04层', '要爱护书本', '<p>畅销Python入门书，含项目案例</p>', '120', '2', '2025-10-17 22:34:33', '531', '18', '98');
INSERT INTO `tushuxinxi` VALUES ('11', '2025-10-17 21:39:44', '9787020002207', '红楼梦', '文学小说', 'upload/1760710625855.jpg,upload/1760710630122.jpg', '曹雪芹', '人民文学出版社', '15', '21天', '2F-B区-12架-01层', '要爱护书本', '<p>中国古典四大名著之一</p>', '230', '1', '2025-10-17 22:16:58', '814', '25', '150');
INSERT INTO `tushuxinxi` VALUES ('12', '2025-10-17 21:39:44', '9787508689559', '原则', '经济管理', 'upload/1760710608288.jpg,upload/1760710612883.jpg', '瑞·达利欧', '中信出版社', '10', '14天', '4F-C区-08架-02层', '高管必读', '<p>桥水创始人生活与工作原则</p>', '88', '0', '2025-10-17 22:16:39', '302', '9', '45');
INSERT INTO `tushuxinxi` VALUES ('13', '2025-10-17 21:39:44', '9787101003048', '史记', '历史传记', 'upload/1760710585915.jpg,upload/1760710592686.webp', '司马迁', '中华书局', '8', '21天', '2F-D区-20架-03层', '馆内阅览优先', '<p>二十四史之首，纪传体通史</p>', '156', '3', '2025-10-17 22:16:17', '189', '7', '33');
INSERT INTO `tushuxinxi` VALUES ('14', '2025-10-17 21:39:44', '9787040455295', '高等数学（第七版）', '考试/教材', 'upload/1760710558571.jpg,upload/1760710568077.jpg', '同济大学数学系', '高等教育出版社', '50', '7天', '5F-E区-03架-05层', '3天短期借阅', '<p>高校理工类必修教材</p>', '45', '8', '2025-10-18 00:33:52', '673', '12', '55');
INSERT INTO `tushuxinxi` VALUES ('15', '2025-10-17 21:39:44', '9787111377695', '算法导论', '计算机/互联网', 'upload/1760710540315.jpg,upload/1760710543503.jpg', 'Thomas H. Cormen', '机械工业出版社', '12', '21天', '3F-A区-07架-02层', '研究生教材', '<p>经典算法百科全书</p>', '98', '5', '2025-10-17 22:19:54', '424', '15', '60');
INSERT INTO `tushuxinxi` VALUES ('16', '2025-10-17 21:39:44', '9787532772812', '活着', '文学小说', 'upload/1760710499101.jpg,upload/1760710680866.jpg', '余华', '上海译文出版社', '25', '14天', '2F-B区-15架-04层', '要爱护书本', '<p>感动千万读者的生命之书</p>', '310', '1', '2025-10-17 22:17:55', '801', '30', '140');
INSERT INTO `tushuxinxi` VALUES ('17', '2025-10-17 21:39:44', '9787508647351', '大数据时代', '经济管理', 'upload/1760710293762.jpg,upload/1760710298269.png', '维克托·迈尔-舍恩伯格', '中信出版社', '10', '14天', '4F-C区-11架-01层', '馆内阅览优先', '<p>揭秘数据如何重塑商业</p>', '66', '2', '2025-10-17 22:34:59', '259', '11', '42');
INSERT INTO `tushuxinxi` VALUES ('18', '2025-10-17 21:39:44', '9787101053678', '明朝那些事儿', '历史传记', 'upload/1760710266012.jpg,upload/1760710274257.jpeg', '当年明月', '中国友谊出版公司', '16', '21天', '2F-D区-18架-02层', '通俗易懂', '<p>现象级历史普及读物</p>', '198', '4', '2025-10-18 00:20:24', '624', '20', '90');
INSERT INTO `tushuxinxi` VALUES ('19', '2025-10-17 21:39:44', '9787040503026', '大学英语四级考试真题', '考试/教材', 'upload/1760710243244.jpg,upload/1760710248202.jpg', '全国大学英语四、六级考试委员会', '高等教育出版社', '40', '7天', '1F-F区-01架-03层', '考前3天可借', '<p>最新10套真题+解析</p>', '28', '6', '2025-10-18 00:19:58', '549', '15', '71');

-- ----------------------------
-- Table structure for users
-- ----------------------------
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `username` varchar(100) NOT NULL COMMENT '用户名',
  `password` varchar(100) NOT NULL COMMENT '密码',
  `image` varchar(200) DEFAULT NULL COMMENT '头像',
  `role` varchar(100) DEFAULT '管理员' COMMENT '角色',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='管理员表';

-- ----------------------------
-- Records of users
-- ----------------------------
INSERT INTO `users` VALUES ('1', 'admin', 'admin', 'upload/1760709593598.jpg', '管理员', '2025-04-04 11:36:35');

-- ----------------------------
-- Table structure for yonghu
-- ----------------------------
DROP TABLE IF EXISTS `yonghu`;
CREATE TABLE `yonghu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yonghuzhanghao` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户账号',
  `mima` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码',
  `yonghuxingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户姓名',
  `touxiang` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  `xingbie` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '性别',
  `shoujihaoma` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '手机号码',
  PRIMARY KEY (`id`),
  UNIQUE KEY `yonghuzhanghao` (`yonghuzhanghao`)
) ENGINE=InnoDB AUTO_INCREMENT=1760717243295 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户';

-- ----------------------------
-- Records of yonghu
-- ----------------------------
INSERT INTO `yonghu` VALUES ('1760702443782', '2025-10-17 12:00:00', 'u202510001', '123456', '李晨', 'upload/1760709762145.jpg', '男', '13800138001');
INSERT INTO `yonghu` VALUES ('1760702443783', '2025-10-17 12:01:00', 'u202510002', '123456', '王芳', 'upload/1760709752124.jpg', '女', '13800138002');
INSERT INTO `yonghu` VALUES ('1760702443784', '2025-10-17 12:02:00', 'u202510003', '123456', '张三', 'upload/1760709665422.jpg', '男', '13800138003');
INSERT INTO `yonghu` VALUES ('1760702443785', '2025-10-17 12:03:00', 'u202510004', '123456', '李四', 'upload/1760709737699.jpg', '女', '13800138004');
INSERT INTO `yonghu` VALUES ('1760702443786', '2025-10-17 12:04:00', 'u202510005', '123456', '赵雷', 'upload/1760709725525.jpg', '男', '13800138005');
INSERT INTO `yonghu` VALUES ('1760702443787', '2025-10-17 12:05:00', 'u202510006', '123456', '钱多多', 'upload/1760709706398.jpg', '女', '13800138006');
INSERT INTO `yonghu` VALUES ('1760702443788', '2025-10-17 12:06:00', 'u202510007', '123456', '孙佳', 'upload/1760709690192.jpg', '男', '13800138007');
INSERT INTO `yonghu` VALUES ('1760702443789', '2025-10-17 12:07:00', 'u202510008', '123456', '周梅', 'upload/1760709648177.jpg', '女', '13800138008');
INSERT INTO `yonghu` VALUES ('1760702443790', '2025-10-17 12:08:00', 'u202510009', '123456', '吴昊', 'upload/1760709635555.jpg', '男', '13800138009');
INSERT INTO `yonghu` VALUES ('1760702443791', '2025-10-17 12:09:00', 'u202510010', '123456', '郑倩', 'upload/1760709623582.jpg', '女', '13800138010');
INSERT INTO `yonghu` VALUES ('1760717243294', '2025-10-18 00:07:23', 'wangwu', '123456', '王五', 'upload/1760717236390.jpg', '男', '18870408820');
