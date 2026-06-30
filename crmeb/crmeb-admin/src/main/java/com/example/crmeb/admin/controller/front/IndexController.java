package com.example.crmeb.admin.controller.front;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.example.crmeb.common.model.article.Article;
import com.example.crmeb.common.model.category.Category;
import com.example.crmeb.common.model.product.StoreProduct;
import com.example.crmeb.common.request.PageParamRequest;
import com.example.crmeb.common.result.CommonResult;
import com.example.crmeb.service.service.ArticleService;
import com.example.crmeb.service.service.CategoryService;
import com.example.crmeb.service.service.StoreProductService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Tag(name = "首页")
@RestController
@RequestMapping("/api/front/index")
public class IndexController {

    @Autowired
    private StoreProductService storeProductService;

    @Autowired
    private ArticleService articleService;

    @Autowired
    private CategoryService categoryService;

    @Operation(summary = "首页数据")
    @GetMapping
    public CommonResult<?> index() {
        Map<String, Object> data = new HashMap<>();
        PageParamRequest req = new PageParamRequest();
        req.setLimit(10);
        // 热门商品（兼容前端多种字段名）
        IPage<StoreProduct> productPage = storeProductService.getFrontList(req);
        List<StoreProduct> products = productPage.getRecords();
        data.put("info", products);
        data.put("hot", products);
        data.put("benefit", products);
        data.put("like", products);
        data.put("recommendProducts", products);
        // 文章列表
        data.put("articles", articleService.lambdaQuery().eq(Article::getStatus, true).last("limit 5").list());
        // 分类列表
        data.put("menus", categoryService.lambdaQuery().eq(Category::getType, 1).eq(Category::getStatus, true).eq(Category::getIsDel, false).list());
        data.put("category", data.get("menus"));
        data.put("banner", List.of());
        return CommonResult.success(data);
    }
}
