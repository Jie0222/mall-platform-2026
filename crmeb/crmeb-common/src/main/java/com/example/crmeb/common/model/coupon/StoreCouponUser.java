package com.example.crmeb.common.model.coupon;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.math.BigDecimal;
import java.util.Date;

/**
 * 优惠券记录表
 */
@Data
@TableName("eb_store_coupon_user")
public class StoreCouponUser {

    @TableId(value = "id", type = IdType.AUTO)
    private Integer id;

    private Integer couponId;

    private Integer uid;

    private String name;

    private BigDecimal money;

    private BigDecimal minPrice;

    private Date startTime;

    private Date endTime;

    private Integer status;

    private Date useTime;

    private Date createTime;

    private Date updateTime;

    private Boolean isDel;

    private Integer couponType;

    private Integer source;
}
