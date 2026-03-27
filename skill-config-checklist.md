# 技能配置清单

## ✅ 已就绪技能 (12个)
- feishu-doc, feishu-drive, feishu-perm, feishu-wiki
- 1password, github, gh-issues
- healthcheck, himalaya
- skill-creator, voice-call, weather

## 🔄 待配置技能 (6个)

### 1. coding-agent
**状态**: 需要安装 CLI 工具
**需要**:
```bash
# 安装 Codex
npm install -g @openai/codex

# 或安装 Claude Code
npm install -g @anthropic-ai/claude-code

# 或安装 Pi
npm install -g @mariozechner/pi-coding-agent
```

### 2. notion
**状态**: 需要 API Key
**步骤**:
1. 访问 https://notion.so/my-integrations
2. 创建 integration，复制 API key
3. 保存到 `~/.config/notion/api_key`

### 3. obsidian
**状态**: 需要配置 Vault 路径
**步骤**:
1. 确定 Obsidian Vault 路径（如 `~/Documents/Obsidian Vault`）
2. 安装 obsidian-cli

### 4. discord
**状态**: 需要 Bot Token
**步骤**:
1. 访问 https://discord.com/developers/applications
2. 创建 Application → Bot → 复制 Token
3. 配置到 OpenClaw

### 5. slack
**状态**: 需要 App Token
**步骤**:
1. 访问 https://api.slack.com/apps
2. 创建 App，添加权限
3. 安装到 workspace，复制 Token

### 6. imsg
**状态**: 需要 macOS 权限
**步骤**:
1. 确保有 macOS 访问 Messages.app 的权限
2. 可能需要额外配置

---
下一步：选择要配置的技能，我帮你完成。
