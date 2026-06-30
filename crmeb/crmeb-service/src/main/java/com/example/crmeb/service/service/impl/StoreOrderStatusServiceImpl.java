package com.example.crmeb.service.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.crmeb.common.model.order.StoreOrderStatus;
import com.example.crmeb.service.mapper.StoreOrderStatusMapper;
import com.example.crmeb.service.service.StoreOrderStatusService;
import org.springframework.stereotype.Service;

@Service
public class StoreOrderStatusServiceImpl extends ServiceImpl<StoreOrderStatusMapper, StoreOrderStatus> implements StoreOrderStatusService {
}
