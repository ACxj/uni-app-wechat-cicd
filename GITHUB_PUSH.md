# 🚀 推送 Skill 到 GitHub 并发布到 ClawHub

## 步骤 1：在本地推送代码到 GitHub

在 PowerShell 中运行以下命令：

```powershell
# 进入 skill 目录
cd "C:\Users\Administrator\.qclaw\workspace\skills\uni-app-wechat-cicd"

# 初始化 Git 仓库
git init

# 配置用户信息
git config user.name "ACxj"
git config user.email "ace0306@163.com"

# 添加所有文件
git add .

# 提交
git commit -m "Initial commit: uni-app WeChat MiniProgram CI/CD skill"

# 重命名分支为 main
git branch -M main

# 添加远程仓库
git remote add origin https://github.com/ACxj/uni-app-wechat-cicd.git

# 推送到 GitHub
git push -u origin main
```

> 💡 **提示**：推送时会要求输入 GitHub 凭证。如果使用 2FA，需要用 Personal Access Token 替代密码。

## 步骤 2：验证 GitHub 仓库

推送完成后，访问：
```
https://github.com/ACxj/uni-app-wechat-cicd
```

确认所有文件已上传。

## 步骤 3：通过 ClawHub Import 发布

1. 访问 https://clawhub.ai/import
2. 在 "GitHub URL" 输入框中输入：
   ```
   https://github.com/ACxj/uni-app-wechat-cicd
   ```
3. 点击 "Detect" 按钮
4. ClawHub 会自动检测 SKILL.md 并显示预览
5. 点击 "Import" 完成发布

## 步骤 4：验证发布

发布完成后，你可以：

1. 在 ClawHub 上搜索 `uni-app-wechat-cicd`：
   ```
   https://clawhub.ai/skills?q=uni-app-wechat-cicd
   ```

2. 用以下命令安装 skill：
   ```bash
   npx skills add uni-app-wechat-cicd -g
   ```

---

## 📋 完整的 Skill 文件清单

你的 skill 包含以下文件：

```
uni-app-wechat-cicd/
├── SKILL.md                    ← 主文档（必需）
├── PUBLISH.md                  ← 发布指南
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

## ✨ 完成！

发布后，你的 skill 就可以被全球 OpenClaw 用户使用了！🎉

**GitHub 仓库：** https://github.com/ACxj/uni-app-wechat-cicd
**ClawHub 页面：** https://clawhub.ai/skills?q=uni-app-wechat-cicd

有任何问题，欢迎反馈 🦐
