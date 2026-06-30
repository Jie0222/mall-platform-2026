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

@Tag(name = "鍟嗗搧")
@RestController
@RequestMapping("/api/front")
public class ProductController {

    @Autowired
    private StoreProductService storeProductService;

    @Autowired
    private CategoryService categoryService;

    @Operation(summary = "鍟嗗搧鍒楄〃")
    @GetMapping("/products")
    public CommonResult<?> products(PageParamRequest request) {
        // 濡傛灉 cid 鏄竴绾у垎绫伙紙鏈夊瓙鍒嗙被锛夛紝灏嗗瓙鍒嗙被 ID 涔熷姞鍏ョ瓫閫?        if (request.getCid() != null) {
            List<Category> children = categoryService.lambdaQuery()
                    .eq(Category::getPid, request.getCid())
                    .eq(Category::getStatus, true)
                    .eq(Category::getIsDel, false)
                    .list();
            if (!children.isEmpty()) {
                // 涓€绾у垎绫伙細鏋勯€犲寘鍚嚜韬拰鎵€鏈夊瓙鍒嗙被鐨処D鍒楄〃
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

    @Operation(summary = "鍟嗗搧璇︽儏")
    @GetMapping("/product/detail/{id}")
    public CommonResult<?> detail(@PathVariable Integer id) {
        return CommonResult.success(storeProductService.getById(id));
    }
}
