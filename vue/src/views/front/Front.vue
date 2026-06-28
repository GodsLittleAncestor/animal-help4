<template>
  <div class="app-shell">
    <div class="ambient-bg">
      <div class="blob blob-1"></div><div class="blob blob-2"></div><div class="blob blob-3"></div><div class="blob blob-4"></div>
    </div>

    <div class="watermark-layer">
      <span class="watermark">猫托邦</span>
      <span class="watermark-en">Catopia</span>
    </div>

    <!-- 领养者榜单 -->
    <AdopterBoard />

    <!-- 右侧标语 -->
    <div class="floating-quotes">
      <span class="float-quote" v-for="q in displayQuotes" :key="q">{{ q }}</span>
    </div>

    <div class="paw-prints">
      <span class="paw">🐾</span><span class="paw">🐾</span><span class="paw">🐾</span><span class="paw">🐾</span>
      <span class="paw">🐾</span><span class="paw">🐾</span><span class="paw">🐾</span><span class="paw">🐾</span>
      <span class="paw">🐾</span><span class="paw">🐾</span><span class="paw">🐾</span><span class="paw">🐾</span>
      <span class="paw">🐾</span><span class="paw">🐾</span><span class="paw">🐾</span><span class="paw">🐾</span>
      <span class="paw">🐾</span><span class="paw">🐾</span><span class="paw">🐾</span><span class="paw">🐾</span>
      <span class="paw">🐾</span><span class="paw">🐾</span><span class="paw">🐾</span><span class="paw">🐾</span>
    </div>

    <!-- 左侧边栏 -->
    <aside class="sidebar">
      <!-- 品牌区 -->
      <div class="brand-area">
        <img class="brand-logo" src="../../assets/logo.png" alt="猫托邦">
        <div class="brand-name">猫托邦</div>
        <div class="brand-slogan">每只流浪猫都值得被温柔以待</div>
        <div class="brand-divider"></div>
      </div>

      <!-- 导航 -->
      <nav class="side-nav">
        <router-link to="/front/home" class="side-item" :class="{ active: isActive('/front/home') }">
          <i class="el-icon-s-home"></i><span>首页</span>
        </router-link>
        <router-link to="/front/adopt" class="side-item" :class="{ active: isActive('/front/adopt') }">
          <i class="el-icon-folder-opened"></i><span>猫咪领养</span>
        </router-link>
        <router-link to="/front/catMarket" class="side-item" :class="{ active: isActive('/front/catMarket') }">
          <i class="el-icon-s-grid"></i><span>猫咪集市</span>
        </router-link>
        <router-link to="/front/stores" class="side-item" :class="{ active: isActive('/front/stores') }">
          <i class="el-icon-s-shop"></i><span>爱心商户</span>
        </router-link>
        <router-link to="/front/aiRecognition" class="side-item side-ai" :class="{ active: isActive('/front/aiRecognition') }">
          <i class="el-icon-cpu"></i><span>AI 识别</span>
        </router-link>
        <router-link to="/front/feedingPoints" class="side-item" :class="{ active: isActive('/front/feedingPoints') }">
          <i class="el-icon-location-outline"></i><span>投喂点</span>
        </router-link>
        <router-link to="/front/donationBoard" class="side-item" :class="{ active: isActive('/front/donationBoard') }">
          <i class="el-icon-data-line"></i><span>爱心公示</span>
        </router-link>
        <router-link to="/front/salvation" class="side-item" :class="{ active: isActive('/front/salvation') }">
          <i class="el-icon-service"></i><span>流浪救助</span>
        </router-link>
        <router-link to="/front/lost" class="side-item" :class="{ active: isActive('/front/lost') }">
          <i class="el-icon-search"></i><span>走失寻回</span>
        </router-link>
        <router-link to="/front/article" class="side-item" :class="{ active: isActive('/front/article') }">
          <i class="el-icon-chat-line-round"></i><span>猫咪社区</span>
        </router-link>
        <router-link to="/front/articleKp" class="side-item" :class="{ active: isActive('/front/articleKp') }">
          <i class="el-icon-reading"></i><span>养护科普</span>
        </router-link>
      </nav>

      <!-- 用户头像展示 -->
      <div class="sidebar-cat-silhouette">
        <img class="silhouette-body" :src="user.avatarUrl || require('../../assets/cat-avatar.png')" alt="cat">
      </div>

      <!-- 用户区 -->
      <div class="sidebar-footer">
        <div v-if="!user.username" class="side-auth">
          <el-button type="primary" size="small" round @click="$router.push('/login')">登录</el-button>
          <el-button type="success" size="small" round @click="$router.push('/register')">注册</el-button>
        </div>
        <div v-else class="side-user" @click="showUserMenu = !showUserMenu">
          <div class="side-user-info">
            <span class="side-user-name">{{ user.nickname }}</span>
            <span class="side-user-tag">{{ user.role === 'ROLE_ADMIN' ? '平台管理员' : user.role === 'ROLE_USER' ? '爱心用户' : '爱心用户' }}</span>
          </div>
          <i class="el-icon-caret-top" :class="{ flipped: showUserMenu }"></i>
        </div>

        <div v-if="showUserMenu && user.username" class="user-drop">
          <router-link v-if="user.role === 'ROLE_ADMIN'" to="/" class="drop-item">后台管理</router-link>
          <router-link v-if="isMerchant" to="/front/merchantDashboard" class="drop-item">商户后台</router-link>
          <router-link to="/front/person" class="drop-item">个人中心</router-link>
          <router-link to="/front/password" class="drop-item">修改密码</router-link>
          <span class="drop-item logout" @click="logout">退出登录</span>
        </div>
      </div>
    </aside>

    <!-- 主内容区 -->
    <main class="main-area">
      <div class="page-enter" :key="$route.path">
        <router-view @refreshUser="refreshUser" />
      </div>
    </main>
  </div>
</template>

<script>
import gsap from 'gsap'
import AdopterBoard from './AdopterBoard.vue'

export default {
  name: "Front",
  components: { AdopterBoard },
  data() {
    return {
      user: localStorage.getItem("user") ? JSON.parse(localStorage.getItem("user")) : {},
      showUserMenu: false,
      catGif: '',
      catGifs: [
        '49b6477d31608a30058829befb3b97d17ec7db6ebb06606d479826da46aa8d73.gif',
        '5473df2bb7949c1ab77cc3a8229ba94a74650779287050aaf5a8dd17eb1ef305.gif',
        '6caffcc9041933c11b7491b071516a979069c8c6f9df9f85f1aaa1c8ac5a58c7.gif',
        '76dec37400340f5ec366d6cb18297472864594a6cbff5dcb325584ebfe3fcfc6.gif',
        'a3bde93e9c0b6f1e0dd35f8c98c746865eb55bcfd9f95523f0c288cacae7e566.gif',
        'a42a3c90c2ad664fbe557dacc8590eac077f532545109a15f2861e7b6b552302.gif',
        'cac05935797d81636d220f6493ec4fcec066934127d15ef0e4a2a395616bccb0.gif',
      ],
      catGifTimer: null,
      allQuotes: [
        'Every cat matters · 每只猫都重要',
        'Adopt, don\'t shop · 领养代替购买',
        'Small paws, big hearts · 小爪子 大爱心',
        'Rescue is the breed · 救助是最好的品种',
        'Purring changes everything · 呼噜声改变一切',
        'Together for strays · 一起守护流浪猫',
      ],
      displayQuotes: []
    }
  },
  computed: {
    isMerchant() { return this.user.role === 'ROLE_MERCHANT' || this.user.username === 'merchant1' || this.user.username === 'merchant2' }
  },
  watch: {
    $route() {
      const u = localStorage.getItem("user")
      if (u) this.user = JSON.parse(u)
    }
  },
  mounted() {
    this.pickQuotes()
    this.animateSidebar()
    this.rotateCatEmoji()
    document.addEventListener('click', e => { if (!e.target.closest('.sidebar-footer')) this.showUserMenu = false })
    // 路由切换时清理残留的弹窗遮罩
    this.$router.afterEach(() => {
      this.$nextTick(() => {
        document.querySelectorAll('.v-modal').forEach(el => el.remove())
        document.body.style.overflow = ''
      })
    })
  },
  methods: {
    pickQuotes() {
      const s = [...this.allQuotes].sort(() => Math.random() - 0.5)
      this.displayQuotes = s.slice(0, 6)
    },
    isActive(p) { return this.$route.path === p },
    logout() { this.$store.commit("logout"); this.$message.success("已退出"); this.showUserMenu = false },
    refreshUser() {
      const u = localStorage.getItem("user")
      if (u) this.user = JSON.parse(u)
    },
    rotateCatEmoji() {
      this.catGif = require('../../assets/' + this.catGifs[0])
      let i = 0
      this.catGifTimer = setInterval(() => {
        i = (i + 1) % this.catGifs.length
        this.catGif = require('../../assets/' + this.catGifs[i])
      }, 3000)
    },
    animateSidebar() {
      this.$nextTick(() => {
        const items = document.querySelectorAll('.side-item')
        if (items.length) gsap.fromTo('.side-item', { x: -20 }, { x: 0, duration: .35, stagger: .03, ease: 'power2.out', delay: .2 })
        const brand = document.querySelector('.brand-area')
        if (brand) gsap.fromTo('.brand-area', { y: -10 }, { y: 0, duration: .5, ease: 'power2.out' })
      })
    }
  }
}
</script>

<style scoped>
.app-shell { display: flex; min-height: 100vh; position: relative; z-index: 1; background: #FFF8E1; }

/* ===== 侧边栏 ===== */
.sidebar {
  width: 240px; min-height: 100vh;
  position: fixed; top: 0; left: 0; bottom: 0; z-index: 100;
  background: linear-gradient(180deg, #FFF9E8 0%, #FFF2DB 100%);
  display: flex; flex-direction: column;
  box-shadow: 2px 0 20px rgba(220,180,130,0.15), 4px 0 8px rgba(220,180,130,0.06);
}

/* 品牌区 */
.brand-area { padding: 28px 20px 16px; text-align: center; }
.brand-logo { width: 64px; height: 64px; border-radius: 16px; object-fit: contain; margin-bottom: 6px; }
.brand-name { font-size: 20px; font-weight: 800; color: var(--text-main); letter-spacing: 3px; }
.brand-slogan { font-size: 11px; color: var(--text-sub); margin-top: 4px; letter-spacing: 1px; }
.brand-divider { height: 1px; background: var(--border-light); margin-top: 16px; }

/* 用户区 */
.sidebar-footer { padding: 12px 16px 16px; position: relative; }
.side-auth { display: flex; flex-direction: column; gap: 8px; }

.side-user {
  display: flex; align-items: center; gap: 10px; cursor: pointer;
  padding: 10px 12px; border-radius: var(--radius-sm);
  transition: background .2s;
}
.side-user:hover { background: var(--hover-bg); }
.side-avatar { width: 42px; height: 42px; border-radius: 12px; object-fit: cover; border: 2px solid var(--primary); flex-shrink: 0; }
.side-user-info { flex: 1; min-width: 0; }
.side-user-name { display: block; font-size: 13px; font-weight: 600; color: var(--text-main); }
.side-user-tag { display: block; font-size: 11px; color: var(--text-sub); }
.flipped { transform: rotate(180deg); }

.user-drop {
  position: absolute; bottom: 100%; left: 12px; right: 12px;
  background: #fff; border: 1px solid var(--border-light);
  border-radius: var(--radius-sm); padding: 4px 0;
  box-shadow: var(--shadow-card); margin-bottom: 6px; z-index: 10;
}
.drop-item { display: block; padding: 10px 16px; color: var(--text-main); text-decoration: none; font-size: 13px; transition: background .15s; }
.drop-item:hover { background: var(--hover-bg); color: var(--primary-deep); }
.drop-item.logout { color: var(--danger); cursor: pointer; }

/* 主内容 */
.main-area {
  flex: 1; margin-left: 240px;
  padding: 28px 24px;
  width: calc(100vw - 240px - 420px);
  max-width: calc(100vw - 240px - 420px);
  position: relative; z-index: 1; min-height: 100vh;
  background: linear-gradient(135deg, rgba(255,249,232,.4) 0%, rgba(255,242,219,.25) 50%, rgba(255,249,232,.4) 100%);
}
</style>
