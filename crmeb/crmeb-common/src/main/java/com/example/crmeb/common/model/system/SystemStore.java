package com.example.crmeb.common.model.system;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.util.Date;

/**
 * 门店自提
 */
@Data
@TableName("eb_system_store")
public class SystemStore {

    @TableId(type = IdType.AUTO)
    private Integer id;

    private String name;

    private String phone;

    private String address;

    private String detailedAddress;

    private String image;

    private String latitude;

    private String longitude;

    private String validTime;

    private String businessTime;

    private Boolean status;

    private Date createTime;

    private Date updateTime;

    private Boolean isDel;

    private Boolean isShow;
}
