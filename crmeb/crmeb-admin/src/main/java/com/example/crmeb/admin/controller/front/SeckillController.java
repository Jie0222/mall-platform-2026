package com.example.crmeb.admin.controller.front;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.example.crmeb.common.model.seckill.StoreSeckill;
import com.example.crmeb.common.result.CommonResult;
import com.example.crmeb.service.service.StoreSeckillService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Tag(name = "秒杀")
@RestController
@RequestMapping("/api/front/seckill")
public class SeckillController {

    @Autowired
    private StoreSeckillService storeSeckillService;

    @Operation(summary = "秒杀首页")
    @GetMapping("/index")
    public CommonResult<?> index() {
        return list();
    }

    @Operation(summary = "秒杀商品列表")
    @GetMapping("/list")
    public CommonResult<?> list() {
        LambdaQueryWrapper<StoreSeckill> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(StoreSeckill::getIsShow, true).eq(StoreSeckill::getIsDel, false)
                .orderByDesc(StoreSeckill::getId);
        List<StoreSeckill> list = storeSeckillService.list(wrapper);
        // 将 images 数组的第一个元素作为 image 返回（前端期望 image 字段）
        list.forEach(item -> {
            if (item.getImages() != null && !item.getImages().isEmpty()) {
                try {
                    // images 是 JSON 数组格式，取第一个
                    String images = item.getImages();
                    if (images.startsWith("[")) {
                        images = images.substring(1);
                        if (images.contains(",")) {
                            images = images.substring(0, images.indexOf(","));
                        }
                        if (images.endsWith("]")) {
                            images = images.substring(0, images.length() - 1);
                        }
                        images = images.replace("\"", "").trim();
                        item.setImage(images);
                    } else {
                        item.setImage(images);
                    }
                } catch (Exception e) {
                    // 忽略解析错误
                }
            }
        });
        return CommonResult.success(list);
    }

    @Operation(summary = "秒杀商品详情")
    @GetMapping("/detail/{id}")
    public CommonResult<?> detail(@PathVariable Integer id) {
        return CommonResult.success(storeSeckillService.getById(id));
    }
}
