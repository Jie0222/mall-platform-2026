package com.example.crmeb.admin.controller.admin;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.example.crmeb.common.model.system.SystemStoreStaff;
import com.example.crmeb.common.request.PageParamRequest;
import com.example.crmeb.common.result.CommonResult;
import com.example.crmeb.service.service.SystemStoreStaffService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@Tag(name = "门店店员管理")
@RestController
@RequestMapping("/api/admin/system/store/staff")
public class SystemStoreStaffController {

    @Autowired
    private SystemStoreStaffService systemStoreStaffService;

    @Operation(summary = "门店店员列表")
    @GetMapping("/list")
    public CommonResult<?> list(PageParamRequest request) {
        Page<SystemStoreStaff> page = new Page<>(request.getPage(), request.getLimit());
        LambdaQueryWrapper<SystemStoreStaff> wrapper = new LambdaQueryWrapper<>();
        wrapper.orderByDesc(SystemStoreStaff::getId);
        return CommonResult.success(systemStoreStaffService.page(page, wrapper));
    }

    @Operation(summary = "门店店员详情")
    @GetMapping("/info")
    public CommonResult<?> info(@RequestParam Integer id) {
        return CommonResult.success(systemStoreStaffService.getById(id));
    }

    @Operation(summary = "新增门店店员")
    @PostMapping("/save")
    public CommonResult<?> save(@RequestBody SystemStoreStaff storeStaff) {
        if (systemStoreStaffService.save(storeStaff)) {
            return CommonResult.success();
        }
        return CommonResult.failed("新增失败");
    }

    @Operation(summary = "更新门店店员")
    @PostMapping("/update")
    public CommonResult<?> update(@RequestBody SystemStoreStaff storeStaff) {
        if (systemStoreStaffService.updateById(storeStaff)) {
            return CommonResult.success();
        }
        return CommonResult.failed("更新失败");
    }

    @Operation(summary = "删除门店店员")
    @GetMapping("/delete")
    public CommonResult<?> delete(@RequestParam Integer id) {
        if (systemStoreStaffService.removeById(id)) {
            return CommonResult.success();
        }
        return CommonResult.failed("删除失败");
    }
}
