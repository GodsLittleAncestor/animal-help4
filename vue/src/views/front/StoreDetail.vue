<template>
  <div class="store-detail-page" v-loading="loading">
    <div class="back-link">
      <el-button type="text" icon="el-icon-arrow-left" @click="$router.go(-1)">返回商户列表</el-button>
    </div>

    <div class="detail-hero" v-if="store.id">
      <img :src="store.cover || require('../../assets/宠物天地.png')" class="hero-cover" alt="">
      <div class="hero-overlay">
        <div class="hero-content">
          <img :src="store.logo || require('../../assets/宠物天地.png')" class="hero-logo">
          <div>
            <h1>
              {{ store.name }}
              <span class="badge-tag" :class="store.badgeLevel">
                {{ store.badgeLevel === 'gold' ? '金牌公益伙伴' : store.badgeLevel === 'silver' ? '银牌公益伙伴' : '公益伙伴' }}
              </span>
            </h1>
            <p class="hero-meta">
              <el-tag type="warning" size="small">{{ store.type }}</el-tag>
              <span style="margin-left: 12px;"><i class="el-icon-view"></i> {{ store.viewCount }} 次浏览</span>
              <span style="margin-left: 12px;"><i class="el-icon-time"></i> {{ store.businessHours || '9:00-18:00' }}</span>
            </p>
          </div>
        </div>
      </div>
    </div>

    <div class="detail-body" v-if="store.id">
      <div class="detail-main">
        <el-card shadow="never" class="info-card">
          <div slot="header"><i class="el-icon-info"></i> 商户简介</div>
          <p>{{ store.description }}</p>
          <div class="info-grid">
            <div><label>地址</label> <span>{{ store.address }}</span></div>
            <div><label>电话</label> <span>{{ store.phone }}</span></div>
            <div><label>服务</label> <span>{{ store.services }}</span></div>
          </div>
        </el-card>
      </div>
      <div class="detail-side">
        <el-card shadow="never">
          <div slot="header"><i class="el-icon-phone-outline"></i> 联系方式</div>
          <div class="contact-item"><i class="el-icon-phone"></i> {{ store.phone }}</div>
          <div class="contact-item"><i class="el-icon-location-outline"></i> {{ store.address }}</div>
          <el-button type="primary" style="width: 100%; margin-top: 12px;" @click="$message.success('已复制联系方式')">联系商户</el-button>
        </el-card>
        <el-card shadow="never" style="margin-top: 16px;">
          <div slot="header"><i class="el-icon-medal"></i> 公益贡献</div>
          <div style="text-align: center; padding: 12px 0;">
            <div style="font-size: 32px; color: #E8734A; font-weight: bold;">{{ store.viewCount || 0 }}</div>
            <div style="font-size: 12px; color: #999;">累计服务次数</div>
          </div>
        </el-card>
      </div>
    </div>

    <!-- 本店猫咪 -->
    <el-card shadow="never" style="margin-top: 24px;" v-if="store.id">
      <div slot="header" style="font-weight: 600; color: #1A3C34;">
        <i class="el-icon-folder-opened"></i> 本店猫咪（{{ storeCats.length }}只）
      </div>
      <div class="store-cat-grid" v-loading="catLoading">
        <div class="store-cat-item" v-for="cat in storeCats" :key="cat.id">
          <div class="scat-cover">
            <img :src="cat.img || 'data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 100 80%22%3E%3Ctext x=%2250%22 y=%2250%22 text-anchor=%22middle%22 font-size=%2235%22%3E🐱%3C/text%3E%3C/svg%3E'" alt="">
            <span class="scat-tag" :class="cat.listingType">{{ cat.listingType === 'sale' ? '¥' + cat.price : '领养' }}</span>
          </div>
          <div class="scat-info">
            <strong>{{ cat.nickname }}</strong>
            <span>{{ cat.type }} · {{ cat.sex }} · {{ cat.age }}</span>
          </div>
        </div>
        <el-empty v-if="!catLoading && storeCats.length === 0" description="该商户暂未发布猫咪" :image-size="60"></el-empty>
      </div>
    </el-card>
  </div>
</template>

<script>
export default {
  name: "StoreDetail",
  data() {
    return {
      store: {},
      loading: false,
      storeCats: [],
      catLoading: false
    }
  },
  created() {
    const id = this.$route.query.id
    if (id) {
      this.loadDetail(id)
      this.loadStoreCats(id)
    }
  },
  methods: {
    loadDetail(id) {
      this.loading = true
      this.request.get('/store/front/' + id).then(res => {
        this.store = res.data || {}
      }).catch(() => {
        this.store = {
          id: 1, name: '乐乐宠物医院', type: '宠物医院', phone: '138-0000-1234',
          address: '幸福路88号', badgeLevel: 'gold', viewCount: 329,
          description: '专注宠物医疗15年，热心流浪动物救助公益事业。',
          businessHours: '9:00-20:00', services: '流浪猫绝育、常规诊疗、住院护理、临时安置'
        }
      }).finally(() => { this.loading = false })
    },
    loadStoreCats(id) {
      this.catLoading = true
      this.request.get('/animal/store/' + id, {
        params: { pageNum: 1, pageSize: 20 }
      }).then(res => {
        this.storeCats = res.data?.records || []
      }).catch(() => {
        this.storeCats = [
          { id: 1, nickname: '小橘', type: '橘猫', sex: '公', age: '3个月', img: '', listingType: 'adopt', price: null },
          { id: 2, nickname: '蓝宝', type: '英短蓝猫', sex: '母', age: '6个月', img: '', listingType: 'sale', price: 800 }
        ]
      }).finally(() => { this.catLoading = false })
    }
  }
}
</script>

<style scoped>
.store-detail-page { max-width: 1100px; }
.back-link { margin-bottom: 16px; }

.detail-hero { position: relative; border-radius: 16px; overflow: hidden; margin-bottom: 24px; }
.hero-cover { width: 100%; height: 220px; object-fit: cover; }
.hero-overlay {
  position: absolute; inset: 0;
  background: linear-gradient(to top, rgba(26,60,52,0.85) 0%, rgba(26,60,52,0.2) 60%);
  display: flex; align-items: flex-end; padding: 24px 32px;
}
.hero-content { display: flex; align-items: flex-end; gap: 18px; color: #fff; }
.hero-logo { width: 72px; height: 72px; border-radius: 16px; border: 3px solid #fff; object-fit: cover; }
.hero-content h1 { font-size: 24px; margin: 0 0 8px; }
.hero-meta { font-size: 13px; opacity: 0.9; margin: 0; }
.badge-tag {
  display: inline-block; padding: 2px 10px; border-radius: 20px; font-size: 13px; margin-left: 10px; vertical-align: middle;
}
.badge-tag.gold { background: linear-gradient(135deg, #FFD166, #E8734A); }
.badge-tag.silver { background: linear-gradient(135deg, #A0AAB5, #6B7B8D); }
.badge-tag.bronze { background: linear-gradient(135deg, #CD7F32, #A0522D); }

.detail-body { display: grid; grid-template-columns: 1fr 320px; gap: 24px; }
.info-card p { line-height: 1.8; color: #555; }
.info-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 12px; margin-top: 16px; }
.info-grid label { display: block; font-size: 12px; color: #aaa; }
.info-grid span { color: #3D3D3D; font-weight: 500; }

.contact-item { padding: 8px 0; color: #555; font-size: 14px; }
.contact-item i { color: #E8734A; margin-right: 8px; }

/* 本店猫咪 */
.store-cat-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(160px, 1fr));
  gap: 14px;
}
.store-cat-item {
  background: #F7F3EF;
  border-radius: 12px;
  overflow: hidden;
  cursor: pointer;
  transition: transform 0.2s;
}
.store-cat-item:hover { transform: translateY(-2px); }
.scat-cover {
  position: relative;
  height: 130px;
  background: #E8E3DE;
  overflow: hidden;
}
.scat-cover img { width: 100%; height: 100%; object-fit: cover; }
.scat-tag {
  position: absolute;
  bottom: 6px; left: 6px;
  padding: 2px 8px;
  border-radius: 10px;
  font-size: 12px; font-weight: 600;
  color: #fff;
}
.scat-tag.adopt { background: #06D6A0; }
.scat-tag.sale { background: #E8734A; }
.scat-info { padding: 10px; }
.scat-info strong { display: block; font-size: 14px; color: #1A3C34; }
.scat-info span { font-size: 11px; color: #aaa; }

@media (max-width: 768px) {
  .detail-body { grid-template-columns: 1fr; }
}
</style>
