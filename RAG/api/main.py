# -*- coding: utf-8 -*-
"""
CRMEB RAG 智能客服服务 - 启动入口
FastAPI 应用主文件
"""

import sys
import json
import asyncio
from pathlib import Path

# 将项目根目录添加到 Python 路径
sys.path.insert(0, str(Path(__file__).parent.parent))

from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from contextlib import asynccontextmanager
import uvicorn
import httpx
import redis.asyncio as aioredis
import numpy as np

from common.settings import settings
from api import chat_router, conversation_router


# Redis 缓存键
GOODS_CACHE_KEY = "crmeb:goods:cache:v1"


async def _load_goods_from_redis() -> int:
    """从 Redis 缓存加载商品数据到 SearchEngine，返回加载数量"""
    try:
        client = aioredis.Redis(
            host=settings.redis_host,
            port=settings.redis_port,
            password=settings.redis_password or None,
            db=settings.redis_db,
            decode_responses=True
        )
        cached = await client.get(GOODS_CACHE_KEY)
        await client.aclose()
        if not cached:
            return 0
        items = json.loads(cached)
        from rag.nlp.search import SearchEngine
        for item in items:
            gid = item["goods_id"]
            SearchEngine._goods_store[gid] = {
                "info": item["info"],
                "vector": np.array(item["vector"], dtype=np.float32)
            }
        return len(items)
    except Exception as e:
        print(f"[启动] 从 Redis 加载商品缓存失败: {e}")
        return 0


async def _fetch_and_index_goods() -> int:
    """从商城后端 API 获取商品并导入到 SearchEngine，返回导入数量"""
    # 优先从 crmeb-front 容器获取（同 Docker 网络可能不通，回退到宿主机映射）
    urls = [
        "http://app:8080/api/front/products?page=1&limit=50",
        "http://host.docker.internal:8080/api/front/products?page=1&limit=50",
        "http://localhost:8080/api/front/products?page=1&limit=50",
    ]
    products = []
    for url in urls:
        try:
            async with httpx.AsyncClient(timeout=10.0) as client:
                resp = await client.get(url)
                if resp.status_code == 200:
                    data = resp.json()
                    products = data.get("data", {}).get("records", []) or []
                    if products:
                        print(f"[启动] 从 {url} 获取到 {len(products)} 个商品")
                        break
        except Exception as e:
            print(f"[启动] 获取商品失败 ({url}): {e}")

    if not products:
        print("[启动] 未获取到商品数据，跳过导入")
        return 0

    from rag.nlp.search import GoodsSearcher
    from rag.llm import EmbeddingModel

    searcher = GoodsSearcher()
    embedding_model = EmbeddingModel()

    success = 0
    cache_items = []
    for p in products:
        try:
            name = p.get("storeName") or ""
            desc = p.get("storeInfo") or name
            text = f"{name} {desc}"
            vec = await embedding_model.embed(text)
            gid = str(p.get("id"))
            info = {
                "goods_id": gid,
                "goods_name": name,
                "description": desc,
                "category": "product",
                "price": float(p.get("price") or 0),
                "tags": []
            }
            await searcher.engine.index_goods(
                goods_id=gid, goods_name=name, description=desc,
                category="product", price=float(p.get("price") or 0),
                tags=[], vector=vec
            )
            cache_items.append({"goods_id": gid, "info": info, "vector": vec})
            success += 1
        except Exception as e:
            print(f"[启动] 导入商品失败 ID={p.get('id')}: {e}")

    await embedding_model.close()
    await searcher.close()

    # 缓存到 Redis（7 天过期）
    if cache_items:
        try:
            client = aioredis.Redis(
                host=settings.redis_host,
                port=settings.redis_port,
                password=settings.redis_password or None,
                db=settings.redis_db,
                decode_responses=True
            )
            await client.set(GOODS_CACHE_KEY, json.dumps(cache_items, ensure_ascii=False), ex=86400 * 7)
            await client.aclose()
            print(f"[启动] 已缓存 {len(cache_items)} 个商品到 Redis (key={GOODS_CACHE_KEY})")
        except Exception as e:
            print(f"[启动] 缓存商品到 Redis 失败: {e}")

    return success


@asynccontextmanager
async def lifespan(app: FastAPI):
    """应用生命周期管理"""
    # 启动时执行
    print("=" * 50)
    print("CRMEB RAG 智能客服服务启动中...")
    print(f"监听地址: {settings.rag_service_host}:{settings.rag_service_port}")
    print(f"调试模式: {settings.rag_service_debug}")
    print("=" * 50)

    # 启动时自动导入商品：优先从 Redis 缓存加载，无缓存则从商城 API 获取并缓存
    print("[启动] 开始加载商品数据...")
    cached_count = await _load_goods_from_redis()
    if cached_count > 0:
        print(f"[启动] 从 Redis 缓存加载了 {cached_count} 个商品（快速启动）")
    else:
        print("[启动] Redis 无缓存，从商城后端 API 获取并导入...")
        imported = await _fetch_and_index_goods()
        print(f"[启动] 从 API 导入了 {imported} 个商品")

    from rag.nlp.search import SearchEngine
    print(f"[启动] 当前索引商品数: {SearchEngine.get_count()}")
    print("=" * 50)

    yield

    # 关闭时执行
    print("服务关闭中...")


# 创建 FastAPI 应用
app = FastAPI(
    title="CRMEB RAG 智能客服",
    description="""
CRMEB 电商系统智能客服 RAG 微服务

## 功能
- 智能对话：基于商品知识的智能问答
- 商品推荐：根据用户需求推荐相关商品
- 向量检索：基于语义理解的商品搜索
- 对话记忆：支持多轮对话上下文

## 使用方式
Java 后端通过 HTTP 调用本服务：
```bash
POST http://localhost:5000/chat/completions
```
    """,
    version="1.0.0",
    lifespan=lifespan
)

# 配置 CORS（允许跨域）
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],               # 允许所有来源（生产环境应限制）
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

# 注册路由
app.include_router(chat_router)
app.include_router(conversation_router)


@app.get("/", tags=["首页"])
async def root():
    """首页"""
    return {
        "service": "CRMEB RAG 智能客服",
        "version": "1.0.0",
        "status": "running",
        "docs": "/docs"
    }


@app.get("/health", tags=["健康检查"])
async def health_check():
    """健康检查"""
    return {
        "status": "healthy",
        "service": "crmeb-rag-service"
    }


if __name__ == "__main__":
    uvicorn.run(
        "main:app",
        host=settings.rag_service_host,
        port=settings.rag_service_port,
        reload=settings.rag_service_debug,
        log_level="info"
    )