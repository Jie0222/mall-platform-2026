package com.example.crmeb.admin.controller.front;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.example.crmeb.common.model.user.UserAddress;
import com.example.crmeb.common.result.CommonResult;
import com.example.crmeb.service.service.UserAddressService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@Tag(name = "鐢ㄦ埛鍦板潃")
@RestController
@RequestMapping("/api/front/address")
public class UserAddressController {

    @Autowired
    private UserAddressService userAddressService;

    @Operation(summary = "鍦板潃鍒楄〃")
    @GetMapping("/list")
    public CommonResult<?> list(@RequestParam Integer uid) {
        LambdaQueryWrapper<UserAddress> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(UserAddress::getUid, uid).eq(UserAddress::getIsDel, false)
                .orderByDesc(UserAddress::getId);
        List<UserAddress> list = userAddressService.list(wrapper);
        return CommonResult.success(list);
    }

    @Operation(summary = "鏂板鍦板潃")
    @PostMapping("/edit")
    public CommonResult<?> save(@RequestBody UserAddress userAddress) {
        userAddress.setIsDel(false);
        if (userAddressService.save(userAddress)) {
            return CommonResult.success(userAddress);
        }
        return CommonResult.failed("鏂板澶辫触");
    }

    @Operation(summary = "鏇存柊鍦板潃")
    @PostMapping("/update")
    public CommonResult<?> update(@RequestBody UserAddress userAddress) {
        if (userAddressService.updateById(userAddress)) {
            return CommonResult.success();
        }
        return CommonResult.failed("鏇存柊澶辫触");
    }

    @Operation(summary = "鍒犻櫎鍦板潃")
    @PostMapping("/del")
    public CommonResult<?> delete(@RequestBody Map<String, Integer> body) {
        Integer id = body.get("id");
        if (userAddressService.removeById(id)) {
            return CommonResult.success();
        }
        return CommonResult.failed("鍒犻櫎澶辫触");
    }

    @Operation(summary = "鍦板潃璇︽儏")
    @GetMapping("/detail/{id}")
    public CommonResult<?> detail(@PathVariable Integer id) {
        return CommonResult.success(userAddressService.getById(id));
    }
}
