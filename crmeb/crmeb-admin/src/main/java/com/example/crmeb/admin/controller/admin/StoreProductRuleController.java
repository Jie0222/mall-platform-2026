package com.example.crmeb.admin.controller.admin;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.example.crmeb.common.model.product.StoreProductRule;
import com.example.crmeb.common.request.PageParamRequest;
import com.example.crmeb.common.result.CommonResult;
import com.example.crmeb.service.service.StoreProductRuleService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@Tag(name = "商品规则管理")
@RestController
@RequestMapping("/api/admin/store/product/rule")
public class StoreProductRuleController {

    @Autowired
    private StoreProductRuleService storeProductRuleService;

    @Operation(summary = "列表")
    @GetMapping("/list")
    public CommonResult<?> list(PageParamRequest request) {
        Page<StoreProductRule> page = new Page<>(request.getPage(), request.getLimit());
        LambdaQueryWrapper<StoreProductRule> wrapper = new LambdaQueryWrapper<>();
        wrapper.orderByDesc(StoreProductRule::getId);
        return CommonResult.success(storeProductRuleService.page(page, wrapper));
    }

    @Operation(summary = "详情")
    @GetMapping("/info/{id}")
    public CommonResult<?> info(@PathVariable Integer id) {
        return CommonResult.success(storeProductRuleService.getById(id));
    }

    @Operation(summary = "新增")
    @PostMapping("/save")
    public CommonResult<?> save(@RequestBody StoreProductRule entity) {
        if (storeProductRuleService.save(entity)) return CommonResult.success();
        return CommonResult.failed("新增失败");
    }

    @Operation(summary = "更新")
    @PostMapping("/update")
    public CommonResult<?> update(@RequestBody StoreProductRule entity) {
        if (storeProductRuleService.updateById(entity)) return CommonResult.success();
        return CommonResult.failed("更新失败");
    }

    @Operation(summary = "删除")
    @PostMapping("/delete/{id}")
    public CommonResult<?> delete(@PathVariable Integer id) {
        if (storeProductRuleService.removeById(id)) return CommonResult.success();
        return CommonResult.failed("删除失败");
    }

    @Operation(summary = "删除（GET兼容）")
    @GetMapping("/delete/{id}")
    public CommonResult<?> deleteByGet(@PathVariable Integer id) {
        return delete(id);
    }
}
