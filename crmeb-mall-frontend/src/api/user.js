import request from './request'

// 用户登录
export function login(data) {
  return request.post('/login', data)
}

// 用户注册
export function register(data) {
  return request.post('/register', data)
}

// 用户信息
export function getUserInfo(uid) {
  return request.get('/user', { params: { uid } })
}

// 收藏列表
export function getCollectList(uid) {
  return request.get('/collect/user', { params: { uid } })
}

// 添加收藏
export function addCollect(data) {
  return request.post('/collect/add', data)
}

// 删除收藏
export function deleteCollect(id) {
  return request.post('/collect/delete/' + id)
}
