<template>
  <div class="ai-recognition-page">
    <div class="page-header">
      <h2 class="page-title">
        <i class="el-icon-cpu"></i> AI 智能猫种识别
      </h2>
      <p class="page-desc">
        <el-tag type="success" size="mini" effect="plain">TensorFlow.js</el-tag>
        <el-tag size="mini" type="info" effect="plain">浏览器端运行</el-tag>
        <el-tag size="mini" type="warning" effect="plain">无需后端</el-tag>
        上传流浪猫照片，AI 在浏览器内自动识别品种，生成猫咪档案
      </p>
    </div>

    <!-- 模型加载状态 -->
    <el-alert
      v-if="modelStatus === 'loading'"
      title="正在加载 AI 模型..."
      type="info"
      :closable="false"
      show-icon
      style="margin-bottom: 16px;">
      <template slot="default">
        <i class="el-icon-loading"></i> 首次加载约需下载 17MB 模型文件，后续打开秒加载
      </template>
    </el-alert>
    <el-alert
      v-if="modelStatus === 'error'"
      title="模型加载失败，已切换到后端识别模式"
      type="warning"
      :closable="false"
      show-icon
      style="margin-bottom: 16px;">
    </el-alert>

    <div class="content-grid">
      <!-- 左侧：上传区域 -->
      <div class="upload-section">
        <el-card shadow="never" class="upload-card">
          <div class="upload-area" v-if="!uploadedImage">
            <el-upload
              class="upload-dragger"
              drag
              action=""
              :auto-upload="false"
              :show-file-list="false"
              :on-change="handleFileChange"
              accept="image/*"
            >
              <div class="upload-placeholder">
                <div class="upload-icon-wrap">
                  <i class="el-icon-camera-solid"></i>
                </div>
                <div class="upload-text">点击或拖拽猫咪照片到此区域</div>
                <div class="upload-hint">支持 JPG / PNG / WebP</div>
              </div>
            </el-upload>
          </div>
          <div class="preview-area" v-else>
            <div class="preview-box">
              <img :src="uploadedImage" class="preview-image" alt="preview">
              <canvas ref="canvasRef" style="display:none;"></canvas>
            </div>
            <div class="preview-actions">
              <el-button type="primary" size="medium" @click="startRecognition" :loading="recognizing" :disabled="recognizing">
                <i class="el-icon-magic-stick"></i> {{ recognizing ? 'AI 分析中...' : '开始识别' }}
              </el-button>
              <el-button size="medium" @click="resetUpload" :disabled="recognizing">重新上传</el-button>
            </div>
          </div>
        </el-card>

        <!-- 识别过程提示 -->
        <el-card shadow="never" v-if="recognizing" style="margin-top: 12px; text-align: center;">
          <el-steps :active="recognizeStep" align-center finish-status="success" style="padding: 12px 0;">
            <el-step title="加载图片" description="预处理"></el-step>
            <el-step title="AI 分析" description="MobileNet"></el-step>
            <el-step title="品种匹配" description="数据库"></el-step>
          </el-steps>
        </el-card>
      </div>

      <!-- 右侧：识别结果 -->
      <div class="result-section" v-if="result">
        <el-card shadow="never" class="result-card">
          <div slot="header" class="result-header">
            <span class="result-title">
              <i class="el-icon-success" style="color: #06D6A0;"></i> 识别结果
            </span>
            <div style="float: right;">
              <el-tag type="success" size="small" effect="plain">
                {{ result.engine }}
              </el-tag>
            </div>
          </div>

          <div class="result-breed-hero">
            <div class="breed-name">
              <span class="breed-icon">🐱</span>
              {{ result.breed }}
            </div>
            <el-progress
              :percentage="Number(result.confidence)"
              :color="'#06D6A0'"
              :stroke-width="12"
              style="margin-top: 12px;">
            </el-progress>
            <div class="confidence-text">AI 置信度 {{ result.confidence }}%</div>
          </div>

          <div class="result-grid">
            <div class="result-item">
              <label><i class="el-icon-collection-tag"></i> 品种简介</label>
              <span class="result-value">{{ result.breedDesc }}</span>
            </div>
            <div class="result-item">
              <label><i class="el-icon-time"></i> 预估年龄</label>
              <span class="result-value">{{ result.estimatedAge }}</span>
            </div>
            <div class="result-item">
              <label><i class="el-icon-odometer"></i> 体型</label>
              <span class="result-value">{{ result.bodyType }}</span>
            </div>
            <div class="result-item">
              <label><i class="el-icon-brush"></i> 毛色特征</label>
              <span class="result-value">{{ result.coatColor }}</span>
            </div>
            <div class="result-item result-item-full">
              <label><i class="el-icon-star-on"></i> 性格特点</label>
              <span class="result-value">{{ result.personality }}</span>
            </div>
          </div>

          <!-- Top-3 预测结果 -->
          <div v-if="result.topPredictions && result.topPredictions.length > 1" style="margin-top: 16px;">
            <el-divider content-position="left">其他可能品种</el-divider>
            <div class="top3-list">
              <div class="top3-item" v-for="(p, i) in result.topPredictions.slice(0, 3)" :key="i">
                <span class="top3-rank">#{{ i + 1 }}</span>
                <span class="top3-name">{{ p.name }}</span>
                <el-progress :percentage="p.score" :stroke-width="6" :show-text="false" style="width: 120px; display: inline-block; margin: 0 10px;" />
                <span class="top3-score">{{ p.score }}%</span>
              </div>
            </div>
          </div>

          <div class="result-actions">
            <el-button type="primary" icon="el-icon-plus" @click="createAnimalProfile">一键创建猫咪档案</el-button>
            <el-button type="success" plain icon="el-icon-s-promotion" @click="publishRescue">发布救助信息</el-button>
          </div>
        </el-card>
      </div>
    </div>
  </div>
</template>

<script>
import * as tf from '@tensorflow/tfjs'
import * as mobilenet from '@tensorflow-models/mobilenet'

// ImageNet 猫相关类别映射表
const CAT_CLASS_MAP = {
  'tabby':              { breed: '虎斑猫（美短/中华田园）', desc: '条纹花纹猫咪，最常见的家猫类型', age: '1-3岁', body: '中型', coat: '条纹短毛', personality: '聪明活泼，适应力强，适合家庭饲养' },
  'tiger cat':          { breed: '虎斑猫', desc: '带有类似老虎条纹的猫咪', age: '1-2岁', body: '中型偏大', coat: '深色条纹短毛', personality: '独立自信，捕猎本能强' },
  'Persian cat':        { breed: '波斯猫', desc: '古老的长毛猫品种，扁脸圆眼，贵族气质', age: '2-4岁', body: '中型', coat: '长毛柔软', personality: '安静温顺，喜欢舒适环境' },
  'Siamese cat':        { breed: '暹罗猫', desc: '泰国皇室猫种，重点色明显，蓝色杏眼', age: '1-3岁', body: '中型修长', coat: '短毛+重点色', personality: '极其亲人，聪明话多，喜欢与人互动' },
  'Egyptian Mau':       { breed: '埃及猫', desc: '古老猫种，身上有自然斑点花纹', age: '1-2岁', body: '中型', coat: '斑点短毛', personality: '忠诚聪明，对主人专一' },
  'cougar':             { breed: '大型野生猫科', desc: '非家猫品种（AI误判）', age: '未知', body: '大型', coat: '棕褐色', personality: '野生' },
  'lynx':               { breed: '猞猁', desc: '野生中型猫科动物，耳尖有簇毛', age: '未知', body: '中型', coat: '灰褐色短毛', personality: '野生' },
  'tiger':              { breed: '虎', desc: '大型猫科动物', age: '未知', body: '超大型', coat: '橙色条纹', personality: '野生' },
  'lion':               { breed: '狮子', desc: '大型猫科动物', age: '未知', body: '超大型', coat: '黄褐色', personality: '野生' },
  'leopard':            { breed: '豹', desc: '大型猫科动物', age: '未知', body: '大型', coat: '斑点花纹', personality: '野生' },
  'cheetah':            { breed: '猎豹', desc: '大型猫科动物', age: '未知', body: '大型', coat: '斑点花纹', personality: '野生' },
  'jaguar':             { breed: '美洲豹', desc: '大型猫科动物', age: '未知', body: '大型', coat: '斑点花纹', personality: '野生' },
  'snow leopard':       { breed: '雪豹', desc: '大型猫科动物', age: '未知', body: '大型', coat: '灰白色', personality: '野生' },
}

// 非猫类但常见的误识别映射
const COMMON_OBJECTS = {
  'dog': '检测到狗狗而非猫咪',
  'puppy': '检测到小狗而非猫咪',
  'guinea pig': '检测到小动物而非猫咪',
}

let tfModel = null
let tfLoading = false

export default {
  name: "AiRecognition",
  data() {
    return {
      uploadedImage: null,
      uploadedFile: null,
      recognizing: false,
      recognizeStep: 0,
      result: null,
      modelStatus: null  // null | loading | ready | error
    }
  },
  mounted() {
    this.loadModel()
  },
  methods: {
    async loadModel() {
      if (tfModel) {
        this.modelStatus = 'ready'
        return
      }
      if (tfLoading) return
      tfLoading = true
      this.modelStatus = 'loading'

      try {
        // 设置 backend 为 WebGL（浏览器GPU加速）
        await tf.setBackend('webgl')
        await tf.ready()
        tfModel = await mobilenet.load({ version: 2, alpha: 1.0 })
        this.modelStatus = 'ready'
        this.$message.success('AI 模型已就绪（TensorFlow.js + MobileNet V2）')
      } catch (e) {
        console.warn('TF.js 加载失败，降级到后端识别:', e.message)
        this.modelStatus = 'error'
        try {
          await tf.setBackend('cpu')
          await tf.ready()
          tfModel = await mobilenet.load({ version: 2, alpha: 1.0 })
          this.modelStatus = 'ready'
        } catch (e2) {
          this.$message.info('浏览器 AI 不可用，将使用后端识别')
        }
      } finally {
        tfLoading = false
      }
    },

    handleFileChange(file) {
      const reader = new FileReader()
      reader.onload = (e) => {
        this.uploadedImage = e.target.result
        this.uploadedFile = file.raw
        this.result = null
      }
      reader.readAsDataURL(file.raw)
    },

    resetUpload() {
      this.uploadedImage = null
      this.uploadedFile = null
      this.result = null
    },

    async startRecognition() {
      if (!this.uploadedFile) {
        this.$message.warning('请先上传猫咪照片')
        return
      }
      this.recognizing = true
      this.result = null
      this.recognizeStep = 0

      try {
        // Step 1: 加载图片
        this.recognizeStep = 1
        const img = await this.loadImage(this.uploadedImage)

        // 尝试浏览器端识别
        if (tfModel) {
          // Step 2: MobileNet 分类
          this.recognizeStep = 2
          const predictions = await tfModel.classify(img)

          if (predictions && predictions.length > 0) {
            // Step 3: 匹配品种库
            this.recognizeStep = 3
            const result = this.processPredictions(predictions)
            this.result = result
            this.recognizeStep = 3
            this.$message.success('TensorFlow.js 浏览器识别完成！')
          }
        } else {
          // 浏览器模型不可用，调用后端
          await this.backendRecognition()
        }
      } catch (e) {
        console.warn('浏览器识别失败:', e.message)
        // 降级到后端
        await this.backendRecognition()
      } finally {
        this.recognizing = false
      }
    },

    loadImage(src) {
      return new Promise((resolve, reject) => {
        const img = new Image()
        img.crossOrigin = 'anonymous'
        img.onload = () => resolve(img)
        img.onerror = reject
        img.src = src
      })
    },

    processPredictions(predictions) {
      // 找最匹配的猫品种
      const top = predictions[0]
      const className = top.className.toLowerCase()
      let breedInfo = null
      let isCat = false

      // 精确匹配
      for (const [key, info] of Object.entries(CAT_CLASS_MAP)) {
        if (className.includes(key.toLowerCase())) {
          breedInfo = info
          isCat = !['cougar', 'lynx', 'tiger', 'lion', 'leopard', 'cheetah', 'jaguar', 'snow leopard'].includes(key.toLowerCase())
          break
        }
      }

      // 模糊匹配——看是否包含 cat/feline/kitten
      if (!breedInfo) {
        if (className.includes('cat') || className.includes('feline') || className.includes('kitten')) {
          breedInfo = { breed: '猫咪（具体品种未识别）', desc: 'AI 检测到猫咪，但无法精确判定品种', age: '未知', body: '未知', coat: '未知', personality: '未知' }
          isCat = true
        } else {
          // 不是猫——给用户提示
          return {
            breed: '未检测到猫咪',
            breedDesc: `AI 判断这张图片更可能是「${top.className}」。请上传清晰的猫咪照片重试。`,
            estimatedAge: '-',
            bodyType: '-',
            coatColor: '-',
            personality: '-',
            confidence: Math.round(top.probability * 100),
            engine: 'TensorFlow.js · 浏览器端',
            topPredictions: predictions.slice(0, 3).map(p => ({
              name: p.className,
              score: Math.round(p.probability * 100)
            })),
            notCat: true
          }
        }
      }

      // 如果是猫，从品种库补充详细信息
      const result = {
        breed: breedInfo.breed,
        breedDesc: breedInfo.desc,
        estimatedAge: breedInfo.age,
        bodyType: breedInfo.body,
        coatColor: breedInfo.coat,
        personality: breedInfo.personality,
        confidence: Math.round(top.probability * 100),
        engine: 'TensorFlow.js · 浏览器端',
        topPredictions: predictions.slice(0, 3).map(p => ({
          name: this.translateClassName(p.className),
          score: Math.round(p.probability * 100)
        })),
        notCat: false
      }
      return result
    },

    translateClassName(className) {
      const translations = {
        'tabby': '虎斑猫', 'tiger cat': '虎斑猫', 'Persian cat': '波斯猫',
        'Siamese cat': '暹罗猫', 'Egyptian Mau': '埃及猫',
        'dog': '狗', 'puppy': '小狗', 'guinea pig': '豚鼠', 'rabbit': '兔子'
      }
      for (const [en, zh] of Object.entries(translations)) {
        if (className.toLowerCase().includes(en.toLowerCase())) return zh
      }
      return className
    },

    async backendRecognition() {
      // 降级：后端 YOLO 识别 / 本地品种库
      if (!this.uploadedFile) return
      const formData = new FormData()
      formData.append('file', this.uploadedFile)

      try {
        const res = await this.request.post('/ai/recognize', formData)
        if (res.code === '200' && res.data) {
          this.result = res.data
          if (!this.result.engine) this.result.engine = '后端识别'
          this.$message.success('后端 AI 识别完成')
        } else {
          throw new Error(res.msg)
        }
      } catch (e) {
        // 最后的兜底
        this.$message.warning('识别服务暂不可用，请稍后重试')
      }
    },

    createAnimalProfile() {
      if (!this.result || this.result.notCat) {
        this.$message.warning('未检测到猫咪，无法创建档案')
        return
      }
      this.$router.push({
        path: '/front/salvation',
        query: {
          breed: this.result.breed,
          age: this.result.estimatedAge,
          coatColor: this.result.coatColor,
          image: this.uploadedImage
        }
      })
    },

    publishRescue() {
      this.$router.push('/front/rescue')
    }
  }
}
</script>

<style scoped>
.ai-recognition-page { max-width: 1100px; }

.page-header { margin-bottom: 20px; }
.page-title { font-size: 22px; color: #1A3C34; font-weight: 700; margin: 0 0 8px; }
.page-title i { color: #E8734A; margin-right: 6px; }
.page-desc { color: #999; font-size: 14px; margin: 8px 0 0; }
.page-desc .el-tag { margin-right: 4px; }

.content-grid {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 20px;
}

/* 上传区域 */
.upload-card, .result-card {
  border-radius: 16px;
  overflow: hidden;
}
.upload-area {
  min-height: 300px;
  display: flex;
  align-items: center;
}
.upload-dragger { width: 100%; }
.upload-placeholder { text-align: center; padding: 40px; }
.upload-icon-wrap {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  width: 72px; height: 72px;
  background: linear-gradient(135deg, #E8734A20, #FFD16630);
  border-radius: 50%;
  margin-bottom: 16px;
}
.upload-icon-wrap i {
  font-size: 36px;
  color: #E8734A;
}
.upload-text {
  font-size: 16px;
  color: #3D3D3D;
  font-weight: 600;
}
.upload-hint {
  font-size: 13px;
  color: #bbb;
  margin-top: 8px;
}

.preview-area { text-align: center; }
.preview-box {
  border-radius: 12px;
  overflow: hidden;
  background: #F7F3EF;
  max-height: 320px;
  display: flex;
  align-items: center;
  justify-content: center;
}
.preview-image {
  max-width: 100%;
  max-height: 320px;
  object-fit: contain;
}
.preview-actions {
  margin-top: 16px;
  display: flex;
  justify-content: center;
  gap: 10px;
}

/* 结果区域 */
.result-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
}
.result-title {
  font-weight: 600;
  color: #1A3C34;
  font-size: 15px;
}

.result-breed-hero {
  text-align: center;
  padding: 16px 0;
}
.breed-name {
  font-size: 26px;
  font-weight: 800;
  color: #1A3C34;
}
.breed-icon { font-size: 30px; margin-right: 8px; }
.confidence-text {
  font-size: 13px;
  color: #06D6A0;
  margin-top: 6px;
  font-weight: 500;
}

.result-grid {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 14px;
  margin-top: 8px;
}
.result-item-full { grid-column: 1 / -1; }
.result-item label {
  display: block;
  font-size: 12px;
  color: #aaa;
  margin-bottom: 4px;
}
.result-item label i { color: #E8734A; margin-right: 4px; }
.result-value {
  font-size: 14px;
  color: #3D3D3D;
  line-height: 1.6;
}

.top3-list { padding: 4px 0; }
.top3-item { padding: 4px 0; display: flex; align-items: center; gap: 8px; font-size: 13px; }
.top3-rank { color: #E8734A; font-weight: 700; min-width: 24px; }
.top3-name { min-width: 100px; color: #555; }
.top3-score { color: #06D6A0; font-weight: 500; min-width: 40px; }

.result-actions {
  margin-top: 20px;
  display: flex;
  gap: 10px;
}

@media (max-width: 768px) {
  .content-grid { grid-template-columns: 1fr; }
  .result-grid { grid-template-columns: 1fr; }
}
</style>
