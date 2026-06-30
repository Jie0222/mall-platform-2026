package com.example.crmeb.service.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.example.crmeb.common.model.bargain.StoreBargain;

import java.math.BigDecimal;

public interface StoreBargainService extends IService<StoreBargain> {

    /**
     * 计算单次砍价金额
     * 规则：剩余可砍金额的 1%~15% 随机，上限100元，下限0.01元
     */
    BigDecimal calcCutAmount(BigDecimal remainAmount);

    /**
     * 验证砍价商品是否有效
     */
    StoreBargain validateBargain(Integer bargainId);
}