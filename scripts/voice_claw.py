#!/usr/bin/env python3
"""
Claw 语音助手 - 使用系统语音输入
"""

import subprocess
import sys
import time
import os

class VoiceAssistant:
    def __init__(self):
        self.workspace = os.path.expanduser("~/.openclaw/workspace")
        
    def speak(self, text):
        """使用系统语音合成朗读"""
        subprocess.run(['say', '-v', 'Ting-Ting', text])
        
    def listen(self):
        """使用系统听写获取语音输入"""
        print("🎤 请说话...")
        
        # 激活听写 (连按两次 Fn)
        script = '''
        tell application "System Events"
            key code 63 using fn down
            delay 0.1
            key code 63 using fn down
        end tell
        '''
        subprocess.run(['osascript', '-e', script])
        
        # 等待说话
        time.sleep(4)
        
        # 获取当前选中的文本
        script = '''
        tell application "System Events"
            keystroke "a" using command down
            keystroke "c" using command down
            delay 0.2
            return the clipboard
        end tell
        '''
        result = subprocess.run(['osascript', '-e', script], capture_output=True, text=True)
        return result.stdout.strip()
    
    def send_to_claw(self, text):
        """发送消息给 Claw"""
        print(f"📤 发送: {text}")
        # 这里可以通过 API 或文件方式发送
        with open(f"{self.workspace}/voice_input.txt", "w") as f:
            f.write(text)
        print("✅ 消息已保存")
        
    def run(self):
        """主循环"""
        print("=== Claw 语音助手 ===")
        print("按 Ctrl+C 退出")
        print()
        
        self.speak("你好，我是 Claw 语音助手")
        
        while True:
            try:
                # 获取语音输入
                text = self.listen()
                
                if text:
                    print(f"📝 识别到: {text}")
                    self.send_to_claw(text)
                    self.speak(f"收到: {text}")
                else:
                    print("❌ 没有识别到文字")
                    
            except KeyboardInterrupt:
                print("\n👋 再见")
                break
            except Exception as e:
                print(f"❌ 错误: {e}")

if __name__ == "__main__":
    assistant = VoiceAssistant()
    assistant.run()
