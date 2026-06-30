package com.example.crmeb.service.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.example.crmeb.common.model.system.SystemMenu;

import java.util.List;

/**
 * 系统菜单 Service 接口
 */
public interface SystemMenuService extends IService<SystemMenu> {

    /**
     * 根据父级 id 获取菜单列表
     * @param pid 父级 id
     * @return List
     */
    List<SystemMenu> getMenuList(Integer pid);
}
