# CRMEB 商城系统 - 项目文件清理分析报告

> 生成日期：2026-06-30
> 项目根目录：`商城系统/`

---

## 一、绝对路径修复记录

以下文件已从绝对路径修改为相对路径，确保项目可在不同电脑上运行：

| 文件 | 原绝对路径 | 修复方式 |
|------|-----------|----------|
| `crmeb/download_images.py` | `d:\study\26春实习2\crmeb-mall-frontend\public\products` | `os.path.join(os.path.dirname(__file__), "..", "crmeb-mall-frontend", "public", "products")` |
| `crmeb/download_missing.py` | 同上 | 同上 |
| `crmeb/start-backend-quick.bat` | `cd /d "d:\study\26春实习2\crmeb"` | `cd /d "%~dp0"` |
| `crmeb/start-backend.bat` | 同上 | 同上 |
| `crmeb-mall-frontend/download_images.py` | `d:\study\26春实习2\crmeb-mall-frontend\...` | `os.path.join(os.path.dirname(__file__), ...)` |
| `crmeb-mall-frontend/download_images.ps1` | 同上 | `Join-Path $scriptDir ...` |

---

## 二、crmeb 目录文件分析

### 2.1 项目必需文件（保留）

| 文件 | 功能 | 保留理由 |
|------|------|----------|
| `mvnw` | Maven Wrapper（Linux/Mac） | 后端编译入口，无此文件无法编译 |
| `mvnw.cmd` | Maven Wrapper（Windows） | 同上，Windows 下必需 |
| `pom.xml` | Maven 父项目配置 | 项目构建核心配置 |
| `Dockerfile` | 后端 Docker 镜像 | 容器化部署必需 |
| `.gitignore` | Git 忽略规则 | 版本控制必需 |
| `.gitattributes` | Git 属性配置 | 版本控制必需 |

### 2.2 开发工具/脚本（建议保留）

| 文件 | 功能 | 保留理由 |
|------|------|----------|
| `test-api.js` | 后端接口一键测试脚本 | 用于验证所有 API 接口是否正常，开发调试必备 |
| `import_goods.ps1` | 商品数据导入 RAG 的脚本 | 将 MySQL 商品导入 RAG 向量数据库，AI 客服功能依赖 |
| `start-backend.bat` | 后端编译+启动脚本 | 一键编译并启动后端，开发必备 |
| `start-backend-quick.bat` | 后端快速启动（跳过编译） | 已编译后快速重启，开发必备 |
| `download_images.py` | 商品图片批量下载脚本 | 用于下载商品占位图，新环境部署时可能需要 |
| `sample_data.sql` | 完整建表+样例数据 SQL | 包含 55 张表的完整 DDL + 样例 INSERT，数据库初始化核心文件 |

### 2.3 临时/调试文件（建议删除）

| 文件 | 功能 | 删除理由 |
|------|------|----------|
| `check_data.sql` | 检查数据库数据 | 临时 SQL 查询，仅用于一次性调试，无复用价值 |
| `check_images.sql` | 检查图片路径 | 同上，图片路径问题已修复 |
| `check_orders.sql` | 检查订单数据 | 同上，一次性查询 |
| `fix_images.sql` | 修复图片路径引号问题 | 已执行完毕的修复脚本，问题已解决 |
| `fix_images2.sql` | 修复图片路径引号问题（续） | 同上 |
| `download_missing.py` | 补充下载缺失图片 | 功能与 download_images.py 重复，且下载的图片已有 |
| `install_output.txt` | 安装日志 | 二进制日志文件，无保留价值 |
| `install2_output.txt` | 安装日志 | 同上 |
| `run_output.txt` | 运行日志 | 同上 |
| `run2_output.txt` | 运行日志 | 同上 |

### 2.4 子目录说明

| 目录 | 说明 |
|------|------|
| `.mvn/wrapper/` | Maven Wrapper 配置，必需 |
| `.m2/repository/` | Maven 本地仓库缓存，**不应提交到 Git**，但本地开发保留 |
| `.idea/` | IntelliJ IDEA 配置，**应加入 .gitignore**，本地开发保留 |
| `crmeb-admin/` | 后端主模块，核心代码 |
| `crmeb-common/` | 公共模块，核心代码 |
| `crmeb-service/` | 服务层模块，核心代码 |
| `sql/` | 数据库脚本（含增量补丁），必需 |

---

## 三、crmeb-admin-frontend 根目录文件分析

### 3.1 必需文件（保留）

| 文件 | 功能 |
|------|------|
| `package.json` | 项目依赖和脚本配置 |
| `vue.config.js` | Vue CLI 构建配置（含代理、端口等） |
| `babel.config.js` | Babel 编译配置 |
| `jsconfig.json` | JS 路径别名配置 |
| `postcss.config.js` | PostCSS 配置 |
| `jest.config.js` | 单元测试配置 |
| `plopfile.js` | 代码生成器配置 |
| `.env.development` | 开发环境变量 |
| `.env.production` | 生产环境变量 |
| `.env.staging` | 预发布环境变量 |
| `.eslintrc.js` | ESLint 代码规范 |
| `.eslintignore` | ESLint 忽略规则 |
| `.prettierrc.js` | Prettier 格式化配置 |
| `.prettierignore` | Prettier 忽略规则 |
| `.editorconfig` | 编辑器统一配置 |
| `.gitignore` | Git 忽略规则 |
| `Dockerfile` | 前端 Docker 镜像 |
| `nginx.conf` | Nginx 部署配置 |
| `LICENSE` | 开源许可证 |

### 3.2 可删除文件

| 文件 | 删除理由 |
|------|----------|
| `README.ZBKJ.md` | 原开发商（众邦科技）的说明文档，与小组项目无关 |
| `page-test.txt` | 测试文件，无实际功能 |
| `air_fryer.jpg` | 根目录冗余图片，正确位置在 `public/products/` 下 |
| `air_fryer_seckill.jpg` | 同上 |
| `beauty_bargain.jpg` | 同上 |
| `beauty_device.jpg` | 同上 |
| `camping_tent.jpg` | 同上 |
| `cookware_set.jpg` | 同上 |
| `headphone_combo.jpg` | 同上 |
| `headphone_seckill.jpg` | 同上 |
| `headphone_seckill_1.jpg` | 同上 |
| `kids_toy.jpg` | 同上 |
| `milk_powder.jpg` | 同上 |
| `.travis.yml` | Travis CI（云端持续集成服务）配置，项目未使用 |
| `test-pages.js` | Puppeteer 自动化页面测试脚本，硬编码了 Chrome 路径和过期 token |

---

## 四、crmeb-mall-frontend 根目录文件分析

### 4.1 必需文件（保留）

| 文件 | 功能 |
|------|------|
| `package.json` | 项目依赖和脚本配置 |
| `package-lock.json` | 依赖锁定文件 |
| `vite.config.js` | Vite 构建配置（含代理、端口等） |
| `index.html` | 入口 HTML |
| `Dockerfile` | 前端 Docker 镜像 |
| `nginx.conf` | Nginx 部署配置 |
| `.gitignore` | （如存在） |

### 4.2 开发工具（建议保留）

| 文件 | 功能 |
|------|------|
| `download_images.py` | 商品图片下载脚本（已修复为相对路径） |
| `download_images.ps1` | 同上 PowerShell 版本（已修复为相对路径） |

### 4.3 可删除文件

| 文件 | 删除理由 |
|------|----------|
| `README.md` | 如为原项目 README 且与小组项目无关则可删除；如有用则保留 |

---

## 五、RAG 根目录文件分析

### 5.1 必需文件（保留）

| 文件 | 功能 |
|------|------|
| `Dockerfile` | RAG 服务 Docker 镜像 |
| `.dockerignore` | Docker 构建忽略规则 |
| `README.md` | 项目说明 |

### 5.2 可删除文件

| 文件 | 删除理由 |
|------|----------|
| `test_chat.py` | RAG 聊天功能单测脚本，开发调试用 |
| `test_chat2.py` | test_chat.py 的变体，功能重复 |
| `test_embed.py` | 嵌入模型测试脚本，开发调试用 |
| `test_full.py` | RAG 全链路集成测试脚本，开发调试用 |
| `test_startup.py` | FastAPI 启动生命周期测试，开发调试用 |
| `start.bat` | 本地 Python venv 启动 RAG 的脚本，项目已统一用 Docker 启动 |

### 5.3 子目录说明

| 目录 | 说明 |
|------|------|
| `api/` | RAG 服务核心代码，必需 |
| `.venv/` | Python 虚拟环境，**不应提交 Git**，本地开发保留 |
| `.idea/` | IDE 配置，**应加入 .gitignore**，本地开发保留 |

---

## 六、管理员后台报错分析

### 错误来源

`d:\study\26春实习2\商城系统\报错` 文件中的内容并非运行时异常，而是**前端无障碍/兼容性审计工具**（如 axe-core、Lighthouse）的扫描报告。

### 逐条解释

| 报错内容 | 类型 | 严重程度 | 说明 |
|----------|------|----------|------|
| `Response should include 'x-content-type-options' header` | 安全头缺失 | 低 | 后端未设置 `X-Content-Type-Options: nosniff` 响应头，防止 MIME 类型嗅探 |
| `ARIA roles used must conform to valid values` | 无障碍 | 低 | 某元素使用了非标准 ARIA role 值（如 `role="bar"`），Element Plus 组件已知问题 |
| `Images must have alternate text` | 无障碍 | 低 | 某 `<img>` 标签缺少 `alt` 属性 |
| `<html> element must have a lang attribute` | 无障碍 | 低 | `<html>` 标签缺少 `lang="zh-CN"` 属性 |
| `<ul> and <ol> must only directly contain <li>` | 无障碍 | 低 | 列表元素内直接包含了非 `<li>` 子元素 |
| `ARIA commands must have an accessible name` | 无障碍 | 低 | 交互元素缺少可访问名称 |
| `-moz-appearance / -ms-text-size-adjust / -webkit-*` | CSS 兼容性 | 低 | 使用了浏览器私有前缀，未提供标准属性作为 fallback |
| `backdrop-filter without -webkit-` | CSS 兼容性 | 低 | Safari 需要 `-webkit-backdrop-filter` 前缀 |
| `viewport meta should not contain maximum-scale/user-scalable` | 移动端适配 | 低 | viewport 设置了 `maximum-scale` 和 `user-scalable=no`，影响无障碍缩放 |
| `A cache-control header is missing or empty` | 缓存策略 | 低 | 部分资源未设置缓存控制头 |

### 结论

**以上均为提示级别（Warning），不是错误（Error），不影响系统正常运行。**

这些是 Element Plus 组件库和项目模板自带的无障碍/兼容性提示，属于前端优化建议而非必须修复的 Bug。如果需要在课程设计报告中体现代码质量，可以：
1. 在 `index.html` 的 `<html>` 标签添加 `lang="zh-CN"`
2. 为图片添加 `alt` 属性
3. 移除 viewport 中的 `maximum-scale` 和 `user-scalable`

---

## 七、汇总建议

### 建议删除的文件清单（共 31 个）

**crmeb 目录（10 个）：**
- `check_data.sql`
- `check_images.sql`
- `check_orders.sql`
- `fix_images.sql`
- `fix_images2.sql`
- `download_missing.py`
- `install_output.txt`
- `install2_output.txt`
- `run_output.txt`
- `run2_output.txt`

**crmeb-admin-frontend 根目录（15 个）：**
- `README.ZBKJ.md`
- `page-test.txt`
- `.travis.yml`
- `test-pages.js`
- `air_fryer.jpg`
- `air_fryer_seckill.jpg`
- `beauty_bargain.jpg`
- `beauty_device.jpg`
- `camping_tent.jpg`
- `cookware_set.jpg`
- `headphone_combo.jpg`
- `headphone_seckill.jpg`
- `headphone_seckill_1.jpg`
- `kids_toy.jpg`
- `milk_powder.jpg`

**RAG 根目录（6 个）：**
- `test_chat.py`
- `test_chat2.py`
- `test_embed.py`
- `test_full.py`
- `test_startup.py`
- `start.bat`

### 建议加入 .gitignore 的目录
- `.idea/`
- `.m2/repository/`
- `.venv/`
- `node_modules/`
- `dist/`
- `target/`
- `*.log`