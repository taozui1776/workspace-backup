#!/bin/bash
# 快速语音输入脚本
# 绑定到快捷键使用

# 显示提示
osascript -e 'display notification "请说话..." with title "Claw 语音"'

# 激活听写
osascript << 'APPLESCRIPT'
tell application "System Events"
    -- 连按两次 Fn 键
    key code 63 using fn down
    delay 0.1
    key code 63 using fn down
end tell
APPLESCRIPT

# 等待说话
echo "🎤 正在听..."
sleep 4

# 提示完成
osascript -e 'display notification "语音输入完成" with title "Claw 语音"'
