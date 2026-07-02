package com.example.crmeb.admin.controller.admin;

import com.example.crmeb.common.result.CommonResult;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.web.bind.annotation.*;

import java.util.*;

/**
 * 系统组合数据管理
 * 数据库表: eb_system_group / eb_system_group_data
 */
@Tag(name = "系统组合数据")
@RestController
@RequestMapping("/api/admin/system/group")
public class SystemGroupDataController {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    @Operation(summary = "组合数据分组列表")
    @GetMapping("/list")
    public CommonResult<?> list(@RequestParam(defaultValue = "1") Integer page,
                                @RequestParam(defaultValue = "20") Integer limit,
                                @RequestParam(required = false) String keywords) {
        StringBuilder sql = new StringBuilder("SELECT id, name, form_id AS formId, info, create_time, update_time FROM eb_system_group WHERE 1=1");
        List<Object> args = new ArrayList<>();
        if (keywords != null && !keywords.isEmpty()) {
            sql.append(" AND name LIKE ?");
            args.add("%" + keywords + "%");
        }
        sql.append(" ORDER BY id DESC");
        List<Map<String, Object>> records;
        try {
            records = jdbcTemplate.queryForList(sql.toString(), args.toArray());
        } catch (Exception e) {
            records = new ArrayList<>();
        }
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

    @Operation(summary = "组合数据值列表(按 gid)")
    @GetMapping("/data/list")
    public CommonResult<?> dataList(@RequestParam(required = false) Integer gid,
                                    @RequestParam(required = false) String keywords,
                                    @RequestParam(defaultValue = "1") Integer page,
                                    @RequestParam(defaultValue = "20") Integer limit) {
        StringBuilder sql = new StringBuilder("SELECT id, gid, value, sort, status, create_time, update_time FROM eb_system_group_data WHERE status = 1");
        List<Object> args = new ArrayList<>();
        if (gid != null) {
            sql.append(" AND gid = ?");
            args.add(gid);
        }
        if (keywords != null && !keywords.isEmpty()) {
            sql.append(" AND value LIKE ?");
            args.add("%" + keywords + "%");
        }
        sql.append(" ORDER BY sort DESC, id DESC");
        List<Map<String, Object>> records;
        try {
            records = jdbcTemplate.queryForList(sql.toString(), args.toArray());
        } catch (Exception e) {
            records = new ArrayList<>();
        }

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

    @Operation(summary = "新增组合数据分组")
    @PostMapping("/save")
    public CommonResult<?> save(@RequestParam String name,
                                @RequestParam(required = false) Integer formId,
                                @RequestParam(required = false) String info) {
        jdbcTemplate.update(
            "INSERT INTO eb_system_group (name, form_id, info, create_time, update_time) VALUES (?, ?, ?, NOW(), NOW())",
            name, formId, info);
        return CommonResult.success();
    }

    @Operation(summary = "更新组合数据分组")
    @PostMapping("/update")
    public CommonResult<?> update(@RequestParam Integer id,
                                  @RequestParam String name,
                                  @RequestParam(required = false) Integer formId,
                                  @RequestParam(required = false) String info) {
        jdbcTemplate.update(
            "UPDATE eb_system_group SET name = ?, form_id = ?, info = ?, update_time = NOW() WHERE id = ?",
            name, formId, info, id);
        return CommonResult.success();
    }

    @Operation(summary = "删除组合数据分组")
    @GetMapping("/delete")
    public CommonResult<?> delete(@RequestParam Integer id) {
        jdbcTemplate.update("DELETE FROM eb_system_group WHERE id = ?", id);
        jdbcTemplate.update("DELETE FROM eb_system_group_data WHERE gid = ?", id);
        return CommonResult.success();
    }
}