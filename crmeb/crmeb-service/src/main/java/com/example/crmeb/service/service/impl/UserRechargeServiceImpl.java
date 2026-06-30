package com.example.crmeb.service.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.crmeb.common.model.user.UserRecharge;
import com.example.crmeb.service.mapper.UserRechargeMapper;
import com.example.crmeb.service.service.UserRechargeService;
import org.springframework.stereotype.Service;

/**
 * 用户充值 Service 实现
 */
@Service
public class UserRechargeServiceImpl extends ServiceImpl<UserRechargeMapper, UserRecharge> implements UserRechargeService {
}
