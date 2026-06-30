package com.example.crmeb.admin.controller.admin;

import com.example.crmeb.common.exception.BusinessException;
import com.example.crmeb.common.model.system.SystemAdmin;
import com.example.crmeb.common.result.CommonResult;
import com.example.crmeb.common.utils.JwtUtil;
import com.example.crmeb.service.service.SystemAdminService;
import io.jsonwebtoken.Claims;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.web.bind.annotation.*;

import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Tag(name = "管理员登录")
@RestController
@RequestMapping("/api/admin")
public class AdminLoginController {

    @Autowired
    private SystemAdminService systemAdminService;

    @Autowired
    private JwtUtil jwtUtil;

    @Autowired
    private PasswordEncoder passwordEncoder;

    @Operation(summary = "登录页图片配置")
    @GetMapping("/getLoginPic")
    public CommonResult<?> getLoginPic() {
        Map<String, Object> result = new HashMap<>();
        result.put("banner", List.of());
        result.put("loginLogo", "");
        result.put("backgroundImage", "");
        result.put("siteName", "CRMEB管理后台");
        return CommonResult.success(result);
    }

    @Operation(summary = "账号检测")
    @PostMapping("/login/account/detection")
    public CommonResult<?> accountDetection(@RequestBody Map<String, String> body) {
        return CommonResult.success(0);
    }

    @Operation(summary = "登录")
    @PostMapping("/login")
    public CommonResult<?> login(@RequestBody Map<String, Object> body) {
        String account = (String) body.get("account");
        String pwd = (String) body.get("pwd");
        if (account == null || pwd == null) {
            throw new BusinessException("账号或密码不能为空");
        }

        SystemAdmin admin = systemAdminService.selectByAccount(account);
        if (admin == null) {
            throw new BusinessException("账号不存在");
        }
        if (!admin.getStatus()) {
            throw new BusinessException("账号已被禁用");
        }

        // 验证密码：支持 MD5 和 BCrypt 两种方式
        // MD5: 数据库初始密码 e10adc3949ba59abbe56e057f20f883e (123456)
        boolean passwordMatched = false;
        if (admin.getPwd().length() == 32) {
            // MD5 验证
            passwordMatched = admin.getPwd().equalsIgnoreCase(
                cn.hutool.crypto.SecureUtil.md5(pwd));
        } else {
            // BCrypt 验证
            passwordMatched = passwordEncoder.matches(pwd, admin.getPwd());
        }

        if (!passwordMatched) {
            throw new BusinessException("账号或密码错误");
        }

        String token = jwtUtil.createToken(admin.getId(), admin.getAccount());

        Map<String, Object> result = new HashMap<>();
        result.put("token", token);
        admin.setPwd(null); // 不返回密码
        result.put("userInfo", admin);
        return CommonResult.success(result);
    }

    @Operation(summary = "获取当前登录用户信息")
    @GetMapping("/getAdminInfoByToken")
    public CommonResult<?> getAdminInfoByToken(@RequestHeader("Authorization") String auth) {
        String token = auth.substring(7);
        Claims claims = jwtUtil.parseToken(token);
        Integer adminId = claims.get("adminId", Integer.class);
        SystemAdmin admin = systemAdminService.getById(adminId);
        if (admin != null) {
            admin.setPwd(null);
        }

        Map<String, Object> result = new HashMap<>();
        if (admin != null) {
            result.put("id", admin.getId());
            result.put("account", admin.getAccount());
            result.put("realName", admin.getRealName());
            result.put("phone", admin.getPhone());
            result.put("level", admin.getLevel());
            result.put("roles", Collections.singletonList(admin.getRoles() == null ? "admin" : admin.getRoles()));
            // 超级管理员（level=0 或 roles="0"）拥有全部权限
            boolean isSuperAdmin = (admin.getLevel() != null && admin.getLevel() == 0)
                    || "0".equals(admin.getRoles()) || "admin".equals(admin.getRoles());
            List<String> permissionsList = isSuperAdmin
                    ? Collections.singletonList("*:*:*")
                    : Collections.emptyList();
            result.put("permissionsList", permissionsList);
        }
        return CommonResult.success(result);
    }

    @Operation(summary = "退出登录")
    @GetMapping("/logout")
    public CommonResult<?> logout() {
        return CommonResult.success();
    }

    @Operation(summary = "修改登录用户信息")
    @PostMapping("/login/admin/update")
    public CommonResult<?> updateAdminInfo(@RequestBody Map<String, Object> body, @RequestHeader("Authorization") String auth) { // 已修改
        String token = auth.substring(7);
        Claims claims = jwtUtil.parseToken(token);
        Integer adminId = claims.get("adminId", Integer.class);
        SystemAdmin admin = systemAdminService.getById(adminId);
        if (admin == null) {
            return CommonResult.failed("管理员不存在");
        }
        if (body.containsKey("realName")) {
            admin.setRealName((String) body.get("realName"));
        }
        if (body.containsKey("phone")) {
            admin.setPhone((String) body.get("phone"));
        }
        if (systemAdminService.updateById(admin)) {
            return CommonResult.success();
        }
        return CommonResult.failed("更新失败");
    }

    @Operation(summary = "修改登录密码")
    @PostMapping("/login/update/password")
    public CommonResult<?> updatePassword(@RequestBody Map<String, String> body, @RequestHeader("Authorization") String auth) { // 已修改
        String token = auth.substring(7);
        Claims claims = jwtUtil.parseToken(token);
        Integer adminId = claims.get("adminId", Integer.class);
        SystemAdmin admin = systemAdminService.getById(adminId);
        if (admin == null) {
            return CommonResult.failed("管理员不存在");
        }
        String oldPwd = body.get("oldPwd");
        String newPwd = body.get("newPwd");
        if (oldPwd == null || newPwd == null) {
            return CommonResult.failed("密码不能为空");
        }
        // 验证旧密码
        boolean passwordMatched = false;
        if (admin.getPwd().length() == 32) {
            passwordMatched = admin.getPwd().equalsIgnoreCase(
                cn.hutool.crypto.SecureUtil.md5(oldPwd));
        } else {
            passwordMatched = passwordEncoder.matches(oldPwd, admin.getPwd());
        }
        if (!passwordMatched) {
            return CommonResult.failed("旧密码错误");
        }
        admin.setPwd(passwordEncoder.encode(newPwd));
        if (systemAdminService.updateById(admin)) {
            return CommonResult.success();
        }
        return CommonResult.failed("修改密码失败");
    }
}
