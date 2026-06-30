import axios from 'axios'

const service = axios.create({
  baseURL: '/api/front',
  timeout: 10000
})

// 请求拦截器：自动携带 token
service.interceptors.request.use(
  config => {
    const token = localStorage.getItem('token')
    if (token) {
      config.headers['Authorization'] = 'Bearer ' + token
    }
    return config
  },
  error => Promise.reject(error)
)

// 简单的消息提示（替代 alert）
function showMessage(msg) {
  const el = document.createElement('div')
  el.textContent = msg || '错误'
  el.style.cssText = [
    'position:fixed',
    'top:20px',
    'left:50%',
    'transform:translateX(-50%)',
    'background:#e93323',
    'color:#fff',
    'padding:10px 24px',
    'border-radius:6px',
    'z-index:9999',
    'font-size:14px',
    'box-shadow:0 4px 12px rgba(233,51,35,0.3)'
  ].join(';')
  document.body.appendChild(el)
  setTimeout(() => el.remove(), 2500)
}

// 响应拦截器：统一处理业务码
service.interceptors.response.use(
  response => {
    const res = response.data
    if (res.code === 200) {
      return res
    }
    showMessage(res.message || '错误')
    // 401 未授权，清除 token 跳登录
    if (res.code === 401) {
      localStorage.removeItem('token')
      localStorage.removeItem('userInfo')
      setTimeout(() => {
        window.location.href = '/login'
      }, 800)
    }
    return Promise.reject(res)
  },
  error => {
    showMessage('请求失败: ' + error.message)
    return Promise.reject(error)
  }
)

export default service
