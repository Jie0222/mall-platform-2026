import request from '@/utils/request';

/**
 * 分类树
 */
export function treeCategroy(params) {
  return request({
    url: '/admin/category/tree',
    method: 'get',
    params,
  });
}

/**
 * 添加分类
 */
export function addCategroy(data) {
  return request({
    url: '/admin/category/add',
    method: 'post',
    data,
  });
}

/**
 * 分类详情
 */
export function infoCategroy(params) {
  return request({
    url: '/admin/category/info',
    method: 'get',
    params,
  });
}

/**
 * 更新分类
 */
export function updateCategroy(data) {
  return request({
    url: '/admin/category/update',
    method: 'post',
    data,
  });
}

/**
 * 删除分类
 */
export function deleteCategroy(params) {
  return request({
    url: '/admin/category/delete',
    method: 'get',
    params,
  });
}
