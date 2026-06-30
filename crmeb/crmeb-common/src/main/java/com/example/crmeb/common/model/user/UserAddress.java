package com.example.crmeb.common.model.user;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.util.Date;

/**
 * 用户地址表
 */
@Data
@TableName("eb_user_address")
public class UserAddress {

    @TableId(type = IdType.AUTO)
    private Integer id;

    private Integer uid;

    private String realName;

    private String phone;

    private String province;

    private String city;

    private String district;

    private String detail;

    private String postCode;

    private String longitude;

    private String latitude;

    private Boolean isDefault;

    private Boolean isDel;

    private Date createTime;

    private Date updateTime;
}
