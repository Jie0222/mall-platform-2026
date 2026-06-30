package com.example.crmeb.admin.controller.admin;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.example.crmeb.common.model.system.SystemGroup;
import com.example.crmeb.common.request.PageParamRequest;
import com.example.crmeb.common.result.CommonResult;
import com.example.crmeb.service.service.SystemGroupService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@Tag(name = "组合数据管理")
@RestController
@RequestMapping("/api/admin/system/group")
public class SystemGroupController {

    @Autowired
    private SystemGroupService systemGroupService;

    @Operation(summary = "组合数据列表")
    @GetMapping("/list")
    public CommonResult<?> list(PageParamRequest request) {
        Page<SystemGroup> page = new Page<>(request.getPage(), request.getLimit());
        LambdaQueryWrapper<SystemGroup> wrapper = new LambdaQueryWrapper<>();
        wrapper.orderByDesc(SystemGroup::getId);
        return CommonResult.success(systemGroupService.page(page, wrapper));
    }

    @Operation(summary = "组合数据详情")
    @GetMapping("/info")
    public CommonResult<?> info(@RequestParam Integer id) {
        return CommonResult.success(systemGroupService.getById(id));
    }

    @Operation(summary = "新增组合数据")
    @PostMapping("/save")
    public CommonResult<?> save(@RequestBody SystemGroup group) {
        if (systemGroupService.save(group)) {
            return CommonResult.success();
        }
        return CommonResult.failed("新增失败");
    }

    @Operation(summary = "更新组合数据")
    @PostMapping("/update")
    public CommonResult<?> update(@RequestBody SystemGroup group) {
        if (systemGroupService.updateById(group)) {
            return CommonResult.success();
        }
        return CommonResult.failed("更新失败");
    }

    @Operation(summary = "删除组合数据")
    @GetMapping("/delete")
    public CommonResult<?> delete(@RequestParam Integer id) {
        if (systemGroupService.removeById(id)) {
            return CommonResult.success();
        }
        return CommonResult.failed("删除失败");
    }
}
