<template>
  <div class="reset-page">
    <div class="reset-card" v-show="cardVisible">
      <div class="brand-row">
        <img class="brand-logo" src="../assets/logo.png" alt="猫托邦">
        <div class="brand-name">找回密码</div>
        <div class="brand-slogan">输入信息重置您的密码</div>
      </div>
      <el-form :model="form" :rules="rules" ref="resetForm">
        <el-form-item prop="username">
          <el-input size="large" prefix-icon="el-icon-user" v-model="form.username" placeholder="请输入用户名"></el-input>
        </el-form-item>
        <el-form-item prop="phone">
          <el-input size="large" prefix-icon="el-icon-phone" v-model="form.phone" placeholder="请输入手机号"></el-input>
        </el-form-item>
        <el-button class="reset-btn" @click="handleReset" :loading="loading">重置密码</el-button>
      </el-form>
      <div class="reset-footer">
        <span @click="$router.push('/login')">返回登录</span>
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
  name: "ResetPassword",
  data() {
    return {
      form: {},
      loading: false,
      cardVisible: false,
      rules: {
        username: [{ required: true, message: '请输入用户名', trigger: 'blur' }],
        phone: [{ required: true, message: '请输入手机号', trigger: 'blur' }],
      }
    }
  },
  mounted() {
    this.$nextTick(() => {
      this.cardVisible = true
      this.$nextTick(() => {
        gsap.fromTo('.reset-card', { opacity: 0, y: 40 }, { opacity: 1, y: 0, duration: 0.8, ease: 'power3.out' })
        gsap.fromTo('.stat-block', { opacity: 0, y: 20 }, { opacity: 1, y: 0, duration: 0.5, stagger: 0.1, ease: 'power2.out', delay: 0.3 })
      })
    })
  },
  methods: {
    handleReset() {
      this.$refs['resetForm'].validate((valid) => {
        if (valid) {
          this.loading = true
          this.request.put("/user/reset", this.form).then(res => {
            if (res.code === '200') {
              this.$message.success("重置成功，新密码为 123，请尽快修改")
              this.$router.push("/login")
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
.reset-page {
  height: 100vh; width: 100vw;
  background: url('../assets/login-bg.png') center/cover no-repeat;
  display: flex; align-items: center;
}

.reset-card {
  margin-left: calc(10% - 30px);
  width: 800px;
  padding: 48px 60px 36px;
  background: rgba(255,252,240,0.02); backdrop-filter: blur(24px); -webkit-backdrop-filter: blur(24px);
  border-radius: 24px; border: 1px solid rgba(255,255,255,0.3);
  box-shadow: 0 4px 30px rgba(0,0,0,0.08);
}

.brand-row { text-align: center; margin-bottom: 28px; }
.brand-logo { width: 56px; height: 56px; border-radius: 14px; object-fit: contain; margin-bottom: 10px; }
.brand-name { font-size: 26px; font-weight: 800; color: #3A342C; letter-spacing: 4px; margin-bottom: 4px; }
.brand-slogan { font-size: 13px; color: #999; letter-spacing: 1px; }

.el-form-item { margin-bottom: 18px; }
.reset-btn {
  width: 100%; margin-top: 4px; height: 48px; font-size: 16px; font-weight: 600;
  letter-spacing: 4px; border-radius: 12px;
  background: #1B2838 !important; border-color: #1B2838 !important; color: #F2A65A !important;
}

.reset-footer { text-align: center; margin-top: 16px; font-size: 13px; color: #AAA; }
.reset-footer span { color: #E88A38; cursor: pointer; font-weight: 500; }
.reset-footer span:hover { text-decoration: underline; }

/* 救助成果 */
.stats-row { display: flex; justify-content: space-around; margin-top: 28px; padding-top: 20px; border-top: 1px solid rgba(0,0,0,0.06); }
.stat-block { text-align: center; }
.stat-num { display: block; font-size: 28px; font-weight: 800; color: #F2A65A; }
.stat-label { display: block; font-size: 12px; color: #999; margin-top: 4px; letter-spacing: 1px; }
</style>
