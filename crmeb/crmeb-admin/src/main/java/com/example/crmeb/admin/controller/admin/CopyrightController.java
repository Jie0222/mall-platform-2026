package com.example.crmeb.admin.controller.admin;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.example.crmeb.common.model.copyright.Copyright;
import com.example.crmeb.common.result.CommonResult;
import com.example.crmeb.service.service.CopyrightService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@Tag(name = "版权管理")
@RestController
@RequestMapping("/api/admin/copyright")
public class CopyrightController {

    @Autowired
    private CopyrightService copyrightService;

    @Operation(summary = "获取版权信息")
    @GetMapping({"/info", "/get/info"})
    public CommonResult<?> info() {
        LambdaQueryWrapper<Copyright> wrapper = new LambdaQueryWrapper<>();
        wrapper.last("LIMIT 1");
        return CommonResult.success(copyrightService.getOne(wrapper));
    }

    @Operation(summary = "保存版权信息")
    @PostMapping("/save")
    public CommonResult<?> save(@RequestBody Copyright entity) {
        if (copyrightService.saveOrUpdate(entity)) return CommonResult.success();
        return CommonResult.failed("保存失败");
    }
}
