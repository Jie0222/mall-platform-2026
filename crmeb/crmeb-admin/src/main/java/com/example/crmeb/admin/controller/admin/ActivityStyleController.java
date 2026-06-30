package com.example.crmeb.admin.controller.admin;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.example.crmeb.common.model.activitystyle.ActivityStyle;
import com.example.crmeb.common.request.PageParamRequest;
import com.example.crmeb.common.result.CommonResult;
import com.example.crmeb.service.service.ActivityStyleService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@Tag(name = "活动样式管理")
@RestController
@RequestMapping("/api/admin/activitystyle")
public class ActivityStyleController {

    @Autowired
    private ActivityStyleService activityStyleService;

    @Operation(summary = "列表")
    @GetMapping("/list")
    public CommonResult<?> list(PageParamRequest request) {
        Page<ActivityStyle> page = new Page<>(request.getPage(), request.getLimit());
        LambdaQueryWrapper<ActivityStyle> wrapper = new LambdaQueryWrapper<>();
        wrapper.orderByDesc(ActivityStyle::getId);
        return CommonResult.success(activityStyleService.page(page, wrapper));
    }

    @Operation(summary = "详情")
    @GetMapping("/info")
    public CommonResult<?> info(@RequestParam Integer id) {
        return CommonResult.success(activityStyleService.getById(id));
    }

    @Operation(summary = "新增")
    @PostMapping("/save")
    public CommonResult<?> save(@RequestBody ActivityStyle entity) {
        if (activityStyleService.save(entity)) return CommonResult.success();
        return CommonResult.failed("新增失败");
    }

    @Operation(summary = "更新")
    @PostMapping("/update")
    public CommonResult<?> update(@RequestBody ActivityStyle entity) {
        if (activityStyleService.updateById(entity)) return CommonResult.success();
        return CommonResult.failed("更新失败");
    }

    @Operation(summary = "删除")
    @GetMapping("/delete")
    public CommonResult<?> delete(@RequestParam Integer id) {
        if (activityStyleService.removeById(id)) return CommonResult.success();
        return CommonResult.failed("删除失败");
    }
}
