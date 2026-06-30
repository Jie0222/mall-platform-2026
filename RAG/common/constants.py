# -*- coding: utf-8 -*-
"""
全局常量定义
"""

from enum import Enum


class LLMType(str, Enum):
    """LLM 类型枚举"""
    CHAT = "chat"                      # 对话模型
    EMBEDDING = "embedding"            # 嵌入模型
    RERANK = "rerank"                  # 重排序模型
    SPEECH2TEXT = "speech2text"        # 语音转文字
    IMAGE2TEXT = "image2text"          # 图片理解
    TTS = "tts"                        # 文字转语音


class TaskStatus(str, Enum):
    """任务状态枚举"""
    UNSTART = "0"                      # 未开始
    RUNNING = "1"                      # 运行中
    CANCEL = "2"                       # 已取消
    DONE = "3"                         # 已完成
    FAIL = "4"                         # 失败
    SCHEDULE = "5"                      # 排队中


class RetCode(int, Enum):
    """API 返回码"""
    SUCCESS = 0                        # 成功
    BAD_REQUEST = 400                   # 请求参数错误
    UNAUTHORIZED = 401                  # 未授权
    NOT_FOUND = 404                     # 资源不存在
    SERVER_ERROR = 500                  # 服务器内部错误
    LLM_ERROR = 1000                   # LLM 调用错误
    ES_ERROR = 1001                     # Elasticsearch 错误
    REDIS_ERROR = 1002                  # Redis 错误


# 向量相似度算法
class SimilarityAlgorithm(str, Enum):
    COSINE = "cosine"                  # 余弦相似度
    DOT_PRODUCT = "dot_product"        # 点积
    L2 = "l2"                          # 欧氏距离


# 对话消息角色
class MessageRole(str, Enum):
    SYSTEM = "system"                  # 系统消息
    USER = "user"                      # 用户消息
    ASSISTANT = "assistant"            # 助手消息