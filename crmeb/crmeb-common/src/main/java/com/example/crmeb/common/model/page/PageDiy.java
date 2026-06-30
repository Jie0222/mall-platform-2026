package com.example.crmeb.common.model.page;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.util.Date;

/**
 * 页面DIY表
 */
@Data
@TableName("eb_page_diy")
public class PageDiy {

    @TableId(type = IdType.AUTO)
    private Integer id;

    private String name;

    private String value;

    private Integer type;

    private Boolean status;

    private Date createTime;

    private Date updateTime;

    private Boolean isDel;
}
