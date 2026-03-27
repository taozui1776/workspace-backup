# OpenClaw 稳定性保障方案

## 问题根因（已修复）

1. **配置错误** - `openclaw.json` 中有无效的 `"tts"` 键
2. **LaunchAgent 无限重启循环** - 配置错误导致 Gateway 启动失败，LaunchAgent 不断重试
3. **Cron 任务失败** - Feishu 消息发送缺少 target 参数

## 已实施的修复

- ✅ 运行 `openclaw doctor --fix` 自动修复配置
- ✅ 创建监控脚本 `scripts/monitor-gateway.sh`
- ✅ 当前 Gateway 状态正常

## 预防措施

### 1. 配置变更检查
在手动编辑 `openclaw.json` 前，先备份：
```bash
cp ~/.openclaw/openclaw.json ~/.openclaw/openclaw.json.bak.$(date +%Y%m%d)
```

编辑后验证配置：
```bash
openclaw doctor --non-interactive
```

### 2. 定期健康检查
现有的 60 分钟心跳检查会继续运行，监控：
- Gateway 运行状态
- Feishu 连接状态
- 版本更新

### 3. 日志监控
关键错误模式：
- `Config invalid` - 配置错误
- `Unrecognized key` - 无效配置项
- `Gateway service.*not running` - 服务未运行

查看实时日志：
```bash
openclaw logs --follow
```

### 4. 快速恢复命令
如果 Gateway 再次崩溃：
```bash
# 1. 检查状态
openclaw status

# 2. 运行诊断
openclaw doctor --fix

# 3. 手动重启
openclaw gateway restart

# 4. 检查日志
openclaw logs | tail -50
```

## 建议的改进

1. **禁用有问题的 Cron 任务** - 当前有几个定时任务因 Feishu target 配置问题而失败
2. **配置验证钩子** - 在保存配置前自动验证
3. **崩溃告警** - 如果 Gateway 在 5 分钟内重启超过 3 次，发送告警

## 当前状态

- Gateway: ✅ 运行中 (PID 99941)
- Feishu: ✅ 连接正常
- 配置: ✅ 有效
- 版本: 2026.3.8 (有更新可用: 2026.3.13)
