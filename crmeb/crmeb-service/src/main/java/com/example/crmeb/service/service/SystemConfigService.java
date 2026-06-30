package com.example.crmeb.service.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.example.crmeb.common.model.system.SystemConfig;

/**
 * 系统配置 Service 接口
 */
public interface SystemConfigService extends IService<SystemConfig> {

    /**
     * 根据 key 获取配置值
     * @param key 配置 key
     * @return 配置值
     */
    String getConfigValue(String key);

    /**
     * 保存配置
     * @param key 配置 key
     * @param value 配置值
     * @return 是否保存成功
     */
    boolean saveConfig(String key, String value);
}
