package com.example.crmeb.common.model.user;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.math.BigDecimal;
import java.util.Date;

/**
 * 用户提现表
 */
@Data
@TableName("eb_user_extract")
public class UserExtract {

    @TableId(type = IdType.AUTO)
    private Integer id;

    private Integer uid;

    private String name;

    private String bankName;

    private String bankCode;

    private BigDecimal extractPrice;

    private String mark;

    private BigDecimal balance;

    private String failMsg;

    private Integer status;

    private Date createTime;

    private Date updateTime;

    private Boolean isDel;
}
