package com.example.crmeb.admin.controller.front;

import com.example.crmeb.common.model.cart.StoreCart;
import com.example.crmeb.common.result.CommonResult;
import com.example.crmeb.service.service.StoreCartService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.Date;

@Tag(name = "购物车")
@RestController
@RequestMapping("/api/front/cart")
public class CartController {

    @Autowired
    private StoreCartService storeCartService;

    @Operation(summary = "购物车列表")
    @GetMapping("/list")
    public CommonResult<?> list(@RequestParam Integer uid) {
        return CommonResult.success(storeCartService.getUserCart(uid));
    }

    @Operation(summary = "添加购物车")
    @PostMapping("/save")
    public CommonResult<?> add(@RequestBody StoreCart cart) {
        cart.setIsDel(false);
        cart.setIsPay(false);
        cart.setIsNew(true);
        cart.setCreateTime(new Date());
        // 检查是否已存在同用户同商品
        StoreCart exist = storeCartService.lambdaQuery()
                .eq(StoreCart::getUid, cart.getUid())
                .eq(StoreCart::getProductId, cart.getProductId())
                .eq(StoreCart::getIsDel, false)
                .one();
        if (exist != null) {
            exist.setCartNum(exist.getCartNum() + cart.getCartNum());
            if (storeCartService.updateById(exist)) return CommonResult.success();
        } else {
            if (storeCartService.save(cart)) return CommonResult.success();
        }
        return CommonResult.failed("添加失败");
    }

    @Operation(summary = "修改购物车数量")
    @PostMapping("/num")
    public CommonResult<?> changeNum(@RequestBody java.util.Map<String, Object> body) {
        Integer id = (Integer) body.get("id");
        Integer cartNum = (Integer) body.get("cartNum");
        StoreCart cart = storeCartService.getById(id);
        if (cart == null) return CommonResult.failed("购物车不存在");
        cart.setCartNum(cartNum);
        cart.setUpdateTime(new Date());
        if (storeCartService.updateById(cart)) return CommonResult.success();
        return CommonResult.failed("修改失败");
    }

    @Operation(summary = "删除购物车")
    @PostMapping("/delete/{id}")
    public CommonResult<?> delete(@PathVariable Integer id) {
        if (storeCartService.removeById(id)) return CommonResult.success();
        return CommonResult.failed("删除失败");
    }
}
