package com.example.crmeb.common.model.system;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.util.Date;

/**
 * 门店店员表
 */
@Data
@TableName("eb_system_store_staff")
public class SystemStoreStaff {

    @TableId(type = IdType.AUTO)
    private Integer id;

    private Integer uid;

    private Integer storeId;

    private String staffName;

    private String phone;

    private Boolean status;

    private Date createTime;

    private Date updateTime;

    private Boolean isDel;
}
