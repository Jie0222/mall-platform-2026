package com.example.crmeb.common.model.seckill;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.util.Date;

/**
 * 商品秒杀管理表
 */
@Data
@TableName("eb_store_seckill_manger")
public class StoreSeckillManger {

    @TableId(type = IdType.AUTO)
    private Integer id;

    private String name;

    private Date startTime;

    private Date stopTime;

    private Boolean status;

    private Date createTime;

    private Date updateTime;

    private Boolean isDel;

    private Integer sort;
}
