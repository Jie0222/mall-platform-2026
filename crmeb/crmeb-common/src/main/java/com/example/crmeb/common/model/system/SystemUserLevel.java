package com.example.crmeb.common.model.system;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.util.Date;

/**
 * 用户等级表
 */
@Data
@TableName("eb_system_user_level")
public class SystemUserLevel {

    @TableId(type = IdType.AUTO)
    private Integer id;

    private String name;

    private Integer integral;

    private String image;

    private String icon;

    private String background;

    private Integer discount;

    private Date createTime;

    private Date updateTime;

    private Boolean isDel;

    /** 是否显示 */
    private Boolean isShow;

    private Integer grade;
}
