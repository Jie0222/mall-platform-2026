package com.example.crmeb.admin.controller.admin;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.example.crmeb.common.model.product.StoreProductReply;
import com.example.crmeb.common.request.PageParamRequest;
import com.example.crmeb.common.result.CommonResult;
import com.example.crmeb.service.service.StoreProductReplyService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@Tag(name = "商品评论管理")
@RestController
@RequestMapping("/api/admin/store/product/reply")
public class StoreProductReplyController {

    @Autowired
    private StoreProductReplyService storeProductReplyService;

    @Operation(summary = "评论列表")
    @GetMapping("/list")
    public CommonResult<?> list(PageParamRequest request) {
        Page<StoreProductReply> page = new Page<>(request.getPage(), request.getLimit());
        LambdaQueryWrapper<StoreProductReply> wrapper = new LambdaQueryWrapper<>();
        wrapper.orderByDesc(StoreProductReply::getId);
        return CommonResult.success(storeProductReplyService.page(page, wrapper));
    }

    @Operation(summary = "更新评论")
    @PostMapping("/update")
    public CommonResult<?> update(@RequestBody StoreProductReply entity) {
        if (storeProductReplyService.updateById(entity)) return CommonResult.success();
        return CommonResult.failed("更新失败");
    }
}
