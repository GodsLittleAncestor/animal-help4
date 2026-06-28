import Vue from 'vue'
import VueRouter from 'vue-router'
import store from "@/store";

Vue.use(VueRouter)

const routes = [
  {
    path: '/login',
    name: 'Login',
    component: () => import('../views/Login.vue')
  },
  {
    path: '/register',
    name: 'Register',
    component: () => import('../views/Register.vue')
  },
  {
    path: '/reset-password',
    name: 'ResetPassword',
    component: () => import('../views/ResetPassword.vue')
  },
  {
    path: '/404',
    name: '404',
    component: () => import('../views/404.vue')
  },
  {
    path: '/front',
    name: 'Front',
    component: () => import('../views/front/Front'),
    children: [
      { path: 'person', name: '个人信息', component: () => import('../views/front/Person.vue')},
      { path: 'password', name: '修改密码', component: () => import('../views/front/Password.vue')},
      {
        path: 'home',
        name: 'FrontHome',
        component: () => import('../views/front/Home.vue')
      },
      {
        path: 'homeDetail',
        name: 'HomeDetail',
        component: () => import('../views/front/HomeDetail')
      },
      {
        path: 'adopt',
        name: 'Adopt',
        component: () => import('../views/front/Adopt.vue')
      },
      {
        path: 'myAdopt',
        name: 'MyAdopt',
        component: () => import('../views/front/MyAdopt.vue')
      },
      {
        path: 'salvation',
        name: 'Salvation',
        component: () => import('../views/front/Salvation.vue')
      },
      {
        path: 'feed',
        name: 'Feed',
        component: () => import('../views/front/Feed.vue')
      },
      {
        path: 'lost',
        name: 'Lost',
        component: () => import('../views/front/Lost.vue')
      },
      {
        path: 'rescue',
        name: 'Rescue',
        component: () => import('../views/front/Rescue.vue')
      },
      {
        path: 'article',
        name: 'Article',
        component: () => import('../views/front/Article.vue')
      },
      {
        path: 'donate',
        name: 'Donate',
        component: () => import('../views/front/Donate.vue')
      },
      {
        path: 'articleKp',
        name: 'ArticleKp',
        component: () => import('../views/front/ArticleKp.vue')
      },
      {
        path: 'activity',
        name: 'Activity',
        component: () => import('../views/front/Activity.vue')
      },
      {
        path: 'aiRecognition',
        name: 'AI猫种识别',
        component: () => import('../views/front/AiRecognition.vue')
      },
      {
        path: 'stores',
        name: '爱心商户',
        component: () => import('../views/front/Stores.vue')
      },
      {
        path: 'storeDetail',
        name: '商户详情',
        component: () => import('../views/front/StoreDetail.vue')
      },
      {
        path: 'feedingPoints',
        name: '投喂点地图',
        component: () => import('../views/front/FeedingPoints.vue')
      },
      {
        path: 'donationBoard',
        name: '爱心公示',
        component: () => import('../views/front/DonationBoard.vue')
      },
      {
        path: 'merchantDashboard',
        name: '商户后台',
        component: () => import('../views/front/MerchantDashboard.vue')
      },
      {
        path: 'catMarket',
        name: '猫咪集市',
        component: () => import('../views/front/CatMarket.vue')
      },
    ]
  }
]

const router = new VueRouter({
  mode: 'history',
  routes
})

// 重置路由
export const resetRouter = () => {
  router.matcher = new VueRouter({
    mode: 'history',
    routes
  })
}

// 注意：刷新页面会导致页面路由重置
export const setRoutes = () => {
  const storeMenus = localStorage.getItem("menus");
  const user = localStorage.getItem("user");
  const isAdmin = user && JSON.parse(user).role === 'ROLE_ADMIN';
  if (storeMenus && isAdmin) {
    // 拼装动态路由
    const manageRoute = { path: '/', name: 'Manage', component: () => import('../views/Manage.vue'), redirect: "/home", children: [] }
    const existingNames = new Set(['Manage'])
    const addChild = (child) => {
      if (!existingNames.has(child.name)) {
        existingNames.add(child.name)
        manageRoute.children.push(child)
      }
    }
    // 基础路由
    addChild({ path: 'person', name: '后台-个人信息', component: () => import('../views/Person.vue')})
    addChild({ path: 'password', name: '后台-修改密码', component: () => import('../views/Password.vue')})
    addChild({ path: 'home', name: '主页', component: () => import('../views/Home.vue')})

    const menus = JSON.parse(storeMenus)
    menus.forEach(item => {
      if (item.path) {
        addChild({ path: item.path.replace("/", ""), name: item.name, component: () => import('../views/' + item.pagePath + '.vue')})
      } else if(item.children && item.children.length) {
        item.children.forEach(subItem => {
          if (subItem.path) {
            addChild({ path: subItem.path.replace("/", ""), name: subItem.name, component: () => import('../views/' + subItem.pagePath + '.vue')})
          }
        })
      }
    })

    // 获取当前的路由对象名称数组
    const currentRouteNames = router.getRoutes().map(v => v.name)
    if (!currentRouteNames.includes('Manage')) {
      // 动态添加到现在的路由对象中去
      router.addRoute(manageRoute)
    }
  }
}

// 每次刷新页面都要重新设置路由，否则路由就会被重置
setRoutes()

router.beforeEach((to, from, next) => {
  localStorage.setItem("currentPathName", to.name)  // 设置当前的路由名称
  store.commit("setPath")
  if (!to.matched.length) {
    const menus = localStorage.getItem("menus")
    if (!menus) {
      next("/login")
    } else if (to.path === '/' || to.path === '/home') {
      next("/front/home")
    } else {
      next("/404")
    }
  } else {
    next()
  }
})

export default router
