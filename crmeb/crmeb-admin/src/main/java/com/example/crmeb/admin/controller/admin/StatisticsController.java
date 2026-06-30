package com.example.crmeb.admin.controller.admin;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.example.crmeb.common.model.order.StoreOrder;
import com.example.crmeb.common.model.user.User;
import com.example.crmeb.common.result.CommonResult;
import com.example.crmeb.service.service.StoreOrderService;
import com.example.crmeb.service.service.UserService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * 用户统计接口（补齐前端缺失接口）
 */
@Tag(name = "用户统计")
@RestController
@RequestMapping("/api/admin/statistics/user")
public class StatisticsController {

    @Autowired
    private UserService userService;

    @Autowired
    private StoreOrderService storeOrderService;

    @Operation(summary = "用户渠道统计")
    @GetMapping("/channel")
    public CommonResult<?> channel() {
        // 前端 userOverview.vue 对返回值直接调用 forEach，需返回数组
        return CommonResult.success(new ArrayList<>());
    }

    @Operation(summary = "用户概览")
    @GetMapping("/overview")
    public CommonResult<?> overview(@RequestParam(required = false) String dateLimit) {
        Map<String, Object> data = new HashMap<>();

        LocalDateTime start;
        LocalDateTime end = LocalDateTime.now();

        // 兼容前端 lately7/lately30/yesterday 与后端 week/month 格式
        if ("week".equals(dateLimit) || "lately7".equals(dateLimit)) {
            start = LocalDate.now().minusDays(7).atStartOfDay();
        } else if ("month".equals(dateLimit) || "lately30".equals(dateLimit)) {
            start = LocalDate.now().minusDays(30).atStartOfDay();
        } else if ("yesterday".equals(dateLimit)) {
            start = LocalDate.now().minusDays(1).atStartOfDay();
            end = LocalDate.now().atStartOfDay();
        } else {
            start = LocalDate.now().atStartOfDay();
        }

        // 上一个周期
        long periodDays = java.time.Duration.between(start, end).toDays();
        LocalDateTime preStart = start.minusDays(periodDays);
        LocalDateTime preEnd = start;

        // 注册用户数
        LambdaQueryWrapper<User> registerWrapper = new LambdaQueryWrapper<>();
        registerWrapper.ge(User::getCreateTime, start).le(User::getCreateTime, end);
        long registerNum = userService.count(registerWrapper);

        LambdaQueryWrapper<User> preRegisterWrapper = new LambdaQueryWrapper<>();
        preRegisterWrapper.ge(User::getCreateTime, preStart).lt(User::getCreateTime, preEnd);
        long preRegisterNum = userService.count(preRegisterWrapper);

        // 活跃用户数（有订单的用户）
        LambdaQueryWrapper<StoreOrder> activeOrderWrapper = new LambdaQueryWrapper<>();
        activeOrderWrapper.ge(StoreOrder::getCreateTime, start).le(StoreOrder::getCreateTime, end);
        List<StoreOrder> activeOrders = storeOrderService.list(activeOrderWrapper);
        long activeUserNum = activeOrders.stream().map(StoreOrder::getUid).distinct().count();

        LambdaQueryWrapper<StoreOrder> preActiveOrderWrapper = new LambdaQueryWrapper<>();
        preActiveOrderWrapper.ge(StoreOrder::getCreateTime, preStart).lt(StoreOrder::getCreateTime, preEnd);
        List<StoreOrder> preActiveOrders = storeOrderService.list(preActiveOrderWrapper);
        long preActiveUserNum = preActiveOrders.stream().map(StoreOrder::getUid).distinct().count();

        // 下单用户数
        LambdaQueryWrapper<StoreOrder> orderUserWrapper = new LambdaQueryWrapper<>();
        orderUserWrapper.ge(StoreOrder::getCreateTime, start).le(StoreOrder::getCreateTime, end);
        List<StoreOrder> orderUsers = storeOrderService.list(orderUserWrapper);
        long orderUserNum = orderUsers.stream().map(StoreOrder::getUid).distinct().count();

        LambdaQueryWrapper<StoreOrder> preOrderUserWrapper = new LambdaQueryWrapper<>();
        preOrderUserWrapper.ge(StoreOrder::getCreateTime, preStart).lt(StoreOrder::getCreateTime, preEnd);
        List<StoreOrder> preOrderUsers = storeOrderService.list(preOrderUserWrapper);
        long preOrderUserNum = preOrderUsers.stream().map(StoreOrder::getUid).distinct().count();

        // 支付用户数
        LambdaQueryWrapper<StoreOrder> payUserWrapper = new LambdaQueryWrapper<>();
        payUserWrapper.ge(StoreOrder::getCreateTime, start).le(StoreOrder::getCreateTime, end).eq(StoreOrder::getPaid, 1);
        List<StoreOrder> payUsers = storeOrderService.list(payUserWrapper);
        long payUserNum = payUsers.stream().map(StoreOrder::getUid).distinct().count();

        LambdaQueryWrapper<StoreOrder> prePayUserWrapper = new LambdaQueryWrapper<>();
        prePayUserWrapper.ge(StoreOrder::getCreateTime, preStart).lt(StoreOrder::getCreateTime, preEnd).eq(StoreOrder::getPaid, 1);
        List<StoreOrder> prePayUsers = storeOrderService.list(prePayUserWrapper);
        long prePayUserNum = prePayUsers.stream().map(StoreOrder::getUid).distinct().count();

        // 客单价
        BigDecimal avgPrice = BigDecimal.ZERO;
        if (payUserNum > 0) {
            BigDecimal totalPay = payUsers.stream()
                    .map(StoreOrder::getPayPrice)
                    .reduce(BigDecimal.ZERO, BigDecimal::add);
            avgPrice = totalPay.divide(BigDecimal.valueOf(payUserNum), 2, RoundingMode.HALF_UP);
        }

        // 访客数（简化：用总用户数代替）
        long pageviews = userService.count();

        // 计算环比增长率
        String registerNumRatio = calcRatio(registerNum, preRegisterNum);
        String activeUserNumRatio = calcRatio(activeUserNum, preActiveUserNum);
        String orderUserNumRatio = calcRatio(orderUserNum, preOrderUserNum);
        String payUserNumRatio = calcRatio(payUserNum, prePayUserNum);

        data.put("registerNum", registerNum);
        data.put("registerNumRatio", registerNumRatio);
        data.put("pageviews", pageviews);
        data.put("activeUserNum", activeUserNum);
        data.put("activeUserNumRatio", activeUserNumRatio);
        data.put("orderUserNum", orderUserNum);
        data.put("orderUserNumRatio", orderUserNumRatio);
        // 前端字段名兼容：rechargeUserNum/customerPrice/orderPayUserNum
        data.put("rechargeUserNum", payUserNum);
        data.put("rechargeUserNumRatio", payUserNumRatio);
        data.put("customerPrice", avgPrice);
        data.put("orderPayUserNum", payUserNum);

        return CommonResult.success(data);
    }

    private String calcRatio(long current, long previous) {
        if (previous == 0) {
            return current > 0 ? "100%" : "0%";
        }
        BigDecimal ratio = BigDecimal.valueOf(current - previous)
                .divide(BigDecimal.valueOf(previous), 4, RoundingMode.HALF_UP)
                .multiply(BigDecimal.valueOf(100))
                .setScale(2, RoundingMode.HALF_UP);
        return ratio + "%";
    }
}
