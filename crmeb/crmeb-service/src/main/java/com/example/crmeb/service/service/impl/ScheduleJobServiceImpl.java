package com.example.crmeb.service.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.crmeb.common.model.schedule.ScheduleJob;
import com.example.crmeb.service.mapper.ScheduleJobMapper;
import com.example.crmeb.service.service.ScheduleJobService;
import org.springframework.stereotype.Service;

@Service
public class ScheduleJobServiceImpl extends ServiceImpl<ScheduleJobMapper, ScheduleJob> implements ScheduleJobService {
}
