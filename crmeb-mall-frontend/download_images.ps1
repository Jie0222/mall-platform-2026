[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$OutputEncoding = [System.Text.Encoding]::UTF8

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$publicDir = Join-Path $scriptDir 'public\products'
$assetsDir = Join-Path $scriptDir 'src\assets\images\products'

if (!(Test-Path $publicDir)) { New-Item -ItemType Directory -Path $publicDir -Force | Out-Null }
if (!(Test-Path $assetsDir)) { New-Item -ItemType Directory -Path $assetsDir -Force | Out-Null }

# Pexels image IDs verified from browser search
$images = @(
    @{ name = 'camping_tent.jpg'; id = '17192955' },
    @{ name = 'tent_combo.jpg'; id = '17192955' },
    @{ name = 'headphone.jpg'; id = '210927' },
    @{ name = 'headphone_seckill.jpg'; id = '210927' },
    @{ name = 'headphone_seckill_1.jpg'; id = '210927' },
    @{ name = 'headphone_combo.jpg'; id = '210927' },
    @{ name = 'air_fryer.jpg'; id = '35285814' },
    @{ name = 'air_fryer_seckill.jpg'; id = '35285814' },
    @{ name = 'beauty_device.jpg'; id = '7789612' },
    @{ name = 'beauty_bargain.jpg'; id = '7789612' },
    @{ name = 'cookware_set.jpg'; id = '4490062' },
    @{ name = 'kids_toy.jpg'; id = '14007163' },
    @{ name = 'milk_powder.jpg'; id = '10994727' },
    @{ name = 'storage_set.jpg'; id = '1596558' }
)

foreach ($img in $images) {
    $url = "https://images.pexels.com/photos/$($img.id)/pexels-photo-$($img.id).jpeg?auto=compress&cs=tinysrgb&w=800"
    $outFile = Join-Path $publicDir $img.name
    
    Write-Host "Downloading $($img.name)..."
    $result = curl.exe -L -o $outFile -w "%{http_code} %{size_download}" -s $url 2>&1
    Write-Host "  -> $result"
}

Write-Host "`nCopying to assets directory..."
foreach ($img in $images) {
    $src = Join-Path $publicDir $img.name
    $dst = Join-Path $assetsDir $img.name
    if (Test-Path -LiteralPath $src) {
        Copy-Item -LiteralPath $src -Destination $dst -Force
        $size = (Get-Item -LiteralPath $src).Length
        Write-Host "  -> Copied $($img.name) ($size bytes)"
    } else {
        Write-Host "  -> SKIP $($img.name) (not found)"
    }
}

Write-Host "`nAll done!"
