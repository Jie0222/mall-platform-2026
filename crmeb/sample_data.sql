-- ============================================================
-- CRMEB 建表 + 样例数据 SQL 脚本
-- 适用于 MySQL 8.0，编码 UTF8MB4
-- ============================================================

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

DROP DATABASE IF EXISTS `crmeb_simple`;
CREATE DATABASE `crmeb_simple` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;

USE `crmeb_simple`;

-- ============================================================
-- 1. eb_system_admin（管理员）
-- ============================================================
DROP TABLE IF EXISTS `eb_system_admin`;
CREATE TABLE `eb_system_admin` (
  `id` int NOT NULL AUTO_INCREMENT,
  `account` varchar(32) NOT NULL DEFAULT '' COMMENT '管理员账号',
  `pwd` varchar(128) NOT NULL DEFAULT '' COMMENT '密码',
  `real_name` varchar(32) NOT NULL DEFAULT '' COMMENT '真实姓名',
  `roles` varchar(16) NOT NULL DEFAULT '' COMMENT '角色ID',
  `last_ip` varchar(16) NOT NULL DEFAULT '' COMMENT '最后登录IP',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `level` tinyint NOT NULL DEFAULT 0 COMMENT '级别',
  `status` tinyint NOT NULL DEFAULT 1 COMMENT '1正常0禁用',
  `is_del` tinyint NOT NULL DEFAULT 0 COMMENT '1删除0正常',
  `login_count` int NOT NULL DEFAULT 0 COMMENT '登录次数',
  `phone` varchar(15) NOT NULL DEFAULT '' COMMENT '手机号',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_account` (`account`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='管理员表';

INSERT INTO `eb_system_admin` (`id`, `account`, `pwd`, `real_name`, `roles`, `last_ip`, `update_time`, `create_time`, `level`, `status`, `is_del`, `login_count`, `phone`) VALUES
(1, 'admin', 'e10adc3949ba59abbe56e057f20f883e', '超级管理员', '1', '127.0.0.1', '2026-06-27 12:00:00', '2026-01-01 00:00:00', 0, 1, 0, 100, '13800000001'),
(2, 'editor', 'e10adc3949ba59abbe56e057f20f883e', '编辑员', '2', '127.0.0.1', '2026-06-27 12:00:00', '2026-01-01 00:00:00', 1, 1, 0, 20, '13800000002');

-- ============================================================
-- 2. eb_system_role（角色）
-- ============================================================
DROP TABLE IF EXISTS `eb_system_role`;
CREATE TABLE `eb_system_role` (
  `id` int NOT NULL AUTO_INCREMENT,
  `role_name` varchar(32) NOT NULL DEFAULT '' COMMENT '角色名称',
  `rules` text COMMENT '权限规则ID',
  `level` tinyint NOT NULL DEFAULT 0 COMMENT '级别',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `status` tinyint NOT NULL DEFAULT 1 COMMENT '1正常0禁用',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='角色表';

INSERT INTO `eb_system_role` (`id`, `role_name`, `rules`, `level`, `create_time`, `update_time`, `status`) VALUES
(1, '超级管理员', '', 0, '2026-01-01 00:00:00', '2026-06-27 12:00:00', 1),
(2, '编辑员', '1,2,3', 1, '2026-01-01 00:00:00', '2026-06-27 12:00:00', 1);

-- ============================================================
-- 3. eb_system_menu（菜单）
-- ============================================================
DROP TABLE IF EXISTS `eb_system_menu`;
CREATE TABLE `eb_system_menu` (
  `id` int NOT NULL AUTO_INCREMENT,
  `pid` int NOT NULL DEFAULT 0 COMMENT '父级ID',
  `menu_name` varchar(64) NOT NULL DEFAULT '' COMMENT '菜单名称',
  `controller` varchar(64) NOT NULL DEFAULT '' COMMENT '控制器',
  `action` varchar(32) NOT NULL DEFAULT '' COMMENT '方法',
  `path` varchar(128) NOT NULL DEFAULT '' COMMENT '路由',
  `icon` varchar(64) NOT NULL DEFAULT '' COMMENT '图标',
  `menu_type` varchar(8) NOT NULL DEFAULT '' COMMENT 'M目录 C菜单 A按钮',
  `sort` int NOT NULL DEFAULT 0 COMMENT '排序',
  `is_show` tinyint NOT NULL DEFAULT 1 COMMENT '1显示0隐藏',
  `is_del` tinyint NOT NULL DEFAULT 0 COMMENT '1删除0正常',
  `header` varchar(32) NOT NULL DEFAULT '' COMMENT '头部',
  `is_frame` tinyint NOT NULL DEFAULT 0 COMMENT '1外链0内链',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='菜单表';

INSERT INTO `eb_system_menu` (`id`, `pid`, `menu_name`, `controller`, `action`, `path`, `icon`, `menu_type`, `sort`, `is_show`, `is_del`, `header`, `is_frame`, `create_time`, `update_time`) VALUES
-- 一级菜单
(1,  0, '首页',   '', '', '/dashboard', 'icon-dashboard', 'M', 0, 1, 0, '', 0, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(2,  0, '商品',   '', '', '/store',     'icon-shangpin',  'M', 10, 1, 0, '', 0, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(3,  0, '订单',   '', '', '/order',     'icon-dingdan',   'M', 20, 1, 0, '', 0, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(4,  0, '用户',   '', '', '/user',      'icon-yonghu',    'M', 30, 1, 0, '', 0, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(5,  0, '营销',   '', '', '/marketing', 'icon-yingxiao',  'M', 40, 1, 0, '', 0, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(6,  0, '内容',   '', '', '/content',   'icon-neirong',   'M', 50, 1, 0, '', 0, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(7,  0, '设置',   '', '', '/setting',   'icon-shezhi',    'M', 60, 1, 0, '', 0, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(8,  0, '维护',   '', '', '/maintain',  'icon-weihu',     'M', 70, 1, 0, '', 0, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
-- 二级菜单
(10, 2, '商品管理', '', '', '/store/index',   '', 'C', 1, 1, 0, '', 0, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(11, 2, '商品导航', '', '', '/store/sort',    '', 'C', 2, 1, 0, '', 0, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(12, 2, '商品规格', '', '', '/store/attr',    '', 'C', 3, 1, 0, '', 0, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(13, 2, '商品评论', '', '', '/store/comment', '', 'C', 4, 1, 0, '', 0, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(20, 3, '订单列表', '', '', '/order/index',   '', 'C', 1, 1, 0, '', 0, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(21, 3, '退款订单', '', '', '/order/refund',  '', 'C', 2, 1, 0, '', 0, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(30, 4, '用户管理', '', '', '/user/index',    '', 'C', 1, 1, 0, '', 0, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(31, 4, '用户等级', '', '', '/user/grade',    '', 'C', 2, 1, 0, '', 0, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(32, 4, '用户标签', '', '', '/user/label',    '', 'C', 3, 1, 0, '', 0, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(33, 4, '用户分组', '', '', '/user/group',    '', 'C', 4, 1, 0, '', 0, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(40, 5, '优惠券',   '', '', '/marketing/coupon',      '', 'C', 1, 1, 0, '', 0, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(41, 5, '秒杀',     '', '', '/marketing/seckill',     '', 'C', 2, 1, 0, '', 0, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(42, 5, '砍价',     '', '', '/marketing/bargain',     '', 'C', 3, 1, 0, '', 0, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(43, 5, '拼团',     '', '', '/marketing/combination', '', 'C', 4, 1, 0, '', 0, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(50, 6, '文章管理', '', '', '/content/article', '', 'C', 1, 1, 0, '', 0, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(51, 6, '文章分类', '', '', '/content/category','', 'C', 2, 1, 0, '', 0, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(60, 7, '系统设置', '', '', '/setting/config',  '', 'C', 1, 1, 0, '', 0, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(61, 7, '管理权限', '', '', '/setting/role',    '', 'C', 2, 1, 0, '', 0, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(70, 8, '组合数据', '', '', '/maintain/group',   '', 'C', 1, 1, 0, '', 0, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(71, 8, '运费模板', '', '', '/maintain/shipping','', 'C', 2, 1, 0, '', 0, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
-- 三级按钮权限
(100, 10, '新增商品', '', 'api/admin/store/product/save',   '', '', 'A', 0, 1, 0, '', 0, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(101, 10, '修改商品', '', 'api/admin/store/product/update', '', '', 'A', 0, 1, 0, '', 0, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(102, 10, '删除商品', '', 'api/admin/store/product/delete', '', '', 'A', 0, 1, 0, '', 0, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(103, 10, '上下架',   '', 'api/admin/store/product/isShow',  '', '', 'A', 0, 1, 0, '', 0, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(200, 20, '订单详情', '', 'api/admin/store/order/info',   '', '', 'A', 0, 1, 0, '', 0, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(201, 20, '发货',     '', 'api/admin/store/order/send',   '', '', 'A', 0, 1, 0, '', 0, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(202, 20, '退款',     '', 'api/admin/store/order/refund', '', '', 'A', 0, 1, 0, '', 0, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(203, 20, '删除订单', '', 'api/admin/store/order/delete', '', '', 'A', 0, 1, 0, '', 0, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(300, 30, '修改用户', '', 'api/admin/user/update', '', '', 'A', 0, 1, 0, '', 0, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(301, 30, '禁用用户', '', 'api/admin/user/status', '', '', 'A', 0, 1, 0, '', 0, '2026-01-01 00:00:00', '2026-06-27 12:00:00');

-- ============================================================
-- 4. eb_system_config（配置）
-- ============================================================
DROP TABLE IF EXISTS `eb_system_config`;
CREATE TABLE `eb_system_config` (
  `id` int NOT NULL AUTO_INCREMENT,
  `menu_name` varchar(64) NOT NULL DEFAULT '' COMMENT '字段名称',
  `label` varchar(64) NOT NULL DEFAULT '' COMMENT '字段标识',
  `value` text COMMENT '字段值',
  `type` varchar(16) NOT NULL DEFAULT '' COMMENT '类型',
  `input_type` varchar(16) NOT NULL DEFAULT '' COMMENT '输入类型',
  `parameter` varchar(255) NOT NULL DEFAULT '' COMMENT '参数',
  `sort` int NOT NULL DEFAULT 0 COMMENT '排序',
  `status` tinyint NOT NULL DEFAULT 1 COMMENT '1正常0禁用',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='系统配置表';

INSERT INTO `eb_system_config` (`id`, `menu_name`, `label`, `value`, `type`, `input_type`, `parameter`, `sort`, `status`, `create_time`, `update_time`) VALUES
(1,  '站点名称',       'site_name',             'CRMEB商城',                    'text',   'input',  '',                               1,  1, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(2,  '站点URL',        'site_url',              'http://localhost:8080',         'text',   'input',  '',                               2,  1, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(3,  '站点Logo',       'site_logo',             '',                              'image',  'input',  '',                               3,  1, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(4,  '联系电话',       'site_phone',            '13888888888',                   'text',   'input',  '',                               4,  1, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(5,  '版权信息',       'site_copyright',        'Copyright CRMEB',               'text',   'input',  '',                               5,  1, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(6,  '小程序AppID',    'wx_appid',              '',                              'text',   'input',  '',                               10, 1, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(7,  '小程序Secret',   'wx_secret',             '',                              'text',   'input',  '',                               11, 1, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(8,  '上传方式',       'upload_type',           'local',                         'text',   'select', 'local:本地,oss:阿里云',          20, 1, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(9,  '订单取消时间(分)','order_cancel_time',     '30',                            'number', 'input',  '',                               30, 1, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(10, '订单活动时间(分)','order_activity_time',   '5',                             'number', 'input',  '',                               31, 1, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(11, '自动收货天数',   'order_auto_complete_day','7',                             'number', 'input',  '',                               32, 1, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(12, '一级佣金比例',   'brokerage_ratio',       '10',                            'number', 'input',  '',                               40, 1, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(13, '二级佣金比例',   'brokerage_two',         '5',                             'number', 'input',  '',                               41, 1, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(14, '积分抵用比例',   'integral_ratio',        '100',                           'number', 'input',  '',                               50, 1, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(15, '积分最大抵用',   'integral_max_use',      '0',                             'number', 'input',  '',                               51, 1, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(16, '注册送积分',     'user_register_integral','100',                           'number', 'input',  '',                               52, 1, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(17, '最低充值金额',   'recharge_min_amount',   '1',                             'number', 'input',  '',                               60, 1, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(18, '签到送积分',     'sign_give_integral',    '10',                            'number', 'input',  '',                               53, 1, '2026-01-01 00:00:00', '2026-06-27 12:00:00');

-- ============================================================
-- 5. eb_user（用户）
-- ============================================================
DROP TABLE IF EXISTS `eb_user`;
CREATE TABLE `eb_user` (
  `uid` int NOT NULL AUTO_INCREMENT,
  `account` varchar(32) NOT NULL DEFAULT '' COMMENT '账号',
  `pwd` varchar(128) NOT NULL DEFAULT '' COMMENT '密码',
  `real_name` varchar(16) NOT NULL DEFAULT '' COMMENT '真实姓名',
  `birthday` varchar(16) NOT NULL DEFAULT '' COMMENT '生日',
  `card_id` varchar(32) NOT NULL DEFAULT '' COMMENT '身份证号',
  `mark` varchar(255) NOT NULL DEFAULT '' COMMENT '备注',
  `group_id` int NOT NULL DEFAULT 0 COMMENT '分组ID',
  `tag_id` varchar(64) NOT NULL DEFAULT '' COMMENT '标签ID',
  `nickname` varchar(32) NOT NULL DEFAULT '' COMMENT '昵称',
  `avatar` varchar(255) NOT NULL DEFAULT '' COMMENT '头像',
  `phone` varchar(16) NOT NULL DEFAULT '' COMMENT '手机号',
  `sex` int NOT NULL DEFAULT 0 COMMENT '性别',
  `add_ip` varchar(16) NOT NULL DEFAULT '' COMMENT '注册IP',
  `last_ip` varchar(16) NOT NULL DEFAULT '' COMMENT '最后登录IP',
  `now_money` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT '余额',
  `brokerage_price` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT '佣金',
  `integral` int NOT NULL DEFAULT 0 COMMENT '积分',
  `experience` int NOT NULL DEFAULT 0 COMMENT '经验',
  `sign_num` int NOT NULL DEFAULT 0 COMMENT '连续签到天数',
  `status` tinyint NOT NULL DEFAULT 1 COMMENT '1正常0禁用',
  `level` int NOT NULL DEFAULT 0 COMMENT '等级',
  `spread_uid` int NOT NULL DEFAULT 0 COMMENT '推广人ID',
  `spread_time` datetime DEFAULT NULL COMMENT '推广时间',
  `user_type` varchar(32) NOT NULL DEFAULT '' COMMENT '用户类型',
  `is_promoter` tinyint NOT NULL DEFAULT 0 COMMENT '1推广员0否',
  `pay_count` int NOT NULL DEFAULT 0 COMMENT '消费次数',
  `spread_count` int NOT NULL DEFAULT 0 COMMENT '推广人数',
  `addres` varchar(255) NOT NULL DEFAULT '' COMMENT '地址',
  `adminid` int NOT NULL DEFAULT 0 COMMENT '管理员ID',
  `login_type` varchar(32) NOT NULL DEFAULT '' COMMENT '登录类型',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `last_login_time` datetime DEFAULT NULL COMMENT '最后登录时间',
  PRIMARY KEY (`uid`),
  UNIQUE KEY `uk_account` (`account`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='用户表';

INSERT INTO `eb_user` (`uid`, `account`, `pwd`, `real_name`, `birthday`, `card_id`, `mark`, `group_id`, `tag_id`, `nickname`, `avatar`, `phone`, `sex`, `add_ip`, `last_ip`, `now_money`, `brokerage_price`, `integral`, `experience`, `sign_num`, `status`, `level`, `spread_uid`, `spread_time`, `user_type`, `is_promoter`, `pay_count`, `spread_count`, `addres`, `adminid`, `login_type`, `update_time`, `create_time`, `last_login_time`) VALUES
(1, 'testuser', 'e10adc3949ba59abbe56e057f20f883e', '张三', '1990-01-15', '', '', 2, '1,2', '张三', '', '13800001111', 1, '127.0.0.1', '127.0.0.1', 1000.00, 50.00, 500, 800, 5, 1, 2, 0, NULL, 'wechat', 1, 3, 2, '', 0, 'wechat', '2026-06-27 12:00:00', '2026-01-01 00:00:00', '2026-06-27 10:00:00'),
(2, 'lisi', 'e10adc3949ba59abbe56e057f20f883e', '李四', '1995-06-20', '', '', 2, '2', '李四', '', '13800002222', 1, '127.0.0.1', '127.0.0.1', 500.00, 0.00, 200, 300, 2, 1, 3, 0, NULL, 'wechat', 0, 2, 0, '', 0, 'wechat', '2026-06-27 12:00:00', '2026-02-01 00:00:00', '2026-06-26 15:00:00'),
(3, 'wangwu', 'e10adc3949ba59abbe56e057f20f883e', '王五', '2000-03-10', '', '', 1, '3', '王五', '', '13800003333', 1, '127.0.0.1', '127.0.0.1', 0.00, 0.00, 0, 0, 0, 1, 0, 1, '2026-03-01 10:00:00', 'wechat', 0, 1, 0, '', 0, 'wechat', '2026-06-27 12:00:00', '2026-03-01 00:00:00', '2026-06-25 09:00:00');

-- ============================================================
-- 6. eb_user_address（用户地址）
-- ============================================================
DROP TABLE IF EXISTS `eb_user_address`;
CREATE TABLE `eb_user_address` (
  `id` int NOT NULL AUTO_INCREMENT,
  `uid` int NOT NULL DEFAULT 0 COMMENT '用户ID',
  `real_name` varchar(32) NOT NULL DEFAULT '' COMMENT '收货人',
  `phone` varchar(16) NOT NULL DEFAULT '' COMMENT '手机号',
  `province` varchar(32) NOT NULL DEFAULT '' COMMENT '省',
  `city` varchar(32) NOT NULL DEFAULT '' COMMENT '市',
  `district` varchar(32) NOT NULL DEFAULT '' COMMENT '区',
  `detail` varchar(255) NOT NULL DEFAULT '' COMMENT '详细地址',
  `post_code` varchar(8) NOT NULL DEFAULT '' COMMENT '邮编',
  `longitude` varchar(32) NOT NULL DEFAULT '' COMMENT '经度',
  `latitude` varchar(32) NOT NULL DEFAULT '' COMMENT '纬度',
  `is_default` tinyint NOT NULL DEFAULT 0 COMMENT '1默认0否',
  `is_del` tinyint NOT NULL DEFAULT 0 COMMENT '1删除0正常',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='用户地址表';

INSERT INTO `eb_user_address` (`id`, `uid`, `real_name`, `phone`, `province`, `city`, `district`, `detail`, `post_code`, `longitude`, `latitude`, `is_default`, `is_del`, `create_time`, `update_time`) VALUES
(1, 1, '张三', '13800001111', '北京市', '北京市', '朝阳区', '望京SOHO 1号楼', '100102', '116.48131', '39.99681', 1, 0, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(2, 1, '张三', '13800001111', '上海市', '上海市', '浦东新区', '陆家嘴金融中心', '200120', '121.50158', '31.23876', 0, 0, '2026-02-01 00:00:00', '2026-06-27 12:00:00'),
(3, 2, '李四', '13800002222', '广东省', '深圳市', '南山区', '科技园南区', '518057', '113.94368', '22.53064', 1, 0, '2026-02-01 00:00:00', '2026-06-27 12:00:00');

-- ============================================================
-- 7. eb_user_bill（账单）
-- ============================================================
DROP TABLE IF EXISTS `eb_user_bill`;
CREATE TABLE `eb_user_bill` (
  `id` int NOT NULL AUTO_INCREMENT,
  `uid` int NOT NULL DEFAULT 0 COMMENT '用户ID',
  `link_id` varchar(64) NOT NULL DEFAULT '' COMMENT '关联ID',
  `pm` int NOT NULL DEFAULT 0 COMMENT '0支出1收入',
  `title` varchar(64) NOT NULL DEFAULT '' COMMENT '标题',
  `category` varchar(32) NOT NULL DEFAULT '' COMMENT '分类',
  `type` varchar(32) NOT NULL DEFAULT '' COMMENT '类型',
  `number` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT '金额',
  `balance` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT '余额',
  `mark` varchar(255) NOT NULL DEFAULT '' COMMENT '备注',
  `status` int NOT NULL DEFAULT 1 COMMENT '状态',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='账单表';

INSERT INTO `eb_user_bill` (`id`, `uid`, `link_id`, `pm`, `title`, `category`, `type`, `number`, `balance`, `mark`, `status`, `create_time`, `update_time`) VALUES
(1, 1, '', 1, '系统充值', 'now_money', 'pay', 1000.00, 1000.00, '系统充值', 1, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(2, 1, 'WX20260601001', 0, '购买商品', 'now_money', 'pay', 299.00, 701.00, '购买商品', 1, '2026-06-01 10:00:00', '2026-06-27 12:00:00'),
(3, 1, '', 1, '签到奖励', 'integral', 'sign', 10.00, 10.00, '签到奖励', 1, '2026-06-25 08:00:00', '2026-06-27 12:00:00'),
(4, 2, '', 1, '系统充值', 'now_money', 'pay', 500.00, 500.00, '系统充值', 1, '2026-02-01 00:00:00', '2026-06-27 12:00:00');

-- ============================================================
-- 8. eb_user_level（用户等级记录）
-- ============================================================
DROP TABLE IF EXISTS `eb_user_level`;
CREATE TABLE `eb_user_level` (
  `id` int NOT NULL AUTO_INCREMENT,
  `uid` int NOT NULL DEFAULT 0 COMMENT '用户ID',
  `level_id` int NOT NULL DEFAULT 0 COMMENT '等级ID',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `is_del` tinyint NOT NULL DEFAULT 0 COMMENT '1删除0正常',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='用户等级记录表';

INSERT INTO `eb_user_level` (`id`, `uid`, `level_id`, `create_time`, `update_time`, `is_del`) VALUES
(1, 1, 2, '2026-01-01 00:00:00', '2026-06-27 12:00:00', 0),
(2, 2, 3, '2026-02-01 00:00:00', '2026-06-27 12:00:00', 0);

-- ============================================================
-- 9. eb_user_tag（标签）
-- ============================================================
DROP TABLE IF EXISTS `eb_user_tag`;
CREATE TABLE `eb_user_tag` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(32) NOT NULL DEFAULT '' COMMENT '标签名',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='用户标签表';

INSERT INTO `eb_user_tag` (`id`, `name`, `create_time`, `update_time`) VALUES
(1, '活跃用户', '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(2, 'VIP用户',  '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(3, '新用户',   '2026-01-01 00:00:00', '2026-06-27 12:00:00');

-- ============================================================
-- 10. eb_user_group（分组）
-- ============================================================
DROP TABLE IF EXISTS `eb_user_group`;
CREATE TABLE `eb_user_group` (
  `id` int NOT NULL AUTO_INCREMENT,
  `group_name` varchar(32) NOT NULL DEFAULT '' COMMENT '分组名',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='用户分组表';

INSERT INTO `eb_user_group` (`id`, `group_name`, `create_time`, `update_time`) VALUES
(1, '普通用户', '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(2, 'VIP用户',  '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(3, '企业用户', '2026-01-01 00:00:00', '2026-06-27 12:00:00');

-- ============================================================
-- 11. eb_user_sign（签到）
-- ============================================================
DROP TABLE IF EXISTS `eb_user_sign`;
CREATE TABLE `eb_user_sign` (
  `id` int NOT NULL AUTO_INCREMENT,
  `uid` int NOT NULL DEFAULT 0 COMMENT '用户ID',
  `title` varchar(64) NOT NULL DEFAULT '' COMMENT '标题',
  `number` int NOT NULL DEFAULT 0 COMMENT '获得积分',
  `balance` int NOT NULL DEFAULT 0 COMMENT '剩余积分',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='签到表';

INSERT INTO `eb_user_sign` (`id`, `uid`, `title`, `number`, `balance`, `create_time`, `update_time`) VALUES
(1, 1, '每日签到', 10, 10, '2026-06-25 08:00:00', '2026-06-27 12:00:00'),
(2, 1, '每日签到', 10, 20, '2026-06-26 08:00:00', '2026-06-27 12:00:00'),
(3, 2, '每日签到', 10, 10, '2026-06-26 08:00:00', '2026-06-27 12:00:00');

-- ============================================================
-- 12. eb_user_recharge（充值）
-- ============================================================
DROP TABLE IF EXISTS `eb_user_recharge`;
CREATE TABLE `eb_user_recharge` (
  `id` int NOT NULL AUTO_INCREMENT,
  `uid` int NOT NULL DEFAULT 0 COMMENT '用户ID',
  `order_id` varchar(64) NOT NULL DEFAULT '' COMMENT '充值订单号',
  `price` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT '充值金额',
  `paid_price` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT '实际支付金额',
  `refund_price` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT '退款金额',
  `paid` tinyint NOT NULL DEFAULT 0 COMMENT '1已支付0未支付',
  `pay_type` varchar(32) NOT NULL DEFAULT '' COMMENT '支付方式',
  `pay_time` datetime DEFAULT NULL COMMENT '支付时间',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `is_del` tinyint NOT NULL DEFAULT 0 COMMENT '1删除0正常',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='充值表';

INSERT INTO `eb_user_recharge` (`id`, `uid`, `order_id`, `price`, `paid_price`, `refund_price`, `paid`, `pay_type`, `pay_time`, `create_time`, `update_time`, `is_del`) VALUES
(1, 1, 'RC20260601001', 1000.00, 1000.00, 0.00, 1, 'weixin', '2026-06-01 10:00:00', '2026-06-01 10:00:00', '2026-06-27 12:00:00', 0);

-- ============================================================
-- 13. eb_user_extract（提现）
-- ============================================================
DROP TABLE IF EXISTS `eb_user_extract`;
CREATE TABLE `eb_user_extract` (
  `id` int NOT NULL AUTO_INCREMENT,
  `uid` int NOT NULL DEFAULT 0 COMMENT '用户ID',
  `name` varchar(32) NOT NULL DEFAULT '' COMMENT '姓名',
  `bank_name` varchar(64) NOT NULL DEFAULT '' COMMENT '银行名称',
  `bank_code` varchar(32) NOT NULL DEFAULT '' COMMENT '银行卡号',
  `extract_price` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT '提现金额',
  `mark` varchar(255) NOT NULL DEFAULT '' COMMENT '备注',
  `balance` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT '剩余余额',
  `fail_msg` varchar(255) NOT NULL DEFAULT '' COMMENT '失败原因',
  `status` int NOT NULL DEFAULT 0 COMMENT '0待审核1审核通过-1审核未通过',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `is_del` tinyint NOT NULL DEFAULT 0 COMMENT '1删除0正常',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='提现表';

INSERT INTO `eb_user_extract` (`id`, `uid`, `name`, `bank_name`, `bank_code`, `extract_price`, `mark`, `balance`, `fail_msg`, `status`, `create_time`, `update_time`, `is_del`) VALUES
(1, 1, '张三', '中国工商银行', '6222021234567890', 200.00, '日常提现', 501.00, '', 1, '2026-06-10 10:00:00', '2026-06-27 12:00:00', 0);

-- ============================================================
-- 14. eb_user_collect（收藏）
-- ============================================================
DROP TABLE IF EXISTS `eb_user_collect`;
CREATE TABLE `eb_user_collect` (
  `id` int NOT NULL AUTO_INCREMENT,
  `uid` int NOT NULL DEFAULT 0 COMMENT '用户ID',
  `product_id` int NOT NULL DEFAULT 0 COMMENT '商品ID',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='用户收藏表';

INSERT INTO `eb_user_collect` (`id`, `uid`, `product_id`, `create_time`) VALUES
(1, 1, 5, '2026-06-15 10:00:00'),
(2, 1, 4, '2026-06-16 10:00:00'),
(3, 2, 1, '2026-06-17 10:00:00');

-- ============================================================
-- 15. eb_store_product（商品）
-- ============================================================
DROP TABLE IF EXISTS `eb_store_product`;
CREATE TABLE `eb_store_product` (
  `id` int NOT NULL AUTO_INCREMENT,
  `mer_id` int NOT NULL DEFAULT 0 COMMENT '商户ID',
  `image` varchar(255) NOT NULL DEFAULT '' COMMENT '主图',
  `slider_image` text COMMENT '轮播图',
  `store_name` varchar(128) NOT NULL DEFAULT '' COMMENT '商品名称',
  `store_info` text COMMENT '商品简介',
  `keyword` varchar(255) NOT NULL DEFAULT '' COMMENT '关键词',
  `bar_code` varchar(32) NOT NULL DEFAULT '' COMMENT '条码',
  `cate_id` varchar(64) NOT NULL DEFAULT '' COMMENT '分类ID',
  `price` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT '售价',
  `vip_price` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT '会员价',
  `ot_price` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT '原价',
  `postage` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT '邮费',
  `unit_name` varchar(16) NOT NULL DEFAULT '' COMMENT '单位',
  `sort` int NOT NULL DEFAULT 0 COMMENT '排序',
  `sales` int NOT NULL DEFAULT 0 COMMENT '销量',
  `stock` int NOT NULL DEFAULT 0 COMMENT '库存',
  `is_show` tinyint NOT NULL DEFAULT 1 COMMENT '1上架0下架',
  `is_hot` tinyint NOT NULL DEFAULT 0 COMMENT '1热门0否',
  `is_benefit` tinyint NOT NULL DEFAULT 0 COMMENT '1促销0否',
  `is_best` tinyint NOT NULL DEFAULT 0 COMMENT '1精品0否',
  `is_new` tinyint NOT NULL DEFAULT 0 COMMENT '1新品0否',
  `is_postage` tinyint NOT NULL DEFAULT 0 COMMENT '1包邮0否',
  `is_del` tinyint NOT NULL DEFAULT 0 COMMENT '1删除0正常',
  `give_integral` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT '赠送积分',
  `cost` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT '成本价',
  `is_seckill` tinyint NOT NULL DEFAULT 0 COMMENT '1秒杀0否',
  `is_bargain` tinyint NOT NULL DEFAULT 0 COMMENT '1砍价0否',
  `is_good` tinyint NOT NULL DEFAULT 0 COMMENT '1拼团0否',
  `is_sub` tinyint NOT NULL DEFAULT 0 COMMENT '1分销0否',
  `ficti` int NOT NULL DEFAULT 0 COMMENT '虚拟销量',
  `browse` int NOT NULL DEFAULT 0 COMMENT '浏览量',
  `code_path` varchar(255) NOT NULL DEFAULT '' COMMENT '小程序码',
  `video_link` varchar(255) NOT NULL DEFAULT '' COMMENT '视频链接',
  `temp_id` int NOT NULL DEFAULT 0 COMMENT '运费模板ID',
  `spec_type` int NOT NULL DEFAULT 0 COMMENT '0单规格1多规格',
  `activity` varchar(255) NOT NULL DEFAULT '' COMMENT '活动',
  `version` int NOT NULL DEFAULT 0 COMMENT '版本号',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='商品表';

INSERT INTO `eb_store_product` (`id`, `mer_id`, `image`, `slider_image`, `store_name`, `store_info`, `keyword`, `bar_code`, `cate_id`, `price`, `vip_price`, `ot_price`, `postage`, `unit_name`, `sort`, `sales`, `stock`, `is_show`, `is_hot`, `is_benefit`, `is_best`, `is_new`, `is_postage`, `is_del`, `give_integral`, `cost`, `is_seckill`, `is_bargain`, `is_good`, `is_sub`, `ficti`, `browse`, `code_path`, `video_link`, `temp_id`, `spec_type`, `activity`, `version`, `create_time`, `update_time`) VALUES
(1,  0, '/products/air_fryer.jpg',       '["/products/air_fryer_1.jpg"]', '空气炸锅Pro',       '大容量空气炸锅，健康烹饪', '空气炸锅,厨房电器',     '', '7',  299.00, 279.00, 399.00, 0.00, '台', 0, 120, 500, 1, 1, 0, 0, 1, 1, 0, 29.90, 180.00, 0, 0, 0, 0, 50,  2000, '', '', 1, 0, '', 0, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(2,  0, '/products/milk_powder.jpg',      '["/products/milk_powder_1.jpg"]','有机奶粉800g',      '有机认证进口奶粉',       '奶粉,母婴',           '', '9',  258.00, 248.00, 298.00, 10.00, '罐', 0, 80,  300, 1, 0, 1, 0, 0, 0, 0, 25.80, 150.00, 0, 0, 0, 0, 30,  1000, '', '', 1, 0, '', 0, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(3,  0, '/products/camping_tent.jpg',     '["/products/camping_tent_1.jpg","/products/camping_tent_2.jpg"]', '户外露营帐篷', '双人防雨露营帐篷', '帐篷,露营,户外', '', '11', 599.00, 569.00, 799.00, 0.00, '顶', 0, 45,  100, 1, 0, 0, 1, 0, 1, 0, 59.90, 350.00, 0, 0, 0, 0, 20,  800,  '', '', 1, 1, '', 0, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(4,  0, '/products/beauty_device.jpg',    '["/products/beauty_device_1.jpg"]', 'RF美容仪',    '射频美容仪家用版',       '美容仪,美妆',         '', '12', 899.00, 859.00, 1299.00, 0.00, '台', 0, 60,  200, 1, 0, 0, 0, 1, 1, 0, 89.90, 500.00, 0, 0, 0, 0, 10,  600,  '', '', 1, 0, '', 0, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(5,  0, '/products/headphone.jpg',        '["/products/headphone_1.jpg","/products/headphone_2.jpg"]', '无线降噪耳机', '主动降噪蓝牙耳机', '耳机,降噪,蓝牙', '', '13', 499.00, 479.00, 699.00, 0.00, '副', 0, 200, 1000, 1, 1, 0, 1, 0, 1, 0, 49.90, 250.00, 0, 0, 0, 0, 100, 5000, '', '', 1, 1, '', 0, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(6,  0, '/products/cookware_set.jpg',     '["/products/cookware_set_1.jpg"]', '多功能锅具套装', '不粘锅套装组合',       '锅具,厨房',           '', '8',  399.00, 379.00, 599.00, 0.00, '套', 0, 30,  150, 1, 0, 0, 0, 0, 1, 0, 39.90, 200.00, 0, 0, 0, 0, 10,  500,  '', '', 1, 0, '', 0, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(7,  0, '/products/kids_toy.jpg',         '["/products/kids_toy_1.jpg"]', '儿童益智玩具',     '早教益智积木玩具',       '玩具,儿童,益智',       '', '10', 89.00,  79.00,  129.00, 8.00,  '件', 0, 150, 500, 1, 0, 1, 0, 0, 0, 0, 8.90,  40.00,  0, 0, 0, 0, 50,  2000, '', '', 1, 0, '', 0, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(8,  0, '/products/storage_set.jpg',      '["/products/storage_set_1.jpg"]', '日用收纳套装',   '居家收纳整理套装',       '收纳,日用',           '', '14', 49.00,  45.00,  69.00,  5.00,  '套', 0, 300, 800, 1, 0, 1, 0, 0, 0, 0, 4.90,  20.00,  0, 0, 0, 0, 100, 3000, '', '', 1, 0, '', 0, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(9,  0, '/products/headphone_seckill.jpg','["/products/headphone_seckill_1.jpg"]', '秒杀测试商品', '限时秒杀专区', '秒杀,耳机', '', '13', 299.00, 279.00, 499.00, 0.00, '副', 0, 0,   50,  1, 0, 0, 0, 0, 1, 0, 29.90, 150.00, 1, 0, 0, 0, 0,   100,  '', '', 1, 0, '1', 0, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(10, 0, '/products/beauty_bargain.jpg',   '["/products/beauty_bargain_1.jpg"]', '砍价测试商品', '砍价专区好物', '砍价,美容仪', '', '12', 599.00, 0.00,   899.00, 0.00, '台', 0, 0,   20,  1, 0, 0, 0, 0, 0, 0, 59.90, 300.00, 0, 1, 0, 0, 0,   50,   '', '', 1, 0, '2', 0, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(11, 0, '/products/tent_combo.jpg',       '["/products/tent_combo_1.jpg"]', '拼团测试商品',   '拼团优惠专区', '拼团,帐篷', '', '11', 199.00, 0.00,   299.00, 0.00, '顶', 0, 0,   100, 1, 0, 0, 0, 0, 0, 0, 19.90, 100.00, 0, 0, 1, 0, 0,   80,   '', '', 1, 0, '3', 0, '2026-01-01 00:00:00', '2026-06-27 12:00:00');

-- ============================================================
-- 16. eb_store_product_attr（商品属性）
-- ============================================================
DROP TABLE IF EXISTS `eb_store_product_attr`;
CREATE TABLE `eb_store_product_attr` (
  `id` int NOT NULL AUTO_INCREMENT,
  `product_id` int NOT NULL DEFAULT 0 COMMENT '商品ID',
  `attr_name` varchar(64) NOT NULL DEFAULT '' COMMENT '属性名',
  `attr_values` varchar(255) NOT NULL DEFAULT '' COMMENT '属性值',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='商品属性表';

INSERT INTO `eb_store_product_attr` (`id`, `product_id`, `attr_name`, `attr_values`, `create_time`, `update_time`) VALUES
(1, 3, '颜色', '军绿色,卡其色', '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(2, 5, '颜色', '黑色,白色',     '2026-01-01 00:00:00', '2026-06-27 12:00:00');

-- ============================================================
-- 17. eb_store_product_attr_value（商品属性值）
-- ============================================================
DROP TABLE IF EXISTS `eb_store_product_attr_value`;
CREATE TABLE `eb_store_product_attr_value` (
  `id` int NOT NULL AUTO_INCREMENT,
  `product_id` int NOT NULL DEFAULT 0 COMMENT '商品ID',
  `sku` varchar(128) NOT NULL DEFAULT '' COMMENT 'SKU',
  `stock` int NOT NULL DEFAULT 0 COMMENT '库存',
  `sales` int NOT NULL DEFAULT 0 COMMENT '销量',
  `price` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT '售价',
  `image` varchar(255) NOT NULL DEFAULT '' COMMENT '图片',
  `unique` varchar(64) NOT NULL DEFAULT '' COMMENT '唯一标识',
  `cost` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT '成本价',
  `bar_code` varchar(32) NOT NULL DEFAULT '' COMMENT '条码',
  `ot_price` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT '原价',
  `weight` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT '重量',
  `volume` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT '体积',
  `broker_price` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT '一级佣金',
  `brokerage` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT '二级佣金',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='商品属性值表';

INSERT INTO `eb_store_product_attr_value` (`id`, `product_id`, `sku`, `stock`, `sales`, `price`, `image`, `unique`, `cost`, `bar_code`, `ot_price`, `weight`, `volume`, `broker_price`, `brokerage`, `create_time`, `update_time`) VALUES
(1, 3, '军绿色', 50, 20, 599.00, '/products/camping_tent_green.jpg',  '3_green',  350.00, '', 799.00, 3.50, 0.05, 24.90, 12.00, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(2, 3, '卡其色', 50, 25, 599.00, '/products/camping_tent_khaki.jpg', '3_khaki',  350.00, '', 799.00, 3.50, 0.05, 24.90, 12.00, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(3, 5, '黑色',   500, 100, 499.00, '/products/headphone_black.jpg',   '5_black',  250.00, '', 699.00, 0.30, 0.01, 20.00, 10.00, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(4, 5, '白色',   500, 100, 499.00, '/products/headphone_white.jpg',   '5_white',  250.00, '', 699.00, 0.30, 0.01, 20.00, 10.00, '2026-01-01 00:00:00', '2026-06-27 12:00:00');

-- ============================================================
-- 18. eb_store_product_rule（规格）
-- ============================================================
DROP TABLE IF EXISTS `eb_store_product_rule`;
CREATE TABLE `eb_store_product_rule` (
  `id` int NOT NULL AUTO_INCREMENT,
  `rule_name` varchar(64) NOT NULL DEFAULT '' COMMENT '规格名',
  `rule_value` text COMMENT '规格值',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='商品规格表';

INSERT INTO `eb_store_product_rule` (`id`, `rule_name`, `rule_value`, `create_time`, `update_time`) VALUES
(1, '颜色', '[{"value":"黑色"},{"value":"白色"},{"value":"军绿色"},{"value":"卡其色"}]', '2026-01-01 00:00:00', '2026-06-27 12:00:00');

-- ============================================================
-- 19. eb_store_product_reply（评论）
-- ============================================================
DROP TABLE IF EXISTS `eb_store_product_reply`;
CREATE TABLE `eb_store_product_reply` (
  `id` int NOT NULL AUTO_INCREMENT,
  `product_id` int NOT NULL DEFAULT 0 COMMENT '商品ID',
  `uid` int NOT NULL DEFAULT 0 COMMENT '用户ID',
  `order_id` int NOT NULL DEFAULT 0 COMMENT '订单ID',
  `nickname` varchar(32) NOT NULL DEFAULT '' COMMENT '昵称',
  `avatar` varchar(255) NOT NULL DEFAULT '' COMMENT '头像',
  `comment` varchar(512) NOT NULL DEFAULT '' COMMENT '评论内容',
  `pics` varchar(512) NOT NULL DEFAULT '' COMMENT '评论图片',
  `product_score` int NOT NULL DEFAULT 0 COMMENT '商品评分',
  `service_score` int NOT NULL DEFAULT 0 COMMENT '服务评分',
  `status` tinyint NOT NULL DEFAULT 1 COMMENT '1显示0隐藏',
  `is_del` tinyint NOT NULL DEFAULT 0 COMMENT '1删除0正常',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='商品评论表';

INSERT INTO `eb_store_product_reply` (`id`, `product_id`, `uid`, `order_id`, `nickname`, `avatar`, `comment`, `pics`, `product_score`, `service_score`, `status`, `is_del`, `create_time`, `update_time`) VALUES
(1, 1, 1, 1, '张三', '', '空气炸锅很好用，做出来的食物酥脆可口！', '', 5, 5, 1, 0, '2026-06-05 10:00:00', '2026-06-27 12:00:00'),
(2, 5, 2, 3, '李四', '', '降噪效果不错，佩戴舒适，续航也很给力！', '', 4, 5, 1, 0, '2026-06-22 10:00:00', '2026-06-27 12:00:00'),
(3, 4, 1, 1, '张三', '', '美容仪用了两周效果明显，皮肤变好了！', '', 5, 4, 1, 0, '2026-06-10 10:00:00', '2026-06-27 12:00:00');

-- ============================================================
-- 20. eb_store_product_relation（点赞/收藏）
-- ============================================================
DROP TABLE IF EXISTS `eb_store_product_relation`;
CREATE TABLE `eb_store_product_relation` (
  `id` int NOT NULL AUTO_INCREMENT,
  `uid` int NOT NULL DEFAULT 0 COMMENT '用户ID',
  `product_id` int NOT NULL DEFAULT 0 COMMENT '商品ID',
  `type` varchar(16) NOT NULL DEFAULT '' COMMENT '类型',
  `category` varchar(16) NOT NULL DEFAULT '' COMMENT '分类',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='商品点赞/收藏表';

INSERT INTO `eb_store_product_relation` (`id`, `uid`, `product_id`, `type`, `category`, `create_time`, `update_time`) VALUES
(1, 1, 1, 'collect', 'product', '2026-06-10 10:00:00', '2026-06-27 12:00:00'),
(2, 1, 5, 'collect', 'product', '2026-06-15 10:00:00', '2026-06-27 12:00:00'),
(3, 2, 3, 'browse',  'product', '2026-06-20 10:00:00', '2026-06-27 12:00:00');

-- ============================================================
-- 21. eb_store_order（订单）
-- ============================================================
DROP TABLE IF EXISTS `eb_store_order`;
CREATE TABLE `eb_store_order` (
  `id` int NOT NULL AUTO_INCREMENT,
  `order_id` varchar(32) NOT NULL DEFAULT '' COMMENT '订单号',
  `uid` int NOT NULL DEFAULT 0 COMMENT '用户ID',
  `real_name` varchar(32) NOT NULL DEFAULT '' COMMENT '收货人',
  `user_phone` varchar(16) NOT NULL DEFAULT '' COMMENT '收货电话',
  `cart_id` varchar(255) NOT NULL DEFAULT '' COMMENT '购物车ID',
  `total_num` int NOT NULL DEFAULT 0 COMMENT '商品总数',
  `total_price` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT '总价',
  `total_postage` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT '总邮费',
  `pay_price` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT '实付金额',
  `pay_postage` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT '支付邮费',
  `deduction_price` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT '抵扣金额',
  `coupon_id` int NOT NULL DEFAULT 0 COMMENT '优惠券ID',
  `coupon_price` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT '优惠券金额',
  `paid` tinyint NOT NULL DEFAULT 0 COMMENT '1已支付0未支付',
  `pay_time` datetime DEFAULT NULL COMMENT '支付时间',
  `pay_type` varchar(32) NOT NULL DEFAULT '' COMMENT '支付方式',
  `create_timestamp` datetime DEFAULT NULL COMMENT '创建时间戳',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `status` int NOT NULL DEFAULT 0 COMMENT '0待发货1待发货2已发货3已收货-1取消-2退款中-3已退款',
  `refund_status` int NOT NULL DEFAULT 0 COMMENT '退款状态',
  `refund_reason` varchar(255) NOT NULL DEFAULT '' COMMENT '退款原因',
  `refund_reason_wap` varchar(255) NOT NULL DEFAULT '' COMMENT '退款说明',
  `refund_reason_wap_explain` varchar(255) NOT NULL DEFAULT '' COMMENT '退款备注',
  `is_del` tinyint NOT NULL DEFAULT 0 COMMENT '1删除0正常',
  `shipping_type` int NOT NULL DEFAULT 0 COMMENT '配送方式',
  `delivery_name` varchar(32) NOT NULL DEFAULT '' COMMENT '快递公司',
  `delivery_code` varchar(32) NOT NULL DEFAULT '' COMMENT '快递编码',
  `delivery_id` varchar(64) NOT NULL DEFAULT '' COMMENT '快递单号',
  `fiss_time` datetime DEFAULT NULL COMMENT '发货时间',
  `finshtime` datetime DEFAULT NULL COMMENT '完成时间',
  `verify_code` varchar(32) NOT NULL DEFAULT '' COMMENT '核销码',
  `store_id` int NOT NULL DEFAULT 0 COMMENT '门店ID',
  `remark` varchar(255) NOT NULL DEFAULT '' COMMENT '备注',
  `mer_id` int NOT NULL DEFAULT 0 COMMENT '商户ID',
  `is_mer_check` int NOT NULL DEFAULT 0 COMMENT '商户是否检查',
  `combination_id` int NOT NULL DEFAULT 0 COMMENT '拼团ID',
  `pink_id` int NOT NULL DEFAULT 0 COMMENT '拼团团ID',
  `cost` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT '成本价',
  `is_channel` int NOT NULL DEFAULT 0 COMMENT '渠道',
  `is_system_del` int NOT NULL DEFAULT 0 COMMENT '系统删除',
  `shipping_code` varchar(32) NOT NULL DEFAULT '' COMMENT '快递编码',
  `delivery_type` varchar(32) NOT NULL DEFAULT '' COMMENT '配送类型',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `clone` tinyint NOT NULL DEFAULT 0 COMMENT '克隆',
  `pay_integral` int NOT NULL DEFAULT 0 COMMENT '支付积分',
  `refund_integral` int NOT NULL DEFAULT 0 COMMENT '退款积分',
  `refund_price` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT '退款金额',
  `refund_reason_time` datetime DEFAULT NULL COMMENT '退款时间',
  `refund_reason_wap_img` varchar(255) NOT NULL DEFAULT '' COMMENT '退款图片',
  `is_alipay` tinyint NOT NULL DEFAULT 0 COMMENT '1支付宝0否',
  `verify_status` tinyint NOT NULL DEFAULT 0 COMMENT '核销状态',
  `verify_service_time` datetime DEFAULT NULL COMMENT '核销时间',
  `verify_service` varchar(32) NOT NULL DEFAULT '' COMMENT '核销人',
  `back_integral` int NOT NULL DEFAULT 0 COMMENT '退回积分',
  `is_remind` tinyint NOT NULL DEFAULT 0 COMMENT '提醒',
  `is_refund` tinyint NOT NULL DEFAULT 0 COMMENT '退款',
  `paid_price` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT '实际支付金额',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_order_id` (`order_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='订单表';

INSERT INTO `eb_store_order` (`id`, `order_id`, `uid`, `real_name`, `user_phone`, `cart_id`, `total_num`, `total_price`, `total_postage`, `pay_price`, `pay_postage`, `deduction_price`, `coupon_id`, `coupon_price`, `paid`, `pay_time`, `pay_type`, `create_timestamp`, `create_time`, `status`, `refund_status`, `refund_reason`, `refund_reason_wap`, `refund_reason_wap_explain`, `is_del`, `shipping_type`, `delivery_name`, `delivery_code`, `delivery_id`, `fiss_time`, `finshtime`, `verify_code`, `store_id`, `remark`, `mer_id`, `is_mer_check`, `combination_id`, `pink_id`, `cost`, `is_channel`, `is_system_del`, `shipping_code`, `delivery_type`, `update_time`, `clone`, `pay_integral`, `refund_integral`, `refund_price`, `refund_reason_time`, `refund_reason_wap_img`, `is_alipay`, `verify_status`, `verify_service_time`, `verify_service`, `back_integral`, `is_remind`, `is_refund`, `paid_price`) VALUES
(1, 'WX20260601001', 1, '张三', '13800001111', '1', 1, 299.00, 0.00, 289.00, 0.00, 0.00, 1, 10.00, 1, '2026-06-01 10:05:00', 'weixin', '2026-06-01 10:00:00', '2026-06-01 10:00:00', 3, 0, '', '', '', 0, 1, '顺丰速运', 'SF', 'SF1234567890', '2026-06-02 09:00:00', '2026-06-05 14:00:00', '', 0, '', 0, 0, 0, 0, 180.00, 0, 0, '', 'express', '2026-06-05 14:00:00', 0, 0, 0, 0.00, NULL, '', 0, 0, NULL, '', 0, 0, 0, 289.00),
(2, 'WX20260615002', 1, '张三', '13800001111', '2', 1, 599.00, 0.00, 599.00, 0.00, 0.00, 0, 0.00, 1, '2026-06-15 11:05:00', 'weixin', '2026-06-15 11:00:00', '2026-06-15 11:00:00', 2, 0, '', '', '', 0, 1, '顺丰速运', 'SF', 'SF9876543210', '2026-06-16 10:00:00', NULL, '', 0, '', 0, 0, 0, 0, 350.00, 0, 0, '', 'express', '2026-06-16 10:00:00', 0, 0, 0, 0.00, NULL, '', 0, 0, NULL, '', 0, 0, 0, 599.00),
(3, 'WX20260620003', 2, '李四', '13800002222', '3', 1, 499.00, 0.00, 489.00, 0.00, 0.00, 1, 10.00, 1, '2026-06-20 15:05:00', 'weixin', '2026-06-20 15:00:00', '2026-06-20 15:00:00', 1, 0, '', '', '', 0, 1, '', '', '', NULL, NULL, '', 0, '', 0, 0, 0, 0, 250.00, 0, 0, '', '', '2026-06-20 15:05:00', 0, 0, 0, 0.00, NULL, '', 0, 0, NULL, '', 0, 0, 0, 489.00),
(4, 'WX20260625004', 2, '李四', '13800002222', '4', 1, 89.00, 8.00, 89.00, 8.00, 0.00, 0, 0.00, 0, NULL, '', '2026-06-25 16:00:00', '2026-06-25 16:00:00', 0, 0, '', '', '', 0, 1, '', '', '', NULL, NULL, '', 0, '', 0, 0, 0, 0, 40.00, 0, 0, '', '', '2026-06-25 16:00:00', 0, 0, 0, 0.00, NULL, '', 0, 0, NULL, '', 0, 0, 0, 0.00),
(5, 'WX20260625005', 3, '王五', '13800003333', '5', 1, 49.00, 5.00, 49.00, 5.00, 0.00, 0, 0.00, 1, '2026-06-25 17:05:00', 'weixin', '2026-06-25 17:00:00', '2026-06-25 17:00:00', -2, 1, '商品与描述不符', '质量问题', '希望全额退款', 0, 1, '', '', '', NULL, NULL, '', 0, '', 0, 0, 0, 0, 20.00, 0, 0, '', '', '2026-06-26 10:00:00', 0, 0, 0, 0.00, '2026-06-26 10:00:00', '', 0, 0, NULL, '', 0, 0, 0, 49.00);

-- ============================================================
-- 22. eb_store_order_info（订单详情）
-- ============================================================
DROP TABLE IF EXISTS `eb_store_order_info`;
CREATE TABLE `eb_store_order_info` (
  `id` int NOT NULL AUTO_INCREMENT,
  `order_id` varchar(32) NOT NULL DEFAULT '' COMMENT '订单号',
  `product_id` int NOT NULL DEFAULT 0 COMMENT '商品ID',
  `sku` varchar(128) NOT NULL DEFAULT '' COMMENT 'SKU',
  `cart_num` int NOT NULL DEFAULT 0 COMMENT '购买数量',
  `true_price` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT '实际单价',
  `total_price` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT '总价',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='订单详情表';

INSERT INTO `eb_store_order_info` (`id`, `order_id`, `product_id`, `sku`, `cart_num`, `true_price`, `total_price`, `create_time`, `update_time`) VALUES
(1, 'WX20260601001', 1, '',      1, 299.00, 299.00, '2026-06-01 10:00:00', '2026-06-27 12:00:00'),
(2, 'WX20260615002', 3, '军绿色', 1, 599.00, 599.00, '2026-06-15 11:00:00', '2026-06-27 12:00:00'),
(3, 'WX20260620003', 5, '黑色',   1, 499.00, 499.00, '2026-06-20 15:00:00', '2026-06-27 12:00:00'),
(4, 'WX20260625004', 7, '',      1, 89.00,  89.00,  '2026-06-25 16:00:00', '2026-06-27 12:00:00'),
(5, 'WX20260625005', 8, '',      1, 49.00,  49.00,  '2026-06-25 17:00:00', '2026-06-27 12:00:00');

-- ============================================================
-- 23. eb_store_order_status（订单状态）
-- ============================================================
DROP TABLE IF EXISTS `eb_store_order_status`;
CREATE TABLE `eb_store_order_status` (
  `id` int NOT NULL AUTO_INCREMENT,
  `order_id` varchar(32) NOT NULL DEFAULT '' COMMENT '订单号',
  `change_type` varchar(64) NOT NULL DEFAULT '' COMMENT '变更类型',
  `change_message` varchar(255) NOT NULL DEFAULT '' COMMENT '变更信息',
  `change_time` datetime DEFAULT NULL COMMENT '变更时间',
  `oid` int NOT NULL DEFAULT 0 COMMENT '订单ID',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='订单状态表';

INSERT INTO `eb_store_order_status` (`id`, `order_id`, `change_type`, `change_message`, `change_time`, `oid`) VALUES
-- 订单1: create -> pay -> send -> receive
(1,  'WX20260601001', 'create_order',  '订单创建',   '2026-06-01 10:00:00', 1),
(2,  'WX20260601001', 'pay_success',   '支付成功',   '2026-06-01 10:05:00', 1),
(3,  'WX20260601001', 'delivery_send', '已发货',     '2026-06-02 09:00:00', 1),
(4,  'WX20260601001', 'take_delivery', '已收货',     '2026-06-05 14:00:00', 1),
-- 订单2: create -> pay -> send
(5,  'WX20260615002', 'create_order',  '订单创建',   '2026-06-15 11:00:00', 2),
(6,  'WX20260615002', 'pay_success',   '支付成功',   '2026-06-15 11:05:00', 2),
(7,  'WX20260615002', 'delivery_send', '已发货',     '2026-06-16 10:00:00', 2),
-- 订单3: create -> pay
(8,  'WX20260620003', 'create_order',  '订单创建',   '2026-06-20 15:00:00', 3),
(9,  'WX20260620003', 'pay_success',   '支付成功',   '2026-06-20 15:05:00', 3),
-- 订单4: create
(10, 'WX20260625004', 'create_order',  '订单创建',   '2026-06-25 16:00:00', 4),
-- 订单5: create -> pay -> refund_apply
(11, 'WX20260625005', 'create_order',    '订单创建',   '2026-06-25 17:00:00', 5),
(12, 'WX20260625005', 'pay_success',     '支付成功',   '2026-06-25 17:05:00', 5),
(13, 'WX20260625005', 'refund_apply',    '申请退款',   '2026-06-26 10:00:00', 5);

-- ============================================================
-- 24. eb_store_cart（购物车）
-- ============================================================
DROP TABLE IF EXISTS `eb_store_cart`;
CREATE TABLE `eb_store_cart` (
  `id` int NOT NULL AUTO_INCREMENT,
  `uid` int NOT NULL DEFAULT 0 COMMENT '用户ID',
  `type` varchar(16) NOT NULL DEFAULT '' COMMENT '类型',
  `product_id` int NOT NULL DEFAULT 0 COMMENT '商品ID',
  `sku_id` int NOT NULL DEFAULT 0 COMMENT 'SKU ID',
  `cart_num` int NOT NULL DEFAULT 0 COMMENT '数量',
  `cart_price` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT '价格',
  `combination_id` int NOT NULL DEFAULT 0 COMMENT '拼团ID',
  `seckill_id` int NOT NULL DEFAULT 0 COMMENT '秒杀ID',
  `bargain_id` int NOT NULL DEFAULT 0 COMMENT '砍价ID',
  `user_info` text COMMENT '用户信息',
  `is_pay` tinyint NOT NULL DEFAULT 0 COMMENT '1已支付0未支付',
  `is_del` tinyint NOT NULL DEFAULT 0 COMMENT '1删除0正常',
  `is_new` tinyint NOT NULL DEFAULT 1 COMMENT '1新商品0否',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='购物车表';

INSERT INTO `eb_store_cart` (`id`, `uid`, `type`, `product_id`, `sku_id`, `cart_num`, `cart_price`, `combination_id`, `seckill_id`, `bargain_id`, `user_info`, `is_pay`, `is_del`, `is_new`, `create_time`, `update_time`) VALUES
(1, 1, 'product', 2, 0, 1, 258.00, 0, 0, 0, '', 0, 0, 1, '2026-06-27 10:00:00', '2026-06-27 12:00:00'),
(2, 1, 'product', 8, 0, 2, 49.00,  0, 0, 0, '', 0, 0, 1, '2026-06-27 10:05:00', '2026-06-27 12:00:00'),
(3, 2, 'product', 1, 0, 1, 299.00, 0, 0, 0, '', 0, 0, 1, '2026-06-27 09:00:00', '2026-06-27 12:00:00');

-- ============================================================
-- 25. eb_store_coupon（优惠券）
-- ============================================================
DROP TABLE IF EXISTS `eb_store_coupon`;
CREATE TABLE `eb_store_coupon` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(64) NOT NULL DEFAULT '' COMMENT '优惠券名称',
  `coupon_price` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT '优惠券面值',
  `use_min_price` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT '最低消费金额',
  `coupon_type` int NOT NULL DEFAULT 0 COMMENT '优惠券类型',
  `type` int NOT NULL DEFAULT 0 COMMENT '使用类型0通用1商品',
  `product_id` varchar(255) NOT NULL DEFAULT '' COMMENT '商品ID',
  `category` varchar(255) NOT NULL DEFAULT '' COMMENT '分类',
  `start_time` datetime DEFAULT NULL COMMENT '开始时间',
  `end_time` datetime DEFAULT NULL COMMENT '结束时间',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `status` tinyint NOT NULL DEFAULT 1 COMMENT '1正常0关闭',
  `sort` int NOT NULL DEFAULT 0 COMMENT '排序',
  `is_del` tinyint NOT NULL DEFAULT 0 COMMENT '1删除0正常',
  `receive_type` int NOT NULL DEFAULT 0 COMMENT '领取方式',
  `receive_num` int NOT NULL DEFAULT 0 COMMENT '领取数量',
  `is_permanent` tinyint NOT NULL DEFAULT 0 COMMENT '1永久0否',
  `is_full` int NOT NULL DEFAULT 0 COMMENT '是否满减',
  `discount` int NOT NULL DEFAULT 0 COMMENT '折扣',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='优惠券表';

INSERT INTO `eb_store_coupon` (`id`, `title`, `coupon_price`, `use_min_price`, `coupon_type`, `type`, `product_id`, `category`, `start_time`, `end_time`, `create_time`, `update_time`, `status`, `sort`, `is_del`, `receive_type`, `receive_num`, `is_permanent`, `is_full`, `discount`) VALUES
(1, '满100减10',       10.00,  100.00, 1, 0, '',   '', '2026-01-01 00:00:00', '2026-12-31 23:59:59', '2026-01-01 00:00:00', '2026-06-27 12:00:00', 1, 0, 0, 1, 100, 0, 0, 0),
(2, '满300减50',       50.00,  300.00, 1, 0, '',   '', '2026-01-01 00:00:00', '2026-12-31 23:59:59', '2026-01-01 00:00:00', '2026-06-27 12:00:00', 1, 0, 0, 1, 50,  0, 0, 0),
(3, '满500减100',     100.00,  500.00, 1, 0, '',   '', '2026-01-01 00:00:00', '2026-12-31 23:59:59', '2026-01-01 00:00:00', '2026-06-27 12:00:00', 1, 0, 0, 1, 20,  0, 0, 0),
(4, '新人专享券',      20.00,   50.00, 1, 0, '',   '', '2026-01-01 00:00:00', '2026-12-31 23:59:59', '2026-01-01 00:00:00', '2026-06-27 12:00:00', 1, 0, 0, 2, 200, 0, 0, 0),
(5, '限商品-耳机专享', 50.00,  400.00, 1, 1, '5',  '', '2026-01-01 00:00:00', '2026-12-31 23:59:59', '2026-01-01 00:00:00', '2026-06-27 12:00:00', 1, 0, 0, 1, 30,  0, 0, 0);

-- ============================================================
-- 26. eb_store_coupon_user（优惠券记录）
-- ============================================================
DROP TABLE IF EXISTS `eb_store_coupon_user`;
CREATE TABLE `eb_store_coupon_user` (
  `id` int NOT NULL AUTO_INCREMENT,
  `coupon_id` int NOT NULL DEFAULT 0 COMMENT '优惠券ID',
  `uid` int NOT NULL DEFAULT 0 COMMENT '用户ID',
  `name` varchar(64) NOT NULL DEFAULT '' COMMENT '优惠券名称',
  `money` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT '面值',
  `min_price` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT '最低消费',
  `start_time` datetime DEFAULT NULL COMMENT '开始时间',
  `end_time` datetime DEFAULT NULL COMMENT '结束时间',
  `status` int NOT NULL DEFAULT 0 COMMENT '0未使用1已使用2已过期',
  `use_time` datetime DEFAULT NULL COMMENT '使用时间',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `is_del` tinyint NOT NULL DEFAULT 0 COMMENT '1删除0正常',
  `coupon_type` int NOT NULL DEFAULT 0 COMMENT '优惠券类型',
  `source` int NOT NULL DEFAULT 0 COMMENT '来源',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='优惠券记录表';

INSERT INTO `eb_store_coupon_user` (`id`, `coupon_id`, `uid`, `name`, `money`, `min_price`, `start_time`, `end_time`, `status`, `use_time`, `create_time`, `update_time`, `is_del`, `coupon_type`, `source`) VALUES
(1, 1, 1, '满100减10', 10.00, 100.00, '2026-01-01 00:00:00', '2026-12-31 23:59:59', 0, NULL, '2026-06-01 00:00:00', '2026-06-27 12:00:00', 0, 1, 1),
(2, 2, 1, '满300减50', 50.00, 300.00, '2026-01-01 00:00:00', '2026-12-31 23:59:59', 1, '2026-06-20 10:00:00', '2026-06-01 00:00:00', '2026-06-27 12:00:00', 0, 1, 1),
(3, 1, 2, '满100减10', 10.00, 100.00, '2026-01-01 00:00:00', '2026-12-31 23:59:59', 0, NULL, '2026-06-10 00:00:00', '2026-06-27 12:00:00', 0, 1, 1);

-- ============================================================
-- 27. eb_store_seckill（秒杀）
-- ============================================================
DROP TABLE IF EXISTS `eb_store_seckill`;
CREATE TABLE `eb_store_seckill` (
  `id` int NOT NULL AUTO_INCREMENT,
  `product_id` int NOT NULL DEFAULT 0 COMMENT '商品ID',
  `images` text COMMENT '图片',
  `title` varchar(128) NOT NULL DEFAULT '' COMMENT '活动标题',
  `info` text COMMENT '活动简介',
  `price` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT '秒杀价',
  `cost` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT '成本价',
  `stock` int NOT NULL DEFAULT 0 COMMENT '库存',
  `sales` int NOT NULL DEFAULT 0 COMMENT '销量',
  `unit_name` varchar(16) NOT NULL DEFAULT '' COMMENT '单位',
  `start_time` datetime DEFAULT NULL COMMENT '开始时间',
  `stop_time` datetime DEFAULT NULL COMMENT '结束时间',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `status` tinyint NOT NULL DEFAULT 1 COMMENT '1开启0关闭',
  `is_show` tinyint NOT NULL DEFAULT 1 COMMENT '1显示0隐藏',
  `is_del` tinyint NOT NULL DEFAULT 0 COMMENT '1删除0正常',
  `num` int NOT NULL DEFAULT 0 COMMENT '限购数量',
  `once_num` int NOT NULL DEFAULT 0 COMMENT '每次限购',
  `sort` int NOT NULL DEFAULT 0 COMMENT '排序',
  `time_id` int NOT NULL DEFAULT 0 COMMENT '时段ID',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='秒杀商品表';

INSERT INTO `eb_store_seckill` (`id`, `product_id`, `images`, `title`, `info`, `price`, `cost`, `stock`, `sales`, `unit_name`, `start_time`, `stop_time`, `create_time`, `update_time`, `status`, `is_show`, `is_del`, `num`, `once_num`, `sort`, `time_id`) VALUES
(1, 9, '["/products/headphone_seckill_1.jpg"]', '无线降噪耳机限时秒杀', '限时秒杀，数量有限', 199.00, 150.00, 50, 0, '副', '2026-06-27 10:00:00', '2026-06-27 10:59:59', '2026-06-01 00:00:00', '2026-06-27 12:00:00', 1, 1, 0, 1, 1, 0, 1),
(2, 1, '["/products/air_fryer_seckill.jpg"]', '空气炸锅秒杀', '厨房必备秒杀', 199.00, 180.00, 20, 0, '台', '2026-06-27 14:00:00', '2026-06-27 14:59:59', '2026-06-01 00:00:00', '2026-06-27 12:00:00', 1, 1, 0, 1, 1, 0, 2);

-- ============================================================
-- 28. eb_store_seckill_manger（秒杀时段）
-- ============================================================
DROP TABLE IF EXISTS `eb_store_seckill_manger`;
CREATE TABLE `eb_store_seckill_manger` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(32) NOT NULL DEFAULT '' COMMENT '时段名称',
  `start_time` datetime DEFAULT NULL COMMENT '开始时间',
  `stop_time` datetime DEFAULT NULL COMMENT '结束时间',
  `status` tinyint NOT NULL DEFAULT 1 COMMENT '1开启0关闭',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `is_del` tinyint NOT NULL DEFAULT 0 COMMENT '1删除0正常',
  `sort` int NOT NULL DEFAULT 0 COMMENT '排序',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='秒杀时段表';

INSERT INTO `eb_store_seckill_manger` (`id`, `name`, `start_time`, `stop_time`, `status`, `create_time`, `update_time`, `is_del`, `sort`) VALUES
(1, '10:00场', '2026-01-01 10:00:00', '2026-01-01 10:59:59', 1, '2026-01-01 00:00:00', '2026-06-27 12:00:00', 0, 1),
(2, '14:00场', '2026-01-01 14:00:00', '2026-01-01 14:59:59', 1, '2026-01-01 00:00:00', '2026-06-27 12:00:00', 0, 2),
(3, '20:00场', '2026-01-01 20:00:00', '2026-01-01 20:59:59', 1, '2026-01-01 00:00:00', '2026-06-27 12:00:00', 0, 3);

-- ============================================================
-- 29. eb_store_bargain（砍价）
-- ============================================================
DROP TABLE IF EXISTS `eb_store_bargain`;
CREATE TABLE `eb_store_bargain` (
  `id` int NOT NULL AUTO_INCREMENT,
  `product_id` int NOT NULL DEFAULT 0 COMMENT '商品ID',
  `title` varchar(128) NOT NULL DEFAULT '' COMMENT '活动标题',
  `image` varchar(255) NOT NULL DEFAULT '' COMMENT '主图',
  `images` text COMMENT '轮播图',
  `info` text COMMENT '活动简介',
  `price` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT '原价',
  `min_price` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT '底价',
  `bargain_num` int NOT NULL DEFAULT 0 COMMENT '砍价次数',
  `people_num` int NOT NULL DEFAULT 0 COMMENT '帮砍人数',
  `unit_name` varchar(16) NOT NULL DEFAULT '' COMMENT '单位',
  `stock` int NOT NULL DEFAULT 0 COMMENT '库存',
  `sales` int NOT NULL DEFAULT 0 COMMENT '销量',
  `sort` int NOT NULL DEFAULT 0 COMMENT '排序',
  `start_time` datetime DEFAULT NULL COMMENT '开始时间',
  `stop_time` datetime DEFAULT NULL COMMENT '结束时间',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `status` tinyint NOT NULL DEFAULT 1 COMMENT '1开启0关闭',
  `is_del` tinyint NOT NULL DEFAULT 0 COMMENT '1删除0正常',
  `is_show` tinyint NOT NULL DEFAULT 1 COMMENT '1显示0隐藏',
  `num` int NOT NULL DEFAULT 0 COMMENT '限购数量',
  `once_num` int NOT NULL DEFAULT 0 COMMENT '每次限购',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='砍价商品表';

INSERT INTO `eb_store_bargain` (`id`, `product_id`, `title`, `image`, `images`, `info`, `price`, `min_price`, `bargain_num`, `people_num`, `unit_name`, `stock`, `sales`, `sort`, `start_time`, `stop_time`, `create_time`, `update_time`, `status`, `is_del`, `is_show`, `num`, `once_num`) VALUES
(1, 10, 'RF美容仪砍价', '/products/beauty_bargain.jpg', '["/products/beauty_bargain_1.jpg"]', 'RF美容仪砍价活动', 599.00, 299.00, 3, 5, '台', 20, 0, 0, '2026-06-01 00:00:00', '2026-07-31 23:59:59', '2026-06-01 00:00:00', '2026-06-27 12:00:00', 1, 0, 1, 1, 1),
(2, 4,  '美容仪砍价活动', '/products/beauty_device.jpg', '["/products/beauty_device_1.jpg"]', '美容仪限时砍价', 899.00, 499.00, 5, 10, '台', 10, 0, 0, '2026-06-01 00:00:00', '2026-07-31 23:59:59', '2026-06-01 00:00:00', '2026-06-27 12:00:00', 1, 0, 1, 1, 1);

-- ============================================================
-- 30. eb_store_bargain_user（砍价参与）
-- ============================================================
DROP TABLE IF EXISTS `eb_store_bargain_user`;
CREATE TABLE `eb_store_bargain_user` (
  `id` int NOT NULL AUTO_INCREMENT,
  `bargain_id` int NOT NULL DEFAULT 0 COMMENT '砍价ID',
  `uid` int NOT NULL DEFAULT 0 COMMENT '用户ID',
  `order_id` varchar(32) NOT NULL DEFAULT '' COMMENT '订单号',
  `price` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT '原价',
  `min_price` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT '底价',
  `bargained_price` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT '已砍价格',
  `status` int NOT NULL DEFAULT 0 COMMENT '0未开始1进行中2已完成',
  `is_del` tinyint NOT NULL DEFAULT 0 COMMENT '1删除0正常',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='砍价参与表';

INSERT INTO `eb_store_bargain_user` (`id`, `bargain_id`, `uid`, `order_id`, `price`, `min_price`, `bargained_price`, `status`, `is_del`, `create_time`, `update_time`) VALUES
(1, 1, 1, '', 599.00, 299.00, 150.00, 1, 0, '2026-06-20 10:00:00', '2026-06-27 12:00:00');

-- ============================================================
-- 31. eb_store_combination（拼团）
-- ============================================================
DROP TABLE IF EXISTS `eb_store_combination`;
CREATE TABLE `eb_store_combination` (
  `id` int NOT NULL AUTO_INCREMENT,
  `product_id` int NOT NULL DEFAULT 0 COMMENT '商品ID',
  `mer_id` int NOT NULL DEFAULT 0 COMMENT '商户ID',
  `image` varchar(255) NOT NULL DEFAULT '' COMMENT '主图',
  `images` text COMMENT '轮播图',
  `title` varchar(128) NOT NULL DEFAULT '' COMMENT '活动标题',
  `attr` varchar(255) NOT NULL DEFAULT '' COMMENT '属性',
  `people` int NOT NULL DEFAULT 0 COMMENT '拼团人数',
  `paying` int NOT NULL DEFAULT 0 COMMENT '正在支付人数',
  `info` text COMMENT '活动简介',
  `price` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT '拼团价',
  `product_price` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT '原价',
  `postage` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT '邮费',
  `sales` int NOT NULL DEFAULT 0 COMMENT '销量',
  `stock` int NOT NULL DEFAULT 0 COMMENT '库存',
  `start_time` datetime DEFAULT NULL COMMENT '开始时间',
  `stop_time` datetime DEFAULT NULL COMMENT '结束时间',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `is_show` tinyint NOT NULL DEFAULT 1 COMMENT '1显示0隐藏',
  `is_del` tinyint NOT NULL DEFAULT 0 COMMENT '1删除0正常',
  `unit_name` varchar(16) NOT NULL DEFAULT '' COMMENT '单位',
  `sort` int NOT NULL DEFAULT 0 COMMENT '排序',
  `num` int NOT NULL DEFAULT 0 COMMENT '限购数量',
  `once_num` int NOT NULL DEFAULT 0 COMMENT '每次限购',
  `virtual_sales` int NOT NULL DEFAULT 0 COMMENT '虚拟销量',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='拼团商品表';

INSERT INTO `eb_store_combination` (`id`, `product_id`, `mer_id`, `image`, `images`, `title`, `attr`, `people`, `paying`, `info`, `price`, `product_price`, `postage`, `sales`, `stock`, `start_time`, `stop_time`, `create_time`, `update_time`, `is_show`, `is_del`, `unit_name`, `sort`, `num`, `once_num`, `virtual_sales`) VALUES
(1, 11, 0, '/products/tent_combo.jpg', '["/products/tent_combo_1.jpg"]', '露营帐篷拼团', '', 3, 0, '3人成团超值优惠', 159.00, 199.00, 0.00, 10, 100, '2026-06-01 00:00:00', '2026-07-31 23:59:59', '2026-06-01 00:00:00', '2026-06-27 12:00:00', 1, 0, '顶', 0, 1, 1, 10),
(2, 5,  0, '/products/headphone_combo.jpg', '["/products/headphone_combo_1.jpg"]', '无线降噪耳机拼团', '', 2, 0, '2人成团享优惠', 449.00, 499.00, 0.00, 5, 50, '2026-06-01 00:00:00', '2026-07-31 23:59:59', '2026-06-01 00:00:00', '2026-06-27 12:00:00', 1, 0, '副', 0, 1, 1, 5);

-- ============================================================
-- 32. eb_store_pink（拼团记录）
-- ============================================================
DROP TABLE IF EXISTS `eb_store_pink`;
CREATE TABLE `eb_store_pink` (
  `id` int NOT NULL AUTO_INCREMENT,
  `uid` int NOT NULL DEFAULT 0 COMMENT '用户ID',
  `order_id` varchar(32) NOT NULL DEFAULT '' COMMENT '订单号',
  `order_id_key` varchar(32) NOT NULL DEFAULT '' COMMENT '订单号Key',
  `product_id` int NOT NULL DEFAULT 0 COMMENT '商品ID',
  `combination_id` int NOT NULL DEFAULT 0 COMMENT '拼团ID',
  `total_people` int NOT NULL DEFAULT 0 COMMENT '总人数',
  `people` int NOT NULL DEFAULT 0 COMMENT '已参团人数',
  `status` int NOT NULL DEFAULT 0 COMMENT '0未完成1进行中2已完成-1拼团失败',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `is_del` tinyint NOT NULL DEFAULT 0 COMMENT '1删除0正常',
  `k_id` int NOT NULL DEFAULT 0 COMMENT '团长ID',
  `stop_time` datetime DEFAULT NULL COMMENT '结束时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='拼团记录表';

INSERT INTO `eb_store_pink` (`id`, `uid`, `order_id`, `order_id_key`, `product_id`, `combination_id`, `total_people`, `people`, `status`, `create_time`, `update_time`, `is_del`, `k_id`, `stop_time`) VALUES
(1, 1, 'WX20260627001', 'WX20260627001', 11, 1, 3, 1, 1, '2026-06-27 10:00:00', '2026-06-27 12:00:00', 0, 0, '2026-07-01 00:00:00'),
(2, 2, 'WX20260620002', 'WX20260620002', 5,  2, 2, 2, 2, '2026-06-20 15:00:00', '2026-06-20 16:00:00', 0, 0, '2026-06-25 00:00:00');

-- ============================================================
-- 33. eb_article（文章）
-- ============================================================
DROP TABLE IF EXISTS `eb_article`;
CREATE TABLE `eb_article` (
  `id` int NOT NULL AUTO_INCREMENT,
  `cid` int NOT NULL DEFAULT 0 COMMENT '分类ID',
  `title` varchar(128) NOT NULL DEFAULT '' COMMENT '标题',
  `author` varchar(32) NOT NULL DEFAULT '' COMMENT '作者',
  `image_url_input` varchar(255) NOT NULL DEFAULT '' COMMENT '封面图',
  `content` text COMMENT '内容',
  `synopsis` varchar(255) NOT NULL DEFAULT '' COMMENT '摘要',
  `share_title` varchar(128) NOT NULL DEFAULT '' COMMENT '分享标题',
  `share_synopsis` varchar(255) NOT NULL DEFAULT '' COMMENT '分享摘要',
  `visit` int NOT NULL DEFAULT 0 COMMENT '浏览量',
  `sort` int NOT NULL DEFAULT 0 COMMENT '排序',
  `url` varchar(255) NOT NULL DEFAULT '' COMMENT '外链',
  `status` tinyint NOT NULL DEFAULT 1 COMMENT '1显示0隐藏',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `is_del` tinyint NOT NULL DEFAULT 0 COMMENT '1删除0正常',
  `hide` tinyint NOT NULL DEFAULT 0 COMMENT '1隐藏0显示',
  `admin_id` int NOT NULL DEFAULT 0 COMMENT '管理员ID',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='文章表';

INSERT INTO `eb_article` (`id`, `cid`, `title`, `author`, `image_url_input`, `content`, `synopsis`, `share_title`, `share_synopsis`, `visit`, `sort`, `url`, `status`, `create_time`, `update_time`, `is_del`, `hide`, `admin_id`) VALUES
(1, 1, '平台服务协议', 'admin', '', '<p>平台服务协议正文内容，包含用户权利义务、服务条款、免责声明等。</p>', '平台服务协议', '', '', 50, 0, '', 1, '2026-01-01 00:00:00', '2026-06-27 12:00:00', 0, 0, 1),
(2, 1, '隐私政策',     'admin', '', '<p>隐私政策正文内容，包含个人信息收集、使用、存储、共享等条款。</p>', '隐私政策',     '', '', 30, 0, '', 1, '2026-01-01 00:00:00', '2026-06-27 12:00:00', 0, 0, 1),
(3, 2, '新品上线:无线降噪耳机', 'admin', '', '<p>全新无线降噪耳机正式上线！主动降噪技术，40小时续航，佩戴舒适。</p>', '无线降噪耳机新品介绍', '新品上线', '无线降噪耳机正式上线', 100, 0, '', 1, '2026-06-15 00:00:00', '2026-06-27 12:00:00', 0, 0, 1),
(4, 2, '夏日特惠活动', 'admin', '', '<p>夏日特惠活动火热进行中，满300减50，满500减100，更多优惠等你来！</p>', '夏日特惠活动介绍', '夏日特惠', '夏日特惠活动火热进行中', 200, 0, '', 1, '2026-06-20 00:00:00', '2026-06-27 12:00:00', 0, 0, 1),
(5, 3, '如何使用优惠券', 'admin', '', '<p>1.进入个人中心-优惠券；2.选择可用优惠券；3.下单时选择优惠券抵扣。</p>', '优惠券使用说明', '', '', 50, 0, '', 1, '2026-06-01 00:00:00', '2026-06-27 12:00:00', 0, 0, 1);

-- ============================================================
-- 34. eb_article_category（文章分类）
-- ============================================================
DROP TABLE IF EXISTS `eb_article_category`;
CREATE TABLE `eb_article_category` (
  `id` int NOT NULL AUTO_INCREMENT,
  `pid` int NOT NULL DEFAULT 0 COMMENT '父级ID',
  `title` varchar(32) NOT NULL DEFAULT '' COMMENT '分类名称',
  `status` tinyint NOT NULL DEFAULT 1 COMMENT '1显示0隐藏',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `is_del` tinyint NOT NULL DEFAULT 0 COMMENT '1删除0正常',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='文章分类表';

INSERT INTO `eb_article_category` (`id`, `pid`, `title`, `status`, `create_time`, `update_time`, `is_del`) VALUES
(1, 0, '公告', 1, '2026-01-01 00:00:00', '2026-06-27 12:00:00', 0),
(2, 0, '资讯', 1, '2026-01-01 00:00:00', '2026-06-27 12:00:00', 0),
(3, 0, '帮助', 1, '2026-01-01 00:00:00', '2026-06-27 12:00:00', 0);

-- ============================================================
-- 35. eb_category（分类）
-- ============================================================
DROP TABLE IF EXISTS `eb_category`;
CREATE TABLE `eb_category` (
  `id` int NOT NULL AUTO_INCREMENT,
  `pid` int NOT NULL DEFAULT 0 COMMENT '父级ID',
  `name` varchar(32) NOT NULL DEFAULT '' COMMENT '分类名称',
  `path` varchar(255) NOT NULL DEFAULT '' COMMENT '路径',
  `sort` int NOT NULL DEFAULT 0 COMMENT '排序',
  `level` int NOT NULL DEFAULT 0 COMMENT '层级',
  `type` int NOT NULL DEFAULT 0 COMMENT '类型',
  `url` varchar(255) NOT NULL DEFAULT '' COMMENT '链接',
  `status` tinyint NOT NULL DEFAULT 1 COMMENT '1显示0隐藏',
  `extras` varchar(255) NOT NULL DEFAULT '' COMMENT '扩展',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `is_del` tinyint NOT NULL DEFAULT 0 COMMENT '1删除0正常',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='分类表';

INSERT INTO `eb_category` (`id`, `pid`, `name`, `path`, `sort`, `level`, `type`, `url`, `status`, `extras`, `create_time`, `update_time`, `is_del`) VALUES
(1,  0, '厨房电器', '/1/',  1, 1, 1, '', 1, '', '2026-01-01 00:00:00', '2026-06-27 12:00:00', 0),
(2,  0, '母婴专区', '/2/',  2, 1, 1, '', 1, '', '2026-01-01 00:00:00', '2026-06-27 12:00:00', 0),
(3,  0, '户外出行', '/3/',  3, 1, 1, '', 1, '', '2026-01-01 00:00:00', '2026-06-27 12:00:00', 0),
(4,  0, '美妆个护', '/4/',  4, 1, 1, '', 1, '', '2026-01-01 00:00:00', '2026-06-27 12:00:00', 0),
(5,  0, '数码家电', '/5/',  5, 1, 1, '', 1, '', '2026-01-01 00:00:00', '2026-06-27 12:00:00', 0),
(6,  0, '日用文创', '/6/',  6, 1, 1, '', 1, '', '2026-01-01 00:00:00', '2026-06-27 12:00:00', 0),
(7,  1, '空气炸锅', '/1/7/',  1, 2, 1, '', 1, '', '2026-01-01 00:00:00', '2026-06-27 12:00:00', 0),
(8,  1, '锅具',     '/1/8/',  2, 2, 1, '', 1, '', '2026-01-01 00:00:00', '2026-06-27 12:00:00', 0),
(9,  2, '奶粉',     '/2/9/',  1, 2, 1, '', 1, '', '2026-01-01 00:00:00', '2026-06-27 12:00:00', 0),
(10, 2, '玩具',     '/2/10/', 2, 2, 1, '', 1, '', '2026-01-01 00:00:00', '2026-06-27 12:00:00', 0),
(11, 3, '露营装备', '/3/11/', 1, 2, 1, '', 1, '', '2026-01-01 00:00:00', '2026-06-27 12:00:00', 0),
(12, 4, '美容仪',   '/4/12/', 1, 2, 1, '', 1, '', '2026-01-01 00:00:00', '2026-06-27 12:00:00', 0),
(13, 5, '耳机',     '/5/13/', 1, 2, 1, '', 1, '', '2026-01-01 00:00:00', '2026-06-27 12:00:00', 0),
(14, 6, '日用杂货', '/6/14/', 1, 2, 1, '', 1, '', '2026-01-01 00:00:00', '2026-06-27 12:00:00', 0);

-- ============================================================
-- 36. eb_express（快递）
-- ============================================================
DROP TABLE IF EXISTS `eb_express`;
CREATE TABLE `eb_express` (
  `id` int NOT NULL AUTO_INCREMENT,
  `code` varchar(16) NOT NULL DEFAULT '' COMMENT '快递编码',
  `name` varchar(32) NOT NULL DEFAULT '' COMMENT '快递名称',
  `partner_id` int NOT NULL DEFAULT 0 COMMENT '合作ID',
  `partner_key` varchar(64) NOT NULL DEFAULT '' COMMENT '合作Key',
  `type` int NOT NULL DEFAULT 0 COMMENT '类型',
  `status` tinyint NOT NULL DEFAULT 1 COMMENT '1正常0禁用',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `is_del` tinyint NOT NULL DEFAULT 0 COMMENT '1删除0正常',
  `sort` int NOT NULL DEFAULT 0 COMMENT '排序',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='快递公司表';

INSERT INTO `eb_express` (`id`, `code`, `name`, `partner_id`, `partner_key`, `type`, `status`, `create_time`, `update_time`, `is_del`, `sort`) VALUES
(1, 'SF',  '顺丰速运', 0, '', 1, 1, '2026-01-01 00:00:00', '2026-06-27 12:00:00', 0, 1),
(2, 'STO', '申通快递', 0, '', 1, 1, '2026-01-01 00:00:00', '2026-06-27 12:00:00', 0, 2),
(3, 'YTO', '圆通速递', 0, '', 1, 1, '2026-01-01 00:00:00', '2026-06-27 12:00:00', 0, 3),
(4, 'ZTO', '中通快递', 0, '', 1, 1, '2026-01-01 00:00:00', '2026-06-27 12:00:00', 0, 4),
(5, 'YD',  '韵达快递', 0, '', 1, 1, '2026-01-01 00:00:00', '2026-06-27 12:00:00', 0, 5);

-- ============================================================
-- 37. eb_shipping_templates（运费模板）
-- ============================================================
DROP TABLE IF EXISTS `eb_shipping_templates`;
CREATE TABLE `eb_shipping_templates` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(64) NOT NULL DEFAULT '' COMMENT '模板名称',
  `type` int NOT NULL DEFAULT 0 COMMENT '计费类型',
  `app_id` int NOT NULL DEFAULT 0 COMMENT '应用ID',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `is_del` tinyint NOT NULL DEFAULT 0 COMMENT '1删除0正常',
  `sort` int NOT NULL DEFAULT 0 COMMENT '排序',
  `region_info` text COMMENT '区域信息',
  `free_info` text COMMENT '免运费信息',
  `appoint` tinyint NOT NULL DEFAULT 0 COMMENT '指定包邮',
  `appoint_time` int NOT NULL DEFAULT 0 COMMENT '指定时间',
  `data_val` varchar(255) NOT NULL DEFAULT '' COMMENT '数据值',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='运费模板表';

INSERT INTO `eb_shipping_templates` (`id`, `name`, `type`, `app_id`, `create_time`, `update_time`, `is_del`, `sort`, `region_info`, `free_info`, `appoint`, `appoint_time`, `data_val`) VALUES
(1, '全国包邮', 1, 0, '2026-01-01 00:00:00', '2026-06-27 12:00:00', 0, 1, '', '', 0, 0, '');

-- ============================================================
-- 38. eb_shipping_templates_region（运费区域）
-- ============================================================
DROP TABLE IF EXISTS `eb_shipping_templates_region`;
CREATE TABLE `eb_shipping_templates_region` (
  `id` int NOT NULL AUTO_INCREMENT,
  `province_id` int NOT NULL DEFAULT 0 COMMENT '省ID',
  `temp_id` int NOT NULL DEFAULT 0 COMMENT '模板ID',
  `city_id` int NOT NULL DEFAULT 0 COMMENT '市ID',
  `first` int NOT NULL DEFAULT 0 COMMENT '首件',
  `first_price` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT '首费',
  `continue_number` int NOT NULL DEFAULT 0 COMMENT '续件',
  `continue_price` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT '续费',
  `type` int NOT NULL DEFAULT 0 COMMENT '类型',
  `uniqid` varchar(32) NOT NULL DEFAULT '' COMMENT '唯一标识',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='运费区域表';

-- ============================================================
-- 39. eb_shipping_templates_free（免运费区域）
-- ============================================================
DROP TABLE IF EXISTS `eb_shipping_templates_free`;
CREATE TABLE `eb_shipping_templates_free` (
  `id` int NOT NULL AUTO_INCREMENT,
  `province_id` int NOT NULL DEFAULT 0 COMMENT '省ID',
  `temp_id` int NOT NULL DEFAULT 0 COMMENT '模板ID',
  `city_id` int NOT NULL DEFAULT 0 COMMENT '市ID',
  `number` int NOT NULL DEFAULT 0 COMMENT '件数',
  `price` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT '金额',
  `type` int NOT NULL DEFAULT 0 COMMENT '类型',
  `uniqid` varchar(32) NOT NULL DEFAULT '' COMMENT '唯一标识',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='免运费区域表';

-- ============================================================
-- 40. eb_system_group（组合数据）
-- ============================================================
DROP TABLE IF EXISTS `eb_system_group`;
CREATE TABLE `eb_system_group` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(64) NOT NULL DEFAULT '' COMMENT '数据组名称',
  `info` text COMMENT '数据组说明',
  `config_name` varchar(64) NOT NULL DEFAULT '' COMMENT '配置名',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='组合数据表';

INSERT INTO `eb_system_group` (`id`, `name`, `info`, `config_name`, `create_time`, `update_time`) VALUES
(1, '首页导航栏', '首页导航栏配置', 'home_nav_bar',      '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(2, '首页轮播图', '首页轮播图配置', 'home_roll_banner',  '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(3, '首页公告',   '首页公告配置',   'home_notice',       '2026-01-01 00:00:00', '2026-06-27 12:00:00');

-- ============================================================
-- 41. eb_system_group_data（组合数据详情）
-- ============================================================
DROP TABLE IF EXISTS `eb_system_group_data`;
CREATE TABLE `eb_system_group_data` (
  `id` int NOT NULL AUTO_INCREMENT,
  `group_id` int NOT NULL DEFAULT 0 COMMENT '数据组ID',
  `name` varchar(64) NOT NULL DEFAULT '' COMMENT '名称',
  `info` text COMMENT '内容',
  `status` tinyint NOT NULL DEFAULT 1 COMMENT '1显示0隐藏',
  `sort` int NOT NULL DEFAULT 0 COMMENT '排序',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='组合数据详情表';

INSERT INTO `eb_system_group_data` (`id`, `group_id`, `name`, `info`, `status`, `sort`, `create_time`, `update_time`) VALUES
(1, 1, '商品分类', '{"icon":"","url":"/category"}',            1, 1, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(2, 1, '优惠券',   '{"icon":"","url":"/coupon"}',              1, 2, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(3, 2, '夏日特惠', '{"image":"","url":"/activity/summer"}',    1, 1, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(4, 2, '新品上市', '{"image":"","url":"/product/new"}',        1, 2, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(5, 3, '系统升级公告', '系统将于6月28日凌晨2:00-4:00进行系统升级维护，届时部分功能可能无法使用，请提前做好准备。', 1, 1, '2026-06-25 00:00:00', '2026-06-27 12:00:00');

-- ============================================================
-- 42. eb_system_user_level（系统用户等级）
-- ============================================================
DROP TABLE IF EXISTS `eb_system_user_level`;
CREATE TABLE `eb_system_user_level` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(32) NOT NULL DEFAULT '' COMMENT '等级名称',
  `integral` int NOT NULL DEFAULT 0 COMMENT '所需积分',
  `image` varchar(255) NOT NULL DEFAULT '' COMMENT '等级图片',
  `icon` varchar(255) NOT NULL DEFAULT '' COMMENT '等级图标',
  `background` varchar(255) NOT NULL DEFAULT '' COMMENT '背景图',
  `discount` int NOT NULL DEFAULT 0 COMMENT '折扣',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `is_del` tinyint NOT NULL DEFAULT 0 COMMENT '1删除0正常',
  `grade` int NOT NULL DEFAULT 0 COMMENT '等级',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='系统用户等级表';

INSERT INTO `eb_system_user_level` (`id`, `name`, `integral`, `image`, `icon`, `background`, `discount`, `create_time`, `update_time`, `is_del`, `grade`) VALUES
(1, '铜牌会员', 0,    '', '', '', 98, '2026-01-01 00:00:00', '2026-06-27 12:00:00', 0, 1),
(2, '银牌会员', 500,  '', '', '', 95, '2026-01-01 00:00:00', '2026-06-27 12:00:00', 0, 2),
(3, '金牌会员', 2000, '', '', '', 90, '2026-01-01 00:00:00', '2026-06-27 12:00:00', 0, 3);

-- ============================================================
-- 43. eb_system_notification（通知）
-- ============================================================
DROP TABLE IF EXISTS `eb_system_notification`;
CREATE TABLE `eb_system_notification` (
  `id` int NOT NULL AUTO_INCREMENT,
  `mark` varchar(64) NOT NULL DEFAULT '' COMMENT '标识',
  `name` varchar(64) NOT NULL DEFAULT '' COMMENT '通知名称',
  `title` varchar(64) NOT NULL DEFAULT '' COMMENT '通知标题',
  `template` varchar(255) NOT NULL DEFAULT '' COMMENT '模板',
  `type` int NOT NULL DEFAULT 0 COMMENT '类型',
  `status` tinyint NOT NULL DEFAULT 1 COMMENT '1开启0关闭',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='通知表';

INSERT INTO `eb_system_notification` (`id`, `mark`, `name`, `title`, `template`, `type`, `status`, `create_time`, `update_time`) VALUES
(1, 'order_pay_success', '订单支付成功', '您的订单已支付成功', 'order_pay_success_template', 1, 1, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(2, 'order_send',        '订单发货通知', '您的订单已发货',     'order_send_template',        1, 1, '2026-01-01 00:00:00', '2026-06-27 12:00:00'),
(3, 'order_receive',     '订单收货通知', '您的订单已确认收货', 'order_receive_template',     1, 1, '2026-01-01 00:00:00', '2026-06-27 12:00:00');

-- ============================================================
-- 44. eb_system_attachment（附件）
-- ============================================================
DROP TABLE IF EXISTS `eb_system_attachment`;
CREATE TABLE `eb_system_attachment` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(128) NOT NULL DEFAULT '' COMMENT '文件名',
  `url` varchar(255) NOT NULL DEFAULT '' COMMENT '文件路径',
  `pid` int NOT NULL DEFAULT 0 COMMENT '分类ID',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='附件表';

INSERT INTO `eb_system_attachment` (`id`, `name`, `url`, `pid`, `create_time`) VALUES
(1, 'logo.png',     '/attachment/logo.png',     0, '2026-01-01 00:00:00'),
(2, 'banner1.jpg',  '/attachment/banner1.jpg',  0, '2026-01-01 00:00:00'),
(3, 'product1.jpg', '/attachment/product1.jpg', 1, '2026-01-01 00:00:00');

-- ============================================================
-- 45. eb_system_city（城市）
-- ============================================================
DROP TABLE IF EXISTS `eb_system_city`;
CREATE TABLE `eb_system_city` (
  `id` int NOT NULL AUTO_INCREMENT,
  `city_id` int NOT NULL DEFAULT 0 COMMENT '城市ID',
  `level` int NOT NULL DEFAULT 0 COMMENT '层级',
  `parent_id` int NOT NULL DEFAULT 0 COMMENT '父级ID',
  `area_code` varchar(16) NOT NULL DEFAULT '' COMMENT '区域编码',
  `name` varchar(32) NOT NULL DEFAULT '' COMMENT '名称',
  `merger_name` varchar(128) NOT NULL DEFAULT '' COMMENT '合并名称',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='城市表';

-- ============================================================
-- 46. eb_system_form_temp（表单模板）
-- ============================================================
DROP TABLE IF EXISTS `eb_system_form_temp`;
CREATE TABLE `eb_system_form_temp` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(64) NOT NULL DEFAULT '' COMMENT '模板名称',
  `info` text COMMENT '模板说明',
  `content` text COMMENT '模板内容',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='表单模板表';

-- ============================================================
-- 47. eb_system_store（门店）
-- ============================================================
DROP TABLE IF EXISTS `eb_system_store`;
CREATE TABLE `eb_system_store` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(64) NOT NULL DEFAULT '' COMMENT '门店名称',
  `phone` varchar(16) NOT NULL DEFAULT '' COMMENT '联系电话',
  `address` varchar(255) NOT NULL DEFAULT '' COMMENT '省市区',
  `detailed_address` varchar(255) NOT NULL DEFAULT '' COMMENT '详细地址',
  `image` varchar(255) NOT NULL DEFAULT '' COMMENT '门店图片',
  `latitude` varchar(32) NOT NULL DEFAULT '' COMMENT '纬度',
  `longitude` varchar(32) NOT NULL DEFAULT '' COMMENT '经度',
  `valid_time` varchar(64) NOT NULL DEFAULT '' COMMENT '营业时间',
  `business_time` varchar(64) NOT NULL DEFAULT '' COMMENT '营业时段',
  `status` tinyint NOT NULL DEFAULT 1 COMMENT '1正常0禁用',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `is_del` tinyint NOT NULL DEFAULT 0 COMMENT '1删除0正常',
  `is_show` tinyint NOT NULL DEFAULT 1 COMMENT '1显示0隐藏',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='门店表';

INSERT INTO `eb_system_store` (`id`, `name`, `phone`, `address`, `detailed_address`, `image`, `latitude`, `longitude`, `valid_time`, `business_time`, `status`, `create_time`, `update_time`, `is_del`, `is_show`) VALUES
(1, '北京旗舰店', '010-88888888', '北京市朝阳区', '望京SOHO 1号楼', '/attachment/store/beijing.jpg', '39.99681', '116.48131', '09:00-21:00', '周一至周日', 1, '2026-01-01 00:00:00', '2026-06-27 12:00:00', 0, 1);

-- ============================================================
-- 48. eb_system_store_staff（门店员工）
-- ============================================================
DROP TABLE IF EXISTS `eb_system_store_staff`;
CREATE TABLE `eb_system_store_staff` (
  `id` int NOT NULL AUTO_INCREMENT,
  `uid` int NOT NULL DEFAULT 0 COMMENT '用户ID',
  `store_id` int NOT NULL DEFAULT 0 COMMENT '门店ID',
  `staff_name` varchar(32) NOT NULL DEFAULT '' COMMENT '员工姓名',
  `phone` varchar(16) NOT NULL DEFAULT '' COMMENT '联系电话',
  `status` tinyint NOT NULL DEFAULT 1 COMMENT '1正常0禁用',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `is_del` tinyint NOT NULL DEFAULT 0 COMMENT '1删除0正常',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='门店员工表';

-- ============================================================
-- 49. eb_page_diy（DIY页面）
-- ============================================================
DROP TABLE IF EXISTS `eb_page_diy`;
CREATE TABLE `eb_page_diy` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(64) NOT NULL DEFAULT '' COMMENT '页面名称',
  `value` text COMMENT '页面数据',
  `type` int NOT NULL DEFAULT 0 COMMENT '类型',
  `status` tinyint NOT NULL DEFAULT 1 COMMENT '1启用0禁用',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `is_del` tinyint NOT NULL DEFAULT 0 COMMENT '1删除0正常',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='DIY页面表';

INSERT INTO `eb_page_diy` (`id`, `name`, `value`, `type`, `status`, `create_time`, `update_time`, `is_del`) VALUES
(1, '首页DIY', '{}', 1, 1, '2026-01-01 00:00:00', '2026-06-27 12:00:00', 0);

-- ============================================================
-- 50. eb_page_layout（页面布局）
-- ============================================================
DROP TABLE IF EXISTS `eb_page_layout`;
CREATE TABLE `eb_page_layout` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(64) NOT NULL DEFAULT '' COMMENT '布局名称',
  `value` text COMMENT '布局数据',
  `status` tinyint NOT NULL DEFAULT 1 COMMENT '1启用0禁用',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `is_del` tinyint NOT NULL DEFAULT 0 COMMENT '1删除0正常',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='页面布局表';

-- ============================================================
-- 51. eb_funds_monitor（资金监控）
-- ============================================================
DROP TABLE IF EXISTS `eb_funds_monitor`;
CREATE TABLE `eb_funds_monitor` (
  `id` int NOT NULL AUTO_INCREMENT,
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `type` int NOT NULL DEFAULT 0 COMMENT '类型',
  `price` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT '金额',
  `income` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT '收入',
  `pay` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT '支出',
  `status` int NOT NULL DEFAULT 0 COMMENT '状态',
  `mark` varchar(255) NOT NULL DEFAULT '' COMMENT '备注',
  `is_del` tinyint NOT NULL DEFAULT 0 COMMENT '1删除0正常',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='资金监控表';

INSERT INTO `eb_funds_monitor` (`id`, `create_time`, `update_time`, `type`, `price`, `income`, `pay`, `status`, `mark`, `is_del`) VALUES
(1, '2026-06-01 10:05:00', '2026-06-27 12:00:00', 1, 299.00, 299.00, 0.00, 1, '订单收入', 0);

-- ============================================================
-- 52. eb_retail_shop（分销）
-- ============================================================
DROP TABLE IF EXISTS `eb_retail_shop`;
CREATE TABLE `eb_retail_shop` (
  `id` int NOT NULL AUTO_INCREMENT,
  `uid` int NOT NULL DEFAULT 0 COMMENT '用户ID',
  `spread_uid` int NOT NULL DEFAULT 0 COMMENT '推广人ID',
  `spread_count` int NOT NULL DEFAULT 0 COMMENT '推广人数',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `is_del` tinyint NOT NULL DEFAULT 0 COMMENT '1删除0正常',
  `status` tinyint NOT NULL DEFAULT 1 COMMENT '1正常0禁用',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='分销表';

INSERT INTO `eb_retail_shop` (`id`, `uid`, `spread_uid`, `spread_count`, `create_time`, `update_time`, `is_del`, `status`) VALUES
(1, 1, 0, 2, '2026-01-01 00:00:00', '2026-06-27 12:00:00', 0, 1),
(2, 3, 1, 0, '2026-03-01 00:00:00', '2026-06-27 12:00:00', 0, 1);

-- ============================================================
-- 53. eb_copyright（版权）
-- ============================================================
DROP TABLE IF EXISTS `eb_copyright`;
CREATE TABLE `eb_copyright` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(64) NOT NULL DEFAULT '' COMMENT '版权名称',
  `value` varchar(255) NOT NULL DEFAULT '' COMMENT '版权值',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `is_del` tinyint NOT NULL DEFAULT 0 COMMENT '1删除0正常',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='版权表';

-- ============================================================
-- 54. eb_activity_style（活动样式）
-- ============================================================
DROP TABLE IF EXISTS `eb_activity_style`;
CREATE TABLE `eb_activity_style` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(64) NOT NULL DEFAULT '' COMMENT '样式名称',
  `status` tinyint NOT NULL DEFAULT 1 COMMENT '1启用0禁用',
  `pic_url` varchar(255) NOT NULL DEFAULT '' COMMENT '图片地址',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `is_del` tinyint NOT NULL DEFAULT 0 COMMENT '1删除0正常',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='活动样式表';

-- ============================================================
-- 55. eb_schedule_job（定时任务）
-- ============================================================
DROP TABLE IF EXISTS `eb_schedule_job`;
CREATE TABLE `eb_schedule_job` (
  `id` int NOT NULL AUTO_INCREMENT,
  `bean_name` varchar(64) NOT NULL DEFAULT '' COMMENT 'Bean名称',
  `method_name` varchar(64) NOT NULL DEFAULT '' COMMENT '方法名',
  `params` varchar(255) NOT NULL DEFAULT '' COMMENT '参数',
  `cron_expression` varchar(32) NOT NULL DEFAULT '' COMMENT 'Cron表达式',
  `status` tinyint NOT NULL DEFAULT 1 COMMENT '1启用0禁用',
  `remark` varchar(255) NOT NULL DEFAULT '' COMMENT '备注',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `is_del` tinyint NOT NULL DEFAULT 0 COMMENT '1删除0正常',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='定时任务表';

INSERT INTO `eb_schedule_job` (`id`, `bean_name`, `method_name`, `params`, `cron_expression`, `status`, `remark`, `create_time`, `update_time`, `is_del`) VALUES
(1, 'orderCancelJob', 'cancelOverdueOrder', '', '0 0/5 * * * ?', 1, '取消超时未支付订单', '2026-01-01 00:00:00', '2026-06-27 12:00:00', 0);

SET FOREIGN_KEY_CHECKS = 1;