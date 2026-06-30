package com.example.crmeb.common.model.finance;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.util.Date;

/**
 * 推广分销表
 */
@Data
@TableName("eb_retail_shop")
public class RetailShop {

    @TableId(type = IdType.AUTO)
    private Integer id;

    private Integer uid;

    private Integer spreadUid;

    private Integer spreadCount;

    private Date createTime;

    private Date updateTime;

    private Boolean isDel;

    private Boolean status;
}
