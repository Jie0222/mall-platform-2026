package com.example.crmeb.common.model.system;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.util.Date;

/**
 * 城市表
 */
@Data
@TableName("eb_system_city")
public class SystemCity {

    @TableId(type = IdType.AUTO)
    private Integer id;

    private Integer cityId;

    private Integer level;

    private Integer parentId;

    private String areaCode;

    private String name;

    private String mergerName;

    private Boolean isShow;

    private Date createTime;
}
