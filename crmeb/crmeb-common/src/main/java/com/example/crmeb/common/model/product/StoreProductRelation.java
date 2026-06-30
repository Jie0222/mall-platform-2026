package com.example.crmeb.common.model.product;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.util.Date;

/**
 * 商品点赞和收藏表
 */
@Data
@TableName("eb_store_product_relation")
public class StoreProductRelation {

    @TableId(value = "id", type = IdType.AUTO)
    private Integer id;

    private Integer uid;

    private Integer productId;

    private String type;

    private String category;

    private Date createTime;

    private Date updateTime;
}
