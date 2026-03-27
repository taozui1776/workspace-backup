#!/bin/bash
# OpenClaw 智能恢复脚本 - claw
# 一键诊断并修复常见问题

set -e

echo "🦞 OpenClaw 智能恢复"
echo "====================="
echo ""

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# 检查 Gateway 状态
echo "📊 检查 Gateway 状态..."
STATUS_OUTPUT=$(openclaw status 2>&1) || true

# 检查配置错误
if echo "$STATUS_OUTPUT" | grep -q "Config invalid"; then
    echo -e "${RED}⚠️  检测到配置错误${NC}"
    echo "🔧 运行 doctor --fix 修复..."
    openclaw doctor --fix
    echo -e "${GREEN}✅ 配置已修复${NC}"
    echo ""
fi

# 检查 Gateway 是否运行
if ! echo "$STATUS_OUTPUT" | grep -q "Gateway service.*running"; then
    echo -e "${RED}⚠️  Gateway 未运行${NC}"
    echo "🔧 尝试重启 Gateway..."
    openclaw gateway restart
    sleep 2
    
    # 再次检查
    if openclaw status 2>&1 | grep -q "Gateway service.*running"; then
        echo -e "${GREEN}✅ Gateway 已启动${NC}"
    else
        echo -e "${RED}❌ Gateway 启动失败，请检查日志${NC}"
        echo "📋 最近错误日志:"
        openclaw logs 2>&1 | tail -20
        exit 1
    fi
else
    echo -e "${GREEN}✅ Gateway 运行正常${NC}"
fi

echo ""

# 检查 Feishu 连接
if echo "$STATUS_OUTPUT" | grep -q "Feishu.*OK"; then
    echo -e "${GREEN}✅ Feishu 连接正常${NC}"
else
    echo -e "${YELLOW}⚠️  Feishu 连接状态异常${NC}"
fi

echo ""
echo "🎉 恢复完成！"
echo ""
echo "当前状态:"
openclaw status | grep -E "Gateway|Feishu|Channel" || true
