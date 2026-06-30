package com.example.crmeb.admin.controller.admin;

import com.example.crmeb.common.model.system.SystemConfig;
import com.example.crmeb.common.result.CommonResult;
import com.example.crmeb.service.service.SystemConfigService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.Map;

@Tag(name = "系统配置管理")
@RestController
@RequestMapping("/api/admin/system/config")
public class SystemConfigController {

    @Autowired
    private SystemConfigService systemConfigService;

    @Operation(summary = "获取所有配置")
    @GetMapping("/info")
    public CommonResult<?> info() {
        return CommonResult.success(systemConfigService.list());
    }

    @Operation(summary = "获取站点Logo")
    @GetMapping("/get/site/logo")
    public CommonResult<?> getSiteLogo() {
        Map<String, Object> result = new HashMap<>();
        result.put("logo", "");
        result.put("siteName", "CRMEB管理后台");
        return CommonResult.success(result);
    }

    @Operation(summary = "获取上传类型")
    @GetMapping("/get/upload/type")
    public CommonResult<?> getUploadType() {
        Map<String, Object> result = new HashMap<>();
        result.put("uploadType", "local");
        return CommonResult.success(result);
    }

    @Operation(summary = "保存配置")
    @PostMapping("/saveuniq")
    public CommonResult<?> saveuniq(@RequestBody Map<String, String> body) {
        for (Map.Entry<String, String> entry : body.entrySet()) {
            systemConfigService.saveConfig(entry.getKey(), entry.getValue());
        }
        return CommonResult.success();
    }

    @Operation(summary = "获取主题颜色")
    @GetMapping("/get/change/color")
    public CommonResult<?> getChangeColor() {
        Map<String, Object> result = new HashMap<>();
        result.put("color", "#1890FF");
        return CommonResult.success(result);
    }

    @Operation(summary = "保存主题颜色")
    @PostMapping("/save/change/color")
    public CommonResult<?> saveChangeColor(@RequestBody Map<String, String> body) {
        return CommonResult.success();
    }
}
