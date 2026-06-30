package com.example.crmeb.admin.controller.front;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.example.crmeb.common.model.order.StoreOrder;
import com.example.crmeb.common.model.order.StoreOrderInfo;
import com.example.crmeb.common.request.PageParamRequest;
import com.example.crmeb.common.result.CommonResult;
import com.example.crmeb.service.service.StoreOrderInfoService;
import com.example.crmeb.service.service.StoreOrderService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.Date;
import java.util.List;

@Tag(name = "璁㈠崟")
@RestController
@RequestMapping("/api/front/order")
public class OrderController {

    @Autowired
    private StoreOrderService storeOrderService;

    @Autowired
    private StoreOrderInfoService storeOrderInfoService;

    @Operation(summary = "鍒涘缓璁㈠崟")
    @PostMapping("/create")
    public CommonResult<?> create(@RequestBody StoreOrder order) {
        order.setIsDel(false);
        order.setPaid(false);
        order.setStatus(0);
        order.setPayType("");
        order.setCreateTime(new Date());
        if (storeOrderService.save(order)) {
            return CommonResult.success(order);
        }
        return CommonResult.failed("鍒涘缓璁㈠崟澶辫触");
    }

    @Operation(summary = "璁㈠崟鍒楄〃")
    @GetMapping("/list")
    public CommonResult<?> list(@RequestParam Integer uid, PageParamRequest request) {
        Page<StoreOrder> page = new Page<>(request.getPage(), request.getLimit());
        LambdaQueryWrapper<StoreOrder> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(StoreOrder::getUid, uid).eq(StoreOrder::getIsDel, false).orderByDesc(StoreOrder::getId);
        return CommonResult.success(storeOrderService.page(page, wrapper));
    }

    @Operation(summary = "璁㈠崟璇︽儏")
    @GetMapping("/detail/{id}")
    public CommonResult<?> detail(@PathVariable Integer id) {
        StoreOrder order = storeOrderService.getById(id);
        if (order == null) {
            return CommonResult.failed("璁㈠崟涓嶅瓨鍦?);
        }
        List<StoreOrderInfo> orderInfoList = storeOrderInfoService.lambdaQuery()
                .eq(StoreOrderInfo::getOrderId, order.getOrderId()).list();
        java.util.Map<String, Object> result = new java.util.HashMap<>();
        result.put("order", order);
        result.put("orderInfo", orderInfoList);
        return CommonResult.success(result);
    }
}
