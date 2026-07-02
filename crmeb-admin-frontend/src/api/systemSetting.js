import request from '@/utils/request';

/**
 * 图片上传
 */
export function fileImageApi(params) {
  return request({
    url: '/admin/system/attachment/upload',
    method: 'post',
    data: params,
  });
}

/**
 * 文件上传
 */
export function fileFileApi(params) {
  return request({
    url: '/admin/system/attachment/file/upload',
    method: 'post',
    data: params,
  });
}

/**
 * 附件列表
 */
export function fileListApi(params) {
  return request({
    url: '/admin/system/attachment/list',
    method: 'get',
    params,
  });
}

/**
 * 附件删除
 */
export function fileDeleteApi(params) {
  return request({
    url: '/admin/system/attachment/delete',
    method: 'get',
    params,
  });
}

/**
 * 附件移动
 */
export function attachmentMoveApi(data) {
  return request({
    url: '/admin/system/attachment/move',
    method: 'post',
    data,
  });
}
