# -*- coding: utf-8 -*-
"""
API 模块初始化
FastAPI 路由层
"""

from .chat import router as chat_router
from .conversation import router as conversation_router

__all__ = ['chat_router', 'conversation_router']
