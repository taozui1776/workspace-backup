# 自检原则

## 执行任何安装/配置前，先检查：

1. **程序是否已安装**
   ```bash
   which <命令>  # 检查命令是否存在
   ls /Applications/ | grep -i <应用名>  # 检查 Mac 应用
   brew list | grep <包名>  # 检查 Homebrew 包
   ```

2. **配置是否已存在**
   ```bash
   ls ~/.config/<应用>/  # 检查配置目录
   cat ~/.config/<应用>/config  # 检查配置文件
   ```

3. **服务是否运行**
   ```bash
   openclaw status  # OpenClaw 状态
   pgrep <进程名>  # 检查进程
   ```

## 避免重复操作
- ❌ 不要重复安装已存在的程序
- ❌ 不要覆盖已有配置（除非明确要求）
- ✅ 先检查，再决定行动

## 文档化
所有检查结果记录到日志，便于追溯。
