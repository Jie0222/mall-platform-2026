package com.example.crmeb.common.model.order;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.util.Date;

/**
 * 订单操作记录表
 */
@Data
@TableName("eb_store_order_status")
public class StoreOrderStatus {

    @TableId(value = "id", type = IdType.AUTO)
    private Integer id;

    private String orderId;

    private String changeType;

    private String changeMessage;

    private Date changeTime;

    private Integer oid;
}
