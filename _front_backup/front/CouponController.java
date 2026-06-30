package com.example.crmeb.admin.controller.front;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.example.crmeb.common.exception.BusinessException;
import com.example.crmeb.common.model.coupon.StoreCoupon;
import com.example.crmeb.common.model.coupon.StoreCouponUser;
import com.example.crmeb.common.result.CommonResult;
import com.example.crmeb.service.service.StoreCouponService;
import com.example.crmeb.service.service.StoreCouponUserService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.Date;
import java.util.List;

@Tag(name = "浼樻儬鍒?)
@RestController
@RequestMapping("/api/front/coupon")
public class CouponController {

    @Autowired
    private StoreCouponService storeCouponService;

    @Autowired
    private StoreCouponUserService storeCouponUserService;

    @Operation(summary = "鍙鍙栦紭鎯犲埜鍒楄〃")
    @GetMapping("/list")
    public CommonResult<?> list() {
        LambdaQueryWrapper<StoreCoupon> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(StoreCoupon::getStatus, true).eq(StoreCoupon::getIsDel, false)
                .orderByDesc(StoreCoupon::getId);
        List<StoreCoupon> list = storeCouponService.list(wrapper);
        return CommonResult.success(list);
    }

    @Operation(summary = "棰嗗彇浼樻儬鍒?)
    @PostMapping("/receive")
    public CommonResult<?> receive(@RequestBody StoreCouponUser couponUser) {
        StoreCoupon coupon = storeCouponService.getById(couponUser.getCouponId());
        if (coupon == null) throw new BusinessException("浼樻儬鍒镐笉瀛樺湪");
        if (!coupon.getStatus()) throw new BusinessException("浼樻儬鍒稿凡鍋滅敤");
        couponUser.setName(coupon.getTitle());
        couponUser.setMoney(coupon.getCouponPrice());
        couponUser.setMinPrice(coupon.getUseMinPrice());
        couponUser.setStartTime(coupon.getStartTime());
        couponUser.setEndTime(coupon.getEndTime());
        couponUser.setStatus(0);
        couponUser.setCreateTime(new Date());
        if (storeCouponUserService.save(couponUser)) {
            return CommonResult.success();
        }
        return CommonResult.failed("棰嗗彇澶辫触");
    }
}
