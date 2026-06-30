package com.example.crmeb.service.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.crmeb.common.model.system.SystemUserLevel;
import com.example.crmeb.service.mapper.SystemUserLevelMapper;
import com.example.crmeb.service.service.SystemUserLevelService;
import org.springframework.stereotype.Service;

/**
 * 系统用户等级 Service 实现
 */
@Service
public class SystemUserLevelServiceImpl extends ServiceImpl<SystemUserLevelMapper, SystemUserLevel> implements SystemUserLevelService {
}
