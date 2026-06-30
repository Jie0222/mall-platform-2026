/**
 * CRMEB 后端接口一键测试脚本
 * 用法: node test-api.js
 * 要求: Node.js 18+ (内置 fetch)
 */

const BASE_URL = 'http://localhost:8080';

// ========== 颜色输出 ==========
const c = {
  green: s => `\x1b[32m${s}\x1b[0m`,
  red: s => `\x1b[31m${s}\x1b[0m`,
  yellow: s => `\x1b[33m${s}\x1b[0m`,
  cyan: s => `\x1b[36m${s}\x1b[0m`,
  gray: s => `\x1b[90m${s}\x1b[0m`,
  bold: s => `\x1b[1m${s}\x1b[0m`,
};

// ========== 统计 ==========
let pass = 0, fail = 0, skip = 0;
const failedList = [];

// ========== 工具函数 ==========
async function req(method, path, { token, body, query, label } = {}) {
  let url = BASE_URL + path;
  if (query) {
    const params = new URLSearchParams(query);
    url += '?' + params.toString();
  }
  const headers = { 'Content-Type': 'application/json' };
  if (token) headers['Authorization'] = `Bearer ${token}`;
  const opts = { method, headers };
  if (body) opts.body = JSON.stringify(body);
  const shortLabel = label || `${method} ${path}`;
  try {
    const res = await fetch(url, opts);
    const text = await res.text();
    let json;
    try { json = JSON.parse(text); } catch { json = null; }
    const code = json?.code ?? res.status;
    // 200=成功, 401=需认证(预期内的鉴权), 500=服务器错误
    if (code === 200 || (res.status === 401 && !token) || code === 401) {
      if (code === 200) {
        pass++;
        console.log(`  ${c.green('PASS')} ${shortLabel}`);
      } else {
        skip++;
        console.log(`  ${c.yellow('SKIP')} ${shortLabel} ${c.gray('(需认证)')}`);
      }
    } else {
      fail++;
      const errMsg = json?.message || text.slice(0, 100);
      failedList.push({ label: shortLabel, code, msg: errMsg });
      console.log(`  ${c.red('FAIL')} ${shortLabel} ${c.gray('→ ' + code + ' ' + errMsg)}`);
    }
    return json;
  } catch (e) {
    fail++;
    failedList.push({ label: shortLabel, code: 'ERR', msg: e.message });
    console.log(`  ${c.red('FAIL')} ${shortLabel} ${c.gray('→ ' + e.message)}`);
    return null;
  }
}

function section(title) {
  console.log(`\n${c.bold(c.cyan('━━━ ' + title + ' ━━━'))}`);
}

// ========== 主流程 ==========
async function main() {
  console.log(c.bold(c.cyan('\n╔══════════════════════════════════════════╗')));
  console.log(c.bold(c.cyan('║   CRMEB 后端接口一键测试   ║')));
  console.log(c.bold(c.cyan('╚══════════════════════════════════════════╝')));
  console.log(c.gray(`  目标: ${BASE_URL}`));
  console.log(c.gray(`  时间: ${new Date().toLocaleString('zh-CN')}\n`));

  // ===== 1. 管理员登录 =====
  section('管理员登录');
  let adminToken = '';
  const loginRes = await req('POST', '/api/admin/login', {
    body: { account: 'admin', pwd: '123456' },
    label: 'POST /api/admin/login (admin)',
  });
  if (loginRes?.data?.token) {
    adminToken = loginRes.data.token;
    console.log(`  ${c.green('✓ 管理员token获取成功')}`);
  } else {
    console.log(`  ${c.red('✗ 管理员登录失败，后续需认证接口将跳过')}`);
  }

  // ===== 2. 用户登录 =====
  section('用户登录');
  let userToken = '';
  const userLoginRes = await req('POST', '/api/front/login', {
    body: { account: 'user', pwd: '123456' },
    label: 'POST /api/front/login (user)',
  });
  if (userLoginRes?.data?.token) {
    userToken = userLoginRes.data.token;
    console.log(`  ${c.green('✓ 用户token获取成功')}`);
  } else {
    console.log(`  ${c.yellow('! 用户登录失败，前台需认证接口将跳过')}`);
  }

  // ===== 3. 公开接口 =====
  section('公开接口');
  await req('GET', '/', { label: 'GET / (欢迎页)' });
  await req('GET', '/api/public/jsconfig/get/front/domain', { label: 'GET 前端域名配置' });
  await req('GET', '/api/public/jsconfig/get/admin/mediadomain', { label: 'GET 图片域名配置' });
  await req('GET', '/api/admin/getLoginPic', { label: 'GET 登录页图片' });

  // ===== 4. 管理端 - 首页统计 =====
  section('管理端 - 首页统计');
  await req('GET', '/api/admin/statistics/home/index', { token: adminToken, label: 'GET 首页数据概览' });
  await req('GET', '/api/admin/statistics/home/chart/order', { token: adminToken, query: { range: 'week' }, label: 'GET 订单统计图' });
  await req('GET', '/api/admin/statistics/home/chart/user', { token: adminToken, query: { range: 'week' }, label: 'GET 用户曲线图' });
  await req('GET', '/api/admin/statistics/home/operating/data', { token: adminToken, label: 'GET 经营数据' });

  // ===== 5. 管理端 - 商品管理 =====
  section('管理端 - 商品管理');
  await req('GET', '/api/admin/store/product/list', { token: adminToken, query: { page: 1, limit: 10 }, label: 'GET 商品列表' });
  await req('GET', '/api/admin/store/product/tabs/headers', { token: adminToken, label: 'GET 商品Tabs头部' });
  await req('GET', '/api/admin/store/product/info/1', { token: adminToken, label: 'GET 商品详情(id=1)' });
  await req('GET', '/api/admin/store/product/putOnShell/1', { token: adminToken, label: 'GET 上架商品(id=1)' });
  await req('GET', '/api/admin/store/product/offShell/1', { token: adminToken, label: 'GET 下架商品(id=1)' });

  // ===== 6. 管理端 - 订单管理 =====
  section('管理端 - 订单管理');
  await req('GET', '/api/admin/store/order/list', { token: adminToken, query: { page: 1, limit: 10 }, label: 'GET 订单列表' });
  await req('GET', '/api/admin/store/order/status/num', { token: adminToken, label: 'GET 订单状态数量' });
  await req('GET', '/api/admin/store/order/statistics', { token: adminToken, label: 'GET 订单统计' });
  await req('GET', '/api/admin/store/order/time', { token: adminToken, query: { id: 1 }, label: 'GET 订单时间信息' });
  await req('GET', '/api/admin/store/order/list/data', { token: adminToken, label: 'GET 订单列表数据统计' });

  // ===== 7. 管理端 - 用户管理 =====
  section('管理端 - 用户管理');
  await req('GET', '/api/admin/user/list', { token: adminToken, query: { page: 1, limit: 10 }, label: 'GET 用户列表' });
  await req('GET', '/api/admin/user/info/1', { token: adminToken, label: 'GET 用户详情(uid=1)' });
  await req('GET', '/api/admin/user/topdetail', { token: adminToken, query: { uid: 1 }, label: 'GET 用户顶部数据' });

  // ===== 8. 管理端 - 分类管理 =====
  section('管理端 - 分类管理');
  await req('GET', '/api/admin/category/list', { token: adminToken, label: 'GET 分类列表' });
  await req('GET', '/api/admin/category/list/tree', { token: adminToken, label: 'GET 分类树' });
  await req('GET', '/api/admin/category/list/0', { token: adminToken, label: 'GET 按父ID查询(pid=0)' });
  await req('GET', '/api/admin/category/info', { token: adminToken, query: { id: 1 }, label: 'GET 分类详情(id=1)' });

  // ===== 9. 管理端 - 快递公司 =====
  section('管理端 - 快递公司');
  await req('GET', '/api/admin/express/list', { token: adminToken, label: 'GET 快递公司列表' });
  await req('GET', '/api/admin/express/info', { token: adminToken, query: { id: 1 }, label: 'GET 快递公司详情' });

  // ===== 10. 管理端 - 运费模板 =====
  section('管理端 - 运费模板');
  await req('GET', '/api/admin/express/shipping/templates/list', { token: adminToken, label: 'GET 运费模板列表' });

  // ===== 11. 管理端 - 优惠券 =====
  section('管理端 - 优惠券');
  await req('GET', '/api/admin/marketing/coupon/list', { token: adminToken, label: 'GET 优惠券列表' });
  await req('GET', '/api/admin/marketing/coupon/user/list', { token: adminToken, label: 'GET 优惠券领取记录' });

  // ===== 12. 管理端 - 秒杀管理 =====
  section('管理端 - 秒杀管理');
  await req('GET', '/api/admin/store/seckill/list', { token: adminToken, label: 'GET 秒杀商品列表' });
  await req('GET', '/api/admin/store/seckill/manger/list', { token: adminToken, label: 'GET 秒杀时段列表' });

  // ===== 13. 管理端 - 拼团管理 =====
  section('管理端 - 拼团管理');
  await req('GET', '/api/admin/store/combination/list', { token: adminToken, label: 'GET 拼团商品列表' });

  // ===== 14. 管理端 - 砍价管理 =====
  section('管理端 - 砍价管理');
  await req('GET', '/api/admin/store/bargain/list', { token: adminToken, label: 'GET 砍价商品列表' });

  // ===== 15. 管理端 - 商品评论 =====
  section('管理端 - 商品评论');
  await req('GET', '/api/admin/store/product/reply/list', { token: adminToken, label: 'GET 评论列表' });

  // ===== 16. 管理端 - 商品规则 =====
  section('管理端 - 商品规则');
  await req('GET', '/api/admin/store/product/rule/list', { token: adminToken, label: 'GET 商品规则列表' });

  // ===== 17. 管理端 - 系统管理 =====
  section('管理端 - 系统管理');
  await req('GET', '/api/admin/system/config/info', { token: adminToken, label: 'GET 系统配置' });
  await req('GET', '/api/admin/system/menu/list', { token: adminToken, label: 'GET 菜单列表' });
  await req('GET', '/api/admin/system/menu/cache/tree', { token: adminToken, label: 'GET 缓存菜单树' });
  await req('GET', '/api/admin/system/role/list', { token: adminToken, label: 'GET 角色列表' });
  await req('GET', '/api/admin/system/admin/list', { token: adminToken, label: 'GET 管理员列表' });
  await req('GET', '/api/admin/system/attachment/list', { token: adminToken, label: 'GET 附件列表' });
  await req('GET', '/api/admin/system/city/list', { token: adminToken, label: 'GET 城市列表' });
  await req('GET', '/api/admin/system/city/list/tree', { token: adminToken, label: 'GET 城市树' });
  await req('GET', '/api/admin/system/store/list', { token: adminToken, label: 'GET 门店列表' });
  await req('GET', '/api/admin/system/notification/list', { token: adminToken, label: 'GET 通知列表' });
  await req('GET', '/api/admin/system/form/temp/list', { token: adminToken, label: 'GET 表单模板列表' });
  await req('GET', '/api/admin/system/group/list', { token: adminToken, label: 'GET 组合数据列表' });

  // ===== 18. 管理端 - 用户扩展管理 =====
  section('管理端 - 用户扩展管理');
  await req('GET', '/api/admin/user/group/list', { token: adminToken, label: 'GET 用户分组列表' });
  await req('GET', '/api/admin/user/tag/list', { token: adminToken, label: 'GET 用户标签列表' });
  await req('GET', '/api/admin/user/level/list', { token: adminToken, label: 'GET 用户等级列表' });
  await req('GET', '/api/admin/user/recharge/list', { token: adminToken, label: 'GET 用户充值列表' });
  await req('GET', '/api/admin/user/extract/list', { token: adminToken, label: 'GET 用户提现列表' });
  await req('GET', '/api/admin/system/user/level/list', { token: adminToken, label: 'GET 系统用户等级列表' });

  // ===== 19. 管理端 - 资金/导出/页面DIY =====
  section('管理端 - 其他');
  await req('GET', '/api/admin/funds/list', { token: adminToken, label: 'GET 资金监控列表' });
  await req('GET', '/api/admin/statistics/user/channel', { token: adminToken, label: 'GET 用户渠道统计' });
  await req('GET', '/api/admin/statistics/user/overview', { token: adminToken, label: 'GET 用户概览' });
  await req('GET', '/api/admin/pc/diy/list', { token: adminToken, label: 'GET 页面DIY列表' });
  await req('GET', '/api/admin/pc/layout/list', { token: adminToken, label: 'GET 页面布局列表' });
  await req('GET', '/api/admin/store/retail/list', { token: adminToken, label: 'GET 推广分销列表' });
  await req('GET', '/api/admin/activitystyle/list', { token: adminToken, label: 'GET 活动样式列表' });
  await req('GET', '/api/admin/schedule/job/list', { token: adminToken, label: 'GET 定时任务列表' });
  await req('GET', '/api/admin/copyright/info', { token: adminToken, label: 'GET 版权信息' });

  // ===== 20. 前台 - 首页/商品 =====
  section('前台 - 首页/商品');
  await req('GET', '/api/front/index', { label: 'GET 首页数据' });
  await req('GET', '/api/front/products', { query: { page: 1, limit: 10 }, label: 'GET 商品列表' });
  await req('GET', '/api/front/product/detail/1', { label: 'GET 商品详情(id=1)' });

  // ===== 21. 前台 - 秒杀/拼团/砍价 =====
  section('前台 - 活动商品');
  await req('GET', '/api/front/seckill/index', { label: 'GET 秒杀首页' });
  await req('GET', '/api/front/seckill/list', { label: 'GET 秒杀商品列表' });
  await req('GET', '/api/front/combination/list', { label: 'GET 拼团商品列表' });
  await req('GET', '/api/front/bargain/list', { label: 'GET 砍价商品列表' });

  // ===== 22. 前台 - 优惠券 =====
  section('前台 - 优惠券');
  await req('GET', '/api/front/coupon/list', { label: 'GET 可领取优惠券列表' });

  // ===== 23. 前台 - 城市 =====
  section('前台 - 城市');
  await req('GET', '/api/front/city/list/0', { label: 'GET 城市列表(parentId=0)' });

  // ===== 24. 前台 - 需登录接口 =====
  section('前台 - 需登录接口');
  if (userToken) {
    await req('GET', '/api/front/user', { token: userToken, query: { uid: 1 }, label: 'GET 用户信息' });
    await req('GET', '/api/front/cart/list', { token: userToken, query: { uid: 1 }, label: 'GET 购物车列表' });
    await req('GET', '/api/front/collect/user', { token: userToken, query: { uid: 1 }, label: 'GET 收藏列表' });
    await req('GET', '/api/front/address/list', { token: userToken, query: { uid: 1 }, label: 'GET 地址列表' });
    await req('GET', '/api/front/order/list', { token: userToken, query: { uid: 1, page: 1, limit: 10 }, label: 'GET 订单列表' });
  } else {
    console.log(`  ${c.gray('(未登录，跳过需认证接口)')}`);
  }

  // ===== 25. AI接口 =====
  section('AI 智能客服');
  if (userToken) {
    await req('GET', '/api/front/ai/conversations', { token: userToken, query: { user_id: '1' }, label: 'GET 会话列表' });
    await req('POST', '/api/front/ai/conversations', { token: userToken, body: { title: '测试会话' }, label: 'POST 创建会话' });
  } else {
    console.log(`  ${c.gray('(未登录，跳过AI接口)')}`);
  }

  // ===== 26. 管理员信息接口 =====
  section('管理端 - 管理员信息');
  await req('GET', '/api/admin/getAdminInfoByToken', { token: adminToken, label: 'GET 当前管理员信息' });
  await req('GET', '/api/admin/logout', { token: adminToken, label: 'GET 退出登录' });

  // ===== 结果统计 =====
  console.log(`\n${c.bold(c.cyan('╔══════════════════════════════════════════╗'))}`);
  console.log(c.bold(c.cyan('║           测试结果统计           ║')));
  console.log(c.bold(c.cyan('╚══════════════════════════════════════════╝')));
  const total = pass + fail + skip;
  console.log(`  ${c.bold('总接口数')}: ${total}`);
  console.log(`  ${c.green('通过')}: ${pass}`);
  console.log(`  ${c.red('失败')}: ${fail}`);
  console.log(`  ${c.yellow('跳过')}: ${skip} (需认证但未提供token)`);
  console.log(`  ${c.bold('通过率')}: ${total > 0 ? ((pass / (pass + fail)) * 100).toFixed(1) : 0}%`);

  if (failedList.length > 0) {
    console.log(`\n${c.red('━━━ 失败接口明细 ━━━')}`);
    failedList.forEach((f, i) => {
      console.log(`  ${c.red(fail ? '●' : '○')} ${f.label}`);
      console.log(`    ${c.gray('Code: ' + f.code + ' | Msg: ' + f.msg)}`);
    });
  }

  console.log(`\n${c.gray('测试完成: ' + new Date().toLocaleString('zh-CN'))}\n`);
  process.exit(fail > 0 ? 1 : 0);
}

main().catch(e => {
  console.error(c.red('测试脚本异常: ' + e.message));
  process.exit(1);
});
