import { reactive, computed } from 'vue'

// 简单的全局状态管理（基于 Vue3 reactive）
const state = reactive({
  token: localStorage.getItem('token') || '',
  userInfo: JSON.parse(localStorage.getItem('userInfo') || 'null'),
  cartCount: 0
})

export function useStore() {
  // 是否已登录
  const isLogin = computed(() => !!state.token)

  // 设置 token
  function setToken(token) {
    state.token = token
    if (token) {
      localStorage.setItem('token', token)
    } else {
      localStorage.removeItem('token')
    }
  }

  // 设置用户信息
  function setUserInfo(info) {
    state.userInfo = info
    if (info) {
      localStorage.setItem('userInfo', JSON.stringify(info))
    } else {
      localStorage.removeItem('userInfo')
    }
  }

  // 设置购物车数量
  function setCartCount(count) {
    state.cartCount = count || 0
  }

  // 退出登录
  function logout() {
    setToken('')
    setUserInfo(null)
    setCartCount(0)
  }

  return {
    state,
    isLogin,
    setToken,
    setUserInfo,
    setCartCount,
    logout
  }
}

export default { state, useStore }
