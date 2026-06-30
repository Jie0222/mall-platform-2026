package com.example.crmeb.admin.controller.admin;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.example.crmeb.common.model.user.UserTag;
import com.example.crmeb.common.request.PageParamRequest;
import com.example.crmeb.common.result.CommonResult;
import com.example.crmeb.service.service.UserTagService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@Tag(name = "用户标签管理")
@RestController
@RequestMapping("/api/admin/user/tag")
public class UserTagController {

    @Autowired
    private UserTagService userTagService;

    @Operation(summary = "用户标签列表")
    @GetMapping("/list")
    public CommonResult<?> list(PageParamRequest request) {
        Page<UserTag> page = new Page<>(request.getPage(), request.getLimit());
        LambdaQueryWrapper<UserTag> wrapper = new LambdaQueryWrapper<>();
        wrapper.orderByDesc(UserTag::getId);
        return CommonResult.success(userTagService.page(page, wrapper));
    }

    @Operation(summary = "用户标签详情")
    @GetMapping("/info")
    public CommonResult<?> info(@RequestParam Integer id) {
        return CommonResult.success(userTagService.getById(id));
    }

    @Operation(summary = "新增用户标签")
    @PostMapping("/save")
    public CommonResult<?> save(@RequestBody UserTag userTag) {
        if (userTagService.save(userTag)) {
            return CommonResult.success();
        }
        return CommonResult.failed("新增失败");
    }

    @Operation(summary = "更新用户标签")
    @PostMapping("/update")
    public CommonResult<?> update(@RequestBody UserTag userTag) {
        if (userTagService.updateById(userTag)) {
            return CommonResult.success();
        }
        return CommonResult.failed("更新失败");
    }

    @Operation(summary = "删除用户标签")
    @GetMapping("/delete")
    public CommonResult<?> delete(@RequestParam Integer id) {
        if (userTagService.removeById(id)) {
            return CommonResult.success();
        }
        return CommonResult.failed("删除失败");
    }
}
