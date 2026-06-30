package com.example.crmeb.service.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.crmeb.common.model.express.Express;
import com.example.crmeb.service.mapper.ExpressMapper;
import com.example.crmeb.service.service.ExpressService;
import org.springframework.stereotype.Service;

@Service
public class ExpressServiceImpl extends ServiceImpl<ExpressMapper, Express> implements ExpressService {
}
