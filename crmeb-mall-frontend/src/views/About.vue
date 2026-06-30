<template>
  <div class="container about-page">
    <div class="card about-card">
      <h1 class="about-title">关于我们</h1>

      <section class="about-section">
        <h2 class="section-title">项目简介</h2>
        <p class="section-text">
          本项目是郑州工程技术学院23级软件工程1班的结课项目，由小组成员共同完成。
          项目采用前后端分离架构，涵盖商城前端、管理后台、后端服务、RAG 智能客服等模块，
          使用 Docker 进行容器化部署，实现了商品管理、订单管理、用户管理、营销活动等核心功能。
        </p>
      </section>

      <section class="about-section">
        <h2 class="section-title">小组成员</h2>
        <ul class="member-list">
          <li>贺嘉杰</li>
          <li>刘帅杰</li>
          <li>宋佳玉</li>
          <li>李源晞</li>
          <li>胡佳乐</li>
          <li>程广栋</li>
        </ul>
      </section>

      <section class="about-section">
        <h2 class="section-title">班级信息</h2>
        <p class="section-text">郑州工程技术学院 23 级软件工程 1 班</p>
      </section>

      <section class="about-section">
        <h2 class="section-title">技术栈</h2>
        <ul class="tech-list">
          <li>前端：Vue 3 + Vite + Element Plus</li>
          <li>后端：Spring Boot 3.5.5 + MyBatis-Plus + MySQL 8.0</li>
          <li>智能客服：Python FastAPI + RAG</li>
          <li>部署：Docker + Docker Compose</li>
          <li>缓存：Redis 7</li>
        </ul>
      </section>
    </div>
  </div>
</template>

<script setup>
// 关于我们页面，无需逻辑
</script>

<style scoped>
.about-page {
  padding-top: 24px;
  padding-bottom: 40px;
}

.about-card {
  max-width: 880px;
  margin: 0 auto;
  padding: 40px 48px;
}

.about-title {
  font-size: 28px;
  font-weight: 700;
  color: var(--primary);
  margin-bottom: 28px;
  padding-bottom: 16px;
  border-bottom: 2px solid var(--primary-light);
}

.about-section {
  margin-bottom: 28px;
}

.section-title {
  font-size: 18px;
  font-weight: 600;
  color: var(--text-main);
  margin-bottom: 12px;
  padding-left: 10px;
  border-left: 4px solid var(--primary);
}

.section-text {
  font-size: 15px;
  line-height: 1.8;
  color: var(--text-light);
}

.member-list,
.tech-list {
  list-style: none;
  padding: 0;
  margin: 0;
}

.member-list {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 10px 16px;
}

.member-list li,
.tech-list li {
  font-size: 15px;
  color: var(--text-light);
  padding: 6px 12px;
  background: var(--bg);
  border-radius: 6px;
}

.tech-list li {
  margin-bottom: 8px;
}
</style>
