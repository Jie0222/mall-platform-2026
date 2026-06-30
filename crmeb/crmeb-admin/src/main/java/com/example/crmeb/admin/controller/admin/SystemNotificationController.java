package com.example.crmeb.admin.controller.admin;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.example.crmeb.common.model.system.SystemNotification;
import com.example.crmeb.common.request.PageParamRequest;
import com.example.crmeb.common.result.CommonResult;
import com.example.crmeb.service.service.SystemNotificationService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@Tag(name = "通知设置管理")
@RestController
@RequestMapping("/api/admin/system/notification")
public class SystemNotificationController {

    @Autowired
    private SystemNotificationService systemNotificationService;

    @Operation(summary = "通知设置列表")
    @GetMapping("/list")
    public CommonResult<?> list(PageParamRequest request) {
        Page<SystemNotification> page = new Page<>(request.getPage(), request.getLimit());
        LambdaQueryWrapper<SystemNotification> wrapper = new LambdaQueryWrapper<>();
        wrapper.orderByDesc(SystemNotification::getId);
        return CommonResult.success(systemNotificationService.page(page, wrapper));
    }

    @Operation(summary = "更新通知设置")
    @PostMapping("/update")
    public CommonResult<?> update(@RequestBody SystemNotification notification) {
        if (systemNotificationService.updateById(notification)) {
            return CommonResult.success();
        }
        return CommonResult.failed("更新失败");
    }

    @Operation(summary = "通知详情")
    @GetMapping("/detail")
    public CommonResult<?> detail(@RequestParam String detailType, @RequestParam Integer id) { // 已修改
        return CommonResult.success(systemNotificationService.getById(id));
    }
}
