package com.example.crmeb.common.model.bargain;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.math.BigDecimal;
import java.util.Date;

/**
 * 砍价帮砍记录表
 */
@Data
@TableName("eb_store_bargain_user_help")
public class StoreBargainUserHelp {

    @TableId(type = IdType.AUTO)
    private Integer id;

    /** 关联的砍价用户记录ID */
    private Integer bargainUserId;

    /** 帮砍用户ID（发起人自己的第一刀时 uid 与 bargainUser.uid 相同） */
    private Integer uid;

    /** 本次砍掉金额 */
    private BigDecimal cutPrice;

    /** 是否为发起人自己砍的第一刀 */
    private Boolean isInitiator;

    private Date createTime;
}