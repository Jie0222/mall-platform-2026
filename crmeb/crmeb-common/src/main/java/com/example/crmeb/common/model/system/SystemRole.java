package com.example.crmeb.common.model.system;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.util.Date;

/**
 * 身份管理表
 */
@Data
@TableName("eb_system_role")
public class SystemRole {

    @TableId(type = IdType.AUTO)
    private Integer id;

    private String roleName;

    private String rules;

    private Integer level;

    private Date createTime;

    private Date updateTime;

    private Boolean status;
}
