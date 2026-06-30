package com.example.crmeb.common.model.product;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.math.BigDecimal;
import java.util.Date;

/**
 * 商品属性值表
 */
@Data
@TableName("eb_store_product_attr_value")
public class StoreProductAttrValue {

    @TableId(value = "id", type = IdType.AUTO)
    private Integer id;

    private Integer productId;

    private String sku;

    private Integer stock;

    private Integer sales;

    private BigDecimal price;

    private String image;

    private String unique;

    private BigDecimal cost;

    private String barCode;

    private BigDecimal otPrice;

    private BigDecimal weight;

    private BigDecimal volume;

    private BigDecimal brokerPrice;

    private BigDecimal brokerage;

    private Date createTime;

    private Date updateTime;
}
