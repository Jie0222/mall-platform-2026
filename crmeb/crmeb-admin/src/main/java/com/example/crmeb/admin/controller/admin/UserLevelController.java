package com.example.crmeb.admin.controller.admin;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.example.crmeb.common.model.user.UserLevel;
import com.example.crmeb.common.request.PageParamRequest;
import com.example.crmeb.common.result.CommonResult;
import com.example.crmeb.service.service.UserLevelService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@Tag(name = "用户等级管理")
@RestController
@RequestMapping("/api/admin/user/level")
public class UserLevelController {

    @Autowired
    private UserLevelService userLevelService;

    @Operation(summary = "用户等级列表")
    @GetMapping("/list")
    public CommonResult<?> list(PageParamRequest request) {
        Page<UserLevel> page = new Page<>(request.getPage(), request.getLimit());
        LambdaQueryWrapper<UserLevel> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(UserLevel::getIsDel, false);
        wrapper.orderByDesc(UserLevel::getId);
        return CommonResult.success(userLevelService.page(page, wrapper));
    }

    @Operation(summary = "用户等级详情")
    @GetMapping("/info/{id}")
    public CommonResult<?> info(@PathVariable Integer id) {
        return CommonResult.success(userLevelService.getById(id));
    }

    @Operation(summary = "新增用户等级")
    @PostMapping("/save")
    public CommonResult<?> save(@RequestBody UserLevel userLevel) {
        if (userLevelService.save(userLevel)) {
            return CommonResult.success();
        }
        return CommonResult.failed("新增失败");
    }

    @Operation(summary = "更新用户等级")
    @PostMapping("/update")
    public CommonResult<?> update(@RequestBody UserLevel userLevel) {
        if (userLevelService.updateById(userLevel)) {
            return CommonResult.success();
        }
        return CommonResult.failed("更新失败");
    }

    @Operation(summary = "删除用户等级")
    @PostMapping("/delete/{id}")
    public CommonResult<?> delete(@PathVariable Integer id) {
        if (userLevelService.removeById(id)) {
            return CommonResult.success();
        }
        return CommonResult.failed("删除失败");
    }
}
