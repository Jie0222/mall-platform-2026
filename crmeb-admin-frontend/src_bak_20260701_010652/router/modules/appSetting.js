// 应用设置模块（仅保留网页端功能）
const appSettingRouter = {
  path: '/appSetting',
  redirect: '/dashboard',
  name: 'appSetting',
  meta: { title: '应用', icon: 'clipboard' },
  children: [],
};

export default appSettingRouter;
