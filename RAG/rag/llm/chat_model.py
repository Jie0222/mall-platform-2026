# -*- coding: utf-8 -*-
"""
ChatModel - 对话模型封装
封装 OpenAI 兼容 API 的对话调用
"""

import os
import asyncio
from typing import List, Dict, Any, Optional, AsyncIterator
from dataclasses import dataclass
from common.settings import settings


@dataclass
class ChatMessage:
    """对话消息"""
    role: str                          # system / user / assistant
    content: str                        # 消息内容


@dataclass
class ChatCompletion:
    """对话完成响应"""
    content: str                        # 生成的文本
    model: str                          # 使用的模型
    usage: Dict[str, int]              # token 使用量
    finish_reason: str                  # 结束原因


class ChatModel:
    """
    对话模型封装类

    支持的提供商：
    - OpenAI (GPT-4, GPT-3.5)
    - 智谱 AI (GLM-4)
    - 通义千问 (Qwen)
    - Ollama (本地模型)

    使用示例：
    ```python
    chat = ChatModel()

    # 简单对话
    response = await chat.chat("推荐一款笔记本电脑")
    print(response.content)

    # 流式对话
    async for chunk in chat.stream_chat("什么是人工智能"):
        print(chunk, end='', flush=True)
    ```
    """

    def __init__(
        self,
        model: Optional[str] = None,
        api_key: Optional[str] = None,
        base_url: Optional[str] = None,
        temperature: float = 0.7,
        max_tokens: int = 4096
    ):
        """
        初始化对话模型

        Args:
            model: 模型名称，默认使用配置文件中的设置
            api_key: API Key，默认使用配置文件中的设置
            base_url: API 地址，默认使用配置文件中的设置
            temperature: 温度参数，控制随机性（0-2）
            max_tokens: 最大生成 token 数
        """
        self.model = model or settings.chat_model
        self.api_key = api_key or settings.llm_api_key
        self.base_url = base_url or settings.llm_base_url
        self.temperature = temperature
        self.max_tokens = max_tokens

        # 延迟导入 httpx，在实际使用时才初始化
        self._client = None

    @property
    def client(self):
        """懒加载 HTTP 客户端"""
        if self._client is None:
            import httpx
            self._client = httpx.AsyncClient(
                base_url=self.base_url,
                headers={
                    "Authorization": f"Bearer {self.api_key}",
                    "Content-Type": "application/json"
                },
                timeout=120.0
            )
        return self._client

    async def chat(
        self,
        message: str,
        history: Optional[List[ChatMessage]] = None,
        system_prompt: Optional[str] = None,
        **kwargs
    ) -> ChatCompletion:
        """
        发送对话请求（非流式）

        Args:
            message: 用户输入的消息
            history: 对话历史列表
            system_prompt: 系统提示词
            **kwargs: 其他参数（temperature, max_tokens 等）

        Returns:
            ChatCompletion: 包含生成结果的响应对象
        """
        # 构建消息列表
        messages = []

        # 添加系统提示词
        if system_prompt:
            messages.append({"role": "system", "content": system_prompt})

        # 添加历史消息
        if history:
            for msg in history:
                role = msg["role"] if isinstance(msg, dict) else msg.role
                content = msg["content"] if isinstance(msg, dict) else msg.content
                messages.append({"role": role, "content": content})

        # 添加当前用户消息
        messages.append({"role": "user", "content": message})

        # 合并参数
        gen_conf = {
            "model": self.model,
            "messages": messages,
            "temperature": kwargs.get("temperature", self.temperature),
            "max_tokens": kwargs.get("max_tokens", self.max_tokens)
        }

        # 调用 API
        response = await self.client.post("/chat/completions", json=gen_conf)
        response.raise_for_status()

        result = response.json()

        return ChatCompletion(
            content=result["choices"][0]["message"]["content"],
            model=result.get("model", self.model),
            usage=result.get("usage", {}),
            finish_reason=result["choices"][0].get("finish_reason", "stop")
        )

    async def stream_chat(
        self,
        message: str,
        history: Optional[List[ChatMessage]] = None,
        system_prompt: Optional[str] = None,
        **kwargs
    ) -> AsyncIterator[str]:
        """
        发送对话请求（流式）

        Args:
            message: 用户输入的消息
            history: 对话历史列表
            system_prompt: 系统提示词
            **kwargs: 其他参数

        Yields:
            str: 生成的文本片段
        """
        # 构建消息列表
        messages = []

        if system_prompt:
            messages.append({"role": "system", "content": system_prompt})

        if history:
            for msg in history:
                role = msg["role"] if isinstance(msg, dict) else msg.role
                content = msg["content"] if isinstance(msg, dict) else msg.content
                messages.append({"role": role, "content": content})

        messages.append({"role": "user", "content": message})

        gen_conf = {
            "model": self.model,
            "messages": messages,
            "temperature": kwargs.get("temperature", self.temperature),
            "max_tokens": kwargs.get("max_tokens", self.max_tokens),
            "stream": True
        }

        async with self.client.stream("POST", "/chat/completions", json=gen_conf) as response:
            response.raise_for_status()

            async for line in response.aiter_lines():
                if line.startswith("data: "):
                    data = line[6:]  # 去掉 "data: " 前缀

                    if data == "[DONE]":
                        break

                    try:
                        import json
                        chunk_data = json.loads(data)
                        delta = chunk_data.get("choices", [{}])[0].get("delta", {})
                        content = delta.get("content", "")

                        if content:
                            yield content
                    except json.JSONDecodeError:
                        continue

    async def close(self):
        """关闭 HTTP 客户端"""
        if self._client:
            await self._client.aclose()
            self._client = None


# 全局单例（延迟初始化）
_chat_model: Optional[ChatModel] = None


def get_chat_model() -> ChatModel:
    """获取对话模型单例"""
    global _chat_model
    if _chat_model is None:
        _chat_model = ChatModel()
    return _chat_model