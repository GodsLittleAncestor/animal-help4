package com.qingge.springboot.utils;

import cn.hutool.core.util.StrUtil;
import cn.hutool.http.HttpUtil;
import cn.hutool.json.JSONObject;
import cn.hutool.json.JSONUtil;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;

import javax.annotation.PostConstruct;
import java.util.*;

/**
 * YOLO 猫种识别工具类
 * 调用 Python YOLO 微服务进行猫咪检测
 *
 * 服务启动：python python/yolo_service.py
 * 端口：5000
 */
@Component
public class YoloUtil {

    @Value("${yolo.service.url:http://localhost:5000}")
    private String serviceUrl;

    @Value("${yolo.enabled:true}")
    private boolean configEnabled;

    private boolean available;

    @PostConstruct
    public void init() {
        checkHealth();
    }

    public boolean isAvailable() {
        return configEnabled && available;
    }

    /**
     * 健康检查
     */
    public boolean checkHealth() {
        try {
            String result = HttpUtil.get(serviceUrl + "/health", 2000);
            JSONObject json = JSONUtil.parseObj(result);
            available = "ok".equals(json.getStr("status"));
            return available;
        } catch (Exception e) {
            available = false;
            return false;
        }
    }

    /**
     * 检测图片中的猫咪
     * @param imageBytes 图片字节数组
     * @return 识别结果
     */
    public Map<String, Object> detectCat(byte[] imageBytes) {
        if (!isAvailable()) return null;

        try {
            // 使用 Base64 方式调用（避免 multipart 兼容问题）
            String base64 = java.util.Base64.getEncoder().encodeToString(imageBytes);
            Map<String, Object> body = new HashMap<>();
            body.put("image", base64);

            String result = HttpUtil.post(serviceUrl + "/detect_base64",
                    cn.hutool.json.JSONUtil.toJsonStr(body), 15000);
            JSONObject json = JSONUtil.parseObj(result);

            if (json.containsKey("error")) {
                return null;
            }

            Map<String, Object> map = new LinkedHashMap<>();
            map.put("hasCat", json.getBool("has_cat", false));
            map.put("catCount", json.getInt("cat_count", 0));
            map.put("breed", json.getStr("breed"));
            map.put("breedDesc", json.getStr("breedDesc"));
            map.put("estimatedAge", json.getStr("estimatedAge"));
            map.put("bodyType", json.getStr("bodyType"));
            map.put("coatColor", json.getStr("coatColor"));
            map.put("personality", json.getStr("personality"));
            map.put("engine", json.getStr("engine", "YOLOv11"));

            // 最佳检测结果
            JSONObject best = json.getJSONObject("best_detection");
            if (best != null) {
                map.put("confidence", String.valueOf(best.getDouble("confidence", 0.0).intValue()));
            } else {
                map.put("confidence", "0");
            }

            return map;
        } catch (Exception e) {
            available = false;
            return null;
        }
    }
}
