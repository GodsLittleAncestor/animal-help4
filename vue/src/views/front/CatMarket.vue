<template>
  <div class="cat-market-page">
    <div class="page-header">
      <h2 class="page-title"><i class="el-icon-s-grid"></i> 猫咪集市</h2>
      <p class="page-desc">爱心商户发布的猫咪——领养或购买，给它们一个温暖的家</p>
    </div>

    <!-- 筛选 -->
    <div class="filter-bar">
      <el-radio-group v-model="filterType" size="small" @change="loadData">
        <el-radio-button label="">全部</el-radio-button>
        <el-radio-button label="adopt">待领养</el-radio-button>
        <el-radio-button label="sale">待售卖</el-radio-button>
      </el-radio-group>
    </div>

    <!-- 猫咪卡片 -->
    <div class="cat-grid" v-loading="loading">
      <div class="cat-card" v-for="item in catList" :key="item.id">
        <div class="cat-cover">
          <img :src="item.img || 'data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 200 150%22%3E%3Crect fill=%22%23F7F3EF%22 width=%22200%22 height=%22150%22/%3E%3Ctext x=%22100%22 y=%2285%22 text-anchor=%22middle%22 font-size=%2240%22%3E🐱%3C/text%3E%3C/svg%3E'" alt="">
          <span class="cat-type-tag" :class="item.listingType">
            {{ item.listingType === 'sale' ? '¥' + item.price : '领养' }}
          </span>
          <span class="store-badge" v-if="item.storeId">
            <i class="el-icon-medal"></i> 商户认证
          </span>
        </div>
        <div class="cat-body">
          <h4>{{ item.nickname }}</h4>
          <div class="cat-meta">
            <span>{{ item.type }}</span> · <span>{{ item.sex }}</span> · <span>{{ item.age }}</span>
          </div>
          <p class="cat-desc">{{ item.information || item.status || '等待有缘人' }}</p>
        </div>
      </div>
    </div>

    <el-empty v-if="!loading && catList.length === 0" description="暂无猫咪信息，请稍后再来"></el-empty>

    <el-pagination v-if="total > 0" style="text-align: center; margin-top: 20px;" background layout="prev,pager,next" :total="total" :page-size="pageSize" @current-change="pageChange" />
  </div>
</template>

<script>
export default {
  name: "CatMarket",
  data() {
    return {
      filterType: '',
      catList: [],
      loading: false,
      total: 0,
      pageSize: 12,
      currentPage: 1
    }
  },
  created() { this.loadData() },
  methods: {
    loadData() {
      this.loading = true
      // 用 animal/page 接口 + 筛选有 storeId 的
      this.request.get('/animal/page', {
        params: {
          pageNum: this.currentPage,
          pageSize: this.pageSize,
          name: '',
          adopt: this.filterType || ''
        }
      }).then(res => {
        const records = res.data?.records || []
        // 只展示商户发布的
        this.catList = records.filter(r => r.storeId)
        this.total = res.data?.total || 0
      }).catch(() => {
        this.catList = [
          { id: 1, nickname: '小橘', type: '橘猫', sex: '公', age: '3个月', img: '', listingType: 'adopt', storeId: 1, information: '活泼可爱，已驱虫', price: null },
          { id: 2, nickname: '蓝宝', type: '英短蓝猫', sex: '母', age: '6个月', img: '', listingType: 'sale', storeId: 1, information: '纯种英短，疫苗齐全', price: 800 },
          { id: 3, nickname: '花花', type: '三花猫', sex: '母', age: '1岁', img: '', listingType: 'adopt', storeId: 2, information: '温顺粘人', price: null }
        ]
        this.total = 3
      }).finally(() => { this.loading = false })
    },
    pageChange(p) { this.currentPage = p; this.loadData() }
  }
}
</script>

<style scoped>
.cat-market-page { max-width: 1100px; }
.page-header { margin-bottom: 20px; }
.page-title { font-size: 22px; color: #1A3C34; font-weight: 700; margin: 0 0 8px; }
.page-title i { color: #E8734A; margin-right: 6px; }
.page-desc { color: #999; font-size: 14px; margin: 0; }
.filter-bar { margin-bottom: 16px; }

.cat-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(240px, 1fr));
  gap: 16px;
}
.cat-card {
  background: #fff;
  border-radius: 14px;
  overflow: hidden;
  box-shadow: 0 2px 10px rgba(26,60,52,0.05);
  transition: transform 0.2s, box-shadow 0.2s;
  cursor: pointer;
}
.cat-card:hover { transform: translateY(-3px); box-shadow: 0 6px 20px rgba(26,60,52,0.12); }

.cat-cover {
  position: relative;
  height: 170px;
  background: linear-gradient(135deg, #F7F3EF, #E8E3DE);
  overflow: hidden;
}
.cat-cover img { width: 100%; height: 100%; object-fit: cover; }

.cat-type-tag {
  position: absolute;
  top: 10px; left: 10px;
  padding: 3px 10px;
  border-radius: 14px;
  font-size: 12px; font-weight: 600;
  color: #fff;
}
.cat-type-tag.adopt { background: #06D6A0; }
.cat-type-tag.sale { background: #E8734A; }

.store-badge {
  position: absolute;
  top: 10px; right: 10px;
  padding: 2px 8px;
  border-radius: 10px;
  font-size: 11px;
  background: linear-gradient(135deg, #FFD166, #E8734A);
  color: #fff;
}

.cat-body { padding: 14px; }
.cat-body h4 { font-size: 16px; color: #1A3C34; margin: 0 0 4px; }
.cat-meta { font-size: 12px; color: #aaa; margin-bottom: 6px; }
.cat-desc { font-size: 12px; color: #888; margin: 0; line-height: 1.4; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; }
</style>
