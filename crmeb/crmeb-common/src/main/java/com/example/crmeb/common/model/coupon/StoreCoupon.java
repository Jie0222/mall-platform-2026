package com.example.crmeb.common.model.coupon;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.math.BigDecimal;
import java.util.Date;

/**
 * 优惠券表
 */
@Data
@TableName("eb_store_coupon")
public class StoreCoupon {

    @TableId(value = "id", type = IdType.AUTO)
    private Integer id;

    private String title;

    private BigDecimal couponPrice;

    private BigDecimal useMinPrice;

    private Integer couponType;

    private Integer type;

    private String productId;

    private String category;

    private Date startTime;

    private Date endTime;

    private Date createTime;

    private Date updateTime;

    private Boolean status;

    private Integer sort;

    private Boolean isDel;

    private Integer receiveType;

    private Integer receiveNum;

    private Boolean isPermanent;

    private Integer isFull;

    private Integer discount;
}
