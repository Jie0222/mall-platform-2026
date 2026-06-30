import request from './request'

// 购物车列表
export function getCartList(uid) {
  return request.get('/cart/list', { params: { uid } })
}

// 加入购物车
export function addToCart(data) {
  return request.post('/cart/save', data)
}

// 删除购物车
export function deleteCart(id) {
  return request.post('/cart/delete/' + id)
}

// 修改购物车数量
export function changeCartNum(id, cartNum) {
  return request.post('/cart/num', { id, cartNum })
}
