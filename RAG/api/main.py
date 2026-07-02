async def _fetch_and_index_goods() -> int:
    """从商城后端 API 获取商品并导入到 SearchEngine，返回导入数量"""
    # 【合并点1】保留你的 app:8080 容器内网地址，同时保留 host.docker.internal 和 localhost 作为备选
    urls = [
        "http://app:8080/api/front/products?page=1&limit=50",
        "http://host.docker.internal:8080/api/front/products?page=1&limit=50",
        "http://localhost:8080/api/front/products?page=1&limit=50",
    ]
    products = []
    
    # 【合并点2】保留压缩包（7月3日版本）的 3 次重试机制，增强启动容错性
    for attempt in range(3):
        for url in urls:
            try:
                async with httpx.AsyncClient(timeout=10.0) as client:
                    resp = await client.get(url)
                    if resp.status_code == 200:
                        data = resp.json()
                        products = data.get("data", {}).get("records", []) or []
                        if products:
                            print(f"[启动] 从 {url} 获取到 {len(products)} 个商品 (尝试 {attempt+1}/3)")
                            break
            except Exception as e:
                print(f"[启动] 获取商品失败 ({url}) [尝试 {attempt+1}/3]: {e}")
        if products:
            break
        if attempt < 2:
            await asyncio.sleep(3)  # 等待后端服务就绪

    if not products:
        print("[启动] 未获取到商品数据，跳过导入")
        return 0

    from rag.nlp.search import GoodsSearcher
    from rag.llm import EmbeddingModel

    searcher = GoodsSearcher()
    embedding_model = EmbeddingModel()

    success = 0
    cache_items = []
    for p in products:
        try:
            name = p.get("storeName") or ""
            desc = p.get("storeInfo") or name
            text = f"{name} {desc}"
            vec = await embedding_model.embed(text)
            gid = str(p.get("id"))
            info = {
                "goods_id": gid,
                "goods_name": name,
                "description": desc,
                "category": "product",
                "price": float(p.get("price") or 0),
                "tags": []
            }
            await searcher.engine.index_goods(
                goods_id=gid, goods_name=name, description=desc,
                category="product", price=float(p.get("price") or 0),
                tags=[], vector=vec
            )
            cache_items.append({"goods_id": gid, "info": info, "vector": vec})
            success += 1
        except Exception as e:
            print(f"[启动] 导入商品失败 ID={p.get('id')}: {e}")

    await embedding_model.close()
    await searcher.close()

    # 缓存到 Redis（7 天过期）
    if cache_items:
        try:
            client = aioredis.Redis(
                host=settings.redis_host,
                port=settings.redis_port,
                password=settings.redis_password or None,
                db=settings.redis_db,
                decode_responses=True
            )
            await client.set(GOODS_CACHE_KEY, json.dumps(cache_items, ensure_ascii=False), ex=86400 * 7)
            await client.aclose()
            print(f"[启动] 已缓存 {len(cache_items)} 个商品到 Redis (key={GOODS_CACHE_KEY})")
        except Exception as e:
            print(f"[启动] 缓存商品到 Redis 失败: {e}")

    return success