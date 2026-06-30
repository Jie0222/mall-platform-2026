# Import products from MySQL to RAG service
$mysqlCmd = "SELECT id, store_name, store_info, keyword, price FROM eb_store_product WHERE is_show = 1 AND is_del = 0 ORDER BY id"
$result = mysql -u root -p123456 crmeb_simple -e $mysqlCmd --batch --raw 2>$null

$lines = $result -split "`n" | Where-Object { $_.Trim() }
Write-Host "Found $($lines.Count - 1) products"

$success = 0
$fail = 0

for ($i = 1; $i -lt $lines.Count; $i++) {
    $fields = $lines[$i] -split "`t"
    if ($fields.Count -lt 5) { continue }

    $id = $fields[0]
    $name = $fields[1]
    $info = $fields[2]
    $keyword = $fields[3]
    $price = $fields[4]

    $tags = @()
    if ($keyword) { $tags = ($keyword -split ",") | ForEach-Object { $_.Trim() } | Where-Object { $_ } }

    $body = @{
        goods_id = $id
        goods_name = $name
        description = if ($info) { $info } else { $name }
        category = "product"
        price = [double]$price
        tags = $tags
    } | ConvertTo-Json -Compress

    try {
        $resp = Invoke-RestMethod -Uri "http://localhost:5000/chat/goods/index" -Method POST -Body $body -ContentType "application/json" -TimeoutSec 120
        Write-Host "  OK: $name (ID: $id)"
        $success++
    } catch {
        Write-Host "  FAIL: $name - $_"
        $fail++
    }
    Start-Sleep -Milliseconds 200
}

Write-Host ""
Write-Host "=== Import done: success=$success, fail=$fail ==="
