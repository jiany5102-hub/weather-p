#!/bin/bash
# GitHub 推送辅助脚本

echo "==========================================="
echo "  GitHub 推送辅助脚本"
echo "==========================================="
echo ""

# 检查是否在项目目录
if [ ! -f "build.gradle" ]; then
    echo "❌ 错误：请在项目根目录运行此脚本"
    exit 1
fi

# 检查 Git 是否已初始化
if [ ! -d ".git" ]; then
    echo "❌ 错误：Git 仓库未初始化"
    echo "请先运行：git init"
    exit 1
fi

# 提示输入 GitHub 用户名
echo "请输入你的 GitHub 用户名："
read -r USERNAME

if [ -z "$USERNAME" ]; then
    echo "❌ 错误：用户名不能为空"
    exit 1
fi

echo ""
echo "你的 GitHub 用户名是：$USERNAME"
echo "仓库地址将是：https://github.com/$USERNAME/weather-gd"
echo ""
echo "确认继续？(y/n)"
read -r CONFIRM

if [ "$CONFIRM" != "y" ] && [ "$CONFIRM" != "Y" ]; then
    echo "已取消"
    exit 0
fi

# 检查远程仓库是否已存在
if git remote | grep -q "origin"; then
    echo ""
    echo "⚠️  检测到已存在的远程仓库"
    echo "是否删除并重新添加？(y/n)"
    read -r REMOVE

    if [ "$REMOVE" = "y" ] || [ "$REMOVE" = "Y" ]; then
        git remote remove origin
        echo "✅ 已删除旧的远程仓库"
    fi
fi

# 添加远程仓库
echo ""
echo "添加远程仓库..."
git remote add origin "https://github.com/$USERNAME/weather-gd.git"

if [ $? -eq 0 ]; then
    echo "✅ 远程仓库添加成功"
else
    echo "❌ 添加远程仓库失败"
    exit 1
fi

# 显示下一步提示
echo ""
echo "==========================================="
echo "  下一步操作"
echo "==========================================="
echo ""
echo "1. 确保你已在 GitHub 上创建了仓库："
echo "   https://github.com/$USERNAME/weather-gd"
echo ""
echo "2. 运行以下命令推送代码："
echo "   git push -u origin main"
echo ""
echo "3. 推送时会提示登录，使用 Personal Access Token"
echo "   创建 Token: https://github.com/settings/tokens"
echo ""
echo "4. 推送成功后，访问仓库的 Actions 标签查看构建"
echo ""
echo "==========================================="
