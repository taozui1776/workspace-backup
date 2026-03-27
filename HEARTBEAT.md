# HEARTBEAT.md - 60分钟健康检查

## 检查清单（每次心跳执行）

1. **Gateway 健康状态** - 运行 `openclaw status` 检查核心服务
2. **配置验证** - 检查是否有 `Config invalid` 错误
3. **版本检查** - 查看是否有可用更新
4. **连接状态** - 确认 Feishu 等渠道连接正常
5. **日志异常扫描** - 检查最近是否有崩溃或错误

## 自动恢复协议

**检测到以下问题时自动处理：**

| 问题 | 自动操作 |
|------|----------|
| `Config invalid` | 运行 `openclaw doctor --fix` |
| Gateway 未运行 | 运行 `openclaw gateway restart` |
| Feishu 断开 | 记录日志，等待下次检查 |
| 连续崩溃 (>3次/5分钟) | 告警并停止自动重启 |

## 异常处理

- 发现问题时主动通知用户
- 严重问题（Gateway 掉线）立即告警
- 更新可用时汇总报告（避免频繁打扰）
- 自动修复成功后发送简要确认

## 快速恢复命令

```bash
# 一键恢复
claw

# 详细诊断
openclaw doctor --non-interactive
```

---
最后更新: 2026-03-15
