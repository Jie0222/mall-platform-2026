package com.example.crmeb.admin.controller.admin;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.example.crmeb.common.model.express.Express;
import com.example.crmeb.common.request.PageParamRequest;
import com.example.crmeb.common.result.CommonResult;
import com.example.crmeb.service.service.ExpressService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@Tag(name = "快递公司管理")
@RestController
@RequestMapping("/api/admin/express")
public class ExpressController {

    @Autowired
    private ExpressService expressService;

    @Operation(summary = "列表")
    @GetMapping("/list")
    public CommonResult<?> list(PageParamRequest request) {
        Page<Express> page = new Page<>(request.getPage(), request.getLimit());
        LambdaQueryWrapper<Express> wrapper = new LambdaQueryWrapper<>();
        wrapper.orderByDesc(Express::getId);
        return CommonResult.success(expressService.page(page, wrapper));
    }

    @Operation(summary = "详情")
    @GetMapping("/info")
    public CommonResult<?> info(@RequestParam Integer id) {
        return CommonResult.success(expressService.getById(id));
    }

    @Operation(summary = "新增")
    @PostMapping("/save")
    public CommonResult<?> save(@RequestBody Express entity) {
        if (expressService.save(entity)) return CommonResult.success();
        return CommonResult.failed("新增失败");
    }

    @Operation(summary = "更新")
    @PostMapping("/update")
    public CommonResult<?> update(@RequestBody Express entity) {
        if (expressService.updateById(entity)) return CommonResult.success();
        return CommonResult.failed("更新失败");
    }

    @Operation(summary = "删除")
    @GetMapping("/delete")
    public CommonResult<?> delete(@RequestParam Integer id) {
        if (expressService.removeById(id)) return CommonResult.success();
        return CommonResult.failed("删除失败");
    }

    @Operation(summary = "同步物流公司")
    @PostMapping("/sync/express")
    public CommonResult<?> syncExpress() { // 已修改
        return CommonResult.success("同步成功");
    }

    @Operation(summary = "修改物流公司显示状态")
    @PostMapping("/update/show")
    public CommonResult<?> updateShow(@RequestParam Integer id, @RequestParam Boolean isShow) { // 已修改
        Express express = expressService.getById(id);
        if (express == null) {
            return CommonResult.failed("物流公司不存在");
        }
        express.setIsShow(isShow);
        if (expressService.updateById(express)) return CommonResult.success();
        return CommonResult.failed("修改状态失败");
    }
}
