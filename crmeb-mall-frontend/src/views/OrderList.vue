<template>
  <div class="container order-page">
    <h1 class="page-title">我的订单</h1>

    <!-- 订单状态筛选 -->
    <div class="status-tabs card">
      <span
        v-for="tab in statusTabs"
        :key="tab.value"
        class="status-tab"
        :class="{ active: currentStatus === tab.value }"
        @click="changeStatus(tab.value)"
      >
        {{ tab.label }}
      </span>
    </div>

    <div v-if="loading" class="loading">加载中</div>

    <template v-else>
      <div v-if="orderList.length" class="order-list">
        <div v-for="order in orderList" :key="order.orderId" class="order-card card">
          <!-- 订单头部 -->
          <div class="order-head">
            <span class="order-no">订单号：{{ order.orderId }}</span>
            <span class="order-status" :class="getStatusClass(order.status)">
              {{ getStatusText(order.status) }}
            </span>
          </div>

          <!-- 商品列表 -->
          <div class="order-goods">
            <div
              v-for="goods in (order.cartInfo || order.orderDetail || [])"
              :key="goods.id"
              class="goods-item"
              @click="goDetail(goods.productId || goods.id)"
            >
              <img
                :src="goods.productInfo?.image || goods.image"
                class="goods-img"
                alt=""
              />
              <div class="goods-info">
                <p class="goods-name">{{ goods.productInfo?.storeName || goods.name }}</p>
                <p class="goods-sku" v-if="goods.skuInfo?.sku">
                  {{ goods.skuInfo.sku }}
                </p>
              </div>
              <div class="goods-price">
                <span class="price">{{ goods.productInfo?.price || goods.price }}</span>
                <span class="goods-num">x{{ goods.cartNum || goods.num || 1 }}</span>
              </div>
            </div>
          </div>

          <!-- 订单底部 -->
          <div class="order-foot">
            <span class="order-time">{{ order.createTime || order.addTime || '' }}</span>
            <div class="order-amount">
              共 {{ getTotalCount(order) }} 件 合计：
              <span class="price order-total">{{ order.payPrice || order.totalPrice || 0 }}</span>
            </div>
            <button class="btn btn-outline order-detail-btn" @click="goOrderDetail(order.orderId)">
              查看详情
            </button>
            <button
              v-if="order.status === 0"
              class="btn btn-primary order-pay-btn"
              @click="handlePay(order.orderId)"
            >
              去支付
            </button>
          </div>
        </div>
      </div>

      <div v-else class="empty">
        <div class="empty-icon">📋</div>
        <p>暂无相关订单</p>
        <router-link to="/products" class="btn" style="margin-top: 16px">
          去购物
        </router-link>
      </div>
    </template>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { getOrderList, payOrder } from '@/api/order'
import { useStore } from '@/store'

const router = useRouter()
const { state } = useStore()

const loading = ref(false)
const orderList = ref([])
const currentStatus = ref(-1)

function handlePay(orderId) {
  payOrder(orderId)
    .then(() => {
      alert('支付成功！')
      loadOrders()
    })
    .catch(() => {
      alert('支付失败，请重试')
    })
}

const statusTabs = [
  { label: '全部', value: -1 },
  { label: '待付款', value: 0 },
  { label: '待发货', value: 1 },
  { label: '待收货', value: 2 },
  { label: '待评价', value: 3 },
  { label: '已完成', value: 4 }
]

function getStatusText(status) {
  const map = { 0: '待付款', 1: '待发货', 2: '待收货', 3: '待评价', 4: '已完成', 5: '已取消' }
  return map[status] || '未知'
}

function getStatusClass(status) {
  const map = {
    0: 'status-unpaid',
    1: 'status-unship',
    2: 'status-unreceive',
    3: 'status-comment',
    4: 'status-done',
    5: 'status-cancel'
  }
  return map[status] || ''
}

function getTotalCount(order) {
  const list = order.cartInfo || order.orderDetail || []
  return list.reduce((sum, g) => sum + Number(g.cartNum || g.num || 1), 0)
}

function changeStatus(status) {
  currentStatus.value = status
  loadOrders()
}

function goDetail(id) {
  if (id) router.push('/product/' + id)
}

function goOrderDetail(orderId) {
  router.push('/orders/' + orderId)
}

function loadOrders() {
  const uid = state.userInfo?.uid || state.userInfo?.id
  if (!uid) {
    loading.value = false
    return
  }
  loading.value = true
  getOrderList(uid)
    .then(res => {
      const data = res.data || {}
      const list = data.records || data.list || data || []
      let arr = Array.isArray(list) ? list : []
      // 前端过滤状态
      if (currentStatus.value !== -1) {
        arr = arr.filter(o => o.status === currentStatus.value)
      }
      orderList.value = arr
    })
    .catch(() => {
      orderList.value = []
    })
    .finally(() => {
      loading.value = false
    })
}

onMounted(loadOrders)
</script>

<style scoped>
.order-page {
  padding-top: 20px;
}

.page-title {
  font-size: 24px;
  font-weight: 600;
  margin-bottom: 20px;
}

.status-tabs {
  display: flex;
  gap: 8px;
  padding: 0 20px;
  margin-bottom: 20px;
}

.status-tab {
  padding: 14px 20px;
  font-size: 14px;
  color: var(--text-light);
  cursor: pointer;
  border-bottom: 2px solid transparent;
  transition: all 0.2s;
}

.status-tab:hover {
  color: var(--primary);
}

.status-tab.active {
  color: var(--primary);
  border-bottom-color: var(--primary);
  font-weight: 600;
}

.order-list {
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.order-card {
  padding: 0 20px;
}

.order-head {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 14px 0;
  border-bottom: 1px dashed var(--border);
}

.order-no {
  font-size: 13px;
  color: var(--text-light);
}

.order-status {
  font-size: 14px;
  font-weight: 600;
}

.status-unpaid {
  color: var(--orange);
}

.status-unship,
.status-unreceive,
.status-comment {
  color: var(--primary);
}

.status-done {
  color: #4caf50;
}

.status-cancel {
  color: var(--text-lighter);
}

.order-goods {
  padding: 16px 0;
}

.goods-item {
  display: grid;
  grid-template-columns: 80px 1fr 140px;
  gap: 16px;
  align-items: center;
  padding: 10px 0;
  cursor: pointer;
  transition: background 0.2s;
}

.goods-item:hover {
  background: var(--bg);
}

.goods-img {
  width: 80px;
  height: 80px;
  object-fit: cover;
  border-radius: 4px;
}

.goods-info {
  min-width: 0;
}

.goods-name {
  font-size: 14px;
  margin-bottom: 6px;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.goods-sku {
  font-size: 12px;
  color: var(--text-lighter);
}

.goods-price {
  text-align: right;
}

.goods-price .price {
  font-size: 15px;
  display: block;
}

.goods-num {
  font-size: 13px;
  color: var(--text-lighter);
}

.order-foot {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 14px 0;
  border-top: 1px solid var(--border);
}

.order-time {
  font-size: 12px;
  color: var(--text-lighter);
}

.order-amount {
  font-size: 14px;
  color: var(--text-light);
}

.order-total {
  font-size: 18px;
  font-weight: 700;
}

.order-detail-btn {
  padding: 6px 18px;
  font-size: 13px;
}

.order-pay-btn {
  padding: 6px 18px;
  font-size: 13px;
  margin-left: 8px;
}
</style>
