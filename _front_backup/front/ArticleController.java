package com.example.crmeb.admin.controller.front;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.example.crmeb.common.model.article.Article;
import com.example.crmeb.common.result.CommonResult;
import com.example.crmeb.service.service.ArticleService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Tag(name = "鏂囩珷")
@RestController("frontArticleController")
@RequestMapping("/api/front/article")
public class ArticleController {

    @Autowired
    private ArticleService articleService;

    @Operation(summary = "鏂囩珷鍒楄〃")
    @GetMapping("/list")
    public CommonResult<?> list() {
        LambdaQueryWrapper<Article> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(Article::getStatus, true).eq(Article::getIsDel, false)
                .orderByDesc(Article::getId);
        List<Article> list = articleService.list(wrapper);
        return CommonResult.success(list);
    }

    @Operation(summary = "鏂囩珷璇︽儏")
    @GetMapping("/info")
    public CommonResult<?> detail(@RequestParam Integer id) {
        return CommonResult.success(articleService.getById(id));
    }
}
