package com.example.crmeb.common.model.user;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.util.Date;

/**
 * 用户分组表
 */
@Data
@TableName("eb_user_group")
public class UserGroup {

    @TableId(type = IdType.AUTO)
    private Integer id;

    private String groupName;

    private Date createTime;

    private Date updateTime;
}
