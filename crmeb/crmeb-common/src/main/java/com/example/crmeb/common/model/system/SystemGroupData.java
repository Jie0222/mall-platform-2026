package com.example.crmeb.common.model.system;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.util.Date;

/**
 * 组合数据详情表
 */
@Data
@TableName("eb_system_group_data")
public class SystemGroupData {

    @TableId(type = IdType.AUTO)
    private Integer id;

    private Integer groupId;

    private String name;

    private String info;

    private Boolean status;

    private Integer sort;

    private Date createTime;

    private Date updateTime;
}
