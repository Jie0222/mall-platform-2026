import { createApp } from 'vue';
import uploadFromComponent from './index.vue';
const uploadFrom = {};
uploadFrom.install = function (app, options) {
  const container = document.createElement('div');
  document.body.appendChild(container);
  const instance = createApp(uploadFromComponent);
  const vm = instance.mount(container);
  app.config.globalProperties.$modalUpload = function (callback, isMore, modelName, boolean) {
    vm.visible = true;
    vm.callback = callback;
    vm.isMore = isMore;
    vm.modelName = modelName;
    vm.booleanVal = boolean;
  };
};
export default uploadFrom;
