package com.example.crmeb.admin.controller.admin;

import com.example.crmeb.common.result.CommonResult;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.io.File;

@Tag(name = "文件上传")
@RestController
@RequestMapping("/api/admin/upload")
public class UploadController {

    @Operation(summary = "文件上传")
    @PostMapping("/file")
    public CommonResult<?> upload(@RequestParam("file") MultipartFile file) {
        if (file.isEmpty()) {
            return CommonResult.failed("文件不能为空");
        }
        String dir = "uploads/";
        File dirFile = new File(dir);
        if (!dirFile.exists()) {
            dirFile.mkdirs();
        }
        String fileName = System.currentTimeMillis() + "_" + file.getOriginalFilename();
        File dest = new File(dir + fileName);
        try {
            file.transferTo(dest);
        } catch (Exception e) {
            return CommonResult.failed("文件上传失败");
        }
        return CommonResult.success("/uploads/" + fileName);
    }
}
