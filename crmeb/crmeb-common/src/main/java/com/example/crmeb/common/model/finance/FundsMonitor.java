package com.example.crmeb.common.model.finance;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.math.BigDecimal;
import java.util.Date;

/**
 * 资金监控表
 */
@Data
@TableName("eb_funds_monitor")
public class FundsMonitor {

    @TableId(type = IdType.AUTO)
    private Integer id;

    private Date createTime;

    private Date updateTime;

    private Integer type;

    private BigDecimal price;

    private BigDecimal income;

    private BigDecimal pay;

    private Integer status;

    private String mark;

    private Boolean isDel;
}
