package com.example.crmeb.service.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.crmeb.common.model.copyright.Copyright;
import com.example.crmeb.service.mapper.CopyrightMapper;
import com.example.crmeb.service.service.CopyrightService;
import org.springframework.stereotype.Service;

@Service
public class CopyrightServiceImpl extends ServiceImpl<CopyrightMapper, Copyright> implements CopyrightService {
}
