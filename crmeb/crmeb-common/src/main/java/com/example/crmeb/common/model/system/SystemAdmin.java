package com.example.crmeb.common.model.system;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.util.Date;

/**
 * 后台管理员表
 */
@Data
@TableName("eb_system_admin")
public class SystemAdmin {

    @TableId(type = IdType.AUTO)
    private Integer id;

    private String account;

    private String pwd;

    private String realName;

    private String roles;

    private String lastIp;

    private Date updateTime;

    private Date createTime;

    private Integer level;

    private Boolean status;

    private Boolean isDel;

    private Integer loginCount;

    private String phone;
}
