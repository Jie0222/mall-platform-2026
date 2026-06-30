package com.example.crmeb.service.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.crmeb.common.model.product.StoreProductRelation;
import com.example.crmeb.service.mapper.StoreProductRelationMapper;
import com.example.crmeb.service.service.StoreProductRelationService;
import org.springframework.stereotype.Service;

@Service
public class StoreProductRelationServiceImpl extends ServiceImpl<StoreProductRelationMapper, StoreProductRelation> implements StoreProductRelationService {
}
