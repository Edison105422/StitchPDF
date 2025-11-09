#!/bin/bash

# Git 推送脚本 (Linux/macOS)
# 使用方法: ./push-to-github.sh <仓库URL>

REPO_URL=$1

echo "=== PDF批量截取工具 - 推送到GitHub ==="
echo ""

# 检查是否提供了仓库URL
if [ -z "$REPO_URL" ]; then
    echo "请输入GitHub仓库URL:"
    read REPO_URL
fi

if [ -z "$REPO_URL" ]; then
    echo "错误: 必须提供仓库URL"
    exit 1
fi

echo "仓库URL: $REPO_URL"
echo ""

# 检查是否已初始化Git
if [ ! -d .git ]; then
    echo "Git仓库未初始化，正在初始化..."
    git init
    git add .
    git commit -m "feat: 初始版本 v2.0.0 - 支持多选区功能"
fi

# 添加远程仓库
echo "添加远程仓库..."
git remote remove origin 2>/dev/null
git remote add origin "$REPO_URL"

# 切换到main分支
echo "切换到main分支..."
git branch -M main

# 推送到GitHub
echo "推送到GitHub..."
git push -u origin main

echo ""
echo "=== 推送完成! ==="
echo ""
echo "后续更新使用:"
echo "  git add ."
echo "  git commit -m '描述你的更改'"
echo "  git push"
echo ""
