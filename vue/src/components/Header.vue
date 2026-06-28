<template>
  <div style="height: 56px; display: flex; align-items: center">
    <div style="flex: 1; display: flex; align-items: center;">
      <span style="cursor: pointer; font-size: 20px; color: #1A3C34; margin-right: 16px;" @click="collapse">
        <i :class="collapseBtnClass || 'el-icon-s-unfold'"></i>
      </span>
      <el-breadcrumb separator="›" style="font-size: 14px">
        <el-breadcrumb-item :to="'/'">
          <i class="el-icon-s-home" style="color: #E8734A;"></i> 首页
        </el-breadcrumb-item>
        <el-breadcrumb-item>{{ currentPathName }}</el-breadcrumb-item>
      </el-breadcrumb>
    </div>
    <el-dropdown trigger="click">
      <div style="display: flex; align-items: center; cursor: pointer; padding: 4px 12px; border-radius: 20px; background: #F7F3EF;">
        <img :src="user.avatarUrl" alt="" style="width: 30px; height: 30px; border-radius: 50%; border: 2px solid #E8734A;">
        <span style="margin: 0 8px; font-weight: 500; color: #3D3D3D;">{{ user.nickname }}</span>
        <i class="el-icon-arrow-down" style="font-size: 12px;"></i>
      </div>
      <el-dropdown-menu slot="dropdown">
        <el-dropdown-item>
          <a href="/front/home" style="color: #666; display: block;">前台主页</a>
        </el-dropdown-item>
        <el-dropdown-item>
          <router-link to="/password" style="color: #666; display: block;">修改密码</router-link>
        </el-dropdown-item>
        <el-dropdown-item>
          <router-link to="/person" style="color: #666; display: block;">个人信息</router-link>
        </el-dropdown-item>
        <el-dropdown-item divided>
          <span @click="logout" style="color: #E8734A;">退出登录</span>
        </el-dropdown-item>
      </el-dropdown-menu>
    </el-dropdown>
  </div>
</template>

<script>
export default {
  name: "Header",
  props: {
    collapseBtnClass: String,
    user: Object
  },
  computed: {
    currentPathName () {
      return this.$store.state.currentPathName;
    }
  },
  methods: {
    collapse() {
      this.$emit("asideCollapse")
    },
    logout() {
      this.$store.commit("logout")
      this.$message.success("已安全退出")
    }
  }
}
</script>

<style scoped>
</style>
