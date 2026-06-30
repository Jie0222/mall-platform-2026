package com.example.crmeb.common.model.combination;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.math.BigDecimal;
import java.util.Date;

/**
 * 拼团商品表
 */
@Data
@TableName("eb_store_combination")
public class StoreCombination {

    @TableId(type = IdType.AUTO)
    private Integer id;

    private Integer productId;

    private Integer merId;

    private String image;

    private String images;

    private String title;

    private String attr;

    private Integer people;

    private Integer paying;

    private String info;

    private BigDecimal price;

    private BigDecimal productPrice;

    private BigDecimal postage;

    private Integer sales;

    private Integer stock;

    private Date startTime;

    private Date stopTime;

    private Date createTime;

    private Date updateTime;

    private Boolean isShow;

    private Boolean isDel;

    private String unitName;

    private Integer sort;

    private Integer num;

    private Integer onceNum;

    private Integer virtualSales;
}
