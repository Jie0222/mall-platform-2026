# CRMEB 商城前台（Web 版）

基于 Vue3 + axios + vue-router 构建的 Web 版商城前台项目，对应后端 `crmeb_java` 的 Front 端 API。

## 技术栈

- **Vue 3** - 渐进式 JavaScript 框架（使用 `<script setup>` 语法）
- **Vue Router 4** - 官方路由
- **Axios** - HTTP 请求库
- **Vite 4** - 构建工具
- 原生 CSS - 现代布局，不依赖任何 UI 框架

## 环境要求

- Node.js >= 16
- npm 或 yarn

## 快速开始

```bash
# 1. 安装依赖
npm install

# 2. 启动开发服务器（默认端口 3000）
npm run dev

# 3. 构建生产版本
npm run build

# 4. 预览构建结果
npm run preview
```

启动后访问：http://localhost:3000

## 后端配置

- 后端 API 地址：`http://localhost:8080`
- Vite 已配置代理：将 `/api` 请求转发到 `http://localhost:8080`
- Token 认证：JWT，请求头 `Authorization: Bearer <token>`
- Token 存储在浏览器 `localStorage`

如需修改后端地址，编辑 `vite.config.js` 中的 `proxy.target`。

## 目录结构

```
mall-frontend/
├── index.html                  # 入口 HTML
├── package.json                # 项目依赖与脚本
├── vite.config.js              # Vite 配置（含代理）
├── README.md                   # 说明文档
└── src/
    ├── main.js                 # 应用入口
    ├── App.vue                 # 根组件
    ├── router/
    │   └── index.js            # 路由配置（含登录守卫）
    ├── api/
    │   ├── request.js          # axios 实例（拦截器）
    │   ├── index.js            # 首页/文章/城市/优惠券接口
    │   ├── product.js          # 商品接口
    │   ├── user.js             # 用户/收藏接口
    │   ├── cart.js             # 购物车接口
    │   ├── order.js            # 订单接口
    │   ├── activity.js         # 活动（秒杀/拼团/砍价）接口
    │   └── address.js          # 地址接口
    ├── store/
    │   └── index.js            # 简单状态管理（基于 reactive）
    ├── components/
    │   ├── Header.vue          # 顶部导航
    │   └── Footer.vue          # 底部信息
    ├── views/
    │   ├── Home.vue            # 首页（轮播/分类/热门/活动入口）
    │   ├── ProductList.vue     # 商品列表（筛选/排序/分页/搜索）
    │   ├── ProductDetail.vue   # 商品详情（图集/加购/收藏）
    │   ├── Cart.vue            # 购物车（数量/删除/结算）
    │   ├── Login.vue           # 登录
    │   ├── Register.vue        # 注册
    │   ├── User.vue            # 用户中心
    │   ├── OrderList.vue       # 订单列表
    │   ├── Seckill.vue         # 秒杀列表（含倒计时）
    │   ├── Combination.vue     # 拼团列表
    │   ├── Bargain.vue         # 砍价列表
    │   ├── ArticleList.vue     # 文章列表
    │   └── NotFound.vue        # 404 页面
    └── assets/
        └── style.css           # 全局样式
```

## 后端 API 接口

所有接口前缀：`/api/front`

### 无需登录的接口

| 接口 | 方法 | 说明 |
| --- | --- | --- |
| `/index` | GET | 首页数据 |
| `/product/products` | GET | 商品列表（page, limit, cid, keyword 等） |
| `/product/detail/{id}` | GET | 商品详情 |
| `/article/list` | GET | 文章列表 |
| `/seckill/list` | GET | 秒杀列表 |
| `/combination/list` | GET | 拼团列表 |
| `/bargain/list` | GET | 砍价列表 |
| `/coupon/list` | GET | 优惠券列表 |
| `/city/list/{parentId}` | GET | 城市数据 |

### 需要登录的接口

| 接口 | 方法 | 说明 |
| --- | --- | --- |
| `/login` | POST | 用户登录（account, pwd） |
| `/login/register` | POST | 用户注册（account, pwd） |
| `/user/userinfo` | GET | 用户信息（uid） |
| `/cart/list` | GET | 购物车列表（uid） |
| `/cart/add` | POST | 加入购物车（uid, productId, cartNum, skuId） |
| `/collect/list` | GET | 收藏列表（uid） |
| `/collect/add` | POST | 添加收藏（uid, productId） |
| `/address/save` | POST | 保存地址 |
| `/address/list` | GET | 地址列表（uid） |
| `/order/list` | GET | 订单列表（uid） |
| `/order/detail/{orderId}` | GET | 订单详情 |

## 路由说明

| 路径 | 页面 | 是否需登录 |
| --- | --- | --- |
| `/` | 首页 | 否 |
| `/products` | 商品列表 | 否 |
| `/product/:id` | 商品详情 | 否 |
| `/cart` | 购物车 | 是 |
| `/login` | 登录 | 否 |
| `/register` | 注册 | 否 |
| `/user` | 用户中心 | 是 |
| `/orders` | 订单列表 | 是 |
| `/seckill` | 秒杀列表 | 否 |
| `/combination` | 拼团列表 | 否 |
| `/bargain` | 砍价列表 | 否 |
| `/articles` | 文章列表 | 否 |

## 功能说明

- **首页**：轮播图、商品分类导航、活动入口、热门商品列表
- **商品列表**：侧边分类筛选、排序（综合/销量/价格）、分页、搜索
- **商品详情**：图片切换、价格展示、数量选择、加入购物车、收藏
- **购物车**：商品选择、数量调整、删除、合计金额、结算
- **用户中心**：信息展示、订单/购物车/收藏/地址入口、退出登录
- **订单列表**：状态筛选、订单商品、金额、详情查看
- **活动页**：秒杀（含倒计时）、拼团、砍价
- **文章**：列表展示、详情弹窗
- **登录守卫**：购物车/用户中心/订单页需登录，未登录自动跳转登录页

## 注意事项

1. 所有代码使用 JavaScript（非 TypeScript）
2. 使用 Vue3 `<script setup>` 语法
3. Token 存储在 `localStorage`，键名为 `token`
4. 用户信息存储在 `localStorage`，键名为 `userInfo`
5. 购物车数量调整、删除为前端本地处理（后端未提供对应接口）
6. 订单结算为演示功能（后端未提供订单创建接口）
7. 商品分类为本地维护（后端无专门分类列表接口）
