package com.example.crmeb.service.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.crmeb.common.model.system.SystemConfig;
import com.example.crmeb.service.mapper.SystemConfigMapper;
import com.example.crmeb.service.service.SystemConfigService;
import org.springframework.stereotype.Service;

/**
 * 系统配置 Service 实现
 */
@Service
public class SystemConfigServiceImpl extends ServiceImpl<SystemConfigMapper, SystemConfig> implements SystemConfigService {

    @Override
    public String getConfigValue(String key) {
        SystemConfig config = lambdaQuery().eq(SystemConfig::getMenuName, key).one();
        return config != null ? config.getValue() : null;
    }

    @Override
    public boolean saveConfig(String key, String value) {
        SystemConfig config = lambdaQuery().eq(SystemConfig::getMenuName, key).one();
        if (config != null) {
            config.setValue(value);
            return updateById(config);
        }
        return false;
    }
}
