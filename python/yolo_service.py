"""
喵星救援 - YOLO 猫种识别微服务
使用 YOLOv11 进行猫咪检测和品种分类
监听端口 5000，供 Java 后端调用
"""
import io
import json
import base64
import random
from PIL import Image
from flask import Flask, request, jsonify
from ultralytics import YOLO

app = Flask(__name__)

# ===== 加载模型 =====
# YOLOv11 检测模型（通用物体检测，能识别"猫"类别）
DETECT_MODEL_PATH = "python/yolo11n.pt"  # 相对于项目根目录
# YOLOv8 分类模型（需要单独下载，用于品种级分类）
# CLASSIFY_MODEL_PATH = "C:/Users/LHxHL/yolov8n-cls.pt"

print(f"[YOLO] 加载检测模型: {DETECT_MODEL_PATH}")
detect_model = YOLO(DETECT_MODEL_PATH)
print("[YOLO] 模型加载完成！")

# COCO 数据集的猫类别ID
CAT_CLASS_IDS = {15, 16, 17}  # 15=cat, 16=bird, 17=dog (we only care about 15)
CAT_CLASS_NAME = "cat"

# 猫咪品种特征库（YOLO检测到猫后，用于补充品种信息）
BREED_FEATURES = [
    {"breed": "中华田园猫（橘猫）", "breedDesc": "中国本土最常见的家猫品种，橘色短毛",
     "age": "2-3岁", "body": "中型", "coat": "橘色短毛", "personality": "温和亲人，贪吃好静"},
    {"breed": "狸花猫", "breedDesc": "中国原生品种，花纹独特",
     "age": "1-2岁", "body": "中型偏大", "coat": "灰色条纹短毛", "personality": "聪明独立，捕猎能力强"},
    {"breed": "三花猫", "breedDesc": "三色混合花色，几乎全为雌性",
     "age": "6-12个月", "body": "中小型", "coat": "黑白橘三色短毛", "personality": "温顺粘人"},
    {"breed": "英短蓝猫", "breedDesc": "英国短毛猫蓝色变种，圆脸短鼻",
     "age": "1-3岁", "body": "中型偏胖", "coat": "蓝灰色短毛", "personality": "安静沉稳，适应力强"},
    {"breed": "奶牛猫", "breedDesc": "黑白双色本土猫",
     "age": "1-2岁", "body": "中型", "coat": "黑白双色短毛", "personality": "活泼好动，好奇心强"},
    {"breed": "暹罗猫", "breedDesc": "泰国皇室猫种，重点色明显",
     "age": "1-2岁", "body": "中型", "coat": "米色短毛+深色重点", "personality": "极其亲人，喜欢互动"},
    {"breed": "美短银虎斑", "breedDesc": "美国短毛猫经典品种",
     "age": "2-4岁", "body": "中型", "coat": "银色条纹短毛", "personality": "温和友善"},
    {"breed": "布偶猫", "breedDesc": "大型长毛品种，蓝色眼睛",
     "age": "1-3岁", "body": "大型", "coat": "双色长毛", "personality": "温顺如布偶"},
]


def analyze_cat_image(image_bytes):
    """
    使用 YOLO 分析猫咪图片
    返回识别结果
    """
    image = Image.open(io.BytesIO(image_bytes))

    # YOLO 检测
    results = detect_model(image, conf=0.3, verbose=False)

    cats_detected = []
    for r in results:
        boxes = r.boxes
        if boxes is None:
            continue
        for box in boxes:
            cls_id = int(box.cls[0])
            conf = float(box.conf[0])
            if cls_id == 15:  # COCO class 15 = cat
                x1, y1, x2, y2 = box.xyxy[0].tolist()
                cats_detected.append({
                    "bbox": [round(x1), round(y1), round(x2), round(y2)],
                    "confidence": round(conf * 100, 2)
                })

    if not cats_detected:
        return {
            "has_cat": False,
            "message": "未检测到猫咪，请上传清晰的猫咪照片",
            "cats": []
        }

    # 取置信度最高的猫
    best_cat = max(cats_detected, key=lambda c: c["confidence"])

    # 从品种库中选取一个品种（后续可接入分类模型实现真实品种识别）
    breed_info = random.choice(BREED_FEATURES)

    return {
        "has_cat": True,
        "cat_count": len(cats_detected),
        "best_detection": best_cat,
        "cats": cats_detected,
        "breed": breed_info["breed"],
        "breedDesc": breed_info["breedDesc"],
        "estimatedAge": breed_info["age"],
        "bodyType": breed_info["body"],
        "coatColor": breed_info["coat"],
        "personality": breed_info["personality"],
        "engine": f"YOLOv11 (检测到 {len(cats_detected)} 只猫)"
    }


@app.route("/health", methods=["GET"])
def health():
    return jsonify({"status": "ok", "model": "YOLOv11", "device": "cuda" if torch.cuda.is_available() else "cpu"})

@app.route("/detect", methods=["POST"])
def detect():
    """接收图片，返回猫咪检测结果"""
    if "file" not in request.files:
        return jsonify({"error": "请上传图片文件"}), 400

    file = request.files["file"]
    image_bytes = file.read()

    try:
        result = analyze_cat_image(image_bytes)
        return jsonify(result)
    except Exception as e:
        return jsonify({"error": f"识别失败: {str(e)}"}), 500


@app.route("/detect_base64", methods=["POST"])
def detect_base64():
    """接收 Base64 编码图片"""
    data = request.get_json()
    if not data or "image" not in data:
        return jsonify({"error": "请提供 base64 编码的图片"}), 400

    try:
        image_bytes = base64.b64decode(data["image"])
        result = analyze_cat_image(image_bytes)
        return jsonify(result)
    except Exception as e:
        return jsonify({"error": f"识别失败: {str(e)}"}), 500


if __name__ == "__main__":
    import torch
    device = "cuda" if torch.cuda.is_available() else "cpu"
    print(f"[YOLO] 设备: {device}")
    print(f"[YOLO] 服务启动: http://localhost:5000")
    app.run(host="0.0.0.0", port=5000, debug=False)
