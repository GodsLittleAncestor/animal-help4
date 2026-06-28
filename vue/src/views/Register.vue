<template>
  <div class="register-page">
    <div class="register-card" v-show="cardVisible">
      <div class="brand-row">
        <img class="brand-logo" src="../assets/logo.png" alt="猫托邦">
        <div class="brand-name">猫托邦</div>
        <div class="brand-slogan">加入我们，一起守护流浪猫</div>
      </div>
      <el-form :model="user" :rules="rules" ref="userForm">
        <el-form-item prop="username">
          <el-input size="large" prefix-icon="el-icon-user" v-model="user.username" placeholder="请输入账号"></el-input>
        </el-form-item>
        <el-form-item prop="password">
          <el-input size="large" prefix-icon="el-icon-lock" show-password v-model="user.password" placeholder="请输入密码"></el-input>
        </el-form-item>
        <el-form-item prop="confirmPassword">
          <el-input size="large" prefix-icon="el-icon-lock" show-password v-model="user.confirmPassword" placeholder="请确认密码"></el-input>
        </el-form-item>
        <el-button class="reg-btn" @click="register">注 册</el-button>
      </el-form>
      <div class="reg-footer">
        已有账号？<span @click="$router.push('/login')">立即登录</span>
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

export default {
  name: "Register",
  data() {
    return {
      user: {},
      cardVisible: false,
      rules: {
        username: [{ required: true, message: '请输入用户名', trigger: 'blur' }],
        password: [{ required: true, message: '请输入密码', trigger: 'blur' }],
        confirmPassword: [{ required: true, message: '请确认密码', trigger: 'blur' }],
      }
    }
  },
  mounted() {
    this.$nextTick(() => {
      this.cardVisible = true
      this.$nextTick(() => {
        gsap.fromTo('.register-card', { opacity: 0, y: 40 }, { opacity: 1, y: 0, duration: 0.8, ease: 'power3.out' })
        gsap.fromTo('.stat-block', { opacity: 0, y: 20 }, { opacity: 1, y: 0, duration: 0.5, stagger: 0.1, ease: 'power2.out', delay: 0.3 })
      })
    })
  },
  methods: {
    register() {
      this.$refs['userForm'].validate((valid) => {
        if (valid) {
          if (this.user.password !== this.user.confirmPassword) {
            this.$message.error("两次输入的密码不一致")
            return
          }
          this.request.post("/user/register", this.user).then(res => {
            if (res.code === '200') {
              this.$message.success("注册成功，请登录")
              this.$router.push("/login")
            } else {
              this.$message.error(res.msg)
            }
          })
        }
      })
    }
  }
}
</script>

<style scoped>
.register-page {
  height: 100vh; width: 100vw;
  background: url('../assets/login-bg.png') center/cover no-repeat;
  display: flex; align-items: center;
}

.register-card {
  margin-left: calc(10% - 30px);
  width: 800px;
  padding: 48px 60px 36px;
  background: rgba(255,252,240,0.02); backdrop-filter: blur(24px); -webkit-backdrop-filter: blur(24px);
  border-radius: 24px; border: 1px solid rgba(255,255,255,0.3);
  box-shadow: 0 4px 30px rgba(0,0,0,0.08);
}

.brand-row { text-align: center; margin-bottom: 24px; }
.brand-logo { width: 56px; height: 56px; border-radius: 14px; object-fit: contain; margin-bottom: 10px; }
.brand-name { font-size: 26px; font-weight: 800; color: #3A342C; letter-spacing: 4px; margin-bottom: 4px; }
.brand-slogan { font-size: 13px; color: #999; letter-spacing: 1px; }

.el-form-item { margin-bottom: 16px; }
.reg-btn {
  width: 100%; margin-top: 4px; height: 48px; font-size: 16px; font-weight: 600;
  letter-spacing: 4px; border-radius: 12px;
  background: #1B2838 !important; border-color: #1B2838 !important; color: #F2A65A !important;
}

.reg-footer { text-align: center; margin-top: 16px; font-size: 13px; color: #AAA; }
.reg-footer span { color: #E88A38; cursor: pointer; font-weight: 500; }
.reg-footer span:hover { text-decoration: underline; }

/* 救助成果 */
.stats-row { display: flex; justify-content: space-around; margin-top: 28px; padding-top: 20px; border-top: 1px solid rgba(0,0,0,0.06); }
.stat-block { text-align: center; }
.stat-num { display: block; font-size: 28px; font-weight: 800; color: #F2A65A; }
.stat-label { display: block; font-size: 12px; color: #999; margin-top: 4px; letter-spacing: 1px; }
</style>
