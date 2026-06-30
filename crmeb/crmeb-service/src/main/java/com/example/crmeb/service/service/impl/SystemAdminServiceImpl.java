package com.example.crmeb.service.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.crmeb.common.model.system.SystemAdmin;
import com.example.crmeb.service.mapper.SystemAdminMapper;
import com.example.crmeb.service.service.SystemAdminService;
import org.springframework.stereotype.Service;

/**
 * 后台管理员 Service 实现
 */
@Service
public class SystemAdminServiceImpl extends ServiceImpl<SystemAdminMapper, SystemAdmin> implements SystemAdminService {

    @Override
    public SystemAdmin selectByAccount(String account) {
        return lambdaQuery().eq(SystemAdmin::getAccount, account).one();
    }
}
