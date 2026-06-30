package com.example.crmeb.admin.controller.admin;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.example.crmeb.common.model.order.StoreOrder;
import com.example.crmeb.common.model.product.StoreProduct;
import com.example.crmeb.common.model.user.User;
import com.example.crmeb.common.result.CommonResult;
import com.example.crmeb.service.service.StoreOrderService;
import com.example.crmeb.service.service.StoreProductService;
import com.example.crmeb.service.service.UserService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.math.BigDecimal;
import java.time.Instant;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.time.ZoneId;
import java.time.format.DateTimeFormatter;
import java.util.*;
import java.util.stream.Collectors;

@Tag(name = "首页统计")
@RestController
@RequestMapping("/api/admin/statistics/home")
public class HomeController {

    @Autowired
    private StoreProductService storeProductService;

    @Autowired
    private StoreOrderService storeOrderService;

    @Autowired
    private UserService userService;

    /** Date → LocalDateTime */
    private LocalDateTime toLocalDateTime(Date date) {
        if (date == null) return null;
        return date.toInstant().atZone(ZoneId.systemDefault()).toLocalDateTime();
    }

    /** Date → LocalDate */
    private LocalDate toLocalDate(Date date) {
        if (date == null) return null;
        return date.toInstant().atZone(ZoneId.systemDefault()).toLocalDate();
    }

    @Operation(summary = "首页数据概览")
    @GetMapping("/index")
    public CommonResult<?> index() {
        Map<String, Object> data = new HashMap<>();

        // 今日数据
        LocalDateTime todayStart = LocalDate.now().atStartOfDay();
        LocalDateTime todayEnd = LocalDate.now().atTime(LocalTime.MAX);
        LambdaQueryWrapper<StoreOrder> todayWrapper = new LambdaQueryWrapper<>();
        todayWrapper.ge(StoreOrder::getCreateTime, todayStart)
                .le(StoreOrder::getCreateTime, todayEnd)
                .eq(StoreOrder::getPaid, 1);
        List<StoreOrder> todayOrders = storeOrderService.list(todayWrapper);
        BigDecimal todaySales = todayOrders.stream()
                .map(StoreOrder::getPayPrice)
                .reduce(BigDecimal.ZERO, BigDecimal::add);

        // 昨日数据
        LocalDateTime yesterdayStart = LocalDate.now().minusDays(1).atStartOfDay();
        LocalDateTime yesterdayEnd = LocalDate.now().minusDays(1).atTime(LocalTime.MAX);
        LambdaQueryWrapper<StoreOrder> yesterdayWrapper = new LambdaQueryWrapper<>();
        yesterdayWrapper.ge(StoreOrder::getCreateTime, yesterdayStart)
                .le(StoreOrder::getCreateTime, yesterdayEnd)
                .eq(StoreOrder::getPaid, 1);
        List<StoreOrder> yesterdayOrders = storeOrderService.list(yesterdayWrapper);
        BigDecimal yesterdaySales = yesterdayOrders.stream()
                .map(StoreOrder::getPayPrice)
                .reduce(BigDecimal.ZERO, BigDecimal::add);

        // 今日新增用户
        LambdaQueryWrapper<User> todayUserWrapper = new LambdaQueryWrapper<>();
        todayUserWrapper.ge(User::getCreateTime, todayStart)
                .le(User::getCreateTime, todayEnd);
        long todayNewUsers = userService.count(todayUserWrapper);

        // 昨日新增用户
        LambdaQueryWrapper<User> yesterdayUserWrapper = new LambdaQueryWrapper<>();
        yesterdayUserWrapper.ge(User::getCreateTime, yesterdayStart)
                .le(User::getCreateTime, yesterdayEnd);
        long yesterdayNewUsers = userService.count(yesterdayUserWrapper);

        // baseInfo.vue 期望的字段
        data.put("sales", todaySales);
        data.put("yesterdaySales", yesterdaySales);
        data.put("pageviews", todayOrders.size());
        data.put("yesterdayPageviews", yesterdayOrders.size());
        data.put("orderNum", todayOrders.size());
        data.put("yesterdayOrderNum", yesterdayOrders.size());
        data.put("newUserNum", todayNewUsers);
        data.put("yesterdayNewUserNum", yesterdayNewUsers);

        // 其他统计字段
        data.put("productCount", storeProductService.count());
        data.put("orderCount", storeOrderService.count());
        data.put("userCount", userService.count());
        data.put("todaySales", todaySales);
        data.put("todayOrderCount", todayOrders.size());
        data.put("todayUserCount", todayNewUsers);

        return CommonResult.success(data);
    }

    @Operation(summary = "首页统计")
    @GetMapping("/chart/order")
    public CommonResult<?> chartOrder() {
        Map<String, Object> data = new HashMap<>();
        data.put("productCount", storeProductService.count());
        data.put("orderCount", storeOrderService.count());
        data.put("userCount", userService.count());

        // 30天订单数据
        LocalDateTime thirtyDaysAgo = LocalDate.now().minusDays(30).atStartOfDay();
        LambdaQueryWrapper<StoreOrder> wrapper = new LambdaQueryWrapper<>();
        wrapper.ge(StoreOrder::getCreateTime, thirtyDaysAgo)
                .eq(StoreOrder::getPaid, 1);
        List<StoreOrder> orders = storeOrderService.list(wrapper);

        Map<String, BigDecimal> priceMap = new LinkedHashMap<>();
        Map<String, Integer> qualityMap = new LinkedHashMap<>();

        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("MM-dd");
        for (int i = 29; i >= 0; i--) {
            LocalDate date = LocalDate.now().minusDays(i);
            String key = date.format(formatter);
            priceMap.put(key, BigDecimal.ZERO);
            qualityMap.put(key, 0);
        }

        for (StoreOrder order : orders) {
            if (order.getCreateTime() != null) {
                LocalDateTime ldt = toLocalDateTime(order.getCreateTime());
                String key = ldt.format(formatter);
                if (priceMap.containsKey(key)) {
                    priceMap.put(key, priceMap.get(key).add(order.getPayPrice()));
                    qualityMap.put(key, qualityMap.get(key) + 1);
                }
            }
        }

        data.put("price", priceMap);
        data.put("quality", qualityMap);
        return CommonResult.success(data);
    }

    @Operation(summary = "用户曲线图")
    @GetMapping("/chart/user")
    public CommonResult<?> chartUser() {
        Map<String, Object> data = new HashMap<>();
        List<Map<String, Object>> list = new ArrayList<>();

        // 30天用户数据
        LocalDateTime thirtyDaysAgo = LocalDate.now().minusDays(30).atStartOfDay();
        LambdaQueryWrapper<User> wrapper = new LambdaQueryWrapper<>();
        wrapper.ge(User::getCreateTime, thirtyDaysAgo);
        List<User> users = userService.list(wrapper);

        Map<String, Integer> userMap = new LinkedHashMap<>();
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("MM-dd");
        for (int i = 29; i >= 0; i--) {
            LocalDate date = LocalDate.now().minusDays(i);
            String key = date.format(formatter);
            userMap.put(key, 0);
        }

        for (User user : users) {
            if (user.getCreateTime() != null) {
                LocalDateTime ldt = toLocalDateTime(user.getCreateTime());
                String key = ldt.format(formatter);
                if (userMap.containsKey(key)) {
                    userMap.put(key, userMap.get(key) + 1);
                }
            }
        }

        for (Map.Entry<String, Integer> entry : userMap.entrySet()) {
            Map<String, Object> item = new HashMap<>();
            item.put("date", entry.getKey());
            item.put("count", entry.getValue());
            list.add(item);
        }

        data.put("chart", list);
        data.put("total", userService.count());
        return CommonResult.success(data);
    }

    @Operation(summary = "用户购买统计")
    @GetMapping("/chart/user/buy")
    public CommonResult<?> chartUserBuy() {
        Map<String, Object> data = new HashMap<>();
        List<Map<String, Object>> list = new ArrayList<>();

        // 统计每个用户的购买次数
        LambdaQueryWrapper<StoreOrder> orderWrapper = new LambdaQueryWrapper<>();
        orderWrapper.eq(StoreOrder::getPaid, 1);
        List<StoreOrder> orders = storeOrderService.list(orderWrapper);

        Map<Integer, Integer> userBuyCount = new HashMap<>();
        for (StoreOrder order : orders) {
            userBuyCount.merge(order.getUid(), 1, Integer::sum);
        }

        for (Map.Entry<Integer, Integer> entry : userBuyCount.entrySet()) {
            Map<String, Object> item = new HashMap<>();
            item.put("uid", entry.getKey());
            item.put("count", entry.getValue());
            list.add(item);
        }

        data.put("chart", list);
        data.put("total", orders.size());
        return CommonResult.success(data);
    }

    @Operation(summary = "订单月趋势")
    @GetMapping("/chart/order/month")
    public CommonResult<?> chartOrderMonth() {
        Map<String, Object> data = new HashMap<>();

        // 本月数据
        LocalDateTime monthStart = LocalDate.now().withDayOfMonth(1).atStartOfDay();
        LambdaQueryWrapper<StoreOrder> monthWrapper = new LambdaQueryWrapper<>();
        monthWrapper.ge(StoreOrder::getCreateTime, monthStart)
                .eq(StoreOrder::getPaid, 1);
        List<StoreOrder> monthOrders = storeOrderService.list(monthWrapper);

        // 上月数据
        LocalDateTime lastMonthStart = LocalDate.now().minusMonths(1).withDayOfMonth(1).atStartOfDay();
        LocalDateTime lastMonthEnd = LocalDate.now().withDayOfMonth(1).atStartOfDay();
        LambdaQueryWrapper<StoreOrder> lastMonthWrapper = new LambdaQueryWrapper<>();
        lastMonthWrapper.ge(StoreOrder::getCreateTime, lastMonthStart)
                .lt(StoreOrder::getCreateTime, lastMonthEnd)
                .eq(StoreOrder::getPaid, 1);
        List<StoreOrder> lastMonthOrders = storeOrderService.list(lastMonthWrapper);

        Map<String, BigDecimal> priceMap = new LinkedHashMap<>();
        Map<String, Integer> qualityMap = new LinkedHashMap<>();
        Map<String, BigDecimal> prePriceMap = new LinkedHashMap<>();
        Map<String, Integer> preQualityMap = new LinkedHashMap<>();

        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("MM-dd");

        // 本月每天
        LocalDate today = LocalDate.now();
        LocalDate monthFirst = today.withDayOfMonth(1);
        for (LocalDate date = monthFirst; !date.isAfter(today); date = date.plusDays(1)) {
            String key = date.format(formatter);
            priceMap.put(key, BigDecimal.ZERO);
            qualityMap.put(key, 0);
        }

        // 上月每天
        LocalDate lastMonthToday = today.minusMonths(1);
        LocalDate lastMonthFirst = lastMonthToday.withDayOfMonth(1);
        for (LocalDate date = lastMonthFirst; !date.isAfter(lastMonthToday); date = date.plusDays(1)) {
            String key = date.format(formatter);
            prePriceMap.put(key, BigDecimal.ZERO);
            preQualityMap.put(key, 0);
        }

        for (StoreOrder order : monthOrders) {
            if (order.getCreateTime() != null) {
                LocalDateTime ldt = toLocalDateTime(order.getCreateTime());
                String key = ldt.format(formatter);
                if (priceMap.containsKey(key)) {
                    priceMap.put(key, priceMap.get(key).add(order.getPayPrice()));
                    qualityMap.put(key, qualityMap.get(key) + 1);
                }
            }
        }

        for (StoreOrder order : lastMonthOrders) {
            if (order.getCreateTime() != null) {
                LocalDateTime ldt = toLocalDateTime(order.getCreateTime());
                String key = ldt.format(formatter);
                if (prePriceMap.containsKey(key)) {
                    prePriceMap.put(key, prePriceMap.get(key).add(order.getPayPrice()));
                    preQualityMap.put(key, preQualityMap.get(key) + 1);
                }
            }
        }

        data.put("price", priceMap);
        data.put("quality", qualityMap);
        data.put("prePrice", prePriceMap);
        data.put("preQuality", preQualityMap);
        return CommonResult.success(data);
    }

    @Operation(summary = "订单周趋势")
    @GetMapping("/chart/order/week")
    public CommonResult<?> chartOrderWeek() {
        Map<String, Object> data = new HashMap<>();

        // 本周数据
        LocalDateTime weekStart = LocalDate.now().minusDays(LocalDate.now().getDayOfWeek().getValue() - 1).atStartOfDay();
        LambdaQueryWrapper<StoreOrder> weekWrapper = new LambdaQueryWrapper<>();
        weekWrapper.ge(StoreOrder::getCreateTime, weekStart)
                .eq(StoreOrder::getPaid, 1);
        List<StoreOrder> weekOrders = storeOrderService.list(weekWrapper);

        // 上周数据
        LocalDateTime lastWeekStart = weekStart.minusWeeks(1);
        LocalDateTime lastWeekEnd = weekStart;
        LambdaQueryWrapper<StoreOrder> lastWeekWrapper = new LambdaQueryWrapper<>();
        lastWeekWrapper.ge(StoreOrder::getCreateTime, lastWeekStart)
                .lt(StoreOrder::getCreateTime, lastWeekEnd)
                .eq(StoreOrder::getPaid, 1);
        List<StoreOrder> lastWeekOrders = storeOrderService.list(lastWeekWrapper);

        Map<String, BigDecimal> priceMap = new LinkedHashMap<>();
        Map<String, Integer> qualityMap = new LinkedHashMap<>();
        Map<String, BigDecimal> prePriceMap = new LinkedHashMap<>();
        Map<String, Integer> preQualityMap = new LinkedHashMap<>();

        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("MM-dd");
        String[] weekDays = {"周一", "周二", "周三", "周四", "周五", "周六", "周日"};

        for (String day : weekDays) {
            priceMap.put(day, BigDecimal.ZERO);
            qualityMap.put(day, 0);
            prePriceMap.put(day, BigDecimal.ZERO);
            preQualityMap.put(day, 0);
        }

        for (StoreOrder order : weekOrders) {
            if (order.getCreateTime() != null) {
                LocalDateTime ldt = toLocalDateTime(order.getCreateTime());
                int dayOfWeek = ldt.getDayOfWeek().getValue();
                String key = weekDays[dayOfWeek - 1];
                priceMap.put(key, priceMap.get(key).add(order.getPayPrice()));
                qualityMap.put(key, qualityMap.get(key) + 1);
            }
        }

        for (StoreOrder order : lastWeekOrders) {
            if (order.getCreateTime() != null) {
                LocalDateTime ldt = toLocalDateTime(order.getCreateTime());
                int dayOfWeek = ldt.getDayOfWeek().getValue();
                String key = weekDays[dayOfWeek - 1];
                prePriceMap.put(key, prePriceMap.get(key).add(order.getPayPrice()));
                preQualityMap.put(key, preQualityMap.get(key) + 1);
            }
        }

        data.put("price", priceMap);
        data.put("quality", qualityMap);
        data.put("prePrice", prePriceMap);
        data.put("preQuality", preQualityMap);
        return CommonResult.success(data);
    }

    @Operation(summary = "订单年趋势")
    @GetMapping("/chart/order/year")
    public CommonResult<?> chartOrderYear() {
        Map<String, Object> data = new HashMap<>();

        // 今年数据
        LocalDateTime yearStart = LocalDate.now().withDayOfYear(1).atStartOfDay();
        LambdaQueryWrapper<StoreOrder> yearWrapper = new LambdaQueryWrapper<>();
        yearWrapper.ge(StoreOrder::getCreateTime, yearStart)
                .eq(StoreOrder::getPaid, 1);
        List<StoreOrder> yearOrders = storeOrderService.list(yearWrapper);

        // 去年数据
        LocalDateTime lastYearStart = LocalDate.now().minusYears(1).withDayOfYear(1).atStartOfDay();
        LocalDateTime lastYearEnd = yearStart;
        LambdaQueryWrapper<StoreOrder> lastYearWrapper = new LambdaQueryWrapper<>();
        lastYearWrapper.ge(StoreOrder::getCreateTime, lastYearStart)
                .lt(StoreOrder::getCreateTime, lastYearEnd)
                .eq(StoreOrder::getPaid, 1);
        List<StoreOrder> lastYearOrders = storeOrderService.list(lastYearWrapper);

        Map<String, BigDecimal> priceMap = new LinkedHashMap<>();
        Map<String, Integer> qualityMap = new LinkedHashMap<>();
        Map<String, BigDecimal> prePriceMap = new LinkedHashMap<>();
        Map<String, Integer> preQualityMap = new LinkedHashMap<>();

        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM");

        // 今年每月
        int thisYear = LocalDate.now().getYear();
        for (int i = 1; i <= 12; i++) {
            String key = String.format("%d-%02d", thisYear, i);
            priceMap.put(key, BigDecimal.ZERO);
            qualityMap.put(key, 0);
        }

        // 去年每月
        int lastYear = thisYear - 1;
        for (int i = 1; i <= 12; i++) {
            String key = String.format("%d-%02d", lastYear, i);
            prePriceMap.put(key, BigDecimal.ZERO);
            preQualityMap.put(key, 0);
        }

        for (StoreOrder order : yearOrders) {
            if (order.getCreateTime() != null) {
                LocalDateTime ldt = toLocalDateTime(order.getCreateTime());
                String key = ldt.format(formatter);
                if (priceMap.containsKey(key)) {
                    priceMap.put(key, priceMap.get(key).add(order.getPayPrice()));
                    qualityMap.put(key, qualityMap.get(key) + 1);
                }
            }
        }

        for (StoreOrder order : lastYearOrders) {
            if (order.getCreateTime() != null) {
                LocalDateTime ldt = toLocalDateTime(order.getCreateTime());
                String key = ldt.format(formatter);
                if (prePriceMap.containsKey(key)) {
                    prePriceMap.put(key, prePriceMap.get(key).add(order.getPayPrice()));
                    preQualityMap.put(key, preQualityMap.get(key) + 1);
                }
            }
        }

        data.put("price", priceMap);
        data.put("quality", qualityMap);
        data.put("prePrice", prePriceMap);
        data.put("preQuality", preQualityMap);
        return CommonResult.success(data);
    }

    @Operation(summary = "首页经营数据")
    @GetMapping("/operating/data")
    public CommonResult<?> operatingData() {
        Map<String, Object> data = new HashMap<>();
        data.put("productCount", storeProductService.count());
        data.put("orderCount", storeOrderService.count());
        data.put("userCount", userService.count());

        // 待发货订单 (status=0)
        LambdaQueryWrapper<StoreOrder> notShippingWrapper = new LambdaQueryWrapper<>();
        notShippingWrapper.eq(StoreOrder::getStatus, 0).eq(StoreOrder::getPaid, 1);
        data.put("notShippingOrderNum", storeOrderService.count(notShippingWrapper));

        // 退款中订单 (refundStatus=1)
        LambdaQueryWrapper<StoreOrder> refundingWrapper = new LambdaQueryWrapper<>();
        refundingWrapper.eq(StoreOrder::getRefundStatus, 1);
        data.put("refundingOrderNum", storeOrderService.count(refundingWrapper));

        // 待核销订单 (shippingType=2 && status=0)
        LambdaQueryWrapper<StoreOrder> writeOffWrapper = new LambdaQueryWrapper<>();
        writeOffWrapper.eq(StoreOrder::getShippingType, 2).eq(StoreOrder::getStatus, 0);
        data.put("notWriteOffOrderNum", storeOrderService.count(writeOffWrapper));

        // 库存预警 (stock <= 10)
        LambdaQueryWrapper<StoreProduct> vigilanceWrapper = new LambdaQueryWrapper<>();
        vigilanceWrapper.le(StoreProduct::getStock, 10).gt(StoreProduct::getStock, 0)
                .eq(StoreProduct::getIsDel, false);
        data.put("vigilanceInventoryNum", storeProductService.count(vigilanceWrapper));

        // 上架商品 (isShow=true && isDel=false)
        LambdaQueryWrapper<StoreProduct> onSaleWrapper = new LambdaQueryWrapper<>();
        onSaleWrapper.eq(StoreProduct::getIsShow, true).eq(StoreProduct::getIsDel, false);
        data.put("onSaleProductNum", storeProductService.count(onSaleWrapper));

        // 仓库商品 (isShow=false && isDel=false)
        LambdaQueryWrapper<StoreProduct> notSaleWrapper = new LambdaQueryWrapper<>();
        notSaleWrapper.eq(StoreProduct::getIsShow, false).eq(StoreProduct::getIsDel, false);
        data.put("notSaleProductNum", storeProductService.count(notSaleWrapper));

        // 提现待审核 — 暂为0（无提现模块）
        data.put("notAuditNum", 0);

        // 账户充值 — 暂为0（无充值记录）
        data.put("totalRechargeAmount", 0);

        // 今日销售额
        LocalDateTime todayStart = LocalDate.now().atStartOfDay();
        LocalDateTime todayEnd = LocalDate.now().atTime(LocalTime.MAX);
        LambdaQueryWrapper<StoreOrder> todayWrapper = new LambdaQueryWrapper<>();
        todayWrapper.ge(StoreOrder::getCreateTime, todayStart)
                .le(StoreOrder::getCreateTime, todayEnd)
                .eq(StoreOrder::getPaid, 1);
        List<StoreOrder> todayOrders = storeOrderService.list(todayWrapper);
        BigDecimal todaySales = todayOrders.stream()
                .map(StoreOrder::getPayPrice)
                .reduce(BigDecimal.ZERO, BigDecimal::add);
        data.put("todaySales", todaySales);

        // 昨日销售额
        LocalDateTime yesterdayStart = LocalDate.now().minusDays(1).atStartOfDay();
        LocalDateTime yesterdayEnd = LocalDate.now().minusDays(1).atTime(LocalTime.MAX);
        LambdaQueryWrapper<StoreOrder> yesterdayWrapper = new LambdaQueryWrapper<>();
        yesterdayWrapper.ge(StoreOrder::getCreateTime, yesterdayStart)
                .le(StoreOrder::getCreateTime, yesterdayEnd)
                .eq(StoreOrder::getPaid, 1);
        List<StoreOrder> yesterdayOrders = storeOrderService.list(yesterdayWrapper);
        BigDecimal yesterdaySales = yesterdayOrders.stream()
                .map(StoreOrder::getPayPrice)
                .reduce(BigDecimal.ZERO, BigDecimal::add);
        data.put("yesterdaySales", yesterdaySales);

        data.put("todayOrderCount", todayOrders.size());

        // 今日新增用户
        LambdaQueryWrapper<User> todayUserWrapper = new LambdaQueryWrapper<>();
        todayUserWrapper.ge(User::getCreateTime, todayStart)
                .le(User::getCreateTime, todayEnd);
        data.put("todayUserCount", userService.count(todayUserWrapper));

        return CommonResult.success(data);
    }
}
