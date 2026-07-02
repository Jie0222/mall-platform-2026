import { createApp } from 'vue';
import goodListFromComponent from './index.vue';
const goodListFrom = {};
goodListFrom.install = function (app, options) {
  const container = document.createElement('div');
  document.body.appendChild(container);
  const instance = createApp(goodListFromComponent);
  const vm = instance.mount(container);
  app.config.globalProperties.$modalGoodList = function (callback, handleNum, row) {
    vm.visible = true;
    vm.callback = callback;
    vm.handleNum = handleNum;
    vm.checked = row;
  };
};
export default goodListFrom;
