package com.example.crmeb.service.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.crmeb.common.model.system.SystemMenu;
import com.example.crmeb.service.mapper.SystemMenuMapper;
import com.example.crmeb.service.service.SystemMenuService;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;

/**
 * 系统菜单 Service 实现
 */
@Service
public class SystemMenuServiceImpl extends ServiceImpl<SystemMenuMapper, SystemMenu> implements SystemMenuService {

    @Override
    public List<SystemMenu> getMenuList(Integer pid) {
        List<SystemMenu> list = lambdaQuery()
                .eq(SystemMenu::getPid, pid)
                .eq(SystemMenu::getIsDel, false)
                .orderByAsc(SystemMenu::getSort)
                .list();
        // 递归构建子菜单树
        for (SystemMenu menu : list) {
            List<SystemMenu> children = getMenuList(menu.getId());
            menu.setChildList(children != null && !children.isEmpty() ? children : new ArrayList<>());
        }
        return list;
    }
}
