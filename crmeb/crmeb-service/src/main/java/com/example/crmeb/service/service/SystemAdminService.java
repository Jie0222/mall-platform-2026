package com.example.crmeb.service.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.example.crmeb.common.model.system.SystemAdmin;

/**
 * 后台管理员 Service 接口
 */
public interface SystemAdminService extends IService<SystemAdmin> {

    /**
     * 根据账号查询管理员
     * @param account 账号
     * @return SystemAdmin
     */
    SystemAdmin selectByAccount(String account);
}
