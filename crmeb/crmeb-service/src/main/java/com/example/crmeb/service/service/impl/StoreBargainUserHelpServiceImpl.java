package com.example.crmeb.service.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.crmeb.common.model.bargain.StoreBargainUserHelp;
import com.example.crmeb.service.mapper.StoreBargainUserHelpMapper;
import com.example.crmeb.service.service.StoreBargainUserHelpService;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class StoreBargainUserHelpServiceImpl
        extends ServiceImpl<StoreBargainUserHelpMapper, StoreBargainUserHelp>
        implements StoreBargainUserHelpService {

    @Override
    public List<StoreBargainUserHelp> listByBargainUserId(Integer bargainUserId) {
        LambdaQueryWrapper<StoreBargainUserHelp> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(StoreBargainUserHelp::getBargainUserId, bargainUserId)
                .orderByAsc(StoreBargainUserHelp::getCreateTime);
        return list(wrapper);
    }
}