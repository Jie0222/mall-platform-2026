package com.example.crmeb.common.model.product;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.util.Date;

/**
 * 评论表
 */
@Data
@TableName("eb_store_product_reply")
public class StoreProductReply {

    @TableId(value = "id", type = IdType.AUTO)
    private Integer id;

    private Integer productId;

    private Integer uid;

    private Integer orderId;

    private String nickname;

    private String avatar;

    private String comment;

    private String pics;

    private Integer productScore;

    private Integer serviceScore;

    private Boolean status;

    private Boolean isDel;

    private Date createTime;

    private Date updateTime;
}
