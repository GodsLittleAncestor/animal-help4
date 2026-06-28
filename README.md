# 🐱 猫托邦（Catopia）—— 流浪猫综合治理平台

> 连接社区居民、爱心商户与救助机构，打通流浪猫发现、救助、绝育、领养全流程。

---

## 📋 项目简介

全国流浪猫数量超过 4000 万只，社区无序投喂、就医难、TNR 普及率低是长期痛点。猫托邦以「多方共建」为核心理念，搭建了一个连接**爱心居民、学生与线下商户**的流浪猫综合治理公益平台。

**技术选型：** SpringBoot + Vue 2 + Element UI + MyBatis-Plus + MySQL  
**AI 能力：** TensorFlow.js 浏览器端猫种识别（MobileNet V2）  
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
| 🤖 AI 猫种识别 | 上传猫照 → TensorFlow.js 浏览器识别品种 → 一键建档 |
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
| AI | TensorFlow.js + MobileNet V2（浏览器端） |
| 地图 | 高德地图 JS API 2.0 |
| 图表 | ECharts 5.3 |
| Markdown | Mavon Editor |
| 构建工具 | Maven + Vue CLI |

---

## 🔧 环境要求

- **JDK** 1.8+
- **MySQL** 5.7+ (推荐 8.0)
- **Maven** 3.6+
- **Node.js** 16+

---

## 🚀 快速启动

### 方式一：一键启动（推荐）

双击项目根目录的 `一键启动.bat`，自动完成 MySQL 检测、后端编译启动、前端依赖安装启动，浏览器自动打开。

### 方式二：手动启动

#### 1. 数据库初始化

```sql
CREATE DATABASE IF NOT EXISTS stray_animal DEFAULT CHARSET utf8mb4;
```

依次导入：
- `stray_animal.sql`（基础表）
- `sql/new_tables.sql`（商户、投喂点、AI记录、公示等新表）

### 2. 修改配置

编辑 `springboot/src/main/resources/application.yml`：

```yaml
spring:
  datasource:
    password: 你的数据库密码

files:
  upload:
    path: 你的项目路径/springboot/files/
```

### 3. 启动后端

```bash
cd springboot
mvn clean package -DskipTests
java -jar target/springboot-0.0.1-SNAPSHOT.jar
```

后端运行在 **http://localhost:9091**

### 4. 启动前端

```bash
cd vue
npm install

# Node.js 17+ 需要：
# Windows: $env:NODE_OPTIONS="--openssl-legacy-provider"
# Mac/Linux: export NODE_OPTIONS="--openssl-legacy-provider"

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

## 📁 项目结构

```
animal-help/
├── springboot/                 # 后端
│   ├── src/main/java/          # Java 源码
│   ├── src/main/resources/     # 配置文件
│   ├── files/                  # 上传文件目录（含12张猫咪示例图）
│   └── pom.xml
├── vue/                        # 前端
│   ├── src/
│   │   ├── views/              # 页面组件
│   │   │   ├── front/          # 前台页面
│   │   │   └── ...             # 后台页面
│   │   ├── components/         # 公共组件
│   │   ├── assets/             # 静态资源
│   │   ├── router/             # 路由
│   │   └── utils/              # 工具函数
│   └── package.json
├── sql/                        # 数据库脚本
│   └── new_tables.sql          # 新增表（商户/投喂点/AI记录/公示）
├── stray_animal.sql            # 原始数据库
└── README.md
```

---

## ⚡ 快捷脚本

| 脚本 | 用途 |
|------|------|
| `一键启动.bat` | 一键启动全部服务（MySQL + 后端 + 前端） |
| `打包提交.bat` | 清理编译缓存，生成提交版文件夹 |

---

## 📄 参考来源

本项目基于 [MilesSG/AnimalRescueSystem](https://github.com/MilesSG/AnimalRescueSystem) 的 SpringBoot + Vue 基础架构进行二次开发。前端视觉设计、品牌系统、AI 识别、商户入驻、投喂点地图、爱心公示、猫咪集市等模块均为自主设计与实现。
