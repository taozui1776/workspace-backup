#!/bin/bash
# 启用 Mac 语音输入（听写）

echo "正在配置 Mac 语音输入..."

# 启用听写
defaults write com.apple.SpeechRecognitionCore.SpeechRecognition EnableDictation -bool true

# 设置听写快捷键为连按两次 Fn 键
defaults write com.apple.HIToolbox AppleDictationAutoEnable -bool true

# 启用语音反馈（朗读回复）
defaults write com.apple.speech.synthesis.general.prefs SpeakingRate -int 180
defaults write com.apple.speech.synthesis.general.prefs UseSpeakingHotKey -bool true
defaults write com.apple.speech.synthesis.general.prefs SpeakingHotKeyCode -int 173
defaults write com.apple.speech.synthesis.general.prefs SpeakingHotKeyModifier -int 0

echo "配置完成！"
echo ""
echo "使用方法："
echo "1. 按 Fn 键两次开始语音输入"
echo "2. 说话后自动转为文字"
echo "3. 选中我的回复，按 Option+Esc 朗读"
