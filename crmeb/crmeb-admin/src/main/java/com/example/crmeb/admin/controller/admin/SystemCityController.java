package com.example.crmeb.admin.controller.admin;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.example.crmeb.common.model.system.SystemCity;
import com.example.crmeb.common.request.PageParamRequest;
import com.example.crmeb.common.result.CommonResult;
import com.example.crmeb.service.service.SystemCityService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Tag(name = "城市管理")
@RestController
@RequestMapping("/api/admin/system/city")
public class SystemCityController {

    @Autowired
    private SystemCityService systemCityService;

    @Operation(summary = "城市列表")
    @GetMapping("/list")
    public CommonResult<?> list(PageParamRequest request) {
        Page<SystemCity> page = new Page<>(request.getPage(), request.getLimit());
        LambdaQueryWrapper<SystemCity> wrapper = new LambdaQueryWrapper<>();
        wrapper.orderByDesc(SystemCity::getId);
        return CommonResult.success(systemCityService.page(page, wrapper));
    }

    @Operation(summary = "城市树形结构")
    @GetMapping("/list/tree")
    public CommonResult<?> listTree() {
        LambdaQueryWrapper<SystemCity> wrapper = new LambdaQueryWrapper<>();
        wrapper.orderByAsc(SystemCity::getId);
        List<SystemCity> list = systemCityService.list(wrapper);
        // 构建树形结构
        List<Map<String, Object>> tree = new ArrayList<>();
        Map<Integer, List<Map<String, Object>>> childrenMap = new HashMap<>();
        for (SystemCity c : list) {
            Map<String, Object> node = new HashMap<>();
            node.put("id", c.getId());
            node.put("cityId", c.getCityId());
            node.put("level", c.getLevel());
            node.put("parentId", c.getParentId());
            node.put("areaCode", c.getAreaCode());
            node.put("name", c.getName());
            node.put("mergerName", c.getMergerName());
            childrenMap.computeIfAbsent(c.getParentId(), k -> new ArrayList<>()).add(node);
        }
        for (Map<String, Object> node : childrenMap.getOrDefault(0, new ArrayList<>())) {
            buildTree(node, childrenMap);
            tree.add(node);
        }
        return CommonResult.success(tree);
    }

    private void buildTree(Map<String, Object> node, Map<Integer, List<Map<String, Object>>> childrenMap) {
        Integer id = (Integer) node.get("id");
        List<Map<String, Object>> children = childrenMap.getOrDefault(id, new ArrayList<>());
        for (Map<String, Object> child : children) {
            buildTree(child, childrenMap);
        }
        node.put("children", children);
    }

    @Operation(summary = "根据父ID查询城市")
    @GetMapping("/list/{parentId}")
    public CommonResult<?> listByParentId(@PathVariable Integer parentId) {
        LambdaQueryWrapper<SystemCity> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(SystemCity::getParentId, parentId);
        wrapper.orderByDesc(SystemCity::getId);
        return CommonResult.success(systemCityService.list(wrapper));
    }

    @Operation(summary = "城市详情")
    @GetMapping("/info")
    public CommonResult<?> info(@RequestParam Integer id) { // 已修改
        return CommonResult.success(systemCityService.getById(id));
    }

    @Operation(summary = "更新城市")
    @PostMapping("/update")
    public CommonResult<?> update(@RequestBody SystemCity city) { // 已修改
        if (systemCityService.updateById(city)) {
            return CommonResult.success();
        }
        return CommonResult.failed("更新失败");
    }

    @Operation(summary = "更新城市状态")
    @PostMapping("/update/status")
    public CommonResult<?> updateStatus(@RequestParam Integer id, @RequestParam Boolean status) { // 已修改
        SystemCity city = systemCityService.getById(id);
        if (city == null) {
            return CommonResult.failed("城市不存在");
        }
        city.setIsShow(status);
        if (systemCityService.updateById(city)) {
            return CommonResult.success();
        }
        return CommonResult.failed("修改状态失败");
    }
}
