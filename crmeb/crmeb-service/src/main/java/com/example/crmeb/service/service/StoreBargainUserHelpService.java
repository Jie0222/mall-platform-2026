package com.example.crmeb.service.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.example.crmeb.common.model.bargain.StoreBargainUserHelp;

import java.util.List;

public interface StoreBargainUserHelpService extends IService<StoreBargainUserHelp> {

    /** 根据砍价用户记录ID查询所有帮砍记录 */
    List<StoreBargainUserHelp> listByBargainUserId(Integer bargainUserId);
}