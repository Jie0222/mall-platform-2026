package com.example.crmeb.admin.controller.admin;

import com.example.crmeb.common.result.CommonResult;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * 物流/运费模板管理
 * 数据库表: eb_shipping_templates / eb_shipping_templates_free / eb_shipping_templates_region
 */
@Tag(name = "物流模板管理")
@RestController
@RequestMapping("/api/admin/express")
public class ExpressController {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    @Operation(summary = "运费模板列表")
    @GetMapping("/shipping/templates/list")
    public CommonResult<?> templatesList(@RequestParam(required = false) String keywords,
                                         @RequestParam(defaultValue = "1") Integer page,
                                         @RequestParam(defaultValue = "20") Integer limit) {
        StringBuilder sql = new StringBuilder("SELECT id, name, type, is_default, sort, is_del FROM eb_shipping_templates WHERE is_del = 0");
        List<Object> args = new ArrayList<>();
        if (keywords != null && !keywords.isEmpty()) {
            sql.append(" AND name LIKE ?");
            args.add("%" + keywords + "%");
        }
        sql.append(" ORDER BY is_default DESC, sort DESC, id DESC");
        List<Map<String, Object>> records;
        try {
            records = jdbcTemplate.queryForList(sql.toString(), args.toArray());
        } catch (Exception e) {
            records = new ArrayList<>();
        }

        // 简单分页
        int total = records.size();
        int from = Math.min((page - 1) * limit, total);
        int to = Math.min(from + limit, total);
        List<Map<String, Object>> pageList = records.subList(from, to);

        Map<String, Object> result = new HashMap<>();
        result.put("records", pageList);
        result.put("total", total);
        result.put("size", (long) limit);
        result.put("current", (long) page);
        result.put("pages", (total + limit - 1) / limit);
        return CommonResult.success(result);
    }

    @Operation(summary = "运费模板详情")
    @GetMapping("/shipping/templates/info")
    public CommonResult<?> templateInfo(@RequestParam Integer id) {
        Map<String, Object> result = new HashMap<>();
        try {
            Map<String, Object> tpl = jdbcTemplate.queryForMap(
                "SELECT * FROM eb_shipping_templates WHERE id = ? AND is_del = 0", id);
            result = tpl;
            // 包邮区域
            try {
                result.put("free", jdbcTemplate.queryForList(
                    "SELECT * FROM eb_shipping_templates_free WHERE temp_id = ?", id));
            } catch (Exception e) { result.put("free", new ArrayList<>()); }
            // 不包邮区域
            try {
                result.put("region", jdbcTemplate.queryForList(
                    "SELECT * FROM eb_shipping_templates_region WHERE temp_id = ?", id));
            } catch (Exception e) { result.put("region", new ArrayList<>()); }
        } catch (Exception e) {
            return CommonResult.failed("模板不存在");
        }
        return CommonResult.success(result);
    }

    @Operation(summary = "包邮列表")
    @GetMapping("/shipping/free/list")
    public CommonResult<?> freeList(@RequestParam Integer tempId) {
        List<Map<String, Object>> list = new ArrayList<>();
        try {
            list = jdbcTemplate.queryForList(
                "SELECT * FROM eb_shipping_templates_free WHERE temp_id = ?", tempId);
        } catch (Exception ignore) {}
        return CommonResult.success(list);
    }

    @Operation(summary = "不包邮区域列表")
    @GetMapping("/shipping/region/list")
    public CommonResult<?> regionList(@RequestParam Integer tempId) {
        List<Map<String, Object>> list = new ArrayList<>();
        try {
            list = jdbcTemplate.queryForList(
                "SELECT * FROM eb_shipping_templates_region WHERE temp_id = ?", tempId);
        } catch (Exception ignore) {}
        return CommonResult.success(list);
    }
}