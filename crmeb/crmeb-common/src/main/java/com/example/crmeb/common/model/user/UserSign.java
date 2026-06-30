package com.example.crmeb.common.model.user;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.util.Date;

/**
 * 签到记录表
 */
@Data
@TableName("eb_user_sign")
public class UserSign {

    @TableId(type = IdType.AUTO)
    private Integer id;

    private Integer uid;

    private String title;

    private Integer number;

    private Integer balance;

    private Date createTime;

    private Date updateTime;
}
