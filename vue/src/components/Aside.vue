<template>
  <el-menu :default-openeds="opens" style="min-height: 100%; overflow-x: hidden; padding-bottom: 20px"
           background-color="#1A3C34"
           text-color="rgba(255,255,255,0.85)"
           active-text-color="#FFD166"
           :collapse-transition="false"
           :collapse="isCollapse"
           router
  >
    <div style="height: 64px; line-height: 64px; text-align: center; border-bottom: 1px solid rgba(255,255,255,0.08); margin-bottom: 8px">
      <span style="display: inline-block; width: 32px; height: 32px; background: linear-gradient(135deg, #E8734A, #FFD166); border-radius: 8px; position: relative; top: 8px;">
        <span style="color: #fff; font-size: 18px; font-weight: bold; line-height: 32px;">喵</span>
      </span>
      <b style="color: white; margin-left: 8px; font-size: 15px; letter-spacing: 1px;" v-show="logoTextShow">猫托邦</b>
    </div>
    <div v-for="item in menus" :key="item.id">
      <div v-if="item.path">
        <el-menu-item :index="item.path">
          <i :class="item.icon"></i>
          <span slot="title">{{ item.name }}</span>
        </el-menu-item>
      </div>
      <div v-else>
        <el-submenu :index="item.id + ''">
          <template slot="title">
            <i :class="item.icon"></i>
            <span slot="title">{{ item.name }}</span>
          </template>
          <div v-for="subItem in item.children" :key="subItem.id">
            <el-menu-item :index="subItem.path">
              <i :class="subItem.icon"></i>
              <span slot="title">{{ subItem.name }}</span>
            </el-menu-item>
          </div>
        </el-submenu>
      </div>
    </div>
  </el-menu>
</template>

<script>
export default {
  name: "Aside",
  props: {
    isCollapse: Boolean,
    logoTextShow: Boolean
  },
  data() {
    return {
      menus: localStorage.getItem("menus") ? JSON.parse(localStorage.getItem("menus")) : [],
      opens: localStorage.getItem("menus") ? JSON.parse(localStorage.getItem("menus")).map(v => v.id + '') : []
    }
  },
}
</script>

<style>
.el-menu-item.is-active {
  background: rgba(255, 255, 255, 0.1) !important;
  border-left: 3px solid #FFD166 !important;
}
.el-menu-item:hover {
  background: rgba(255, 255, 255, 0.06) !important;
}

.el-submenu__title:hover {
  background: rgba(255, 255, 255, 0.06) !important;
}
/* 解决收缩菜单文字不消失问题 */
.el-menu--collapse span {
  visibility: hidden;
}
</style>
