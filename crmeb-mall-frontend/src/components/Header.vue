<template>
  <header class="header">
    <div class="container header-inner">
      <!-- Logo -->
      <router-link to="/" class="logo">
        <span class="logo-icon">CRMEB</span>
        <span class="logo-text">商城</span>
      </router-link>

      <!-- 导航菜单 -->
      <nav class="nav">
        <router-link to="/" class="nav-item">首页</router-link>
        <router-link to="/products" class="nav-item">商品列表</router-link>
        <router-link to="/seckill" class="nav-item">秒杀</router-link>
        <router-link to="/combination" class="nav-item">拼团</router-link>
        <router-link to="/bargain" class="nav-item">砍价</router-link>
        <router-link to="/orders" class="nav-item">我的订单</router-link>
        <router-link to="/user" class="nav-item">个人中心</router-link>
        <router-link to="/about" class="nav-item">关于我们</router-link>
        <!-- 文章导航已移除 -->
      </nav>

      <!-- 搜索框 -->
      <form class="search" @submit.prevent="handleSearch">
        <input
          v-model="keyword"
          class="search-input"
          type="text"
          placeholder="搜索商品..."
        />
        <button class="search-btn" type="submit">搜索</button>
      </form>

      <!-- 右侧操作 -->
      <div class="actions">
        <router-link to="/cart" class="action-cart">
          购物车
          <span v-if="cartCount > 0" class="cart-badge">{{ cartCount }}</span>
        </router-link>
        <template v-if="isLogin">
          <router-link to="/user" class="action-user">
            {{ userInfo?.nickname || userInfo?.account || '我的' }}
          </router-link>
          <span class="action-logout" @click="handleLogout">退出</span>
        </template>
        <template v-else>
          <router-link to="/login" class="action-login">登录</router-link>
          <router-link to="/register" class="action-register">注册</router-link>
        </template>
      </div>
    </div>
  </header>
</template>

<script setup>
import { ref, computed } from 'vue'
import { useRouter } from 'vue-router'
import { useStore } from '@/store'

const router = useRouter()
const { state, isLogin, logout } = useStore()

const keyword = ref('')

const userInfo = computed(() => state.userInfo)
const cartCount = computed(() => state.cartCount)

function handleSearch() {
  router.push({ path: '/products', query: { keyword: keyword.value } })
}

function handleLogout() {
  if (confirm('确定退出登录吗？')) {
    logout()
    router.push('/')
  }
}
</script>

<style scoped>
.header {
  background: var(--white);
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.06);
  position: sticky;
  top: 0;
  z-index: 100;
}

.header-inner {
  display: flex;
  align-items: center;
  height: 64px;
  gap: 24px;
}

.logo {
  display: flex;
  align-items: baseline;
  gap: 4px;
  flex-shrink: 0;
}

.logo-icon {
  font-size: 22px;
  font-weight: 800;
  color: var(--primary);
  letter-spacing: 1px;
}

.logo-text {
  font-size: 16px;
  color: var(--text-main);
  font-weight: 600;
}

.nav {
  display: flex;
  gap: 22px;
}

.nav-item {
  font-size: 15px;
  color: var(--text-light);
  transition: color 0.2s;
  white-space: nowrap;
}

.nav-item:hover,
.router-link-active.nav-item {
  color: var(--primary);
}

.search {
  flex: 1;
  max-width: 360px;
  display: flex;
  border: 2px solid var(--primary);
  border-radius: 24px;
  overflow: hidden;
}

.search-input {
  flex: 1;
  border: none;
  padding: 8px 16px;
  font-size: 14px;
}

.search-btn {
  padding: 0 22px;
  background: var(--primary);
  color: var(--white);
  font-size: 14px;
  transition: background 0.2s;
}

.search-btn:hover {
  background: var(--primary-dark);
}

.actions {
  display: flex;
  align-items: center;
  gap: 18px;
  flex-shrink: 0;
}

.action-cart {
  position: relative;
  color: var(--text-light);
  font-size: 14px;
  white-space: nowrap;
}

.action-cart:hover {
  color: var(--primary);
}

.cart-badge {
  position: absolute;
  top: -8px;
  right: -16px;
  min-width: 16px;
  height: 16px;
  padding: 0 4px;
  background: var(--primary);
  color: var(--white);
  font-size: 11px;
  line-height: 16px;
  text-align: center;
  border-radius: 8px;
}

.action-user {
  color: var(--text-main);
  font-size: 14px;
  max-width: 100px;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.action-user:hover {
  color: var(--primary);
}

.action-logout {
  color: var(--text-lighter);
  font-size: 14px;
  cursor: pointer;
}

.action-logout:hover {
  color: var(--primary);
}

.action-login {
  color: var(--primary);
  font-size: 14px;
}

.action-register {
  color: var(--text-light);
  font-size: 14px;
}

.action-register:hover {
  color: var(--primary);
}
</style>
