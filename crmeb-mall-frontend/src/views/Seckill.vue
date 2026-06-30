<template>
  <div class="container activity-page">
    <div class="activity-banner">
      <div class="banner-bg seckill-bg"></div>
      <div class="banner-text">
        <h1>⚡ 限时秒杀</h1>
        <p>超低价格 抢到就是赚到</p>
      </div>
      <!-- 倒计时 -->
      <div class="countdown" v-if="countdownText">
        <span class="cd-label">距结束</span>
        <span class="cd-time">{{ countdownText }}</span>
      </div>
    </div>

    <div v-if="loading" class="loading">加载中</div>

    <template v-else>
      <div v-if="list.length" class="grid grid-list">
        <div
          v-for="item in list"
          :key="item.id"
          class="seckill-card card"
          @click="goDetail(item.productId || item.id)"
        >
          <div class="seckill-img">
            <img :src="item.image || item.productInfo?.image" :alt="item.title || item.name" />
            <span class="seckill-tag">秒杀</span>
          </div>
          <div class="seckill-info">
            <h3 class="seckill-name">{{ item.title || item.name || item.productInfo?.storeName }}</h3>
            <div class="seckill-progress" v-if="item.stock || item.total">
              <div
                class="progress-bar"
                :style="{ width: getProgress(item) + '%' }"
              ></div>
              <span class="progress-text">已抢{{ getSales(item) }}%</span>
            </div>
            <div class="seckill-price">
              <div class="price-group">
                <span class="price seckill-price-now">{{ item.price }}</span>
                <span class="price-old" v-if="item.otPrice || item.price">
                  {{ item.otPrice || item.price }}
                </span>
              </div>
              <button class="btn seckill-btn">抢购</button>
            </div>
          </div>
        </div>
      </div>

      <div v-else class="empty">
        <div class="empty-icon">⏰</div>
        <p>暂无秒杀活动</p>
      </div>
    </template>
  </div>
</template>

<script setup>
import { ref, onMounted, onBeforeUnmount } from 'vue'
import { useRouter } from 'vue-router'
import { getSeckillList } from '@/api/activity'

const router = useRouter()
const loading = ref(true)
const list = ref([])
const countdownText = ref('')
let timer = null
// 默认结束时间为当天 24:00
const endTime = ref(new Date().setHours(23, 59, 59, 999))

function getSales(item) {
  const total = Number(item.total || item.stock || 100)
  const sales = Number(item.sales || 0)
  return total > 0 ? Math.min(99, Math.floor((sales / total) * 100)) : 0
}

function getProgress(item) {
  return Math.max(10, getSales(item))
}

function updateCountdown() {
  const now = Date.now()
  let diff = Math.max(0, Math.floor((endTime.value - now) / 1000))
  const h = String(Math.floor(diff / 3600)).padStart(2, '0')
  diff %= 3600
  const m = String(Math.floor(diff / 60)).padStart(2, '0')
  const s = String(diff % 60).padStart(2, '0')
  countdownText.value = `${h}:${m}:${s}`
  if (diff <= 0) {
    clearInterval(timer)
    countdownText.value = '已结束'
  }
}

function goDetail(id) {
  if (id) router.push('/product/' + id)
}

function loadData() {
  loading.value = true
  getSeckillList()
    .then(res => {
      const data = res.data || {}
      list.value = data.list || data.seckillList || data || []
      if (!Array.isArray(list.value)) list.value = []
    })
    .catch(() => {
      list.value = []
    })
    .finally(() => {
      loading.value = false
    })
}

onMounted(() => {
  loadData()
  updateCountdown()
  timer = setInterval(updateCountdown, 1000)
})

onBeforeUnmount(() => {
  if (timer) clearInterval(timer)
})
</script>

<style scoped>
.activity-page {
  padding-top: 20px;
}

.activity-banner {
  position: relative;
  height: 180px;
  border-radius: var(--radius);
  overflow: hidden;
  margin-bottom: 24px;
  display: flex;
  align-items: center;
  padding: 0 40px;
  color: var(--white);
}

.banner-bg {
  position: absolute;
  inset: 0;
  z-index: 0;
}

.seckill-bg {
  background: linear-gradient(135deg, #ff5722 0%, #e93323 100%);
}

.banner-text {
  position: relative;
  z-index: 1;
}

.banner-text h1 {
  font-size: 36px;
  margin-bottom: 8px;
}

.banner-text p {
  font-size: 16px;
  opacity: 0.95;
}

.countdown {
  position: relative;
  z-index: 1;
  margin-left: auto;
  background: rgba(0, 0, 0, 0.2);
  padding: 12px 20px;
  border-radius: var(--radius);
}

.cd-label {
  font-size: 13px;
  display: block;
  margin-bottom: 4px;
  opacity: 0.9;
}

.cd-time {
  font-size: 24px;
  font-weight: 700;
  letter-spacing: 2px;
  font-family: monospace;
}

.grid-list {
  grid-template-columns: repeat(3, 1fr);
}

.seckill-card {
  overflow: hidden;
  cursor: pointer;
  transition: all 0.25s;
}

.seckill-card:hover {
  transform: translateY(-4px);
  box-shadow: var(--shadow-hover);
}

.seckill-img {
  position: relative;
  width: 100%;
  height: 220px;
  overflow: hidden;
  background: var(--bg);
}

.seckill-img img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  transition: transform 0.4s;
}

.seckill-card:hover .seckill-img img {
  transform: scale(1.06);
}

.seckill-tag {
  position: absolute;
  top: 10px;
  left: 10px;
  padding: 3px 10px;
  background: var(--primary);
  color: var(--white);
  font-size: 12px;
  border-radius: 4px;
  font-weight: 600;
}

.seckill-info {
  padding: 14px;
}

.seckill-name {
  font-size: 15px;
  font-weight: 500;
  margin-bottom: 10px;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.seckill-progress {
  position: relative;
  height: 20px;
  background: #ffeae6;
  border-radius: 10px;
  overflow: hidden;
  margin-bottom: 12px;
}

.progress-bar {
  height: 100%;
  background: linear-gradient(90deg, #ff7d00, #e93323);
  border-radius: 10px;
  transition: width 0.5s;
}

.progress-text {
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  text-align: center;
  line-height: 20px;
  color: var(--white);
  font-size: 11px;
  font-weight: 600;
}

.seckill-price {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.price-group {
  display: flex;
  align-items: baseline;
  gap: 6px;
}

.seckill-price-now {
  font-size: 22px;
}

.seckill-btn {
  padding: 6px 20px;
  font-size: 14px;
  background: var(--orange);
}

.seckill-btn:hover {
  background: #e96b00;
}
</style>
