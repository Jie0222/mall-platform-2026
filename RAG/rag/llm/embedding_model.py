# -*- coding: utf-8 -*-
"""
EmbeddingModel - 嵌入模型封装
将文本转换为向量表示

支持两种模式：
1. 本地模式：使用 sentence-transformers 加载本地模型（推荐，免费）
2. API 模式：调用 OpenAI 兼容的远程 API
"""

from typing import List, Optional, Union
import numpy as np
from common.settings import settings


class EmbeddingModel:
    """
    嵌入模型封装类

    将文本转换为高维向量，用于向量检索

    支持模式：
    - 本地模式（use_local=true）：使用 sentence-transformers 加载本地模型
    - API 模式（use_local=false）：调用 OpenAI 兼容 API

    本地模型示例：
    - BAAI/bge-small-zh-v1.5（512维，中文，推荐）
    - BAAI/bge-base-zh-v1.5（768维，中文）
    - BAAI/bge-large-zh-v1.5（1024维，中文）

    使用示例：
    ```python
    embedder = EmbeddingModel()

    # 单条文本向量化
    vector = embedder.embed("这是一款高性能笔记本电脑")
    print(f"向量维度: {len(vector)}")

    # 批量向量化
    vectors = embedder.embed_batch([
        "笔记本电脑推荐",
        "游戏电脑配置",
        "办公电脑选购"
    ])
    print(f"批量数量: {len(vectors)}, 维度: {len(vectors[0])}")
    ```
    """

    def __init__(
        self,
        model: Optional[str] = None,
        api_key: Optional[str] = None,
        base_url: Optional[str] = None,
        dimension: Optional[int] = None
    ):
        """
        初始化嵌入模型

        Args:
            model: 模型名称或本地路径，默认使用配置文件中的设置
            api_key: API Key（API 模式使用）
            base_url: API 地址（API 模式使用）
            dimension: 向量维度
        """
        self.use_local = settings.get('embedding.use_local', True)
        self.local_model_path = settings.get('embedding.local_model_path', '')
        self.device = settings.get('embedding.device', 'cpu')
        self.normalize = settings.get('embedding.normalize', True)

        self.model_name = model or settings.embedding_model
        self.api_key = api_key or settings.llm_api_key
        self.base_url = base_url or settings.llm_base_url
        self.dimension = dimension or settings.vector_dimension

        self._local_model = None
        self._api_client = None

    def _load_local_model(self):
        """加载本地模型"""
        if self._local_model is not None:
            return

        try:
            from sentence_transformers import SentenceTransformer
            import os
            from pathlib import Path

            model_path = self.local_model_path
            # 相对路径 → 相对于项目根目录（rag/llm/ -> rag/ -> 项目根）
            if model_path and not os.path.isabs(model_path):
                project_root = Path(__file__).parent.parent.parent
                model_path = str(project_root / model_path)

            if not model_path or not os.path.exists(model_path):
                # 如果本地路径不存在，使用模型名称从 HuggingFace 下载
                print(f"本地模型路径 {model_path} 不存在，使用模型名称加载: {self.model_name}")
                self._local_model = SentenceTransformer(self.model_name, device=self.device)
            else:
                print(f"加载本地模型: {model_path}")
                self._local_model = SentenceTransformer(model_path, device=self.device)

        except ImportError:
            raise ImportError(
                "sentence-transformers 未安装。"
                "请运行: pip install sentence-transformers torch"
            )

    @property
    def api_client(self):
        """懒加载 HTTP 客户端（API 模式）"""
        if self._api_client is None:
            import httpx
            self._api_client = httpx.AsyncClient(
                base_url=self.base_url,
                headers={
                    "Authorization": f"Bearer {self.api_key}",
                    "Content-Type": "application/json"
                },
                timeout=60.0
            )
        return self._api_client

    async def embed(self, text: str) -> List[float]:
        """
        单条文本向量化

        Args:
            text: 待转换的文本

        Returns:
            List[float]: 文本的向量表示
        """
        if self.use_local:
            return (await self._embed_local([text]))[0]
        else:
            return (await self._embed_api([text]))[0]

    async def embed_batch(self, texts: List[str]) -> List[List[float]]:
        """
        批量文本向量化

        Args:
            texts: 待转换的文本列表

        Returns:
            List[List[float]]: 文本对应的向量列表
        """
        if self.use_local:
            return await self._embed_local(texts)
        else:
            return await self._embed_api(texts)

    async def _embed_local(self, texts: List[str]) -> List[List[float]]:
        """
        本地模型向量化（在线程池中运行，避免阻塞事件循环）

        Args:
            texts: 待转换的文本列表

        Returns:
            List[List[float]]: 向量列表
        """
        self._load_local_model()

        # sentence-transformers 是同步的 CPU 密集操作，放到线程池中执行
        import asyncio

        def _encode():
            return self._local_model.encode(
                texts,
                normalize_embeddings=self.normalize,
                show_progress_bar=False,
                batch_size=32,
                convert_to_numpy=True
            )

        embeddings = await asyncio.to_thread(_encode)

        # 转换为列表格式
        return embeddings.tolist()

    async def _embed_api(self, texts: List[str]) -> List[List[float]]:
        """
        API 模式向量化

        Args:
            texts: 待转换的文本列表

        Returns:
            List[List[float]]: 向量列表
        """
        # 批量限制
        if len(texts) > 100:
            results = []
            for i in range(0, len(texts), 100):
                batch = texts[i:i + 100]
                results.extend(await self._embed_api_batch(batch))
            return results

        return await self._embed_api_batch(texts)

    async def _embed_api_batch(self, texts: List[str]) -> List[List[float]]:
        """API 批量向量化"""
        response = await self.api_client.post(
            "/embeddings",
            json={
                "model": self.model_name,
                "input": texts
            }
        )
        response.raise_for_status()

        result = response.json()

        # 按 index 排序，确保返回顺序与输入一致
        embeddings = [None] * len(texts)
        for item in result["data"]:
            idx = item["index"]
            embeddings[idx] = item["embedding"]

        return embeddings

    async def compute_similarity(self, text1: str, text2: str) -> float:
        """
        计算两条文本的相似度（余弦相似度）

        Args:
            text1: 文本1
            text2: 文本2

        Returns:
            float: 相似度分数
        """
        emb1, emb2 = await self.embed_batch([text1, text2])

        # 余弦相似度
        vec1 = np.array(emb1)
        vec2 = np.array(emb2)

        # 如果已经归一化，直接点积即可
        if self.normalize:
            similarity = np.dot(vec1, vec2)
        else:
            dot_product = np.dot(vec1, vec2)
            norm1 = np.linalg.norm(vec1)
            norm2 = np.linalg.norm(vec2)
            similarity = dot_product / (norm1 * norm2)

        return float(similarity)

    async def close(self):
        """关闭资源"""
        if self._api_client:
            await self._api_client.aclose()
            self._api_client = None
        self._local_model = None


# 全局单例
_embedding_model: Optional[EmbeddingModel] = None


def get_embedding_model() -> EmbeddingModel:
    """获取嵌入模型单例"""
    global _embedding_model
    if _embedding_model is None:
        _embedding_model = EmbeddingModel()
    return _embedding_model
