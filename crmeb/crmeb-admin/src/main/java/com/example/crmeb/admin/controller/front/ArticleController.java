package com.example.crmeb.admin.controller.front;

import com.example.crmeb.common.result.CommonResult;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * 文章接口（简化版：ArticleService 已随内容模块移除，返回空列表）
 */
@Tag(name = "文章")
@RestController("frontArticleController")
@RequestMapping("/api/front/article")
public class ArticleController {

    @Operation(summary = "文章列表")
    @GetMapping("/list")
    public CommonResult<?> list() {
        return CommonResult.success(List.of());
    }
}
