package com.example.crmeb.service.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.crmeb.common.model.system.SystemAttachment;
import com.example.crmeb.service.mapper.SystemAttachmentMapper;
import com.example.crmeb.service.service.SystemAttachmentService;
import org.springframework.stereotype.Service;

/**
 * 系统附件 Service 实现
 */
@Service
public class SystemAttachmentServiceImpl extends ServiceImpl<SystemAttachmentMapper, SystemAttachment> implements SystemAttachmentService {
}
