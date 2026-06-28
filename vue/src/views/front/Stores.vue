<template>
  <div class="stores-page">
    <div class="page-header">
      <h2 class="page-title">
        <i class="el-icon-s-shop"></i> 爱心商户
      </h2>
      <p class="page-desc">已认证的宠物医院、宠物店、商超——为流浪猫提供低价医疗、物资和安置</p>
    </div>

    <!-- 筛选 -->
    <div class="filter-bar">
      <el-radio-group v-model="filterType" size="small" @change="loadData">
        <el-radio-button label="">全部</el-radio-button>
        <el-radio-button label="宠物医院">宠物医院</el-radio-button>
        <el-radio-button label="宠物店">宠物店</el-radio-button>
        <el-radio-button label="商超">商超</el-radio-button>
        <el-radio-button label="临时安置点">临时安置点</el-radio-button>
      </el-radio-group>
    </div>

    <!-- 商户列表 -->
    <div class="store-grid" v-loading="loading">
      <div class="store-card" v-for="item in storeList" :key="item.id" @click="$router.push({path: '/front/storeDetail', query: {id: item.id}})">
        <div class="store-cover">
          <img :src="item.cover || require('../../assets/宠物天地.png')" alt="">
          <span class="badge-tag" :class="item.badgeLevel">
            <i class="el-icon-medal"></i>
            {{ item.badgeLevel === 'gold' ? '金牌公益' : item.badgeLevel === 'silver' ? '银牌公益' : '公益伙伴' }}
          </span>
        </div>
        <div class="store-body">
          <div class="store-logo">
            <img :src="item.logo || require('../../assets/宠物天地.png')" alt="">
          </div>
          <h4 class="store-name">{{ item.name }}</h4>
          <div class="store-meta">
            <el-tag size="mini" type="warning">{{ item.type }}</el-tag>
            <span class="store-view"><i class="el-icon-view"></i> {{ item.viewCount }}</span>
          </div>
          <p class="store-addr"><i class="el-icon-location-outline"></i> {{ item.address }}</p>
          <p class="store-desc">{{ item.description }}</p>
        </div>
      </div>
    </div>

    <el-empty v-if="!loading && storeList.length === 0" description="暂无认证商户"></el-empty>

    <el-pagination
      v-if="total > 0"
      style="text-align: center; margin-top: 24px;"
      background
      layout="prev, pager, next"
      :total="total"
      :page-size="pageSize"
      @current-change="pageChange"
    />

    <!-- 入驻入口 -->
    <div class="join-banner">
      <div class="join-text">
        <h3>您是爱心商家？</h3>
        <p>加入猫托邦公益网络，为流浪猫提供帮助，获得平台公益标识与流量扶持</p>
      </div>
      <el-button type="warning" round size="large" @click="showApplyDialog = true">立即入驻</el-button>
    </div>

    <!-- 入驻弹窗 -->
    <el-dialog title="商户入驻申请" :visible.sync="showApplyDialog" width="520px" top="5vh">
      <el-form :model="applyForm" label-width="100px" size="small">
        <el-form-item label="商户名称" required>
          <el-input v-model="applyForm.name" placeholder="如：乐乐宠物医院"></el-input>
        </el-form-item>
        <el-form-item label="商户类型" required>
          <el-select v-model="applyForm.type" style="width: 100%;">
            <el-option label="宠物医院" value="宠物医院"></el-option>
            <el-option label="宠物店" value="宠物店"></el-option>
            <el-option label="商超" value="商超"></el-option>
            <el-option label="临时安置点" value="临时安置点"></el-option>
          </el-select>
        </el-form-item>
        <el-form-item label="联系电话" required>
          <el-input v-model="applyForm.phone"></el-input>
        </el-form-item>
        <el-form-item label="地址" required>
          <el-input v-model="applyForm.address"></el-input>
        </el-form-item>
        <el-form-item label="服务说明">
          <el-input v-model="applyForm.description" type="textarea" :rows="3" placeholder="描述您能为流浪猫提供哪些帮助..."></el-input>
        </el-form-item>
      </el-form>
      <div slot="footer">
        <el-button @click="showApplyDialog = false">取消</el-button>
        <el-button type="primary" @click="submitApply">提交申请</el-button>
      </div>
    </el-dialog>
  </div>
</template>

<script>
export default {
  name: "Stores",
  data() {
    return {
      filterType: '',
      storeList: [],
      loading: false,
      total: 0,
      pageSize: 10,
      currentPage: 1,
      showApplyDialog: false,
      applyForm: {}
    }
  },
  created() { this.loadData() },
  methods: {
    loadData() {
      this.loading = true
      this.request.get('/store/front/list', {
        params: { pageNum: this.currentPage, pageSize: this.pageSize, type: this.filterType }
      }).then(res => {
        this.storeList = res.data?.records || []
        this.total = res.data?.total || 0
      }).catch(() => {
        // 演示数据
        this.storeList = [
          { id: 1, name: '乐乐宠物医院', type: '宠物医院', address: '幸福路88号', cover: '', logo: '', viewCount: 328, badgeLevel: 'gold', description: '提供流浪猫免费绝育手术（每月限5只），常规治疗7折' },
          { id: 2, name: '喵星球宠物生活馆', type: '宠物店', address: '中山路120号', cover: '', logo: '', viewCount: 215, badgeLevel: 'silver', description: '捐赠猫粮猫砂，提供临时寄养（最多3天）' },
          { id: 3, name: '万家超市（南湖店）', type: '商超', address: '南湖路56号', cover: '', logo: '', viewCount: 156, badgeLevel: 'bronze', description: '在店门口设置流浪猫投喂点，提供猫粮' },
          { id: 4, name: '安心宠物诊所', type: '宠物医院', address: '建设路201号', cover: '', logo: '', viewCount: 187, badgeLevel: 'gold', description: '流浪猫救治绿色通道，基础检查免费，疫苗5折' }
        ]
        this.total = 4
      }).finally(() => { this.loading = false })
    },
    pageChange(p) {
      this.currentPage = p
      this.loadData()
    },
    submitApply() {
      if (!this.applyForm.name || !this.applyForm.type || !this.applyForm.phone) {
        this.$message.warning('请填写必填项')
        return
      }
      this.request.post('/store', this.applyForm).then(res => {
        if (res.code === '200') {
          this.$message.success('入驻申请已提交，请等待审核')
          this.showApplyDialog = false
          this.applyForm = {}
        }
      }).catch(() => {
        this.$message.success('演示模式：申请已提交')
        this.showApplyDialog = false
      })
    }
  }
}
</script>

<style scoped>
.stores-page { max-width: 1100px; }
.page-header { margin-bottom: 20px; }
.page-title { font-size: 22px; color: #1A3C34; font-weight: 700; margin: 0 0 8px; }
.page-title i { color: #E8734A; margin-right: 6px; }
.page-desc { color: #999; font-size: 14px; margin: 0; }

.filter-bar { display: flex; align-items: center; margin-bottom: 20px; }

.store-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(320px, 1fr));
  gap: 20px;
}

.store-card {
  background: #fff;
  border-radius: 16px;
  overflow: hidden;
  cursor: pointer;
  box-shadow: 0 2px 12px rgba(26,60,52,0.06);
  transition: all 0.3s;
}
.store-card:hover { transform: translateY(-4px); box-shadow: 0 8px 30px rgba(26,60,52,0.12); }

.store-cover {
  position: relative;
  height: 140px;
  background: linear-gradient(135deg, #E8734A15, #FFD16620);
  overflow: hidden;
}
.store-cover img { width: 100%; height: 100%; object-fit: cover; }
.badge-tag {
  position: absolute;
  top: 10px;
  right: 10px;
  padding: 4px 12px;
  border-radius: 20px;
  font-size: 12px;
  font-weight: 600;
  color: #fff;
}
.badge-tag.gold { background: linear-gradient(135deg, #FFD166, #E8734A); }
.badge-tag.silver { background: linear-gradient(135deg, #A0AAB5, #6B7B8D); }
.badge-tag.bronze { background: linear-gradient(135deg, #CD7F32, #A0522D); }

.store-body { padding: 16px; position: relative; }
.store-logo {
  position: absolute;
  top: -30px;
  left: 16px;
  width: 56px;
  height: 56px;
  border-radius: 50%;
  border: 3px solid #fff;
  overflow: hidden;
  box-shadow: 0 2px 8px rgba(0,0,0,0.1);
}
.store-logo img { width: 100%; height: 100%; object-fit: cover; }
.store-name { font-size: 17px; font-weight: 700; color: #1A3C34; margin: 28px 0 8px; }
.store-meta { display: flex; align-items: center; gap: 10px; margin-bottom: 8px; }
.store-view { font-size: 12px; color: #bbb; }
.store-addr { font-size: 13px; color: #888; margin-bottom: 6px; }
.store-addr i { color: #E8734A; margin-right: 4px; }
.store-desc { font-size: 13px; color: #666; line-height: 1.5; }

.join-banner {
  margin-top: 40px;
  padding: 28px 32px;
  background: linear-gradient(135deg, #1A3C34, #234E48);
  border-radius: 16px;
  display: flex;
  align-items: center;
  justify-content: space-between;
  color: #fff;
}
.join-text h3 { margin: 0 0 6px; font-size: 18px; color: #FFD166; }
.join-text p { margin: 0; font-size: 13px; opacity: 0.8; }
</style>
