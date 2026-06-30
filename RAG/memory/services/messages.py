# -*- coding: utf-8 -*-
"""
MemoryService - 对话记忆服务
管理用户对话历史和上下文，支持多会话管理
"""

from typing import List, Dict, Any, Optional, Tuple
from dataclasses import dataclass
from datetime import datetime
import json
import uuid
import redis.asyncio as redis
from common.settings import settings
from common.constants import MessageRole


@dataclass
class MemoryMessage:
    """记忆消息"""
    role: str                           # system / user / assistant
    content: str                        # 消息内容
    timestamp: Optional[str] = None     # 时间戳
    metadata: Optional[Dict[str, Any]] = None  # 元数据


@dataclass
class ConversationInfo:
    """会话信息"""
    conversation_id: str
    title: str
    created_at: str
    updated_at: str
    last_message: str
    message_count: int
    status: int = 1                     # 1=活跃 0=已删除


class MemoryService:
    """
    对话记忆服务

    管理用户对话历史，支持：
    - 多会话管理（创建/切换/删除/重命名）
    - 保存对话消息
    - 获取对话历史
    - 上下文窗口管理
    - Redis 持久化

    Redis Key 设计：
        crmeb:memory:{user_id}:{conversation_id}:history   # 会话消息列表 (List)
        crmeb:memory:{user_id}:conversations               # 会话元数据 (Hash, field=conversation_id, value=JSON)
    """

    # Redis key 前缀
    KEY_PREFIX = "crmeb:memory:"
    HISTORY_KEY = "history"
    CONTEXT_KEY = "context"
    CONVERSATIONS_KEY = "conversations"      # 用户会话元数据 Hash

    # 默认配置
    DEFAULT_WINDOW_SIZE = 10            # 默认上下文窗口大小
    MAX_HISTORY_SIZE = 100             # 最大历史记录数
    DEFAULT_TTL = 86400 * 7            # 默认过期时间（7天）

    # 默认会话 ID（向后兼容）
    DEFAULT_CONVERSATION_ID = "default"

    # 默认标题长度（截取首条用户消息）
    DEFAULT_TITLE_LENGTH = 20

    def __init__(self):
        self._redis_client = None

    @property
    def redis_client(self):
        """懒加载 Redis 客户端"""
        if self._redis_client is None:
            self._redis_client = redis.Redis(
                host=settings.redis_host,
                port=settings.redis_port,
                password=settings.redis_password or None,
                db=settings.redis_db,
                decode_responses=True
            )
        return self._redis_client

    def _get_key(self, user_id: str, conversation_id: str = None,
                 key_type: str = HISTORY_KEY) -> str:
        """获取 Redis key（含会话维度）"""
        cid = conversation_id or self.DEFAULT_CONVERSATION_ID
        return f"{self.KEY_PREFIX}{user_id}:{cid}:{key_type}"

    def _get_conversations_key(self, user_id: str) -> str:
        """获取用户会话元数据 Hash key"""
        return f"{self.KEY_PREFIX}{user_id}:{self.CONVERSATIONS_KEY}"

    # ==================== 会话管理 ====================

    async def create_conversation(
        self,
        user_id: str,
        title: Optional[str] = None,
        conversation_id: Optional[str] = None
    ) -> ConversationInfo:
        """
        创建新会话

        Args:
            user_id: 用户ID
            title: 会话标题（为空时使用默认标题）
            conversation_id: 自定义会话ID（为空则自动生成）

        Returns:
            ConversationInfo: 会话信息
        """
        try:
            cid = conversation_id or f"conv_{uuid.uuid4().hex[:12]}"
            now = datetime.now().isoformat()

            info = ConversationInfo(
                conversation_id=cid,
                title=title or "新会话",
                created_at=now,
                updated_at=now,
                last_message="",
                message_count=0,
                status=1
            )

            # 存入会话元数据 Hash
            conv_key = self._get_conversations_key(user_id)
            await self.redis_client.hset(
                conv_key,
                cid,
                json.dumps(info.__dict__, ensure_ascii=False)
            )
            await self.redis_client.expire(conv_key, self.DEFAULT_TTL)

            return info
        except Exception as e:
            print(f"创建会话失败: {e}")
            raise

    async def list_conversations(self, user_id: str) -> List[ConversationInfo]:
        """
        获取用户所有会话列表（按更新时间倒序）

        Args:
            user_id: 用户ID

        Returns:
            List[ConversationInfo]: 会话列表
        """
        try:
            conv_key = self._get_conversations_key(user_id)
            all_convs = await self.redis_client.hgetall(conv_key)

            results = []
            for cid, info_str in all_convs.items():
                try:
                    info_dict = json.loads(info_str)
                    if info_dict.get("status", 1) == 1:
                        results.append(ConversationInfo(**info_dict))
                except Exception:
                    continue

            # 按 updated_at 倒序
            results.sort(key=lambda x: x.updated_at, reverse=True)
            return results
        except Exception as e:
            print(f"获取会话列表失败: {e}")
            return []

    async def get_conversation(
        self,
        user_id: str,
        conversation_id: str
    ) -> Optional[ConversationInfo]:
        """获取单个会话信息"""
        try:
            conv_key = self._get_conversations_key(user_id)
            info_str = await self.redis_client.hget(conv_key, conversation_id)
            if not info_str:
                return None
            info_dict = json.loads(info_str)
            return ConversationInfo(**info_dict)
        except Exception:
            return None

    async def update_conversation_title(
        self,
        user_id: str,
        conversation_id: str,
        title: str
    ) -> bool:
        """
        修改会话标题

        Args:
            user_id: 用户ID
            conversation_id: 会话ID
            title: 新标题

        Returns:
            bool: 是否成功
        """
        try:
            info = await self.get_conversation(user_id, conversation_id)
            if not info:
                # 不存在则创建
                await self.create_conversation(
                    user_id, title=title, conversation_id=conversation_id
                )
                return True

            info.title = title
            info.updated_at = datetime.now().isoformat()

            conv_key = self._get_conversations_key(user_id)
            await self.redis_client.hset(
                conv_key,
                conversation_id,
                json.dumps(info.__dict__, ensure_ascii=False)
            )
            return True
        except Exception as e:
            print(f"修改会话标题失败: {e}")
            return False

    async def delete_conversation(
        self,
        user_id: str,
        conversation_id: str
    ) -> bool:
        """
        删除会话（同时清空会话消息）

        Args:
            user_id: 用户ID
            conversation_id: 会话ID

        Returns:
            bool: 是否成功
        """
        try:
            # 1. 删除会话消息
            history_key = self._get_key(user_id, conversation_id)
            await self.redis_client.delete(history_key)

            # 2. 从会话元数据 Hash 中删除
            conv_key = self._get_conversations_key(user_id)
            await self.redis_client.hdel(conv_key, conversation_id)
            return True
        except Exception as e:
            print(f"删除会话失败: {e}")
            return False

    async def _touch_conversation(
        self,
        user_id: str,
        conversation_id: str,
        last_message: str
    ) -> None:
        """更新会话元数据（消息数、最后消息、更新时间）"""
        try:
            info = await self.get_conversation(user_id, conversation_id)
            now = datetime.now().isoformat()

            if info is None:
                # 自动创建会话（向后兼容旧调用）
                auto_title = last_message[:self.DEFAULT_TITLE_LENGTH] or "新会话"
                await self.create_conversation(
                    user_id,
                    title=auto_title,
                    conversation_id=conversation_id
                )
                info = await self.get_conversation(user_id, conversation_id)
                if info is None:
                    return
                info.message_count = 1
                info.last_message = last_message[:100]
                info.updated_at = now
                # 如果是首条消息且标题是默认值，则用消息内容更新标题
                if info.title == "新会话":
                    info.title = auto_title
            else:
                info.message_count = (info.message_count or 0) + 1
                info.last_message = last_message[:100]
                info.updated_at = now
                # 如果标题仍是默认值或为空，自动用首条用户消息更新
                if (not info.title or info.title == "新会话") and last_message:
                    info.title = last_message[:self.DEFAULT_TITLE_LENGTH]

            conv_key = self._get_conversations_key(user_id)
            await self.redis_client.hset(
                conv_key,
                conversation_id,
                json.dumps(info.__dict__, ensure_ascii=False)
            )
            await self.redis_client.expire(conv_key, self.DEFAULT_TTL)
        except Exception as e:
            print(f"更新会话元数据失败: {e}")

    # ==================== 消息管理 ====================

    async def add_message(
        self,
        user_id: str,
        role: str,
        content: str,
        metadata: Optional[Dict[str, Any]] = None,
        conversation_id: Optional[str] = None
    ) -> bool:
        """
        添加对话消息

        Args:
            user_id: 用户ID
            role: 消息角色（user / assistant / system）
            content: 消息内容
            metadata: 额外元数据
            conversation_id: 会话ID（为空使用 default）

        Returns:
            bool: 是否成功
        """
        try:
            cid = conversation_id or self.DEFAULT_CONVERSATION_ID
            key = self._get_key(user_id, cid)

            # 构建消息
            message = {
                "role": role,
                "content": content,
                "timestamp": datetime.now().isoformat(),
                "metadata": metadata or {}
            }

            # 添加到列表
            await self.redis_client.rpush(key, json.dumps(message, ensure_ascii=False))

            # 限制历史长度
            history_len = await self.redis_client.llen(key)
            if history_len > self.MAX_HISTORY_SIZE:
                await self.redis_client.ltrim(key, history_len - self.MAX_HISTORY_SIZE, -1)

            # 设置过期时间
            await self.redis_client.expire(key, self.DEFAULT_TTL)

            # 更新会话元数据
            await self._touch_conversation(user_id, cid, content)

            return True

        except Exception as e:
            print(f"保存消息失败: {e}")
            return False

    async def get_history(
        self,
        user_id: str,
        limit: int = 10,
        offset: int = 0,
        conversation_id: Optional[str] = None
    ) -> List[MemoryMessage]:
        """
        获取对话历史

        Args:
            user_id: 用户ID
            limit: 返回数量
            offset: 偏移量
            conversation_id: 会话ID（为空使用 default）

        Returns:
            List[MemoryMessage]: 对话历史列表
        """
        try:
            cid = conversation_id or self.DEFAULT_CONVERSATION_ID
            key = self._get_key(user_id, cid)

            # 从后往前取（最新的在后面）
            messages = await self.redis_client.lrange(
                key, -(limit + offset), -1 - offset if offset > 0 else -1
            )

            results = []
            for msg_str in reversed(messages):
                msg_dict = json.loads(msg_str)
                results.append(MemoryMessage(
                    role=msg_dict["role"],
                    content=msg_dict["content"],
                    timestamp=msg_dict.get("timestamp"),
                    metadata=msg_dict.get("metadata")
                ))

            return results

        except Exception as e:
            print(f"获取历史失败: {e}")
            return []

    async def get_context(
        self,
        user_id: str,
        window_size: int = None,
        conversation_id: Optional[str] = None
    ) -> List[Dict[str, str]]:
        """
        获取上下文（用于 LLM 对话）

        Args:
            user_id: 用户ID
            window_size: 上下文窗口大小
            conversation_id: 会话ID（为空使用 default）

        Returns:
            List[Dict[str, str]]: 格式化的对话上下文
        """
        window_size = window_size or self.DEFAULT_WINDOW_SIZE
        history = await self.get_history(
            user_id, limit=window_size, conversation_id=conversation_id
        )

        # 转换为 LLM 需要的格式
        context = []
        for msg in history:
            context.append({
                "role": msg.role,
                "content": msg.content
            })

        return context

    async def clear(
        self,
        user_id: str,
        conversation_id: Optional[str] = None
    ) -> bool:
        """
        清空对话历史

        Args:
            user_id: 用户ID
            conversation_id: 会话ID
                - 指定会话ID：仅清空该会话
                - 为空：清空所有会话（含元数据）

        Returns:
            bool: 是否成功
        """
        try:
            if conversation_id:
                # 仅清空指定会话的消息
                key = self._get_key(user_id, conversation_id)
                await self.redis_client.delete(key)

                # 重置会话元数据计数
                info = await self.get_conversation(user_id, conversation_id)
                if info:
                    info.message_count = 0
                    info.last_message = ""
                    info.updated_at = datetime.now().isoformat()
                    conv_key = self._get_conversations_key(user_id)
                    await self.redis_client.hset(
                        conv_key, conversation_id,
                        json.dumps(info.__dict__, ensure_ascii=False)
                    )
            else:
                # 清空所有：扫描该用户的所有会话 key
                conv_key = self._get_conversations_key(user_id)
                all_convs = await self.redis_client.hgetall(conv_key)
                for cid in all_convs.keys():
                    hist_key = self._get_key(user_id, cid)
                    await self.redis_client.delete(hist_key)
                # 删除会话元数据
                await self.redis_client.delete(conv_key)
            return True
        except Exception as e:
            print(f"清空历史失败: {e}")
            return False

    async def get_conversation_count(self, user_id: str) -> int:
        """
        获取用户会话数量

        Args:
            user_id: 用户ID

        Returns:
            int: 会话数量
        """
        try:
            conv_key = self._get_conversations_key(user_id)
            all_convs = await self.redis_client.hgetall(conv_key)
            # 只统计 status=1 的会话
            count = 0
            for info_str in all_convs.values():
                try:
                    info = json.loads(info_str)
                    if info.get("status", 1) == 1:
                        count += 1
                except Exception:
                    continue
            return count
        except Exception:
            return 0

    async def search_history(
        self,
        user_id: str,
        keyword: str,
        conversation_id: Optional[str] = None
    ) -> List[MemoryMessage]:
        """
        搜索对话历史

        Args:
            user_id: 用户ID
            keyword: 搜索关键词
            conversation_id: 会话ID（为空搜索所有会话）

        Returns:
            List[MemoryMessage]: 匹配的消息
        """
        # 确定要搜索的会话列表
        if conversation_id:
            cids = [conversation_id]
        else:
            convs = await self.list_conversations(user_id)
            cids = [c.conversation_id for c in convs]

        results = []
        for cid in cids:
            history = await self.get_history(
                user_id, limit=self.MAX_HISTORY_SIZE, conversation_id=cid
            )
            for msg in history:
                if keyword.lower() in msg.content.lower():
                    results.append(msg)
        return results

    async def close(self):
        """关闭 Redis 连接"""
        if self._redis_client:
            await self._redis_client.close()
            self._redis_client = None


# 全局单例
_memory_service: Optional[MemoryService] = None


def get_memory_service() -> MemoryService:
    """获取记忆服务单例"""
    global _memory_service
    if _memory_service is None:
        _memory_service = MemoryService()
    return _memory_service
