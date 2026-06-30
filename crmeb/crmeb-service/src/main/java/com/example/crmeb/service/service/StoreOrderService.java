package com.example.crmeb.service.service;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.service.IService;
import com.example.crmeb.common.model.order.StoreOrder;
import com.example.crmeb.common.request.PageParamRequest;

public interface StoreOrderService extends IService<StoreOrder> {

    IPage<StoreOrder> getAdminList(PageParamRequest request);

    StoreOrder getByOrderId(String orderId);
}
