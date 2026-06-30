package com.example.crmeb.common.model.system;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.util.Date;

/**
 * 组合数据表
 */
@Data
@TableName("eb_system_group")
public class SystemGroup {

    @TableId(type = IdType.AUTO)
    private Integer id;

    private String name;

    private String info;

    private String configName;

    private Date createTime;

    private Date updateTime;
}
