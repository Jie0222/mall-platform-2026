package com.example.crmeb.admin.controller.front;

import com.example.crmeb.common.model.cart.StoreCart;
import com.example.crmeb.common.result.CommonResult;
import com.example.crmeb.service.service.StoreCartService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.Date;

@Tag(name = "璐墿杞?)
@RestController
@RequestMapping("/api/front/cart")
public class CartController {

    @Autowired
    private StoreCartService storeCartService;

    @Operation(summary = "璐墿杞﹀垪琛?)
    @GetMapping("/list")
    public CommonResult<?> list(@RequestParam Integer uid) {
        return CommonResult.success(storeCartService.getUserCart(uid));
    }

    @Operation(summary = "娣诲姞璐墿杞?)
    @PostMapping("/save")
    public CommonResult<?> add(@RequestBody StoreCart cart) {
        cart.setIsDel(false);
        cart.setIsPay(false);
        cart.setIsNew(true);
        cart.setCreateTime(new Date());
        // 妫€鏌ユ槸鍚﹀凡瀛樺湪鍚岀敤鎴峰悓鍟嗗搧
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
        return CommonResult.failed("娣诲姞澶辫触");
    }

    @Operation(summary = "淇敼璐墿杞︽暟閲?)
    @PostMapping("/num")
    public CommonResult<?> changeNum(@RequestBody java.util.Map<String, Object> body) {
        Integer id = (Integer) body.get("id");
        Integer cartNum = (Integer) body.get("cartNum");
        StoreCart cart = storeCartService.getById(id);
        if (cart == null) return CommonResult.failed("璐墿杞︿笉瀛樺湪");
        cart.setCartNum(cartNum);
        cart.setUpdateTime(new Date());
        if (storeCartService.updateById(cart)) return CommonResult.success();
        return CommonResult.failed("淇敼澶辫触");
    }

    @Operation(summary = "鍒犻櫎璐墿杞?)
    @PostMapping("/delete/{id}")
    public CommonResult<?> delete(@PathVariable Integer id) {
        if (storeCartService.removeById(id)) return CommonResult.success();
        return CommonResult.failed("鍒犻櫎澶辫触");
    }
}
