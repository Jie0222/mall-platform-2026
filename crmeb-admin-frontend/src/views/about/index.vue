<template>
  <div class="about-container">
    <el-card class="about-card" shadow="hover">
      <template #header>
        <div class="card-header">
          <span class="header-title">关于我们</span>
        </div>
      </template>

      <div class="section">
        <h3 class="section-title">项目简介</h3>
        <p class="section-text">
          本项目是郑州工程技术学院23级软件工程1班的结课项目，由小组成员共同完成。
          项目采用前后端分离架构，涵盖商城前端、管理后台、后端服务、RAG 智能客服等模块，
          使用 Docker 进行容器化部署，实现了商品管理、订单管理、用户管理、营销活动等核心功能。
        </p>
      </div>

      <el-divider></el-divider>

      <div class="section">
        <h3 class="section-title">小组成员</h3>
        <div class="member-grid">
          <el-tag
            v-for="(name, index) in members"
            :key="index"
            class="member-tag"
            type="info"
            size="large"
            effect="plain"
          >
            {{ name }}
          </el-tag>
        </div>
      </div>

      <el-divider></el-divider>

      <div class="section">
        <h3 class="section-title">班级信息</h3>
        <p class="section-text">郑州工程技术学院 23 级软件工程 1 班</p>
      </div>

      <el-divider></el-divider>

      <div class="section">
        <h3 class="section-title">技术栈</h3>
        <ul class="tech-list">
          <li>前端：Vue 3 + Vite + Element Plus</li>
          <li>后端：Spring Boot 3.5.5 + MyBatis-Plus + MySQL 8.0</li>
          <li>智能客服：Python FastAPI + RAG</li>
          <li>部署：Docker + Docker Compose</li>
          <li>缓存：Redis 7</li>
        </ul>
      </div>
    </el-card>
  </div>
</template>

<script>
export default {
  name: 'About',
  data() {
    return {
      members: ['贺嘉杰', '刘帅杰', '宋佳玉', '李源晞', '胡佳乐', '程广栋'],
    };
  },
};
</script>

<style lang="scss" scoped>
.about-container {
  padding: 16px;
}

.about-card {
  max-width: 960px;
  margin: 0 auto;
}

.card-header {
  display: flex;
  align-items: center;
}

.header-title {
  font-size: 20px;
  font-weight: 600;
  color: #303133;
}

.section {
  margin-bottom: 8px;
}

.section-title {
  font-size: 16px;
  font-weight: 600;
  color: #303133;
  margin: 0 0 12px 0;
  padding-left: 10px;
  border-left: 4px solid var(--el-color-primary, #409eff);
}

.section-text {
  font-size: 14px;
  line-height: 1.8;
  color: #606266;
  margin: 0;
}

.member-grid {
  display: flex;
  flex-wrap: wrap;
  gap: 12px;
}

.member-tag {
  font-size: 14px;
  padding: 8px 18px;
  border-radius: 6px;
}

.tech-list {
  list-style: none;
  padding: 0;
  margin: 0;
}

.tech-list li {
  font-size: 14px;
  color: #606266;
  padding: 8px 12px;
  background: #f5f7fa;
  border-radius: 4px;
  margin-bottom: 8px;
}
</style>
