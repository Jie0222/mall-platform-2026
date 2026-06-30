package com.example.crmeb.admin.controller.front;

import com.example.crmeb.common.model.user.User;
import com.example.crmeb.common.result.CommonResult;
import com.example.crmeb.service.service.UserService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@Tag(name = "鐢ㄦ埛")
@RestController("frontUserController")
@RequestMapping("/api/front/user")
public class UserController {

    @Autowired
    private UserService userService;

    @Operation(summary = "鑾峰彇鐢ㄦ埛淇℃伅")
    @GetMapping("")
    public CommonResult<?> userinfo(@RequestParam Integer uid) {
        User user = userService.getById(uid);
        if (user != null) user.setPwd(null);
        return CommonResult.success(user);
    }

    @Operation(summary = "鏇存柊鐢ㄦ埛淇℃伅")
    @PostMapping("/edit")
    public CommonResult<?> update(@RequestBody User user) {
        if (userService.updateById(user)) {
            user.setPwd(null);
            return CommonResult.success(user);
        }
        return CommonResult.failed("鏇存柊澶辫触");
    }
}
