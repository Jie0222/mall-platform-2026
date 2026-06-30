package com.example.crmeb.admin.controller.admin;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.example.crmeb.common.model.user.UserExtract;
import com.example.crmeb.common.request.PageParamRequest;
import com.example.crmeb.common.result.CommonResult;
import com.example.crmeb.service.service.UserExtractService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@Tag(name = "用户提现管理")
@RestController
@RequestMapping("/api/admin/user/extract")
public class UserExtractController {

    @Autowired
    private UserExtractService userExtractService;

    @Operation(summary = "用户提现列表")
    @GetMapping("/list")
    public CommonResult<?> list(PageParamRequest request) {
        Page<UserExtract> page = new Page<>(request.getPage(), request.getLimit());
        LambdaQueryWrapper<UserExtract> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(UserExtract::getIsDel, false);
        wrapper.orderByDesc(UserExtract::getId);
        return CommonResult.success(userExtractService.page(page, wrapper));
    }

    @Operation(summary = "更新用户提现")
    @PostMapping("/update")
    public CommonResult<?> update(@RequestBody UserExtract userExtract) {
        if (userExtractService.updateById(userExtract)) {
            return CommonResult.success();
        }
        return CommonResult.failed("更新失败");
    }
}
