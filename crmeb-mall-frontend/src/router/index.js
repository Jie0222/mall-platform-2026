import { createRouter, createWebHistory } from 'vue-router'

const routes = [
  { path: '/', name: 'Home', component: () => import('@/views/Home.vue') },
  { path: '/products', name: 'ProductList', component: () => import('@/views/ProductList.vue') },
  { path: '/product/:id', name: 'ProductDetail', component: () => import('@/views/ProductDetail.vue') },
  { path: '/cart', name: 'Cart', component: () => import('@/views/Cart.vue') },
  { path: '/login', name: 'Login', component: () => import('@/views/Login.vue') },
  { path: '/register', name: 'Register', component: () => import('@/views/Register.vue') },
  { path: '/user', name: 'User', component: () => import('@/views/User.vue') },
  { path: '/orders', name: 'OrderList', component: () => import('@/views/OrderList.vue') },
  { path: '/orders/:orderId', name: 'OrderDetail', component: () => import('@/views/OrderList.vue') },
  { path: '/address', name: 'AddressList', component: () => import('@/views/AddressList.vue') },
  { path: '/seckill', name: 'Seckill', component: () => import('@/views/Seckill.vue') },
  { path: '/combination', name: 'Combination', component: () => import('@/views/Combination.vue') },
  { path: '/bargain', name: 'Bargain', component: () => import('@/views/Bargain.vue') },
  { path: '/about', name: 'About', component: () => import('@/views/About.vue') },
  // 文章路由已移除
  { path: '/:pathMatch(.*)*', name: 'NotFound', component: () => import('@/views/NotFound.vue') }
]

const router = createRouter({
  history: createWebHistory(),
  routes,
  scrollBehavior() {
    return { top: 0 }
  }
})

// 路由守卫：需要登录的页面
router.beforeEach((to, from, next) => {
  const token = localStorage.getItem('token')
  if (['/cart', '/user', '/orders', '/address'].includes(to.path) && !token) {
    next('/login')
  } else {
    next()
  }
})

export default router
