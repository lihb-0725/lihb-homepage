# 一键发布：构建 → 部署到 Cloudflare → 推送到 GitHub
# 用法：在 PowerShell 里运行  .\publish.ps1
$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot

$hugo = 'D:\hermes\tools\hugo-0.172.3\hugo.exe'
if (-not (Test-Path $hugo)) {
    # 如果换了机器，也可以把 hugo.exe 放到 PATH 里，然后把下面这行改成 $hugo = 'hugo'
    throw "找不到 Hugo：$hugo"
}

Write-Host '== 1/3 构建站点 ==' -ForegroundColor Cyan
& $hugo --gc --minify
if ($LASTEXITCODE -ne 0) { throw 'Hugo 构建失败' }

Write-Host '== 2/3 推送到 GitHub ==' -ForegroundColor Cyan
$stamp = Get-Date -Format 'yyyy-MM-dd HH:mm'
git add -A
git commit -m "Update site ($stamp)" 2>$null
git push

Write-Host '== 3/3 部署到 Cloudflare Pages ==' -ForegroundColor Cyan
wrangler pages deploy public --project-name lihb0725 --branch main --commit-dirty=true

Write-Host ''
Write-Host '完成！https://lihb0725.pages.dev' -ForegroundColor Green
