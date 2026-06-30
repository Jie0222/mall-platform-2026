package com.example.crmeb.common.model.copyright;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.util.Date;

/**
 * 版权信息表
 */
@Data
@TableName("eb_copyright")
public class Copyright {

    @TableId(type = IdType.AUTO)
    private Integer id;

    private String name;

    private String value;

    private Date createTime;

    private Date updateTime;

    private Boolean isDel;
}
