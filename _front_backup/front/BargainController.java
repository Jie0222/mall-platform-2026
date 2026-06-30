package com.example.crmeb.admin.controller.front;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.example.crmeb.common.model.bargain.StoreBargain;
import com.example.crmeb.common.result.CommonResult;
import com.example.crmeb.service.service.StoreBargainService;
import com.example.crmeb.service.service.StoreBargainUserService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@Tag(name = "鐮嶄环")
@RestController
@RequestMapping("/api/front/bargain")
public class BargainController {

    @Autowired
    private StoreBargainService storeBargainService;

    @Autowired
    private StoreBargainUserService storeBargainUserService;

    @Operation(summary = "鐮嶄环鍟嗗搧鍒楄〃")
    @GetMapping("/list")
    public CommonResult<?> list() {
        LambdaQueryWrapper<StoreBargain> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(StoreBargain::getIsShow, true).eq(StoreBargain::getIsDel, false)
                .orderByDesc(StoreBargain::getId);
        List<StoreBargain> list = storeBargainService.list(wrapper);
        return CommonResult.success(list);
    }

    @Operation(summary = "鐮嶄环鍟嗗搧璇︽儏")
    @GetMapping("/detail/{id}")
    public CommonResult<?> detail(@PathVariable Integer id) {
        return CommonResult.success(storeBargainService.getById(id));
    }

    @Operation(summary = "鍙戣捣鐮嶄环")
    @PostMapping("/start")
    public CommonResult<?> start(@RequestBody Map<String, Integer> params) {
        Integer bargainId = params.get("bargainId");
        Integer uid = params.get("uid");
        if (bargainId == null || uid == null) {
            return CommonResult.failed("鍙傛暟涓嶅畬鏁?);
        }
        try {
            Map<String, Object> result = storeBargainUserService.startBargain(bargainId, uid);
            return CommonResult.success(result);
        } catch (Exception e) {
            return CommonResult.failed(e.getMessage());
        }
    }

    @Operation(summary = "甯爫")
    @PostMapping("/help")
    public CommonResult<?> help(@RequestBody Map<String, Integer> params) {
        Integer bargainUserId = params.get("bargainUserId");
        Integer uid = params.get("uid");
        if (bargainUserId == null || uid == null) {
            return CommonResult.failed("鍙傛暟涓嶅畬鏁?);
        }
        try {
            Map<String, Object> result = storeBargainUserService.helpBargain(bargainUserId, uid);
            return CommonResult.success(result);
        } catch (Exception e) {
            return CommonResult.failed(e.getMessage());
        }
    }

    @Operation(summary = "鑾峰彇鐢ㄦ埛鐮嶄环鐘舵€?)
    @GetMapping("/user/status")
    public CommonResult<?> userStatus(@RequestParam Integer bargainId, @RequestParam Integer uid) {
        if (bargainId == null || uid == null) {
            return CommonResult.failed("鍙傛暟涓嶅畬鏁?);
        }
        Map<String, Object> result = storeBargainUserService.getUserBargainStatus(bargainId, uid);
        return CommonResult.success(result);
    }
}
