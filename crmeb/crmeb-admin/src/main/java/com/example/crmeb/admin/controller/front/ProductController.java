package com.example.crmeb.admin.controller.front;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.example.crmeb.common.model.category.Category;
import com.example.crmeb.common.model.product.StoreProduct;
import com.example.crmeb.common.request.PageParamRequest;
import com.example.crmeb.common.result.CommonResult;
import com.example.crmeb.service.service.CategoryService;
import com.example.crmeb.service.service.StoreProductService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.ArrayList;
import java.util.List;

@Tag(name = "商品")
@RestController
@RequestMapping("/api/front")
public class ProductController {

    @Autowired
    private StoreProductService storeProductService;

    @Autowired
    private CategoryService categoryService;

    @Operation(summary = "商品列表")
    @GetMapping("/products")
    public CommonResult<?> products(PageParamRequest request) {
        // 如果 cid 是一级分类（有子分类），将子分类 ID 也加入筛选
        if (request.getCid() != null) {
            List<Category> children = categoryService.lambdaQuery()
                    .eq(Category::getPid, request.getCid())
                    .eq(Category::getStatus, true)
                    .eq(Category::getIsDel, false)
                    .list();
            if (!children.isEmpty()) {
                // 一级分类：构造包含自身和所有子分类的ID列表
                List<Integer> ids = new ArrayList<>();
                ids.add(request.getCid());
                for (Category c : children) {
                    ids.add(c.getId());
                }
                request.setCateIds(ids);
            }
        }
        IPage<StoreProduct> page = storeProductService.getFrontList(request);
        return CommonResult.success(page);
    }

    @Operation(summary = "商品详情")
    @GetMapping("/product/detail/{id}")
    public CommonResult<?> detail(@PathVariable Integer id) {
        return CommonResult.success(storeProductService.getById(id));
    }
}
