package com.example.crmeb.admin.controller;

import com.example.crmeb.common.result.CommonResult;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

/**
 * 公开配置接口（前端域名/图片域名，无需认证）
 */
@Tag(name = "公开配置")
@RestController
@RequestMapping("/api/public/jsconfig/get")
public class PublicController {

    @Operation(summary = "获取前端域名")
    @GetMapping("/front/domain")
    public CommonResult<?> frontDomain() {
        return CommonResult.success("");
    }

    @Operation(summary = "获取图片域名")
    @GetMapping("/admin/mediadomain")
    public CommonResult<?> mediaDomain() {
        return CommonResult.success("");
    }
}
