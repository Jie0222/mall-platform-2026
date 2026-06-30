package com.example.crmeb.common.model.system;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.util.Date;

/**
 * 通知设置表
 */
@Data
@TableName("eb_system_notification")
public class SystemNotification {

    @TableId(type = IdType.AUTO)
    private Integer id;

    private String mark;

    private String name;

    private String title;

    private String template;

    private Integer type;

    private Boolean status;

    private Date createTime;

    private Date updateTime;
}
