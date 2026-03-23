# 🚀 发布 uni-app-wechat-cicd Skill 到 ClawHub

## 步骤 1：在 GitHub 创建仓库

1. 访问 https://github.com/new
2. 填写以下信息：
   - **Repository name**: `uni-app-wechat-cicd`
   - **Description**: `uni-app 微信小程序 CI/CD 发布 Skill`
   - **Public**: ✅ 选中
   - **Initialize this repository with**: 不勾选任何选项

3. 点击 "Create repository"

## 步骤 2：配置本地 Git 并推送

在你的电脑上打开 **PowerShell** 或 **Git Bash**，运行以下命令：

```powershell
# 进入 skill 目录
cd "C:\Users\Administrator\.qclaw\workspace\skills\uni-app-wechat-cicd"

# 初始化 Git 仓库
git init

# 配置用户信息
git config user.name "Your Name"
git config user.email "your.email@example.com"

# 添加所有文件
git add .

# 提交
git commit -m "Initial commit: uni-app WeChat MiniProgram CI/CD skill"

# 重命名分支为 main
git branch -M main

# 添加远程仓库（替换 YOUR_USERNAME）
git remote add origin https://github.com/YOUR_USERNAME/uni-app-wechat-cicd

# 推送到 GitHub
git push -u origin main
```

> 💡 **提示**：第一次推送时，Git 会要求输入 GitHub 用户名和密码（或 Personal Access Token）

## 步骤 3：通过 ClawHub Import 发布

1. 访问 https://clawhub.ai/import
2. 在 "GitHub URL" 输入框中输入：
   ```
   https://github.com/YOUR_USERNAME/uni-app-wechat-cicd
   ```
3. 点击 "Detect" 按钮
4. ClawHub 会自动检测 SKILL.md 并显示预览
5. 点击 "Import" 完成发布

## 步骤 4：验证发布

发布完成后，你可以：

1. 在 ClawHub 上搜索 `uni-app-wechat-cicd`：https://clawhub.ai/skills
2. 用以下命令安装 skill：
   ```bash
   npx skills add uni-app-wechat-cicd -g
   ```

---

## 📝 Skill 文件清单

你的 skill 包含以下文件：

```
uni-app-wechat-cicd/
├── SKILL.md                    ← 主文档（必需）
├── references/
│   ├── miniprogram-ci.md       ← miniprogram-ci API 参考
│   ├── cicd-templates.md       ← CI/CD 流水线模板
│   └── wechat-devtools.md      ← 微信开发者工具指南
├── scripts/
│   ├── build-uni.js            ← Node.js 发布脚本
│   └── ci-publish.sh           ← Bash 一键发布脚本
├── setup-github.ps1            ← PowerShell 初始化脚本
└── setup-github.sh             ← Bash 初始化脚本
```

---

## 🆘 常见问题

### Q: 如何获取 GitHub Personal Access Token？

1. 访问 https://github.com/settings/tokens
2. 点击 "Generate new token"
3. 选择 "repo" 权限
4. 生成 token 并复制
5. 在 Git 推送时，用 token 替代密码

### Q: 推送时出现 "Permission denied"？

确保：
- 仓库是 Public
- 你有推送权限
- 用户名和密码/token 正确

### Q: ClawHub Import 找不到 SKILL.md？

检查：
- 仓库是否 Public
- SKILL.md 是否在仓库根目录
- 文件名大小写是否正确（必须是 `SKILL.md`）

---

## ✨ 完成！

发布后，你的 skill 就可以被全球 OpenClaw 用户使用了！🎉

有任何问题，欢迎反馈 🦐
