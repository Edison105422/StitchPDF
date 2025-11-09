# Git 初始化和推送脚本

# 初始化说明
# 本脚本用于初始化Git仓库并推送到GitHub

Write-Host "=== PDF批量截取工具 - Git初始化 ===" -ForegroundColor Green
Write-Host ""

# 1. 初始化Git仓库
Write-Host "1. 初始化Git仓库..." -ForegroundColor Yellow
git init

# 2. 添加所有文件
Write-Host "2. 添加文件到暂存区..." -ForegroundColor Yellow
git add .

# 3. 创建初始提交
Write-Host "3. 创建初始提交..." -ForegroundColor Yellow
git commit -m "feat: 初始版本 v2.0.0 - 支持多选区功能

主要特性:
- 多选区支持
- Tab键切换选区
- Delete键删除选区
- 智能分页
- 编辑模式增强
- 完整的文档和贡献指南"

Write-Host ""
Write-Host "=== 本地仓库已初始化 ===" -ForegroundColor Green
Write-Host ""
Write-Host "接下来的步骤:" -ForegroundColor Cyan
Write-Host "1. 在GitHub上创建新仓库（不要初始化README）"
Write-Host "2. 复制仓库URL"
Write-Host "3. 运行以下命令："
Write-Host ""
Write-Host "   git remote add origin <你的仓库URL>" -ForegroundColor White
Write-Host "   git branch -M main" -ForegroundColor White
Write-Host "   git push -u origin main" -ForegroundColor White
Write-Host ""
Write-Host "或者运行: .\push-to-github.ps1 <你的仓库URL>" -ForegroundColor Yellow
Write-Host ""
