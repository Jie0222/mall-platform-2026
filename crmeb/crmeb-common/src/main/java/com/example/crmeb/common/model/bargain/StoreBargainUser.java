package com.example.crmeb.common.model.bargain;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.math.BigDecimal;
import java.util.Date;

/**
 * 用户参与砍价表
 */
@Data
@TableName("eb_store_bargain_user")
public class StoreBargainUser {

    @TableId(type = IdType.AUTO)
    private Integer id;

    private Integer bargainId;

    private Integer uid;

    private String orderId;

    private BigDecimal price;

    private BigDecimal minPrice;

    private BigDecimal bargainedPrice;

    private Integer status;

    private Boolean isDel;

    private Date createTime;

    private Date updateTime;
}
