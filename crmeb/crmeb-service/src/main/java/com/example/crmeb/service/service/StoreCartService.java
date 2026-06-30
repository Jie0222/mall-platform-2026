package com.example.crmeb.service.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.example.crmeb.common.model.cart.StoreCart;

import java.util.List;
import java.util.Map;

public interface StoreCartService extends IService<StoreCart> {

    List<Map<String, Object>> getUserCart(Integer uid);

    boolean saveCart(StoreCart cart);
}
