package com.example.crmeb.common.model.user;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.math.BigDecimal;
import java.util.Date;

/**
 * 用户充值表
 */
@Data
@TableName("eb_user_recharge")
public class UserRecharge {

    @TableId(type = IdType.AUTO)
    private Integer id;

    private Integer uid;

    private String orderId;

    private BigDecimal price;

    private BigDecimal paidPrice;

    private BigDecimal refundPrice;

    private Boolean paid;

    private String payType;

    private Date payTime;

    private Date createTime;

    private Date updateTime;

    private Boolean isDel;
}
