package com.example.crmeb.common.model.combination;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.util.Date;

/**
 * 拼团团长表
 */
@Data
@TableName("eb_store_pink")
public class StorePink {

    @TableId(type = IdType.AUTO)
    private Integer id;

    private Integer uid;

    private String orderId;

    private String orderIdKey;

    private Integer productId;

    private Integer combinationId;

    private Integer totalPeople;

    private Integer people;

    private Integer status;

    private Date createTime;

    private Date updateTime;

    private Boolean isDel;

    private Integer kId;

    private Date stopTime;
}
