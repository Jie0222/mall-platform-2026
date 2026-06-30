# -*- coding: utf-8 -*-
"""
Chat API - 对话接口
提供智能客服对话、商品推荐等功能
"""

from typing import List, Optional, Dict, Any
from fastapi import APIRouter, HTTPException, BackgroundTasks
from fastapi.responses import StreamingResponse
from pydantic import BaseModel, Field
import json
import asyncio

from rag.llm import ChatModel, EmbeddingModel, get_chat_model
from rag.nlp import GoodsSearcher, get_search_engine
from memory import MemoryService, get_memory_service
from common.settings import settings

router = APIRouter(prefix="/chat", tags=["对话"])


# ==================== 请求/响应模型 ====================

class ChatRequest(BaseModel):
    """对话请求"""
    question: str = Field(..., description="用户问题")
    user_id: str = Field(..., description="用户ID")
    chat_id: Optional[str] = Field(None, description="对话会话ID")
    stream: bool = Field(True, description="是否流式返回")
    top_k: int = Field(5, description="检索商品数量")
    temperature: Optional[float] = Field(None, description="LLM 温度参数")


class ChatResponse(BaseModel):
    """对话响应"""
    answer: str = Field(..., description="LLM 回答")
    references: List[Dict[str, Any]] = Field(default_factory=list, description="引用的商品")
    conversation_id: str = Field(..., description="对话会话ID")


class GoodsIndexRequest(BaseModel):
    """商品索引请求"""
    goods_id: str = Field(..., description="商品ID")
    goods_name: str = Field(..., description="商品名称")
    description: str = Field(..., description="商品描述")
    category: str = Field(..., description="商品分类")
    price: float = Field(..., description="商品价格")
    tags: List[str] = Field(default_factory=list, description="商品标签")


class RetrievalRequest(BaseModel):
    """检索请求"""
    query: str = Field(..., description="查询文本")
    top_k: int = Field(5, description="返回数量")
    filters: Optional[Dict[str, Any]] = Field(None, description="过滤条件")


# ==================== 系统提示词 ====================

SYSTEM_PROMPT = """你是一个专业的电商智能客服助手，名字叫"小R"。

你的职责：
1. 回答用户关于商品的问题
2. 根据用户需求推荐合适的商品
3. 提供购物建议和解答疑惑

回答要求：
1. 友好、耐心、专业
2. 基于提供的商品信息回答，不要编造信息
3. 如果商品信息不足，如实告知用户
4. 适当时候可以主动推荐相关商品
5. 回答要简洁清晰，突出商品卖点

当有商品信息时，请参考以下格式：
【商品名称】xxx
【价格】xxx元
【特点】xxx

开始对话吧，有什么可以帮到您的？
"""


# ==================== API 路由 ====================

@router.post("/completions", response_model=ChatResponse)
async def chat_completions(request: ChatRequest):
    """
    智能对话接口（核心接口）

    流程：
    1. 获取用户对话历史
    2. 检索相关商品
    3. 构建提示词
    4. 调用 LLM 生成回答
    5. 保存对话到记忆
    """
    try:
        # 初始化服务
        chat_model = get_chat_model()
        searcher = GoodsSearcher()
        memory = get_memory_service()

        # 1. 检索相关商品
        goods_results = await searcher.search_goods(
            query=request.question,
            top_k=request.top_k
        )

        # 2. 获取对话历史（按 conversation_id 隔离）
        history = await memory.get_context(
            request.user_id,
            window_size=10,
            conversation_id=request.chat_id
        )

        # 3. 构建商品上下文
        goods_context = ""
        references = []

        if goods_results:
            goods_context = "\n\n根据您的需求，我为您找到以下商品：\n\n"
            for i, goods in enumerate(goods_results, 1):
                goods_context += f"{i}. 【{goods.goods_name}】- ¥{goods.price}\n"
                goods_context += f"   {goods.description[:100]}...\n\n"

                references.append({
                    "goods_id": goods.goods_id,
                    "goods_name": goods.goods_name,
                    "price": goods.price,
                    "category": goods.category,
                    "description": goods.description[:200],
                    "score": goods.score
                })

        # 4. 构建用户消息（包含商品上下文）
        user_message = request.question
        if goods_context:
            user_message = f"""用户问题：{request.question}

{goods_context}

请根据以上商品信息回答用户问题。如果有合适的商品，请推荐给用户。
"""

        # 5. 调用 LLM 生成回答
        answer_content = ""

        if request.stream:
            # 流式模式
            async for chunk in chat_model.stream_chat(
                message=user_message,
                history=history,
                system_prompt=SYSTEM_PROMPT,
                temperature=request.temperature or settings.llm_temperature
            ):
                answer_content += chunk
        else:
            response = await chat_model.chat(
                message=user_message,
                history=history,
                system_prompt=SYSTEM_PROMPT,
                temperature=request.temperature or settings.llm_temperature
            )
            answer_content = response.content

        # 6. 保存对话到记忆
        await memory.add_message(
            user_id=request.user_id,
            role="user",
            content=request.question,
            conversation_id=request.chat_id
        )
        await memory.add_message(
            user_id=request.user_id,
            role="assistant",
            content=answer_content,
            metadata={"references": references},
            conversation_id=request.chat_id
        )

        # 7. 返回响应
        return ChatResponse(
            answer=answer_content,
            references=references,
            conversation_id=request.chat_id or "default"
        )

    except Exception as e:
        raise HTTPException(status_code=500, detail=f"对话服务异常: {str(e)}")


@router.post("/completions/stream")
async def chat_completions_stream(request: ChatRequest):
    """
    流式对话接口（SSE）

    返回 Server-Sent Events 格式的流式响应
    """
    async def generate():
        try:
            chat_model = get_chat_model()
            searcher = GoodsSearcher()
            memory = get_memory_service()

            # 检索商品
            goods_results = await searcher.search_goods(
                query=request.question,
                top_k=request.top_k
            )

            # 构建上下文
            goods_context = ""
            references = []

            if goods_results:
                goods_context = "\n\n根据您的需求，我为您找到以下商品：\n\n"
                for i, goods in enumerate(goods_results, 1):
                    goods_context += f"{i}. 【{goods.goods_name}】- ¥{goods.price}\n"
                    goods_context += f"   {goods.description[:100]}...\n\n"

                    references.append({
                        "goods_id": goods.goods_id,
                        "goods_name": goods.goods_name,
                        "price": goods.price
                    })

            # 获取历史对话（按 conversation_id 隔离）
            history = await memory.get_context(
                request.user_id,
                window_size=10,
                conversation_id=request.chat_id
            )

            user_message = request.question
            if goods_context:
                user_message = f"""用户问题：{request.question}

{goods_context}

请根据以上商品信息回答用户问题。如果有合适的商品，请推荐给用户。
"""

            # 保存用户消息
            await memory.add_message(
                user_id=request.user_id,
                role="user",
                content=request.question,
                conversation_id=request.chat_id
            )

            # 流式生成
            answer = ""
            async for chunk in chat_model.stream_chat(
                message=user_message,
                history=history,
                system_prompt=SYSTEM_PROMPT,
                temperature=request.temperature or settings.llm_temperature
            ):
                answer += chunk
                # 发送 SSE 事件
                yield f"data: {json.dumps({'content': chunk, 'type': 'chunk'}, ensure_ascii=False)}\n\n"

            # 保存助手回复
            await memory.add_message(
                user_id=request.user_id,
                role="assistant",
                content=answer,
                metadata={"references": references},
                conversation_id=request.chat_id
            )

            # 发送完成事件
            yield f"data: {json.dumps({'type': 'done', 'references': references}, ensure_ascii=False)}\n\n"

        except Exception as e:
            yield f"data: {json.dumps({'type': 'error', 'error': str(e)}, ensure_ascii=False)}\n\n"

    return StreamingResponse(
        generate(),
        media_type="text/event-stream",
        headers={
            "Cache-Control": "no-cache",
            "Connection": "keep-alive",
            "X-Accel-Buffering": "no"
        }
    )


@router.get("/history")
async def get_chat_history(
    user_id: str,
    limit: int = 50,
    offset: int = 0,
    conversation_id: Optional[str] = None
):
    """
    获取对话历史

    Args:
        user_id: 用户ID
        limit: 返回数量
        offset: 偏移量
        conversation_id: 会话ID（为空时使用 default）
    """
    try:
        memory = get_memory_service()
        history = await memory.get_history(
            user_id, limit=limit, offset=offset, conversation_id=conversation_id
        )

        return {
            "code": 0,
            "message": "success",
            "data": [
                {
                    "role": msg.role,
                    "content": msg.content,
                    "timestamp": msg.timestamp,
                    "metadata": msg.metadata
                }
                for msg in history
            ]
        }
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@router.delete("/history")
async def clear_chat_history(
    user_id: str,
    conversation_id: Optional[str] = None
):
    """
    清空对话历史

    Args:
        user_id: 用户ID
        conversation_id: 会话ID
            - 指定会话ID：仅清空该会话
            - 为空：清空所有会话
    """
    try:
        memory = get_memory_service()
        await memory.clear(user_id, conversation_id=conversation_id)

        return {
            "code": 0,
            "message": "success"
        }
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


# ==================== 商品检索接口 ====================

@router.post("/retrieval")
async def retrieval(request: RetrievalRequest):
    """
    商品向量检索

    根据查询文本检索相关商品
    """
    try:
        searcher = GoodsSearcher()

        results = await searcher.search_goods(
            query=request.query,
            top_k=request.top_k,
            filters=request.filters
        )

        return {
            "code": 0,
            "message": "success",
            "data": [
                {
                    "goods_id": goods.goods_id,
                    "goods_name": goods.goods_name,
                    "description": goods.description,
                    "category": goods.category,
                    "price": goods.price,
                    "tags": goods.tags,
                    "score": goods.score
                }
                for goods in results
            ]
        }
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


# ==================== 商品索引接口 ====================

@router.post("/goods/index")
async def index_goods(request: GoodsIndexRequest):
    """
    商品入库（创建向量索引）

    将商品描述向量化后存入 ES
    """
    try:
        # 初始化
        embedder = EmbeddingModel()
        engine = get_search_engine()

        # 1. 创建索引（如果不存在）
        await engine.create_index()

        # 2. 向量化商品描述
        text_to_embed = f"{request.goods_name} {request.description} {' '.join(request.tags)}"
        vector = await embedder.embed(text_to_embed)

        # 3. 存入 ES
        await engine.index_goods(
            goods_id=request.goods_id,
            goods_name=request.goods_name,
            description=request.description,
            category=request.category,
            price=request.price,
            tags=request.tags,
            vector=vector
        )

        return {
            "code": 0,
            "message": "success",
            "data": {
                "goods_id": request.goods_id,
                "vector_dimension": len(vector)
            }
        }

    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@router.post("/goods/batch_index")
async def batch_index_goods(requests: List[GoodsIndexRequest]):
    """
    批量商品入库
    """
    try:
        embedder = EmbeddingModel()
        engine = get_search_engine()

        # 创建索引
        await engine.create_index()

        results = []
        for request in requests:
            # 向量化
            text_to_embed = f"{request.goods_name} {request.description} {' '.join(request.tags)}"
            vector = await embedder.embed(text_to_embed)

            # 存入
            await engine.index_goods(
                goods_id=request.goods_id,
                goods_name=request.goods_name,
                description=request.description,
                category=request.category,
                price=request.price,
                tags=request.tags,
                vector=vector
            )

            results.append({"goods_id": request.goods_id, "status": "success"})

        return {
            "code": 0,
            "message": "success",
            "data": {
                "total": len(requests),
                "results": results
            }
        }

    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))