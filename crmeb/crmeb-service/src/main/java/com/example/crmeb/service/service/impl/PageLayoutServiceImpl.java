package com.example.crmeb.service.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.crmeb.common.model.page.PageLayout;
import com.example.crmeb.service.mapper.PageLayoutMapper;
import com.example.crmeb.service.service.PageLayoutService;
import org.springframework.stereotype.Service;

@Service
public class PageLayoutServiceImpl extends ServiceImpl<PageLayoutMapper, PageLayout> implements PageLayoutService {
}
