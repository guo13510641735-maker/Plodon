# 把本地整份工作目录一次性导入仓库（只需做一次）

$ErrorActionPreference = "Stop"

$src = "E:\2026\08\0812\公众号内容"
if (-not (Test-Path -LiteralPath $src)) {
  throw "找不到 $src 。请改脚本里的 `$src 为你的实际路径。"
}

$root = Split-Path -Parent $PSScriptRoot
$dst = Join-Path $root "content\公众号内容"
New-Item -ItemType Directory -Force -Path $dst | Out-Null

Write-Host "正在复制完整工作目录:"
Write-Host "  $src"
Write-Host "  -> $dst"

& robocopy $src $dst /E /NFL /NDL /NJH /NJS /XD node_modules .git
if ($LASTEXITCODE -ge 8) {
  throw "复制失败，robocopy 退出码 $LASTEXITCODE"
}

Set-Location $root
git add -- "content/公众号内容"
git status --short -- "content/公众号内容"

Write-Host ""
Write-Host "复制完成。接下来执行："
Write-Host "  git commit -m `"导入完整公众号工作目录`""
Write-Host "  git push"
