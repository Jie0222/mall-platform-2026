package com.example.crmeb.admin.controller.admin;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.example.crmeb.common.model.system.SystemFormTemp;
import com.example.crmeb.common.request.PageParamRequest;
import com.example.crmeb.common.result.CommonResult;
import com.example.crmeb.service.service.SystemFormTempService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@Tag(name = "表单模板管理")
@RestController
@RequestMapping("/api/admin/system/form/temp")
public class SystemFormTempController {

    @Autowired
    private SystemFormTempService systemFormTempService;

    @Operation(summary = "表单模板列表")
    @GetMapping("/list")
    public CommonResult<?> list(PageParamRequest request) {
        Page<SystemFormTemp> page = new Page<>(request.getPage(), request.getLimit());
        LambdaQueryWrapper<SystemFormTemp> wrapper = new LambdaQueryWrapper<>();
        wrapper.orderByDesc(SystemFormTemp::getId);
        return CommonResult.success(systemFormTempService.page(page, wrapper));
    }

    @Operation(summary = "表单模板详情")
    @GetMapping("/info/{id}")
    public CommonResult<?> info(@PathVariable Integer id) {
        return CommonResult.success(systemFormTempService.getById(id));
    }

    @Operation(summary = "表单模板详情（GET兼容）")
    @GetMapping("/info")
    public CommonResult<?> infoByQuery(@RequestParam Integer id) { // 已修改
        return CommonResult.success(systemFormTempService.getById(id));
    }

    @Operation(summary = "新增表单模板")
    @PostMapping("/save")
    public CommonResult<?> save(@RequestBody SystemFormTemp formTemp) {
        if (systemFormTempService.save(formTemp)) {
            return CommonResult.success();
        }
        return CommonResult.failed("新增失败");
    }

    @Operation(summary = "更新表单模板")
    @PostMapping("/update")
    public CommonResult<?> update(@RequestBody SystemFormTemp formTemp) {
        if (systemFormTempService.updateById(formTemp)) {
            return CommonResult.success();
        }
        return CommonResult.failed("更新失败");
    }

    @Operation(summary = "删除表单模板")
    @PostMapping("/delete/{id}")
    public CommonResult<?> delete(@PathVariable Integer id) {
        if (systemFormTempService.removeById(id)) {
            return CommonResult.success();
        }
        return CommonResult.failed("删除失败");
    }
}
