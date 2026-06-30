<template>
  <div class="container activity-page">
    <div class="activity-banner">
      <div class="banner-bg bargain-bg"></div>
      <div class="banner-text">
        <h1>✂ 砍价专区</h1>
        <p>砍到心动价 邀好友帮砍</p>
      </div>
    </div>

    <div v-if="loading" class="loading">加载中</div>

    <template v-else>
      <div v-if="list.length" class="grid grid-list">
        <div
          v-for="item in list"
          :key="item.id"
          class="bargain-card card"
          @click="openDetail(item)"
        >
          <div class="bargain-img">
            <img :src="item.image || item.images" :alt="item.title" />
            <span class="bargain-tag">可砍价</span>
          </div>
          <div class="bargain-info">
            <h3 class="bargain-name">{{ item.title }}</h3>
            <div class="bargain-range" v-if="item.minPrice != null">
              <span class="range-label">砍至</span>
              <span class="price range-min">¥{{ item.minPrice }}</span>
              <span class="range-line">~</span>
              <span class="price-old">¥{{ item.price }}</span>
            </div>
            <div class="bargain-action">
              <span class="bargain-stat">{{ item.bargainNum || item.sales || 0 }}人参与</span>
              <button class="btn bargain-btn" @click.stop="openDetail(item)">去砍价</button>
            </div>
          </div>
        </div>
      </div>

      <div v-else class="empty">
        <div class="empty-icon">🛍️</div>
        <p>暂无砍价活动</p>
      </div>
    </template>

    <!-- 砍价详情弹窗 -->
    <div v-if="detailVisible" class="bargain-modal" @click.self="closeDetail">
      <div class="bargain-modal-box">
        <button class="modal-close" @click="closeDetail">×</button>

        <div class="modal-img">
          <img :src="current.image || current.images" :alt="current.title" />
        </div>

        <h2 class="modal-title">{{ current.title }}</h2>
        <p class="modal-info" v-if="current.info">{{ current.info }}</p>

        <div class="modal-price-box">
          <div class="modal-price-item">
            <span class="mp-label">原价</span>
            <span class="mp-value price-old">¥{{ current.price }}</span>
          </div>
          <div class="modal-price-item">
            <span class="mp-label">最低价</span>
            <span class="mp-value price main-price">¥{{ current.minPrice }}</span>
          </div>
          <div class="modal-price-item" v-if="bargainStarted">
            <span class="mp-label">当前价</span>
            <span class="mp-value price bargain-now">¥{{ currentPrice }}</span>
          </div>
        </div>

        <!-- 砍价进度条 -->
        <div class="progress-wrap" v-if="bargainStarted">
          <div class="progress-bar">
            <div class="progress-inner" :style="{ width: progressPercent + '%' }"></div>
          </div>
          <p class="progress-text">
            已砍 <span class="highlight">¥{{ cutAmount }}</span>，
            还差 <span class="highlight">¥{{ remainAmount }}</span> 砍至最低价
          </p>
        </div>

        <div class="modal-meta">
          <div class="meta-cell">
            <span class="mc-label">所需人数</span>
            <span class="mc-value">{{ current.peopleNum || 3 }} 人</span>
          </div>
          <div class="meta-cell">
            <span class="mc-label">库存</span>
            <span class="mc-value">{{ current.stock || 0 }} {{ current.unitName || '件' }}</span>
          </div>
          <div class="meta-cell">
            <span class="mc-label">已售</span>
            <span class="mc-value">{{ current.sales || 0 }} 件</span>
          </div>
        </div>

        <!-- 砍价日志 -->
        <div v-if="cutLogs.length" class="cut-logs">
          <div v-for="(log, idx) in cutLogs" :key="idx" class="cut-log">
            <span class="log-user">{{ log.user }}</span>
            <span class="log-action">帮砍</span>
            <span class="log-amount">¥{{ log.amount }}</span>
          </div>
        </div>

        <!-- 操作按钮 -->
        <div class="modal-actions">
          <button
            v-if="!bargainStarted"
            class="btn btn-primary modal-btn"
            @click="startBargain"
          >
            发起砍价
          </button>
          <button
            v-else-if="!bargainDone"
            class="btn btn-primary modal-btn"
            @click="inviteHelp"
          >
            邀请好友帮砍（{{ cutLogs.length }}/{{ current.peopleNum || 3 }}）
          </button>
          <div v-else class="bargain-success">
            <p class="success-tip">🎉 砍价成功！已砍至最低价</p>
            <button class="btn btn-primary modal-btn" @click="goBuyNow">立即下单</button>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { getBargainList, startBargain as startBargainApi, helpBargain as helpBargainApi, getBargainUserStatus } from '@/api/activity'
import { useStore } from '@/store'

const router = useRouter()
const { state } = useStore()
const loading = ref(true)
const list = ref([])

// 弹窗状态
const detailVisible = ref(false)
const current = ref({})
const bargainUser = ref(null)       // 后端返回的砍价用户记录
const helpList = ref([])            // 后端返回的帮砍记录列表
const detailLoading = ref(false)    // 详情加载中

// 从后端数据计算
const bargainStarted = computed(() => !!bargainUser.value)
const bargainDone = computed(() => bargainUser.value?.status === 2)
const currentPrice = computed(() => {
  if (!bargainUser.value || !current.value.price) return Number(current.value.price) || 0
  const price = Number(bargainUser.value.price) || Number(current.value.price)
  const cut = Number(bargainUser.value.bargainedPrice) || 0
  return Math.max(Number(current.value.minPrice) || 0, price - cut)
})

const totalCutAmount = computed(() => {
  const price = Number(current.value.price) || 0
  const min = Number(current.value.minPrice) || 0
  return Math.max(0, price - min)
})

const cutAmount = computed(() => {
  const price = Number(current.value.price) || 0
  return Math.max(0, price - currentPrice.value)
})

const remainAmount = computed(() => {
  return Math.max(0, currentPrice.value - (Number(current.value.minPrice) || 0))
})

const progressPercent = computed(() => {
  if (totalCutAmount.value <= 0) return 0
  const percent = (cutAmount.value / totalCutAmount.value) * 100
  return Math.min(100, Math.round(percent))
})

// 砍价日志（从后端帮砍记录生成）
const cutLogs = computed(() => {
  return helpList.value.map(h => ({
    user: h.isInitiator ? '我' : ('好友' + (h.uid || '未知')),
    amount: Number(h.cutPrice || 0).toFixed(2)
  }))
})

function openDetail(item) {
  current.value = { ...item }
  bargainUser.value = null
  helpList.value = []
  detailVisible.value = true
  loadUserBargainStatus(item.id)
}

function closeDetail() {
  detailVisible.value = false
}

// 加载用户砍价状态
function loadUserBargainStatus(bargainId) {
  const uid = state.userInfo?.uid || state.userInfo?.id
  if (!uid) return
  detailLoading.value = true
  getBargainUserStatus(bargainId, uid)
    .then(res => {
      const data = res.data || {}
      bargainUser.value = data.bargainUser || null
      helpList.value = data.helps || []
    })
    .catch(() => {
      bargainUser.value = null
      helpList.value = []
    })
    .finally(() => {
      detailLoading.value = false
    })
}

// 发起砍价
function startBargain() {
  const uid = state.userInfo?.uid || state.userInfo?.id
  if (!uid) {
    alert('请先登录')
    return
  }
  startBargainApi({ bargainId: current.value.id, uid })
    .then(res => {
      const data = res.data || {}
      bargainUser.value = data.bargainUser || null
      helpList.value = data.helps || []
    })
    .catch(() => {})
}

// 邀请好友帮砍
function inviteHelp() {
  const uid = state.userInfo?.uid || state.userInfo?.id
  if (!uid || !bargainUser.value) return
  helpBargainApi({ bargainUserId: bargainUser.value.id, uid })
    .then(res => {
      const data = res.data || {}
      bargainUser.value = data.bargainUser || bargainUser.value
      helpList.value = data.helps || helpList.value
    })
    .catch(() => {})
}

function goBuyNow() {
  const productId = current.value.productId || current.value.id
  closeDetail()
  if (productId) router.push('/product/' + productId)
}

function loadData() {
  loading.value = true
  getBargainList()
    .then(res => {
      const data = res.data || {}
      list.value = data.list || data || []
      if (!Array.isArray(list.value)) list.value = []
    })
    .catch(() => {
      list.value = []
    })
    .finally(() => {
      loading.value = false
    })
}

onMounted(loadData)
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

.bargain-bg {
  background: linear-gradient(135deg, #2196f3 0%, #1565c0 100%);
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

.grid-list {
  grid-template-columns: repeat(3, 1fr);
}

.bargain-card {
  overflow: hidden;
  cursor: pointer;
  transition: all 0.25s;
}

.bargain-card:hover {
  transform: translateY(-4px);
  box-shadow: var(--shadow-hover);
}

.bargain-img {
  position: relative;
  width: 100%;
  height: 220px;
  overflow: hidden;
  background: var(--bg);
}

.bargain-img img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  transition: transform 0.4s;
}

.bargain-card:hover .bargain-img img {
  transform: scale(1.06);
}

.bargain-tag {
  position: absolute;
  top: 10px;
  left: 10px;
  padding: 3px 10px;
  background: #2196f3;
  color: var(--white);
  font-size: 12px;
  border-radius: 4px;
  font-weight: 600;
}

.bargain-info {
  padding: 14px;
}

.bargain-name {
  font-size: 15px;
  font-weight: 500;
  margin-bottom: 10px;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.bargain-range {
  display: flex;
  align-items: baseline;
  gap: 6px;
  margin-bottom: 12px;
}

.range-label {
  font-size: 13px;
  color: var(--text-lighter);
}

.range-min {
  font-size: 22px;
}

.range-line {
  color: var(--text-lighter);
}

.bargain-action {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.bargain-stat {
  font-size: 12px;
  color: var(--text-lighter);
}

.bargain-btn {
  padding: 6px 20px;
  font-size: 13px;
  background: #2196f3;
}

.bargain-btn:hover {
  background: #1976d2;
}

/* 弹窗样式 */
.bargain-modal {
  position: fixed;
  inset: 0;
  background: rgba(0, 0, 0, 0.55);
  z-index: 1000;
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 20px;
}

.bargain-modal-box {
  position: relative;
  width: 100%;
  max-width: 460px;
  max-height: 90vh;
  overflow-y: auto;
  background: var(--white);
  border-radius: 12px;
  padding: 28px 24px;
  box-shadow: 0 12px 40px rgba(0, 0, 0, 0.2);
}

.modal-close {
  position: absolute;
  top: 12px;
  right: 14px;
  width: 32px;
  height: 32px;
  border: none;
  background: var(--bg);
  border-radius: 50%;
  font-size: 20px;
  color: var(--text-light);
  cursor: pointer;
  line-height: 1;
}

.modal-close:hover {
  background: var(--border);
}

.modal-img {
  width: 100%;
  height: 220px;
  border-radius: 8px;
  overflow: hidden;
  margin-bottom: 16px;
  background: var(--bg);
}

.modal-img img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.modal-title {
  font-size: 18px;
  font-weight: 600;
  margin-bottom: 8px;
  line-height: 1.4;
}

.modal-info {
  font-size: 13px;
  color: var(--text-light);
  margin-bottom: 16px;
  line-height: 1.6;
}

.modal-price-box {
  display: flex;
  justify-content: space-around;
  padding: 16px 0;
  border-top: 1px solid var(--border);
  border-bottom: 1px solid var(--border);
  margin-bottom: 16px;
}

.modal-price-item {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 6px;
}

.mp-label {
  font-size: 12px;
  color: var(--text-lighter);
}

.mp-value {
  font-size: 18px;
  font-weight: 600;
}

.bargain-now {
  color: #2196f3;
}

.progress-wrap {
  margin-bottom: 16px;
}

.progress-bar {
  height: 8px;
  background: var(--bg);
  border-radius: 4px;
  overflow: hidden;
  margin-bottom: 8px;
}

.progress-inner {
  height: 100%;
  background: linear-gradient(90deg, #2196f3 0%, #1976d2 100%);
  transition: width 0.4s ease;
}

.progress-text {
  font-size: 13px;
  color: var(--text-light);
  text-align: center;
}

.highlight {
  color: #2196f3;
  font-weight: 600;
}

.modal-meta {
  display: flex;
  justify-content: space-around;
  margin-bottom: 16px;
  padding: 12px 0;
  background: var(--bg);
  border-radius: 8px;
}

.meta-cell {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 4px;
}

.mc-label {
  font-size: 12px;
  color: var(--text-lighter);
}

.mc-value {
  font-size: 14px;
  font-weight: 500;
}

.cut-logs {
  max-height: 120px;
  overflow-y: auto;
  margin-bottom: 16px;
  padding: 8px 12px;
  background: #f8fbff;
  border-radius: 6px;
}

.cut-log {
  display: flex;
  align-items: center;
  gap: 8px;
  padding: 6px 0;
  border-bottom: 1px dashed var(--border);
  font-size: 13px;
}

.cut-log:last-child {
  border-bottom: none;
}

.log-user {
  color: var(--text);
  font-weight: 500;
}

.log-action {
  color: var(--text-lighter);
  font-size: 12px;
}

.log-amount {
  color: #2196f3;
  font-weight: 600;
  margin-left: auto;
}

.modal-actions {
  display: flex;
  justify-content: center;
  gap: 12px;
}

.modal-btn {
  min-width: 200px;
  background: #2196f3;
}

.modal-btn:hover {
  background: #1976d2;
}

.bargain-success {
  text-align: center;
  width: 100%;
}

.success-tip {
  color: #4caf50;
  font-weight: 600;
  margin-bottom: 12px;
  font-size: 15px;
}
</style>
