package com.example.crmeb.common.model.system;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.util.Date;

/**
 * 附件管理表
 */
@Data
@TableName("eb_system_attachment")
public class SystemAttachment {

    @TableId(type = IdType.AUTO)
    private Integer id;

    private String name;

    private String url;

    private Integer pid;

    private Date createTime;
}
