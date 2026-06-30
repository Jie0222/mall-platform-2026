package com.example.crmeb.common.model.system;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.util.Date;

/**
 * 配置表
 */
@Data
@TableName("eb_system_config")
public class SystemConfig {

    @TableId(type = IdType.AUTO)
    private Integer id;

    private String menuName;

    private String label;

    private String value;

    private String type;

    private String inputType;

    private String parameter;

    private Integer sort;

    private Boolean status;

    private Date createTime;

    private Date updateTime;
}
