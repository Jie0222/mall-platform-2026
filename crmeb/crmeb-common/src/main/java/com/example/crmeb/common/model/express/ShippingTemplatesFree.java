package com.example.crmeb.common.model.express;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.math.BigDecimal;
import java.util.Date;

/**
 * 运费模板免费区域表
 */
@Data
@TableName("eb_shipping_templates_free")
public class ShippingTemplatesFree {

    @TableId(type = IdType.AUTO)
    private Integer id;

    private Integer provinceId;

    private Integer tempId;

    private Integer cityId;

    private Integer number;

    private BigDecimal price;

    private Integer type;

    private String uniqid;

    private Date createTime;

    private Date updateTime;
}
