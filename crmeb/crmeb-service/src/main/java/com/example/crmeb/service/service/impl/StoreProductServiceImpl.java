package com.example.crmeb.service.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.crmeb.common.model.product.StoreProduct;
import com.example.crmeb.common.request.PageParamRequest;
import com.example.crmeb.service.mapper.StoreProductMapper;
import com.example.crmeb.service.service.StoreProductService;
import org.springframework.stereotype.Service;

@Service
public class StoreProductServiceImpl extends ServiceImpl<StoreProductMapper, StoreProduct> implements StoreProductService {

    @Override
    public IPage<StoreProduct> getAdminList(PageParamRequest request) {
        Page<StoreProduct> page = new Page<>(request.getPage(), request.getLimit());
        LambdaQueryWrapper<StoreProduct> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(StoreProduct::getIsDel, false)
               .orderByDesc(StoreProduct::getSort)
               .orderByDesc(StoreProduct::getId);
        if (request.getKeywords() != null && !request.getKeywords().isEmpty()) {
            wrapper.like(StoreProduct::getStoreName, request.getKeywords());
        }
        return baseMapper.selectPage(page, wrapper);
    }

    @Override
    public IPage<StoreProduct> getFrontList(PageParamRequest request) {
        Page<StoreProduct> page = new Page<>(request.getPage(), request.getLimit());
        LambdaQueryWrapper<StoreProduct> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(StoreProduct::getIsShow, true)
               .eq(StoreProduct::getIsDel, false);
        // 按分类ID列表筛选（一级分类含子分类）
        if (request.getCateIds() != null && !request.getCateIds().isEmpty()) {
            wrapper.and(w -> {
                for (int i = 0; i < request.getCateIds().size(); i++) {
                    String cid = String.valueOf(request.getCateIds().get(i));
                    if (i == 0) {
                        w.eq(StoreProduct::getCateId, cid)
                         .or().likeRight(StoreProduct::getCateId, cid + ",")
                         .or().like(StoreProduct::getCateId, "," + cid + ",")
                         .or().likeLeft(StoreProduct::getCateId, "," + cid);
                    } else {
                        w.or().eq(StoreProduct::getCateId, cid)
                         .or().likeRight(StoreProduct::getCateId, cid + ",")
                         .or().like(StoreProduct::getCateId, "," + cid + ",")
                         .or().likeLeft(StoreProduct::getCateId, "," + cid);
                    }
                }
            });
        } else if (request.getCid() != null) {
            // 单个分类筛选
            String cid = String.valueOf(request.getCid());
            wrapper.and(w -> w.eq(StoreProduct::getCateId, cid)
                              .or().likeRight(StoreProduct::getCateId, cid + ",")
                              .or().like(StoreProduct::getCateId, "," + cid + ",")
                              .or().likeLeft(StoreProduct::getCateId, "," + cid));
        }
        // 关键词搜索
        if (request.getKeywords() != null && !request.getKeywords().isEmpty()) {
            wrapper.and(w -> w.like(StoreProduct::getStoreName, request.getKeywords())
                              .or().like(StoreProduct::getKeyword, request.getKeywords()));
        }
        // 排序
        if ("asc".equalsIgnoreCase(request.getPriceOrder())) {
            wrapper.orderByAsc(StoreProduct::getPrice);
        } else if ("desc".equalsIgnoreCase(request.getPriceOrder())) {
            wrapper.orderByDesc(StoreProduct::getPrice);
        } else if ("asc".equalsIgnoreCase(request.getSalesOrder())) {
            wrapper.orderByAsc(StoreProduct::getSales);
        } else if ("desc".equalsIgnoreCase(request.getSalesOrder())) {
            wrapper.orderByDesc(StoreProduct::getSales);
        } else {
            wrapper.orderByDesc(StoreProduct::getSales);
        }
        return baseMapper.selectPage(page, wrapper);
    }
}
