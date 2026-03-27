#!/bin/bash
# OpenClaw 快捷命令库
# 用法: source ~/.openclaw/workspace/memory/aliases.sh
# 或添加到 ~/.zshrc

# OpenClaw 管理
alias claw='~/.openclaw/scripts/openclaw-recover.sh'
alias claw-status='openclaw status'
alias claw-restart='openclaw gateway restart'
alias claw-logs='tail -f ~/.openclaw/logs/gateway.err.log'
alias claw-doctor='openclaw doctor'

# 飞书快捷操作
alias feishu-check='openclaw tools feishu_app_scopes'

# 系统快捷
alias workspace='cd ~/.openclaw/workspace'
alias memory='cd ~/.openclaw/workspace/memory'

# 快速编辑常用文件
alias edit-user='code ~/.openclaw/workspace/USER.md'
alias edit-soul='code ~/.openclaw/workspace/SOUL.md'
alias edit-tools='code ~/.openclaw/workspace/TOOLS.md'
