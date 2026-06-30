package com.example.crmeb.common.model.cart;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.math.BigDecimal;
import java.util.Date;

/**
 * 购物车表
 */
@Data
@TableName("eb_store_cart")
public class StoreCart {

    @TableId(value = "id", type = IdType.AUTO)
    private Integer id;

    private Integer uid;

    private String type;

    private Integer productId;

    private Integer skuId;

    private Integer cartNum;

    private BigDecimal cartPrice;

    private Integer combinationId;

    private Integer seckillId;

    private Integer bargainId;

    private String userInfo;

    private Boolean isPay;

    private Boolean isDel;

    private Boolean isNew;

    private Date createTime;

    private Date updateTime;
}
