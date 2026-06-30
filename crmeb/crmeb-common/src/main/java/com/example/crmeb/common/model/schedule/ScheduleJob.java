package com.example.crmeb.common.model.schedule;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.util.Date;

/**
 * 定时任务表
 */
@Data
@TableName("eb_schedule_job")
public class ScheduleJob {

    @TableId(type = IdType.AUTO)
    private Integer id;

    private String beanName;

    private String methodName;

    private String params;

    private String cronExpression;

    private Boolean status;

    private String remark;

    private Date createTime;

    private Date updateTime;

    private Boolean isDel;
}
