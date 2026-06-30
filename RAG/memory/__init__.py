# -*- coding: utf-8 -*-
"""
Memory 模块初始化
对话记忆管理
"""

from .services.messages import MemoryService, get_memory_service

__all__ = ['MemoryService', 'get_memory_service']