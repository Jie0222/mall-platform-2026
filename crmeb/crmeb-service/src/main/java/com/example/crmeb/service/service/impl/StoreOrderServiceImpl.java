package com.example.crmeb.service.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.crmeb.common.model.order.StoreOrder;
import com.example.crmeb.common.request.PageParamRequest;
import com.example.crmeb.service.mapper.StoreOrderMapper;
import com.example.crmeb.service.service.StoreOrderService;
import org.springframework.stereotype.Service;

@Service
public class StoreOrderServiceImpl extends ServiceImpl<StoreOrderMapper, StoreOrder> implements StoreOrderService {

    @Override
    public IPage<StoreOrder> getAdminList(PageParamRequest request) {
        Page<StoreOrder> page = new Page<>(request.getPage(), request.getLimit());
        LambdaQueryWrapper<StoreOrder> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(StoreOrder::getIsDel, false).orderByDesc(StoreOrder::getId);
        return baseMapper.selectPage(page, wrapper);
    }

    @Override
    public StoreOrder getByOrderId(String orderId) {
        LambdaQueryWrapper<StoreOrder> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(StoreOrder::getOrderId, orderId);
        return baseMapper.selectOne(wrapper);
    }
}
