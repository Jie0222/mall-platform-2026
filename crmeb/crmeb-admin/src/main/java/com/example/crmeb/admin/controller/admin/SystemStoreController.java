package com.example.crmeb.admin.controller.admin;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.example.crmeb.common.model.system.SystemStore;
import com.example.crmeb.common.request.PageParamRequest;
import com.example.crmeb.common.result.CommonResult;
import com.example.crmeb.service.service.SystemStoreService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@Tag(name = "门店管理")
@RestController
@RequestMapping("/api/admin/system/store")
public class SystemStoreController {

    @Autowired
    private SystemStoreService systemStoreService;

    @Operation(summary = "门店列表")
    @GetMapping("/list")
    public CommonResult<?> list(PageParamRequest request) {
        Page<SystemStore> page = new Page<>(request.getPage(), request.getLimit());
        LambdaQueryWrapper<SystemStore> wrapper = new LambdaQueryWrapper<>();
        wrapper.orderByDesc(SystemStore::getId);
        return CommonResult.success(systemStoreService.page(page, wrapper));
    }

    @Operation(summary = "门店详情")
    @GetMapping("/info")
    public CommonResult<?> info(@RequestParam Integer id) {
        return CommonResult.success(systemStoreService.getById(id));
    }

    @Operation(summary = "新增门店")
    @PostMapping("/save")
    public CommonResult<?> save(@RequestBody SystemStore store) {
        if (systemStoreService.save(store)) {
            return CommonResult.success();
        }
        return CommonResult.failed("新增失败");
    }

    @Operation(summary = "更新门店")
    @PostMapping("/update")
    public CommonResult<?> update(@RequestBody SystemStore store) {
        if (systemStoreService.updateById(store)) {
            return CommonResult.success();
        }
        return CommonResult.failed("更新失败");
    }

    @Operation(summary = "删除门店")
    @GetMapping("/delete")
    public CommonResult<?> delete(@RequestParam Integer id) {
        if (systemStoreService.removeById(id)) {
            return CommonResult.success();
        }
        return CommonResult.failed("删除失败");
    }
}
