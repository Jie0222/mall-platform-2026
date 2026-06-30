package com.example.crmeb.common.model.user;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.math.BigDecimal;
import java.util.Date;

/**
 * 用户账单表
 */
@Data
@TableName("eb_user_bill")
public class UserBill {

    @TableId(type = IdType.AUTO)
    private Integer id;

    private Integer uid;

    private String linkId;

    private Integer pm;

    private String title;

    private String category;

    private String type;

    private BigDecimal number;

    private BigDecimal balance;

    private String mark;

    private Integer status;

    private Date createTime;

    private Date updateTime;
}
