package com.example.crmeb.service.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.crmeb.common.model.system.SystemNotification;
import com.example.crmeb.service.mapper.SystemNotificationMapper;
import com.example.crmeb.service.service.SystemNotificationService;
import org.springframework.stereotype.Service;

/**
 * 系统通知 Service 实现
 */
@Service
public class SystemNotificationServiceImpl extends ServiceImpl<SystemNotificationMapper, SystemNotification> implements SystemNotificationService {
}
