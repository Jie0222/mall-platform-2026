package com.example.crmeb.common.model.product;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.math.BigDecimal;
import java.util.Date;

/**
 * 商品表
 */
@Data
@TableName("eb_store_product")
public class StoreProduct {

    @TableId(value = "id", type = IdType.AUTO)
    private Integer id;

    private Integer merId;

    private String image;

    private String sliderImage;

    private String storeName;

    private String storeInfo;

    private String keyword;

    private String barCode;

    private String cateId;

    private BigDecimal price;

    private BigDecimal vipPrice;

    private BigDecimal otPrice;

    private BigDecimal postage;

    private String unitName;

    private Integer sort;

    private Integer sales;

    private Integer stock;

    private Boolean isShow;

    private Boolean isHot;

    private Boolean isBenefit;

    private Boolean isBest;

    private Boolean isNew;

    private Boolean isPostage;

    private Boolean isDel;

    private BigDecimal giveIntegral;

    private BigDecimal cost;

    private Boolean isSeckill;

    private Boolean isBargain;

    private Boolean isGood;

    private Boolean isSub;

    private Integer ficti;

    private Integer browse;

    private String codePath;

    private String videoLink;

    private Integer tempId;

    private Integer specType;

    private String activity;

    private Integer version;

    private Date createTime;

    private Date updateTime;
}
