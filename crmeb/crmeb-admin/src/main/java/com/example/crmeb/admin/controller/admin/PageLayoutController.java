package com.example.crmeb.admin.controller.admin;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.example.crmeb.common.model.page.PageLayout;
import com.example.crmeb.common.request.PageParamRequest;
import com.example.crmeb.common.result.CommonResult;
import com.example.crmeb.service.service.PageLayoutService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@Tag(name = "页面布局管理")
@RestController
@RequestMapping("/api/admin/pc/layout")
public class PageLayoutController {

    @Autowired
    private PageLayoutService pageLayoutService;

    @Operation(summary = "列表")
    @GetMapping("/list")
    public CommonResult<?> list(PageParamRequest request) {
        Page<PageLayout> page = new Page<>(request.getPage(), request.getLimit());
        LambdaQueryWrapper<PageLayout> wrapper = new LambdaQueryWrapper<>();
        wrapper.orderByDesc(PageLayout::getId);
        return CommonResult.success(pageLayoutService.page(page, wrapper));
    }

    @Operation(summary = "详情")
    @GetMapping("/info/{id}")
    public CommonResult<?> info(@PathVariable Integer id) {
        return CommonResult.success(pageLayoutService.getById(id));
    }

    @Operation(summary = "新增")
    @PostMapping("/save")
    public CommonResult<?> save(@RequestBody PageLayout entity) {
        if (pageLayoutService.save(entity)) return CommonResult.success();
        return CommonResult.failed("新增失败");
    }

    @Operation(summary = "更新")
    @PostMapping("/update")
    public CommonResult<?> update(@RequestBody PageLayout entity) {
        if (pageLayoutService.updateById(entity)) return CommonResult.success();
        return CommonResult.failed("更新失败");
    }

    @Operation(summary = "删除")
    @PostMapping("/delete/{id}")
    public CommonResult<?> delete(@PathVariable Integer id) {
        if (pageLayoutService.removeById(id)) return CommonResult.success();
        return CommonResult.failed("删除失败");
    }
}
