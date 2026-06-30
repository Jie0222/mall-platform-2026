package com.example.crmeb.service.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.crmeb.common.model.system.SystemStore;
import com.example.crmeb.service.mapper.SystemStoreMapper;
import com.example.crmeb.service.service.SystemStoreService;
import org.springframework.stereotype.Service;

/**
 * 系统门店 Service 实现
 */
@Service
public class SystemStoreServiceImpl extends ServiceImpl<SystemStoreMapper, SystemStore> implements SystemStoreService {
}
