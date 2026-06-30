package com.example.crmeb.admin.controller.admin;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.example.crmeb.common.model.page.PageDiy;
import com.example.crmeb.common.request.PageParamRequest;
import com.example.crmeb.common.result.CommonResult;
import com.example.crmeb.service.service.PageDiyService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@Tag(name = "页面DIY管理")
@RestController
@RequestMapping("/api/admin/pc/diy")
public class PageDiyController {

    @Autowired
    private PageDiyService pageDiyService;

    @Operation(summary = "列表")
    @GetMapping("/list")
    public CommonResult<?> list(PageParamRequest request) {
        Page<PageDiy> page = new Page<>(request.getPage(), request.getLimit());
        LambdaQueryWrapper<PageDiy> wrapper = new LambdaQueryWrapper<>();
        wrapper.orderByDesc(PageDiy::getId);
        return CommonResult.success(pageDiyService.page(page, wrapper));
    }

    @Operation(summary = "详情")
    @GetMapping("/info/{id}")
    public CommonResult<?> info(@PathVariable Integer id) {
        return CommonResult.success(pageDiyService.getById(id));
    }

    @Operation(summary = "新增")
    @PostMapping("/save")
    public CommonResult<?> save(@RequestBody PageDiy entity) {
        if (pageDiyService.save(entity)) return CommonResult.success();
        return CommonResult.failed("新增失败");
    }

    @Operation(summary = "更新")
    @PostMapping("/update")
    public CommonResult<?> update(@RequestBody PageDiy entity) {
        if (pageDiyService.updateById(entity)) return CommonResult.success();
        return CommonResult.failed("更新失败");
    }

    @Operation(summary = "删除")
    @PostMapping("/delete/{id}")
    public CommonResult<?> delete(@PathVariable Integer id) {
        if (pageDiyService.removeById(id)) return CommonResult.success();
        return CommonResult.failed("删除失败");
    }
}
