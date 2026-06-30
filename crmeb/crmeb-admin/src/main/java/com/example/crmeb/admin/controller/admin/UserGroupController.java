package com.example.crmeb.admin.controller.admin;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.example.crmeb.common.model.user.UserGroup;
import com.example.crmeb.common.request.PageParamRequest;
import com.example.crmeb.common.result.CommonResult;
import com.example.crmeb.service.service.UserGroupService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@Tag(name = "用户分组管理")
@RestController
@RequestMapping("/api/admin/user/group")
public class UserGroupController {

    @Autowired
    private UserGroupService userGroupService;

    @Operation(summary = "用户分组列表")
    @GetMapping("/list")
    public CommonResult<?> list(PageParamRequest request) {
        Page<UserGroup> page = new Page<>(request.getPage(), request.getLimit());
        LambdaQueryWrapper<UserGroup> wrapper = new LambdaQueryWrapper<>();
        wrapper.orderByDesc(UserGroup::getId);
        return CommonResult.success(userGroupService.page(page, wrapper));
    }

    @Operation(summary = "用户分组详情")
    @GetMapping("/info")
    public CommonResult<?> info(@RequestParam Integer id) {
        return CommonResult.success(userGroupService.getById(id));
    }

    @Operation(summary = "新增用户分组")
    @PostMapping("/save")
    public CommonResult<?> save(@RequestBody UserGroup userGroup) {
        if (userGroupService.save(userGroup)) {
            return CommonResult.success();
        }
        return CommonResult.failed("新增失败");
    }

    @Operation(summary = "更新用户分组")
    @PostMapping("/update")
    public CommonResult<?> update(@RequestBody UserGroup userGroup) {
        if (userGroupService.updateById(userGroup)) {
            return CommonResult.success();
        }
        return CommonResult.failed("更新失败");
    }

    @Operation(summary = "删除用户分组")
    @GetMapping("/delete")
    public CommonResult<?> delete(@RequestParam Integer id) {
        if (userGroupService.removeById(id)) {
            return CommonResult.success();
        }
        return CommonResult.failed("删除失败");
    }
}
