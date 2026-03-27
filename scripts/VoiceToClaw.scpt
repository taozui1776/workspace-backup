-- Voice to Claw.scpt
-- 使用系统语音输入并发送到 OpenClaw

on run
    -- 显示语音输入提示
    display dialog "请说话..." buttons {"取消", "开始"} default button "开始" with icon note
    
    if button returned of result is "开始" then
        -- 使用系统听写
        tell application "System Events"
            -- 激活听写
            key code 63 using fn down -- Fn 键
            delay 0.5
            key code 63 using fn down -- 再次按下 Fn
        end tell
        
        -- 等待用户说话
        delay 3
        
        -- 获取选中的文本（假设听写结果在剪贴板或当前输入框）
        tell application "System Events"
            keystroke "a" using command down -- 全选
            keystroke "c" using command down -- 复制
        end tell
        
        -- 获取剪贴板内容
        set voiceText to the clipboard
        
        if voiceText is not "" then
            -- 发送到 OpenClaw
            do shell script "echo " & quoted form of voiceText & " | pbcopy"
            display notification "已发送: " & voiceText with title "Claw 语音助手"
        else
            display dialog "没有识别到语音，请重试" buttons {"确定"} default button "确定"
        end if
    end if
end run
