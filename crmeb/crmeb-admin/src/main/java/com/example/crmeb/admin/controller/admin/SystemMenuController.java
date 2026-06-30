package com.example.crmeb.admin.controller.admin;

import com.example.crmeb.common.model.system.SystemMenu;
import com.example.crmeb.common.result.CommonResult;
import com.example.crmeb.service.service.SystemMenuService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@Tag(name = "菜单管理")
@RestController
@RequestMapping("/api/admin/system/menu")
public class SystemMenuController {

    @Autowired
    private SystemMenuService systemMenuService;

    @Operation(summary = "菜单列表")
    @GetMapping("/list")
    public CommonResult<?> list() {
        return CommonResult.success(systemMenuService.getMenuList(0));
    }

    @Operation(summary = "缓存菜单树")
    @GetMapping("/cache/tree")
    public CommonResult<?> cacheTree() {
        return CommonResult.success(systemMenuService.getMenuList(0));
    }

    @Operation(summary = "菜单详情")
    @GetMapping("/info/{id}")
    public CommonResult<?> info(@PathVariable Integer id) {
        return CommonResult.success(systemMenuService.getById(id));
    }

    @Operation(summary = "新增菜单")
    @PostMapping("/add")
    public CommonResult<?> save(@RequestBody SystemMenu menu) {
        if (systemMenuService.save(menu)) {
            return CommonResult.success();
        }
        return CommonResult.failed("新增失败");
    }

    @Operation(summary = "更新菜单")
    @PostMapping("/update")
    public CommonResult<?> update(@RequestBody SystemMenu menu) {
        if (systemMenuService.updateById(menu)) {
            return CommonResult.success();
        }
        return CommonResult.failed("更新失败");
    }

    @Operation(summary = "删除菜单")
    @PostMapping("/delete/{id}")
    public CommonResult<?> delete(@PathVariable Integer id) {
        if (systemMenuService.removeById(id)) {
            return CommonResult.success();
        }
        return CommonResult.failed("删除失败");
    }

    @Operation(summary = "修改菜单显示状态")
    @PostMapping("/updateShowStatus")
    public CommonResult<?> updateShowStatus(@RequestParam Integer id, @RequestParam Boolean isShow) { // 已修改
        SystemMenu menu = systemMenuService.getById(id);
        if (menu == null) {
            return CommonResult.failed("菜单不存在");
        }
        menu.setIsShow(isShow);
        if (systemMenuService.updateById(menu)) {
            return CommonResult.success();
        }
        return CommonResult.failed("修改状态失败");
    }
}
