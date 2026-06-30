# CRMEB RAG 智能客服服务

## 环境要求

- Python 3.10
- Redis（默认端口 6380）
- 商城后端服务（默认端口 8080）

## 快速启动

### Windows

双击 `start.bat` 即可，脚本会自动激活虚拟环境并启动服务。

### 手动启动

```bash
# 1. 激活虚拟环境
.venv\Scripts\activate

# 2. 启动服务
python -m uvicorn api.main:app --host 0.0.0.0 --port 5000 --reload
```

### Linux / macOS

```bash
# 1. 激活虚拟环境
source .venv/bin/activate

# 2. 启动服务
python -m uvicorn api.main:app --host 0.0.0.0 --port 5000 --reload
```

启动后访问：
- 首页：http://localhost:5000
- 接口文档：http://localhost:5000/docs
- 健康检查：http://localhost:5000/health

## 换电脑 / 重新部署

`.venv` 是机器相关的，换电脑后需要重建：

### Windows

```bash
# 1. 安装 Python 3.10（如果没有）
winget install Python.Python.3.10

# 2. 删除旧的 .venv
rmdir /s /q .venv

# 3. 创建新的虚拟环境
py -3.10 -m venv .venv

# 4. 安装依赖
.venv\Scripts\python.exe -m pip install -r requirements.txt

# 5. 启动
start.bat
```

### Linux / macOS

```bash
# 1. 安装 Python 3.10（如果没有）
# Ubuntu: sudo apt install python3.10 python3.10-venv
# macOS: brew install python@3.10

# 2. 删除旧的 .venv
rm -rf .venv

# 3. 创建新的虚拟环境
python3.10 -m venv .venv

# 4. 安装依赖
.venv/bin/pip install -r requirements.txt

# 5. 启动
.venv/bin/python -m uvicorn api.main:app --host 0.0.0.0 --port 5000 --reload
```

## 配置说明

配置文件位于 `conf/service_conf.yaml`：

| 配置项 | 说明 | 默认值 |
|--------|------|--------|
| `rag_service.port` | 服务端口 | 5000 |
| `redis.host` | Redis 地址 | localhost |
| `redis.port` | Redis 端口 | 6380 |
| `llm.chat_model` | 对话模型 | deepseek-ai/DeepSeek-V4-Pro |
| `llm.embedding_model` | 嵌入模型 | BAAI/bge-large-zh-v1.5 |
| `llm.api_key` | API Key | sk-xxx（硅基流动） |
| `llm.base_url` | API 地址 | https://api.siliconflow.cn/v1 |
| `embedding.use_local` | 是否使用本地模型 | false（用远程 API） |

也可通过环境变量覆盖：
- `LLM_API_KEY`：覆盖 `llm.api_key`
- `RAG_REDIS_HOST`：覆盖 `redis.host`
- `RAG_REDIS_PORT`：覆盖 `redis.port`
- `RAG_REDIS_PASSWORD`：覆盖 `redis.password`

## Docker 部署

```bash
docker build -t crmeb-rag .
docker run -d -p 5000:5000 --env-file .env crmeb-rag
```

## 项目结构

```
RAG/
├── api/                 # FastAPI 接口
│   ├── main.py          # 启动入口
│   └── chat.py          # 对话接口
├── common/              # 公共模块
│   ├── settings.py      # 配置加载
│   └── constants.py     # 常量
├── conf/
│   └── service_conf.yaml # 配置文件
├── memory/              # 对话记忆
│   └── services/
│       └── messages.py  # Redis 记忆服务
├── rag/                 # RAG 核心
│   ├── llm/
│   │   ├── chat_model.py      # 对话模型
│   │   └── embedding_model.py # 嵌入模型
│   └── nlp/
│       └── search.py          # 向量检索
├── requirements.txt     # 依赖清单
├── start.bat            # Windows 启动脚本
├── Dockerfile           # Docker 构建文件
└── README.md            # 本文件
```

## 常见问题

### Q: 启动报 `ModuleNotFoundError`
确保已激活 `.venv` 并安装了依赖：
```bash
.venv\Scripts\python.exe -m pip install -r requirements.txt
```

### Q: `pip.exe` 报 `Fatal error in launcher`
pip 启动器路径过期，用 `python -m pip` 代替：
```bash
.venv\Scripts\python.exe -m pip install -r requirements.txt
```

### Q: Redis 连接失败
检查 `conf/service_conf.yaml` 中 Redis 配置，确保 Redis 服务已启动。

### Q: 对话返回 400 Bad Request
检查 `llm.api_key` 是否有效，`llm.chat_model` 模型名称是否正确。
