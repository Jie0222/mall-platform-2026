package com.example.crmeb.service.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.example.crmeb.common.model.bargain.StoreBargainUser;

import java.util.Map;

public interface StoreBargainUserService extends IService<StoreBargainUser> {

    /**
     * 发起砍价：创建砍价记录并执行第一刀
     * @return { bargainUser, helps, bargainProduct }
     */
    Map<String, Object> startBargain(Integer bargainId, Integer uid);

    /**
     * 帮砍：好友帮忙砍一刀
     * @return { bargainUser, helps, bargainProduct }
     */
    Map<String, Object> helpBargain(Integer bargainUserId, Integer helperUid);

    /**
     * 获取用户的砍价状态
     * @return { bargainUser, helps, bargainProduct }
     */
    Map<String, Object> getUserBargainStatus(Integer bargainId, Integer uid);
}