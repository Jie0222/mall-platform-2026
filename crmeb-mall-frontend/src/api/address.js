import request from './request'

// 地址列表
export function getAddressList(uid) {
  return request.get('/address/list', { params: { uid } })
}

// 保存地址
export function saveAddress(data) {
  return request.post('/address/edit', data)
}

// 更新地址
export function updateAddress(data) {
  return request.post('/address/update', data)
}

// 删除地址
export function deleteAddress(id) {
  return request.post('/address/del', { id })
}

// 地址详情
export function getAddressDetail(id) {
  return request.get('/address/detail/' + id)
}
