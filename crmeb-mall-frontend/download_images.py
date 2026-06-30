import os
import urllib.request
import ssl
import shutil

# Disable SSL verification for Pexels
ssl._create_default_https_context = ssl._create_unverified_context

base_dir = os.path.dirname(os.path.abspath(__file__))
public_dir = os.path.join(base_dir, 'public', 'products')
assets_dir = os.path.join(base_dir, 'src', 'assets', 'images', 'products')

os.makedirs(public_dir, exist_ok=True)
os.makedirs(assets_dir, exist_ok=True)

# Verified Pexels image IDs
images = [
    ('camping_tent.jpg', '17192955'),
    ('tent_combo.jpg', '17192955'),
    ('headphone.jpg', '210927'),
    ('headphone_seckill.jpg', '210927'),
    ('headphone_seckill_1.jpg', '210927'),
    ('headphone_combo.jpg', '210927'),
    ('air_fryer.jpg', '35285814'),
    ('air_fryer_seckill.jpg', '35285814'),
    ('beauty_device.jpg', '7789612'),
    ('beauty_bargain.jpg', '7789612'),
    ('cookware_set.jpg', '12586814'),
    ('kids_toy.jpg', '14007163'),
    ('milk_powder.jpg', '10994727'),
    ('storage_set.jpg', '3912293'),
]

headers = {
    'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36'
}

for name, pid in images:
    url = f'https://images.pexels.com/photos/{pid}/pexels-photo-{pid}.jpeg?auto=compress&cs=tinysrgb&w=800'
    out_path = os.path.join(public_dir, name)
    print(f'Downloading {name} (id={pid})...')
    try:
        req = urllib.request.Request(url, headers=headers)
        with urllib.request.urlopen(req, timeout=30) as resp:
            data = resp.read()
            with open(out_path, 'wb') as f:
                f.write(data)
            print(f'  -> OK ({len(data)} bytes)')
    except Exception as e:
        print(f'  -> FAILED: {e}')

# Copy to assets
print('\nCopying to assets...')
for name, _ in images:
    src = os.path.join(public_dir, name)
    dst = os.path.join(assets_dir, name)
    if os.path.exists(src):
        shutil.copy2(src, dst)
        size = os.path.getsize(src)
        print(f'  -> {name} ({size} bytes)')
    else:
        print(f'  -> SKIP {name}')

print('\nDone!')
