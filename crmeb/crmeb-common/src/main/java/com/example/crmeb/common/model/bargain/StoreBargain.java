package com.example.crmeb.common.model.bargain;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.math.BigDecimal;
import java.util.Date;

/**
 * 砍价表
 */
@Data
@TableName("eb_store_bargain")
public class StoreBargain {

    @TableId(type = IdType.AUTO)
    private Integer id;

    private Integer productId;

    private String title;

    private String image;

    private String images;

    private String info;

    private BigDecimal price;

    private BigDecimal minPrice;

    private Integer bargainNum;

    private Integer peopleNum;

    private String unitName;

    private Integer stock;

    private Integer sales;

    private Integer sort;

    private Date startTime;

    private Date stopTime;

    private Date createTime;

    private Date updateTime;

    private Boolean status;

    private Boolean isDel;

    private Boolean isShow;

    private Integer num;

    private Integer onceNum;
}
