<template>
  <div class="home-page">
    <!-- Banner -->
    <div class="hero-section" ref="heroRef">
      <div class="hero-video-wrap">
        <video class="hero-video" src="../../assets/catvideo.mp4" muted autoplay loop playsinline></video>
        <div class="hero-overlay">
          <h1 class="hero-title" ref="heroTitle">猫托邦</h1>
          <p class="hero-sub" ref="heroSub">每只流浪猫都值得被温柔以待</p>
          <p class="hero-desc" ref="heroDesc">连接社区居民 · 爱心商户 · 救助机构，共建流浪猫综合治理平台</p>
          <div class="hero-btns" ref="heroBtns">
            <el-button type="primary" size="large" round @click="$router.push('/front/adopt')">🐱 立即领养</el-button>
            <el-button type="warning" size="large" round @click="$router.push('/front/salvation')">🤝 我要救助</el-button>
          </div>
        </div>
      </div>
    </div>

    <!-- 公告 -->
    <div class="section" ref="noticeRef">
      <div class="section-head"><i class="el-icon-bell"></i><span>社区公告</span></div>
      <el-collapse v-model="active">
        <el-collapse-item :name="String(index)" v-for="(item, index) in notices" :key="index">
          <template slot="title"><div class="notice-row"><span>{{ item.name }}</span><span class="notice-time">{{ item.time }}</span></div></template>
          <div class="notice-body">{{ item.content }}</div>
        </el-collapse-item>
      </el-collapse>
    </div>

    <!-- 猫咪列表 -->
    <div class="section" ref="petsRef">
      <div class="section-head"><i class="el-icon-folder-opened"></i><span>等待领养</span></div>
      <div class="pet-grid">
        <div class="pet-card" v-for="item in tableData" :key="item.id" @click="$router.push('/front/homeDetail?id=' + item.id)" ref="petCards">
          <div class="pet-cover">
            <img :src="fixImageUrl(item.img)" alt="" @error="e => e.target.style.display='none'">
            <span class="pet-tag" :class="item.adopt === '可领养' ? 'ok' : 'no'">{{ item.adopt }}</span>
          </div>
          <div class="pet-body">
            <h3>{{ item.nickname }}</h3>
            <div class="pet-meta">
              <el-tag size="mini">{{ item.sex }}</el-tag>
              <el-tag size="mini" type="warning">{{ item.age }}</el-tag>
              <el-tag size="mini" type="info">{{ item.type }}</el-tag>
            </div>
            <p class="pet-addr"><i class="el-icon-location-outline"></i> {{ item.address }}</p>
            <p class="pet-desc">{{ item.information || '等待有缘人...' }}</p>
          </div>
        </div>
      </div>
      <div style="text-align:center;margin-top:24px;">
        <el-pagination @size-change="s=>{pageSize=s;load()}" @current-change="p=>{pageNum=p;load()}" :current-page="pageNum" :page-sizes="[5,10,20]" :page-size="pageSize" background layout="total,sizes,prev,pager,next" :total="total" />
      </div>
    </div>
  </div>
</template>

<script>
import gsap from 'gsap'
import { ScrollTrigger } from 'gsap/ScrollTrigger'
import { fixImageUrl } from '@/utils/request'
gsap.registerPlugin(ScrollTrigger)

export default {
  name: "FrontHome",
  data() {
    return { tableData:[], total:0, pageNum:1, pageSize:10, name:"", notices:[], active:'0' }
  },
  created() { this.load() },
  mounted() { this.$nextTick(() => this.animateIn()) },
  methods: {
    load() {
      this.request.get("/animal/page",{params:{pageNum:this.pageNum,pageSize:this.pageSize,name:this.name}}).then(r=>{this.tableData=r.data.records;this.total=r.data.total})
      this.request.get("/notice/front").then(r=>{this.notices=r.data})
    },
    fixImageUrl,
    animateIn() {
      const tl = gsap.timeline()
      if(this.$refs.heroTitle) tl.from(this.$refs.heroTitle,{y:40,opacity:0,duration:.8,ease:'power3.out'})
      if(this.$refs.heroSub) tl.from(this.$refs.heroSub,{y:20,opacity:0,duration:.6,ease:'power2.out'},'-.4')
      if(this.$refs.heroDesc) tl.from(this.$refs.heroDesc,{y:20,opacity:0,duration:.6,ease:'power2.out'},'-.3')
      if(this.$refs.heroBtns) tl.from(this.$refs.heroBtns,{y:16,opacity:0,duration:.5,ease:'back.out(1.4)'},'-.2')
      ;[this.$refs.noticeRef,this.$refs.petsRef].forEach(ref=>{if(!ref)return;gsap.from(ref,{scrollTrigger:{trigger:ref,start:'top 85%'},y:40,opacity:0,duration:.7,ease:'power2.out'})})
      const cards = this.$refs.petCards
      if(cards?.length) ScrollTrigger.batch(cards,{onEnter:b=>gsap.from(b,{y:30,opacity:0,stagger:.08,duration:.5,ease:'power2.out'}),start:'top 90%'})
    }
  }
}
</script>

<style scoped>
.home-page { max-width: 1200px; }

/* Banner */
.hero-section { border-radius: var(--radius-lg); overflow: hidden; box-shadow: var(--shadow-lg); margin-bottom: var(--gap-section); transition: transform .3s; }
.hero-section:hover { transform: scale(1.01); }
.hero-video-wrap { position: relative; width: 100%; padding-bottom: 48%; overflow: hidden; }
.hero-video { position: absolute; top: 0; left: 0; width: 100%; height: 100%; object-fit: cover; }
.hero-overlay {
  position: absolute; inset: 0;
  background: linear-gradient(to right, rgba(58,52,44,.72) 0%, rgba(58,52,44,.35) 45%, rgba(58,52,44,.08) 100%);
  display: flex; flex-direction: column; justify-content: center;
  padding: 48px 52px; color: #fff;
}
.hero-title { font-size: 42px; font-weight: 800; margin: 0 0 8px; background: linear-gradient(135deg, #F2A65A, #FFD166); -webkit-background-clip: text; -webkit-text-fill-color: transparent; background-clip: text; }
.hero-sub { font-size: 19px; margin: 0 0 6px; font-weight: 500; opacity: .9; }
.hero-desc { font-size: 13px; margin: 0 0 20px; opacity: .7; }
.hero-btns { display: flex; gap: 14px; }

/* 通用板块 */
.section {
  background: var(--bg-card); border-radius: var(--radius-md);
  padding: var(--pad-card); margin-bottom: var(--gap-section);
  box-shadow: var(--shadow-card); border: 1px solid var(--border-light);
}
.section-head {
  display: flex; align-items: center; gap: 10px;
  font-size: var(--size-heading); font-weight: 600; color: var(--text-main);
  margin-bottom: 16px; padding-bottom: 12px;
  border-bottom: 1px solid var(--border-light);
}
.section-head i { color: var(--primary); font-size: 20px; }

.notice-row { display: flex; justify-content: space-between; width: 100%; font-size: 14px; }
.notice-time { font-size: 12px; color: var(--text-sub); }
.notice-body { padding: 12px; color: var(--text-sub); line-height: 1.6; border-radius: 8px; background: rgba(242,166,90,.04); }

/* 猫咪卡片 */
.pet-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(270px, 1fr)); gap: 18px; }
.pet-card {
  background: var(--bg-card); border-radius: var(--radius-md);
  overflow: hidden; cursor: pointer;
  border: 1px solid var(--border-light); box-shadow: var(--shadow-card);
  transition: all .3s cubic-bezier(.34,1.56,.64,1);
}
.pet-card:hover { transform: translateY(-5px); box-shadow: var(--shadow-lg); }
.pet-cover { position: relative; height: 180px; overflow: hidden; background: #F5EDE0; }
.pet-cover img { width: 100%; height: 100%; object-fit: cover; transition: transform .4s; }
.pet-card:hover .pet-cover img { transform: scale(1.06); }
.pet-tag { position: absolute; top: 10px; right: 10px; padding: 3px 12px; border-radius: 20px; font-size: 12px; font-weight: 600; color: #fff; }
.pet-tag.ok { background: var(--success); }
.pet-tag.no { background: #aaa; }
.pet-body { padding: 16px; }
.pet-body h3 { font-size: 17px; color: var(--text-main); margin: 0 0 6px; }
.pet-meta { display: flex; gap: 4px; margin-bottom: 8px; }
.pet-addr { font-size: 12px; color: var(--text-sub); margin: 0 0 4px; }
.pet-addr i { color: var(--primary); }
.pet-desc { font-size: 12px; color: var(--text-sub); margin: 0; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; }
</style>
