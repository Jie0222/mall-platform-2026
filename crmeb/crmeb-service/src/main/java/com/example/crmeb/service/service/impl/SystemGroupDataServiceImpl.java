package com.example.crmeb.service.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.crmeb.common.model.system.SystemGroupData;
import com.example.crmeb.service.mapper.SystemGroupDataMapper;
import com.example.crmeb.service.service.SystemGroupDataService;
import org.springframework.stereotype.Service;

/**
 * 系统组合数据详情 Service 实现
 */
@Service
public class SystemGroupDataServiceImpl extends ServiceImpl<SystemGroupDataMapper, SystemGroupData> implements SystemGroupDataService {
}
