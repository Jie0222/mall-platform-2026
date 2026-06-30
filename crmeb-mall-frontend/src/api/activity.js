import request from './request'

// 秒杀列表（后端 /list/{timeId} 需场次参数，改用 /index 获取秒杀首页聚合数据）
export function getSeckillList() {
  return request.get('/seckill/index')
}

// 拼团列表
export function getCombinationList() {
  return request.get('/combination/list')
}

// 砍价列表
export function getBargainList() {
  return request.get('/bargain/list')
}

// 砍价详情
export function getBargainDetail(id) {
  return request.get('/bargain/detail/' + id)
}

// 发起砍价
export function startBargain(data) {
  return request.post('/bargain/start', data)
}

// 帮砍
export function helpBargain(data) {
  return request.post('/bargain/help', data)
}

// 获取用户砍价状态
export function getBargainUserStatus(bargainId, uid) {
  return request.get('/bargain/user/status', { params: { bargainId, uid } })
}
