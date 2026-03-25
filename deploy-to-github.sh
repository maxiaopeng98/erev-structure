#!/bin/bash

# GitHub Pages 一键部署脚本
# 为 maxiaopeng98@gmail.com 准备
# 作者：小马的龙虾claw

set -e

echo "🚀 开始部署增程式电动汽车结构图到 GitHub Pages"
echo "📧 GitHub账户: maxiaopeng98@gmail.com"
echo ""

# 检查必要文件
REQUIRED_FILES=("erev-structure.html" "index.html" "README.md")
for file in "${REQUIRED_FILES[@]}"; do
    if [ ! -f "$file" ]; then
        echo "❌ 缺少文件: $file"
        exit 1
    fi
done

echo "✅ 所有必要文件都存在"

# 创建 .nojekyll 文件（避免Jekyll处理）
echo "" > .nojekyll
echo "✅ 创建了 .nojekyll 文件"

# 创建 CNAME 文件（如果需要自定义域名）
# echo "erev.maxiaopeng.com" > CNAME

# 初始化Git仓库（如果还没有）
if [ ! -d ".git" ]; then
    echo "📦 初始化Git仓库..."
    git init
    git add .
    git commit -m "初始提交：增程式电动汽车交互式结构图"
    echo "✅ Git仓库已初始化"
else
    echo "📦 更新现有Git仓库..."
    git add .
    git commit -m "更新：$(date '+%Y-%m-%d %H:%M:%S')" || true
fi

echo ""
echo "📋 部署步骤："
echo ""
echo "1. 📁 创建GitHub仓库"
echo "   访问: https://github.com/new"
echo "   仓库名: erev-structure"
echo "   描述: 增程式电动汽车交互式结构图"
echo "   选择: Public"
echo "   不初始化README（我们已经有文件了）"
echo ""
echo "2. 🔗 添加远程仓库"
echo "   复制仓库URL（如: https://github.com/maxiaopeng98/erev-structure.git）"
echo "   然后运行以下命令："
echo ""
echo "   git remote add origin https://github.com/maxiaopeng98/erev-structure.git"
echo "   git branch -M main"
echo "   git push -u origin main"
echo ""
echo "3. ⚙️ 启用GitHub Pages"
echo "   进入仓库 Settings → Pages"
echo "   Branch: main"
echo "   Folder: / (root)"
echo "   Save"
echo ""
echo "4. 🌐 访问链接"
echo "   等待1-2分钟后访问："
echo "   https://maxiaopeng98.github.io/erev-structure/"
echo ""
echo "5. 📤 分享给其他人"
echo "   分享链接: https://maxiaopeng98.github.io/erev-structure/"
echo "   或直接: https://maxiaopeng98.github.io/erev-structure/erev-structure.html"
echo ""
echo "📁 当前目录文件清单："
ls -la | grep -E "\.(html|md|sh)$" | awk '{print "   "$9}'
echo ""
echo "🎉 部署准备完成！"
echo ""
echo "💡 提示："
echo "   1. 确保已登录GitHub账户 maxiaopeng98@gmail.com"
echo "   2. 如果遇到权限问题，可能需要配置SSH密钥"
echo "   3. 部署后可以通过GitHub Actions自动更新"