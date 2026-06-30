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

@Tag(name = "绉掓潃")
@RestController
@RequestMapping("/api/front/seckill")
public class SeckillController {

    @Autowired
    private StoreSeckillService storeSeckillService;

    @Operation(summary = "绉掓潃棣栭〉")
    @GetMapping("/index")
    public CommonResult<?> index() {
        return list();
    }

    @Operation(summary = "绉掓潃鍟嗗搧鍒楄〃")
    @GetMapping("/list")
    public CommonResult<?> list() {
        LambdaQueryWrapper<StoreSeckill> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(StoreSeckill::getIsShow, true).eq(StoreSeckill::getIsDel, false)
                .orderByDesc(StoreSeckill::getId);
        List<StoreSeckill> list = storeSeckillService.list(wrapper);
        // 灏?images 鏁扮粍鐨勭涓€涓厓绱犱綔涓?image 杩斿洖锛堝墠绔湡鏈?image 瀛楁锛?        list.forEach(item -> {
            if (item.getImages() != null && !item.getImages().isEmpty()) {
                try {
                    // images 鏄?JSON 鏁扮粍鏍煎紡锛屽彇绗竴涓?                    String images = item.getImages();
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
                    // 蹇界暐瑙ｆ瀽閿欒
                }
            }
        });
        return CommonResult.success(list);
    }

    @Operation(summary = "绉掓潃鍟嗗搧璇︽儏")
    @GetMapping("/detail/{id}")
    public CommonResult<?> detail(@PathVariable Integer id) {
        return CommonResult.success(storeSeckillService.getById(id));
    }
}
