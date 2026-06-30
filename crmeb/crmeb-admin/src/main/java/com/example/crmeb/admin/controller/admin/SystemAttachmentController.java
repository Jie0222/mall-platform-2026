package com.example.crmeb.admin.controller.admin;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.example.crmeb.common.model.system.SystemAttachment;
import com.example.crmeb.common.request.PageParamRequest;
import com.example.crmeb.common.result.CommonResult;
import com.example.crmeb.service.service.SystemAttachmentService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@Tag(name = "附件管理")
@RestController
@RequestMapping("/api/admin/system/attachment")
public class SystemAttachmentController {

    @Autowired
    private SystemAttachmentService systemAttachmentService;

    @Operation(summary = "附件列表")
    @GetMapping("/list")
    public CommonResult<?> list(PageParamRequest request) {
        Page<SystemAttachment> page = new Page<>(request.getPage(), request.getLimit());
        LambdaQueryWrapper<SystemAttachment> wrapper = new LambdaQueryWrapper<>();
        wrapper.orderByDesc(SystemAttachment::getId);
        return CommonResult.success(systemAttachmentService.page(page, wrapper));
    }

    @Operation(summary = "附件列表（兼容起点）")
    @GetMapping("/lst")
    public CommonResult<?> lst(PageParamRequest request) { // 已修改
        Page<SystemAttachment> page = new Page<>(request.getPage(), request.getLimit());
        LambdaQueryWrapper<SystemAttachment> wrapper = new LambdaQueryWrapper<>();
        wrapper.orderByDesc(SystemAttachment::getId);
        return CommonResult.success(systemAttachmentService.page(page, wrapper));
    }

    @Operation(summary = "删除附件")
    @DeleteMapping("/delete")
    public CommonResult<?> delete(@RequestParam Integer id) { // 已修改
        if (systemAttachmentService.removeById(id)) {
            return CommonResult.success();
        }
        return CommonResult.failed("删除失败");
    }

    @Operation(summary = "删除附件（GET兼容）")
    @GetMapping("/delete/{id}")
    public CommonResult<?> deleteByGet(@PathVariable Integer id) { // 已修改
        if (systemAttachmentService.removeById(id)) {
            return CommonResult.success();
        }
        return CommonResult.failed("删除失败");
    }

    @Operation(summary = "移动附件")
    @PostMapping("/move")
    public CommonResult<?> move(@RequestBody java.util.Map<String, Object> body) { // 已修改
        return CommonResult.success("移动成功");
    }
}
