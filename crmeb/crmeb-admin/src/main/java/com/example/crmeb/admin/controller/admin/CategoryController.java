package com.example.crmeb.admin.controller.admin;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.example.crmeb.common.model.category.Category;
import com.example.crmeb.common.request.PageParamRequest;
import com.example.crmeb.common.result.CommonResult;
import com.example.crmeb.service.service.CategoryService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Tag(name = "分类管理")
@RestController
@RequestMapping("/api/admin/category")
public class CategoryController {

    @Autowired
    private CategoryService categoryService;

    @Operation(summary = "列表")
    @GetMapping("/list")
    public CommonResult<?> list(PageParamRequest request) {
        Page<Category> page = new Page<>(request.getPage(), request.getLimit());
        LambdaQueryWrapper<Category> wrapper = new LambdaQueryWrapper<>();
        wrapper.orderByDesc(Category::getId);
        return CommonResult.success(categoryService.page(page, wrapper));
    }

    @Operation(summary = "分类树")
    @GetMapping("/list/tree")
    public CommonResult<?> listTree() {
        LambdaQueryWrapper<Category> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(Category::getStatus, true).eq(Category::getIsDel, false)
                .orderByDesc(Category::getSort);
        List<Category> list = categoryService.list(wrapper);
        // 构建树形结构
        List<Category> tree = new java.util.ArrayList<>();
        java.util.Map<Integer, List<Category>> childrenMap = new java.util.HashMap<>();
        for (Category c : list) {
            childrenMap.computeIfAbsent(c.getPid(), k -> new java.util.ArrayList<>()).add(c);
        }
        for (Category c : list) {
            if (c.getPid() == null || c.getPid() == 0) {
                c.setChildren(childrenMap.getOrDefault(c.getId(), new java.util.ArrayList<>()));
                tree.add(c);
            }
        }
        return CommonResult.success(tree);
    }

    @Operation(summary = "按父ID查询")
    @GetMapping("/list/{pid}")
    public CommonResult<?> listByPid(@PathVariable Integer pid) {
        LambdaQueryWrapper<Category> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(Category::getPid, pid);
        wrapper.orderByDesc(Category::getSort);
        return CommonResult.success(categoryService.list(wrapper));
    }

    @Operation(summary = "详情")
    @GetMapping("/info")
    public CommonResult<?> info(@RequestParam Integer id) {
        return CommonResult.success(categoryService.getById(id));
    }

    @Operation(summary = "新增")
    @PostMapping("/save")
    public CommonResult<?> save(@RequestBody Category entity) {
        if (categoryService.save(entity)) return CommonResult.success();
        return CommonResult.failed("新增失败");
    }

    @Operation(summary = "更新")
    @PostMapping("/update")
    public CommonResult<?> update(@RequestBody Category entity) {
        if (categoryService.updateById(entity)) return CommonResult.success();
        return CommonResult.failed("更新失败");
    }

    @Operation(summary = "删除")
    @GetMapping("/delete")
    public CommonResult<?> delete(@RequestParam Integer id) {
        if (categoryService.removeById(id)) return CommonResult.success();
        return CommonResult.failed("删除失败");
    }

    @Operation(summary = "按ID列表查询")
    @GetMapping("/list/ids/{ids}")
    public CommonResult<?> listByIds(@PathVariable String ids) { // 已修改
        String[] idArr = ids.split(",");
        List<Integer> idList = new ArrayList<>();
        for (String s : idArr) {
            idList.add(Integer.parseInt(s));
        }
        return CommonResult.success(categoryService.listByIds(idList));
    }

    @Operation(summary = "修改分类状态")
    @GetMapping("/updateStatus/{id}")
    public CommonResult<?> updateStatus(@PathVariable Integer id) { // 已修改
        Category category = categoryService.getById(id);
        if (category == null) {
            return CommonResult.failed("分类不存在");
        }
        category.setStatus(!category.getStatus());
        if (categoryService.updateById(category)) {
            return CommonResult.success();
        }
        return CommonResult.failed("修改状态失败");
    }
}
