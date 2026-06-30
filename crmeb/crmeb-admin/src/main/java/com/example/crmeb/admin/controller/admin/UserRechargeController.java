package com.example.crmeb.admin.controller.admin;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.example.crmeb.common.model.user.UserRecharge;
import com.example.crmeb.common.request.PageParamRequest;
import com.example.crmeb.common.result.CommonResult;
import com.example.crmeb.service.service.UserRechargeService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@Tag(name = "用户充值管理")
@RestController
@RequestMapping("/api/admin/user/recharge")
public class UserRechargeController {

    @Autowired
    private UserRechargeService userRechargeService;

    @Operation(summary = "用户充值列表")
    @GetMapping("/list")
    public CommonResult<?> list(PageParamRequest request) {
        Page<UserRecharge> page = new Page<>(request.getPage(), request.getLimit());
        LambdaQueryWrapper<UserRecharge> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(UserRecharge::getIsDel, false);
        wrapper.orderByDesc(UserRecharge::getId);
        return CommonResult.success(userRechargeService.page(page, wrapper));
    }
}
