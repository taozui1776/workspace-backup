#!/bin/bash
# 简单语义搜索脚本 - 基于 grep 和关键词扩展

MEMORY_DIR="${HOME}/.openclaw/workspace/memory"
QUERY="$1"

if [ -z "$QUERY" ]; then
    echo "Usage: $0 <搜索关键词>"
    exit 1
fi

echo "=== 搜索: $QUERY ==="
echo ""

# 扩展同义词
EXPANDED_QUERY="$QUERY"
case "$QUERY" in
    "配置"|"设置")
        EXPANDED_QUERY="配置|设置|setup|config"
        ;;
    "技能"|"能力")
        EXPANDED_QUERY="技能|能力|skill|capability"
        ;;
    "问题"|"错误"|"故障")
        EXPANDED_QUERY="问题|错误|故障|error|issue|bug"
        ;;
esac

# 搜索记忆文件
echo "【精确匹配】"
grep -ri --color=always "$QUERY" "$MEMORY_DIR" --include="*.md" 2>/dev/null | head -10

echo ""
echo "【扩展匹配】"
grep -riE --color=always "$EXPANDED_QUERY" "$MEMORY_DIR" --include="*.md" 2>/dev/null | head -10

echo ""
echo "【相关文件】"
find "$MEMORY_DIR" -name "*.md" -exec grep -ilE "$EXPANDED_QUERY" {} \; 2>/dev/null | head -5
