package com.example.crmeb.common.model.activitystyle;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.util.Date;

/**
 * 活动样式表
 */
@Data
@TableName("eb_activity_style")
public class ActivityStyle {

    @TableId(type = IdType.AUTO)
    private Integer id;

    private String name;

    private Boolean status;

    private String picUrl;

    private Date createTime;

    private Date updateTime;

    private Boolean isDel;
}
