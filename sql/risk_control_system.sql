/*
全链路订单智能风控与异常处理系统数据库表结构
*/

-- ----------------------------
-- Table structure for oms_order
-- ----------------------------
DROP TABLE IF EXISTS `oms_order`;
CREATE TABLE `oms_order` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `member_id` bigint(20) DEFAULT NULL COMMENT '会员ID',
  `order_sn` varchar(64) DEFAULT NULL COMMENT '订单编号',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `member_username` varchar(64) DEFAULT NULL COMMENT '会员用户名',
  `total_amount` decimal(10,2) DEFAULT NULL COMMENT '订单总金额',
  `pay_amount` decimal(10,2) DEFAULT NULL COMMENT '实际支付金额',
  `freight_amount` decimal(10,2) DEFAULT NULL COMMENT '运费金额',
  `promotion_amount` decimal(10,2) DEFAULT NULL COMMENT '促销优化金额（促销价、满减、阶梯价）',
  `integration_amount` decimal(10,2) DEFAULT NULL COMMENT '积分抵扣金额',
  `coupon_amount` decimal(10,2) DEFAULT NULL COMMENT '优惠券抵扣金额',
  `discount_amount` decimal(10,2) DEFAULT NULL COMMENT '管理员后台调整金额',
  `pay_type` int(1) DEFAULT NULL COMMENT '支付方式：0->未支付；1->支付宝；2->微信',
  `source_type` int(1) DEFAULT NULL COMMENT '订单来源：0->PC订单；1->app订单',
  `status` int(1) DEFAULT NULL COMMENT '订单状态：0->待付款；1->待发货；2->已发货；3->已完成；4->已关闭；5->无效订单',
  `order_type` int(1) DEFAULT NULL COMMENT '订单类型：0->正常订单；1->秒杀订单',
  `delivery_company` varchar(64) DEFAULT NULL COMMENT '物流公司(配送方式)',
  `delivery_sn` varchar(64) DEFAULT NULL COMMENT '物流单号',
  `auto_confirm_day` int(11) DEFAULT NULL COMMENT '自动确认时间（天）',
  `integral` int(11) DEFAULT NULL COMMENT '可以获得的积分',
  `growth` int(11) DEFAULT NULL COMMENT '可以获得的成长值',
  `bill_type` int(1) DEFAULT NULL COMMENT '发票类型：0->不开发票；1->电子发票；2->纸质发票',
  `bill_header` varchar(255) DEFAULT NULL COMMENT '发票抬头',
  `bill_content` varchar(255) DEFAULT NULL COMMENT '发票内容',
  `bill_receiver_phone` varchar(32) DEFAULT NULL COMMENT '发票收件人电话',
  `bill_receiver_email` varchar(64) DEFAULT NULL COMMENT '发票收件人邮箱',
  `receiver_name` varchar(100) DEFAULT NULL COMMENT '收货人姓名',
  `receiver_phone` varchar(32) DEFAULT NULL COMMENT '收货人电话',
  `receiver_post_code` varchar(32) DEFAULT NULL COMMENT '收货人邮编',
  `receiver_province` varchar(32) DEFAULT NULL COMMENT '省份/直辖市',
  `receiver_city` varchar(32) DEFAULT NULL COMMENT '城市',
  `receiver_region` varchar(32) DEFAULT NULL COMMENT '区',
  `receiver_detail_address` varchar(200) DEFAULT NULL COMMENT '详细地址',
  `note` varchar(500) DEFAULT NULL COMMENT '订单备注',
  `confirm_status` int(1) DEFAULT NULL COMMENT '确认收货状态：0->未确认；1->已确认',
  `delete_status` int(1) DEFAULT '0' COMMENT '删除状态：0->未删除；1->已删除',
  `use_integration` int(11) DEFAULT NULL COMMENT '下单时使用的积分',
  `payment_time` datetime DEFAULT NULL COMMENT '支付时间',
  `delivery_time` datetime DEFAULT NULL COMMENT '发货时间',
  `receive_time` datetime DEFAULT NULL COMMENT '确认收货时间',
  `comment_time` datetime DEFAULT NULL COMMENT '评价时间',
  `modify_time` datetime DEFAULT NULL COMMENT '修改时间',
  `risk_status` int(1) DEFAULT '0' COMMENT '风控状态：0->正常；1->待审核；2->拒绝；3->异常',
  `risk_level` int(1) DEFAULT '0' COMMENT '风控等级：0->无风险；1->低风险；2->中风险；3->高风险',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_order_sn` (`order_sn`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='订单表';

-- ----------------------------
-- Table structure for oms_order_item
-- ----------------------------
DROP TABLE IF EXISTS `oms_order_item`;
CREATE TABLE `oms_order_item` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `order_id` bigint(20) DEFAULT NULL COMMENT '订单ID',
  `order_sn` varchar(64) DEFAULT NULL COMMENT '订单编号',
  `product_id` bigint(20) DEFAULT NULL COMMENT '商品ID',
  `product_pic` varchar(500) DEFAULT NULL COMMENT '商品图片',
  `product_name` varchar(200) DEFAULT NULL COMMENT '商品名称',
  `product_brand` varchar(200) DEFAULT NULL COMMENT '商品品牌',
  `product_sn` varchar(64) DEFAULT NULL COMMENT '商品条码',
  `product_price` decimal(10,2) DEFAULT NULL COMMENT '销售价格',
  `product_quantity` int(11) DEFAULT NULL COMMENT '购买数量',
  `product_sku_id` bigint(20) DEFAULT NULL COMMENT '商品sku编号',
  `product_sku_code` varchar(64) DEFAULT NULL COMMENT '商品sku条码',
  `product_category_id` bigint(20) DEFAULT NULL COMMENT '商品分类ID',
  `sp1` varchar(100) DEFAULT NULL COMMENT '商品的销售属性1',
  `sp2` varchar(100) DEFAULT NULL COMMENT '商品的销售属性2',
  `sp3` varchar(100) DEFAULT NULL COMMENT '商品的销售属性3',
  `product_weight` decimal(10,2) DEFAULT NULL COMMENT '商品重量，单位为kg',
  `promotion_amount` decimal(10,2) DEFAULT NULL COMMENT '商品促销分解金额',
  `coupon_amount` decimal(10,2) DEFAULT NULL COMMENT '商品优惠券分解金额',
  `integration_amount` decimal(10,2) DEFAULT NULL COMMENT '商品积分分解金额',
  `real_amount` decimal(10,2) DEFAULT NULL COMMENT '该商品经过优惠后的分解金额',
  `gift_integration` int(11) DEFAULT NULL COMMENT '购买该商品可获得的积分',
  `gift_growth` int(11) DEFAULT NULL COMMENT '购买该商品可获得的成长值',
  `product_attr` varchar(500) DEFAULT NULL COMMENT '商品销售属性:[{"key":"颜色","value":"颜色"},{"key":"容量","value":"4G"}]',
  PRIMARY KEY (`id`),
  KEY `idx_order_id` (`order_id`),
  KEY `idx_order_sn` (`order_sn`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='订单商品表';

-- ----------------------------
-- Table structure for pms_sku_stock
-- ----------------------------
DROP TABLE IF EXISTS `pms_sku_stock`;
CREATE TABLE `pms_sku_stock` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `product_id` bigint(20) DEFAULT NULL COMMENT '商品ID',
  `sku_code` varchar(64) DEFAULT NULL COMMENT 'sku编码',
  `price` decimal(10,2) DEFAULT NULL COMMENT '价格',
  `stock` int(11) DEFAULT '0' COMMENT '库存',
  `low_stock` int(11) DEFAULT NULL COMMENT '库存预警值',
  `pic` varchar(255) DEFAULT NULL COMMENT '商品图片',
  `sale` int(11) DEFAULT '0' COMMENT '销量',
  `promotion_price` decimal(10,2) DEFAULT NULL COMMENT '促销价格',
  `lock_stock` int(11) DEFAULT '0' COMMENT '锁定库存',
  `sp_data` varchar(1000) DEFAULT NULL COMMENT '商品销售属性，json格式',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_sku_code` (`sku_code`),
  KEY `idx_product_id` (`product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='商品库存表';

-- ----------------------------
-- Table structure for risk_control_rule
-- ----------------------------
DROP TABLE IF EXISTS `risk_control_rule`;
CREATE TABLE `risk_control_rule` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL COMMENT '规则名称',
  `description` varchar(500) DEFAULT NULL COMMENT '规则描述',
  `type` int(1) DEFAULT NULL COMMENT '规则类型：0->高频下单；1->地址异常；2->支付异常；3->设备异常；4->行为异常',
  `threshold` varchar(100) DEFAULT NULL COMMENT '规则阈值',
  `status` int(1) DEFAULT '1' COMMENT '状态：0->禁用；1->启用',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `sort` int(11) DEFAULT '0' COMMENT '排序',
  PRIMARY KEY (`id`),
  KEY `idx_type` (`type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='风控规则表';

-- ----------------------------
-- Table structure for risk_control_log
-- ----------------------------
DROP TABLE IF EXISTS `risk_control_log`;
CREATE TABLE `risk_control_log` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `order_id` bigint(20) DEFAULT NULL COMMENT '订单ID',
  `order_sn` varchar(64) DEFAULT NULL COMMENT '订单编号',
  `member_id` bigint(20) DEFAULT NULL COMMENT '会员ID',
  `risk_level` int(1) DEFAULT '0' COMMENT '风险等级：0->无风险；1->低风险；2->中风险；3->高风险',
  `risk_reason` varchar(500) DEFAULT NULL COMMENT '风险原因',
  `risk_details` text COMMENT '风险详情',
  `check_result` int(1) DEFAULT NULL COMMENT '检查结果：0->通过；1->拦截；2->异常',
  `check_time` datetime DEFAULT NULL COMMENT '检查时间',
  `handle_status` int(1) DEFAULT '0' COMMENT '处理状态：0->未处理；1->已处理',
  `handle_time` datetime DEFAULT NULL COMMENT '处理时间',
  `handle_user` bigint(20) DEFAULT NULL COMMENT '处理人',
  `handle_note` varchar(500) DEFAULT NULL COMMENT '处理备注',
  PRIMARY KEY (`id`),
  KEY `idx_order_id` (`order_id`),
  KEY `idx_order_sn` (`order_sn`),
  KEY `idx_member_id` (`member_id`),
  KEY `idx_check_time` (`check_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='风控日志表';

-- ----------------------------
-- Table structure for exception_order_handle
-- ----------------------------
DROP TABLE IF EXISTS `exception_order_handle`;
CREATE TABLE `exception_order_handle` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `order_id` bigint(20) DEFAULT NULL COMMENT '订单ID',
  `order_sn` varchar(64) DEFAULT NULL COMMENT '订单编号',
  `exception_type` int(1) DEFAULT NULL COMMENT '异常类型：0->高频下单；1->地址异常；2->支付异常；3->设备异常；4->行为异常',
  `risk_level` int(1) DEFAULT '0' COMMENT '风险等级：0->无风险；1->低风险；2->中风险；3->高风险',
  `handle_strategy` int(1) DEFAULT NULL COMMENT '处理策略：0->自动取消；1->人工审核；2->延迟发货',
  `handle_status` int(1) DEFAULT '0' COMMENT '处理状态：0->待处理；1->处理中；2->已处理；3->处理失败',
  `handle_result` varchar(500) DEFAULT NULL COMMENT '处理结果',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `handle_time` datetime DEFAULT NULL COMMENT '处理时间',
  `handle_user` bigint(20) DEFAULT NULL COMMENT '处理人',
  `remark` varchar(500) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`),
  KEY `idx_order_id` (`order_id`),
  KEY `idx_order_sn` (`order_sn`),
  KEY `idx_exception_type` (`exception_type`),
  KEY `idx_handle_strategy` (`handle_strategy`),
  KEY `idx_handle_status` (`handle_status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='异常订单处理表';

-- ----------------------------
-- 初始化风控规则数据
-- ----------------------------
INSERT INTO `risk_control_rule` VALUES ('1', '高频下单检测', '同一用户在短时间内多次下单', '0', '5,600', '1', NOW(), NOW(), '0');
INSERT INTO `risk_control_rule` VALUES ('2', '地址异常检测', '收货地址与常用地址不符', '1', '0.3', '1', NOW(), NOW(), '1');
INSERT INTO `risk_control_rule` VALUES ('3', '支付渠道异常', '同一订单多次更换支付渠道', '2', '3', '1', NOW(), NOW(), '2');
INSERT INTO `risk_control_rule` VALUES ('4', '设备异常检测', '使用新设备或异常设备下单', '3', '0', '1', NOW(), NOW(), '3');
INSERT INTO `risk_control_rule` VALUES ('5', '行为异常检测', '下单行为不符合正常模式', '4', '0', '1', NOW(), NOW(), '4');