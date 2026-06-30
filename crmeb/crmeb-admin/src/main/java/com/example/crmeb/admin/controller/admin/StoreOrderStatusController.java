package com.example.crmeb.admin.controller.admin;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.example.crmeb.common.model.order.StoreOrderStatus;
import com.example.crmeb.common.result.CommonResult;
import com.example.crmeb.service.service.StoreOrderStatusService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@Tag(name = "订单状态管理")
@RestController
@RequestMapping("/api/admin/store/order/status")
public class StoreOrderStatusController {

    @Autowired
    private StoreOrderStatusService storeOrderStatusService;

    @Operation(summary = "按订单ID查询状态")
    @GetMapping("/list/{orderId}")
    public CommonResult<?> list(@PathVariable String orderId) {
        LambdaQueryWrapper<StoreOrderStatus> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(StoreOrderStatus::getOrderId, orderId);
        wrapper.orderByDesc(StoreOrderStatus::getId);
        return CommonResult.success(storeOrderStatusService.list(wrapper));
    }
}
