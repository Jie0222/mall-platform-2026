package com.example.crmeb.admin.controller.admin;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.example.crmeb.common.model.product.StoreProduct;
import com.example.crmeb.common.request.PageParamRequest;
import com.example.crmeb.common.result.CommonResult;
import com.example.crmeb.service.service.StoreProductService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.Map;

@Tag(name = "商品管理")
@RestController
@RequestMapping("/api/admin/store/product")
public class StoreProductController {

    @Autowired
    private StoreProductService storeProductService;

    @Operation(summary = "商品列表")
    @GetMapping("/list")
    public CommonResult<?> list(PageParamRequest request) {
        Page<StoreProduct> result = (Page<StoreProduct>) storeProductService.getAdminList(request);
        Map<String, Object> data = new HashMap<>();
        data.put("records", result.getRecords());
        data.put("total", result.getTotal());
        return CommonResult.success(data);
    }

    @Operation(summary = "商品详情")
    @GetMapping({"/info/{id}", "/info"})
    public CommonResult<?> info(@PathVariable(required = false) Integer id,
                                 @RequestParam(required = false) Integer idParam) {
        Integer effectiveId = id != null ? id : idParam;
        if (effectiveId == null) {
            return CommonResult.failed("参数id不能为空");
        }
        return CommonResult.success(storeProductService.getById(effectiveId));
    }

    @Operation(summary = "新增商品")
    @PostMapping("/save")
    public CommonResult<?> save(@RequestBody StoreProduct entity) {
        if (storeProductService.save(entity)) return CommonResult.success();
        return CommonResult.failed("新增失败");
    }

    @Operation(summary = "更新商品")
    @PostMapping("/update")
    public CommonResult<?> update(@RequestBody StoreProduct entity) {
        if (storeProductService.updateById(entity)) return CommonResult.success();
        return CommonResult.failed("更新失败");
    }

    @Operation(summary = "删除商品")
    @GetMapping("/delete/{id}")
    public CommonResult<?> delete(@PathVariable Integer id) {
        StoreProduct product = storeProductService.getById(id);
        if (product == null) {
            return CommonResult.failed("商品不存在");
        }
        product.setIsDel(true);
        if (storeProductService.updateById(product)) return CommonResult.success();
        return CommonResult.failed("删除失败");
    }

    @Operation(summary = "上架商品")
    @GetMapping("/putOnShell/{id}")
    public CommonResult<?> putOnShell(@PathVariable Integer id) {
        StoreProduct product = storeProductService.getById(id);
        if (product == null) {
            return CommonResult.failed("商品不存在");
        }
        product.setIsShow(true);
        if (storeProductService.updateById(product)) return CommonResult.success();
        return CommonResult.failed("上架失败");
    }

    @Operation(summary = "下架商品")
    @GetMapping("/offShell/{id}")
    public CommonResult<?> offShell(@PathVariable Integer id) {
        StoreProduct product = storeProductService.getById(id);
        if (product == null) {
            return CommonResult.failed("商品不存在");
        }
        product.setIsShow(false);
        if (storeProductService.updateById(product)) return CommonResult.success();
        return CommonResult.failed("下架失败");
    }

    @Operation(summary = "商品Tabs头部")
    @GetMapping("/tabs/headers")
    public CommonResult<?> tabsHeaders() { // 已修改
        java.util.Map<String, Object> result = new java.util.LinkedHashMap<>();
        result.put("all", 0);
        result.put("selling", 0);
        result.put("warehouse", 0);
        result.put("recycle", 0);
        return CommonResult.success(result);
    }

    @Operation(summary = "快速添加库存")
    @PostMapping("/quick/stock/add")
    public CommonResult<?> stockAdd(@RequestBody java.util.Map<String, Object> body) { // 已修改
        Integer productId = (Integer) body.get("productId");
        Integer stock = (Integer) body.get("stock");
        if (productId == null || stock == null) {
            return CommonResult.failed("参数不能为空");
        }
        StoreProduct product = storeProductService.getById(productId);
        if (product == null) {
            return CommonResult.failed("商品不存在");
        }
        product.setStock(product.getStock() + stock);
        if (storeProductService.updateById(product)) return CommonResult.success();
        return CommonResult.failed("库存添加失败");
    }

    @Operation(summary = "获取复制商品配置")
    @PostMapping("/copy/config")
    public CommonResult<?> copyConfig() {
        java.util.Map<String, Object> result = new java.util.LinkedHashMap<>();
        result.put("copyType", 0);
        result.put("copyNum", 0);
        return CommonResult.success(result);
    }

    @Operation(summary = "按ID列表查询商品")
    @GetMapping("/listids/{ids}")
    public CommonResult<?> listids(@PathVariable String ids) { // 已修改
        String[] idArr = ids.split(",");
        java.util.List<Integer> idList = new java.util.ArrayList<>();
        for (String s : idArr) {
            idList.add(Integer.parseInt(s));
        }
        return CommonResult.success(storeProductService.listByIds(idList));
    }
}
