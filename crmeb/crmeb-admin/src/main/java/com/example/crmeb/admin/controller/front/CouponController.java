package com.example.crmeb.admin.controller.front;

import com.example.crmeb.common.result.CommonResult;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * 优惠券接口（简化版：StoreCouponService 已随营销模块移除，返回空列表）
 */
@Tag(name = "优惠券")
@RestController
@RequestMapping("/api/front/coupon")
public class CouponController {

    @Operation(summary = "可领取优惠券列表")
    @GetMapping("/list")
    public CommonResult<?> list() {
        return CommonResult.success(List.of());
    }

    @Operation(summary = "领取优惠券")
    @PostMapping("/receive")
    public CommonResult<?> receive(@RequestBody Object body) {
        return CommonResult.failed("优惠券功能已下线");
    }
}
