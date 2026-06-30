package com.example.crmeb.service.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.crmeb.common.model.user.UserLevel;
import com.example.crmeb.service.mapper.UserLevelMapper;
import com.example.crmeb.service.service.UserLevelService;
import org.springframework.stereotype.Service;

/**
 * 用户等级 Service 实现
 */
@Service
public class UserLevelServiceImpl extends ServiceImpl<UserLevelMapper, UserLevel> implements UserLevelService {
}
