package com.example.crmeb.service.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.example.crmeb.common.exception.BusinessException;
import com.example.crmeb.common.model.bargain.StoreBargain;
import com.example.crmeb.common.model.bargain.StoreBargainUser;
import com.example.crmeb.common.model.bargain.StoreBargainUserHelp;
import com.example.crmeb.service.mapper.StoreBargainUserMapper;
import com.example.crmeb.service.service.StoreBargainService;
import com.example.crmeb.service.service.StoreBargainUserHelpService;
import com.example.crmeb.service.service.StoreBargainUserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.*;

@Service
public class StoreBargainUserServiceImpl
        extends ServiceImpl<StoreBargainUserMapper, StoreBargainUser>
        implements StoreBargainUserService {

    @Autowired
    private StoreBargainService storeBargainService;

    @Autowired
    private StoreBargainUserHelpService helpService;

    /** 砍价状态：进行中 */
    private static final int STATUS_ACTIVE = 1;
    /** 砍价状态：已成功 */
    private static final int STATUS_SUCCESS = 2;
    /** 砍价状态：已失败 */
    private static final int STATUS_FAILED = 3;

    @Override
    @Transactional
    public Map<String, Object> startBargain(Integer bargainId, Integer uid) {
        // 1. 验证砍价商品
        StoreBargain bargain = storeBargainService.validateBargain(bargainId);

        // 2. 检查该用户是否已有进行中的砍价
        LambdaQueryWrapper<StoreBargainUser> existWrapper = new LambdaQueryWrapper<>();
        existWrapper.eq(StoreBargainUser::getBargainId, bargainId)
                .eq(StoreBargainUser::getUid, uid)
                .eq(StoreBargainUser::getStatus, STATUS_ACTIVE)
                .eq(StoreBargainUser::getIsDel, false);
        StoreBargainUser existing = getOne(existWrapper);
        if (existing != null) {
            // 已有进行中的砍价，直接返回
            return buildResult(existing, bargain);
        }

        // 3. 创建砍价记录
        StoreBargainUser bargainUser = new StoreBargainUser();
        bargainUser.setBargainId(bargainId);
        bargainUser.setUid(uid);
        bargainUser.setPrice(bargain.getPrice());
        bargainUser.setMinPrice(bargain.getMinPrice());
        bargainUser.setBargainedPrice(BigDecimal.ZERO);
        bargainUser.setStatus(STATUS_ACTIVE);
        bargainUser.setIsDel(false);
        bargainUser.setCreateTime(new Date());
        bargainUser.setUpdateTime(new Date());
        save(bargainUser);

        // 4. 执行第一刀（发起人自己砍）
        BigDecimal totalCanCut = bargain.getPrice().subtract(bargain.getMinPrice());
        BigDecimal firstCut = storeBargainService.calcCutAmount(totalCanCut);
        bargainUser.setBargainedPrice(firstCut);
        bargainUser.setUpdateTime(new Date());
        updateById(bargainUser);

        // 5. 记录帮砍
        StoreBargainUserHelp help = new StoreBargainUserHelp();
        help.setBargainUserId(bargainUser.getId());
        help.setUid(uid);
        help.setCutPrice(firstCut);
        help.setIsInitiator(true);
        help.setCreateTime(new Date());
        helpService.save(help);

        // 6. 检查是否直接砍到最低价
        checkComplete(bargainUser, bargain);

        return buildResult(bargainUser, bargain);
    }

    @Override
    @Transactional
    public Map<String, Object> helpBargain(Integer bargainUserId, Integer helperUid) {
        // 1. 验证砍价记录
        StoreBargainUser bargainUser = getById(bargainUserId);
        if (bargainUser == null || bargainUser.getIsDel() != null && bargainUser.getIsDel()) {
            throw new BusinessException("砍价记录不存在");
        }
        if (bargainUser.getStatus() == STATUS_SUCCESS) {
            throw new BusinessException("该砍价已成功");
        }
        if (bargainUser.getStatus() == STATUS_FAILED) {
            throw new BusinessException("该砍价已失败");
        }

        // 2. 验证砍价商品
        StoreBargain bargain = storeBargainService.validateBargain(bargainUser.getBargainId());

        // 3. 检查帮砍人数是否已达上限
        List<StoreBargainUserHelp> helps = helpService.listByBargainUserId(bargainUserId);
        int maxHelpers = bargain.getPeopleNum() != null ? bargain.getPeopleNum() : 3;
        if (helps.size() >= maxHelpers) {
            throw new BusinessException("帮砍人数已达上限");
        }

        // 4. 检查该用户是否已经帮砍过
        boolean alreadyHelped = helps.stream().anyMatch(h -> h.getUid().equals(helperUid));
        if (alreadyHelped) {
            throw new BusinessException("您已经帮砍过了");
        }

        // 5. 计算砍价金额
        BigDecimal currentPrice = bargainUser.getPrice().subtract(bargainUser.getBargainedPrice());
        BigDecimal remainAmount = currentPrice.subtract(bargainUser.getMinPrice());
        if (remainAmount.compareTo(BigDecimal.ZERO) <= 0) {
            throw new BusinessException("已砍至最低价");
        }
        BigDecimal cutAmount = storeBargainService.calcCutAmount(remainAmount);

        // 6. 更新砍价金额
        BigDecimal newBargainedPrice = bargainUser.getBargainedPrice().add(cutAmount);
        bargainUser.setBargainedPrice(newBargainedPrice);
        bargainUser.setUpdateTime(new Date());
        updateById(bargainUser);

        // 7. 记录帮砍
        StoreBargainUserHelp help = new StoreBargainUserHelp();
        help.setBargainUserId(bargainUserId);
        help.setUid(helperUid);
        help.setCutPrice(cutAmount);
        help.setIsInitiator(false);
        help.setCreateTime(new Date());
        helpService.save(help);

        // 8. 检查是否砍到最低价
        checkComplete(bargainUser, bargain);

        return buildResult(bargainUser, bargain);
    }

    @Override
    public Map<String, Object> getUserBargainStatus(Integer bargainId, Integer uid) {
        LambdaQueryWrapper<StoreBargainUser> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(StoreBargainUser::getBargainId, bargainId)
                .eq(StoreBargainUser::getUid, uid)
                .eq(StoreBargainUser::getIsDel, false)
                .orderByDesc(StoreBargainUser::getId)
                .last("LIMIT 1");
        StoreBargainUser bargainUser = getOne(wrapper);

        StoreBargain bargain = storeBargainService.getById(bargainId);

        if (bargainUser == null) {
            Map<String, Object> result = new HashMap<>();
            result.put("bargainUser", null);
            result.put("helps", Collections.emptyList());
            result.put("bargainProduct", bargain);
            return result;
        }

        return buildResult(bargainUser, bargain);
    }

    // ========== 私有方法 ==========

    private Map<String, Object> buildResult(StoreBargainUser bargainUser, StoreBargain bargain) {
        List<StoreBargainUserHelp> helps = helpService.listByBargainUserId(bargainUser.getId());
        Map<String, Object> result = new HashMap<>();
        result.put("bargainUser", bargainUser);
        result.put("helps", helps);
        result.put("bargainProduct", bargain);
        return result;
    }

    private void checkComplete(StoreBargainUser bargainUser, StoreBargain bargain) {
        BigDecimal totalCut = bargain.getPrice().subtract(bargain.getMinPrice());
        if (bargainUser.getBargainedPrice().compareTo(totalCut) >= 0) {
            bargainUser.setBargainedPrice(totalCut);
            bargainUser.setStatus(STATUS_SUCCESS);
            bargainUser.setUpdateTime(new Date());
            updateById(bargainUser);
        }
    }
}