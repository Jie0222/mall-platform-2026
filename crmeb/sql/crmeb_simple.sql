/*
 * CRMEB 数据库脚本 crmeb_simple
 * 根据实体类自动生成，共 55 张表
 * 数据库名：crmeb_simple，字符集：utf8mb4
 */

DROP DATABASE IF EXISTS `crmeb_simple`;
CREATE DATABASE `crmeb_simple` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `crmeb_simple`;

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- 1、活动样式表 eb_activity_style
-- ----------------------------
DROP TABLE IF EXISTS `eb_activity_style`;
CREATE TABLE `eb_activity_style` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `name` VARCHAR(255) COMMENT '样式名称',
  `status` TINYINT(1) COMMENT '状态',
  `pic_url` VARCHAR(255) COMMENT '图片地址',
  `create_time` DATETIME COMMENT '创建时间',
  `update_time` DATETIME COMMENT '更新时间',
  `is_del` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='活动样式表';

-- ----------------------------
-- 2、文章管理表 eb_article
-- ----------------------------
DROP TABLE IF EXISTS `eb_article`;
CREATE TABLE `eb_article` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `cid` INT COMMENT '分类ID',
  `title` VARCHAR(255) COMMENT '文章标题',
  `author` VARCHAR(255) COMMENT '作者',
  `image_url_input` VARCHAR(255) COMMENT '封面图',
  `content` TEXT COMMENT '文章内容',
  `synopsis` VARCHAR(255) COMMENT '文章简介',
  `share_title` VARCHAR(255) COMMENT '分享标题',
  `share_synopsis` VARCHAR(255) COMMENT '分享简介',
  `visit` INT COMMENT '浏览次数',
  `sort` INT COMMENT '排序',
  `url` VARCHAR(255) COMMENT '原文链接',
  `status` TINYINT(1) COMMENT '状态',
  `create_time` DATETIME COMMENT '创建时间',
  `update_time` DATETIME COMMENT '更新时间',
  `is_del` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '是否删除',
  `hide` TINYINT(1) COMMENT '是否隐藏',
  `admin_id` INT COMMENT '管理员ID',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='文章管理表';

-- ----------------------------
-- 3、文章分类表 eb_article_category
-- ----------------------------
DROP TABLE IF EXISTS `eb_article_category`;
CREATE TABLE `eb_article_category` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `pid` INT COMMENT '父级ID',
  `title` VARCHAR(255) COMMENT '分类标题',
  `status` TINYINT(1) COMMENT '状态',
  `create_time` DATETIME COMMENT '创建时间',
  `update_time` DATETIME COMMENT '更新时间',
  `is_del` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='文章分类表';

-- ----------------------------
-- 4、砍价表 eb_store_bargain
-- ----------------------------
DROP TABLE IF EXISTS `eb_store_bargain`;
CREATE TABLE `eb_store_bargain` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `product_id` INT COMMENT '商品ID',
  `title` VARCHAR(255) COMMENT '砍价活动名称',
  `image` VARCHAR(255) COMMENT '主图',
  `images` VARCHAR(255) COMMENT '轮播图',
  `info` TEXT COMMENT '砍价商品简介',
  `price` DECIMAL(10,2) COMMENT '砍价金额',
  `min_price` DECIMAL(10,2) COMMENT '最低价',
  `bargain_num` INT COMMENT '砍价次数',
  `people_num` INT COMMENT '参与人数',
  `unit_name` VARCHAR(255) COMMENT '单位名',
  `stock` INT COMMENT '库存',
  `sales` INT COMMENT '销量',
  `sort` INT COMMENT '排序',
  `start_time` DATETIME COMMENT '开始时间',
  `stop_time` DATETIME COMMENT '结束时间',
  `create_time` DATETIME COMMENT '创建时间',
  `update_time` DATETIME COMMENT '更新时间',
  `status` TINYINT(1) COMMENT '状态',
  `is_del` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '是否删除',
  `is_show` TINYINT(1) COMMENT '是否显示',
  `num` INT COMMENT '砍价人数',
  `once_num` INT COMMENT '单次砍价人数',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='砍价表';

-- ----------------------------
-- 5、用户参与砍价表 eb_store_bargain_user
-- ----------------------------
DROP TABLE IF EXISTS `eb_store_bargain_user`;
CREATE TABLE `eb_store_bargain_user` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `bargain_id` INT COMMENT '砍价ID',
  `uid` INT COMMENT '用户ID',
  `order_id` VARCHAR(255) COMMENT '订单ID',
  `price` DECIMAL(10,2) COMMENT '砍价金额',
  `min_price` DECIMAL(10,2) COMMENT '最低价',
  `bargained_price` DECIMAL(10,2) COMMENT '已砍金额',
  `status` INT COMMENT '状态',
  `is_del` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '是否删除',
  `create_time` DATETIME COMMENT '创建时间',
  `update_time` DATETIME COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户参与砍价表';

-- ----------------------------
-- 6、购物车表 eb_store_cart
-- ----------------------------
DROP TABLE IF EXISTS `eb_store_cart`;
CREATE TABLE `eb_store_cart` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `uid` INT COMMENT '用户ID',
  `type` VARCHAR(255) COMMENT '类型',
  `product_id` INT COMMENT '商品ID',
  `sku_id` INT COMMENT '属性ID',
  `cart_num` INT COMMENT '购物车数量',
  `cart_price` DECIMAL(10,2) COMMENT '购物车价格',
  `combination_id` INT COMMENT '拼团ID',
  `seckill_id` INT COMMENT '秒杀ID',
  `bargain_id` INT COMMENT '砍价ID',
  `user_info` TEXT COMMENT '用户信息',
  `is_pay` TINYINT(1) COMMENT '是否支付',
  `is_del` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '是否删除',
  `is_new` TINYINT(1) COMMENT '是否新购',
  `create_time` DATETIME COMMENT '创建时间',
  `update_time` DATETIME COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='购物车表';

-- ----------------------------
-- 7、分类表 eb_category
-- ----------------------------
DROP TABLE IF EXISTS `eb_category`;
CREATE TABLE `eb_category` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `pid` INT COMMENT '父级ID',
  `name` VARCHAR(255) COMMENT '分类名称',
  `path` VARCHAR(255) COMMENT '路径',
  `sort` INT COMMENT '排序',
  `level` INT COMMENT '等级',
  `type` INT COMMENT '类型',
  `url` VARCHAR(255) COMMENT '链接',
  `status` TINYINT(1) COMMENT '状态',
  `extras` VARCHAR(255) COMMENT '扩展信息',
  `create_time` DATETIME COMMENT '创建时间',
  `update_time` DATETIME COMMENT '更新时间',
  `is_del` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='分类表';

-- ----------------------------
-- 8、拼团商品表 eb_store_combination
-- ----------------------------
DROP TABLE IF EXISTS `eb_store_combination`;
CREATE TABLE `eb_store_combination` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `product_id` INT COMMENT '商品ID',
  `mer_id` INT COMMENT '商户ID',
  `image` VARCHAR(255) COMMENT '主图',
  `images` VARCHAR(255) COMMENT '轮播图',
  `title` VARCHAR(255) COMMENT '拼团名称',
  `attr` VARCHAR(255) COMMENT '属性',
  `people` INT COMMENT '拼团人数',
  `paying` INT COMMENT '支付人数',
  `info` TEXT COMMENT '拼团商品简介',
  `price` DECIMAL(10,2) COMMENT '价格',
  `product_price` DECIMAL(10,2) COMMENT '商品价格',
  `postage` DECIMAL(10,2) COMMENT '邮费',
  `sales` INT COMMENT '销量',
  `stock` INT COMMENT '库存',
  `start_time` DATETIME COMMENT '开始时间',
  `stop_time` DATETIME COMMENT '结束时间',
  `create_time` DATETIME COMMENT '创建时间',
  `update_time` DATETIME COMMENT '更新时间',
  `is_show` TINYINT(1) COMMENT '是否显示',
  `is_del` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '是否删除',
  `unit_name` VARCHAR(255) COMMENT '单位名',
  `sort` INT COMMENT '排序',
  `num` INT COMMENT '购买数量限制',
  `once_num` INT COMMENT '单次购买数量',
  `virtual_sales` INT COMMENT '虚拟销量',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='拼团商品表';

-- ----------------------------
-- 9、拼团团长表 eb_store_pink
-- ----------------------------
DROP TABLE IF EXISTS `eb_store_pink`;
CREATE TABLE `eb_store_pink` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `uid` INT COMMENT '用户ID',
  `order_id` VARCHAR(255) COMMENT '订单ID',
  `order_id_key` VARCHAR(255) COMMENT '订单key',
  `product_id` INT COMMENT '商品ID',
  `combination_id` INT COMMENT '拼团ID',
  `total_people` INT COMMENT '总人数',
  `people` INT COMMENT '已拼人数',
  `status` INT COMMENT '状态',
  `create_time` DATETIME COMMENT '创建时间',
  `update_time` DATETIME COMMENT '更新时间',
  `is_del` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '是否删除',
  `k_id` INT COMMENT '团长ID',
  `stop_time` DATETIME COMMENT '结束时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='拼团团长表';

-- ----------------------------
-- 10、版权信息表 eb_copyright
-- ----------------------------
DROP TABLE IF EXISTS `eb_copyright`;
CREATE TABLE `eb_copyright` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `name` VARCHAR(255) COMMENT '版权名称',
  `value` TEXT COMMENT '版权内容',
  `create_time` DATETIME COMMENT '创建时间',
  `update_time` DATETIME COMMENT '更新时间',
  `is_del` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='版权信息表';

-- ----------------------------
-- 11、优惠券表 eb_store_coupon
-- ----------------------------
DROP TABLE IF EXISTS `eb_store_coupon`;
CREATE TABLE `eb_store_coupon` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `title` VARCHAR(255) COMMENT '优惠券名称',
  `coupon_price` DECIMAL(10,2) COMMENT '优惠券面值',
  `use_min_price` DECIMAL(10,2) COMMENT '最低消费',
  `coupon_type` INT COMMENT '优惠券类型',
  `type` INT COMMENT '类型',
  `product_id` VARCHAR(255) COMMENT '商品ID',
  `category` VARCHAR(255) COMMENT '分类',
  `start_time` DATETIME COMMENT '开始时间',
  `end_time` DATETIME COMMENT '结束时间',
  `create_time` DATETIME COMMENT '创建时间',
  `update_time` DATETIME COMMENT '更新时间',
  `status` TINYINT(1) COMMENT '状态',
  `sort` INT COMMENT '排序',
  `is_del` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '是否删除',
  `receive_type` INT COMMENT '领取类型',
  `receive_num` INT COMMENT '领取数量',
  `is_permanent` TINYINT(1) COMMENT '是否永久',
  `is_full` INT COMMENT '是否满减',
  `discount` INT COMMENT '折扣',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='优惠券表';

-- ----------------------------
-- 12、优惠券记录表 eb_store_coupon_user
-- ----------------------------
DROP TABLE IF EXISTS `eb_store_coupon_user`;
CREATE TABLE `eb_store_coupon_user` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `coupon_id` INT COMMENT '优惠券ID',
  `uid` INT COMMENT '用户ID',
  `name` VARCHAR(255) COMMENT '优惠券名称',
  `money` DECIMAL(10,2) COMMENT '优惠券面值',
  `min_price` DECIMAL(10,2) COMMENT '最低消费',
  `start_time` DATETIME COMMENT '开始时间',
  `end_time` DATETIME COMMENT '结束时间',
  `status` INT COMMENT '状态',
  `use_time` DATETIME COMMENT '使用时间',
  `create_time` DATETIME COMMENT '创建时间',
  `update_time` DATETIME COMMENT '更新时间',
  `is_del` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '是否删除',
  `coupon_type` INT COMMENT '优惠券类型',
  `source` INT COMMENT '来源',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='优惠券记录表';

-- ----------------------------
-- 13、快递公司表 eb_express
-- ----------------------------
DROP TABLE IF EXISTS `eb_express`;
CREATE TABLE `eb_express` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `code` VARCHAR(255) COMMENT '快递公司编码',
  `name` VARCHAR(255) COMMENT '快递公司名称',
  `partner_id` INT COMMENT '合作ID',
  `partner_key` VARCHAR(255) COMMENT '合作密钥',
  `type` INT COMMENT '类型',
  `status` TINYINT(1) COMMENT '状态',
  `create_time` DATETIME COMMENT '创建时间',
  `update_time` DATETIME COMMENT '更新时间',
  `is_del` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '是否删除',
  `sort` INT COMMENT '排序',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='快递公司表';

-- ----------------------------
-- 14、运费模板表 eb_shipping_templates
-- ----------------------------
DROP TABLE IF EXISTS `eb_shipping_templates`;
CREATE TABLE `eb_shipping_templates` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `name` VARCHAR(255) COMMENT '模板名称',
  `type` INT COMMENT '计费方式',
  `app_id` INT COMMENT '应用ID',
  `create_time` DATETIME COMMENT '创建时间',
  `update_time` DATETIME COMMENT '更新时间',
  `is_del` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '是否删除',
  `sort` INT COMMENT '排序',
  `region_info` TEXT COMMENT '区域信息',
  `free_info` TEXT COMMENT '免费信息',
  `appoint` TINYINT(1) COMMENT '是否指定',
  `appoint_time` INT COMMENT '指定时间',
  `data_val` VARCHAR(255) COMMENT '数据值',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='运费模板表';

-- ----------------------------
-- 15、运费模板免费区域表 eb_shipping_templates_free
-- ----------------------------
DROP TABLE IF EXISTS `eb_shipping_templates_free`;
CREATE TABLE `eb_shipping_templates_free` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `province_id` INT COMMENT '省份ID',
  `temp_id` INT COMMENT '模板ID',
  `city_id` INT COMMENT '城市ID',
  `number` INT COMMENT '数量',
  `price` DECIMAL(10,2) COMMENT '价格',
  `type` INT COMMENT '类型',
  `uniqid` VARCHAR(255) COMMENT '唯一标识',
  `create_time` DATETIME COMMENT '创建时间',
  `update_time` DATETIME COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='运费模板免费区域表';

-- ----------------------------
-- 16、运费模板区域表 eb_shipping_templates_region
-- ----------------------------
DROP TABLE IF EXISTS `eb_shipping_templates_region`;
CREATE TABLE `eb_shipping_templates_region` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `province_id` INT COMMENT '省份ID',
  `temp_id` INT COMMENT '模板ID',
  `city_id` INT COMMENT '城市ID',
  `first` INT COMMENT '首件',
  `first_price` DECIMAL(10,2) COMMENT '首件价格',
  `continue_number` INT COMMENT '续件',
  `continue_price` DECIMAL(10,2) COMMENT '续件价格',
  `type` INT COMMENT '类型',
  `uniqid` VARCHAR(255) COMMENT '唯一标识',
  `create_time` DATETIME COMMENT '创建时间',
  `update_time` DATETIME COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='运费模板区域表';

-- ----------------------------
-- 17、资金监控表 eb_funds_monitor
-- ----------------------------
DROP TABLE IF EXISTS `eb_funds_monitor`;
CREATE TABLE `eb_funds_monitor` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `create_time` DATETIME COMMENT '创建时间',
  `update_time` DATETIME COMMENT '更新时间',
  `type` INT COMMENT '类型',
  `price` DECIMAL(10,2) COMMENT '金额',
  `income` DECIMAL(10,2) COMMENT '收入',
  `pay` DECIMAL(10,2) COMMENT '支出',
  `status` INT COMMENT '状态',
  `mark` VARCHAR(255) COMMENT '备注',
  `is_del` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='资金监控表';

-- ----------------------------
-- 18、推广分销表 eb_retail_shop
-- ----------------------------
DROP TABLE IF EXISTS `eb_retail_shop`;
CREATE TABLE `eb_retail_shop` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `uid` INT COMMENT '用户ID',
  `spread_uid` INT COMMENT '推广人ID',
  `spread_count` INT COMMENT '推广数量',
  `create_time` DATETIME COMMENT '创建时间',
  `update_time` DATETIME COMMENT '更新时间',
  `is_del` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '是否删除',
  `status` TINYINT(1) COMMENT '状态',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='推广分销表';

-- ----------------------------
-- 19、订单表 eb_store_order
-- ----------------------------
DROP TABLE IF EXISTS `eb_store_order`;
CREATE TABLE `eb_store_order` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `order_id` VARCHAR(255) COMMENT '订单号',
  `uid` INT COMMENT '用户ID',
  `real_name` VARCHAR(255) COMMENT '收货人姓名',
  `user_phone` VARCHAR(255) COMMENT '收货人电话',
  `cart_id` VARCHAR(255) COMMENT '购物车ID',
  `total_num` INT COMMENT '商品总数',
  `total_price` DECIMAL(10,2) COMMENT '商品总价',
  `total_postage` DECIMAL(10,2) COMMENT '邮费总价',
  `pay_price` DECIMAL(10,2) COMMENT '支付金额',
  `pay_postage` DECIMAL(10,2) COMMENT '支付邮费',
  `deduction_price` DECIMAL(10,2) COMMENT '抵扣金额',
  `coupon_id` INT COMMENT '优惠券ID',
  `coupon_price` DECIMAL(10,2) COMMENT '优惠券抵扣金额',
  `paid` TINYINT(1) COMMENT '是否支付',
  `pay_time` DATETIME COMMENT '支付时间',
  `pay_type` VARCHAR(255) COMMENT '支付方式',
  `create_timestamp` DATETIME COMMENT '创建时间戳',
  `create_time` DATETIME COMMENT '创建时间',
  `status` INT COMMENT '订单状态',
  `refund_status` INT COMMENT '退款状态',
  `refund_reason` VARCHAR(255) COMMENT '退款原因',
  `refund_reason_wap` VARCHAR(255) COMMENT '退款原因wap',
  `refund_reason_wap_explain` VARCHAR(255) COMMENT '退款原因说明',
  `is_del` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '是否删除',
  `shipping_type` INT COMMENT '配送方式',
  `delivery_name` VARCHAR(255) COMMENT '快递公司',
  `delivery_code` VARCHAR(255) COMMENT '快递公司编码',
  `delivery_id` VARCHAR(255) COMMENT '快递单号',
  `fiss_time` DATETIME COMMENT '发货时间',
  `finshtime` DATETIME COMMENT '完成时间',
  `verify_code` VARCHAR(255) COMMENT '核销码',
  `store_id` INT COMMENT '门店ID',
  `remark` VARCHAR(255) COMMENT '订单备注',
  `mer_id` INT COMMENT '商户ID',
  `is_mer_check` INT COMMENT '商户审核',
  `combination_id` INT COMMENT '拼团ID',
  `pink_id` INT COMMENT '拼团团长ID',
  `cost` DECIMAL(10,2) COMMENT '成本价',
  `is_channel` INT COMMENT '渠道',
  `is_system_del` INT COMMENT '系统删除',
  `shipping_code` VARCHAR(255) COMMENT '快递编码',
  `delivery_type` VARCHAR(255) COMMENT '配送类型',
  `update_time` DATETIME COMMENT '更新时间',
  `clone` TINYINT(1) COMMENT '是否克隆',
  `pay_integral` INT COMMENT '支付积分',
  `refund_integral` INT COMMENT '退款积分',
  `refund_price` DECIMAL(10,2) COMMENT '退款金额',
  `refund_reason_time` DATETIME COMMENT '退款时间',
  `refund_reason_wap_img` VARCHAR(255) COMMENT '退款图片',
  `is_alipay` TINYINT(1) COMMENT '是否支付宝支付',
  `verify_status` TINYINT(1) COMMENT '核销状态',
  `verify_service_time` DATETIME COMMENT '核销服务时间',
  `verify_service` VARCHAR(255) COMMENT '核销服务',
  `back_integral` INT COMMENT '返还积分',
  `is_remind` TINYINT(1) COMMENT '是否提醒',
  `is_refund` TINYINT(1) COMMENT '是否退款',
  `paid_price` DECIMAL(10,2) COMMENT '已支付金额',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='订单表';

-- ----------------------------
-- 20、订单购物详情表 eb_store_order_info
-- ----------------------------
DROP TABLE IF EXISTS `eb_store_order_info`;
CREATE TABLE `eb_store_order_info` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `order_id` VARCHAR(255) COMMENT '订单ID',
  `oid` INT COMMENT '订单主键ID',
  `uid` INT COMMENT '用户ID',
  `product_id` INT COMMENT '商品ID',
  `sku_id` INT COMMENT '商品SKU ID',
  `sku` VARCHAR(255) COMMENT '商品属性描述',
  `cart_num` INT COMMENT '购物车数量',
  `true_price` DECIMAL(10,2) COMMENT '真实单价',
  `total_price` DECIMAL(10,2) COMMENT '总价',
  `image` VARCHAR(255) COMMENT '商品主图快照',
  `store_name` VARCHAR(255) COMMENT '商品名称快照',
  `price` DECIMAL(10,2) COMMENT '商品价格快照',
  `create_time` DATETIME COMMENT '创建时间',
  `update_time` DATETIME COMMENT '更新时间',
  `is_del` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '是否删除',
  PRIMARY KEY (`id`),
  KEY `idx_order_id` (`order_id`),
  KEY `idx_uid` (`uid`),
  KEY `idx_product_id` (`product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='订单购物详情表';

-- ----------------------------
-- 21、订单操作记录表 eb_store_order_status
-- ----------------------------
DROP TABLE IF EXISTS `eb_store_order_status`;
CREATE TABLE `eb_store_order_status` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `order_id` VARCHAR(255) COMMENT '订单ID',
  `change_type` VARCHAR(255) COMMENT '操作类型',
  `change_message` VARCHAR(255) COMMENT '操作信息',
  `change_time` DATETIME COMMENT '操作时间',
  `oid` INT COMMENT '订单主键',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='订单操作记录表';

-- ----------------------------
-- 22、页面DIY表 eb_page_diy
-- ----------------------------
DROP TABLE IF EXISTS `eb_page_diy`;
CREATE TABLE `eb_page_diy` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `name` VARCHAR(255) COMMENT '页面名称',
  `value` TEXT COMMENT '页面内容',
  `type` INT COMMENT '类型',
  `status` TINYINT(1) COMMENT '状态',
  `create_time` DATETIME COMMENT '创建时间',
  `update_time` DATETIME COMMENT '更新时间',
  `is_del` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='页面DIY表';

-- ----------------------------
-- 23、页面布局表 eb_page_layout
-- ----------------------------
DROP TABLE IF EXISTS `eb_page_layout`;
CREATE TABLE `eb_page_layout` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `name` VARCHAR(255) COMMENT '布局名称',
  `value` TEXT COMMENT '布局内容',
  `status` TINYINT(1) COMMENT '状态',
  `create_time` DATETIME COMMENT '创建时间',
  `update_time` DATETIME COMMENT '更新时间',
  `is_del` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='页面布局表';

-- ----------------------------
-- 24、商品表 eb_store_product
-- ----------------------------
DROP TABLE IF EXISTS `eb_store_product`;
CREATE TABLE `eb_store_product` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `mer_id` INT COMMENT '商户ID',
  `image` VARCHAR(255) COMMENT '主图',
  `slider_image` VARCHAR(255) COMMENT '轮播图',
  `store_name` VARCHAR(255) COMMENT '商品名称',
  `store_info` TEXT COMMENT '商品简介',
  `keyword` VARCHAR(255) COMMENT '关键词',
  `bar_code` VARCHAR(255) COMMENT '条码',
  `cate_id` VARCHAR(255) COMMENT '分类ID',
  `price` DECIMAL(10,2) COMMENT '价格',
  `vip_price` DECIMAL(10,2) COMMENT '会员价',
  `ot_price` DECIMAL(10,2) COMMENT '原价',
  `postage` DECIMAL(10,2) COMMENT '邮费',
  `unit_name` VARCHAR(255) COMMENT '单位名',
  `sort` INT COMMENT '排序',
  `sales` INT COMMENT '销量',
  `stock` INT COMMENT '库存',
  `is_show` TINYINT(1) COMMENT '是否显示',
  `is_hot` TINYINT(1) COMMENT '是否热卖',
  `is_benefit` TINYINT(1) COMMENT '是否优惠',
  `is_best` TINYINT(1) COMMENT '是否精品',
  `is_new` TINYINT(1) COMMENT '是否新品',
  `is_postage` TINYINT(1) COMMENT '是否包邮',
  `is_del` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '是否删除',
  `give_integral` DECIMAL(10,2) COMMENT '赠送积分',
  `cost` DECIMAL(10,2) COMMENT '成本价',
  `is_seckill` TINYINT(1) COMMENT '是否秒杀',
  `is_bargain` TINYINT(1) COMMENT '是否砍价',
  `is_good` TINYINT(1) COMMENT '是否优品',
  `is_sub` TINYINT(1) COMMENT '是否分销',
  `ficti` INT COMMENT '虚拟销量',
  `browse` INT COMMENT '浏览量',
  `code_path` VARCHAR(255) COMMENT '二维码路径',
  `video_link` VARCHAR(255) COMMENT '视频链接',
  `temp_id` INT COMMENT '运费模板ID',
  `spec_type` INT COMMENT '规格类型',
  `activity` VARCHAR(255) COMMENT '活动',
  `version` INT COMMENT '版本',
  `create_time` DATETIME COMMENT '创建时间',
  `update_time` DATETIME COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='商品表';

-- ----------------------------
-- 25、商品属性表 eb_store_product_attr
-- ----------------------------
DROP TABLE IF EXISTS `eb_store_product_attr`;
CREATE TABLE `eb_store_product_attr` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `product_id` INT COMMENT '商品ID',
  `attr_name` VARCHAR(255) COMMENT '属性名',
  `attr_values` VARCHAR(255) COMMENT '属性值',
  `create_time` DATETIME COMMENT '创建时间',
  `update_time` DATETIME COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='商品属性表';

-- ----------------------------
-- 26、商品属性值表 eb_store_product_attr_value
-- ----------------------------
DROP TABLE IF EXISTS `eb_store_product_attr_value`;
CREATE TABLE `eb_store_product_attr_value` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `product_id` INT COMMENT '商品ID',
  `sku` VARCHAR(255) COMMENT '商品属性',
  `stock` INT COMMENT '库存',
  `sales` INT COMMENT '销量',
  `price` DECIMAL(10,2) COMMENT '价格',
  `image` VARCHAR(255) COMMENT '图片',
  `unique` VARCHAR(255) COMMENT '唯一标识',
  `cost` DECIMAL(10,2) COMMENT '成本价',
  `bar_code` VARCHAR(255) COMMENT '条码',
  `ot_price` DECIMAL(10,2) COMMENT '原价',
  `weight` DECIMAL(10,2) COMMENT '重量',
  `volume` DECIMAL(10,2) COMMENT '体积',
  `broker_price` DECIMAL(10,2) COMMENT '佣金价',
  `brokerage` DECIMAL(10,2) COMMENT '佣金',
  `create_time` DATETIME COMMENT '创建时间',
  `update_time` DATETIME COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='商品属性值表';

-- ----------------------------
-- 27、商品点赞和收藏表 eb_store_product_relation
-- ----------------------------
DROP TABLE IF EXISTS `eb_store_product_relation`;
CREATE TABLE `eb_store_product_relation` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `uid` INT COMMENT '用户ID',
  `product_id` INT COMMENT '商品ID',
  `type` VARCHAR(255) COMMENT '类型',
  `category` VARCHAR(255) COMMENT '分类',
  `create_time` DATETIME COMMENT '创建时间',
  `update_time` DATETIME COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='商品点赞和收藏表';

-- ----------------------------
-- 28、评论表 eb_store_product_reply
-- ----------------------------
DROP TABLE IF EXISTS `eb_store_product_reply`;
CREATE TABLE `eb_store_product_reply` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `product_id` INT COMMENT '商品ID',
  `uid` INT COMMENT '用户ID',
  `order_id` INT COMMENT '订单ID',
  `nickname` VARCHAR(255) COMMENT '昵称',
  `avatar` VARCHAR(255) COMMENT '头像',
  `comment` VARCHAR(255) COMMENT '评论内容',
  `pics` VARCHAR(255) COMMENT '评论图片',
  `product_score` INT COMMENT '商品分数',
  `service_score` INT COMMENT '服务分数',
  `status` TINYINT(1) COMMENT '状态',
  `is_del` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '是否删除',
  `create_time` DATETIME COMMENT '创建时间',
  `update_time` DATETIME COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='评论表';

-- ----------------------------
-- 29、商品规则值（规格）表 eb_store_product_rule
-- ----------------------------
DROP TABLE IF EXISTS `eb_store_product_rule`;
CREATE TABLE `eb_store_product_rule` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `rule_name` VARCHAR(255) COMMENT '规则名',
  `rule_value` TEXT COMMENT '规则值',
  `create_time` DATETIME COMMENT '创建时间',
  `update_time` DATETIME COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='商品规则值（规格）表';

-- ----------------------------
-- 30、定时任务表 eb_schedule_job
-- ----------------------------
DROP TABLE IF EXISTS `eb_schedule_job`;
CREATE TABLE `eb_schedule_job` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `bean_name` VARCHAR(255) COMMENT 'bean名称',
  `method_name` VARCHAR(255) COMMENT '方法名',
  `params` VARCHAR(255) COMMENT '参数',
  `cron_expression` VARCHAR(255) COMMENT 'cron表达式',
  `status` TINYINT(1) COMMENT '状态',
  `remark` VARCHAR(255) COMMENT '备注',
  `create_time` DATETIME COMMENT '创建时间',
  `update_time` DATETIME COMMENT '更新时间',
  `is_del` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='定时任务表';

-- ----------------------------
-- 31、商品秒杀产品表 eb_store_seckill
-- ----------------------------
DROP TABLE IF EXISTS `eb_store_seckill`;
CREATE TABLE `eb_store_seckill` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `product_id` INT COMMENT '商品ID',
  `images` VARCHAR(255) COMMENT '轮播图',
  `title` VARCHAR(255) COMMENT '秒杀名称',
  `info` TEXT COMMENT '秒杀商品简介',
  `price` DECIMAL(10,2) COMMENT '价格',
  `cost` DECIMAL(10,2) COMMENT '成本价',
  `stock` INT COMMENT '库存',
  `sales` INT COMMENT '销量',
  `unit_name` VARCHAR(255) COMMENT '单位名',
  `start_time` DATETIME COMMENT '开始时间',
  `stop_time` DATETIME COMMENT '结束时间',
  `create_time` DATETIME COMMENT '创建时间',
  `update_time` DATETIME COMMENT '更新时间',
  `status` TINYINT(1) COMMENT '状态',
  `is_show` TINYINT(1) COMMENT '是否显示',
  `is_del` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '是否删除',
  `num` INT COMMENT '购买数量限制',
  `once_num` INT COMMENT '单次购买数量',
  `sort` INT COMMENT '排序',
  `time_id` INT COMMENT '场次ID',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='商品秒杀产品表';

-- ----------------------------
-- 32、商品秒杀管理表 eb_store_seckill_manger
-- ----------------------------
DROP TABLE IF EXISTS `eb_store_seckill_manger`;
CREATE TABLE `eb_store_seckill_manger` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `name` VARCHAR(255) COMMENT '场次名称',
  `start_time` DATETIME COMMENT '开始时间',
  `stop_time` DATETIME COMMENT '结束时间',
  `status` TINYINT(1) COMMENT '状态',
  `create_time` DATETIME COMMENT '创建时间',
  `update_time` DATETIME COMMENT '更新时间',
  `is_del` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '是否删除',
  `sort` INT COMMENT '排序',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='商品秒杀管理表';

-- ----------------------------
-- 33、后台管理员表 eb_system_admin
-- ----------------------------
DROP TABLE IF EXISTS `eb_system_admin`;
CREATE TABLE `eb_system_admin` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `account` VARCHAR(255) COMMENT '账号',
  `pwd` VARCHAR(255) COMMENT '密码',
  `real_name` VARCHAR(255) COMMENT '真实姓名',
  `roles` VARCHAR(255) COMMENT '角色ID',
  `last_ip` VARCHAR(255) COMMENT '最后登录IP',
  `update_time` DATETIME COMMENT '更新时间',
  `create_time` DATETIME COMMENT '创建时间',
  `level` INT COMMENT '等级',
  `status` TINYINT(1) COMMENT '状态',
  `is_del` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '是否删除',
  `login_count` INT COMMENT '登录次数',
  `phone` VARCHAR(255) COMMENT '手机号',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='后台管理员表';

-- ----------------------------
-- 34、附件管理表 eb_system_attachment
-- ----------------------------
DROP TABLE IF EXISTS `eb_system_attachment`;
CREATE TABLE `eb_system_attachment` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `name` VARCHAR(255) COMMENT '附件名称',
  `url` VARCHAR(255) COMMENT '附件路径',
  `pid` INT COMMENT '父级ID',
  `create_time` DATETIME COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='附件管理表';

-- ----------------------------
-- 35、城市表 eb_system_city
-- ----------------------------
DROP TABLE IF EXISTS `eb_system_city`;
CREATE TABLE `eb_system_city` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `city_id` INT COMMENT '城市ID',
  `level` INT COMMENT '等级',
  `parent_id` INT COMMENT '父级ID',
  `area_code` VARCHAR(255) COMMENT '区域编码',
  `name` VARCHAR(255) COMMENT '城市名称',
  `merger_name` VARCHAR(255) COMMENT '合并名称',
  `create_time` DATETIME COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='城市表';

-- ----------------------------
-- 36、配置表 eb_system_config
-- ----------------------------
DROP TABLE IF EXISTS `eb_system_config`;
CREATE TABLE `eb_system_config` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `menu_name` VARCHAR(255) COMMENT '配置名称',
  `label` VARCHAR(255) COMMENT '配置标签',
  `value` TEXT COMMENT '配置值',
  `type` VARCHAR(255) COMMENT '类型',
  `input_type` VARCHAR(255) COMMENT '输入类型',
  `parameter` VARCHAR(255) COMMENT '参数',
  `sort` INT COMMENT '排序',
  `status` TINYINT(1) COMMENT '状态',
  `create_time` DATETIME COMMENT '创建时间',
  `update_time` DATETIME COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='配置表';

-- ----------------------------
-- 37、表单模板 eb_system_form_temp
-- ----------------------------
DROP TABLE IF EXISTS `eb_system_form_temp`;
CREATE TABLE `eb_system_form_temp` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `name` VARCHAR(255) COMMENT '表单名称',
  `info` TEXT COMMENT '表单简介',
  `content` TEXT COMMENT '表单内容',
  `create_time` DATETIME COMMENT '创建时间',
  `update_time` DATETIME COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='表单模板';

-- ----------------------------
-- 38、组合数据表 eb_system_group
-- ----------------------------
DROP TABLE IF EXISTS `eb_system_group`;
CREATE TABLE `eb_system_group` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `name` VARCHAR(255) COMMENT '数据组名称',
  `info` TEXT COMMENT '数据组简介',
  `config_name` VARCHAR(255) COMMENT '配置名',
  `create_time` DATETIME COMMENT '创建时间',
  `update_time` DATETIME COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='组合数据表';

-- ----------------------------
-- 39、组合数据详情表 eb_system_group_data
-- ----------------------------
DROP TABLE IF EXISTS `eb_system_group_data`;
CREATE TABLE `eb_system_group_data` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `group_id` INT COMMENT '数据组ID',
  `name` VARCHAR(255) COMMENT '数据名称',
  `info` TEXT COMMENT '数据内容',
  `status` TINYINT(1) COMMENT '状态',
  `sort` INT COMMENT '排序',
  `create_time` DATETIME COMMENT '创建时间',
  `update_time` DATETIME COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='组合数据详情表';

-- ----------------------------
-- 40、系统菜单表 eb_system_menu
-- ----------------------------
DROP TABLE IF EXISTS `eb_system_menu`;
CREATE TABLE `eb_system_menu` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `pid` INT COMMENT '父级ID',
  `menu_name` VARCHAR(255) COMMENT '菜单名称',
  `controller` VARCHAR(255) COMMENT '控制器',
  `action` VARCHAR(255) COMMENT '方法',
  `path` VARCHAR(255) COMMENT '路径',
  `icon` VARCHAR(255) COMMENT '图标',
  `menu_type` VARCHAR(255) COMMENT '菜单类型',
  `sort` INT COMMENT '排序',
  `is_show` TINYINT(1) COMMENT '是否显示',
  `is_del` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '是否删除',
  `header` VARCHAR(255) COMMENT '头部',
  `is_frame` TINYINT(1) COMMENT '是否外链',
  `create_time` DATETIME COMMENT '创建时间',
  `update_time` DATETIME COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='系统菜单表';

-- ----------------------------
-- 41、通知设置表 eb_system_notification
-- ----------------------------
DROP TABLE IF EXISTS `eb_system_notification`;
CREATE TABLE `eb_system_notification` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `mark` VARCHAR(255) COMMENT '标识',
  `name` VARCHAR(255) COMMENT '通知名称',
  `title` VARCHAR(255) COMMENT '通知标题',
  `template` VARCHAR(255) COMMENT '通知模板',
  `type` INT COMMENT '类型',
  `status` TINYINT(1) COMMENT '状态',
  `create_time` DATETIME COMMENT '创建时间',
  `update_time` DATETIME COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='通知设置表';

-- ----------------------------
-- 42、身份管理表 eb_system_role
-- ----------------------------
DROP TABLE IF EXISTS `eb_system_role`;
CREATE TABLE `eb_system_role` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `role_name` VARCHAR(255) COMMENT '角色名称',
  `rules` TEXT COMMENT '权限规则',
  `level` INT COMMENT '等级',
  `create_time` DATETIME COMMENT '创建时间',
  `update_time` DATETIME COMMENT '更新时间',
  `status` TINYINT(1) COMMENT '状态',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='身份管理表';

-- ----------------------------
-- 43、门店自提 eb_system_store
-- ----------------------------
DROP TABLE IF EXISTS `eb_system_store`;
CREATE TABLE `eb_system_store` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `name` VARCHAR(255) COMMENT '门店名称',
  `phone` VARCHAR(255) COMMENT '联系电话',
  `address` VARCHAR(255) COMMENT '省市区',
  `detailed_address` VARCHAR(255) COMMENT '详细地址',
  `image` VARCHAR(255) COMMENT '门店图片',
  `latitude` VARCHAR(255) COMMENT '纬度',
  `longitude` VARCHAR(255) COMMENT '经度',
  `valid_time` VARCHAR(255) COMMENT '有效时间',
  `business_time` VARCHAR(255) COMMENT '营业时间',
  `status` TINYINT(1) COMMENT '状态',
  `create_time` DATETIME COMMENT '创建时间',
  `update_time` DATETIME COMMENT '更新时间',
  `is_del` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '是否删除',
  `is_show` TINYINT(1) COMMENT '是否显示',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='门店自提';

-- ----------------------------
-- 44、门店店员表 eb_system_store_staff
-- ----------------------------
DROP TABLE IF EXISTS `eb_system_store_staff`;
CREATE TABLE `eb_system_store_staff` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `uid` INT COMMENT '用户ID',
  `store_id` INT COMMENT '门店ID',
  `staff_name` VARCHAR(255) COMMENT '店员名称',
  `phone` VARCHAR(255) COMMENT '手机号',
  `status` TINYINT(1) COMMENT '状态',
  `create_time` DATETIME COMMENT '创建时间',
  `update_time` DATETIME COMMENT '更新时间',
  `is_del` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='门店店员表';

-- ----------------------------
-- 45、用户等级表 eb_system_user_level
-- ----------------------------
DROP TABLE IF EXISTS `eb_system_user_level`;
CREATE TABLE `eb_system_user_level` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `name` VARCHAR(255) COMMENT '等级名称',
  `integral` INT COMMENT '积分',
  `image` VARCHAR(255) COMMENT '等级图片',
  `icon` VARCHAR(255) COMMENT '等级图标',
  `background` VARCHAR(255) COMMENT '背景图',
  `discount` INT COMMENT '折扣',
  `create_time` DATETIME COMMENT '创建时间',
  `update_time` DATETIME COMMENT '更新时间',
  `is_del` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '是否删除',
  `is_show` TINYINT(1) COMMENT '是否显示',
  `grade` INT COMMENT '等级',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户等级表';

-- ----------------------------
-- 46、用户表 eb_user
-- ----------------------------
DROP TABLE IF EXISTS `eb_user`;
CREATE TABLE `eb_user` (
  `uid` INT NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `account` VARCHAR(255) COMMENT '账号',
  `pwd` VARCHAR(255) COMMENT '密码',
  `real_name` VARCHAR(255) COMMENT '真实姓名',
  `birthday` VARCHAR(255) COMMENT '生日',
  `card_id` VARCHAR(255) COMMENT '身份证',
  `mark` VARCHAR(255) COMMENT '备注',
  `group_id` INT COMMENT '分组ID',
  `tag_id` VARCHAR(255) COMMENT '标签ID',
  `nickname` VARCHAR(255) COMMENT '昵称',
  `avatar` VARCHAR(255) COMMENT '头像',
  `phone` VARCHAR(255) COMMENT '手机号',
  `sex` INT COMMENT '性别',
  `add_ip` VARCHAR(255) COMMENT '添加IP',
  `last_ip` VARCHAR(255) COMMENT '最后登录IP',
  `now_money` DECIMAL(10,2) COMMENT '当前余额',
  `brokerage_price` DECIMAL(10,2) COMMENT '佣金金额',
  `integral` INT COMMENT '积分',
  `experience` INT COMMENT '经验',
  `sign_num` INT COMMENT '连续签到次数',
  `status` TINYINT(1) COMMENT '状态',
  `level` INT COMMENT '等级',
  `spread_uid` INT COMMENT '推广人ID',
  `spread_time` DATETIME COMMENT '推广时间',
  `user_type` VARCHAR(255) COMMENT '用户类型',
  `is_promoter` TINYINT(1) COMMENT '是否推广员',
  `pay_count` INT COMMENT '购买次数',
  `spread_count` INT COMMENT '推广人数',
  `addres` VARCHAR(255) COMMENT '地址',
  `adminid` INT COMMENT '管理员ID',
  `login_type` VARCHAR(255) COMMENT '登录类型',
  `update_time` DATETIME COMMENT '更新时间',
  `create_time` DATETIME COMMENT '创建时间',
  `last_login_time` DATETIME COMMENT '最后登录时间',
  `is_del` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '是否删除',
  PRIMARY KEY (`uid`),
  KEY `idx_account` (`account`),
  KEY `idx_phone` (`phone`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户表';

-- ----------------------------
-- 47、用户地址表 eb_user_address
-- ----------------------------
DROP TABLE IF EXISTS `eb_user_address`;
CREATE TABLE `eb_user_address` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `uid` INT COMMENT '用户ID',
  `real_name` VARCHAR(255) COMMENT '收货人姓名',
  `phone` VARCHAR(255) COMMENT '收货人电话',
  `province` VARCHAR(255) COMMENT '省',
  `city` VARCHAR(255) COMMENT '市',
  `district` VARCHAR(255) COMMENT '区',
  `detail` VARCHAR(255) COMMENT '详细地址',
  `post_code` VARCHAR(255) COMMENT '邮编',
  `longitude` VARCHAR(255) COMMENT '经度',
  `latitude` VARCHAR(255) COMMENT '纬度',
  `is_default` TINYINT(1) COMMENT '是否默认',
  `is_del` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '是否删除',
  `create_time` DATETIME COMMENT '创建时间',
  `update_time` DATETIME COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户地址表';

-- ----------------------------
-- 48、用户账单表 eb_user_bill
-- ----------------------------
DROP TABLE IF EXISTS `eb_user_bill`;
CREATE TABLE `eb_user_bill` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `uid` INT COMMENT '用户ID',
  `link_id` VARCHAR(255) COMMENT '关联ID',
  `pm` INT COMMENT '0支出1收入',
  `title` VARCHAR(255) COMMENT '账单标题',
  `category` VARCHAR(255) COMMENT '分类',
  `type` VARCHAR(255) COMMENT '类型',
  `number` DECIMAL(10,2) COMMENT '金额',
  `balance` DECIMAL(10,2) COMMENT '余额',
  `mark` VARCHAR(255) COMMENT '备注',
  `status` INT COMMENT '状态',
  `create_time` DATETIME COMMENT '创建时间',
  `update_time` DATETIME COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户账单表';

-- ----------------------------
-- 49、用户收藏表 eb_user_collect
-- ----------------------------
DROP TABLE IF EXISTS `eb_user_collect`;
CREATE TABLE `eb_user_collect` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `uid` INT COMMENT '用户ID',
  `product_id` INT COMMENT '商品ID',
  `create_time` DATETIME COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户收藏表';

-- ----------------------------
-- 50、用户提现表 eb_user_extract
-- ----------------------------
DROP TABLE IF EXISTS `eb_user_extract`;
CREATE TABLE `eb_user_extract` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `uid` INT COMMENT '用户ID',
  `name` VARCHAR(255) COMMENT '姓名',
  `bank_name` VARCHAR(255) COMMENT '银行名称',
  `bank_code` VARCHAR(255) COMMENT '银行卡号',
  `extract_price` DECIMAL(10,2) COMMENT '提现金额',
  `mark` VARCHAR(255) COMMENT '备注',
  `balance` DECIMAL(10,2) COMMENT '余额',
  `fail_msg` VARCHAR(255) COMMENT '失败原因',
  `status` INT COMMENT '状态',
  `create_time` DATETIME COMMENT '创建时间',
  `update_time` DATETIME COMMENT '更新时间',
  `is_del` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户提现表';

-- ----------------------------
-- 51、用户分组表 eb_user_group
-- ----------------------------
DROP TABLE IF EXISTS `eb_user_group`;
CREATE TABLE `eb_user_group` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `group_name` VARCHAR(255) COMMENT '分组名称',
  `create_time` DATETIME COMMENT '创建时间',
  `update_time` DATETIME COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户分组表';

-- ----------------------------
-- 52、用户等级记录表 eb_user_level
-- ----------------------------
DROP TABLE IF EXISTS `eb_user_level`;
CREATE TABLE `eb_user_level` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `uid` INT COMMENT '用户ID',
  `level_id` INT COMMENT '等级ID',
  `create_time` DATETIME COMMENT '创建时间',
  `update_time` DATETIME COMMENT '更新时间',
  `is_del` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户等级记录表';

-- ----------------------------
-- 53、用户充值表 eb_user_recharge
-- ----------------------------
DROP TABLE IF EXISTS `eb_user_recharge`;
CREATE TABLE `eb_user_recharge` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `uid` INT COMMENT '用户ID',
  `order_id` VARCHAR(255) COMMENT '订单ID',
  `price` DECIMAL(10,2) COMMENT '充值金额',
  `paid_price` DECIMAL(10,2) COMMENT '支付金额',
  `refund_price` DECIMAL(10,2) COMMENT '退款金额',
  `paid` TINYINT(1) COMMENT '是否支付',
  `pay_type` VARCHAR(255) COMMENT '支付方式',
  `pay_time` DATETIME COMMENT '支付时间',
  `create_time` DATETIME COMMENT '创建时间',
  `update_time` DATETIME COMMENT '更新时间',
  `is_del` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '是否删除',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户充值表';

-- ----------------------------
-- 54、签到记录表 eb_user_sign
-- ----------------------------
DROP TABLE IF EXISTS `eb_user_sign`;
CREATE TABLE `eb_user_sign` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `uid` INT COMMENT '用户ID',
  `title` VARCHAR(255) COMMENT '签到标题',
  `number` INT COMMENT '获得积分',
  `balance` INT COMMENT '剩余积分',
  `create_time` DATETIME COMMENT '创建时间',
  `update_time` DATETIME COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='签到记录表';

-- ----------------------------
-- 55、用户标签表 eb_user_tag
-- ----------------------------
DROP TABLE IF EXISTS `eb_user_tag`;
CREATE TABLE `eb_user_tag` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `name` VARCHAR(255) COMMENT '标签名称',
  `create_time` DATETIME COMMENT '创建时间',
  `update_time` DATETIME COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户标签表';

-- ============================================================================
-- 初始数据
-- ============================================================================

-- ----------------------------
-- 后台管理员账号（密码为 123456 的 MD5）
-- ----------------------------
INSERT INTO `eb_system_admin` (`id`, `account`, `pwd`, `real_name`, `roles`, `last_ip`, `update_time`, `create_time`, `level`, `status`, `is_del`, `login_count`, `phone`) VALUES
(1, 'admin', 'e10adc3949ba59abbe56e057f20f883e', '超级管理员', '1', '127.0.0.1', '2020-01-01 00:00:00', '2020-01-01 00:00:00', 0, 1, 0, 0, '13888888888');

-- ----------------------------
-- 超级管理员角色
-- ----------------------------
INSERT INTO `eb_system_role` (`id`, `role_name`, `rules`, `level`, `create_time`, `update_time`, `status`) VALUES
(1, '超级管理员', '', 0, '2020-01-01 00:00:00', '2020-01-01 00:00:00', 1);

-- ----------------------------
-- 基础菜单
-- ----------------------------
INSERT INTO `eb_system_menu` (`id`, `pid`, `menu_name`, `controller`, `action`, `path`, `icon`, `menu_type`, `sort`, `is_show`, `is_del`, `header`, `is_frame`, `create_time`, `update_time`) VALUES
(1, 0, '运营', '', '', '/operation', 'icon-yunying', 'M', 10, 1, 0, '', 0, '2020-01-01 00:00:00', '2020-01-01 00:00:00'),
(2, 0, '商品', '', '', '/product', 'icon-shangpin', 'M', 20, 1, 0, '', 0, '2020-01-01 00:00:00', '2020-01-01 00:00:00'),
(3, 0, '订单', '', '', '/order', 'icon-dingdan', 'M', 30, 1, 0, '', 0, '2020-01-01 00:00:00', '2020-01-01 00:00:00'),
(4, 0, '用户', '', '', '/user', 'icon-yonghu', 'M', 40, 1, 0, '', 0, '2020-01-01 00:00:00', '2020-01-01 00:00:00'),
(5, 0, '设置', '', '', '/setting', 'icon-shezhi', 'M', 50, 1, 0, '', 0, '2020-01-01 00:00:00', '2020-01-01 00:00:00'),
(6, 0, '营销', '', '', '/marketing', 'icon-yingxiao', 'M', 60, 1, 0, '', 0, '2020-01-01 00:00:00', '2020-01-01 00:00:00'),
-- (7, 0, '内容', '', '', '/content', 'icon-neirong', 'M', 70, 1, 0, '', 0, '2020-01-01 00:00:00', '2020-01-01 00:00:00'), -- 已删除：内容菜单无子项，无实际功能
(8, 0, '统计', '', '', '/statistics', 'icon-tongji', 'M', 80, 1, 0, '', 0, '2020-01-01 00:00:00', '2020-01-01 00:00:00');

-- ----------------------------
-- 基础配置
-- ----------------------------
INSERT INTO `eb_system_config` (`id`, `menu_name`, `label`, `value`, `type`, `input_type`, `parameter`, `sort`, `status`, `create_time`, `update_time`) VALUES
(1, 'site_name', '网站名称', 'CRMEB商城', 'text', 'input', '', 10, 1, '2020-01-01 00:00:00', '2020-01-01 00:00:00'),
(2, 'site_url', '网站域名', 'http://localhost', 'text', 'input', '', 20, 1, '2020-01-01 00:00:00', '2020-01-01 00:00:00'),
(3, 'site_logo', '网站Logo', '', 'image', 'input', '', 30, 1, '2020-01-01 00:00:00', '2020-01-01 00:00:00'),
(4, 'site_phone', '联系电话', '13888888888', 'text', 'input', '', 40, 1, '2020-01-01 00:00:00', '2020-01-01 00:00:00'),
(5, 'site_copyright', '版权信息', 'Copyright © CRMEB', 'text', 'input', '', 50, 1, '2020-01-01 00:00:00', '2020-01-01 00:00:00');

-- ----------------------------
-- 商品分类
-- ----------------------------
INSERT INTO `eb_category` (`id`, `pid`, `name`, `path`, `sort`, `level`, `type`, `url`, `status`, `extras`, `create_time`, `update_time`, `is_del`) VALUES
(1, 0, '数码电器', '/1', 10, 1, 1, '', 1, '', '2020-01-01 00:00:00', '2020-01-01 00:00:00', 0),
(2, 0, '服饰鞋包', '/2', 20, 1, 1, '', 1, '', '2020-01-01 00:00:00', '2020-01-01 00:00:00', 0),
(3, 0, '美妆个护', '/3', 30, 1, 1, '', 1, '', '2020-01-01 00:00:00', '2020-01-01 00:00:00', 0),
(4, 0, '食品生鲜', '/4', 40, 1, 1, '', 1, '', '2020-01-01 00:00:00', '2020-01-01 00:00:00', 0),
(5, 0, '家居家装', '/5', 50, 1, 1, '', 1, '', '2020-01-01 00:00:00', '2020-01-01 00:00:00', 0);

-- ----------------------------
-- 测试商品
-- ----------------------------
INSERT INTO `eb_store_product` (`id`, `mer_id`, `image`, `slider_image`, `store_name`, `store_info`, `keyword`, `bar_code`, `cate_id`, `price`, `vip_price`, `ot_price`, `postage`, `unit_name`, `sort`, `sales`, `stock`, `is_show`, `is_hot`, `is_benefit`, `is_best`, `is_new`, `is_postage`, `is_del`, `give_integral`, `cost`, `is_seckill`, `is_bargain`, `is_good`, `is_sub`, `ficti`, `browse`, `code_path`, `video_link`, `temp_id`, `spec_type`, `activity`, `version`, `create_time`, `update_time`) VALUES
(1, 0, '/products/air_fryer.jpg', '["/products/air_fryer_1.jpg"]', '测试商品一', '这是一个测试商品一', '测试,商品', '', '1', 99.00, 89.00, 129.00, 0.00, '件', 10, 100, 1000, 1, 1, 1, 1, 1, 1, 0, 9.90, 50.00, 0, 0, 1, 0, 50, 200, '', '', 0, 0, '', 1, '2020-01-01 00:00:00', '2020-01-01 00:00:00'),
(2, 0, '/products/milk_powder.jpg', '["/products/milk_powder_1.jpg"]', '测试商品二', '这是一个测试商品二', '测试,商品', '', '2', 199.00, 189.00, 259.00, 0.00, '件', 20, 80, 500, 1, 1, 0, 0, 0, 1, 0, 19.90, 100.00, 0, 0, 0, 0, 30, 150, '', '', 0, 0, '', 1, '2020-01-01 00:00:00', '2020-01-01 00:00:00'),
(3, 0, '/products/camping_tent.jpg', '["/products/camping_tent_1.jpg"]', '测试商品三', '这是一个测试商品三', '测试,商品', '', '3', 59.00, 49.00, 89.00, 10.00, '件', 30, 50, 300, 1, 0, 1, 1, 1, 0, 0, 5.90, 30.00, 0, 0, 1, 0, 20, 100, '', '', 0, 0, '', 1, '2020-01-01 00:00:00', '2020-01-01 00:00:00');

-- ----------------------------
-- 快递公司
-- ----------------------------
INSERT INTO `eb_express` (`id`, `code`, `name`, `partner_id`, `partner_key`, `type`, `status`, `create_time`, `update_time`, `is_del`, `sort`) VALUES
(1, 'SF', '顺丰速运', 0, '', 1, 1, '2020-01-01 00:00:00', '2020-01-01 00:00:00', 0, 10),
(2, 'STO', '申通快递', 0, '', 1, 1, '2020-01-01 00:00:00', '2020-01-01 00:00:00', 0, 20),
(3, 'YTO', '圆通速递', 0, '', 1, 1, '2020-01-01 00:00:00', '2020-01-01 00:00:00', 0, 30),
(4, 'ZTO', '中通快递', 0, '', 1, 1, '2020-01-01 00:00:00', '2020-01-01 00:00:00', 0, 40),
(5, 'YD', '韵达快递', 0, '', 1, 1, '2020-01-01 00:00:00', '2020-01-01 00:00:00', 0, 50);

SET FOREIGN_KEY_CHECKS = 1;

-- ============================================================================
-- 扩展表（v1.1 新增 - 支付/退款/系统日志）
-- ============================================================================

-- ----------------------------
-- 56、支付流水表 eb_store_pay_log
-- ----------------------------
DROP TABLE IF EXISTS `eb_store_pay_log`;
CREATE TABLE `eb_store_pay_log` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `pay_no` VARCHAR(64) NOT NULL COMMENT '支付流水号（唯一）',
  `order_id` VARCHAR(255) NOT NULL COMMENT '订单号',
  `oid` INT COMMENT '订单主键ID',
  `uid` INT COMMENT '用户ID',
  `pay_price` DECIMAL(10,2) COMMENT '支付金额',
  `pay_type` VARCHAR(32) COMMENT '支付方式：wechat/alipay/yue/other',
  `trade_no` VARCHAR(128) COMMENT '第三方交易号（微信/支付宝返回）',
  `status` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '支付状态：0待支付 1成功 2失败 3已退款',
  `paid_time` DATETIME COMMENT '支付完成时间',
  `remark` VARCHAR(255) COMMENT '备注',
  `create_time` DATETIME COMMENT '创建时间',
  `update_time` DATETIME COMMENT '更新时间',
  `is_del` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '是否删除',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_pay_no` (`pay_no`),
  KEY `idx_order_id` (`order_id`),
  KEY `idx_uid` (`uid`),
  KEY `idx_trade_no` (`trade_no`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='支付流水表';

-- ----------------------------
-- 57、退款记录表 eb_store_refund
-- ----------------------------
DROP TABLE IF EXISTS `eb_store_refund`;
CREATE TABLE `eb_store_refund` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `refund_no` VARCHAR(64) NOT NULL COMMENT '退款流水号（唯一）',
  `order_id` VARCHAR(255) NOT NULL COMMENT '订单号',
  `oid` INT COMMENT '订单主键ID',
  `uid` INT COMMENT '用户ID',
  `pay_log_id` INT COMMENT '关联的支付流水ID',
  `refund_price` DECIMAL(10,2) COMMENT '退款金额',
  `refund_type` TINYINT(1) COMMENT '退款类型：1仅退款 2退货退款',
  `reason` VARCHAR(255) COMMENT '退款原因',
  `reason_wap` VARCHAR(255) COMMENT '退款说明',
  `reason_img` VARCHAR(255) COMMENT '退款凭证图片',
  `status` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '状态：0待审核 1审核通过 2已退款 3已拒绝',
  `admin_id` INT COMMENT '审核管理员ID',
  `admin_remark` VARCHAR(255) COMMENT '管理员备注',
  `trade_no` VARCHAR(128) COMMENT '第三方退款交易号',
  `refund_time` DATETIME COMMENT '退款完成时间',
  `create_time` DATETIME COMMENT '创建时间',
  `update_time` DATETIME COMMENT '更新时间',
  `is_del` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '是否删除',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_refund_no` (`refund_no`),
  KEY `idx_order_id` (`order_id`),
  KEY `idx_uid` (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='退款记录表';

-- ----------------------------
-- 58、系统操作日志表 eb_system_op_log
-- ----------------------------
DROP TABLE IF EXISTS `eb_system_op_log`;
CREATE TABLE `eb_system_op_log` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `admin_id` INT COMMENT '管理员ID',
  `admin_account` VARCHAR(255) COMMENT '管理员账号',
  `module` VARCHAR(64) COMMENT '操作模块',
  `action` VARCHAR(64) COMMENT '操作动作',
  `method` VARCHAR(255) COMMENT '请求方法',
  `url` VARCHAR(500) COMMENT '请求URL',
  `params` TEXT COMMENT '请求参数',
  `ip` VARCHAR(64) COMMENT 'IP地址',
  `user_agent` VARCHAR(255) COMMENT 'User-Agent',
  `cost_ms` INT COMMENT '耗时(毫秒)',
  `status` TINYINT(1) COMMENT '状态：0失败 1成功',
  `error_msg` TEXT COMMENT '错误信息',
  `create_time` DATETIME COMMENT '创建时间',
  PRIMARY KEY (`id`),
  KEY `idx_admin_id` (`admin_id`),
  KEY `idx_module` (`module`),
  KEY `idx_create_time` (`create_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='系统操作日志表';

-- ----------------------------
-- 59、商品库存变更记录表 eb_store_product_stock_log
-- ----------------------------
DROP TABLE IF EXISTS `eb_store_product_stock_log`;
CREATE TABLE `eb_store_product_stock_log` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `product_id` INT COMMENT '商品ID',
  `sku_id` INT COMMENT 'SKU ID',
  `change_type` VARCHAR(32) COMMENT '变更类型：order/refund/restock/adjust',
  `change_num` INT COMMENT '变更数量（正数增加，负数减少）',
  `before_stock` INT COMMENT '变更前库存',
  `after_stock` INT COMMENT '变更后库存',
  `order_id` VARCHAR(255) COMMENT '关联订单号',
  `admin_id` INT COMMENT '操作管理员ID',
  `remark` VARCHAR(255) COMMENT '备注',
  `create_time` DATETIME COMMENT '创建时间',
  PRIMARY KEY (`id`),
  KEY `idx_product_id` (`product_id`),
  KEY `idx_order_id` (`order_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='商品库存变更记录表';

-- ----------------------------
-- 60、会话管理表 eb_user_conversation
-- ----------------------------
DROP TABLE IF EXISTS `eb_user_conversation`;
CREATE TABLE `eb_user_conversation` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `conversation_id` VARCHAR(64) NOT NULL COMMENT '会话唯一ID',
  `uid` INT COMMENT '用户ID',
  `title` VARCHAR(255) COMMENT '会话标题',
  `last_message` TEXT COMMENT '最后一条消息',
  `message_count` INT DEFAULT 0 COMMENT '消息数量',
  `status` TINYINT(1) NOT NULL DEFAULT 1 COMMENT '状态：0已删除 1正常 2已归档',
  `create_time` DATETIME COMMENT '创建时间',
  `update_time` DATETIME COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_conversation_id` (`conversation_id`),
  KEY `idx_uid` (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='会话管理表';

-- ============================================================================
-- 关键索引补丁（针对已存在表）
-- ============================================================================
ALTER TABLE `eb_store_order` ADD INDEX `idx_uid` (`uid`);
ALTER TABLE `eb_store_order` ADD INDEX `idx_order_id` (`order_id`);
ALTER TABLE `eb_store_order` ADD INDEX `idx_status` (`status`);
ALTER TABLE `eb_store_order` ADD INDEX `idx_paid` (`paid`);
ALTER TABLE `eb_store_cart` ADD INDEX `idx_uid_product` (`uid`, `product_id`);
ALTER TABLE `eb_store_product` ADD INDEX `idx_cate_id` (`cate_id`);
ALTER TABLE `eb_store_product` ADD INDEX `idx_is_show_del` (`is_show`, `is_del`);
ALTER TABLE `eb_store_cart` MODIFY COLUMN `is_del` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '是否删除';
ALTER TABLE `eb_store_order` MODIFY COLUMN `is_del` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '是否删除';
ALTER TABLE `eb_user` ADD COLUMN IF NOT EXISTS `is_del` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '是否删除';
ALTER TABLE `eb_user` ADD INDEX `idx_account` (`account`);
ALTER TABLE `eb_user` ADD INDEX `idx_phone` (`phone`);

-- ----------------------------
-- 砍价帮砍记录表
-- ----------------------------
CREATE TABLE IF NOT EXISTS `eb_store_bargain_user_help` (
    `id` INT(11) NOT NULL AUTO_INCREMENT COMMENT '主键',
    `bargain_user_id` INT(11) NOT NULL COMMENT '关联的砍价用户记录ID',
    `uid` INT(11) NOT NULL COMMENT '帮砍用户ID',
    `cut_price` DECIMAL(10,2) NOT NULL DEFAULT 0.00 COMMENT '本次砍掉金额',
    `is_initiator` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '是否为发起人自己砍的第一刀：0-否，1-是',
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (`id`),
    KEY `idx_bargain_user_id` (`bargain_user_id`),
    KEY `idx_uid` (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='砍价帮砍记录表';
