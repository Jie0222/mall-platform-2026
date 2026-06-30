package com.example.crmeb.admin.controller.front;

import com.example.crmeb.common.result.CommonResult;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * 拼团接口（简化版：StoreCombinationService 已随营销模块移除，返回空列表）
 */
@Tag(name = "拼团")
@RestController
@RequestMapping("/api/front/combination")
public class CombinationController {

    @Operation(summary = "拼团商品列表")
    @GetMapping("/list")
    public CommonResult<?> list() {
        return CommonResult.success(List.of());
    }
}
