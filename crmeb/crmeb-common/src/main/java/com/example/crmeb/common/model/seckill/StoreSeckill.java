package com.example.crmeb.common.model.seckill;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.math.BigDecimal;
import java.util.Date;

/**
 * 商品秒杀产品表
 */
@Data
@TableName("eb_store_seckill")
public class StoreSeckill {

    @TableId(type = IdType.AUTO)
    private Integer id;

    private Integer productId;

    private String images;

    /** 单张图片（非数据库字段，用于前端展示） */
    @TableField(exist = false)
    private String image;

    private String title;

    private String info;

    private BigDecimal price;

    private BigDecimal cost;

    private Integer stock;

    private Integer sales;

    private String unitName;

    private Date startTime;

    private Date stopTime;

    private Date createTime;

    private Date updateTime;

    private Boolean status;

    private Boolean isShow;

    private Boolean isDel;

    private Integer num;

    private Integer onceNum;

    private Integer sort;

    private Integer timeId;
}
