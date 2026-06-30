# -*- coding: utf-8 -*-
"""
LLM 模块初始化
封装大语言模型调用
"""

from .chat_model import ChatModel, get_chat_model
from .embedding_model import EmbeddingModel

__all__ = ['ChatModel', 'EmbeddingModel', 'get_chat_model']