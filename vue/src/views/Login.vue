<template>
  <div class="login-page">
    <div class="login-card" v-show="cardVisible">
      <div class="brand-row">
        <img class="brand-logo" src="../assets/logo.png" alt="猫托邦">
        <div class="brand-name">猫托邦</div>
        <div class="brand-slogan">每只流浪猫都值得被温柔以待</div>
      </div>
      <el-form :model="user" :rules="rules" ref="userForm">
        <el-form-item prop="username">
          <el-input size="large" prefix-icon="el-icon-user" v-model="user.username" placeholder="请输入账号"></el-input>
        </el-form-item>
        <el-form-item prop="password">
          <el-input size="large" prefix-icon="el-icon-lock" show-password v-model="user.password" placeholder="请输入密码"></el-input>
        </el-form-item>
        <el-button class="login-btn" @click="login" :loading="loading">登 录</el-button>
      </el-form>
      <div class="login-footer">
        <span @click="$router.push('/register')">注册账号</span>
        <span class="dot">·</span>
        <span @click="$router.push('/reset-password')">找回密码</span>
      </div>

      <div class="stats-row">
        <div class="stat-block">
          <span class="stat-num">127</span>
          <span class="stat-label">累计救助猫咪</span>
        </div>
        <div class="stat-block">
          <span class="stat-num">47</span>
          <span class="stat-label">成功领养</span>
        </div>
        <div class="stat-block">
          <span class="stat-num">12</span>
          <span class="stat-label">合作爱心商户</span>
        </div>
        <div class="stat-block">
          <span class="stat-num">23</span>
          <span class="stat-label">社区投喂点</span>
        </div>
      </div>
    </div>
  </div>
</template>

<script>
import gsap from 'gsap'
import { resetRouter, setRoutes } from "@/router"

export default {
  name: "Login",
  data() {
    return {
      user: {},
      loading: false,
      cardVisible: false,
      rules: {
        username: [{ required: true, message: '请输入用户名', trigger: 'blur' }],
        password: [{ required: true, message: '请输入密码', trigger: 'blur' }],
      }
    }
  },
  created() { resetRouter() },
  mounted() {
    this.$nextTick(() => {
      this.cardVisible = true
      this.$nextTick(() => {
        gsap.fromTo('.login-card', { opacity: 0, y: 40 }, { opacity: 1, y: 0, duration: 0.8, ease: 'power3.out' })
        gsap.fromTo('.stat-block', { opacity: 0, y: 20 }, { opacity: 1, y: 0, duration: 0.5, stagger: 0.1, ease: 'power2.out', delay: 0.3 })
      })
    })
  },
  methods: {
    login() {
      this.$refs['userForm'].validate((valid) => {
        if (valid) {
          this.loading = true
          this.request.post("/user/login", this.user).then(res => {
            if (res.code === '200') {
              localStorage.setItem("user", JSON.stringify(res.data))
              localStorage.setItem("menus", JSON.stringify(res.data.menus))
              setRoutes()
              this.$router.push("/front/home")
              this.$message.success("登录成功")
            } else {
              this.$message.error(res.msg)
            }
          }).finally(() => { this.loading = false })
        }
      })
    }
  }
}
</script>

<style scoped>
.login-page {
  height: 100vh; width: 100vw;
  background: url('../assets/login-bg.png') center/cover no-repeat;
  display: flex; align-items: center;
}

.login-card {
  margin-left: calc(10% - 30px);
  width: 800px;
  padding: 56px 60px 40px;
  background: rgba(255,252,240,0.02); backdrop-filter: blur(24px); -webkit-backdrop-filter: blur(24px);
  border-radius: 24px; border: 1px solid rgba(255,255,255,0.3);
  box-shadow: 0 4px 30px rgba(0,0,0,0.08);
}

.brand-row { text-align: center; margin-bottom: 28px; }
.brand-logo { width: 56px; height: 56px; border-radius: 14px; object-fit: contain; margin-bottom: 10px; }
.brand-name { font-size: 26px; font-weight: 800; color: #3A342C; letter-spacing: 4px; margin-bottom: 4px; }
.brand-slogan { font-size: 13px; color: #999; letter-spacing: 1px; }

.el-form-item { margin-bottom: 18px; }
.login-btn {
  width: 100%; margin-top: 4px; height: 48px; font-size: 16px; font-weight: 600;
  letter-spacing: 4px; border-radius: 12px;
  background: #1B2838 !important; border-color: #1B2838 !important; color: #F2A65A !important;
}

.login-footer { text-align: center; margin-top: 18px; font-size: 13px; color: #AAA; }
.login-footer span { cursor: pointer; transition: color .2s; }
.login-footer span:hover { color: #E88A38; }
.dot { margin: 0 8px; cursor: default !important; color: #DDD !important; }

.stats-row { display: flex; justify-content: space-around; margin-top: 32px; padding-top: 24px; border-top: 1px solid rgba(0,0,0,0.06); }
.stat-block { text-align: center; }
.stat-num { display: block; font-size: 28px; font-weight: 800; color: #F2A65A; }
.stat-label { display: block; font-size: 12px; color: #999; margin-top: 4px; letter-spacing: 1px; }
</style>
