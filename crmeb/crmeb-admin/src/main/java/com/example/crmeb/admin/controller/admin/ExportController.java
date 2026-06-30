package com.example.crmeb.admin.controller.admin;

import com.example.crmeb.common.result.CommonResult;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.web.bind.annotation.*;

import java.util.*;

@Tag(name = "数据导出")
@RestController
@RequestMapping("/api/admin/export/excel")
public class ExportController {

    @Operation(summary = "导出商品")
    @GetMapping("/product")
    public CommonResult<?> exportProduct() {
        return CommonResult.success(new ArrayList<>());
    }

    @Operation(summary = "导出订单")
    @GetMapping("/order")
    public CommonResult<?> exportOrder() {
        return CommonResult.success(new ArrayList<>());
    }
}