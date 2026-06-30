package com.example.crmeb.service.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.crmeb.common.model.user.UserSign;
import com.example.crmeb.service.mapper.UserSignMapper;
import com.example.crmeb.service.service.UserSignService;
import org.springframework.stereotype.Service;

/**
 * 用户签到 Service 实现
 */
@Service
public class UserSignServiceImpl extends ServiceImpl<UserSignMapper, UserSign> implements UserSignService {
}
