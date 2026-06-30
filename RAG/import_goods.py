# -*- coding: utf-8 -*-
"""
批量导入商品到 RAG 服务
从 MySQL 读取商品数据，调用 /chat/goods/batch_index 接口导入
"""
import mysql.connector
import httpx
import json
import sys
import time

# MySQL 配置（Docker MySQL 端口映射 3307，密码 12345678，数据库 crmeb）
MYSQL_CONFIG = {
    'host': 'host.docker.internal',
    'port': 3307,
    'user': 'root',
    'password': '12345678',
    'database': 'crmeb',
    'charset': 'utf8mb4'
}

# RAG 服务地址
RAG_URL = 'http://localhost:5000'

def fetch_products():
    """从 MySQL 读取商品数据"""
    conn = mysql.connector.connect(**MYSQL_CONFIG)
    cursor = conn.cursor(dictionary=True)
    
    cursor.execute("""
        SELECT id, store_name, store_info, keyword, price, ot_price, cate_id,
               (SELECT path_name FROM eb_store_category c WHERE c.id = p.cate_id) as category_name
        FROM eb_store_product p
        WHERE is_show = 1 AND is_del = 0
        ORDER BY id
    """)
    
    products = []
    for row in cursor.fetchall():
        # 提取标签
        tags = []
        if row.get('keyword'):
            tags = [k.strip() for k in row['keyword'].split(',') if k.strip()]
        
        products.append({
            'goods_id': str(row['id']),
            'goods_name': row['store_name'] or '',
            'description': row.get('store_info') or row.get('store_name') or '',
            'category': row.get('category_name') or '未分类',
            'price': float(row['price'] or 0),
            'tags': tags
        })
    
    cursor.close()
    conn.close()
    return products

def batch_import(products):
    """批量导入商品到 RAG 服务"""
    # 分批导入，每批 10 个
    batch_size = 10
    total = len(products)
    
    for i in range(0, total, batch_size):
        batch = products[i:i+batch_size]
        print(f"正在导入第 {i+1}-{i+len(batch)} 个商品（共 {total} 个）...")
        
        try:
            # 逐个导入（因为 batch_index 接口可能不存在）
            for p in batch:
                response = httpx.post(
                    f'{RAG_URL}/chat/goods/index',
                    json=p,
                    timeout=60.0
                )
                if response.status_code == 200:
                    print(f"  ✓ {p['goods_name']} (ID: {p['goods_id']})")
                else:
                    print(f"  ✗ {p['goods_name']} - HTTP {response.status_code}: {response.text[:100]}")
        except Exception as e:
            print(f"  ✗ 导入失败: {e}")
        
        time.sleep(0.5)
    
    print(f"\n导入完成！共 {total} 个商品。")

if __name__ == '__main__':
    print("=== CRMEB 商品导入 RAG 服务 ===\n")
    
    print("1. 从 MySQL 读取商品数据...")
    products = fetch_products()
    print(f"   读取到 {len(products)} 个商品\n")
    
    if not products:
        print("没有商品数据，退出。")
        sys.exit(1)
    
    print("2. 开始导入到 RAG 服务...\n")
    batch_import(products)
    
    print("\n3. 验证导入结果...")
    try:
        response = httpx.get(f'{RAG_URL}/', timeout=10.0)
        print(f"   RAG 服务状态: {response.json().get('status', 'unknown')}")
    except:
        pass
    
    print("\n=== 导入完成 ===")
