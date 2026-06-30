import request from './request'

// 订单列表
export function getOrderList(uid) {
  return request.get('/order/list', { params: { uid } })
}

// 订单详情
export function getOrderDetail(orderId) {
  return request.get('/order/detail/' + orderId)
}

// 创建订单
export function createOrder(data) {
  return request.post('/order/create', data)
}

// 支付订单
export function payOrder(orderId) {
  return request.post('/pay/' + orderId)
}
