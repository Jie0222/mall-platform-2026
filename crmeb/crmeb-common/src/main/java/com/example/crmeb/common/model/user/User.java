package com.example.crmeb.common.model.user;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.math.BigDecimal;
import java.util.Date;

/**
 * 用户表
 */
@Data
@TableName("eb_user")
public class User {

    @TableId(value = "uid", type = IdType.AUTO)
    private Integer uid;

    private String account;

    private String pwd;

    private String realName;

    private String birthday;

    private String cardId;

    private String mark;

    private Integer groupId;

    private String tagId;

    private String nickname;

    private String avatar;

    private String phone;

    private Integer sex;

    private String addIp;

    private String lastIp;

    private BigDecimal nowMoney;

    private BigDecimal brokeragePrice;

    private Integer integral;

    private Integer experience;

    private Integer signNum;

    private Boolean status;

    private Integer level;

    private Integer spreadUid;

    private Date spreadTime;

    private String userType;

    private Boolean isPromoter;

    private Integer payCount;

    private Integer spreadCount;

    private String addres;

    private Integer adminid;

    private String loginType;

    private Date updateTime;

    private Date createTime;

    private Date lastLoginTime;
}
