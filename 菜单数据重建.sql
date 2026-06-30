-- 菜单数据重建脚本
-- 备份当前菜单表
CREATE TABLE IF NOT EXISTS eb_system_menu_backup AS SELECT * FROM eb_system_menu;

-- 清空当前菜单数据（软删除）
UPDATE eb_system_menu SET is_del = 1 WHERE is_del = 0;

-- 插入完整的菜单数据
-- 一级菜单（M目录）- 不指定id，使用自增
INSERT INTO eb_system_menu (pid, menu_name, controller, action, path, icon, menu_type, sort, is_show, is_del, header, is_frame, create_time, update_time) VALUES
(0, '首页', '', '', '/dashboard', 'icon-dashboard', 'M', 0, 1, 0, '', 0, NOW(), NOW()),
(0, '商品', '', '', '/store', 'icon-shangpin', 'M', 10, 1, 0, '', 0, NOW(), NOW()),
(0, '订单管理', '', '', '/order', 'icon-dingdan', 'M', 20, 1, 0, '', 0, NOW(), NOW()),
(0, '用户', '', '', '/user', 'icon-yonghu', 'M', 30, 1, 0, '', 0, NOW(), NOW()),
(0, '分销', '', '', '/distribution', 'icon-clipboard', 'M', 40, 1, 0, '', 0, NOW(), NOW()),
(0, '营销', '', '', '/marketing', 'icon-yingxiao', 'M', 50, 1, 0, '', 0, NOW(), NOW()),
(0, '内容', '', '', '/content', 'icon-neirong', 'M', 60, 1, 0, '', 0, NOW(), NOW()),
(0, '财务', '', '', '/financial', 'icon-clipboard', 'M', 70, 1, 0, '', 0, NOW(), NOW()),
(0, '装修', '', '', '/design', 'icon-clipboard', 'M', 80, 1, 0, '', 0, NOW(), NOW()),
(0, '统计管理', '', '', '/statistic', 'icon-tongji', 'M', 90, 1, 0, '', 0, NOW(), NOW()),
(0, '设置', '', '', '/operation', 'icon-shezhi', 'M', 100, 1, 0, '', 0, NOW(), NOW()),
(0, '维护', '', '', '/maintain', 'icon-weihu', 'M', 110, 1, 0, '', 0, NOW(), NOW()),
(0, '移动端', '', '', '/javaMobile', 'icon-clipboard', 'M', 120, 1, 0, '', 0, NOW(), NOW());

-- 获取一级菜单的id
SET @store_id = (SELECT id FROM eb_system_menu WHERE path='/store' AND pid=0 AND is_del=0 LIMIT 1);
SET @order_id = (SELECT id FROM eb_system_menu WHERE path='/order' AND pid=0 AND is_del=0 LIMIT 1);
SET @user_id = (SELECT id FROM eb_system_menu WHERE path='/user' AND pid=0 AND is_del=0 LIMIT 1);
SET @distribution_id = (SELECT id FROM eb_system_menu WHERE path='/distribution' AND pid=0 AND is_del=0 LIMIT 1);
SET @marketing_id = (SELECT id FROM eb_system_menu WHERE path='/marketing' AND pid=0 AND is_del=0 LIMIT 1);
SET @content_id = (SELECT id FROM eb_system_menu WHERE path='/content' AND pid=0 AND is_del=0 LIMIT 1);
SET @financial_id = (SELECT id FROM eb_system_menu WHERE path='/financial' AND pid=0 AND is_del=0 LIMIT 1);
SET @design_id = (SELECT id FROM eb_system_menu WHERE path='/design' AND pid=0 AND is_del=0 LIMIT 1);
SET @statistic_id = (SELECT id FROM eb_system_menu WHERE path='/statistic' AND pid=0 AND is_del=0 LIMIT 1);
SET @operation_id = (SELECT id FROM eb_system_menu WHERE path='/operation' AND pid=0 AND is_del=0 LIMIT 1);
SET @maintain_id = (SELECT id FROM eb_system_menu WHERE path='/maintain' AND pid=0 AND is_del=0 LIMIT 1);
SET @mobile_id = (SELECT id FROM eb_system_menu WHERE path='/javaMobile' AND pid=0 AND is_del=0 LIMIT 1);

-- 商品子菜单
INSERT INTO eb_system_menu (pid, menu_name, controller, action, path, icon, menu_type, sort, is_show, is_del, header, is_frame, create_time, update_time) VALUES
(@store_id, '商品管理', '', '', '/store/index', '', 'C', 10, 1, 0, '', 0, NOW(), NOW()),
(@store_id, '商品导航', '', '', '/store/sort', '', 'C', 20, 1, 0, '', 0, NOW(), NOW()),
(@store_id, '商品规格', '', '', '/store/attr', '', 'C', 30, 1, 0, '', 0, NOW(), NOW()),
(@store_id, '商品评论', '', '', '/store/comment', '', 'C', 40, 1, 0, '', 0, NOW(), NOW());

-- 订单子菜单
INSERT INTO eb_system_menu (pid, menu_name, controller, action, path, icon, menu_type, sort, is_show, is_del, header, is_frame, create_time, update_time) VALUES
(@order_id, '订单管理', '', '', '/order/index', '', 'C', 10, 1, 0, '', 0, NOW(), NOW()),
(@order_id, '退款订单', '', '', '/order/refund', '', 'C', 20, 1, 0, '', 0, NOW(), NOW());

-- 用户子菜单
INSERT INTO eb_system_menu (pid, menu_name, controller, action, path, icon, menu_type, sort, is_show, is_del, header, is_frame, create_time, update_time) VALUES
(@user_id, '用户管理', '', '', '/user/index', '', 'C', 10, 1, 0, '', 0, NOW(), NOW()),
(@user_id, '用户等级', '', '', '/user/grade', '', 'C', 20, 1, 0, '', 0, NOW(), NOW()),
(@user_id, '用户标签', '', '', '/user/label', '', 'C', 30, 1, 0, '', 0, NOW(), NOW()),
(@user_id, '用户分组', '', '', '/user/group', '', 'C', 40, 1, 0, '', 0, NOW(), NOW());

-- 分销子菜单
INSERT INTO eb_system_menu (pid, menu_name, controller, action, path, icon, menu_type, sort, is_show, is_del, header, is_frame, create_time, update_time) VALUES
(@distribution_id, '分销员管理', '', '', '/distribution/index', '', 'C', 10, 1, 0, '', 0, NOW(), NOW()),
(@distribution_id, '分销配置', '', '', '/distribution/distributionconfig', '', 'C', 20, 1, 0, '', 0, NOW(), NOW());

-- 营销子菜单
INSERT INTO eb_system_menu (pid, menu_name, controller, action, path, icon, menu_type, sort, is_show, is_del, header, is_frame, create_time, update_time) VALUES
(@marketing_id, '优惠券', '', '', '/marketing/coupon', '', 'C', 10, 1, 0, '', 0, NOW(), NOW()),
(@marketing_id, '优惠券列表', '', '', '/marketing/coupon/list', '', 'C', 11, 1, 0, '', 0, NOW(), NOW()),
(@marketing_id, '领取记录', '', '', '/marketing/coupon/record', '', 'C', 12, 1, 0, '', 0, NOW(), NOW()),
(@marketing_id, '秒杀管理', '', '', '/marketing/seckill', '', 'C', 20, 1, 0, '', 0, NOW(), NOW()),
(@marketing_id, '砍价管理', '', '', '/marketing/bargain', '', 'C', 30, 1, 0, '', 0, NOW(), NOW()),
(@marketing_id, '拼团管理', '', '', '/marketing/groupBuy', '', 'C', 40, 1, 0, '', 0, NOW(), NOW()),
(@marketing_id, '积分管理', '', '', '/marketing/integral', '', 'C', 50, 1, 0, '', 0, NOW(), NOW()),
(@marketing_id, '活动氛围', '', '', '/marketing/atmosphere', '', 'C', 60, 1, 0, '', 0, NOW(), NOW()),
(@marketing_id, '活动边框', '', '', '/marketing/border', '', 'C', 70, 1, 0, '', 0, NOW(), NOW());

-- 内容子菜单
INSERT INTO eb_system_menu (pid, menu_name, controller, action, path, icon, menu_type, sort, is_show, is_del, header, is_frame, create_time, update_time) VALUES
(@content_id, '文章管理', '', '', '/content/article', '', 'C', 10, 1, 0, '', 0, NOW(), NOW()),
(@content_id, '文章分类', '', '', '/content/category', '', 'C', 20, 1, 0, '', 0, NOW(), NOW());

-- 财务子菜单
INSERT INTO eb_system_menu (pid, menu_name, controller, action, path, icon, menu_type, sort, is_show, is_del, header, is_frame, create_time, update_time) VALUES
(@financial_id, '财务记录', '', '', '/financial/record', '', 'C', 10, 1, 0, '', 0, NOW(), NOW()),
(@financial_id, '充值记录', '', '', '/financial/record/charge', '', 'C', 11, 1, 0, '', 0, NOW(), NOW()),
(@financial_id, '资金监控', '', '', '/financial/record/monitor', '', 'C', 12, 1, 0, '', 0, NOW(), NOW()),
(@financial_id, '佣金记录', '', '', '/financial/brokerage', '', 'C', 20, 1, 0, '', 0, NOW(), NOW()),
(@financial_id, '佣金管理', '', '', '/financial/commission', '', 'C', 30, 1, 0, '', 0, NOW(), NOW()),
(@financial_id, '提现审核', '', '', '/financial/commission/withdrawal', '', 'C', 31, 1, 0, '', 0, NOW(), NOW()),
(@financial_id, '经营数据', '', '', '/financial/operating', '', 'C', 40, 1, 0, '', 0, NOW(), NOW());

-- 装修子菜单
INSERT INTO eb_system_menu (pid, menu_name, controller, action, path, icon, menu_type, sort, is_show, is_del, header, is_frame, create_time, update_time) VALUES
(@design_id, '一键换色', '', '', '/design/theme', '', 'C', 10, 1, 0, '', 0, NOW(), NOW()),
(@design_id, '页面设计', '', '', '/design/viewDesign', '', 'C', 20, 1, 0, '', 0, NOW(), NOW()),
(@design_id, '首页装修', '', '', '/design/devise', '', 'C', 30, 1, 0, '', 0, NOW(), NOW());

-- 统计管理子菜单
INSERT INTO eb_system_menu (pid, menu_name, controller, action, path, icon, menu_type, sort, is_show, is_del, header, is_frame, create_time, update_time) VALUES
(@statistic_id, '商品统计', '', '', '/statistic/product', '', 'C', 10, 1, 0, '', 0, NOW(), NOW()),
(@statistic_id, '用户统计', '', '', '/statistic/statuser', '', 'C', 20, 1, 0, '', 0, NOW(), NOW()),
(@statistic_id, '交易统计', '', '', '/statistic/transaction', '', 'C', 30, 1, 0, '', 0, NOW(), NOW());

-- 设置子菜单
INSERT INTO eb_system_menu (pid, menu_name, controller, action, path, icon, menu_type, sort, is_show, is_del, header, is_frame, create_time, update_time) VALUES
(@operation_id, '系统设置', '', '', '/operation/setting', '', 'C', 10, 1, 0, '', 0, NOW(), NOW()),
(@operation_id, '消息通知', '', '', '/operation/notification', '', 'C', 20, 1, 0, '', 0, NOW(), NOW()),
(@operation_id, '管理权限', '', '', '/operation/roleManager', '', 'C', 30, 1, 0, '', 0, NOW(), NOW()),
(@operation_id, '角色管理', '', '', '/operation/roleManager/identityManager', '', 'C', 31, 1, 0, '', 0, NOW(), NOW()),
(@operation_id, '管理员列表', '', '', '/operation/roleManager/adminList', '', 'C', 32, 1, 0, '', 0, NOW(), NOW()),
(@operation_id, '权限规则', '', '', '/operation/roleManager/promiseRules', '', 'C', 33, 1, 0, '', 0, NOW(), NOW()),
(@operation_id, '发货设置', '', '', '/operation/deliverGoods', '', 'C', 40, 1, 0, '', 0, NOW(), NOW()),
(@operation_id, '提货设置', '', '', '/operation/deliverGoods/takeGoods', '', 'C', 41, 1, 0, '', 0, NOW(), NOW()),
(@operation_id, '运费模板', '', '', '/operation/deliverGoods/freightSet', '', 'C', 42, 1, 0, '', 0, NOW(), NOW());

-- 维护子菜单
INSERT INTO eb_system_menu (pid, menu_name, controller, action, path, icon, menu_type, sort, is_show, is_del, header, is_frame, create_time, update_time) VALUES
(@maintain_id, '开发配置', '', '', '/maintain/devconfiguration', '', 'C', 10, 1, 0, '', 0, NOW(), NOW()),
(@maintain_id, '配置分类', '', '', '/maintain/devconfiguration/configCategory', '', 'C', 11, 1, 0, '', 0, NOW(), NOW()),
(@maintain_id, '组合数据', '', '', '/maintain/devconfiguration/combineddata', '', 'C', 12, 1, 0, '', 0, NOW(), NOW()),
(@maintain_id, '表单配置', '', '', '/maintain/devconfiguration/formConfig', '', 'C', 13, 1, 0, '', 0, NOW(), NOW()),
(@maintain_id, '物流设置', '', '', '/maintain/logistics', '', 'C', 20, 1, 0, '', 0, NOW(), NOW()),
(@maintain_id, '城市数据', '', '', '/maintain/logistics/cityList', '', 'C', 21, 1, 0, '', 0, NOW(), NOW()),
(@maintain_id, '物流公司', '', '', '/maintain/logistics/companyList', '', 'C', 22, 1, 0, '', 0, NOW(), NOW()),
(@maintain_id, '素材管理', '', '', '/maintain/picture', '', 'C', 30, 1, 0, '', 0, NOW(), NOW()),
(@maintain_id, '缓存清除', '', '', '/maintain/clearCache', '', 'C', 40, 1, 0, '', 0, NOW(), NOW()),
(@maintain_id, '定时任务管理', '', '', '/maintain/schedule', '', 'C', 50, 1, 0, '', 0, NOW(), NOW()),
(@maintain_id, '定时任务', '', '', '/maintain/schedule/list', '', 'C', 51, 1, 0, '', 0, NOW(), NOW()),
(@maintain_id, '定时任务日志', '', '', '/maintain/schedule/logList', '', 'C', 52, 1, 0, '', 0, NOW(), NOW());

-- 移动端子菜单
INSERT INTO eb_system_menu (pid, menu_name, controller, action, path, icon, menu_type, sort, is_show, is_del, header, is_frame, create_time, update_time) VALUES
(@mobile_id, '订单核销', '', '', '/javaMobile/orderCancellation', '', 'C', 10, 1, 0, '', 0, NOW(), NOW()),
(@mobile_id, '订单统计', '', '', '/javaMobile/orderStatistics', '', 'C', 20, 1, 0, '', 0, NOW(), NOW());
