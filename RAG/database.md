# CRMEB RAG 智能客服 — 数据库文档

## 概述

CRMEB RAG 服务依赖两个外部数据存储服务：**Elasticsearch**（向量检索 + 商品索引）和 **Redis**（对话记忆缓存）。商城主数据库（MySQL）由 Java 后端管理，RAG 服务不直接操作。

---

## 一、Elasticsearch（向量数据库）

### 1.1 作用

- 存储商品向量索引，用于语义检索
- 支持混合搜索（向量相似度 + 关键词全文检索）
- 智能推荐的核心引擎

### 1.2 配置

```yaml
elasticsearch:
  hosts:
    - http://localhost:1200
  username: elastic
  password: your_password
  index_prefix: crmeb_
```

### 1.3 索引映射（goods 索引）

ES 索引名：`{index_prefix}goods`，默认 `crmeb_goods`

```json
{
  "settings": {
    "number_of_shards": 1,
    "number_of_replicas": 0,
    "analysis": {
      "analyzer": {
        "ik_analyzer": {
          "type": "ik_smart"
        }
      }
    }
  },
  "mappings": {
    "properties": {
      "goods_id": {
        "type": "keyword"
      },
      "goods_name": {
        "type": "text",
        "analyzer": "ik_analyzer",
        "fields": {
          "keyword": {
            "type": "keyword"
          }
        }
      },
      "description": {
        "type": "text",
        "analyzer": "ik_analyzer"
      },
      "category": {
        "type": "keyword"
      },
      "price": {
        "type": "float"
      },
      "tags": {
        "type": "keyword"
      },
      "vector_field": {
        "type": "dense_vector",
        "dims": 1536,
        "index": true,
        "similarity": "cosine"
      }
    }
  }
}
```

### 1.4 商品入库流程

当 Java 后端新增/编辑商品时，需要调用 RAG 服务的商品入库接口：

```
POST /chat/goods/index
Content-Type: application/json

{
  "goods_id": "1001",
  "goods_name": "联想拯救者Y9000P",
  "description": "16英寸高性能游戏本，i9-13900HX，RTX4060，32GB内存",
  "category": "笔记本电脑",
  "price": 8999.00,
  "tags": ["游戏本", "联想", "高性能"]
}
```

RAG 服务会自动执行：
1. 将商品名称 + 描述 + 标签拼接 → 调用 Embedding 模型 → 生成向量
2. 将向量 + 商品信息写入 ES

### 1.5 支持的 ES 版本

- Elasticsearch 7.x ~ 8.x
- 需安装 IK 分词插件（用于中文分词）

---

## 二、Redis（缓存）

### 2.1 作用

- **对话记忆存储**：保存用户与 AI 的对话历史
- **上下文管理**：多轮对话时提供上下文窗口
- **数据过期**：自动清理超过 7 天未活跃的对话

### 2.2 配置

```yaml
redis:
  host: localhost
  port: 6379
  password: your_password
  db: 1
```

### 2.3 数据存储结构

| Key 前缀 | 格式 | 说明 |
|---|---|---|
| `crmeb:memory:{user_id}:history` | List | 对话历史列表，每条为 JSON |
| `crmeb:memory:{user_id}:context` | String | 当前上下文（预留） |

### 2.4 消息结构

```json
{
  "role": "user",
  "content": "推荐一款笔记本电脑",
  "timestamp": "2026-06-26T10:30:00",
  "metadata": {
    "references": []
  }
}
```

### 2.5 默认配置

| 参数 | 值 | 说明 |
|---|---|---|
| 上下文窗口 | 10 条 | LLM 对话时参考的最近消息数 |
| 最大历史 | 100 条 | 单个用户最大存储 |
| TTL | 7 天 | 自动过期时间 |

---

## 三、MySQL（商城主数据库 — 由 Java 后端管理）

RAG 服务**不直接操作** MySQL，但需要 Java 后端提供以下商品数据表（供 RAG 索引使用）：

### 3.1 商品表（示例）

```sql
-- 商品基本信息表
CREATE TABLE `eb_store_product` (
  `id`              int(11)        NOT NULL AUTO_INCREMENT  COMMENT '商品ID',
  `store_name`      varchar(255)   NOT NULL DEFAULT ''      COMMENT '商品名称',
  `store_info`      varchar(255)   NOT NULL DEFAULT ''      COMMENT '商品简介',
  `keyword`         varchar(255)   NOT NULL DEFAULT ''      COMMENT '关键字',
  `cate_id`         varchar(255)   NOT NULL DEFAULT ''      COMMENT '分类ID',
  `price`           decimal(10,2)  NOT NULL DEFAULT 0.00    COMMENT '售价',
  `ot_price`        decimal(10,2)  NOT NULL DEFAULT 0.00    COMMENT '原价',
  `stock`           int(10)        NOT NULL DEFAULT 0       COMMENT '库存',
  `image`           varchar(255)   NOT NULL DEFAULT ''      COMMENT '商品图片',
  `slider_image`    text                                    COMMENT '轮播图',
  `description`     text                                    COMMENT '商品详情',
  `is_show`         tinyint(1)     NOT NULL DEFAULT 1       COMMENT '是否上架',
  `is_del`          tinyint(1)     NOT NULL DEFAULT 0       COMMENT '是否删除',
  `create_time`     datetime       NOT NULL                 COMMENT '创建时间',
  `update_time`     datetime       NOT NULL                 COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='商品表';
```

### 3.2 商品分类表（示例）

```sql
-- 商品分类表
CREATE TABLE `eb_store_category` (
  `id`              int(11)        NOT NULL AUTO_INCREMENT  COMMENT '分类ID',
  `cate_name`       varchar(100)   NOT NULL DEFAULT ''      COMMENT '分类名称',
  `pid`             int(11)        NOT NULL DEFAULT 0       COMMENT '父级ID',
  `sort`            int(5)         NOT NULL DEFAULT 0       COMMENT '排序',
  `is_show`         tinyint(1)     NOT NULL DEFAULT 1       COMMENT '是否显示',
  `create_time`     datetime       NOT NULL                 COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='商品分类表';
```

### 3.3 Java 后端需要提供的接口

RAG 服务通过 HTTP 调用 Java 后端获取实时数据（如需）：

| 接口 | 说明 | 频率 |
|---|---|---|
| 商品列表（分页） | 批量同步商品到 ES | 定时/手动 |
| 商品详情 | 根据 ID 获取单个商品 | 增量同步 |
| 分类列表 | 获取商品分类树 | 定时同步 |

---

## 四、数据库关系图

```
┌─────────────────────────────────────────────────────┐
│                    Java 后端                          │
│  ┌──────────────┐  ┌──────────────┐                 │
│  │   MySQL      │  │  业务逻辑    │                 │
│  │  (商品/订单)  │  │              │                 │
│  └──────┬───────┘  └──────┬───────┘                 │
│         │                 │ HTTP API                 │
│         │                 │ (商品同步)                │
└─────────┼─────────────────┼─────────────────────────┘
          │                 │
          ▼                 ▼
┌─────────────────────────────────────────────────────┐
│                 RAG 服务                              │
│  ┌──────────────┐  ┌──────────────┐  ┌────────────┐ │
│  │ Elasticsearch│  │   Redis      │  │  FastAPI   │ │
│  │ (商品向量索引) │  │ (对话记忆)    │  │ (API接口)   │ │
│  └──────────────┘  └──────────────┘  └────────────┘ │
└─────────────────────────────────────────────────────┘
```

---

## 五、部署建议

| 服务 | 最低配置 | 推荐配置 | 备注 |
|---|---|---|---|
| Elasticsearch | 2核 / 2GB | 4核 / 8GB | 需安装 IK 分词插件 |
| Redis | 1核 / 1GB | 2核 / 2GB | 主要存对话文本，量不大 |
| RAG 服务 | 1核 / 1GB | 2核 / 4GB | Python 服务，无状态 |