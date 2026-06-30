package com.example.crmeb.common.model.system;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.util.Date;

/**
 * 表单模板
 */
@Data
@TableName("eb_system_form_temp")
public class SystemFormTemp {

    @TableId(type = IdType.AUTO)
    private Integer id;

    private String name;

    private String info;

    private String content;

    private Date createTime;

    private Date updateTime;
}
