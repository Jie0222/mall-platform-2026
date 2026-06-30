<template>
  <div class="not-found">
    <div class="nf-content">
      <div class="nf-code">404</div>
      <p class="nf-text">抱歉，您访问的页面不存在</p>
      <router-link to="/" class="btn nf-btn">返回首页</router-link>
    </div>
  </div>
</template>

<script setup></script>

<style scoped>
.not-found {
  min-height: 60vh;
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 40px 20px;
}

.nf-content {
  text-align: center;
}

.nf-code {
  font-size: 120px;
  font-weight: 800;
  color: var(--primary);
  line-height: 1;
  text-shadow: 4px 4px 0 rgba(233, 51, 35, 0.1);
}

.nf-text {
  font-size: 18px;
  color: var(--text-light);
  margin: 20px 0 28px;
}

.nf-btn {
  padding: 12px 36px;
  font-size: 15px;
}
</style>
