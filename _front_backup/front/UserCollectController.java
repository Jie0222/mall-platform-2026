package com.example.crmeb.admin.controller.front;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.example.crmeb.common.model.product.StoreProduct;
import com.example.crmeb.common.model.user.UserCollect;
import com.example.crmeb.common.result.CommonResult;
import com.example.crmeb.service.service.StoreProductService;
import com.example.crmeb.service.service.UserCollectService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.*;
import java.util.stream.Collectors;

@Tag(name = "鐢ㄦ埛鏀惰棌")
@RestController
@RequestMapping("/api/front/collect")
public class UserCollectController {

    @Autowired
    private UserCollectService userCollectService;

    @Autowired
    private StoreProductService storeProductService;

    @Operation(summary = "鏀惰棌鍒楄〃")
    @GetMapping("/user")
    public CommonResult<?> list(@RequestParam Integer uid) {
        LambdaQueryWrapper<UserCollect> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(UserCollect::getUid, uid).orderByDesc(UserCollect::getId);
        List<UserCollect> list = userCollectService.list(wrapper);
        if (list.isEmpty()) {
            return CommonResult.success(list);
        }
        // 鎵归噺鏌ヨ鍏宠仈鍟嗗搧淇℃伅
        List<Integer> productIds = list.stream()
                .map(UserCollect::getProductId)
                .collect(Collectors.toList());
        Map<Integer, StoreProduct> productMap = storeProductService.listByIds(productIds)
                .stream()
                .collect(Collectors.toMap(StoreProduct::getId, p -> p));
        // 缁勮杩斿洖鏁版嵁锛堥檮鍔犲晢鍝佸浘鐗?鍚嶇О/浠锋牸锛?        List<Map<String, Object>> result = list.stream().map(c -> {
            Map<String, Object> item = new LinkedHashMap<>();
            item.put("id", c.getId());
            item.put("uid", c.getUid());
            item.put("productId", c.getProductId());
            item.put("createTime", c.getCreateTime());
            StoreProduct p = productMap.get(c.getProductId());
            if (p != null) {
                item.put("image", p.getImage());
                item.put("storeName", p.getStoreName());
                item.put("price", p.getPrice());
            }
            return item;
        }).collect(Collectors.toList());
        return CommonResult.success(result);
    }

    @Operation(summary = "娣诲姞鏀惰棌")
    @PostMapping("/add")
    public CommonResult<?> add(@RequestBody UserCollect userCollect) {
        if (userCollectService.save(userCollect)) {
            return CommonResult.success();
        }
        return CommonResult.failed("娣诲姞澶辫触");
    }

    @Operation(summary = "鍙栨秷鏀惰棌")
    @PostMapping("/delete/{id}")
    public CommonResult<?> delete(@PathVariable Integer id) {
        if (userCollectService.removeById(id)) {
            return CommonResult.success();
        }
        return CommonResult.failed("鍙栨秷澶辫触");
    }
}
