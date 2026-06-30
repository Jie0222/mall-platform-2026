package com.example.crmeb.service.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.crmeb.common.model.activitystyle.ActivityStyle;
import com.example.crmeb.service.mapper.ActivityStyleMapper;
import com.example.crmeb.service.service.ActivityStyleService;
import org.springframework.stereotype.Service;

@Service
public class ActivityStyleServiceImpl extends ServiceImpl<ActivityStyleMapper, ActivityStyle> implements ActivityStyleService {
}
