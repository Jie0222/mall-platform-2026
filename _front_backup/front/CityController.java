package com.example.crmeb.admin.controller.front;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.example.crmeb.common.model.system.SystemCity;
import com.example.crmeb.common.result.CommonResult;
import com.example.crmeb.service.service.SystemCityService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Tag(name = "鍩庡競")
@RestController
@RequestMapping("/api/front/city")
public class CityController {

    @Autowired
    private SystemCityService systemCityService;

    @Operation(summary = "鎸夌埗ID鏌ヨ鍩庡競")
    @GetMapping("/list/{parentId}")
    public CommonResult<?> list(@PathVariable Integer parentId) {
        LambdaQueryWrapper<SystemCity> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(SystemCity::getParentId, parentId).orderByAsc(SystemCity::getId);
        List<SystemCity> list = systemCityService.list(wrapper);
        return CommonResult.success(list);
    }
}
