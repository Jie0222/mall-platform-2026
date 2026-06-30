# -*- coding: utf-8 -*-
"""
Conversation API - 会话管理接口
提供多会话的创建/列表/删除/重命名、消息历史查询
"""

from typing import Optional, List, Dict, Any
from fastapi import APIRouter, HTTPException, Query
from pydantic import BaseModel, Field

from memory import get_memory_service

router = APIRouter(prefix="/conversations", tags=["会话管理"])


# ==================== 请求/响应模型 ====================

class CreateConversationRequest(BaseModel):
    """创建会话请求"""
    user_id: str = Field(..., description="用户ID")
    title: Optional[str] = Field(None, description="会话标题（为空使用默认标题）")
    conversation_id: Optional[str] = Field(None, description="自定义会话ID（为空自动生成）")


class UpdateTitleRequest(BaseModel):
    """修改标题请求"""
    title: str = Field(..., description="新标题")


class ConversationItem(BaseModel):
    """会话列表项"""
    conversation_id: str
    title: str
    created_at: str
    updated_at: str
    last_message: str = ""
    message_count: int = 0


class ConversationListResponse(BaseModel):
    """会话列表响应"""
    code: int = 0
    message: str = "success"
    data: List[ConversationItem] = Field(default_factory=list)


# ==================== API 路由 ====================

@router.post("", response_model=Dict[str, Any])
async def create_conversation(request: CreateConversationRequest):
    """
    创建新会话

    - 如果不指定 conversation_id，将自动生成
    - 如果不指定 title，将使用"新会话"作为默认标题
    - 用户首条消息发送后会自动用消息内容更新标题
    """
    try:
        memory = get_memory_service()
        info = await memory.create_conversation(
            user_id=request.user_id,
            title=request.title,
            conversation_id=request.conversation_id
        )
        return {
            "code": 0,
            "message": "success",
            "data": {
                "conversation_id": info.conversation_id,
                "title": info.title,
                "created_at": info.created_at,
                "updated_at": info.updated_at,
                "message_count": info.message_count,
                "last_message": info.last_message
            }
        }
    except Exception as e:
        raise HTTPException(status_code=500, detail=f"创建会话失败: {str(e)}")


@router.get("", response_model=ConversationListResponse)
async def list_conversations(
    user_id: str = Query(..., description="用户ID")
):
    """
    获取用户所有会话列表（按更新时间倒序）
    """
    try:
        memory = get_memory_service()
        conversations = await memory.list_conversations(user_id)
        return ConversationListResponse(
            code=0,
            message="success",
            data=[
                ConversationItem(
                    conversation_id=c.conversation_id,
                    title=c.title,
                    created_at=c.created_at,
                    updated_at=c.updated_at,
                    last_message=c.last_message,
                    message_count=c.message_count
                )
                for c in conversations
            ]
        )
    except Exception as e:
        raise HTTPException(status_code=500, detail=f"获取会话列表失败: {str(e)}")


@router.get("/{conversation_id}")
async def get_conversation(
    conversation_id: str,
    user_id: str = Query(..., description="用户ID")
):
    """获取单个会话详情"""
    try:
        memory = get_memory_service()
        info = await memory.get_conversation(user_id, conversation_id)
        if not info:
            raise HTTPException(status_code=404, detail="会话不存在")
        return {
            "code": 0,
            "message": "success",
            "data": {
                "conversation_id": info.conversation_id,
                "title": info.title,
                "created_at": info.created_at,
                "updated_at": info.updated_at,
                "last_message": info.last_message,
                "message_count": info.message_count,
                "status": info.status
            }
        }
    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=f"获取会话失败: {str(e)}")


@router.patch("/{conversation_id}/title")
async def update_conversation_title(
    conversation_id: str,
    request: UpdateTitleRequest,
    user_id: str = Query(..., description="用户ID")
):
    """修改会话标题"""
    try:
        memory = get_memory_service()
        ok = await memory.update_conversation_title(
            user_id=user_id,
            conversation_id=conversation_id,
            title=request.title
        )
        if not ok:
            raise HTTPException(status_code=500, detail="修改标题失败")
        return {"code": 0, "message": "success"}
    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=f"修改标题失败: {str(e)}")


@router.delete("/{conversation_id}")
async def delete_conversation(
    conversation_id: str,
    user_id: str = Query(..., description="用户ID")
):
    """
    删除会话（同时清空会话内的所有消息）
    """
    try:
        memory = get_memory_service()
        ok = await memory.delete_conversation(user_id, conversation_id)
        if not ok:
            raise HTTPException(status_code=500, detail="删除会话失败")
        return {"code": 0, "message": "success"}
    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=f"删除会话失败: {str(e)}")


@router.get("/{conversation_id}/messages")
async def get_conversation_messages(
    conversation_id: str,
    user_id: str = Query(..., description="用户ID"),
    limit: int = Query(50, ge=1, le=200, description="返回数量"),
    offset: int = Query(0, ge=0, description="偏移量")
):
    """获取会话消息历史"""
    try:
        memory = get_memory_service()
        history = await memory.get_history(
            user_id=user_id,
            limit=limit,
            offset=offset,
            conversation_id=conversation_id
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
        raise HTTPException(status_code=500, detail=f"获取消息历史失败: {str(e)}")


@router.delete("/{conversation_id}/messages")
async def clear_conversation_messages(
    conversation_id: str,
    user_id: str = Query(..., description="用户ID")
):
    """清空会话内所有消息（保留会话本身）"""
    try:
        memory = get_memory_service()
        ok = await memory.clear(user_id, conversation_id=conversation_id)
        if not ok:
            raise HTTPException(status_code=500, detail="清空消息失败")
        return {"code": 0, "message": "success"}
    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(status_code=500, detail=f"清空消息失败: {str(e)}")
