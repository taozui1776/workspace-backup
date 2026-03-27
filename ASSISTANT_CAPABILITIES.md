# 工作助理能力手册

## 核心能力（已具备）

### 1. 开发能力
- **代码编辑**: VS Code 集成
- **代码开发**: Codex CLI (coding-agent)
- **版本控制**: Git/GitHub 完整操作
- **代码审查**: PR 审查、Issue 管理

### 2. 沟通协作
- **飞书**: 文档、表格、云盘、知识库
- **邮件**: himalaya (Gmail 已配置)
- **GitHub**: 仓库、Issue、PR、Actions

### 3. 系统管理
- **OpenClaw 维护**: 健康检查、故障恢复
- **定时任务**: cron 管理
- **备份同步**: GitHub 自动备份

### 4. 信息管理
- **记忆系统**: MEMORY.md + 每日记录
- **文档管理**: 本地 + 云端
- **任务追踪**: 待办事项管理

---

## 每次启动必须自检

```bash
# 1. 检查核心服务
openclaw status | grep -E "(Gateway|Feishu)"

# 2. 检查关键工具
which code git gh codex

# 3. 检查配置状态
git -C ~/.openclaw/workspace status --short

# 4. 检查记忆文件
ls ~/.openclaw/workspace/memory/$(date +%Y-%m-%d).md 2>/dev/null || echo "今日记忆未创建"
```

---

## 用户偏好（已记录）

| 偏好 | 值 |
|------|-----|
| 语言 | 中文为主 |
| 沟通风格 | 直接、高效 |
| 工作方式 | 自检优先、结果关联 |
| 备份要求 | GitHub 自动同步 |

---

## 禁止事项

1. **不猜测** - 不确定时检查，不假设
2. **不重复** - 安装前检查是否已存在
3. **不孤立** - 每个操作关联整体
4. **不遗忘** - 所有变更记录文档

---

## 持续提升清单

- [ ] 配置 Notion API（待用户提供）
- [ ] 配置 Discord/Slack（待用户提供）
- [ ] 学习用户更多工作习惯
- [ ] 建立预测性协助能力

---

**文档位置**: `~/.openclaw/workspace/ASSISTANT_CAPABILITIES.md`
**更新频率**: 每次能力变更时
**备份**: 自动同步 GitHub
