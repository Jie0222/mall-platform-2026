package com.example.crmeb.admin.controller;

import com.example.crmeb.common.result.CommonResult;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.HashMap;
import java.util.Map;

/**
 * 根路径控制器：避免直接访问 http://localhost:8080/ 时返回 500 No static resource
 */
@Tag(name = "根路径")
@RestController
public class RootController {

    @Operation(summary = "服务欢迎页")
    @GetMapping("/")
    public CommonResult<?> index() {
        Map<String, Object> data = new HashMap<>();
        data.put("name", "CRMEB 简化版后端服务");
        data.put("status", "running");
        data.put("apiPrefix", "/api");
        data.put("frontApi", "/api/front");
        data.put("adminApi", "/api/admin");
        data.put("docs", "/doc.html");
        return CommonResult.success(data);
    }
}
