package com.example.crmeb.common.model.article;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.util.Date;

/**
 * 文章分类表
 */
@Data
@TableName("eb_article_category")
public class ArticleCategory {

    @TableId(type = IdType.AUTO)
    private Integer id;

    private Integer pid;

    private String title;

    private Boolean status;

    private Date createTime;

    private Date updateTime;

    private Boolean isDel;
}
