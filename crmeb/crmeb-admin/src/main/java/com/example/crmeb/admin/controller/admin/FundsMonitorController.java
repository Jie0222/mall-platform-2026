package com.example.crmeb.admin.controller.admin;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.example.crmeb.common.model.finance.FundsMonitor;
import com.example.crmeb.common.request.PageParamRequest;
import com.example.crmeb.common.result.CommonResult;
import com.example.crmeb.service.service.FundsMonitorService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@Tag(name = "资金监控管理")
@RestController
@RequestMapping("/api/admin/funds")
public class FundsMonitorController {

    @Autowired
    private FundsMonitorService fundsMonitorService;

    @Operation(summary = "列表")
    @GetMapping("/list")
    public CommonResult<?> list(PageParamRequest request) {
        Page<FundsMonitor> page = new Page<>(request.getPage(), request.getLimit());
        LambdaQueryWrapper<FundsMonitor> wrapper = new LambdaQueryWrapper<>();
        wrapper.orderByDesc(FundsMonitor::getId);
        return CommonResult.success(fundsMonitorService.page(page, wrapper));
    }
}
