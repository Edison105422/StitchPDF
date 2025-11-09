# Git 推送脚本
# 使用方法: .\push-to-github.ps1 <仓库URL>

param(
    [Parameter(Mandatory=$false)]
    [string]$RepoUrl
)

Write-Host "=== PDF批量截取工具 - 推送到GitHub ===" -ForegroundColor Green
Write-Host ""

# 检查是否提供了仓库URL
if (-not $RepoUrl) {
    Write-Host "请输入GitHub仓库URL:" -ForegroundColor Yellow
    $RepoUrl = Read-Host
}

if (-not $RepoUrl) {
    Write-Host "错误: 必须提供仓库URL" -ForegroundColor Red
    exit 1
}

Write-Host "仓库URL: $RepoUrl" -ForegroundColor Cyan
Write-Host ""

# 检查是否已初始化Git
if (-not (Test-Path .git)) {
    Write-Host "Git仓库未初始化，正在初始化..." -ForegroundColor Yellow
    git init
    git add .
    git commit -m "feat: 初始版本 v2.0.0 - 支持多选区功能"
}

# 添加远程仓库
Write-Host "添加远程仓库..." -ForegroundColor Yellow
git remote remove origin 2>$null
git remote add origin $RepoUrl

# 切换到main分支
Write-Host "切换到main分支..." -ForegroundColor Yellow
git branch -M main

# 推送到GitHub
Write-Host "推送到GitHub..." -ForegroundColor Yellow
git push -u origin main

Write-Host ""
Write-Host "=== 推送完成! ===" -ForegroundColor Green
Write-Host ""
Write-Host "后续更新使用:" -ForegroundColor Cyan
Write-Host "  git add ." -ForegroundColor White
Write-Host "  git commit -m '描述你的更改'" -ForegroundColor White
Write-Host "  git push" -ForegroundColor White
Write-Host ""
