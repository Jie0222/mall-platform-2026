package com.example.crmeb.admin.controller.admin;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.example.crmeb.common.model.system.SystemRole;
import com.example.crmeb.common.request.PageParamRequest;
import com.example.crmeb.common.result.CommonResult;
import com.example.crmeb.service.service.SystemRoleService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@Tag(name = "角色管理")
@RestController
@RequestMapping("/api/admin/system/role")
public class SystemRoleController {

    @Autowired
    private SystemRoleService systemRoleService;

    @Operation(summary = "角色列表")
    @GetMapping("/list")
    public CommonResult<?> list(PageParamRequest request) {
        Page<SystemRole> page = new Page<>(request.getPage(), request.getLimit());
        LambdaQueryWrapper<SystemRole> wrapper = new LambdaQueryWrapper<>();
        wrapper.orderByDesc(SystemRole::getId);
        return CommonResult.success(systemRoleService.page(page, wrapper));
    }

    @Operation(summary = "角色详情")
    @GetMapping("/info")
    public CommonResult<?> info(@RequestParam Integer id) {
        return CommonResult.success(systemRoleService.getById(id));
    }

    @Operation(summary = "新增角色")
    @PostMapping("/save")
    public CommonResult<?> save(@RequestBody SystemRole role) {
        if (systemRoleService.save(role)) {
            return CommonResult.success();
        }
        return CommonResult.failed("新增失败");
    }

    @Operation(summary = "更新角色")
    @PostMapping("/update")
    public CommonResult<?> update(@RequestBody SystemRole role) {
        if (systemRoleService.updateById(role)) {
            return CommonResult.success();
        }
        return CommonResult.failed("更新失败");
    }

    @Operation(summary = "删除角色")
    @GetMapping("/delete")
    public CommonResult<?> delete(@RequestParam Integer id) {
        if (systemRoleService.removeById(id)) {
            return CommonResult.success();
        }
        return CommonResult.failed("删除失败");
    }

    @Operation(summary = "修改角色状态")
    @PostMapping("/update/status")
    public CommonResult<?> updateStatus(@RequestParam Integer id, @RequestParam Boolean status) { // 已修改
        SystemRole role = systemRoleService.getById(id);
        if (role == null) {
            return CommonResult.failed("角色不存在");
        }
        role.setStatus(status);
        if (systemRoleService.updateById(role)) {
            return CommonResult.success();
        }
        return CommonResult.failed("修改状态失败");
    }
}
