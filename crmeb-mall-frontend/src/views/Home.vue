<template>
  <div class="home">
    <!-- 轮播图区域 -->
    <section class="banner-section">
      <div class="container banner-wrap">
        <div class="banner-main card">
          <div
            v-if="bannerList.length"
            class="banner-slider"
            @mouseenter="pauseSlide"
            @mouseleave="resumeSlide"
          >
            <transition name="fade" mode="out-in">
              <a
                :key="currentIndex"
                :href="bannerList[currentIndex]?.link || 'javascript:;'"
                class="banner-slide"
              >
                <img :src="bannerList[currentIndex]?.img || bannerList[currentIndex]?.pic" alt="banner" />
              </a>
            </transition>
            <div class="banner-dots">
              <span
                v-for="(item, idx) in bannerList"
                :key="idx"
                class="dot"
                :class="{ active: idx === currentIndex }"
                @click="currentIndex = idx"
              ></span>
            </div>
          </div>
          <div v-else class="banner-default">
            <div class="banner-default-text">
              <h2>欢迎来到 CRMEB 商城</h2>
              <p>品质好物 · 极致体验</p>
            </div>
          </div>
        </div>
        <div class="banner-side">
          <router-link to="/seckill" class="side-card side-seckill">
            <div class="side-title">限时秒杀</div>
            <div class="side-desc">超低价格 抢先购</div>
            <div class="side-go">立即抢购 ›</div>
          </router-link>
          <router-link to="/combination" class="side-card side-group">
            <div class="side-title">拼团专区</div>
            <div class="side-desc">人越多 越便宜</div>
            <div class="side-go">去拼团 ›</div>
          </router-link>
        </div>
      </div>
    </section>

    <!-- 商品导航 -->
    <section class="container">
      <div class="cate-nav card">
        <router-link
          v-for="(item, idx) in categoryList"
          :key="idx"
          :to="{ path: '/products', query: { cid: item.id } }"
          class="cate-item"
        >
          <span class="cate-icon">{{ idx + 1 }}</span>
          <span class="cate-name">{{ item.name || item.cateName || '分类' }}</span>
        </router-link>
        <router-link to="/products" class="cate-item">
          <span class="cate-icon cate-more">›</span>
          <span class="cate-name">全部分类</span>
        </router-link>
      </div>
    </section>

    <!-- 活动入口 -->
    <section class="container">
      <div class="activity-entry">
        <router-link to="/seckill" class="activity-card activity-seckill">
          <div class="activity-icon">⚡</div>
          <div class="activity-info">
            <div class="activity-name">秒杀活动</div>
            <div class="activity-tip">限时抢购</div>
          </div>
        </router-link>
        <router-link to="/combination" class="activity-card activity-comb">
          <div class="activity-icon">👥</div>
          <div class="activity-info">
            <div class="activity-name">拼团活动</div>
            <div class="activity-tip">人多为王</div>
          </div>
        </router-link>
        <router-link to="/bargain" class="activity-card activity-bargain">
          <div class="activity-icon">✂</div>
          <div class="activity-info">
            <div class="activity-name">砍价活动</div>
            <div class="activity-tip">砍到心动</div>
          </div>
        </router-link>
      </div>
    </section>

    <!-- 热门商品列表 -->
    <section class="container">
      <div class="section-header">
        <h2 class="section-title">热门商品</h2>
        <router-link to="/products" class="section-more">查看更多 ›</router-link>
      </div>

      <div v-if="loading" class="loading">加载中</div>
      <div v-else-if="hotProducts.length" class="grid">
        <div
          v-for="item in hotProducts"
          :key="item.id"
          class="product-card card"
          @click="goDetail(item.id)"
        >
          <div class="product-img">
            <img :src="item.image" :alt="item.storeName" />
          </div>
          <div class="product-info">
            <h3 class="product-name">{{ item.storeName }}</h3>
            <p class="product-desc">{{ item.storeInfo || '精选好物' }}</p>
            <div class="product-bottom">
              <span class="price">{{ item.price }}</span>
              <span class="price-old" v-if="item.otPrice">{{ item.otPrice }}</span>
              <span class="product-sales">已售{{ item.sales || 0 }}</span>
            </div>
          </div>
        </div>
      </div>
      <div v-else class="empty">
        <div class="empty-icon">🛍️</div>
        <p>暂无热门商品</p>
      </div>
    </section>
  </div>
</template>

<script setup>
import { ref, onMounted, onBeforeUnmount } from 'vue'
import { useRouter } from 'vue-router'
import { getIndexData } from '@/api'
import { getProducts } from '@/api/product'

const router = useRouter()

const loading = ref(true)
const bannerList = ref([])
const categoryList = ref([])
const hotProducts = ref([])
const currentIndex = ref(0)
let timer = null

function startSlide() {
  timer = setInterval(() => {
    if (bannerList.value.length > 1) {
      currentIndex.value = (currentIndex.value + 1) % bannerList.value.length
    }
  }, 4000)
}

function pauseSlide() {
  if (timer) clearInterval(timer)
}

function resumeSlide() {
  if (bannerList.value.length > 1) startSlide()
}

function goDetail(id) {
  router.push('/product/' + id)
}

function loadData() {
  loading.value = true
  // 同时加载首页数据和商品列表
  Promise.all([
    getIndexData(),
    getProducts({ page: 1, limit: 12 })
  ])
    .then(([indexRes, prodRes]) => {
      const data = indexRes.data || {}
      // 轮播图
      bannerList.value = data.banner || []
      // 导航菜单
      categoryList.value = data.menus || []
      // 商品列表
      const pd = prodRes.data || {}
      hotProducts.value = pd.records || pd.list || []
    })
    .catch(() => {
      bannerList.value = []
      hotProducts.value = []
    })
    .finally(() => {
      loading.value = false
      if (bannerList.value.length > 1) startSlide()
    })
}

onMounted(loadData)
onBeforeUnmount(pauseSlide)
</script>

<style scoped>
.home {
  padding-top: 20px;
}

/* 轮播图 */
.banner-section {
  margin-bottom: 24px;
}

.banner-wrap {
  display: grid;
  grid-template-columns: 2fr 1fr;
  gap: 16px;
}

.banner-main {
  height: 340px;
  overflow: hidden;
  position: relative;
}

.banner-slider {
  height: 100%;
  position: relative;
}

.banner-slide {
  display: block;
  width: 100%;
  height: 100%;
}

.banner-slide img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.banner-dots {
  position: absolute;
  bottom: 16px;
  left: 50%;
  transform: translateX(-50%);
  display: flex;
  gap: 8px;
  z-index: 2;
}

.dot {
  width: 10px;
  height: 10px;
  border-radius: 50%;
  background: rgba(255, 255, 255, 0.6);
  cursor: pointer;
  transition: all 0.2s;
}

.dot.active {
  background: var(--white);
  width: 24px;
  border-radius: 5px;
}

.banner-default {
  width: 100%;
  height: 100%;
  display: flex;
  align-items: center;
  justify-content: center;
  background: linear-gradient(135deg, #e93323 0%, #ff6b6b 100%);
  color: var(--white);
}

.banner-default-text h2 {
  font-size: 36px;
  margin-bottom: 12px;
}

.banner-default-text p {
  font-size: 18px;
  opacity: 0.9;
}

.banner-side {
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.side-card {
  flex: 1;
  border-radius: var(--radius);
  padding: 24px;
  color: var(--white);
  display: flex;
  flex-direction: column;
  justify-content: center;
  transition: transform 0.25s;
}

.side-card:hover {
  transform: translateY(-3px);
}

.side-seckill {
  background: linear-gradient(135deg, #ff7d00, #ff5722);
}

.side-group {
  background: linear-gradient(135deg, #e93323, #c41e1e);
}

.side-title {
  font-size: 22px;
  font-weight: 700;
  margin-bottom: 8px;
}

.side-desc {
  font-size: 14px;
  opacity: 0.9;
  margin-bottom: 12px;
}

.side-go {
  font-size: 14px;
  opacity: 0.85;
}

/* 分类导航 */
.cate-nav {
  display: flex;
  flex-wrap: wrap;
  padding: 24px;
  margin-bottom: 24px;
  gap: 16px 0;
}

.cate-item {
  width: 10%;
  text-align: center;
  padding: 8px;
  transition: color 0.2s;
}

.cate-item:hover {
  color: var(--primary);
}

.cate-icon {
  display: flex;
  align-items: center;
  justify-content: center;
  width: 48px;
  height: 48px;
  margin: 0 auto 8px;
  background: var(--primary-light);
  color: var(--primary);
  border-radius: 50%;
  font-weight: 700;
  font-size: 16px;
}

.cate-more {
  background: #f0f0f0;
  color: var(--text-light);
  font-size: 20px;
}

.cate-name {
  font-size: 13px;
  color: var(--text-main);
  display: block;
}

/* 活动入口 */
.activity-entry {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 16px;
  margin-bottom: 32px;
}

.activity-card {
  display: flex;
  align-items: center;
  gap: 16px;
  padding: 24px;
  border-radius: var(--radius);
  background: var(--white);
  box-shadow: var(--shadow);
  transition: all 0.25s;
}

.activity-card:hover {
  transform: translateY(-4px);
  box-shadow: var(--shadow-hover);
}

.activity-icon {
  font-size: 32px;
  width: 56px;
  height: 56px;
  display: flex;
  align-items: center;
  justify-content: center;
  border-radius: 50%;
  background: var(--primary-light);
}

.activity-seckill .activity-icon {
  background: #fff3e0;
}

.activity-comb .activity-icon {
  background: #ffeaea;
}

.activity-bargain .activity-icon {
  background: #e3f2fd;
}

.activity-name {
  font-size: 17px;
  font-weight: 600;
  margin-bottom: 4px;
}

.activity-tip {
  font-size: 13px;
  color: var(--text-lighter);
}

/* 区块标题 */
.section-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 20px;
  padding-bottom: 12px;
  border-bottom: 2px solid var(--primary);
}

.section-title {
  font-size: 22px;
  font-weight: 600;
  position: relative;
  padding-left: 14px;
}

.section-title::before {
  content: '';
  position: absolute;
  left: 0;
  top: 50%;
  transform: translateY(-50%);
  width: 4px;
  height: 22px;
  background: var(--primary);
  border-radius: 2px;
}

.section-more {
  font-size: 14px;
  color: var(--text-light);
}

.section-more:hover {
  color: var(--primary);
}

/* 商品卡片 */
.product-card {
  overflow: hidden;
  cursor: pointer;
  transition: all 0.25s;
}

.product-card:hover {
  transform: translateY(-4px);
  box-shadow: var(--shadow-hover);
}

.product-img {
  width: 100%;
  height: 220px;
  overflow: hidden;
  background: var(--bg);
}

.product-img img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  transition: transform 0.4s;
}

.product-card:hover .product-img img {
  transform: scale(1.06);
}

.product-info {
  padding: 12px 14px 16px;
}

.product-name {
  font-size: 15px;
  font-weight: 500;
  margin-bottom: 6px;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.product-desc {
  font-size: 12px;
  color: var(--text-lighter);
  margin-bottom: 10px;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.product-bottom {
  display: flex;
  align-items: baseline;
  gap: 4px;
}

.product-bottom .price {
  font-size: 18px;
}

.product-sales {
  margin-left: auto;
  font-size: 12px;
  color: var(--text-lighter);
}

/* 过渡动画 */
.fade-enter-active,
.fade-leave-active {
  transition: opacity 0.5s;
}

.fade-enter-from,
.fade-leave-to {
  opacity: 0;
}
</style>
