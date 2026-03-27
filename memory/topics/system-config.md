---
date: 2026-03-27
tags: [系统配置, vscode, github, openclaw, 开发环境]
category: 系统配置
---

# 系统配置汇总

## 开发工具

### VS Code
- **状态**: 已安装，已配置中文
- **配置路径**: `~/Library/Application Support/Code/User/`
- **关键设置**: `locale: zh-cn`

### Git/GitHub
- **Git**: 系统自带
- **GitHub CLI**: 已安装，已认证
- **GitHub Desktop**: 已安装
- **Token**: 已配置

## OpenClaw 系统

### 核心服务
- **Gateway**: 运行中 (pid 68742)
- **Feishu**: 已配置，连接正常
- **Heartbeat**: 60分钟间隔

### 已就绪技能 (12个)
- feishu-doc, feishu-drive, feishu-perm, feishu-wiki
- 1password, github, gh-issues
- healthcheck, himalaya
- skill-creator, voice-call, weather

### 待配置技能 (6个)
- coding-agent: Codex CLI 已安装
- notion: 需 API Key
- obsidian: 需 Vault 路径
- discord/slack/imsg: 需 Token/权限

## 备份策略
- **GitHub 仓库**: workspace-backup
- **自动同步**: 每次变更后提交
- **备份内容**: 配置、脚本、记忆、文档

---
汇总时间: 2026-03-27
