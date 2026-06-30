package com.example.crmeb.service.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.crmeb.common.model.system.SystemCity;
import com.example.crmeb.service.mapper.SystemCityMapper;
import com.example.crmeb.service.service.SystemCityService;
import org.springframework.stereotype.Service;

/**
 * 系统城市 Service 实现
 */
@Service
public class SystemCityServiceImpl extends ServiceImpl<SystemCityMapper, SystemCity> implements SystemCityService {
}
