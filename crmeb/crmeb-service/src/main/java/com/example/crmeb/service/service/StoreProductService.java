package com.example.crmeb.service.service;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.service.IService;
import com.example.crmeb.common.model.product.StoreProduct;
import com.example.crmeb.common.request.PageParamRequest;

public interface StoreProductService extends IService<StoreProduct> {

    IPage<StoreProduct> getAdminList(PageParamRequest request);

    IPage<StoreProduct> getFrontList(PageParamRequest request);
}
