package com.example.crmeb.service.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.crmeb.common.model.coupon.StoreCouponUser;
import com.example.crmeb.service.mapper.StoreCouponUserMapper;
import com.example.crmeb.service.service.StoreCouponUserService;
import org.springframework.stereotype.Service;

@Service
public class StoreCouponUserServiceImpl extends ServiceImpl<StoreCouponUserMapper, StoreCouponUser> implements StoreCouponUserService {
}
