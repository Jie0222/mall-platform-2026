package com.example.crmeb.common.model.article;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.util.Date;

/**
 * 文章管理表
 */
@Data
@TableName("eb_article")
public class Article {

    @TableId(type = IdType.AUTO)
    private Integer id;

    private Integer cid;

    private String title;

    private String author;

    private String imageUrlInput;

    private String content;

    private String synopsis;

    private String shareTitle;

    private String shareSynopsis;

    private Integer visit;

    private Integer sort;

    private String url;

    private Boolean status;

    private Date createTime;

    private Date updateTime;

    private Boolean isDel;

    private Boolean hide;

    private Integer adminId;
}
