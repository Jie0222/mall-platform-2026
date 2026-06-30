# -*- coding: utf-8 -*-
"""
SearchEngine - 搜索引擎封装
内存版向量检索（替代 Elasticsearch，无需额外服务）
"""

from typing import List, Dict, Any, Optional
from dataclasses import dataclass
import numpy as np
import asyncio
import time


@dataclass
class SearchResult:
    """搜索结果"""
    goods_id: str
    goods_name: str
    description: str
    category: str
    price: float
    tags: List[str]
    score: float
    highlight: Optional[str] = None


@dataclass
class SearchResponse:
    """搜索响应"""
    total: int
    results: List[SearchResult]
    query_time: float


class SearchEngine:
    """
    内存版搜索引擎（无需 Elasticsearch）
    
    将商品向量存储在内存中，使用余弦相似度进行检索。
    适合商品数量较少（<10000）的场景。
    """

    # 类级别的共享存储（所有实例共享）
    _goods_store: Dict[str, Dict[str, Any]] = {}  # goods_id -> {info, vector}

    def __init__(self, index_name: Optional[str] = None):
        self.index_name = index_name or "goods"
        self.dimension = 512  # bge-small-zh-v1.5 的维度

    async def search(
        self,
        query_vector: List[float],
        top_k: int = 10,
        filters: Optional[Dict[str, Any]] = None,
        min_score: float = 0.0
    ) -> SearchResponse:
        """向量相似度搜索"""
        start_time = time.time()

        if not self._goods_store:
            return SearchResponse(total=0, results=[], query_time=0)

        query_vec = np.array(query_vector, dtype=np.float32)
        query_norm = np.linalg.norm(query_vec)
        if query_norm == 0:
            return SearchResponse(total=0, results=[], query_time=0)

        scored = []
        for goods_id, item in self._goods_store.items():
            # 应用过滤条件
            if filters:
                info = item["info"]
                skip = False
                for k, v in filters.items():
                    if info.get(k) != v:
                        skip = True
                        break
                if skip:
                    continue

            vec = item["vector"]
            vec_norm = np.linalg.norm(vec)
            if vec_norm == 0:
                continue
            # 余弦相似度
            score = float(np.dot(query_vec, vec) / (query_norm * vec_norm))
            if score >= min_score:
                scored.append((goods_id, score))

        scored.sort(key=lambda x: x[1], reverse=True)
        scored = scored[:top_k]

        results = []
        for goods_id, score in scored:
            info = self._goods_store[goods_id]["info"]
            results.append(SearchResult(
                goods_id=info.get("goods_id", ""),
                goods_name=info.get("goods_name", ""),
                description=info.get("description", ""),
                category=info.get("category", ""),
                price=float(info.get("price", 0)),
                tags=info.get("tags", []),
                score=score
            ))

        query_time = (time.time() - start_time) * 1000
        return SearchResponse(total=len(results), results=results, query_time=query_time)

    async def hybrid_search(
        self,
        query: str,
        query_vector: List[float],
        top_k: int = 10,
        filters: Optional[Dict[str, Any]] = None,
        vector_weight: float = 0.7,
        keyword_weight: float = 0.3
    ) -> SearchResponse:
        """混合搜索（向量 + 关键词）"""
        start_time = time.time()

        if not self._goods_store:
            return SearchResponse(total=0, results=[], query_time=0)

        query_vec = np.array(query_vector, dtype=np.float32)
        query_norm = np.linalg.norm(query_vec)

        query_lower = query.lower()
        scored = []

        for goods_id, item in self._goods_store.items():
            info = item["info"]
            
            # 应用过滤条件
            if filters:
                skip = False
                for k, v in filters.items():
                    if info.get(k) != v:
                        skip = True
                        break
                if skip:
                    continue

            # 向量分数
            vec_score = 0.0
            if query_norm > 0:
                vec = item["vector"]
                vec_norm = np.linalg.norm(vec)
                if vec_norm > 0:
                    vec_score = float(np.dot(query_vec, vec) / (query_norm * vec_norm))

            # 关键词分数
            kw_score = 0.0
            name = info.get("goods_name", "").lower()
            desc = info.get("description", "").lower()
            tags = " ".join(info.get("tags", []) or []).lower()
            
            if query_lower in name:
                kw_score += 2.0
            if query_lower in desc:
                kw_score += 1.0
            if query_lower in tags:
                kw_score += 1.5
            # 分词匹配
            for word in query_lower.split():
                if word in name or word in desc:
                    kw_score += 0.5

            total_score = vector_weight * vec_score + keyword_weight * kw_score
            if total_score > 0:
                scored.append((goods_id, total_score))

        scored.sort(key=lambda x: x[1], reverse=True)
        scored = scored[:top_k]

        results = []
        for goods_id, score in scored:
            info = self._goods_store[goods_id]["info"]
            results.append(SearchResult(
                goods_id=info.get("goods_id", ""),
                goods_name=info.get("goods_name", ""),
                description=info.get("description", ""),
                category=info.get("category", ""),
                price=float(info.get("price", 0)),
                tags=info.get("tags", []),
                score=score
            ))

        query_time = (time.time() - start_time) * 1000
        return SearchResponse(total=len(results), results=results, query_time=query_time)

    async def create_index(self):
        """创建索引（内存版无需创建）"""
        pass

    async def index_goods(
        self,
        goods_id: str,
        goods_name: str,
        description: str,
        category: str,
        price: float,
        tags: List[str],
        vector: List[float]
    ):
        """将商品添加到索引"""
        self._goods_store[goods_id] = {
            "info": {
                "goods_id": goods_id,
                "goods_name": goods_name,
                "description": description,
                "category": category,
                "price": price,
                "tags": tags or []
            },
            "vector": np.array(vector, dtype=np.float32)
        }

    async def delete_goods(self, goods_id: str):
        """从索引中删除商品"""
        self._goods_store.pop(goods_id, None)

    async def close(self):
        """关闭客户端（内存版无需关闭）"""
        pass

    @classmethod
    def get_count(cls):
        """获取索引中的商品数量"""
        return len(cls._goods_store)


class GoodsSearcher:
    """
    商品搜索器（简化版）
    """

    def __init__(self):
        self.engine = SearchEngine()
        self._embedding_model = None

    @property
    def embedding_model(self):
        """懒加载嵌入模型"""
        if self._embedding_model is None:
            from rag.llm import EmbeddingModel
            self._embedding_model = EmbeddingModel()
        return self._embedding_model

    async def search_goods(
        self,
        query: str,
        top_k: int = 5,
        filters: Optional[Dict[str, Any]] = None
    ) -> List[SearchResult]:
        """搜索商品"""
        # 1. 将查询文本向量化
        query_vector = await self.embedding_model.embed(query)

        # 2. 混合搜索
        response = await self.engine.hybrid_search(
            query=query,
            query_vector=query_vector,
            top_k=top_k,
            filters=filters
        )

        return response.results

    async def close(self):
        """关闭资源"""
        await self.engine.close()
        if self._embedding_model:
            await self._embedding_model.close()


# 全局单例
_search_engine: Optional[SearchEngine] = None


def get_search_engine() -> SearchEngine:
    """获取搜索引擎单例"""
    global _search_engine
    if _search_engine is None:
        _search_engine = SearchEngine()
    return _search_engine
