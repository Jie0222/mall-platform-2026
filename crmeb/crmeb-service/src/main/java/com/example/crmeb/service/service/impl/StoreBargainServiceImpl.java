package com.example.crmeb.service.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.crmeb.common.exception.BusinessException;
import com.example.crmeb.common.model.bargain.StoreBargain;
import com.example.crmeb.service.mapper.StoreBargainMapper;
import com.example.crmeb.service.service.StoreBargainService;
import org.springframework.stereotype.Service;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.concurrent.ThreadLocalRandom;

@Service
public class StoreBargainServiceImpl extends ServiceImpl<StoreBargainMapper, StoreBargain> implements StoreBargainService {

    @Override
    public BigDecimal calcCutAmount(BigDecimal remainAmount) {
        if (remainAmount.compareTo(BigDecimal.ZERO) <= 0) {
            return BigDecimal.ZERO;
        }
        // 随机比例 1% ~ 15%
        double ratio = 0.01 + ThreadLocalRandom.current().nextDouble() * 0.14;
        BigDecimal cut = remainAmount.multiply(BigDecimal.valueOf(ratio)).setScale(2, RoundingMode.DOWN);

        // 单次上限 100 元
        BigDecimal maxCut = new BigDecimal("100");
        if (cut.compareTo(maxCut) > 0) {
            cut = maxCut;
        }

        // 下限 0.01 元
        BigDecimal minCut = new BigDecimal("0.01");
        if (cut.compareTo(minCut) < 0) {
            cut = minCut;
        }

        // 不能超过剩余金额
        if (cut.compareTo(remainAmount) > 0) {
            cut = remainAmount;
        }

        return cut;
    }

    @Override
    public StoreBargain validateBargain(Integer bargainId) {
        StoreBargain bargain = getById(bargainId);
        if (bargain == null || bargain.getIsDel() != null && bargain.getIsDel()) {
            throw new BusinessException("砍价商品不存在");
        }
        if (bargain.getIsShow() == null || !bargain.getIsShow()) {
            throw new BusinessException("砍价商品已下架");
        }
        if (bargain.getStock() != null && bargain.getStock() <= 0) {
            throw new BusinessException("砍价商品库存不足");
        }
        return bargain;
    }
}