<template>
  <div class="container cart-page">
    <h1 class="page-title">购物车</h1>

    <div v-if="loading" class="loading">加载中</div>

    <template v-else>
      <div v-if="cartList.length" class="cart-wrap">
        <div class="cart-list card">
          <div class="cart-head">
            <label class="check-all">
              <input type="checkbox" v-model="allChecked" @change="toggleAll" />
              全选
            </label>
            <span class="col col-info">商品信息</span>
            <span class="col col-price">单价</span>
            <span class="col col-num">数量</span>
            <span class="col col-total">小计</span>
            <span class="col col-action">操作</span>
          </div>

          <div
            v-for="item in cartList"
            :key="item.id"
            class="cart-item"
            :class="{ checked: item.checked }"
          >
            <label class="check-item">
              <input type="checkbox" v-model="item.checked" />
            </label>
            <div class="col col-info">
              <img :src="item.productInfo?.image || getProductImage(item.productId)" :alt="item.productInfo?.storeName" class="item-img" />
              <div class="item-text">
                <h3 class="item-name">{{ item.productInfo?.storeName || '商品' }}</h3>
                <p class="item-sku" v-if="item.skuInfo?.sku">
                  规格：{{ item.skuInfo.sku }}
                </p>
              </div>
            </div>
            <div class="col col-price">
              <span class="price">{{ item.productInfo?.price || item.cartPrice || 0 }}</span>
            </div>
            <div class="col col-num">
              <div class="num-control">
                <button class="num-btn" @click="changeNum(item, -1)">-</button>
                <input
                  :value="item.cartNum"
                  type="number"
                  class="num-input"
                  min="1"
                  @input="item.cartNum = Number($event.target.value) || 1"
                />
                <button class="num-btn" @click="changeNum(item, 1)">+</button>
              </div>
            </div>
            <div class="col col-total">
              <span class="price subtotal">{{ getItemSubtotal(item) }}</span>
            </div>
            <div class="col col-action">
              <span class="del-btn" @click="removeItem(item)">删除</span>
            </div>
          </div>
        </div>

        <!-- 结算栏 -->
        <div class="cart-footer card">
          <div class="footer-left">
            <label class="check-all">
              <input type="checkbox" v-model="allChecked" @change="toggleAll" />
              全选
            </label>
            <span class="del-btn" @click="removeChecked">删除选中</span>
          </div>
          <div class="footer-right">
            <div class="total-info">
              <span>已选 <em>{{ checkedCount }}</em> 件</span>
              <span class="total-price-label">合计：</span>
              <span class="price total-price">{{ totalPrice }}</span>
            </div>
            <button class="btn btn-checkout" @click="handleCheckout">结算</button>
          </div>
        </div>
      </div>

      <div v-else class="empty cart-empty">
        <div class="empty-icon">🛒</div>
        <p>购物车空空如也</p>
        <router-link to="/products" class="btn" style="margin-top: 16px">
          去购物
        </router-link>
      </div>
    </template>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { getCartList, addToCart, deleteCart } from '@/api/cart'
import { createOrder } from '@/api/order'
import { useStore } from '@/store'

const router = useRouter()
const { state, setCartCount } = useStore()

const loading = ref(true)
const cartList = ref([])

// 14 张商品图片，按 productId 分配不同图片
const productImages = [
  'camping_tent.jpg', 'tent_combo.jpg', 'headphone.jpg',
  'headphone_seckill.jpg', 'headphone_seckill_1.jpg', 'headphone_combo.jpg',
  'air_fryer.jpg', 'air_fryer_seckill.jpg', 'beauty_device.jpg',
  'beauty_bargain.jpg', 'cookware_set.jpg', 'kids_toy.jpg',
  'milk_powder.jpg', 'storage_set.jpg'
]

function getProductImage(productId) {
  const idx = ((productId || 1) - 1) % productImages.length
  return '/products/' + productImages[idx]
}

const allChecked = computed({
  get: () => cartList.value.length > 0 && cartList.value.every(i => i.checked),
  set: () => {}
})

const checkedCount = computed(() =>
  cartList.value.filter(i => i.checked).reduce((sum, i) => sum + Number(i.cartNum || 0), 0)
)

const totalPrice = computed(() =>
  cartList.value
    .filter(i => i.checked)
    .reduce((sum, i) => {
      const price = Number(i.productInfo?.price || i.cartPrice || 0)
      return sum + price * Number(i.cartNum || 0)
    }, 0)
    .toFixed(2)
)

function getItemSubtotal(item) {
  const price = Number(item.productInfo?.price || item.cartPrice || 0)
  return (price * Number(item.cartNum || 0)).toFixed(2)
}

function toggleAll() {
  const next = !allChecked.value
  cartList.value.forEach(i => (i.checked = next))
}

function changeNum(item, delta) {
  const next = Number(item.cartNum) + delta
  if (next < 1) return
  item.cartNum = next
  updateCartCount()
}

function removeItem(item) {
  if (!confirm('确定删除该商品吗？')) return
  deleteCart(item.id).finally(() => {
    cartList.value = cartList.value.filter(i => i.id !== item.id)
    updateCartCount()
  })
}

function removeChecked() {
  const checked = cartList.value.filter(i => i.checked)
  if (!checked.length) {
    alert('请先选择要删除的商品')
    return
  }
  if (!confirm(`确定删除选中的 ${checked.length} 件商品吗？`)) return
  Promise.all(checked.map(i => deleteCart(i.id))).finally(() => {
    cartList.value = cartList.value.filter(i => !i.checked)
    updateCartCount()
  })
}

function updateCartCount() {
  const count = cartList.value.reduce((sum, i) => sum + Number(i.cartNum || 0), 0)
  setCartCount(count)
}

function handleCheckout() {
  const checked = cartList.value.filter(i => i.checked)
  if (!checked.length) {
    alert('请选择要结算的商品')
    return
  }
  const uid = state.userInfo?.uid || state.userInfo?.id
  if (!uid) {
    alert('请先登录')
    router.push('/login')
    return
  }
  const orderId = 'SO' + Date.now() + Math.random().toString(36).slice(2, 8)
  const cartId = checked.map(i => i.id).join(',')
  const totalNum = checked.reduce((sum, i) => sum + Number(i.cartNum || 0), 0)
  const payPrice = checked.reduce((sum, i) => {
    const price = Number(i.productInfo?.price || i.cartPrice || 0)
    return sum + price * Number(i.cartNum || 0)
  }, 0)

  createOrder({
    orderId: orderId,
    uid: uid,
    cartId: cartId,
    totalNum: totalNum,
    totalPrice: payPrice,
    payPrice: payPrice,
    realName: state.userInfo?.nickname || state.userInfo?.nikeName || state.userInfo?.account || '',
    userPhone: state.userInfo?.phone || '',
    status: 0,
    paid: false
  })
    .then(res => {
      alert('下单成功！订单号：' + orderId)
      // 清理已下单的购物车项
      Promise.all(checked.map(i => deleteCart(i.id))).finally(() => {
        cartList.value = cartList.value.filter(i => !i.checked)
        updateCartCount()
        router.push('/orders')
      })
    })
    .catch(() => {
      alert('下单失败，请重试')
    })
}

function loadCart() {
  const uid = state.userInfo?.uid || state.userInfo?.id
  if (!uid) {
    loading.value = false
    return
  }
  loading.value = true
  getCartList(uid)
    .then(res => {
      const data = res.data || {}
      const list = data.list || data.valid || data || []
      cartList.value = (Array.isArray(list) ? list : []).map(i => ({
        ...i,
        checked: true,
        cartNum: Number(i.cartNum || 1)
      }))
      updateCartCount()
    })
    .catch(() => {
      cartList.value = []
    })
    .finally(() => {
      loading.value = false
    })
}

onMounted(loadCart)
</script>

<style scoped>
.cart-page {
  padding-top: 20px;
}

.page-title {
  font-size: 24px;
  font-weight: 600;
  margin-bottom: 20px;
}

.cart-list {
  padding: 0 20px;
  margin-bottom: 16px;
}

.cart-head,
.cart-item {
  display: grid;
  grid-template-columns: 60px 1fr 120px 140px 120px 80px;
  align-items: center;
  gap: 12px;
}

.cart-head {
  padding: 14px 0;
  border-bottom: 1px solid var(--border);
  font-size: 13px;
  color: var(--text-lighter);
}

.cart-item {
  padding: 20px 0;
  border-bottom: 1px solid var(--border);
}

.cart-item:last-child {
  border-bottom: none;
}

.cart-item.checked {
  background: var(--primary-light);
}

.check-all,
.check-item {
  cursor: pointer;
  display: flex;
  align-items: center;
  gap: 6px;
  font-size: 14px;
  color: var(--text-light);
}

.col-info {
  display: flex;
  gap: 12px;
  align-items: center;
  min-width: 0;
}

.item-img {
  width: 80px;
  height: 80px;
  object-fit: cover;
  border-radius: 4px;
  flex-shrink: 0;
}

.item-text {
  min-width: 0;
}

.item-name {
  font-size: 14px;
  font-weight: 500;
  margin-bottom: 6px;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.item-sku {
  font-size: 12px;
  color: var(--text-lighter);
}

.col-price .price {
  font-size: 15px;
}

.col-total .subtotal {
  font-size: 16px;
}

.num-control {
  display: flex;
  align-items: center;
  border: 1px solid var(--border);
  border-radius: 4px;
  overflow: hidden;
  width: fit-content;
}

.num-btn {
  width: 28px;
  height: 28px;
  background: var(--bg);
  font-size: 16px;
  color: var(--text-light);
}

.num-btn:hover {
  background: var(--primary-light);
  color: var(--primary);
}

.num-input {
  width: 40px;
  height: 28px;
  border: none;
  border-left: 1px solid var(--border);
  border-right: 1px solid var(--border);
  text-align: center;
  font-size: 13px;
}

.del-btn {
  color: var(--text-lighter);
  font-size: 13px;
  cursor: pointer;
}

.del-btn:hover {
  color: var(--primary);
}

.cart-footer {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 16px 20px;
  position: sticky;
  bottom: 0;
}

.footer-left {
  display: flex;
  align-items: center;
  gap: 20px;
}

.footer-right {
  display: flex;
  align-items: center;
  gap: 20px;
}

.total-info {
  display: flex;
  align-items: baseline;
  gap: 8px;
  font-size: 14px;
  color: var(--text-light);
}

.total-info em {
  color: var(--primary);
  font-style: normal;
  font-weight: 700;
}

.total-price-label {
  margin-left: 8px;
}

.total-price {
  font-size: 24px;
  font-weight: 700;
}

.btn-checkout {
  padding: 12px 40px;
  font-size: 16px;
}

.cart-empty {
  padding: 100px 20px;
}
</style>
