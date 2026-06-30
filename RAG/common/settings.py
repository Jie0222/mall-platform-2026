# -*- coding: utf-8 -*-
"""
全局配置管理
从 service_conf.yaml 加载所有配置
"""

import os
from pathlib import Path
from typing import Optional
import yaml


class Settings:
    """全局配置类"""

    def __init__(self):
        self._config = {}
        self._load_config()

    def _load_config(self):
        """从 YAML 文件加载配置"""
        config_path = Path(__file__).parent.parent / "conf" / "service_conf.yaml"

        if config_path.exists():
            with open(config_path, 'r', encoding='utf-8') as f:
                self._config = yaml.safe_load(f) or {}
        else:
            # 使用环境变量或默认值
            self._config = {}

    def get(self, key: str, default=None):
        """获取配置值，支持点号访问，如 'elasticsearch.hosts'"""
        keys = key.split('.')
        value = self._config

        for k in keys:
            if isinstance(value, dict):
                value = value.get(k)
            else:
                return default

            if value is None:
                return default

        return value

    @property
    def es_hosts(self) -> list:
        """Elasticsearch 主机列表"""
        return self.get('elasticsearch.hosts', ['http://localhost:1200'])

    @property
    def es_username(self) -> str:
        """Elasticsearch 用户名"""
        return self.get('elasticsearch.username', 'elastic')

    @property
    def es_password(self) -> str:
        """Elasticsearch 密码"""
        return self.get('elasticsearch.password', '')

    @property
    def es_index_prefix(self) -> str:
        """ES 索引前缀"""
        return self.get('elasticsearch.index_prefix', 'crmeb_')

    @property
    def redis_host(self) -> str:
        """Redis 主机"""
        return os.environ.get('RAG_REDIS_HOST', self.get('redis.host', 'localhost'))

    @property
    def redis_port(self) -> int:
        """Redis 端口"""
        env_val = os.environ.get('RAG_REDIS_PORT')
        return int(env_val) if env_val else self.get('redis.port', 6379)

    @property
    def redis_password(self) -> str:
        """Redis 密码"""
        return os.environ.get('RAG_REDIS_PASSWORD', self.get('redis.password', ''))

    @property
    def redis_db(self) -> int:
        """Redis 数据库号"""
        env_val = os.environ.get('RAG_REDIS_DB')
        return int(env_val) if env_val else self.get('redis.db', 1)

    @property
    def llm_factory(self) -> str:
        """LLM 工厂"""
        return self.get('llm.factory', 'OpenAI')

    @property
    def chat_model(self) -> str:
        """对话模型"""
        return self.get('llm.chat_model', 'gpt-4o')

    @property
    def embedding_model(self) -> str:
        """嵌入模型"""
        return self.get('llm.embedding_model', 'text-embedding-3-small')

    @property
    def llm_api_key(self) -> str:
        """LLM API Key"""
        return os.environ.get('LLM_API_KEY', self.get('llm.api_key', ''))

    @property
    def llm_base_url(self) -> str:
        """LLM API 地址"""
        return self.get('llm.base_url', 'https://api.openai.com/v1')

    @property
    def llm_max_tokens(self) -> int:
        """LLM 最大 Token 数"""
        return self.get('llm.max_tokens', 4096)

    @property
    def llm_temperature(self) -> float:
        """LLM 温度参数"""
        return self.get('llm.temperature', 0.7)

    @property
    def vector_dimension(self) -> int:
        """向量维度"""
        return self.get('vector_index.dimension', 1536)

    @property
    def vector_top_k(self) -> int:
        """向量检索默认返回数量"""
        return self.get('vector_index.top_k', 10)

    @property
    def goods_index_name(self) -> str:
        """商品索引名"""
        return self.get('goods_index.name', 'goods')

    @property
    def rag_service_host(self) -> str:
        """服务监听地址"""
        return self.get('rag_service.host', '0.0.0.0')

    @property
    def rag_service_port(self) -> int:
        """服务监听端口"""
        return self.get('rag_service.port', 5000)

    @property
    def rag_service_debug(self) -> bool:
        """调试模式"""
        return self.get('rag_service.debug', False)


# 全局单例
settings = Settings()


def init_settings():
    """初始化设置（可在应用启动时调用）"""
    global settings
    settings = Settings()
    return settings