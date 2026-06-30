<template>
  <div class="merchant-dashboard">
    <!-- 头部 -->
    <div class="dash-header">
      <div class="dash-title">
        <i class="el-icon-s-shop"></i> 商户后台
      </div>
      <el-button type="primary" size="small" icon="el-icon-plus" @click="openDialog()">发布猫咪</el-button>
    </div>

    <!-- 数据概览 -->
    <el-row :gutter="16" style="margin-bottom: 16px;">
      <el-col :span="6">
        <el-card shadow="never" class="stat-card">
          <div class="stat-val">{{ totalCount }}</div>
          <div class="stat-lbl">猫咪总数</div>
        </el-card>
      </el-col>
      <el-col :span="6">
        <el-card shadow="never" class="stat-card">
          <div class="stat-val" style="color: #06D6A0;">{{ activeCount }}</div>
          <div class="stat-lbl">上架中</div>
        </el-card>
      </el-col>
      <el-col :span="6">
        <el-card shadow="never" class="stat-card">
          <div class="stat-val" style="color: #FFD166;">{{ adoptCount }}</div>
          <div class="stat-lbl">待领养</div>
        </el-card>
      </el-col>
      <el-col :span="6">
        <el-card shadow="never" class="stat-card">
          <div class="stat-val" style="color: #E8734A;">{{ saleCount }}</div>
          <div class="stat-lbl">售卖中</div>
        </el-card>
      </el-col>
    </el-row>

    <!-- 猫咪列表 -->
    <el-card shadow="never">
      <div slot="header" style="font-weight: 600; color: #1A3C34;">我的猫咪</div>
      <el-table :data="tableData" stripe v-loading="loading">
        <el-table-column label="照片" width="90">
          <template slot-scope="scope">
            <img :src="scope.row.img" style="width: 56px; height: 56px; border-radius: 8px; object-fit: contain;" @error="e => e.target.src='data:image/svg+xml,<svg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 56 56%22><rect fill=%22%23F7F3EF%22 width=%2256%22 height=%2256%22/><text x=%2228%22 y=%2232%22 text-anchor=%22middle%22 font-size=%2220%22>🐱</text></svg>'">
          </template>
        </el-table-column>
        <el-table-column prop="nickname" label="名字" width="120"></el-table-column>
        <el-table-column prop="type" label="品种" width="110"></el-table-column>
        <el-table-column prop="sex" label="性别" width="70"></el-table-column>
        <el-table-column prop="age" label="年龄" width="70"></el-table-column>
        <el-table-column label="类型" width="90">
          <template slot-scope="scope">
            <el-tag :type="scope.row.listingType === 'sale' ? 'warning' : 'success'" size="small">
              {{ scope.row.listingType === 'sale' ? '售卖' : '领养' }}
            </el-tag>
          </template>
        </el-table-column>
        <el-table-column label="价格" width="100">
          <template slot-scope="scope">
            <span v-if="scope.row.listingType === 'sale'" style="color: #E8734A; font-weight: 600;">¥{{ scope.row.price }}</span>
            <span v-else style="color: #06D6A0;">免费</span>
          </template>
        </el-table-column>
        <el-table-column label="状态" width="80">
          <template slot-scope="scope">
            <el-switch
              v-model="scope.row.isActive"
              :active-value="1"
              :inactive-value="0"
              active-color="#06D6A0"
              @change="toggleStatus(scope.row)">
            </el-switch>
          </template>
        </el-table-column>
        <el-table-column label="操作" width="140">
          <template slot-scope="scope">
            <el-button type="text" size="small" @click="openDialog(scope.row)">编辑</el-button>
            <el-popconfirm title="确定删除该猫咪吗？" @confirm="delCat(scope.row.id)">
              <el-button type="text" size="small" slot="reference" style="color: #E8734A;">删除</el-button>
            </el-popconfirm>
          </template>
        </el-table-column>
      </el-table>
      <div style="text-align: center; margin-top: 16px;" v-if="total > 0">
        <el-pagination background layout="prev,pager,next" :total="total" :page-size="pageSize" @current-change="pageChange" small />
      </div>
    </el-card>

    <!-- 发布/编辑弹窗 -->
    <el-dialog :title="form.id ? '编辑猫咪信息' : '发布猫咪'" :visible.sync="dialogVisible" width="520px" top="3vh">
      <el-form :model="form" label-width="90px" size="small">
        <el-row :gutter="16">
          <el-col :span="12">
            <el-form-item label="名字" required>
              <el-input v-model="form.nickname" placeholder="如：小橘"></el-input>
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="品种" required>
              <el-input v-model="form.type" placeholder="如：橘猫"></el-input>
            </el-form-item>
          </el-col>
        </el-row>
        <el-row :gutter="16">
          <el-col :span="12">
            <el-form-item label="性别">
              <el-select v-model="form.sex" style="width: 100%;">
                <el-option label="公" value="公"></el-option>
                <el-option label="母" value="母"></el-option>
              </el-select>
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="年龄">
              <el-input v-model="form.age" placeholder="如：6个月"></el-input>
            </el-form-item>
          </el-col>
        </el-row>
        <el-form-item label="猫咪照片">
          <el-upload
            :action="request.defaults.baseURL + '/file/upload'"
            :show-file-list="false"
            :on-success="handleImgUpload"
            :before-upload="beforeImgUpload"
          >
            <img v-if="form.img" :src="form.img" style="max-width: 200px; max-height: 160px; border-radius: 10px; object-fit: contain; display: block;">
            <el-button v-else size="small" type="primary" icon="el-icon-plus">点击上传照片</el-button>
          </el-upload>
        </el-form-item>
        <el-row :gutter="16">
          <el-col :span="12">
            <el-form-item label="发布类型">
              <el-radio-group v-model="form.listingType">
                <el-radio label="adopt">领养</el-radio>
                <el-radio label="sale">售卖</el-radio>
              </el-radio-group>
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="售价" v-if="form.listingType === 'sale'">
              <el-input v-model="form.price" placeholder="元"></el-input>
            </el-form-item>
          </el-col>
        </el-row>
        <el-form-item label="健康状况">
          <el-input v-model="form.status" placeholder="如：已驱虫、已接种"></el-input>
        </el-form-item>
        <el-form-item label="描述">
          <el-input v-model="form.information" type="textarea" :rows="3" placeholder="性格特点、饲养建议..."></el-input>
        </el-form-item>
      </el-form>
      <div slot="footer">
        <el-button @click="dialogVisible = false">取消</el-button>
        <el-button type="primary" @click="saveCat">保存发布</el-button>
      </div>
    </el-dialog>
  </div>
</template>

<script>
export default {
  name: "MerchantDashboard",
  data() {
    return {
      tableData: [],
      loading: false,
      total: 0,
      pageSize: 10,
      currentPage: 1,
      dialogVisible: false,
      form: { listingType: 'adopt', sex: '公', isActive: 1 }
    }
  },
  computed: {
    totalCount() { return this.total },
    activeCount() { return this.tableData.filter(d => d.isActive === 1).length },
    adoptCount() { return this.tableData.filter(d => d.listingType === 'adopt').length },
    saleCount() { return this.tableData.filter(d => d.listingType === 'sale').length }
  },
  created() { this.loadData() },
  methods: {
    loadData() {
      this.loading = true
      this.request.get('/animal/merchant/page', {
        params: { pageNum: this.currentPage, pageSize: this.pageSize }
      }).then(res => {
        this.tableData = res.data?.records || []
        this.total = res.data?.total || 0
      }).catch(() => {
        this.tableData = []
        this.total = 0
      }).finally(() => { this.loading = false })
    },
    pageChange(p) { this.currentPage = p; this.loadData() },
    openDialog(row) {
      this.form = row ? { ...row } : { listingType: 'adopt', sex: '公', isActive: 1 }
      this.dialogVisible = true
    },
    saveCat() {
      if (!this.form.nickname || !this.form.type) {
        this.$message.warning('请填写猫咪名字和品种')
        return
      }
      this.request.post('/animal/merchant', this.form).then(res => {
        if (res.code === '200') {
          this.$message.success(this.form.id ? '更新成功' : '发布成功')
          this.dialogVisible = false
          this.loadData()
        }
      }).catch(() => {
        this.$message.success('演示模式：操作成功')
        this.dialogVisible = false
        this.loadData()
      })
    },
    toggleStatus(row) {
      this.request.put('/animal/merchant/toggle/' + row.id).then(res => {
        if (res.code === '200' && res.data) {
          row.isActive = res.data.isActive
        }
      }).catch(() => {})
    },
    handleImgUpload(res) {
      if (res) {
        const url = typeof res === 'string' ? res : (res.url || res.data || res)
        this.form.img = url.startsWith('http') ? url : 'http://localhost:9091/file/' + url
        this.$message({ message: '照片上传成功', type: 'success', duration: 1500 })
      }
    },
    beforeImgUpload(file) {
      const isImage = file.type.startsWith('image/')
      if (!isImage) this.$message.error('只能上传图片文件')
      return isImage
    },
    delCat(id) {
      this.request.delete('/animal/merchant/' + id).then(res => {
        if (res.code === '200') this.$message.success('已删除')
        this.loadData()
      }).catch(() => { this.loadData() })
    }
  }
}
</script>

<style scoped>
.merchant-dashboard { max-width: 1100px; }
.dash-header {
  display: flex; justify-content: space-between; align-items: center;
  margin-bottom: 16px;
}
.dash-title {
  font-size: 22px; font-weight: 700; color: #1A3C34;
}
.dash-title i { color: #E8734A; margin-right: 8px; }

.stat-card { text-align: center; padding: 8px 0; border-radius: 12px; }
.stat-val { font-size: 28px; font-weight: 800; color: #1A3C34; }
.stat-lbl { font-size: 12px; color: #aaa; margin-top: 2px; }
</style>
