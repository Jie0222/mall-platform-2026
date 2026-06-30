package com.example.crmeb.common.model.category;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.util.Date;
import java.util.List;

/**
 * 分类表
 */
@Data
@TableName("eb_category")
public class Category {

    @TableId(type = IdType.AUTO)
    private Integer id;

    private Integer pid;

    private String name;

    private String path;

    private Integer sort;

    private Integer level;

    private Integer type;

    private String url;

    private Boolean status;

    private String extras;

    private Date createTime;

    private Date updateTime;

    private Boolean isDel;

    /** 子分类（非数据库字段，用于树形结构） */
    @TableField(exist = false)
    private List<Category> children;
}
