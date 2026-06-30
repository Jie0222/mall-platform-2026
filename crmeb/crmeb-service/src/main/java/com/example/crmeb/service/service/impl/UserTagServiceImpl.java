package com.example.crmeb.service.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.crmeb.common.model.user.UserTag;
import com.example.crmeb.service.mapper.UserTagMapper;
import com.example.crmeb.service.service.UserTagService;
import org.springframework.stereotype.Service;

/**
 * 用户标签 Service 实现
 */
@Service
public class UserTagServiceImpl extends ServiceImpl<UserTagMapper, UserTag> implements UserTagService {
}
