package com.example.crmeb.service.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.crmeb.common.model.system.SystemRole;
import com.example.crmeb.service.mapper.SystemRoleMapper;
import com.example.crmeb.service.service.SystemRoleService;
import org.springframework.stereotype.Service;

/**
 * 系统角色 Service 实现
 */
@Service
public class SystemRoleServiceImpl extends ServiceImpl<SystemRoleMapper, SystemRole> implements SystemRoleService {
}
