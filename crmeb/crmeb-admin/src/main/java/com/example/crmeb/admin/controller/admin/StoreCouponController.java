package com.example.crmeb.admin.controller.admin;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.example.crmeb.common.model.coupon.StoreCoupon;
import com.example.crmeb.common.request.PageParamRequest;
import com.example.crmeb.common.result.CommonResult;
import com.example.crmeb.service.service.StoreCouponService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@Tag(name = "优惠券管理")
@RestController
@RequestMapping("/api/admin/marketing/coupon")
public class StoreCouponController {

    @Autowired
    private StoreCouponService storeCouponService;

    @Operation(summary = "列表")
    @GetMapping("/list")
    public CommonResult<?> list(PageParamRequest request) {
        Page<StoreCoupon> page = new Page<>(request.getPage(), request.getLimit());
        LambdaQueryWrapper<StoreCoupon> wrapper = new LambdaQueryWrapper<>();
        wrapper.orderByDesc(StoreCoupon::getId);
        return CommonResult.success(storeCouponService.page(page, wrapper));
    }

    @Operation(summary = "详情")
    @PostMapping("/info")
    public CommonResult<?> info(@RequestParam Integer id) {
        return CommonResult.success(storeCouponService.getById(id));
    }

    @Operation(summary = "新增")
    @PostMapping("/save")
    public CommonResult<?> save(@RequestBody StoreCoupon entity) {
        if (storeCouponService.save(entity)) return CommonResult.success();
        return CommonResult.failed("新增失败");
    }

    @Operation(summary = "更新")
    @PostMapping("/update")
    public CommonResult<?> update(@RequestBody StoreCoupon entity) {
        if (storeCouponService.updateById(entity)) return CommonResult.success();
        return CommonResult.failed("更新失败");
    }

    @Operation(summary = "删除")
    @PostMapping("/delete")
    public CommonResult<?> delete(@RequestParam Integer id) {
        if (storeCouponService.removeById(id)) return CommonResult.success();
        return CommonResult.failed("删除失败");
    }
}
