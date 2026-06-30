package com.example.crmeb.common.model.order;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.math.BigDecimal;
import java.util.Date;

/**
 * 订单表
 */
@Data
@TableName("eb_store_order")
public class StoreOrder {

    @TableId(value = "id", type = IdType.AUTO)
    private Integer id;

    private String orderId;

    private Integer uid;

    private String realName;

    private String userPhone;

    private String cartId;

    private Integer totalNum;

    private BigDecimal totalPrice;

    private BigDecimal totalPostage;

    private BigDecimal payPrice;

    private BigDecimal payPostage;

    private BigDecimal deductionPrice;

    private Integer couponId;

    private BigDecimal couponPrice;

    private Boolean paid;

    private Date payTime;

    private String payType;

    private Date createTimestamp;

    private Date createTime;

    private Integer status;

    private Integer refundStatus;

    private String refundReason;

    private String refundReasonWap;

    private String refundReasonWapExplain;

    private Boolean isDel;

    private Integer shippingType;

    private String deliveryName;

    private String deliveryCode;

    private String deliveryId;

    private Date fissTime;

    private Date finshtime;

    private String verifyCode;

    private Integer storeId;

    private String remark;

    private Integer merId;

    private Integer isMerCheck;

    private Integer combinationId;

    private Integer pinkId;

    private BigDecimal cost;

    private Integer isChannel;

    private Integer isSystemDel;

    private String shippingCode;

    private String deliveryType;

    private Date updateTime;

    private Boolean clone;

    private Integer payIntegral;

    private Integer refundIntegral;

    private BigDecimal refundPrice;

    private Date refundReasonTime;

    private String refundReasonWapImg;

    private Boolean isAlipay;

    private Boolean verifyStatus;

    private Date verifyServiceTime;

    private String verifyService;

    private Integer backIntegral;

    private Boolean isRemind;

    private Boolean isRefund;

    private BigDecimal paidPrice;
}
