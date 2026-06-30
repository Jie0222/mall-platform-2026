package com.example.crmeb.common.model.express;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.util.Date;

/**
 * 快递公司表
 */
@Data
@TableName("eb_express")
public class Express {

    @TableId(type = IdType.AUTO)
    private Integer id;

    private String code;

    private String name;

    private Integer partnerId;

    private String partnerKey;

    private Integer type;

    private Boolean status;

    private Boolean isShow;

    private Date createTime;

    private Date updateTime;

    private Boolean isDel;

    private Integer sort;
}
