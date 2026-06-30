package com.example.crmeb.admin.controller.admin;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.example.crmeb.common.model.order.StoreOrder;
import com.example.crmeb.common.request.PageParamRequest;
import com.example.crmeb.common.result.CommonResult;
import com.example.crmeb.service.service.StoreOrderService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.Map;

@Tag(name = "订单管理")
@RestController
@RequestMapping("/api/admin/store/order")
public class StoreOrderController {

    @Autowired
    private StoreOrderService storeOrderService;

    @Operation(summary = "订单列表")
    @GetMapping("/list")
    public CommonResult<?> list(PageParamRequest request) {
        return CommonResult.success(storeOrderService.getAdminList(request));
    }

    @Operation(summary = "订单详情")
    @GetMapping("/info")
    public CommonResult<?> info(@RequestParam Integer id) {
        return CommonResult.success(storeOrderService.getById(id));
    }

    @Operation(summary = "更新订单")
    @PostMapping("/update")
    public CommonResult<?> update(@RequestBody StoreOrder entity) {
        if (storeOrderService.updateById(entity)) return CommonResult.success();
        return CommonResult.failed("更新失败");
    }

    @Operation(summary = "面单默认配置信息")
    @GetMapping("/sheet/info")
    public CommonResult<?> sheetInfo() {
        Map<String, Object> result = new HashMap<>();
        result.put("exportToName", "发货人");
        result.put("exportToTel", "13800000000");
        result.put("exportToAddress", "默认发货地址");
        result.put("exportSiid", "");
        return CommonResult.success(result);
    }

    @Operation(summary = "发货")
    @PostMapping("/send")
    public CommonResult<?> send(@RequestBody Map<String, Object> body) {
        String orderNo = (String) body.get("orderNo");
        StoreOrder order = storeOrderService.getByOrderId(orderNo);
        if (order == null) {
            return CommonResult.failed("订单不存在");
        }
        // 更新发货信息
        String deliveryType = (String) body.get("deliveryType");
        if (deliveryType != null) order.setDeliveryType(deliveryType);
        String deliveryName = (String) body.get("deliveryName");
        if (deliveryName != null) order.setDeliveryName(deliveryName);
        String expressNumber = (String) body.get("expressNumber");
        if (expressNumber != null) order.setDeliveryId(expressNumber);
        String expressCode = (String) body.get("expressCode");
        if (expressCode != null) order.setDeliveryCode(expressCode);
        order.setStatus(1); // 已发货
        if (storeOrderService.updateById(order)) return CommonResult.success();
        return CommonResult.failed("发货失败");
    }

    @Operation(summary = "修改快递单号")
    @PostMapping("/update/tracking/number")
    public CommonResult<?> updateTrackingNumber(@RequestBody Map<String, Object> body) {
        String orderNo = (String) body.get("orderNo");
        StoreOrder order = storeOrderService.getByOrderId(orderNo);
        if (order == null) {
            return CommonResult.failed("订单不存在");
        }
        String expressNumber = (String) body.get("expressNumber");
        if (expressNumber != null) order.setDeliveryId(expressNumber);
        String expressCode = (String) body.get("expressCode");
        if (expressCode != null) order.setDeliveryCode(expressCode);
        String deliveryName = (String) body.get("deliveryName");
        if (deliveryName != null) order.setDeliveryName(deliveryName);
        if (storeOrderService.updateById(order)) return CommonResult.success();
        return CommonResult.failed("修改失败");
    }

    @Operation(summary = "订单状态数量")
    @GetMapping("/status/num")
    public CommonResult<?> statusNum() {
        Map<String, Object> result = new HashMap<>();
        LambdaQueryWrapper<StoreOrder> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(StoreOrder::getIsDel, false);
        result.put("all", storeOrderService.count(wrapper));
        wrapper.eq(StoreOrder::getStatus, 0);
        result.put("unshipped", storeOrderService.count(wrapper));
        return CommonResult.success(result);
    }

    @Operation(summary = "删除订单")
    @GetMapping("/delete")
    public CommonResult<?> delete(@RequestParam Integer id) {
        StoreOrder order = storeOrderService.getById(id);
        if (order == null) return CommonResult.failed("订单不存在");
        order.setIsDel(true);
        if (storeOrderService.updateById(order)) return CommonResult.success();
        return CommonResult.failed("删除失败");
    }

    @Operation(summary = "订单备注")
    @GetMapping("/mark")
    public CommonResult<?> mark(@RequestParam Integer id, @RequestParam String mark) {
        StoreOrder order = storeOrderService.getById(id);
        if (order == null) return CommonResult.failed("订单不存在");
        order.setRemark(mark);
        if (storeOrderService.updateById(order)) return CommonResult.success();
        return CommonResult.failed("备注失败");
    }

    @Operation(summary = "拒绝退款")
    @GetMapping("/refund/refuse")
    public CommonResult<?> refundRefuse(@RequestParam Integer id) {
        StoreOrder order = storeOrderService.getById(id);
        if (order == null) return CommonResult.failed("订单不存在");
        order.setRefundStatus(2); // 拒绝退款
        if (storeOrderService.updateById(order)) return CommonResult.success();
        return CommonResult.failed("操作失败");
    }

    @Operation(summary = "退款")
    @GetMapping("/refund")
    public CommonResult<?> refund(@RequestParam Integer id) {
        StoreOrder order = storeOrderService.getById(id);
        if (order == null) return CommonResult.failed("订单不存在");
        order.setRefundStatus(1); // 已退款
        order.setStatus(2); // 已退款
        if (storeOrderService.updateById(order)) return CommonResult.success();
        return CommonResult.failed("退款失败");
    }

    @Operation(summary = "订单统计")
    @GetMapping("/statistics")
    public CommonResult<?> statistics() {
        Map<String, Object> result = new HashMap<>();
        result.put("orderCount", storeOrderService.count());
        return CommonResult.success(result);
    }

    @Operation(summary = "订单时间信息")
    @GetMapping("/time")
    public CommonResult<?> time(@RequestParam Integer id) {
        StoreOrder order = storeOrderService.getById(id);
        if (order == null) return CommonResult.failed("订单不存在");
        Map<String, Object> result = new HashMap<>();
        result.put("createTime", order.getCreateTime());
        result.put("payTime", order.getPayTime());
        result.put("fissTime", order.getFissTime());
        result.put("finshtime", order.getFinshtime());
        return CommonResult.success(result);
    }

    @Operation(summary = "订单列表数据统计")
    @GetMapping("/list/data")
    public CommonResult<?> listData() {
        Map<String, Object> result = new HashMap<>();
        LambdaQueryWrapper<StoreOrder> todayWrapper = new LambdaQueryWrapper<>();
        todayWrapper.apply("date(create_time) = curdate()");
        result.put("orderCount", storeOrderService.count(todayWrapper));
        result.put("totalOrderCount", storeOrderService.count());
        LambdaQueryWrapper<StoreOrder> paidWrapper = new LambdaQueryWrapper<>();
        paidWrapper.apply("date(create_time) = curdate()").eq(StoreOrder::getPaid, true);
        result.put("sumPrice", storeOrderService.list(paidWrapper).stream()
                .map(StoreOrder::getPayPrice).reduce(java.math.BigDecimal.ZERO, java.math.BigDecimal::add));
        return CommonResult.success(result);
    }

    @Operation(summary = "订单状态记录")
    @GetMapping("/status/list")
    public CommonResult<?> statusList(@RequestParam Integer id) {
        StoreOrder order = storeOrderService.getById(id);
        if (order == null) return CommonResult.failed("订单不存在");
        java.util.List<Map<String, Object>> list = new java.util.ArrayList<>();
        Map<String, Object> item = new HashMap<>();
        item.put("createTime", order.getCreateTime());
        item.put("status", order.getStatus());
        item.put("remark", "订单创建");
        list.add(item);
        return CommonResult.success(list);
    }

    @Operation(summary = "核销订单")
    @GetMapping("/writeUpdate/{vCode}")
    public CommonResult<?> writeUpdate(@PathVariable String vCode) {
        LambdaQueryWrapper<StoreOrder> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(StoreOrder::getVerifyCode, vCode);
        StoreOrder order = storeOrderService.getOne(wrapper);
        if (order == null) return CommonResult.failed("核销码无效");
        order.setVerifyStatus(true);
        order.setVerifyServiceTime(new java.util.Date());
        order.setStatus(3);
        storeOrderService.updateById(order);
        return CommonResult.success();
    }

    @Operation(summary = "核销码查询待核销订单")
    @GetMapping("/writeConfirm/{vCode}")
    public CommonResult<?> writeConfirm(@PathVariable String vCode) {
        LambdaQueryWrapper<StoreOrder> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(StoreOrder::getVerifyCode, vCode).eq(StoreOrder::getVerifyStatus, false);
        StoreOrder order = storeOrderService.getOne(wrapper);
        if (order == null) return CommonResult.failed("未找到待核销订单");
        return CommonResult.success(order);
    }

    @Operation(summary = "核销订单月列表")
    @GetMapping("/statisticsData")
    public CommonResult<?> statisticsData() {
        Map<String, Object> result = new HashMap<>();
        result.put("statistics", new java.util.ArrayList<>());
        return CommonResult.success(result);
    }

    @Operation(summary = "一键改价")
    @PostMapping("/update/price")
    public CommonResult<?> updatePrice(@RequestBody Map<String, Object> body) {
        Integer id = body.get("id") != null ? Integer.valueOf(body.get("id").toString()) : null;
        if (id == null) return CommonResult.failed("订单ID不能为空");
        StoreOrder order = storeOrderService.getById(id);
        if (order == null) return CommonResult.failed("订单不存在");
        if (body.containsKey("totalPrice")) {
            order.setTotalPrice(new java.math.BigDecimal(body.get("totalPrice").toString()));
        }
        if (body.containsKey("payPrice")) {
            order.setPayPrice(new java.math.BigDecimal(body.get("payPrice").toString()));
        }
        storeOrderService.updateById(order);
        return CommonResult.success();
    }

    @Operation(summary = "物流信息查询")
    @GetMapping("/getLogisticsInfo")
    public CommonResult<?> getLogisticsInfo(@RequestParam Integer id) {
        StoreOrder order = storeOrderService.getById(id);
        if (order == null) return CommonResult.failed("订单不存在");
        Map<String, Object> result = new HashMap<>();
        result.put("deliveryName", order.getDeliveryName());
        result.put("deliveryCode", order.getDeliveryCode());
        result.put("deliveryId", order.getDeliveryId());
        return CommonResult.success(result);
    }
}
