package com.example.crmeb.common.model.express;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.math.BigDecimal;
import java.util.Date;

/**
 * 运费模板区域表
 */
@Data
@TableName("eb_shipping_templates_region")
public class ShippingTemplatesRegion {

    @TableId(type = IdType.AUTO)
    private Integer id;

    private Integer provinceId;

    private Integer tempId;

    private Integer cityId;

    private Integer first;

    private BigDecimal firstPrice;

    private Integer continueNumber;

    private BigDecimal continuePrice;

    private Integer type;

    private String uniqid;

    private Date createTime;

    private Date updateTime;
}
