#!/bin/bash
# uni-app-wechat-cicd GitHub 仓库初始化脚本
# 使用方法：
#   1. 在 GitHub 上创建新仓库：https://github.com/new
#      - Repository name: uni-app-wechat-cicd
#      - Description: uni-app 微信小程序 CI/CD 发布 Skill
#      - Public
#      - 不要初始化 README、.gitignore、License
#   2. 运行此脚本：bash setup-github.sh
#   3. 按提示输入 GitHub 用户名和仓库 URL

set -e

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$REPO_DIR"

echo "=========================================="
echo "  uni-app-wechat-cicd GitHub 初始化"
echo "=========================================="
echo ""

# 检查 git
if ! command -v git &> /dev/null; then
  echo "❌ 错误: 未找到 git，请先安装 Git"
  exit 1
fi

# 初始化 git 仓库
if [ ! -d ".git" ]; then
  echo "📦 初始化 Git 仓库..."
  git init
  git config user.name "OpenClaw Agent"
  git config user.email "agent@openclaw.local"
else
  echo "✅ Git 仓库已存在"
fi

# 添加文件
echo "📝 添加文件..."
git add .

# 提交
echo "💾 提交变更..."
git commit -m "Initial commit: uni-app WeChat MiniProgram CI/CD skill" || echo "⚠️  已有提交"

# 重命名分支
echo "🔄 重命名分支为 main..."
git branch -M main 2>/dev/null || true

# 提示添加远程仓库
echo ""
echo "=========================================="
echo "  下一步：添加 GitHub 远程仓库"
echo "=========================================="
echo ""
echo "请在 GitHub 上创建新仓库："
echo "  https://github.com/new"
echo ""
echo "仓库设置："
echo "  - Repository name: uni-app-wechat-cicd"
echo "  - Description: uni-app 微信小程序 CI/CD 发布 Skill"
echo "  - Public"
echo "  - 不要初始化 README、.gitignore、License"
echo ""
echo "创建后，运行以下命令："
echo ""
echo "  git remote add origin https://github.com/YOUR_USERNAME/uni-app-wechat-cicd"
echo "  git push -u origin main"
echo ""
echo "然后访问 https://clawhub.ai/import"
echo "输入仓库 URL: https://github.com/YOUR_USERNAME/uni-app-wechat-cicd"
echo ""
