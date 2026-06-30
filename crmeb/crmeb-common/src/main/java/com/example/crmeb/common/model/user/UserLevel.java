package com.example.crmeb.common.model.user;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.util.Date;

/**
 * 用户等级记录表
 */
@Data
@TableName("eb_user_level")
public class UserLevel {

    @TableId(type = IdType.AUTO)
    private Integer id;

    private Integer uid;

    private Integer levelId;

    private Date createTime;

    private Date updateTime;

    private Boolean isDel;
}
