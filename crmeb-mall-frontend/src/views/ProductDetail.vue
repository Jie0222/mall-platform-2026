<template>
  <div class="container product-detail">
    <div v-if="loading" class="loading">加载中</div>

    <template v-else-if="product">
      <!-- 商品主信息 -->
      <div class="detail-main card">
        <div class="detail-imgs">
          <div class="main-img">
            <img :src="currentImg" :alt="product.storeName" />
          </div>
          <div class="img-thumbs" v-if="sliderImages.length">
            <div
              v-for="(img, idx) in sliderImages"
              :key="idx"
              class="thumb"
              :class="{ active: currentImg === img }"
              @click="currentImg = img"
            >
              <img :src="img" alt="" />
            </div>
          </div>
        </div>

        <div class="detail-info">
          <h1 class="detail-name">商品详情</h1>
          <h2 class="detail-subname">{{ product.storeName }}</h2>
          <p class="detail-desc">{{ product.storeInfo || '精选好物 品质之选' }}</p>

          <div class="price-box">
            <div class="price-row">
              <span class="price-label">促销价</span>
              <span class="price main-price">{{ product.price }}</span>
              <span class="price-old" v-if="product.otPrice">{{ product.otPrice }}</span>
            </div>
            <div class="price-row price-vip" v-if="product.vipPrice">
              <span class="price-label">会员价</span>
              <span class="price">{{ product.vipPrice }}</span>
            </div>
          </div>

          <div class="meta-list">
            <div class="meta-item">
              <span class="meta-label">销量</span>
              <span class="meta-value">{{ product.sales || 0 }} 件</span>
            </div>
            <div class="meta-item">
              <span class="meta-label">库存</span>
              <span class="meta-value">{{ product.stock || 0 }} 件</span>
            </div>
            <div class="meta-item">
              <span class="meta-label">单位</span>
              <span class="meta-value">{{ product.unitName || '件' }}</span>
            </div>
          </div>

          <!-- 数量选择 -->
          <div class="buy-row">
            <span class="buy-label">数量</span>
            <div class="num-control">
              <button class="num-btn" @click="changeNum(-1)">-</button>
              <input v-model.number="num" type="number" class="num-input" min="1" />
              <button class="num-btn" @click="changeNum(1)">+</button>
            </div>
          </div>

          <!-- 操作按钮 -->
          <div class="action-row">
            <button class="btn btn-cart" @click="handleAddCart">加入购物车</button>
            <button class="btn btn-buy" @click="handleBuyNow">立即购买</button>
            <button
              class="btn btn-collect"
              :class="{ collected: isCollected }"
              @click="handleCollect"
            >
              {{ isCollected ? '已收藏' : '收藏' }}
            </button>
          </div>
        </div>
      </div>

    </template>

    <div v-else class="empty">
      <div class="empty-icon">😱</div>
      <p>商品不存在或已下架</p>
      <router-link to="/products" class="btn" style="margin-top: 16px">
        去逛逛其他商品
      </router-link>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, watch } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { getProductDetail } from '@/api/product'
import { addToCart } from '@/api/cart'
import { addCollect } from '@/api/user'
import { useStore } from '@/store'

const route = useRoute()
const router = useRouter()
const { isLogin, state } = useStore()

const loading = ref(true)
const product = ref(null)
const num = ref(1)
const currentImg = ref('')
const isCollected = ref(false)

const sliderImages = computed(() => {
  if (!product.value) return []
  const slider = product.value.sliderImage
  if (!slider) return product.value.image ? [product.value.image] : []
  if (Array.isArray(slider)) return slider
  try {
    return JSON.parse(slider)
  } catch {
    return slider.split(',').filter(Boolean)
  }
})

function loadDetail() {
  const id = route.params.id
  loading.value = true
  getProductDetail(id)
    .then(res => {
      const data = res.data || {}
      // 兼容 product 直接返回 / productInfo 嵌套
      product.value = data.productInfo || data.product || data
      currentImg.value = product.value.image || ''
    })
    .catch(() => {
      product.value = null
    })
    .finally(() => {
      loading.value = false
    })
}

function changeNum(delta) {
  const next = num.value + delta
  if (next < 1) return
  if (product.value && next > (product.value.stock || 999)) return
  num.value = next
}

function requireLogin() {
  if (!isLogin.value) {
    if (confirm('请先登录后再操作')) {
      router.push('/login')
    }
    return false
  }
  return true
}

function handleAddCart() {
  if (!requireLogin()) return
  const uid = state.userInfo?.uid || state.userInfo?.id
  if (!uid) {
    alert('用户信息异常，请重新登录')
    return
  }
  addToCart({
    uid,
    productId: product.value.id,
    cartNum: num.value,
    skuId: product.value.skuId || product.value.id
  })
    .then(() => {
      alert('已加入购物车')
    })
    .catch(() => {})
}

function handleBuyNow() {
  if (!requireLogin()) return
  handleAddCart()
  setTimeout(() => router.push('/cart'), 300)
}

function handleCollect() {
  if (!requireLogin()) return
  const uid = state.userInfo?.uid || state.userInfo?.id
  addCollect({ uid, productId: product.value.id })
    .then(() => {
      isCollected.value = !isCollected.value
      alert(isCollected.value ? '收藏成功' : '已取消收藏')
    })
    .catch(() => {})
}

watch(() => route.params.id, loadDetail, { immediate: true })
</script>

<style scoped>
.product-detail {
  padding-top: 20px;
}

.detail-main {
  display: grid;
  grid-template-columns: 420px 1fr;
  gap: 32px;
  padding: 24px;
  margin-bottom: 20px;
}

.detail-imgs {
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.main-img {
  width: 420px;
  height: 420px;
  border: 1px solid var(--border);
  border-radius: var(--radius);
  overflow: hidden;
  background: var(--bg);
}

.main-img img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.img-thumbs {
  display: flex;
  gap: 8px;
  flex-wrap: wrap;
}

.thumb {
  width: 64px;
  height: 64px;
  border: 2px solid transparent;
  border-radius: 4px;
  overflow: hidden;
  cursor: pointer;
  transition: border-color 0.2s;
}

.thumb img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.thumb.active,
.thumb:hover {
  border-color: var(--primary);
}

.detail-info {
  display: flex;
  flex-direction: column;
}

.detail-name {
  font-size: 24px;
  font-weight: 700;
  margin-bottom: 4px;
  line-height: 1.4;
  color: var(--primary);
}

.detail-subname {
  font-size: 18px;
  font-weight: 600;
  margin-bottom: 8px;
  line-height: 1.4;
}

.detail-desc {
  color: var(--text-lighter);
  font-size: 14px;
  margin-bottom: 20px;
}

.price-box {
  background: linear-gradient(90deg, #fff5f3, #fff);
  border-radius: var(--radius);
  padding: 18px 20px;
  margin-bottom: 20px;
}

.price-row {
  display: flex;
  align-items: baseline;
  gap: 12px;
  margin-bottom: 8px;
}

.price-row:last-child {
  margin-bottom: 0;
}

.price-label {
  font-size: 13px;
  color: var(--text-lighter);
}

.main-price {
  font-size: 32px;
  font-weight: 700;
}

.price-vip .price {
  font-size: 18px;
}

.meta-list {
  display: flex;
  gap: 40px;
  padding: 16px 0;
  border-top: 1px dashed var(--border);
  border-bottom: 1px dashed var(--border);
  margin-bottom: 20px;
}

.meta-item {
  display: flex;
  flex-direction: column;
  gap: 4px;
}

.meta-label {
  font-size: 12px;
  color: var(--text-lighter);
}

.meta-value {
  font-size: 15px;
  color: var(--text-main);
  font-weight: 500;
}

.buy-row {
  display: flex;
  align-items: center;
  gap: 16px;
  margin-bottom: 24px;
}

.buy-label {
  font-size: 14px;
  color: var(--text-light);
}

.num-control {
  display: flex;
  align-items: center;
  border: 1px solid var(--border);
  border-radius: 4px;
  overflow: hidden;
}

.num-btn {
  width: 32px;
  height: 32px;
  background: var(--bg);
  font-size: 16px;
  color: var(--text-light);
}

.num-btn:hover {
  background: var(--primary-light);
  color: var(--primary);
}

.num-input {
  width: 50px;
  height: 32px;
  border: none;
  border-left: 1px solid var(--border);
  border-right: 1px solid var(--border);
  text-align: center;
  font-size: 14px;
}

.action-row {
  display: flex;
  gap: 12px;
  margin-top: auto;
}

.btn-cart {
  background: var(--orange);
  padding: 12px 32px;
  font-size: 15px;
}

.btn-cart:hover {
  background: #e96b00;
}

.btn-buy {
  background: var(--primary);
  padding: 12px 32px;
  font-size: 15px;
}

.btn-buy:hover {
  background: var(--primary-dark);
}

.btn-collect {
  background: var(--white);
  color: var(--primary);
  border: 1px solid var(--primary);
  padding: 12px 20px;
  font-size: 15px;
}

.btn-collect:hover {
  background: var(--primary-light);
}

.btn-collect.collected {
  background: var(--primary-light);
  color: var(--primary);
}

.detail-content {
  overflow: hidden;
}

.content-tabs {
  border-bottom: 1px solid var(--border);
  padding: 0 24px;
}

.tab {
  display: inline-block;
  padding: 16px 0;
  margin-right: 32px;
  font-size: 16px;
  color: var(--text-light);
  border-bottom: 2px solid transparent;
  cursor: pointer;
}

.tab.active {
  color: var(--primary);
  border-bottom-color: var(--primary);
  font-weight: 600;
}

.content-body {
  padding: 24px;
  min-height: 200px;
}

.rich-text {
  line-height: 1.8;
  color: var(--text-main);
}

.rich-text :deep(img) {
  max-width: 100%;
  margin: 12px 0;
}

.content-empty {
  text-align: center;
  color: var(--text-lighter);
}

.content-list {
  margin-top: 16px;
  text-align: left;
  display: inline-block;
}

.content-list li {
  padding: 6px 0;
  font-size: 14px;
  color: var(--text-light);
}
</style>
