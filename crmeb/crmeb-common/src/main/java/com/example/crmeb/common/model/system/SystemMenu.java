package com.example.crmeb.common.model.system;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.util.Date;
import java.util.List;

/**
 * 系统菜单表
 */
@Data
@TableName("eb_system_menu")
public class SystemMenu {

    @TableId(type = IdType.AUTO)
    private Integer id;

    private Integer pid;

    private String menuName;

    private String controller;

    private String action;

    private String path;

    private String icon;

    private String menuType;

    private Integer sort;

    private Boolean isShow;

    private Boolean isDel;

    private String header;

    private Boolean isFrame;

    private Date createTime;

    private Date updateTime;

    /** 子菜单列表（非数据库字段） */
    @TableField(exist = false)
    private List<SystemMenu> childList;
}
