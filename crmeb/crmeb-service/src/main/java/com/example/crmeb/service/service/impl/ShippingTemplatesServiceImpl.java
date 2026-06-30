package com.example.crmeb.service.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.crmeb.common.model.express.ShippingTemplates;
import com.example.crmeb.service.mapper.ShippingTemplatesMapper;
import com.example.crmeb.service.service.ShippingTemplatesService;
import org.springframework.stereotype.Service;

@Service
public class ShippingTemplatesServiceImpl extends ServiceImpl<ShippingTemplatesMapper, ShippingTemplates> implements ShippingTemplatesService {
}
