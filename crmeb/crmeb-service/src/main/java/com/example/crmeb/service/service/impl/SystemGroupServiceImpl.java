package com.example.crmeb.service.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.crmeb.common.model.system.SystemGroup;
import com.example.crmeb.service.mapper.SystemGroupMapper;
import com.example.crmeb.service.service.SystemGroupService;
import org.springframework.stereotype.Service;

/**
 * 系统组合数据 Service 实现
 */
@Service
public class SystemGroupServiceImpl extends ServiceImpl<SystemGroupMapper, SystemGroup> implements SystemGroupService {
}
