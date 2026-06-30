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

@Tag(name = "用户地址")
@RestController
@RequestMapping("/api/front/address")
public class UserAddressController {

    @Autowired
    private UserAddressService userAddressService;

    @Operation(summary = "地址列表")
    @GetMapping("/list")
    public CommonResult<?> list(@RequestParam Integer uid) {
        LambdaQueryWrapper<UserAddress> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(UserAddress::getUid, uid).eq(UserAddress::getIsDel, false)
                .orderByDesc(UserAddress::getId);
        List<UserAddress> list = userAddressService.list(wrapper);
        return CommonResult.success(list);
    }

    @Operation(summary = "新增地址")
    @PostMapping("/edit")
    public CommonResult<?> save(@RequestBody UserAddress userAddress) {
        userAddress.setIsDel(false);
        if (userAddressService.save(userAddress)) {
            return CommonResult.success(userAddress);
        }
        return CommonResult.failed("新增失败");
    }

    @Operation(summary = "更新地址")
    @PostMapping("/update")
    public CommonResult<?> update(@RequestBody UserAddress userAddress) {
        if (userAddressService.updateById(userAddress)) {
            return CommonResult.success();
        }
        return CommonResult.failed("更新失败");
    }

    @Operation(summary = "删除地址")
    @PostMapping("/del")
    public CommonResult<?> delete(@RequestBody Map<String, Integer> body) {
        Integer id = body.get("id");
        if (userAddressService.removeById(id)) {
            return CommonResult.success();
        }
        return CommonResult.failed("删除失败");
    }

    @Operation(summary = "地址详情")
    @GetMapping("/detail/{id}")
    public CommonResult<?> detail(@PathVariable Integer id) {
        return CommonResult.success(userAddressService.getById(id));
    }
}
