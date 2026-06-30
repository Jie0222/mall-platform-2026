package com.example.crmeb.admin.controller.front;

import com.example.crmeb.common.model.order.StoreOrder;
import com.example.crmeb.common.result.CommonResult;
import com.example.crmeb.service.service.StoreOrderService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.Date;

@Tag(name = "支付")
@RestController
@RequestMapping("/api/front/pay")
public class PayController {

    @Autowired
    private StoreOrderService storeOrderService;

    @Operation(summary = "模拟支付")
    @PostMapping("/{orderId}")
    public CommonResult<?> pay(@PathVariable String orderId) {
        StoreOrder order = storeOrderService.lambdaQuery()
                .eq(StoreOrder::getOrderId, orderId)
                .one();
        if (order == null) return CommonResult.failed("订单不存在");
        if (order.getPaid() != null && order.getPaid()) return CommonResult.failed("订单已支付");
        order.setPaid(true);
        order.setStatus(1);
        order.setPayTime(new Date());
        order.setPayType("yue");
        if (storeOrderService.updateById(order)) return CommonResult.success("支付成功");
        return CommonResult.failed("支付失败");
    }
}
