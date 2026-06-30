package com.example.crmeb.admin.controller.front;

import com.example.crmeb.common.result.CommonResult;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * 秒杀接口（简化版：StoreSeckillService 已随营销模块移除，返回空列表）
 */
@Tag(name = "秒杀")
@RestController
@RequestMapping("/api/front/seckill")
public class SeckillController {

    @Operation(summary = "秒杀首页")
    @GetMapping("/index")
    public CommonResult<?> index() {
        return CommonResult.success(List.of());
    }

    @Operation(summary = "秒杀商品列表")
    @GetMapping("/list")
    public CommonResult<?> list() {
        return CommonResult.success(List.of());
    }
}
