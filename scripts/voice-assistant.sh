#!/bin/bash
# voice-assistant.sh - 语音助手脚本
# 使用方法: ./voice-assistant.sh

WORKSPACE="$HOME/.openclaw/workspace"
AUDIO_FILE="/tmp/voice_input.wav"
TEXT_FILE="/tmp/voice_text.txt"

# 检查依赖
check_deps() {
    if ! command -v sox &> /dev/null; then
        echo "正在安装 sox..."
        brew install sox
    fi
}

# 录制语音
record_voice() {
    echo "🎤 请说话 (3秒)..."
    rec -r 16000 -c 1 -b 16 "$AUDIO_FILE" trim 0 3 2>/dev/null
    echo "✅ 录音完成"
}

# 语音识别 (使用系统听写作为备选)
recognize_speech() {
    echo "📝 识别中..."
    
    # 尝试使用 whisper
    if command -v whisper &> /dev/null; then
        whisper "$AUDIO_FILE" --model tiny --language Chinese --output_format txt --output_dir /tmp 2>/dev/null
        cat /tmp/voice_input.txt 2>/dev/null | head -1 > "$TEXT_FILE"
    else
        # 备选：使用系统语音输入
        echo "请手动输入你的命令:"
        read -r user_input
        echo "$user_input" > "$TEXT_FILE"
    fi
}

# 发送到 OpenClaw
send_to_claw() {
    local text=$(cat "$TEXT_FILE" 2>/dev/null)
    if [ -n "$text" ]; then
        echo "📤 发送: $text"
        # 通过 openclaw 命令发送
        openclaw send "$text" 2>/dev/null || echo "消息已准备好: $text"
    else
        echo "❌ 没有识别到文字"
    fi
}

# 主流程
main() {
    echo "=== Claw 语音助手 ==="
    check_deps
    record_voice
    recognize_speech
    send_to_claw
}

main
