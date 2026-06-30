# 🐱 猫托邦（Catopia）—— 流浪猫综合治理平台

> 连接社区居民、爱心商户与救助机构，打通流浪猫发现、救助、绝育、领养全流程。

---

## 📋 项目简介

全国流浪猫数量超过 4000 万只，社区无序投喂、就医难、TNR 普及率低是长期痛点。猫托邦以「多方共建」为核心理念，搭建了一个连接**爱心居民、学生与线下商户**的流浪猫综合治理公益平台。

**技术选型：** SpringBoot + Vue 2 + Element UI + MyBatis-Plus + MySQL  
**AI 能力：** TensorFlow.js MobileNet V2 浏览器端实时猫种识别（主力）+ YOLOv11 Python 服务端降级备份  
**地图服务：** 高德地图 JS API  

---

## 🎯 核心功能

### 前台（用户端）

| 模块 | 说明 |
|------|------|
| 🏠 首页 | 猫咪视频 Hero + 公告 + 待领养猫咪列表 |
| 🐱 猫咪领养 | 流浪猫信息浏览与领养申请 |
| 🏪 猫咪集市 | 爱心商户发布的猫咪（领养/售卖） |
| 🏥 爱心商户 | 宠物医院/宠物店/商超入驻，提供低价医疗、物资、临时安置 |
| 🤖 AI 猫种识别 | 上传猫照 → YOLOv11 识别品种 → 一键建档 |
| 📍 投喂点查询 | 高德地图标注社区认证投喂点 + 投喂规范 |
| 💰 爱心公示 | 资金收支明细 + 物资捐赠公示 |
| 🆘 流浪救助 | 上报流浪猫信息、申请救助 |
| 🔍 走失寻回 | 丢失宠物信息发布与比对 |
| 💬 猫咪社区 | 论坛发帖 + 评论互动 |
| 📚 养护科普 | 猫咪饲养知识、TNR 指南、疾病预防 |

### 后台（管理端）

| 模块 | 说明 |
|------|------|
| 👤 用户管理 | 账号管理、角色权限（RBAC） |
| 🐈 动物管理 | 流浪猫信息 CRUD |
| 📋 领养管理 | 领养申请审核与跟踪 |
| ✂️ 绝育管理 | TNR 绝育登记 |
| 🚑 救助管理 | 救助过程记录 |
| 💊 医疗管理 | 动物医疗信息 |
| 🎁 捐赠管理 | 捐赠记录管理 |
| 📝 内容管理 | 文章、帖子、公告 |
| 📊 数据统计 | 数据可视化分析 |

---

## 🛠️ 技术栈

| 层 | 技术 |
|------|------|
| 后端框架 | SpringBoot 2.5.9 |
| ORM | MyBatis-Plus 3.5.1 |
| 数据库 | MySQL 8.0 |
| 前端框架 | Vue 2.x + Vue Router + Vuex |
| UI 组件 | Element UI |
| 动画 | GSAP (GreenSock) + ScrollTrigger |
| AI 猫种识别 | TensorFlow.js + MobileNet V2（浏览器端主力）→ YOLOv11n Python 服务端（降级备份） |
| 地图 | 高德地图 JS API 2.0 |
| 图表 | ECharts 5.3 |
| Markdown | Mavon Editor |
| 构建工具 | Maven + Vue CLI |

---

## 🔧 环境配置

### 硬件要求

- CPU：Intel i5 或以上
- 内存：8GB 或以上（AI 模块需要额外内存）
- 硬盘：剩余 5GB+（模型文件约 6MB）

### 软件依赖

| 软件 | 版本要求 | 说明 |
|------|---------|------|
| JDK | 1.8+ | SpringBoot 运行环境 |
| MySQL | 5.7+（推荐 8.0） | 数据库服务 |
| Maven | 3.6+ | 后端构建工具 |
| Node.js | 16+ | 前端构建与运行 |
| Python | 3.8+ | YOLO AI 识别服务 |

### Python 环境配置（AI 猫种识别需要）

```bash
cd python
pip install -r requirements.txt
```

`requirements.txt` 包含：
```
torch>=2.0.0
ultralytics>=8.0.0
flask>=2.0.0
pillow>=9.0.0
```

> 有 NVIDIA GPU 可安装 CUDA 版 PyTorch：`pip install torch --index-url https://download.pytorch.org/whl/cu121`

---

## 🚀 操作流程

### 方式一：一键启动（推荐）

双击 `一键启动.bat`，输入本机 MySQL 用户名密码（直接回车用默认值），自动完成：

```
JDK/Maven/Node 环境检测
    ↓
MySQL 自动查找 + 连接
    ↓
自动建库 stray_animal
    ↓
首次运行自动导入 SQL（之后跳过）
    ↓
后端编译 + 启动（:9091）
    ↓
前端 npm install + 启动（:8080）
    ↓
浏览器自动打开
```

### 方式二：手动启动

#### 第一步：初始化数据库

打开 MySQL 客户端，依次执行：

```sql
CREATE DATABASE IF NOT EXISTS stray_animal DEFAULT CHARSET utf8mb4;
SOURCE stray_animal.sql;
SOURCE sql/new_tables.sql;
```
```

或使用 Navicat/DBeaver 等工具导入。

#### 第二步：修改配置文件（可选）

数据库连接通过启动脚本的环境变量 `MYSQL_USER` / `MYSQL_PASS` 自动配置，文件上传路径已改为相对路径 `./files/`，一般无需手动修改。如需自定义，编辑 `springboot/src/main/resources/application.yml`。

#### 第三步：启动 YOLO AI 识别服务（可选）

AI 猫种识别的服务端降级备份，日常使用不需要启动（浏览器端 TF.js 即可完成识别）：

```bash
cd python
python yolo_service.py
```

服务运行在 **http://localhost:5000**，后端通过 HTTP 调用该服务进行猫种识别。

> 首次运行会自动下载 YOLOv11n 模型文件（约 6MB），请保持网络畅通。

#### 第四步：启动后端

```bash
cd springboot

# 首次运行：编译打包
mvn clean package -DskipTests

# 启动
java -jar target/springboot-0.0.1-SNAPSHOT.jar
```

后端运行在 **http://localhost:9091**

#### 第五步：启动前端

```bash
cd vue

# 首次运行：安装依赖
npm install

# Node.js 17+ 需设置环境变量（OpenSSL 兼容）
# Windows CMD:     set NODE_OPTIONS=--openssl-legacy-provider
# Windows PowerShell: $env:NODE_OPTIONS="--openssl-legacy-provider"
# Mac/Linux:       export NODE_OPTIONS="--openssl-legacy-provider"

# 启动开发服务器
npm run serve
```

前端运行在 **http://localhost:8080**

---

## 🔑 测试账号

| 角色 | 账号 | 密码 |
|------|------|------|
| 管理员 | admin | admin |
| 商户1（乐乐宠物医院） | merchant1 | 123 |
| 商户2（喵星球宠物馆） | merchant2 | 123 |

---

## 🤖 AI 猫种识别说明

猫托邦的 AI 识别采用**浏览器端推理为主 + 服务端 YOLO 降级备份**的双引擎架构：

### 主引擎：TensorFlow.js + MobileNet V2（浏览器端）

系统**默认且优先使用**浏览器端推理，无需服务端支持：

1. 用户上传猫照片 → Vue 组件将图片绘制到 Canvas
2. 浏览器加载 MobileNet V2 模型（约 17MB，首次下载后缓存）
3. 调用 `model.classify(image)` → 返回 ImageNet 1000 类预测
4. JS 前端品种过滤（37+ 猫品种）→ 展示结果 + 置信度

### 降级引擎：Python YOLOv11 服务（备份）

浏览器端 TF.js 失败时自动切换为服务端 YOLOv11 推理：

```
TF.js 失败 → POST /ai/recognize → SpringBoot → Flask → YOLOv11n → 结果
```

> 服务端识别需手动启动：`cd python && python yolo_service.py`

---

## 📁 项目结构

```
animal-help/
├── springboot/                     # SpringBoot 后端
│   ├── src/main/java/              # Java 源码
│   ├── src/main/resources/         # 配置文件（application.yml）
│   ├── files/                      # 上传文件目录（含猫咪示例图）
│   └── pom.xml                     # Maven 依赖
├── vue/                            # Vue 前端
│   ├── src/
│   │   ├── views/front/            # 前台页面
│   │   ├── components/             # 公共组件
│   │   ├── assets/                 # 静态资源
│   │   ├── router/                 # 路由配置
│   │   └── utils/                  # 工具函数（含 AI 识别调用）
│   └── package.json
├── python/                         # AI 识别服务（Python）
│   ├── yolo_service.py             # YOLOv11 Flask 服务
│   ├── yolo11n.pt                  # YOLOv11 模型文件（约 6MB）
│   └── requirements.txt            # Python 依赖清单
├── sql/
│   ├── stray_animal.sql            # 基础数据库脚本
│   └── new_tables.sql              # 扩展表（商户/投喂点/AI记录/公示）
├── 一键启动.bat                     # Windows 一键启动脚本
└── README.md
```

---

## ⚡ 常见问题

### MySQL 启动失败
- 确认 MySQL 服务已安装且服务名为 `MySQL80`
- 检查 `一键启动.bat` 中 MySQL 路径是否正确
- 可手动启动：`net start MySQL80`

### 前端无法启动（OpenSSL 错误）
- Node.js 17+ 的 OpenSSL 变更导致 Webpack 4 不兼容
- 解决方法：`set NODE_OPTIONS=--openssl-legacy-provider`

### AI 识别无响应
- 确认已启动 Python 服务：`cd python && python yolo_service.py`
- 检查 5000 端口是否被占用
- 确认 `yolo11n.pt` 模型文件存在

### 后端端口被占用
- 修改 `application.yml` 中 `server.port` 的值
- 或终止占用进程：`netstat -ano | findstr 9091`

---

## 📄 参考来源

本项目基于 [MilesSG/AnimalRescueSystem](https://github.com/MilesSG/AnimalRescueSystem) 的 SpringBoot + Vue 基础架构进行二次开发。前端视觉设计、品牌系统、AI 识别（YOLOv11 + TF.js）、商户入驻、投喂点地图、爱心公示、猫咪集市等模块均为自主设计与实现。
