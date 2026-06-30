<template>
  <div class="auth-page">
    <div class="auth-box card">
      <h1 class="auth-title">用户注册</h1>
      <p class="auth-subtitle">创建账号，开启购物之旅</p>

      <form class="auth-form" @submit.prevent="handleRegister">
        <div class="form-item">
          <label class="form-label">账号</label>
          <input
            v-model="form.account"
            type="text"
            class="form-input"
            placeholder="请输入账号"
            required
          />
        </div>
        <div class="form-item">
          <label class="form-label">密码</label>
          <input
            v-model="form.pwd"
            type="password"
            class="form-input"
            placeholder="请输入密码（至少6位）"
            required
          />
        </div>
        <div class="form-item">
          <label class="form-label">确认密码</label>
          <input
            v-model="form.confirmPwd"
            type="password"
            class="form-input"
            placeholder="请再次输入密码"
            required
          />
        </div>

        <button type="submit" class="btn btn-block auth-submit" :disabled="loading">
          {{ loading ? '注册中...' : '注 册' }}
        </button>
      </form>

      <div class="auth-foot">
        已有账号？
        <router-link to="/login" class="link">立即登录</router-link>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref } from 'vue'
import { useRouter } from 'vue-router'
import { register } from '@/api/user'

const router = useRouter()
const loading = ref(false)
const form = ref({
  account: '',
  pwd: '',
  confirmPwd: ''
})

function handleRegister() {
  if (!form.value.account || !form.value.pwd) {
    alert('请输入账号和密码')
    return
  }
  if (form.value.pwd.length < 6) {
    alert('密码长度至少6位')
    return
  }
  if (form.value.pwd !== form.value.confirmPwd) {
    alert('两次输入的密码不一致')
    return
  }
  loading.value = true
  register({ account: form.value.account, pwd: form.value.pwd })
    .then(() => {
      alert('注册成功，请登录')
      router.push('/login')
    })
    .catch(() => {})
    .finally(() => {
      loading.value = false
    })
}
</script>

<style scoped>
.auth-page {
  min-height: 70vh;
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 40px 20px;
  background: linear-gradient(135deg, #fff5f3 0%, #f5f5f5 100%);
}

.auth-box {
  width: 100%;
  max-width: 420px;
  padding: 40px 36px;
}

.auth-title {
  font-size: 26px;
  font-weight: 700;
  text-align: center;
  margin-bottom: 8px;
}

.auth-subtitle {
  text-align: center;
  color: var(--text-lighter);
  font-size: 14px;
  margin-bottom: 32px;
}

.auth-form {
  display: flex;
  flex-direction: column;
  gap: 18px;
}

.form-item {
  display: flex;
  flex-direction: column;
  gap: 6px;
}

.form-label {
  font-size: 14px;
  color: var(--text-light);
}

.form-input {
  height: 44px;
  padding: 0 14px;
  border: 1px solid var(--border);
  border-radius: 6px;
  font-size: 14px;
  transition: border-color 0.2s;
}

.form-input:focus {
  border-color: var(--primary);
}

.auth-submit {
  margin-top: 8px;
}

.auth-submit:disabled {
  opacity: 0.6;
  cursor: not-allowed;
}

.auth-foot {
  text-align: center;
  margin-top: 24px;
  font-size: 14px;
  color: var(--text-light);
}

.link {
  color: var(--primary);
}
</style>
