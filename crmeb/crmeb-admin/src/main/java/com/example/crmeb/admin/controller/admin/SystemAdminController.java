package com.example.crmeb.admin.controller.admin;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.example.crmeb.common.model.system.SystemAdmin;
import com.example.crmeb.common.request.PageParamRequest;
import com.example.crmeb.common.result.CommonResult;
import com.example.crmeb.service.service.SystemAdminService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.web.bind.annotation.*;

@Tag(name = "管理员管理")
@RestController
@RequestMapping("/api/admin/system/admin")
public class SystemAdminController {

    @Autowired
    private SystemAdminService systemAdminService;

    @Autowired
    private PasswordEncoder passwordEncoder;

    @Operation(summary = "管理员列表")
    @GetMapping("/list")
    public CommonResult<?> list(PageParamRequest request) {
        Page<SystemAdmin> page = new Page<>(request.getPage(), request.getLimit());
        LambdaQueryWrapper<SystemAdmin> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(SystemAdmin::getIsDel, false);
        wrapper.orderByDesc(SystemAdmin::getId);
        return CommonResult.success(systemAdminService.page(page, wrapper));
    }

    @Operation(summary = "管理员详情")
    @GetMapping("/info")
    public CommonResult<?> info(@RequestParam Integer id) {
        return CommonResult.success(systemAdminService.getById(id));
    }

    @Operation(summary = "新增管理员")
    @PostMapping("/save")
    public CommonResult<?> save(@RequestBody SystemAdmin admin) {
        admin.setPwd(passwordEncoder.encode(admin.getPwd()));
        if (systemAdminService.save(admin)) {
            return CommonResult.success();
        }
        return CommonResult.failed("新增失败");
    }

    @Operation(summary = "更新管理员")
    @PostMapping("/update")
    public CommonResult<?> update(@RequestBody SystemAdmin admin) {
        if (systemAdminService.updateById(admin)) {
            return CommonResult.success();
        }
        return CommonResult.failed("更新失败");
    }

    @Operation(summary = "删除管理员")
    @GetMapping("/delete")
    public CommonResult<?> delete(@RequestParam Integer id) {
        SystemAdmin admin = systemAdminService.getById(id);
        if (admin == null) {
            return CommonResult.failed("管理员不存在");
        }
        admin.setIsDel(true);
        if (systemAdminService.updateById(admin)) {
            return CommonResult.success();
        }
        return CommonResult.failed("删除失败");
    }

    @Operation(summary = "修改管理员状态")
    @PostMapping("/status/{id}")
    public CommonResult<?> status(@PathVariable Integer id) {
        SystemAdmin admin = systemAdminService.getById(id);
        if (admin == null) {
            return CommonResult.failed("管理员不存在");
        }
        admin.setStatus(!admin.getStatus());
        if (systemAdminService.updateById(admin)) {
            return CommonResult.success();
        }
        return CommonResult.failed("修改状态失败");
    }

    @Operation(summary = "修改管理员状态（GET兼容）")
    @GetMapping("/updateStatus")
    public CommonResult<?> updateStatus(@RequestParam Integer id) { // 已修改
        SystemAdmin admin = systemAdminService.getById(id);
        if (admin == null) {
            return CommonResult.failed("管理员不存在");
        }
        admin.setStatus(!admin.getStatus());
        if (systemAdminService.updateById(admin)) {
            return CommonResult.success();
        }
        return CommonResult.failed("修改状态失败");
    }
}
