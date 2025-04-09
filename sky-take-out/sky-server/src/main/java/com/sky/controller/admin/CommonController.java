package com.sky.controller.admin;

import com.sky.constant.MessageConstant;
import com.sky.properties.AliOssProperties;
import com.sky.result.Result;
import com.sky.utils.AliOssUtil;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import lombok.extern.slf4j.Slf4j;
import lombok.extern.slf4j.XSlf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.multipart.MultipartFile;

import java.io.File;
import java.io.IOException;
import java.util.UUID;

/**
 * 通用接口
 */
@RestController
@RequestMapping("/admin/common")
@Slf4j
@Api(tags = "通用接口")
public class CommonController {

    @Value("${sky.file.upload-dir}")
    private String uploadPath;
    @Value("${sky.file.access-url}")
    private String urlPrefix;
    @Value("${sky.file.base-url}")
    private String baseUrl;
    /**
     * 文件上传
     * @param file
     * @return
     */
    /*
    oss需要付费，已改成本地数据库存储

     */
//    @Autowired
//    private AliOssUtil aliOssUtil;
    @PostMapping("/upload")
    @ApiOperation("文件上传")


    public Result<String> upload(MultipartFile file){

        log.info("文件上传：{}",file);

        try {
            //原始文件名
            String originalFilename = file.getOriginalFilename();
            //截取原始文件的后缀名
            String extension = originalFilename.substring(originalFilename.lastIndexOf("."));
            //构造唯一的文件名
            String fileName = UUID.randomUUID().toString() + extension;
            // 创建目录（如果不存在）
            File directory = new File(uploadPath);
            if (!directory.exists()) {
                directory.mkdirs();
            }
            // 完整存储路径
            String fullPath = uploadPath + "/" + fileName;
            // 保存文件到本地
            file.transferTo(new File(fullPath));

//            String filePath = aliOssUtil.upload(file.getBytes(), objectName);
            // 返回访问URL
//            String fileUrl = urlPrefix + "/" + fileName;
            String fileUrl = baseUrl + urlPrefix + "/" + fileName;
            log.info("文件上传成功，存储路径：{}，访问URL：{}", fullPath, fileUrl);
            return Result.success(fileUrl);

        } catch (IOException e) {

            log.error("文件上传失败:{}", e);

        }

        return Result.error(MessageConstant.UPLOAD_FAILED);
    }
}
