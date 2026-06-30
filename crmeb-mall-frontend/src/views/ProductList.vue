<template>
  <div class="container product-list-page">
    <div class="list-layout">
      <!-- 侧边分类筛选 -->
      <aside class="sidebar card">
        <div class="sidebar-block">
          <h3 class="sidebar-title">商品分类</h3>
          <ul class="cate-list">
            <li
              class="cate-li"
              :class="{ active: !selectedCid }"
              @click="selectCid(null)"
            >
              全部商品
            </li>
            <li
              v-for="item in categoryList"
              :key="item.id"
              class="cate-li"
              :class="{ active: selectedCid === item.id }"
              @click="selectCid(item.id)"
            >
              {{ item.name || item.cateName }}
            </li>
          </ul>
        </div>

        <div class="sidebar-block">
          <h3 class="sidebar-title">排序方式</h3>
          <ul class="sort-list">
            <li
              class="sort-li"
              :class="{ active: sortType === 'default' }"
              @click="changeSort('default')"
            >
              综合
            </li>
            <li
              class="sort-li"
              :class="{ active: sortType === 'sales' }"
              @click="changeSort('sales')"
            >
              销量 {{ salesOrder === 'desc' ? '↓' : '↑' }}
            </li>
            <li
              class="sort-li"
              :class="{ active: sortType === 'price' }"
              @click="changeSort('price')"
            >
              价格 {{ priceOrder === 'desc' ? '↓' : '↑' }}
            </li>
          </ul>
        </div>

        <div class="sidebar-block">
          <h3 class="sidebar-title">其他</h3>
          <label class="check-item">
            <input type="checkbox" v-model="isNew" /> 仅看新品
          </label>
        </div>
      </aside>

      <!-- 商品网格 -->
      <div class="list-main">
        <div class="list-header">
          <span class="result-count">
            共 <em>{{ total }}</em> 件商品
          </span>
          <form class="search-box" @submit.prevent="handleSearch">
            <input
              v-model="keyword"
              type="text"
              placeholder="搜索商品..."
              class="search-input"
            />
            <button type="submit" class="search-btn">搜索</button>
          </form>
        </div>

        <div v-if="loading" class="loading">加载中</div>

        <template v-else>
          <div v-if="products.length" class="grid grid-list">
            <div
              v-for="item in products"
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
            <div class="empty-icon">🔍</div>
            <p>没有找到相关商品</p>
          </div>

          <!-- 分页 -->
          <div v-if="totalPage > 1" class="pagination">
            <button
              class="page-btn"
              :disabled="page <= 1"
              @click="changePage(page - 1)"
            >
              上一页
            </button>
            <button
              v-for="p in pageList"
              :key="p"
              class="page-btn"
              :class="{ active: p === page }"
              @click="changePage(p)"
            >
              {{ p }}
            </button>
            <button
              class="page-btn"
              :disabled="page >= totalPage"
              @click="changePage(page + 1)"
            >
              下一页
            </button>
            <span class="page-info">{{ page }}/{{ totalPage }}页</span>
          </div>
        </template>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, watch, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { getProducts } from '@/api/product'
import { getIndexData } from '@/api'

const route = useRoute()
const router = useRouter()

const loading = ref(false)
const products = ref([])
const total = ref(0)
const totalPage = ref(0)
const page = ref(1)
const limit = ref(12)

const keyword = ref(route.query.keyword || '')
const selectedCid = ref(route.query.cid ? Number(route.query.cid) : null)
const sortType = ref('default')
const salesOrder = ref('desc')
const priceOrder = ref('desc')
const isNew = ref(false)

// 从后端获取分类数据
const categoryList = ref([])

function loadCategories() {
  getIndexData().then(res => {
    const data = res.data || {}
    categoryList.value = data.menus || data.category || []
  }).catch(() => {})
}

// 分页列表（最多显示7个）
const pageList = computed(() => {
  const arr = []
  const max = totalPage.value
  let start = Math.max(1, page.value - 3)
  let end = Math.min(max, start + 6)
  start = Math.max(1, end - 6)
  for (let i = start; i <= end; i++) arr.push(i)
  return arr
})

function loadProducts() {
  loading.value = true
  const params = {
    page: page.value,
    limit: limit.value
  }
  if (keyword.value) params.keywords = keyword.value
  if (selectedCid.value) params.cid = selectedCid.value
  if (isNew.value) params.news = 1
  if (sortType.value === 'sales') params.salesOrder = salesOrder.value
  if (sortType.value === 'price') params.priceOrder = priceOrder.value

  getProducts(params)
    .then(res => {
      const data = res.data || {}
      products.value = data.records || data.list || []
      total.value = data.total || 0
      totalPage.value = Math.ceil(data.total / limit.value) || 0
    })
    .catch(() => {
      products.value = []
      total.value = 0
    })
    .finally(() => {
      loading.value = false
    })
}

function selectCid(cid) {
  selectedCid.value = cid
  page.value = 1
  loadProducts()
}

function changeSort(type) {
  if (sortType.value === type) {
    // 切换升降序
    if (type === 'sales') salesOrder.value = salesOrder.value === 'desc' ? 'asc' : 'desc'
    if (type === 'price') priceOrder.value = priceOrder.value === 'desc' ? 'asc' : 'desc'
  } else {
    sortType.value = type
  }
  page.value = 1
  loadProducts()
}

function changePage(p) {
  if (p < 1 || p > totalPage.value || p === page.value) return
  page.value = p
  loadProducts()
  window.scrollTo({ top: 0, behavior: 'smooth' })
}

function handleSearch() {
  page.value = 1
  loadProducts()
}

function goDetail(id) {
  router.push('/product/' + id)
}

watch(() => route.query, (q) => {
  keyword.value = q.keyword || ''
  selectedCid.value = q.cid ? Number(q.cid) : null
  page.value = 1
  loadProducts()
})

watch(isNew, () => {
  page.value = 1
  loadProducts()
})

onMounted(() => {
  loadCategories()
  loadProducts()
})
</script>

<style scoped>
.product-list-page {
  padding-top: 20px;
}

.list-layout {
  display: grid;
  grid-template-columns: 220px 1fr;
  gap: 20px;
}

.sidebar {
  padding: 20px;
  height: fit-content;
  position: sticky;
  top: 84px;
}

.sidebar-block {
  padding-bottom: 20px;
  border-bottom: 1px solid var(--border);
  margin-bottom: 20px;
}

.sidebar-block:last-child {
  border-bottom: none;
  margin-bottom: 0;
  padding-bottom: 0;
}

.sidebar-title {
  font-size: 15px;
  font-weight: 600;
  margin-bottom: 12px;
  padding-left: 8px;
  border-left: 3px solid var(--primary);
}

.cate-list,
.sort-list {
  display: flex;
  flex-direction: column;
  gap: 4px;
}

.cate-li,
.sort-li {
  padding: 8px 12px;
  font-size: 14px;
  color: var(--text-light);
  cursor: pointer;
  border-radius: 4px;
  transition: all 0.2s;
}

.cate-li:hover,
.sort-li:hover {
  background: var(--primary-light);
  color: var(--primary);
}

.cate-li.active,
.sort-li.active {
  background: var(--primary);
  color: var(--white);
}

.check-item {
  display: flex;
  align-items: center;
  gap: 6px;
  font-size: 14px;
  color: var(--text-light);
  cursor: pointer;
}

.list-main {
  min-width: 0;
}

.list-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 16px;
}

.result-count {
  font-size: 14px;
  color: var(--text-light);
}

.result-count em {
  color: var(--primary);
  font-weight: 700;
  font-style: normal;
}

.search-box {
  display: flex;
  border: 1px solid var(--border);
  border-radius: 20px;
  overflow: hidden;
}

.search-box .search-input {
  width: 220px;
  padding: 8px 14px;
  border: none;
  font-size: 13px;
}

.search-box .search-btn {
  padding: 0 16px;
  background: var(--primary);
  color: var(--white);
  font-size: 13px;
}

.grid-list {
  grid-template-columns: repeat(4, 1fr);
}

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

/* 分页 */
.pagination {
  display: flex;
  justify-content: center;
  align-items: center;
  gap: 6px;
  margin-top: 32px;
}

.page-btn {
  min-width: 36px;
  height: 36px;
  padding: 0 10px;
  border: 1px solid var(--border);
  background: var(--white);
  color: var(--text-main);
  border-radius: 4px;
  font-size: 14px;
  transition: all 0.2s;
}

.page-btn:hover:not(:disabled) {
  border-color: var(--primary);
  color: var(--primary);
}

.page-btn.active {
  background: var(--primary);
  border-color: var(--primary);
  color: var(--white);
}

.page-btn:disabled {
  color: var(--text-lighter);
  cursor: not-allowed;
}

.page-info {
  margin-left: 12px;
  color: var(--text-lighter);
  font-size: 14px;
}
</style>
