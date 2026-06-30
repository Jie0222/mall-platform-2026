package com.example.crmeb.admin.controller.admin;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.example.crmeb.common.model.coupon.StoreCouponUser;
import com.example.crmeb.common.request.PageParamRequest;
import com.example.crmeb.common.result.CommonResult;
import com.example.crmeb.service.service.StoreCouponUserService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@Tag(name = "优惠券领取记录管理")
@RestController
@RequestMapping("/api/admin/marketing/coupon/user")
public class StoreCouponUserController {

    @Autowired
    private StoreCouponUserService storeCouponUserService;

    @Operation(summary = "列表")
    @GetMapping("/list")
    public CommonResult<?> list(PageParamRequest request) {
        Page<StoreCouponUser> page = new Page<>(request.getPage(), request.getLimit());
        LambdaQueryWrapper<StoreCouponUser> wrapper = new LambdaQueryWrapper<>();
        wrapper.orderByDesc(StoreCouponUser::getId);
        return CommonResult.success(storeCouponUserService.page(page, wrapper));
    }
}
