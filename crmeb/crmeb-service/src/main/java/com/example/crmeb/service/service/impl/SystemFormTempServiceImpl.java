package com.example.crmeb.service.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.crmeb.common.model.system.SystemFormTemp;
import com.example.crmeb.service.mapper.SystemFormTempMapper;
import com.example.crmeb.service.service.SystemFormTempService;
import org.springframework.stereotype.Service;

/**
 * 系统表单模板 Service 实现
 */
@Service
public class SystemFormTempServiceImpl extends ServiceImpl<SystemFormTempMapper, SystemFormTemp> implements SystemFormTempService {
}
