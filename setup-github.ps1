# uni-app-wechat-cicd GitHub 仓库初始化脚本 (PowerShell)
# 使用方法：
#   1. 在 GitHub 上创建新仓库：https://github.com/new
#      - Repository name: uni-app-wechat-cicd
#      - Description: uni-app 微信小程序 CI/CD 发布 Skill
#      - Public
#      - 不要初始化 README、.gitignore、License
#   2. 运行此脚本：.\setup-github.ps1
#   3. 按提示输入 GitHub 用户名和仓库 URL

$ErrorActionPreference = "Stop"

$repoDir = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $repoDir

Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "  uni-app-wechat-cicd GitHub 初始化" -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""

# 检查 git
try {
  git --version | Out-Null
} catch {
  Write-Host "❌ 错误: 未找到 git，请先安装 Git" -ForegroundColor Red
  exit 1
}

# 初始化 git 仓库
if (-not (Test-Path ".git")) {
  Write-Host "📦 初始化 Git 仓库..." -ForegroundColor Yellow
  git init
  git config user.name "OpenClaw Agent"
  git config user.email "agent@openclaw.local"
} else {
  Write-Host "✅ Git 仓库已存在" -ForegroundColor Green
}

# 添加文件
Write-Host "📝 添加文件..." -ForegroundColor Yellow
git add .

# 提交
Write-Host "💾 提交变更..." -ForegroundColor Yellow
try {
  git commit -m "Initial commit: uni-app WeChat MiniProgram CI/CD skill"
} catch {
  Write-Host "⚠️  已有提交" -ForegroundColor Yellow
}

# 重命名分支
Write-Host "🔄 重命名分支为 main..." -ForegroundColor Yellow
git branch -M main 2>$null

Write-Host ""
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "  下一步：添加 GitHub 远程仓库" -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "请在 GitHub 上创建新仓库：" -ForegroundColor White
Write-Host "  https://github.com/new" -ForegroundColor Cyan
Write-Host ""

Write-Host "仓库设置：" -ForegroundColor White
Write-Host "  - Repository name: uni-app-wechat-cicd" -ForegroundColor Gray
Write-Host "  - Description: uni-app 微信小程序 CI/CD 发布 Skill" -ForegroundColor Gray
Write-Host "  - Public" -ForegroundColor Gray
Write-Host "  - 不要初始化 README、.gitignore、License" -ForegroundColor Gray
Write-Host ""

Write-Host "创建后，运行以下命令：" -ForegroundColor White
Write-Host ""
Write-Host "  git remote add origin https://github.com/YOUR_USERNAME/uni-app-wechat-cicd" -ForegroundColor Green
Write-Host "  git push -u origin main" -ForegroundColor Green
Write-Host ""

Write-Host "然后访问 ClawHub Import：" -ForegroundColor White
Write-Host "  https://clawhub.ai/import" -ForegroundColor Cyan
Write-Host ""
Write-Host "输入仓库 URL:" -ForegroundColor White
Write-Host "  https://github.com/YOUR_USERNAME/uni-app-wechat-cicd" -ForegroundColor Green
Write-Host ""

Write-Host "✨ 完成！" -ForegroundColor Green
