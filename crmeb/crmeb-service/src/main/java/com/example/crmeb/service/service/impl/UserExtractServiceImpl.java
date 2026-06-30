package com.example.crmeb.service.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.crmeb.common.model.user.UserExtract;
import com.example.crmeb.service.mapper.UserExtractMapper;
import com.example.crmeb.service.service.UserExtractService;
import org.springframework.stereotype.Service;

/**
 * 用户提现 Service 实现
 */
@Service
public class UserExtractServiceImpl extends ServiceImpl<UserExtractMapper, UserExtract> implements UserExtractService {
}
