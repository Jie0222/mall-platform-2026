<template>
  <footer class="footer">
    <div class="container footer-inner">
      <div class="footer-cols">
        <div class="footer-col">
          <h4>购物指南</h4>
          <span class="footer-link">购物流程</span>
          <span class="footer-link">会员介绍</span>
          <span class="footer-link">常见问题</span>
        </div>
        <div class="footer-col">
          <h4>配送方式</h4>
          <span class="footer-link">上门自提</span>
          <span class="footer-link">配送费用</span>
          <span class="footer-link">配送范围</span>
        </div>
        <div class="footer-col">
          <h4>支付方式</h4>
          <span class="footer-link">在线支付</span>
          <span class="footer-link">货到付款</span>
          <span class="footer-link">分期付款</span>
        </div>
        <div class="footer-col">
          <h4>售后服务</h4>
          <span class="footer-link">售后政策</span>
          <span class="footer-link">退款说明</span>
          <span class="footer-link">返修退换</span>
        </div>
      </div>
      <div class="footer-bottom">
        <p>© 2026 CRMEB 商城 版权所有</p>
        <p>本系统仅供学习交流使用</p>
      </div>
    </div>
  </footer>
</template>

<script setup></script>

<style scoped>
.footer {
  background: var(--white);
  border-top: 1px solid var(--border);
  margin-top: 40px;
  padding: 36px 0 20px;
}

.footer-cols {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 30px;
  padding-bottom: 24px;
  border-bottom: 1px solid var(--border);
}

.footer-col h4 {
  font-size: 14px;
  color: var(--text-main);
  margin-bottom: 12px;
}

.footer-col .footer-link,
.footer-col a,
.footer-col .router-link-active,
.footer-col .router-link-exact-active {
  display: block;
  font-size: 13px;
  color: var(--text-lighter);
  margin-bottom: 8px;
  transition: color 0.2s;
  text-decoration: none;
  cursor: default;
}

.footer-col .footer-link:hover,
.footer-col a:hover,
.footer-col .router-link-active:hover,
.footer-col .router-link-exact-active:hover {
  color: var(--primary);
}

.footer-bottom {
  text-align: center;
  padding-top: 20px;
  color: var(--text-lighter);
  font-size: 12px;
}

.footer-bottom p {
  margin-bottom: 4px;
}
</style>
