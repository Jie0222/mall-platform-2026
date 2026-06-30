package com.example.crmeb.common.model.product;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.util.Date;

/**
 * 商品属性表
 */
@Data
@TableName("eb_store_product_attr")
public class StoreProductAttr {

    @TableId(value = "id", type = IdType.AUTO)
    private Integer id;

    private Integer productId;

    private String attrName;

    private String attrValues;

    private Date createTime;

    private Date updateTime;
}
