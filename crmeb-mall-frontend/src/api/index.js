import request from './request'

// 首页数据
export function getIndexData() {
  return request.get('/index')
}



// 城市数据
export function getCityList(parentId) {
  return request.get('/city/list/' + parentId)
}

// 优惠券列表
export function getCouponList(params) {
  return request.get('/coupon/list', { params })
}
