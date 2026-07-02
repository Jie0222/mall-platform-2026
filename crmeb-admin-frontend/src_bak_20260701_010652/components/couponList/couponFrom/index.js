import { createApp } from 'vue';
import couponFromComponent from './index.vue';
const couponFrom = {};
couponFrom.install = function (app, options) {
  const container = document.createElement('div');
  document.body.appendChild(container);
  const instance = createApp(couponFromComponent);
  const vm = instance.mount(container);
  app.config.globalProperties.$modalCoupon = function (handle, keyNum, coupons = [], callback, userIds = '', userType = '') {
    vm.visible = true;
    vm.handle = handle;
    vm.keyNum = keyNum;
    vm.coupons = coupons;
    vm.userIds = userIds;
    vm.callback = callback;
    vm.userType = userType;
  };
};
export default couponFrom;
