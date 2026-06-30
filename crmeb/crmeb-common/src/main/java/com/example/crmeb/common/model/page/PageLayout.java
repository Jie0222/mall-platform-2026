package com.example.crmeb.common.model.page;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.util.Date;

/**
 * 页面布局表
 */
@Data
@TableName("eb_page_layout")
public class PageLayout {

    @TableId(type = IdType.AUTO)
    private Integer id;

    private String name;

    private String value;

    private Boolean status;

    private Date createTime;

    private Date updateTime;

    private Boolean isDel;
}
