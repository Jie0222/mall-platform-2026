package com.example.crmeb.admin.controller.admin;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.example.crmeb.common.model.system.SystemGroupData;
import com.example.crmeb.common.request.PageParamRequest;
import com.example.crmeb.common.result.CommonResult;
import com.example.crmeb.service.service.SystemGroupDataService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@Tag(name = "组合数据详情管理")
@RestController
@RequestMapping("/api/admin/system/group/data")
public class SystemGroupDataController {

    @Autowired
    private SystemGroupDataService systemGroupDataService;

    @Operation(summary = "组合数据详情列表")
    @GetMapping("/list")
    public CommonResult<?> list(PageParamRequest request,
                                @RequestParam(required = false) Integer gid) {
        if (gid != null) {
            LambdaQueryWrapper<SystemGroupData> wrapper = new LambdaQueryWrapper<>();
            wrapper.eq(SystemGroupData::getGroupId, gid);
            wrapper.orderByDesc(SystemGroupData::getId);
            java.util.Map<String, Object> result = new java.util.LinkedHashMap<>();
            result.put("list", systemGroupDataService.list(wrapper));
            return CommonResult.success(result);
        }
        Page<SystemGroupData> page = new Page<>(request.getPage(), request.getLimit());
        LambdaQueryWrapper<SystemGroupData> wrapper = new LambdaQueryWrapper<>();
        wrapper.orderByDesc(SystemGroupData::getId);
        return CommonResult.success(systemGroupDataService.page(page, wrapper));
    }

    @Operation(summary = "根据组ID查询组合数据详情")
    @GetMapping("/list/{groupId}")
    public CommonResult<?> listByGroupId(@PathVariable Integer groupId) {
        LambdaQueryWrapper<SystemGroupData> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(SystemGroupData::getGroupId, groupId);
        wrapper.orderByDesc(SystemGroupData::getId);
        return CommonResult.success(systemGroupDataService.list(wrapper));
    }

    @Operation(summary = "组合数据详情详情")
    @GetMapping("/info/{id}")
    public CommonResult<?> info(@PathVariable Integer id) {
        return CommonResult.success(systemGroupDataService.getById(id));
    }

    @Operation(summary = "新增组合数据详情")
    @PostMapping("/save")
    public CommonResult<?> save(@RequestBody SystemGroupData groupData) {
        if (systemGroupDataService.save(groupData)) {
            return CommonResult.success();
        }
        return CommonResult.failed("新增失败");
    }

    @Operation(summary = "更新组合数据详情")
    @PostMapping("/update")
    public CommonResult<?> update(@RequestBody SystemGroupData groupData) {
        if (systemGroupDataService.updateById(groupData)) {
            return CommonResult.success();
        }
        return CommonResult.failed("更新失败");
    }

    @Operation(summary = "删除组合数据详情")
    @PostMapping("/delete/{id}")
    public CommonResult<?> delete(@PathVariable Integer id) {
        if (systemGroupDataService.removeById(id)) {
            return CommonResult.success();
        }
        return CommonResult.failed("删除失败");
    }

    @Operation(summary = "删除组合数据详情（GET兼容）")
    @GetMapping("/delete")
    public CommonResult<?> deleteByGet(@RequestParam Integer id) { // 已修改
        if (systemGroupDataService.removeById(id)) {
            return CommonResult.success();
        }
        return CommonResult.failed("删除失败");
    }

    @Operation(summary = "组合数据详情详情（GET兼容）")
    @GetMapping("/info")
    public CommonResult<?> infoByGet(@RequestParam Integer id) { // 已修改
        return CommonResult.success(systemGroupDataService.getById(id));
    }
}
