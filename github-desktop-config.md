# GitHub Desktop 配置完成

## ✅ 已完成的设置

| 设置项 | 配置值 |
|--------|--------|
| **默认克隆路径** | ~/Documents/GitHub/ |
| **外部编辑器** | Visual Studio Code |
| **默认终端** | Terminal |
| **GitHub 账户** | 已登录 (taozui1776) |

## 📁 现有仓库

```
~/Documents/GitHub/
├── desktop-tutorial/      # GitHub Desktop 教程
└── local-vs-remote-repo/  # 刚创建的对比仓库
```

## 🚀 快捷操作

### 打开 GitHub Desktop
```bash
open -a "GitHub Desktop"
```

### 从命令行打开当前仓库
```bash
github .  # 在仓库目录中运行
```

### 克隆仓库到默认位置
```bash
gh repo clone owner/repo  # 会自动克隆到 ~/Documents/GitHub/
```

## ⚙️ 可选：配置 Git 全局设置

```bash
# 设置用户名和邮箱（如未设置）
git config --global user.name "taozui1776"
git config --global user.email "taozui1776@gmail.com"

# 设置默认分支名
git config --global init.defaultBranch main

# 设置默认编辑器
git config --global core.editor "code --wait"
```

## 🔧 配置验证

```bash
# 查看 Git 配置
git config --list

# 查看 GitHub CLI 状态
gh auth status
```

---
配置时间: 2026-03-27
