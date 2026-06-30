package com.example.crmeb.service.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.crmeb.common.model.coupon.StoreCoupon;
import com.example.crmeb.service.mapper.StoreCouponMapper;
import com.example.crmeb.service.service.StoreCouponService;
import org.springframework.stereotype.Service;

@Service
public class StoreCouponServiceImpl extends ServiceImpl<StoreCouponMapper, StoreCoupon> implements StoreCouponService {
}
