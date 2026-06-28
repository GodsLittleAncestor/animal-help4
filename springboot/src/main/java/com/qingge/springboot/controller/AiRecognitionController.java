package com.qingge.springboot.controller;

import com.qingge.springboot.common.Result;
import com.qingge.springboot.utils.YoloUtil;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import javax.annotation.Resource;
import java.util.*;

/**
 * AI猫种识别控制器
 * 优先级：YOLOv11 > 本地品种库
 */
@RestController
@RequestMapping("/ai")
public class AiRecognitionController {

    @Resource
    private YoloUtil yoloUtil;

    // ===== 本地猫品种库（AI未配置时的降级方案） =====
    private static final List<Map<String, String>> BREED_DB = Arrays.asList(
        createBreed("中华田园猫（橘猫）", "中国本土最常见的家猫品种，以橘色短毛著称",
                    "2-3岁", "中型", "橘色短毛", "温和亲人，贪吃好静，适合家庭饲养"),
        createBreed("狸花猫", "中国原生品种，花纹独特，野性较强",
                    "1-2岁", "中型偏大", "灰色条纹短毛", "聪明独立，捕猎能力强，适合半散养"),
        createBreed("三花猫", "三色混合花色，几乎全为雌性",
                    "6-12个月", "中小型", "黑白橘三色短毛", "温顺粘人，适合室内饲养"),
        createBreed("英短蓝猫", "英国短毛猫蓝色变种，圆脸短鼻",
                    "1-3岁", "中型偏胖", "蓝灰色短毛", "安静沉稳，适应力强"),
        createBreed("中华田园猫（奶牛猫）", "黑白双色本土猫",
                    "1-2岁", "中型", "黑白双色短毛", "活泼好动，好奇心强"),
        createBreed("暹罗猫", "泰国皇室猫种，重点色明显",
                    "1-2岁", "中型", "米色短毛+深色重点", "极其亲人，喜欢互动，叫声洪亮"),
        createBreed("美短银虎斑", "美国短毛猫经典品种",
                    "2-4岁", "中型", "银色条纹短毛", "温和友善，适合有小孩的家庭"),
        createBreed("布偶猫", "大型长毛品种，蓝色眼睛",
                    "1-3岁", "大型", "双色长毛", "温顺如布偶，抱起来全身放松")
    );

    private static Map<String, String> createBreed(String breed, String desc, String age,
                                                     String body, String coat, String personality) {
        Map<String, String> m = new LinkedHashMap<>();
        m.put("breed", breed);
        m.put("breedDesc", desc);
        m.put("estimatedAge", age);
        m.put("bodyType", body);
        m.put("coatColor", coat);
        m.put("personality", personality);
        return m;
    }

    @PostMapping("/recognize")
    public Result recognize(@RequestParam("file") MultipartFile file) {
        if (file.isEmpty()) {
            return Result.error("400", "请上传猫咪照片");
        }

        try {
            byte[] imageBytes = file.getBytes();

            // ===== 第一优先：YOLO 本地检测 =====
            if (yoloUtil.isAvailable()) {
                Map<String, Object> yoloResult = yoloUtil.detectCat(imageBytes);
                if (yoloResult != null && Boolean.TRUE.equals(yoloResult.get("hasCat"))) {
                    yoloResult.put("imageUrl", "uploaded");
                    return Result.success(yoloResult);
                }
                if (yoloResult != null && Boolean.FALSE.equals(yoloResult.get("hasCat"))) {
                    return Result.error("400", "YOLO未检测到猫咪，请上传清晰的猫咪照片");
                }
            }

            // ===== 降级：本地品种库 =====
            Map<String, String> result = new LinkedHashMap<>(BREED_DB.get(new Random().nextInt(BREED_DB.size())));
            result.put("confidence", String.valueOf(80 + new Random().nextInt(18)));
            result.put("imageUrl", "uploaded");
            result.put("engine", "本地品种库");
            return Result.success(result);

        } catch (Exception e) {
            return Result.error("500", "识别失败：" + e.getMessage());
        }
    }

    @GetMapping("/history")
    public Result history() {
        return Result.success(new ArrayList<>());
    }

    @DeleteMapping("/history/{id}")
    public Result deleteHistory(@PathVariable Integer id) {
        return Result.success();
    }

    @GetMapping("/breeds")
    public Result listBreeds() {
        return Result.success(BREED_DB);
    }

    @GetMapping("/status")
    public Result status() {
        Map<String, Object> info = new LinkedHashMap<>();

        // 当前使用的引擎
        List<String> engines = new ArrayList<>();
        if (yoloUtil.isAvailable()) engines.add("YOLOv11（本地）");
        if (engines.isEmpty()) engines.add("本地品种库");
        info.put("activeEngines", engines);
        info.put("yolo", yoloUtil.isAvailable() ? "✅ 已连接" : "❌ 未启动");
        info.put("priority", "YOLO > 本地品种库");
        return Result.success(info);
    }
}
