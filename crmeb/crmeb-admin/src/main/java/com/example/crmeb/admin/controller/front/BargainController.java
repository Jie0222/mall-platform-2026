package com.example.crmeb.admin.controller.front;

import com.example.crmeb.common.result.CommonResult;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

/**
 * 砍价接口（简化版：StoreBargainService 已随营销模块移除，返回空数据）
 */
@Tag(name = "砍价")
@RestController
@RequestMapping("/api/front/bargain")
public class BargainController {

    @Operation(summary = "砍价商品列表")
    @GetMapping("/list")
    public CommonResult<?> list() {
        return CommonResult.success(List.of());
    }

    @Operation(summary = "砍价商品详情")
    @GetMapping("/detail/{id}")
    public CommonResult<?> detail(@PathVariable Integer id) {
        return CommonResult.success(null);
    }

    @Operation(summary = "发起砍价")
    @PostMapping("/start")
    public CommonResult<?> start(@RequestBody Map<String, Integer> params) {
        return CommonResult.failed("砍价功能已下线");
    }

    @Operation(summary = "帮砍")
    @PostMapping("/help")
    public CommonResult<?> help(@RequestBody Map<String, Integer> params) {
        return CommonResult.failed("砍价功能已下线");
    }

    @Operation(summary = "获取用户砍价状态")
    @GetMapping("/user/status")
    public CommonResult<?> userStatus(@RequestParam Integer bargainId, @RequestParam Integer uid) {
        return CommonResult.success(Map.of());
    }
}
