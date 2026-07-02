// +----------------------------------------------------------------------
// | CRMEB [ CRMEB赋能开发者，助力企业发展 ]
// +----------------------------------------------------------------------
// | Copyright (c) 2016~2025 https://www.crmeb.com All rights reserved.
// +----------------------------------------------------------------------
// | Licensed CRMEB并不是自由软件，未经许可不能去掉CRMEB相关版权
// +----------------------------------------------------------------------
// | Author: CRMEB Team <admin@crmeb.com>
// +----------------------------------------------------------------------

// 使用 Element Plus 替代不兼容 Vue3 的 vue-ydui
import { ElMessage, ElMessageBox, ElNotification, ElLoading } from 'element-plus';

const dialog = {
  confirm: (mes, obj = {}) => {
    return ElMessageBox.confirm(mes, '提示', {
      confirmButtonText: '确定',
      cancelButtonText: '取消',
      type: 'warning',
      ...obj,
    }).then(() => true).catch(() => false);
  },
  alert: (mes, obj = {}) => {
    return ElMessageBox.alert(mes, '提示', {
      confirmButtonText: '确定',
      ...obj,
    });
  },
  toast: (obj = {}) => {
    return ElMessage({
      message: obj.mes || '提示',
      duration: obj.timeout || 1500,
      type: obj.icon || 'info',
    });
  },
  notify: (obj = {}) => {
    return ElNotification({
      title: obj.title || '提示',
      message: obj.mes || '',
      duration: obj.timeout || 3000,
    });
  },
  loading: (obj = {}) => {
    const loadingInstance = ElLoading.service({
      text: obj.mes || '加载中...',
      background: 'rgba(0, 0, 0, 0.7)',
    });
    return loadingInstance;
  },
};

const icons = { error: '操作失败', success: '操作成功' };
Object.keys(icons).reduce((dialog, key) => {
  dialog[key] = (mes, obj = {}) => {
    return new Promise(function (resolve) {
      ElMessage({
        message: mes || icons[key],
        duration: 1000,
        type: key === 'success' ? 'success' : 'error',
        onClose: () => {
          resolve();
        },
        ...obj,
      });
    });
  };
  return dialog;
}, dialog);

dialog.message = (mes = '操作失败', obj = {}) => {
  return new Promise(function (resolve) {
    ElMessage({
      message: mes,
      duration: 1000,
      onClose: () => {
        resolve();
      },
      ...obj,
    });
  });
};

dialog.validateError = (...args) => {
  validatorDefaultCatch(...args);
};

export function validatorDefaultCatch(err, type = 'message') {
  console.log(err);
  return dialog[type](err.errors[0].message);
}

export default dialog;
