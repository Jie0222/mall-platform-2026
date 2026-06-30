package com.example.crmeb.service.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.crmeb.common.model.order.StoreOrderInfo;
import com.example.crmeb.service.mapper.StoreOrderInfoMapper;
import com.example.crmeb.service.service.StoreOrderInfoService;
import org.springframework.stereotype.Service;

@Service
public class StoreOrderInfoServiceImpl extends ServiceImpl<StoreOrderInfoMapper, StoreOrderInfo> implements StoreOrderInfoService {
}
