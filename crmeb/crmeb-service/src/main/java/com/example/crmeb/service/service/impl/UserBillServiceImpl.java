package com.example.crmeb.service.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.crmeb.common.model.user.UserBill;
import com.example.crmeb.service.mapper.UserBillMapper;
import com.example.crmeb.service.service.UserBillService;
import org.springframework.stereotype.Service;

/**
 * 用户账单 Service 实现
 */
@Service
public class UserBillServiceImpl extends ServiceImpl<UserBillMapper, UserBill> implements UserBillService {
}
