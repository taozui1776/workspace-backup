#!/bin/bash
# setup-himalaya-password.sh
# 配置 Himalaya 邮箱应用密码

echo "=== Himalaya 邮箱配置 ==="
echo ""
echo "请按以下步骤操作："
echo ""
echo "1. 访问 https://myaccount.google.com/apppasswords"
echo "2. 登录 taozui1776@gmail.com"
echo "3. 选择应用：邮件"
echo "4. 选择设备：Mac"
echo "5. 点击'生成'"
echo "6. 复制生成的 16 位密码"
echo ""
read -s -p "请输入应用密码（输入时不会显示）: " APP_PASSWORD
echo ""

# 保存到钥匙串
security add-generic-password -s "himalaya-gmail" -a "taozui1776@gmail.com" -w "$APP_PASSWORD" -U

if [ $? -eq 0 ]; then
    echo "✅ 密码已保存到钥匙串"
    echo ""
    echo "测试连接..."
    himalaya account list
else
    echo "❌ 保存失败"
fi
