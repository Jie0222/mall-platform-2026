package com.example.crmeb.admin.controller.admin;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.example.crmeb.common.model.finance.RetailShop;
import com.example.crmeb.common.request.PageParamRequest;
import com.example.crmeb.common.result.CommonResult;
import com.example.crmeb.service.service.RetailShopService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@Tag(name = "推广分销管理")
@RestController
@RequestMapping("/api/admin/store/retail")
public class RetailShopController {

    @Autowired
    private RetailShopService retailShopService;

    @Operation(summary = "列表")
    @GetMapping("/list")
    public CommonResult<?> list(PageParamRequest request) {
        Page<RetailShop> page = new Page<>(request.getPage(), request.getLimit());
        LambdaQueryWrapper<RetailShop> wrapper = new LambdaQueryWrapper<>();
        wrapper.orderByDesc(RetailShop::getId);
        return CommonResult.success(retailShopService.page(page, wrapper));
    }
}
