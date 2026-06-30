package com.example.crmeb.service.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.crmeb.common.model.user.UserAddress;
import com.example.crmeb.service.mapper.UserAddressMapper;
import com.example.crmeb.service.service.UserAddressService;
import org.springframework.stereotype.Service;

/**
 * 用户地址 Service 实现
 */
@Service
public class UserAddressServiceImpl extends ServiceImpl<UserAddressMapper, UserAddress> implements UserAddressService {
}
