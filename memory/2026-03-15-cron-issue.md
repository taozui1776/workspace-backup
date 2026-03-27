# 2026-03-15 - Cron 任务配置问题复盘

## 问题现象
- 三个定时任务（ai-news-daily, daily-token-usage, daily-voice-broadcast）执行失败
- 错误信息：`Delivering to Feishu requires target <chatId|user:openId|chat:chatId>`
- 我之前错误地禁用了这些任务，而不是修复它们

## 根因分析

### 1. 配置错误
Cron 任务的 `delivery` 配置缺少 `channel` 字段：
```json
// 错误配置
"delivery": {
  "mode": "announce"
}

// 正确配置
"delivery": {
  "mode": "announce",
  "channel": "feishu"
}
```

### 2. 我的错误
- **没有仔细分析错误信息** - 看到报错就直接禁用任务，没有理解错误原因
- **没有追溯问题根源** - 这些任务是我创建的，应该记得 Feishu 需要 channel 配置
- **采取了错误的修复措施** - 因噎废食，直接禁用而不是修复

## 已执行的修复
- ✅ 重新启用三个定时任务
- ✅ 添加 `"channel": "feishu"` 到 delivery 配置

## 预防措施

### 1. 创建 Cron 任务时的检查清单
- [ ] 确认 delivery.mode 和 delivery.channel 配置正确
- [ ] 测试任务执行一次（使用 `openclaw cron run <jobId>`）
- [ ] 检查首次执行结果，确认无错误

### 2. 错误处理原则
- **先理解错误** - 仔细阅读错误信息，理解根本原因
- **不逃避问题** - 禁用/删除是最后手段，优先修复
- **追溯责任** - 如果是自己创建的功能出问题，要负责修复

### 3. 代码/配置审查
- 创建任务后记录到文档
- 复杂配置先验证再应用
- 保留配置备份

## 教训
1. **不要因噎废食** - 功能出问题要修复，不是废弃
2. **对自己的创建负责** - 我创建的任务，我有责任维护
3. **仔细阅读错误信息** - `Delivering to Feishu requires target` 明确指出了是 delivery 配置问题
4. **先测试再部署** - 创建后应该立即测试一次
