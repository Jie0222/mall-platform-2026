package com.example.crmeb.common.model.express;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.util.Date;

/**
 * 运费模板表
 */
@Data
@TableName("eb_shipping_templates")
public class ShippingTemplates {

    @TableId(type = IdType.AUTO)
    private Integer id;

    private String name;

    private Integer type;

    private Integer appId;

    private Date createTime;

    private Date updateTime;

    private Boolean isDel;

    private Integer sort;

    private String regionInfo;

    private String freeInfo;

    private Boolean appoint;

    private Integer appointTime;

    private String dataVal;
}
