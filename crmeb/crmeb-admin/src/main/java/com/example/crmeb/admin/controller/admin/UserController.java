package com.example.crmeb.admin.controller.admin;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.example.crmeb.common.model.user.User;
import com.example.crmeb.common.request.PageParamRequest;
import com.example.crmeb.common.result.CommonResult;
import com.example.crmeb.service.service.UserService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.Map;

@Tag(name = "用户管理")
@RestController
@RequestMapping("/api/admin/user")
public class UserController {

    @Autowired
    private UserService userService;

    @Operation(summary = "用户列表")
    @GetMapping("/list")
    public CommonResult<?> list(PageParamRequest request) {
        Page<User> page = new Page<>(request.getPage(), request.getLimit());
        LambdaQueryWrapper<User> wrapper = new LambdaQueryWrapper<>();
        wrapper.orderByDesc(User::getUid);
        Page<User> result = userService.page(page, wrapper);
        Map<String, Object> data = new HashMap<>();
        data.put("records", result.getRecords());
        data.put("total", result.getTotal());
        return CommonResult.success(data);
    }

    @Operation(summary = "用户详情")
    @GetMapping({"/info/{uid}", "/info"})
    public CommonResult<?> info(@PathVariable(required = false) Integer uid, @RequestParam(required = false) Integer id) {
        Integer targetUid = uid != null ? uid : id;
        if (targetUid == null) {
            return CommonResult.failed("缺少用户ID参数");
        }
        return CommonResult.success(userService.getById(targetUid));
    }

    @Operation(summary = "更新用户")
    @PostMapping("/update")
    public CommonResult<?> update(@RequestBody User user) {
        if (userService.updateById(user)) {
            return CommonResult.success();
        }
        return CommonResult.failed("更新失败");
    }

    @Operation(summary = "修改用户状态")
    @PostMapping("/status/{uid}")
    public CommonResult<?> status(@PathVariable Integer uid) {
        User user = userService.getById(uid);
        if (user == null) {
            return CommonResult.failed("用户不存在");
        }
        user.setStatus(!user.getStatus());
        if (userService.updateById(user)) {
            return CommonResult.success();
        }
        return CommonResult.failed("修改状态失败");
    }

    @Operation(summary = "修改上级推广人")
    @PostMapping("/update/spread")
    public CommonResult<?> updateSpread(@RequestBody Map<String, Object> params) {
        Integer uid = (Integer) params.get("uid");
        Integer spreadUid = (Integer) params.get("spreadUid");
        if (uid == null) {
            return CommonResult.failed("缺少用户ID");
        }
        User user = userService.getById(uid);
        if (user == null) {
            return CommonResult.failed("用户不存在");
        }
        user.setSpreadUid(spreadUid);
        user.setSpreadTime(new java.util.Date());
        if (userService.updateById(user)) {
            return CommonResult.success();
        }
        return CommonResult.failed("修改推广人失败");
    }

    @Operation(summary = "清除上级推广人")
    @GetMapping("/spread/clean/{uid}")
    public CommonResult<?> spreadClean(@PathVariable Integer uid) {
        User user = userService.getById(uid);
        if (user == null) {
            return CommonResult.failed("用户不存在");
        }
        user.setSpreadUid(0);
        user.setSpreadTime(null);
        if (userService.updateById(user)) {
            return CommonResult.success();
        }
        return CommonResult.failed("清除推广人失败");
    }

    @Operation(summary = "更新用户等级")
    @PostMapping("/update/level")
    public CommonResult<?> updateLevel(@RequestBody Map<String, Object> params) {
        Integer uid = params.get("uid") != null ? Integer.valueOf(params.get("uid").toString()) : null;
        Integer level = params.get("level") != null ? Integer.valueOf(params.get("level").toString()) : null;
        if (uid == null || level == null) return CommonResult.failed("参数不完整");
        User user = userService.getById(uid);
        if (user == null) return CommonResult.failed("用户不存在");
        user.setLevel(level);
        userService.updateById(user);
        return CommonResult.success();
    }

    @Operation(summary = "用户账户详情")
    @GetMapping("/infobycondition")
    public CommonResult<?> infobycondition(@RequestParam Integer uid) {
        User user = userService.getById(uid);
        if (user == null) return CommonResult.failed("用户不存在");
        Map<String, Object> result = new HashMap<>();
        result.put("user", user);
        result.put("balance", user.getNowMoney());
        result.put("integral", user.getIntegral());
        return CommonResult.success(result);
    }

    @Operation(summary = "用户详情顶部数据")
    @GetMapping("/topdetail")
    public CommonResult<?> topdetail(@RequestParam Integer uid) {
        User user = userService.getById(uid);
        if (user == null) return CommonResult.failed("用户不存在");
        Map<String, Object> result = new HashMap<>();
        result.put("user", user);
        result.put("orderCount", 0);
        result.put("totalConsume", java.math.BigDecimal.ZERO);
        return CommonResult.success(result);
    }

    @Operation(summary = "删除用户")
    @GetMapping("/delete")
    public CommonResult<?> delete(@RequestParam Integer id) {
        User user = userService.getById(id);
        if (user == null) return CommonResult.failed("用户不存在");
        userService.removeById(id);
        return CommonResult.success();
    }

    @Operation(summary = "修改手机号")
    @GetMapping("/update/phone")
    public CommonResult<?> updatePhone(@RequestParam Integer uid, @RequestParam String phone) {
        User user = userService.getById(uid);
        if (user == null) return CommonResult.failed("用户不存在");
        user.setPhone(phone);
        userService.updateById(user);
        return CommonResult.success();
    }

    @Operation(summary = "批量设置分组")
    @PostMapping("/group")
    public CommonResult<?> batchSetGroup(@RequestBody Map<String, Object> params) {
        String ids = (String) params.get("ids");
        Integer groupId = params.get("groupId") != null ? Integer.valueOf(params.get("groupId").toString()) : null;
        if (ids == null || groupId == null) return CommonResult.failed("参数不完整");
        for (String idStr : ids.split(",")) {
            User user = userService.getById(Integer.valueOf(idStr.trim()));
            if (user != null) {
                user.setGroupId(groupId);
                userService.updateById(user);
            }
        }
        return CommonResult.success();
    }

    @Operation(summary = "批量设置标签")
    @PostMapping("/tag")
    public CommonResult<?> batchSetTag(@RequestBody Map<String, Object> params) {
        String ids = (String) params.get("ids");
        String tagId = (String) params.get("tagId");
        if (ids == null || tagId == null) return CommonResult.failed("参数不完整");
        for (String idStr : ids.split(",")) {
            User user = userService.getById(Integer.valueOf(idStr.trim()));
            if (user != null) {
                user.setTagId(tagId);
                userService.updateById(user);
            }
        }
        return CommonResult.success();
    }

    @Operation(summary = "积分余额操作")
    @GetMapping("/operate/founds")
    public CommonResult<?> operateFounds(@RequestParam Integer uid) {
        User user = userService.getById(uid);
        if (user == null) return CommonResult.failed("用户不存在");
        Map<String, Object> result = new HashMap<>();
        result.put("nowMoney", user.getNowMoney());
        result.put("integral", user.getIntegral());
        result.put("uid", user.getUid());
        return CommonResult.success(result);
    }
}
