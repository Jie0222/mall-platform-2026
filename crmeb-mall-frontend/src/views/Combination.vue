<template>
  <div class="container activity-page">
    <div class="activity-banner">
      <div class="banner-bg comb-bg"></div>
      <div class="banner-text">
        <h1>👥 拼团专区</h1>
        <p>人越多 越便宜 一起拼更划算</p>
      </div>
    </div>

    <div v-if="loading" class="loading">加载中</div>

    <template v-else>
      <div v-if="list.length" class="grid grid-list">
        <div
          v-for="item in list"
          :key="item.id"
          class="comb-card card"
          @click="goDetail(item.productId || item.id)"
        >
          <div class="comb-img">
            <img :src="item.image || item.productInfo?.image" :alt="item.title || item.name" />
            <span class="comb-tag">{{ item.people || 2 }}人团</span>
          </div>
          <div class="comb-info">
            <h3 class="comb-name">{{ item.title || item.name || item.productInfo?.storeName }}</h3>
            <div class="comb-price">
              <div class="price-group">
                <span class="price comb-price-now">{{ item.price }}</span>
                <span class="price-old" v-if="item.productInfo?.otPrice || item.otPrice">
                  {{ item.otPrice || item.productInfo?.otPrice }}
                </span>
              </div>
              <button class="btn comb-btn">发起拼团</button>
            </div>
            <div class="comb-meta">
              <span>{{ item.virtualSales || item.browsing || 0 }}人浏览</span>
              <span>{{ item.sales || 0 }}人已拼</span>
            </div>
          </div>
        </div>
      </div>

      <div v-else class="empty">
        <div class="empty-icon">🛒</div>
        <p>暂无拼团活动</p>
      </div>
    </template>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { getCombinationList } from '@/api/activity'

const router = useRouter()
const loading = ref(true)
const list = ref([])

function goDetail(id) {
  if (id) router.push('/product/' + id)
}

function loadData() {
  loading.value = true
  getCombinationList()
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

.comb-bg {
  background: linear-gradient(135deg, #e93323 0%, #ff5722 100%);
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

.comb-card {
  overflow: hidden;
  cursor: pointer;
  transition: all 0.25s;
}

.comb-card:hover {
  transform: translateY(-4px);
  box-shadow: var(--shadow-hover);
}

.comb-img {
  position: relative;
  width: 100%;
  height: 220px;
  overflow: hidden;
  background: var(--bg);
}

.comb-img img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  transition: transform 0.4s;
}

.comb-card:hover .comb-img img {
  transform: scale(1.06);
}

.comb-tag {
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

.comb-info {
  padding: 14px;
}

.comb-name {
  font-size: 15px;
  font-weight: 500;
  margin-bottom: 10px;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.comb-price {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 8px;
}

.price-group {
  display: flex;
  align-items: baseline;
  gap: 6px;
}

.comb-price-now {
  font-size: 22px;
}

.comb-btn {
  padding: 6px 16px;
  font-size: 13px;
}

.comb-meta {
  display: flex;
  justify-content: space-between;
  font-size: 12px;
  color: var(--text-lighter);
}
</style>
