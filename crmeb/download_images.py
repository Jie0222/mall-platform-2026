# -*- coding: utf-8 -*-
"""
下载商品图片到 crmeb-mall-frontend/public/products/
使用 picsum.photos 提供稳定占位图（每个 seed 对应固定图片）
"""
import os
import urllib.request
import ssl

IMG_DIR = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "crmeb-mall-frontend", "public", "products")

# 商品图片列表：文件名 + seed
PRODUCTS = [
    ("phone.jpg", "elec-phone-001"),
    ("phone_case.jpg", "elec-case-002"),
    ("bluetooth_speaker.jpg", "elec-speaker-003"),
    ("smart_watch.jpg", "elec-watch-004"),
    ("laptop_stand.jpg", "elec-laptop-005"),
    ("power_bank.jpg", "elec-battery-006"),
    ("keyboard.jpg", "elec-keyboard-007"),
    ("mouse.jpg", "elec-mouse-008"),
    ("usb_cable.jpg", "elec-cable-009"),
    ("tshirt.jpg", "cloth-tshirt-101"),
    ("jeans.jpg", "cloth-jeans-102"),
    ("sneakers.jpg", "cloth-shoes-103"),
    ("backpack.jpg", "cloth-bag-104"),
    ("wallet.jpg", "cloth-wallet-105"),
    ("sunglasses.jpg", "cloth-glass-106"),
    ("handbag.jpg", "cloth-handbag-107"),
    ("perfume.jpg", "beauty-perfume-201"),
    ("lipstick.jpg", "beauty-lip-202"),
    ("skincare.jpg", "beauty-skin-203"),
    ("shampoo.jpg", "beauty-shampoo-204"),
    ("hair_dryer.jpg", "beauty-dryer-205"),
    ("coffee.jpg", "food-coffee-301"),
    ("snack.jpg", "food-snack-302"),
    ("tea.jpg", "food-tea-303"),
    ("chocolate.jpg", "food-choc-304"),
    ("fruit.jpg", "food-fruit-305"),
    ("wine.jpg", "food-wine-306"),
    ("sofa.jpg", "home-sofa-401"),
    ("lamp.jpg", "home-lamp-402"),
    ("chair.jpg", "home-chair-403"),
    ("table.jpg", "home-table-404"),
    ("bed.jpg", "home-bed-405"),
    ("curtain.jpg", "home-curtain-406"),
    ("rug.jpg", "home-rug-407"),
    ("vase.jpg", "home-vase-408"),
]

# 跳过 SSL 验证（picsum 有时证书问题）
ctx = ssl.create_default_context()
ctx.check_hostname = False
ctx.verify_mode = ssl.CERT_NONE

os.makedirs(IMG_DIR, exist_ok=True)

success = 0
fail = 0
for name, seed in PRODUCTS:
    out = os.path.join(IMG_DIR, name)
    if os.path.exists(out) and os.path.getsize(out) > 3000:
        print(f"SKIP (exists): {name}")
        success += 1
        continue

    url = f"https://picsum.photos/seed/{seed}/600/600"
    try:
        req = urllib.request.Request(url, headers={"User-Agent": "Mozilla/5.0"})
        with urllib.request.urlopen(req, timeout=30, context=ctx) as resp:
            data = resp.read()
        if len(data) < 3000:
            raise RuntimeError(f"too small: {len(data)} bytes")
        with open(out, "wb") as f:
            f.write(data)
        print(f"OK: {name} ({len(data)} bytes)")
        success += 1
    except Exception as e:
        print(f"FAIL: {name} - {e}")
        if os.path.exists(out):
            try:
                os.remove(out)
            except OSError:
                pass
        fail += 1

print(f"\nDone. Success: {success}/{len(PRODUCTS)}, Failed: {fail}")
