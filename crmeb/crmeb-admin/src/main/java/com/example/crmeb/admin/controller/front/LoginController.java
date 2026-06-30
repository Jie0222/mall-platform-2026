package com.example.crmeb.admin.controller.front;

import com.example.crmeb.common.exception.BusinessException;
import com.example.crmeb.common.model.user.User;
import com.example.crmeb.common.result.CommonResult;
import com.example.crmeb.common.utils.JwtUtil;
import com.example.crmeb.service.service.UserService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.web.bind.annotation.*;

import java.math.BigDecimal;
import java.util.Date;
import java.util.HashMap;
import java.util.Map;

@Tag(name = "用户登录")
@RestController
@RequestMapping("/api/front")
public class LoginController {

    @Autowired
    private UserService userService;

    @Autowired
    private JwtUtil jwtUtil;

    @Autowired
    private PasswordEncoder passwordEncoder;

    @Operation(summary = "用户登录")
    @PostMapping("/login")
    public CommonResult<?> login(@RequestBody Map<String, String> body) {
        String account = body.get("account");
        String pwd = body.get("pwd");
        User user = userService.lambdaQuery().eq(User::getAccount, account).one();
        if (user == null) throw new BusinessException("账号不存在");
        if (!user.getStatus()) throw new BusinessException("账号已被禁用");
        // MD5验证
        String md5Pwd = cn.hutool.crypto.SecureUtil.md5(pwd);
        if (!user.getPwd().equalsIgnoreCase(md5Pwd)) {
            throw new BusinessException("账号或密码错误");
        }
        Map<String, Object> result = new HashMap<>();
        result.put("token", jwtUtil.createToken(user.getUid(), user.getAccount()));
        user.setPwd(null);
        result.put("userInfo", user);
        return CommonResult.success(result);
    }

    @Operation(summary = "用户注册")
    @PostMapping("/register")
    public CommonResult<?> register(@RequestBody Map<String, String> body) {
        String account = body.get("account");
        String pwd = body.get("pwd");
        if (account == null || pwd == null) throw new BusinessException("账号或密码不能为空");
        long count = userService.lambdaQuery().eq(User::getAccount, account).count();
        if (count > 0) throw new BusinessException("账号已存在");
        User user = new User();
        user.setAccount(account);
        user.setPwd(cn.hutool.crypto.SecureUtil.md5(pwd));
        user.setNickname("用户" + account);
        user.setAvatar("");
        user.setStatus(true);
        user.setNowMoney(new BigDecimal("0"));
        user.setIntegral(0);
        user.setCreateTime(new Date());
        if (userService.save(user)) return CommonResult.success();
        return CommonResult.failed("注册失败");
    }
}
