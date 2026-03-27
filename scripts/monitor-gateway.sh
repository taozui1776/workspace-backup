#!/bin/bash
# OpenClaw 稳定性监控脚本
# 用于检查 Gateway 状态并在异常时告警

set -e

LOG_FILE="/tmp/openclaw/monitor.log"
STATUS_OUTPUT=$(openclaw status 2>&1)
EXIT_CODE=$?

# 记录检查时间
echo "[$(date '+%Y-%m-%d %H:%M:%S')] 检查 Gateway 状态..." >> "$LOG_FILE"

# 检查 Gateway 是否运行
if ! echo "$STATUS_OUTPUT" | grep -q "Gateway service.*running"; then
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] ⚠️ Gateway 未运行！" >> "$LOG_FILE"
    echo "Gateway 未正常运行，尝试重启..."
    openclaw gateway restart
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] 已执行重启命令" >> "$LOG_FILE"
    exit 1
fi

# 检查配置是否有效
if echo "$STATUS_OUTPUT" | grep -q "Config invalid"; then
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] ⚠️ 配置无效！" >> "$LOG_FILE"
    echo "检测到配置错误，运行 doctor --fix..."
    openclaw doctor --fix
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] 已执行修复命令" >> "$LOG_FILE"
    exit 1
fi

# 检查 Feishu 连接
if ! echo "$STATUS_OUTPUT" | grep -q "Feishu.*OK"; then
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] ⚠️ Feishu 连接异常" >> "$LOG_FILE"
fi

echo "[$(date '+%Y-%m-%d %H:%M:%S')] ✅ Gateway 运行正常" >> "$LOG_FILE"
exit 0
