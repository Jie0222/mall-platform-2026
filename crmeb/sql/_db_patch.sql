-- ============================================================================
-- 数据库增量补丁 v1.1
-- 适用于已运行的 MySQL 8（不使用 IF NOT EXISTS，需用其他方式幂等）
-- 用法：docker cp _db_patch.sql crmeb-mysql:/tmp/patch.sql && docker exec crmeb-mysql mysql -uroot -p123456 crmeb_simple -e "source /tmp/patch.sql"
-- ============================================================================

USE `crmeb_simple`;

-- ============================================================================
-- 1. eb_user 表补丁：添加 is_del 字段和索引
-- ============================================================================
ALTER TABLE `eb_user` ADD COLUMN `is_del` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '是否删除';
ALTER TABLE `eb_user` ADD INDEX `idx_account` (`account`);
ALTER TABLE `eb_user` ADD INDEX `idx_phone` (`phone`);

-- ============================================================================
-- 2. eb_store_order_info 表补丁：添加 uid、sku_id、商品快照字段、is_del
-- ============================================================================
ALTER TABLE `eb_store_order_info` ADD COLUMN `oid` INT COMMENT '订单主键ID' AFTER `order_id`;
ALTER TABLE `eb_store_order_info` ADD COLUMN `uid` INT COMMENT '用户ID' AFTER `oid`;
ALTER TABLE `eb_store_order_info` ADD COLUMN `sku_id` INT COMMENT '商品SKU ID' AFTER `product_id`;
ALTER TABLE `eb_store_order_info` ADD COLUMN `image` VARCHAR(255) COMMENT '商品主图快照' AFTER `total_price`;
ALTER TABLE `eb_store_order_info` ADD COLUMN `store_name` VARCHAR(255) COMMENT '商品名称快照' AFTER `image`;
ALTER TABLE `eb_store_order_info` ADD COLUMN `price` DECIMAL(10,2) COMMENT '商品价格快照' AFTER `store_name`;
ALTER TABLE `eb_store_order_info` ADD COLUMN `is_del` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '是否删除';
ALTER TABLE `eb_store_order_info` ADD INDEX `idx_order_id` (`order_id`);
ALTER TABLE `eb_store_order_info` ADD INDEX `idx_uid` (`uid`);
ALTER TABLE `eb_store_order_info` ADD INDEX `idx_product_id` (`product_id`);

-- ============================================================================
-- 3. 关键表索引补丁
-- ============================================================================
ALTER TABLE `eb_store_order` ADD INDEX `idx_uid` (`uid`);
ALTER TABLE `eb_store_order` ADD INDEX `idx_order_id` (`order_id`);
ALTER TABLE `eb_store_order` ADD INDEX `idx_status` (`status`);
ALTER TABLE `eb_store_order` ADD INDEX `idx_paid` (`paid`);
ALTER TABLE `eb_store_cart` ADD INDEX `idx_uid_product` (`uid`, `product_id`);
ALTER TABLE `eb_store_product` ADD INDEX `idx_cate_id` (`cate_id`);
ALTER TABLE `eb_store_product` ADD INDEX `idx_is_show_del` (`is_show`, `is_del`);

-- ============================================================================
-- 4. 新增支付流水表
-- ============================================================================
CREATE TABLE IF NOT EXISTS `eb_store_pay_log` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `pay_no` VARCHAR(64) NOT NULL COMMENT '支付流水号（唯一）',
  `order_id` VARCHAR(255) NOT NULL COMMENT '订单号',
  `oid` INT COMMENT '订单主键ID',
  `uid` INT COMMENT '用户ID',
  `pay_price` DECIMAL(10,2) COMMENT '支付金额',
  `pay_type` VARCHAR(32) COMMENT '支付方式：wechat/alipay/yue/other',
  `trade_no` VARCHAR(128) COMMENT '第三方交易号',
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

-- ============================================================================
-- 5. 新增退款记录表
-- ============================================================================
CREATE TABLE IF NOT EXISTS `eb_store_refund` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `refund_no` VARCHAR(64) NOT NULL COMMENT '退款流水号',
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

-- ============================================================================
-- 6. 新增系统操作日志表
-- ============================================================================
CREATE TABLE IF NOT EXISTS `eb_system_op_log` (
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

-- ============================================================================
-- 7. 新增商品库存变更记录表
-- ============================================================================
CREATE TABLE IF NOT EXISTS `eb_store_product_stock_log` (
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

-- ============================================================================
-- 8. 新增会话管理表
-- ============================================================================
CREATE TABLE IF NOT EXISTS `eb_user_conversation` (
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
-- 9. 验证：查询表数量
-- ============================================================================
SELECT COUNT(*) AS total_tables FROM information_schema.tables WHERE table_schema = 'crmeb_simple';
