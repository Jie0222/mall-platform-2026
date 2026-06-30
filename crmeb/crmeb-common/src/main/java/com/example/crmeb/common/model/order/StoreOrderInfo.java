package com.example.crmeb.common.model.order;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.math.BigDecimal;
import java.util.Date;

/**
 * 订单购物详情表
 */
@Data
@TableName("eb_store_order_info")
public class StoreOrderInfo {

    @TableId(value = "id", type = IdType.AUTO)
    private Integer id;

    private String orderId;

    private Integer productId;

    private String sku;

    private Integer cartNum;

    private BigDecimal truePrice;

    private BigDecimal totalPrice;

    private Date createTime;

    private Date updateTime;
}
