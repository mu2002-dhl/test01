-- Sanitized test database schema and non-personal reference data.
-- Create local test accounts separately; no exported account records are included.
SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for sys_file
-- ----------------------------
DROP TABLE IF EXISTS `sys_file`;
CREATE TABLE `sys_file`  (
  `id` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `origin_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '原始文件名称',
  `extend` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '文件后缀名',
  `size` bigint NULL DEFAULT NULL COMMENT '文件文件大小',
  `module` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '文件所属模块',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `creator` bigint NULL DEFAULT NULL COMMENT '创建者',
  `modify_time` datetime NULL DEFAULT NULL COMMENT '修改时间',
  `modifier` bigint NULL DEFAULT NULL COMMENT '修改者',
  `user_select` int NULL DEFAULT NULL COMMENT '用户是否选中',
  `obj_id` int NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_file
-- ----------------------------

-- ----------------------------
-- Table structure for um_wxyy
-- ----------------------------
DROP TABLE IF EXISTS `um_wxyy`;
CREATE TABLE `um_wxyy`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `search` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '搜索内容',
  `reply` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '返回内容',
  `type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '类型',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `creator` bigint NULL DEFAULT NULL COMMENT '创建者',
  `modify_time` datetime NULL DEFAULT NULL COMMENT '修改时间',
  `modifier` bigint NULL DEFAULT NULL COMMENT '修改者',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 16 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '文心一言搜索' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of um_wxyy
-- ----------------------------

-- ----------------------------
-- Table structure for ums_activity
-- ----------------------------
DROP TABLE IF EXISTS `ums_activity`;
CREATE TABLE `ums_activity`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '名称',
  `unit` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '主办单位',
  `num` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '最大人数',
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '联系方式',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '活动描述',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `creator` bigint NULL DEFAULT NULL COMMENT '创建者',
  `modify_time` datetime NULL DEFAULT NULL COMMENT '修改时间',
  `modifier` bigint NULL DEFAULT NULL COMMENT '修改者',
  `place_id` int NULL DEFAULT NULL COMMENT '所属景点',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '景区活动' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of ums_activity
-- ----------------------------

-- ----------------------------
-- Table structure for ums_activity_apply
-- ----------------------------
DROP TABLE IF EXISTS `ums_activity_apply`;
CREATE TABLE `ums_activity_apply`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `activity_id` int NOT NULL COMMENT '活动ID',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `creator` bigint NULL DEFAULT NULL COMMENT '创建者',
  `modify_time` datetime NULL DEFAULT NULL COMMENT '修改时间',
  `modifier` bigint NULL DEFAULT NULL COMMENT '修改者',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 20 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '活动报名' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of ums_activity_apply
-- ----------------------------

-- ----------------------------
-- Table structure for ums_comment
-- ----------------------------
DROP TABLE IF EXISTS `ums_comment`;
CREATE TABLE `ums_comment`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `obj_id` int NOT NULL COMMENT '关联对象id',
  `type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '评论对象',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '描述',
  `score` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '评分',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `creator` bigint NULL DEFAULT NULL COMMENT '创建者',
  `modify_time` datetime NULL DEFAULT NULL COMMENT '修改时间',
  `modifier` bigint NULL DEFAULT NULL COMMENT '修改者',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '景区/商店 评论' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of ums_comment
-- ----------------------------

-- ----------------------------
-- Table structure for ums_dept
-- ----------------------------
DROP TABLE IF EXISTS `ums_dept`;
CREATE TABLE `ums_dept`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `dept_num` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '部门编号',
  `dept_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '部门名称',
  `parent_id` bigint NULL DEFAULT NULL COMMENT '父部门id',
  `sort` int NULL DEFAULT NULL COMMENT '排序',
  `description` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '部门描述',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `creator` bigint NULL DEFAULT NULL COMMENT '创建者',
  `modify_time` datetime NULL DEFAULT NULL COMMENT '修改时间',
  `modifier` bigint NULL DEFAULT NULL COMMENT '修改者',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `index_dept_name_id`(`dept_name` ASC, `id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '部门' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of ums_dept
-- ----------------------------

-- ----------------------------
-- Table structure for ums_dict
-- ----------------------------
DROP TABLE IF EXISTS `ums_dict`;
CREATE TABLE `ums_dict`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `dict_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '字典名称',
  `dict_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '字典编号',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `creator` bigint NULL DEFAULT NULL COMMENT '创建者',
  `modify_time` datetime NULL DEFAULT NULL COMMENT '修改时间',
  `modifier` bigint NULL DEFAULT NULL COMMENT '修改者',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `unionIndex_dict_code`(`dict_code` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '数据字典' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of ums_dict
-- ----------------------------
INSERT INTO `ums_dict` VALUES (1, '是否', 'dict_yes_no', '2024-04-25 15:31:47', 1, '2024-04-25 15:37:10', 1);

-- ----------------------------
-- Table structure for ums_dict_item
-- ----------------------------
DROP TABLE IF EXISTS `ums_dict_item`;
CREATE TABLE `ums_dict_item`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `dict_id` int NOT NULL COMMENT '字典Id',
  `item_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '字典项名称',
  `item_value` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '字典项内容',
  `sort` int NULL DEFAULT NULL COMMENT '排序',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `creator` bigint NULL DEFAULT NULL COMMENT '创建者',
  `modify_time` datetime NULL DEFAULT NULL COMMENT '修改时间',
  `modifier` bigint NULL DEFAULT NULL COMMENT '修改者',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '字典项' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of ums_dict_item
-- ----------------------------
INSERT INTO `ums_dict_item` VALUES (1, 1, '否', '否', 0, '2024-04-25 15:32:02', 1, '2024-04-25 15:32:02', 1);
INSERT INTO `ums_dict_item` VALUES (2, 1, '是', '是', 1, '2024-04-25 15:32:09', 1, '2024-04-25 15:32:09', 1);

-- ----------------------------
-- Table structure for ums_notice
-- ----------------------------
DROP TABLE IF EXISTS `ums_notice`;
CREATE TABLE `ums_notice`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '标题',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '内容',
  `is_new` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '是否最新公告',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `creator` bigint NULL DEFAULT NULL COMMENT '创建者',
  `modify_time` datetime NULL DEFAULT NULL COMMENT '修改时间',
  `modifier` bigint NULL DEFAULT NULL COMMENT '修改者',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '公告管理' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of ums_notice
-- ----------------------------

-- ----------------------------
-- Table structure for ums_notice_copy1
-- ----------------------------
DROP TABLE IF EXISTS `ums_notice_copy1`;
CREATE TABLE `ums_notice_copy1`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '标题',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '内容',
  `is_new` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '是否最新公告',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `creator` bigint NULL DEFAULT NULL COMMENT '创建者',
  `modify_time` datetime NULL DEFAULT NULL COMMENT '修改时间',
  `modifier` bigint NULL DEFAULT NULL COMMENT '修改者',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '公告管理' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of ums_notice_copy1
-- ----------------------------

-- ----------------------------
-- Table structure for ums_permission
-- ----------------------------
DROP TABLE IF EXISTS `ums_permission`;
CREATE TABLE `ums_permission`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '权限名称',
  `permission` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '权限标识',
  `url` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '前端访问地址',
  `type` tinyint NULL DEFAULT NULL COMMENT '权限类型：0-菜单，1-按钮，2-接口',
  `parent_id` bigint NULL DEFAULT NULL COMMENT '上级权限',
  `enable` bit(1) NULL DEFAULT b'1' COMMENT '是否可用：0-不可用，1-可用',
  `icon` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '图标',
  `component` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '前端组件名称',
  `sort` int NULL DEFAULT NULL COMMENT '排序',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `creator` bigint NULL DEFAULT NULL COMMENT '创建者',
  `modify_time` datetime NULL DEFAULT NULL COMMENT '修改时间',
  `modifier` bigint NULL DEFAULT NULL COMMENT '修改者',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 20 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '菜单表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of ums_permission
-- ----------------------------
INSERT INTO `ums_permission` VALUES (1, '系统管理', '', '', 0, 0, b'1', NULL, NULL, 0, '2023-12-10 19:03:33', NULL, '2023-12-10 19:03:33', NULL);
INSERT INTO `ums_permission` VALUES (2, '部门管理', '', '/dept', 0, 1, b'1', NULL, 'Dept', 0, '2023-12-03 11:12:10', NULL, '2024-01-26 22:16:09', 1);
INSERT INTO `ums_permission` VALUES (3, '权限管理', '', '/permission', 0, 1, b'1', NULL, 'Permission', 1, '2023-12-03 11:12:23', NULL, '2024-01-26 22:15:44', 1);
INSERT INTO `ums_permission` VALUES (4, '角色管理', '', '/role', 0, 1, b'1', NULL, 'Role', 2, '2023-12-09 10:28:39', NULL, '2024-01-26 22:15:52', 1);
INSERT INTO `ums_permission` VALUES (5, '用户管理', '', '/user', 0, 1, b'1', NULL, 'User', 3, '2023-12-09 13:04:52', NULL, '2024-01-26 22:16:25', 1);
INSERT INTO `ums_permission` VALUES (6, '字典管理', '', '/dict', 0, 1, b'1', NULL, 'UmsDict', 4, '2024-03-05 14:26:08', 1, '2024-03-05 14:26:08', 1);
INSERT INTO `ums_permission` VALUES (7, '公告管理', '', '/notice', 0, 1, b'1', NULL, 'UmsNotice', 5, '2024-04-25 15:42:59', 1, '2024-04-25 15:42:59', 1);
INSERT INTO `ums_permission` VALUES (8, '景点管理', '', '/places', 0, 0, b'1', NULL, 'UmsPlaces', 1, '2024-04-25 16:32:43', 1, '2024-04-25 16:32:43', 1);
INSERT INTO `ums_permission` VALUES (9, '商铺管理', '', '/store', 0, 0, b'1', NULL, 'UmsStore', 2, '2024-04-25 16:54:54', 1, '2024-04-25 16:54:54', 1);
INSERT INTO `ums_permission` VALUES (10, '活动管理', '', '/activity', 0, 0, b'1', NULL, 'UmsActivity', 4, '2024-04-25 17:05:36', 1, '2024-04-25 17:05:36', 1);
INSERT INTO `ums_permission` VALUES (11, '景点浏览', '', 'placeView', 0, 0, b'1', NULL, 'UmsPlacesView', 5, '2024-04-25 20:43:48', 1, '2024-04-26 17:07:36', 1);
INSERT INTO `ums_permission` VALUES (12, '商铺浏览', '', 'storeView', 0, 0, b'1', NULL, 'UmsStoreView', 5, '2024-04-25 21:08:06', 1, '2024-04-25 21:08:06', 1);
INSERT INTO `ums_permission` VALUES (13, '社交分享', '', '/share', 0, 0, b'1', NULL, 'UmsShare', 6, '2024-04-25 21:30:13', 1, '2024-04-25 21:48:14', 1);
INSERT INTO `ums_permission` VALUES (14, '旅游日记', '', '/travrl', 0, 0, b'1', NULL, 'UmsTravel', 7, '2024-04-25 21:47:56', 1, '2024-04-25 21:48:04', 1);
INSERT INTO `ums_permission` VALUES (15, '活动报名', '', '/umsActivityApply', 0, 0, b'1', NULL, 'UmsActivityApply', 8, '2024-04-25 21:55:43', 1, '2024-04-25 21:55:43', 1);
INSERT INTO `ums_permission` VALUES (16, '文心一言', '', '', 0, 0, b'1', NULL, NULL, 8, '2024-04-26 14:29:38', 1, '2024-04-26 14:29:38', 1);
INSERT INTO `ums_permission` VALUES (17, '个性化路线规划', '', '/wxyy', 0, 16, b'1', NULL, 'UmsWxyy', 0, '2024-04-26 14:29:57', 1, '2024-04-26 14:29:57', 1);
INSERT INTO `ums_permission` VALUES (18, '景点信息', '', '/wxyyPlaces', 0, 16, b'1', NULL, 'UmsWxyyPlaces', 1, '2024-04-26 16:28:05', 1, '2024-04-26 16:28:05', 1);
INSERT INTO `ums_permission` VALUES (19, '统计', '', '/statistics', 0, 0, b'1', NULL, 'UmsStatistics', 4, '2024-04-26 17:07:09', 1, '2024-04-26 17:08:02', 1);

-- ----------------------------
-- Table structure for ums_permission_role
-- ----------------------------
DROP TABLE IF EXISTS `ums_permission_role`;
CREATE TABLE `ums_permission_role`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `permission_id` bigint NULL DEFAULT NULL COMMENT '权限id',
  `role_id` bigint NULL DEFAULT NULL COMMENT '角色id',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 245 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '角色菜单表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of ums_permission_role
-- ----------------------------
INSERT INTO `ums_permission_role` VALUES (237, 11, 2);
INSERT INTO `ums_permission_role` VALUES (238, 12, 2);
INSERT INTO `ums_permission_role` VALUES (239, 13, 2);
INSERT INTO `ums_permission_role` VALUES (240, 14, 2);
INSERT INTO `ums_permission_role` VALUES (241, 15, 2);
INSERT INTO `ums_permission_role` VALUES (242, 16, 2);
INSERT INTO `ums_permission_role` VALUES (243, 17, 2);
INSERT INTO `ums_permission_role` VALUES (244, 18, 2);
INSERT INTO `ums_permission_role` VALUES (245, 1, 1);
INSERT INTO `ums_permission_role` VALUES (247, 5, 1);
INSERT INTO `ums_permission_role` VALUES (248, 7, 1);
INSERT INTO `ums_permission_role` VALUES (249, 8, 1);
INSERT INTO `ums_permission_role` VALUES (250, 9, 1);
INSERT INTO `ums_permission_role` VALUES (251, 10, 1);
INSERT INTO `ums_permission_role` VALUES (252, 19, 1);
INSERT INTO `ums_permission_role` VALUES (253, 16, 1);
INSERT INTO `ums_permission_role` VALUES (254, 17, 1);
INSERT INTO `ums_permission_role` VALUES (255, 18, 1);

-- ----------------------------
-- Table structure for ums_places
-- ----------------------------
DROP TABLE IF EXISTS `ums_places`;
CREATE TABLE `ums_places`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '名称',
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '地址',
  `price` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '门票价格',
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '联系方式',
  `description` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '描述',
  `degree` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '等级',
  `search_count` int NULL DEFAULT NULL COMMENT '点击量',
  `key_word` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '关键词',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `creator` bigint NULL DEFAULT NULL COMMENT '创建者',
  `modify_time` datetime NULL DEFAULT NULL COMMENT '修改时间',
  `modifier` bigint NULL DEFAULT NULL COMMENT '修改者',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '景点' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of ums_places
-- ----------------------------

-- ----------------------------
-- Table structure for ums_role
-- ----------------------------
DROP TABLE IF EXISTS `ums_role`;
CREATE TABLE `ums_role`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '角色id',
  `num` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '角色编号',
  `name` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '角色名称',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '角色描述',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `creator` bigint NULL DEFAULT NULL COMMENT '创建者',
  `modify_time` datetime NULL DEFAULT NULL COMMENT '修改时间',
  `modifier` bigint NULL DEFAULT NULL COMMENT '修改者',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `index_role_name`(`name` ASC) USING BTREE,
  UNIQUE INDEX `index_role_num`(`num` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '角色表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of ums_role
-- ----------------------------
INSERT INTO `ums_role` VALUES (1, 'role_admim', '管理员', '', '2024-01-26 21:22:10', 1, '2024-01-26 21:22:10', 1);
INSERT INTO `ums_role` VALUES (2, 'role_tourist', '游客', '', '2024-01-31 14:13:58', 1, '2024-04-25 20:44:36', 1);

-- ----------------------------
-- Table structure for ums_share
-- ----------------------------
DROP TABLE IF EXISTS `ums_share`;
CREATE TABLE `ums_share`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '标题',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '描述',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `creator` bigint NULL DEFAULT NULL COMMENT '创建者',
  `modify_time` datetime NULL DEFAULT NULL COMMENT '修改时间',
  `modifier` bigint NULL DEFAULT NULL COMMENT '修改者',
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '图片地址',
  `type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '类型',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '分享' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of ums_share
-- ----------------------------

-- ----------------------------
-- Table structure for ums_store
-- ----------------------------
DROP TABLE IF EXISTS `ums_store`;
CREATE TABLE `ums_store`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '名称',
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '地址',
  `scope` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '经营范围',
  `charge` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '法人',
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '联系方式',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `creator` bigint NULL DEFAULT NULL COMMENT '创建者',
  `modify_time` datetime NULL DEFAULT NULL COMMENT '修改时间',
  `modifier` bigint NULL DEFAULT NULL COMMENT '修改者',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '商铺' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of ums_store
-- ----------------------------

-- ----------------------------
-- Table structure for ums_user
-- ----------------------------
DROP TABLE IF EXISTS `ums_user`;
CREATE TABLE `ums_user`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '用户id',
  `login_name` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '登录名称',
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '用户密码',
  `nickname` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '用户昵称',
  `email` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '邮箱',
  `phone` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '手机',
  `head_img` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '头像地址',
  `account_expired_time` datetime NULL DEFAULT NULL COMMENT '账号过期时间',
  `pwd_expired_time` datetime NULL DEFAULT NULL COMMENT '密码过期时间',
  `enable` tinyint(1) NULL DEFAULT NULL COMMENT '启用状态',
  `locked` tinyint(1) NULL DEFAULT NULL COMMENT '锁定状态',
  `dept_id` bigint NULL DEFAULT NULL COMMENT '所属部门',
  `age` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `index_user_login_name`(`login_name` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of ums_user
-- ----------------------------

-- ----------------------------
-- Table structure for ums_user_role
-- ----------------------------
DROP TABLE IF EXISTS `ums_user_role`;
CREATE TABLE `ums_user_role`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NULL DEFAULT NULL COMMENT '用户id',
  `role_id` bigint NULL DEFAULT NULL COMMENT '角色id',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 17 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户角色关联表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of ums_user_role
-- ----------------------------

SET FOREIGN_KEY_CHECKS = 1;
