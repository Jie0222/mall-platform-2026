package com.example.crmeb.common.model.user;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.util.Date;

/**
 * 用户收藏表
 */
@Data
@TableName("eb_user_collect")
public class UserCollect {

    @TableId(type = IdType.AUTO)
    private Integer id;

    private Integer uid;

    private Integer productId;

    private Date createTime;
}
