package com.example.crmeb.admin.controller.admin;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.example.crmeb.common.model.system.SystemUserLevel;
import com.example.crmeb.common.request.PageParamRequest;
import com.example.crmeb.common.result.CommonResult;
import com.example.crmeb.service.service.SystemUserLevelService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@Tag(name = "系统用户等级管理")
@RestController
@RequestMapping("/api/admin/system/user/level")
public class SystemUserLevelController {

    @Autowired
    private SystemUserLevelService systemUserLevelService;

    @Operation(summary = "系统用户等级列表")
    @GetMapping("/list")
    public CommonResult<?> list(PageParamRequest request) {
        Page<SystemUserLevel> page = new Page<>(request.getPage(), request.getLimit());
        LambdaQueryWrapper<SystemUserLevel> wrapper = new LambdaQueryWrapper<>();
        wrapper.orderByDesc(SystemUserLevel::getId);
        return CommonResult.success(systemUserLevelService.page(page, wrapper));
    }

    @Operation(summary = "系统用户等级详情")
    @GetMapping("/info")
    public CommonResult<?> info(@RequestParam Integer id) {
        return CommonResult.success(systemUserLevelService.getById(id));
    }

    @Operation(summary = "新增系统用户等级")
    @PostMapping("/save")
    public CommonResult<?> save(@RequestBody SystemUserLevel userLevel) {
        if (systemUserLevelService.save(userLevel)) {
            return CommonResult.success();
        }
        return CommonResult.failed("新增失败");
    }

    @Operation(summary = "更新系统用户等级")
    @PostMapping({"/update", "/update/{id}"})
    public CommonResult<?> update(@PathVariable(required = false) Integer id,
                                   @RequestBody SystemUserLevel userLevel) {
        if (id != null) {
            userLevel.setId(id);
        }
        if (systemUserLevelService.updateById(userLevel)) {
            return CommonResult.success();
        }
        return CommonResult.failed("更新失败");
    }

    @Operation(summary = "删除系统用户等级")
    @GetMapping("/delete")
    public CommonResult<?> delete(@RequestParam(required = false) Integer id) {
        if (id == null) {
            return CommonResult.failed("参数id不能为空");
        }
        if (systemUserLevelService.removeById(id)) {
            return CommonResult.success();
        }
        return CommonResult.failed("删除失败");
    }

    @Operation(summary = "删除系统用户等级（POST兼容）")
    @PostMapping("/delete/{id}")
    public CommonResult<?> deleteByPath(@PathVariable Integer id) {
        if (systemUserLevelService.removeById(id)) {
            return CommonResult.success();
        }
        return CommonResult.failed("删除失败");
    }

    @Operation(summary = "是否使用")
    @PostMapping("/use")
    public CommonResult<?> use(@RequestBody SystemUserLevel userLevel) {
        if (userLevel.getId() != null) {
            SystemUserLevel entity = systemUserLevelService.getById(userLevel.getId());
            if (entity != null) {
                entity.setIsShow(userLevel.getIsShow());
                systemUserLevelService.updateById(entity);
                return CommonResult.success();
            }
        }
        return CommonResult.failed("操作失败");
    }
}
