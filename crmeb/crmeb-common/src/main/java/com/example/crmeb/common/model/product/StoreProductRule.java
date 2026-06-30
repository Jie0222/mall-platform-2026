package com.example.crmeb.common.model.product;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.util.Date;

/**
 * 商品规则值（规格）表
 */
@Data
@TableName("eb_store_product_rule")
public class StoreProductRule {

    @TableId(value = "id", type = IdType.AUTO)
    private Integer id;

    private String ruleName;

    private String ruleValue;

    private Date createTime;

    private Date updateTime;
}
