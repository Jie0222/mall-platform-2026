package com.example.crmeb.admin.controller.front;

import com.example.crmeb.common.result.CommonResult;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * 城市接口（简化版：SystemCityService 已随设置模块移除，返回空列表）
 */
@Tag(name = "城市")
@RestController
@RequestMapping("/api/front/city")
public class CityController {

    @Operation(summary = "按父ID查询城市")
    @GetMapping("/list/{parentId}")
    public CommonResult<?> list(@PathVariable Integer parentId) {
        return CommonResult.success(List.of());
    }
}
