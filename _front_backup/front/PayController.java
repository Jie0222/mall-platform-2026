package com.example.crmeb.admin.controller.front;

import com.example.crmeb.common.model.order.StoreOrder;
import com.example.crmeb.common.result.CommonResult;
import com.example.crmeb.service.service.StoreOrderService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.Date;

@Tag(name = "鏀粯")
@RestController
@RequestMapping("/api/front/pay")
public class PayController {

    @Autowired
    private StoreOrderService storeOrderService;

    @Operation(summary = "妯℃嫙鏀粯")
    @PostMapping("/{orderId}")
    public CommonResult<?> pay(@PathVariable String orderId) {
        StoreOrder order = storeOrderService.lambdaQuery()
                .eq(StoreOrder::getOrderId, orderId)
                .one();
        if (order == null) return CommonResult.failed("璁㈠崟涓嶅瓨鍦?);
        if (order.getPaid() != null && order.getPaid()) return CommonResult.failed("璁㈠崟宸叉敮浠?);
        order.setPaid(true);
        order.setStatus(1);
        order.setPayTime(new Date());
        order.setPayType("yue");
        if (storeOrderService.updateById(order)) return CommonResult.success("鏀粯鎴愬姛");
        return CommonResult.failed("鏀粯澶辫触");
    }
}
