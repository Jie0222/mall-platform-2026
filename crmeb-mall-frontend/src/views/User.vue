<template>
  <div class="container user-page">
    <!-- 用户信息卡片 -->
    <div class="user-header card">
      <div class="user-avatar">
        <img
          v-if="userInfo?.avatar"
          :src="userInfo.avatar"
          alt="头像"
        />
        <span v-else class="avatar-text">{{ avatarText }}</span>
      </div>
      <div class="user-meta">
        <h2 class="user-name">{{ userInfo?.nickname || userInfo?.account || '用户' }}</h2>
        <p class="user-phone">{{ userInfo?.phone || '未绑定手机号' }}</p>
        <p class="user-id" v-if="userInfo?.uid || userInfo?.id">
          ID：{{ userInfo.uid || userInfo.id }}
        </p>
      </div>
      <button class="btn btn-outline logout-btn" @click="handleLogout">退出登录</button>
    </div>

    <!-- 功能入口 -->
    <div class="func-grid">
      <router-link to="/orders" class="func-card card">
        <div class="func-icon">📦</div>
        <div class="func-name">我的订单</div>
        <div class="func-desc">查看订单状态</div>
      </router-link>
      <router-link to="/cart" class="func-card card">
        <div class="func-icon">🛒</div>
        <div class="func-name">购物车</div>
        <div class="func-desc">管理购物车</div>
      </router-link>
      <div class="func-card card" @click="goCollect">
        <div class="func-icon">❤️</div>
        <div class="func-name">我的收藏</div>
        <div class="func-desc">收藏的商品</div>
      </div>
      <div class="func-card card" @click="goAddress">
        <div class="func-icon">📍</div>
        <div class="func-name">收货地址</div>
        <div class="func-desc">管理收货地址</div>
      </div>
    </div>

    <!-- 收藏列表预览 -->
    <div class="section">
      <div class="section-header">
        <h3 class="section-title">我的收藏</h3>
        <span class="section-more" @click="goCollect">查看全部 ›</span>
      </div>
      <div v-if="loading" class="loading">加载中</div>
      <div v-else-if="collectList.length" class="grid grid-collect">
        <div
          v-for="item in collectList.slice(0, 4)"
          :key="item.id"
          class="collect-card card"
          @click="goDetail(item.productId || item.id)"
        >
          <img :src="item.image || item.productInfo?.image" class="collect-img" alt="" />
          <div class="collect-info">
            <p class="collect-name">{{ item.storeName || item.productInfo?.storeName }}</p>
            <span class="price">{{ item.price || item.productInfo?.price }}</span>
          </div>
        </div>
      </div>
      <div v-else class="empty small-empty">
        <p>暂无收藏商品</p>
      </div>
    </div>

    <!-- 地址列表预览 -->
    <div class="section">
      <div class="section-header">
        <h3 class="section-title">收货地址</h3>
        <span class="section-more" @click="goAddress">管理 ›</span>
      </div>
      <div v-if="addressList.length" class="address-list">
        <div
          v-for="item in addressList.slice(0, 2)"
          :key="item.id"
          class="address-item card"
        >
          <div class="address-name">
            {{ item.realName || item.name }}
            <span class="address-phone">{{ item.phone }}</span>
            <span v-if="item.isDefault" class="address-default">默认</span>
          </div>
          <p class="address-detail">
            {{ item.province }}{{ item.city }}{{ item.district }}{{ item.detail }}
          </p>
        </div>
      </div>
      <div v-else class="empty small-empty">
        <p>暂无收货地址</p>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { getUserInfo, getCollectList } from '@/api/user'
import { getAddressList } from '@/api/address'
import { useStore } from '@/store'

const router = useRouter()
const { state, logout } = useStore()

const loading = ref(false)
const collectList = ref([])
const addressList = ref([])

const userInfo = computed(() => state.userInfo)
const avatarText = computed(() => {
  const name = userInfo.value?.nickname || userInfo.value?.account || 'U'
  return name.charAt(0).toUpperCase()
})

function handleLogout() {
  if (confirm('确定退出登录吗？')) {
    logout()
    router.push('/')
  }
}

function goDetail(id) {
  router.push('/product/' + id)
}

function goCollect() {
  alert('收藏功能：调用 getCollectList 接口已展示预览')
}

function goAddress() {
  router.push('/address')
}

function loadData() {
  const uid = userInfo.value?.uid || userInfo.value?.id
  if (!uid) return
  // 获取最新用户信息
  getUserInfo(uid)
    .then(res => {
      const data = res.data
      if (data) {
        // 更新用户信息
        const { setUserInfo } = useStore()
        setUserInfo({ ...userInfo.value, ...data })
      }
    })
    .catch(() => {})

  // 收藏列表
  loading.value = true
  getCollectList(uid)
    .then(res => {
      const data = res.data || {}
      collectList.value = data.list || data || []
    })
    .catch(() => {
      collectList.value = []
    })
    .finally(() => {
      loading.value = false
    })

  // 地址列表
  getAddressList(uid)
    .then(res => {
      const data = res.data || {}
      addressList.value = data.list || data || []
    })
    .catch(() => {
      addressList.value = []
    })
}

onMounted(loadData)
</script>

<style scoped>
.user-page {
  padding-top: 20px;
}

.user-header {
  display: flex;
  align-items: center;
  gap: 20px;
  padding: 24px;
  margin-bottom: 24px;
  background: linear-gradient(135deg, #fff5f3, #fff);
}

.user-avatar {
  width: 72px;
  height: 72px;
  border-radius: 50%;
  overflow: hidden;
  background: var(--primary);
  display: flex;
  align-items: center;
  justify-content: center;
  flex-shrink: 0;
}

.user-avatar img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.avatar-text {
  color: var(--white);
  font-size: 32px;
  font-weight: 700;
}

.user-meta {
  flex: 1;
}

.user-name {
  font-size: 22px;
  font-weight: 600;
  margin-bottom: 4px;
}

.user-phone {
  color: var(--text-lighter);
  font-size: 14px;
  margin-bottom: 2px;
}

.user-id {
  color: var(--text-lighter);
  font-size: 12px;
}

.logout-btn {
  flex-shrink: 0;
}

.func-grid {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 16px;
  margin-bottom: 32px;
}

.func-card {
  padding: 24px 16px;
  text-align: center;
  cursor: pointer;
  transition: all 0.25s;
}

.func-card:hover {
  transform: translateY(-4px);
  box-shadow: var(--shadow-hover);
}

.func-icon {
  font-size: 36px;
  margin-bottom: 10px;
}

.func-name {
  font-size: 16px;
  font-weight: 600;
  margin-bottom: 4px;
}

.func-desc {
  font-size: 12px;
  color: var(--text-lighter);
}

.section {
  margin-bottom: 28px;
}

.section-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 16px;
}

.section-title {
  font-size: 18px;
  font-weight: 600;
  padding-left: 12px;
  border-left: 3px solid var(--primary);
}

.section-more {
  font-size: 13px;
  color: var(--text-light);
  cursor: pointer;
}

.section-more:hover {
  color: var(--primary);
}

.grid-collect {
  grid-template-columns: repeat(4, 1fr);
}

.collect-card {
  overflow: hidden;
  cursor: pointer;
  transition: all 0.25s;
}

.collect-card:hover {
  transform: translateY(-3px);
  box-shadow: var(--shadow-hover);
}

.collect-img {
  width: 100%;
  height: 160px;
  object-fit: cover;
}

.collect-info {
  padding: 10px 12px;
}

.collect-name {
  font-size: 13px;
  margin-bottom: 6px;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.collect-info .price {
  font-size: 16px;
}

.address-list {
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.address-item {
  padding: 16px 20px;
}

.address-name {
  font-size: 15px;
  font-weight: 500;
  margin-bottom: 6px;
}

.address-phone {
  font-weight: 400;
  color: var(--text-light);
  margin-left: 12px;
}

.address-default {
  display: inline-block;
  padding: 1px 8px;
  background: var(--primary);
  color: var(--white);
  font-size: 12px;
  border-radius: 3px;
  margin-left: 8px;
  font-weight: 400;
}

.address-detail {
  font-size: 13px;
  color: var(--text-light);
}

.small-empty {
  padding: 40px 20px;
}
</style>
