package com.example.crmeb.admin.controller.front;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.example.crmeb.common.model.combination.StoreCombination;
import com.example.crmeb.common.result.CommonResult;
import com.example.crmeb.service.service.StoreCombinationService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Tag(name = "拼团")
@RestController
@RequestMapping("/api/front/combination")
public class CombinationController {

    @Autowired
    private StoreCombinationService storeCombinationService;

    @Operation(summary = "拼团商品列表")
    @GetMapping("/list")
    public CommonResult<?> list() {
        LambdaQueryWrapper<StoreCombination> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(StoreCombination::getIsShow, true).eq(StoreCombination::getIsDel, false)
                .orderByDesc(StoreCombination::getId);
        List<StoreCombination> list = storeCombinationService.list(wrapper);
        return CommonResult.success(list);
    }

    @Operation(summary = "拼团商品详情")
    @GetMapping("/detail/{id}")
    public CommonResult<?> detail(@PathVariable Integer id) {
        return CommonResult.success(storeCombinationService.getById(id));
    }
}
