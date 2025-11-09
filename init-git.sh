#!/bin/bash

# Git 初始化和推送脚本 (Linux/macOS)

echo "=== PDF批量截取工具 - Git初始化 ==="
echo ""

# 1. 初始化Git仓库
echo "1. 初始化Git仓库..."
git init

# 2. 添加所有文件
echo "2. 添加文件到暂存区..."
git add .

# 3. 创建初始提交
echo "3. 创建初始提交..."
git commit -m "feat: 初始版本 v2.0.0 - 支持多选区功能

主要特性:
- 多选区支持
- Tab键切换选区
- Delete键删除选区
- 智能分页
- 编辑模式增强
- 完整的文档和贡献指南"

echo ""
echo "=== 本地仓库已初始化 ==="
echo ""
echo "接下来的步骤:"
echo "1. 在GitHub上创建新仓库（不要初始化README）"
echo "2. 复制仓库URL"
echo "3. 运行以下命令："
echo ""
echo "   git remote add origin <你的仓库URL>"
echo "   git branch -M main"
echo "   git push -u origin main"
echo ""
echo "或者运行: ./push-to-github.sh <你的仓库URL>"
echo ""
